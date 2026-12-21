import Aggravators
namespace MA265C

inductive State where
  | massachusetts | otherState | federal | military | territorial | tribal | other
  deriving DecidableEq
inductive Disposition where
  | conviction | delinquency | youthful | sufficientFacts | other
  deriving DecidableEq
def namedC : List String := ["13B","13B1/2","13H","24B","22A","22B","23","23A","22"]

structure Prior where
  earlier : Known
  jurisdiction : State
  massOffense : Citation
  likeNamedOffense : Known
  disposition : Disposition
def equivalent (x : Prior) : Known :=
  match x.jurisdiction with
  | .massachusetts => some (x.massOffense.chapter == 265 && namedC.contains x.massOffense.sectionName)
  | .other => some false
  | _ => x.likeNamedOffense
def qualifies (x : Prior) := andK x.earlier (andK (equivalent x)
  (some ([Disposition.conviction,.delinquency,.youthful].contains x.disposition)))
def sec22C (e : Episode) (history : Option (List Prior)) :=
  andK (forceChild e) (history.map (fun h => anyK (h.map qualifies))).join

inductive RecordSource where
  | originalPapers | probationBio | jailBio | houseBio | correctionBio | other
  deriving DecidableEq
structure Record where
  primaryGuiltEstablished : Bool
  certified : Bool
  attested : Bool
  origin : RecordSource
  disposition : Disposition
def primaFacie (r : Record) := r.primaryGuiltEstablished && r.certified && r.attested &&
  r.origin != .other && r.disposition != .other

def localPrior : Prior := ⟨some true,.massachusetts,⟨265,"13B1/2"⟩,none,.youthful⟩
def external := {localPrior with jurisdiction := .tribal}
def recordExample : Record := ⟨true,true,true,.originalPapers,.sufficientFacts⟩

theorem nine_named : namedC.length = 9 ∧ namedC.Nodup := by decide
theorem no_similar_number :
    qualifies {localPrior with massOffense := ⟨265,"13B3/4"⟩} = some false ∧
    qualifies {localPrior with massOffense := ⟨265,"24"⟩} = some false ∧
    qualifies {localPrior with massOffense := ⟨265,"24B"⟩} = some true := by decide
theorem unknown_history : sec22C compelled none = none ∧ sec22C compelled (some []) = some false := by decide
theorem unresolved_similarity :
    sec22C compelled (some [external]) = none ∧
    sec22C compelled (some [{external with likeNamedOffense := some true}]) = some true := by decide
theorem one_established :
    sec22C compelled (some [external,localPrior]) = some true := by decide
theorem date_matters :
    qualifies {localPrior with earlier := some false} = some false := by decide
theorem evidence_gate : primaFacie recordExample = true ∧
    primaFacie {recordExample with primaryGuiltEstablished := false} = false ∧
    primaFacie {recordExample with attested := false} = false := by decide
theorem sufficient_facts_distinct : primaFacie recordExample = true ∧
    qualifies {localPrior with disposition := .sufficientFacts} = some false := by decide
theorem overlap_no_priority :
    sec22C compelled (some [localPrior]) = some true ∧ sec22B compelled unarmed = some true := by decide
theorem base_for_C (e : Episode) (h : Option (List Prior)) (p : sec22C e h = some true) :
    forceChild e = some true := ((positive_and _ _).mp p).1

end MA265C

#print axioms MA265C.nine_named
#print axioms MA265C.no_similar_number
#print axioms MA265C.unknown_history
#print axioms MA265C.unresolved_similarity
#print axioms MA265C.one_established
#print axioms MA265C.date_matters
#print axioms MA265C.evidence_gate
#print axioms MA265C.sufficient_facts_distinct
#print axioms MA265C.overlap_no_priority
#print axioms MA265C.base_for_C
