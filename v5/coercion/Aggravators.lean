import Compulsion
namespace MA265C

-- §22(a), §22B(a): a completed or attempted offense is a separate factual predicate.
structure Citation where
  chapter : Nat
  sectionName : String
deriving DecidableEq, Repr
def shared : List Citation :=
  [⟨265,"15A"⟩,⟨265,"15B"⟩,⟨265,"17"⟩,⟨265,"19"⟩,⟨265,"26"⟩,
   ⟨266,"14"⟩,⟨266,"15"⟩,⟨266,"16"⟩,⟨266,"17"⟩,⟨266,"18"⟩]
def listA := shared ++ [Citation.mk 269 "10"]
def listB := shared ++ [Citation.mk 265 "18C",Citation.mk 272 "29A"]

structure During where
  citation : Citation
  completed : Known
  attempted : Known
  during : Known

def associated (refs : List Citation) (d : During) :=
  andK (some (refs.contains d.citation)) (andK d.during (orK d.completed d.attempted))
def anyK (xs : List Known) := xs.foldr orK (some false)
def activity (refs : List Citation) (ds : List During) :=
  anyK (ds.map (associated refs))

structure Injury where
  impairment13J : Known
  permanentDisfigurement : Known
  protractedLossOrImpairment : Known
  substantialRiskOfDeath : Known
  causalUnder22B : Known
def substantial (x : Injury) := andK x.impairment13J
  (anyK [x.permanentDisfigurement,x.protractedLossOrImpairment,x.substantialRiskOfDeath])

structure Concert where
  persons : Nat
  unitedInCommission : Known
def joint (x : Concert) := andK (some (decide (2 ≤ x.persons))) x.unitedInCommission

structure Administration where
  alcohol : Known
  controlledSubstance : Known
  administered : Known
  causedAdministration : Known
  withoutConsent : Known
  beforeEvent : Known
def dosing (a : Administration) := andK (orK a.alcohol a.controlledSubstance)
  (andK (orK a.administered a.causedAdministration) (andK a.withoutConsent a.beforeEvent))

structure Exposure where
  couldContract : Known
  carrier : Known
  knew : Known
  shouldKnow : Known
def exposureRisk (x : Exposure) := andK (andK x.couldContract x.carrier) (orK x.knew x.shouldKnow)

structure Circumstances where
  acts : List During
  seriousWithCausalConnection22a : Known
  substantial13J : Injury
  concert : Concert
  tied : Known
  bound : Known
  gagged : Known
  agent : Administration
  exposure : Exposure

def generalGrounds (x : Circumstances) := anyK
  [x.seriousWithCausalConnection22a,joint x.concert,activity listA x.acts]
def childGrounds (x : Circumstances) := anyK
  [activity listB x.acts,andK (substantial x.substantial13J) x.substantial13J.causalUnder22B,
   anyK [x.tied,x.bound,x.gagged],dosing x.agent,joint x.concert,exposureRisk x.exposure]
def sec22a (e : Episode) (x : Circumstances) := andK (ordinary e) (generalGrounds x)
def sec22B (e : Episode) (x : Circumstances) := andK (forceChild e) (childGrounds x)

def clearFacts : Circumstances :=
  ⟨[],some false,⟨some false,some false,some false,some false,some false⟩,
   ⟨1,some false⟩,some false,some false,some false,
   ⟨some false,some false,some false,some false,some false,some false⟩,
   ⟨some false,some false,some false,some false⟩⟩
def oneAttempt (ch : Nat) (s : String) :=
  {clearFacts with acts := [⟨⟨ch,s⟩,some false,some true,some true⟩]}
def unarmed := oneAttempt 266 "15"
def injured := {clearFacts with
  seriousWithCausalConnection22a := none
  substantial13J := ⟨some true,some false,some true,some false,some true⟩}
def substance : Administration := ⟨some true,some false,some false,some true,some true,some true⟩

theorem lesser_included (e : Episode) (x : Circumstances) (o : Official)
    (h : sec22a e x = some true) : bViaEither e o = some true :=
  (positive_or _ _).mpr (Or.inl ((positive_and _ _).mp h).1)
theorem b_not_sufficient :
    bViaEither compelled noOfficer = some true ∧ sec22a compelled clearFacts = some false := by decide
theorem baseline_needed (e : Episode) (x : Circumstances)
    (h : sec22B e x = some true) : forceChild e = some true := ((positive_and _ _).mp h).1
theorem list_counts : listA.length = 11 ∧ listB.length = 12 ∧
    listA.Nodup ∧ listB.Nodup := by decide
theorem reference_A_only :
    sec22a compelled (oneAttempt 269 "10") = some true ∧
    sec22B compelled (oneAttempt 269 "10") = some false := by decide
theorem reference_B_only :
    sec22a compelled (oneAttempt 265 "18C") = some false ∧
    sec22B compelled (oneAttempt 265 "18C") = some true ∧
    sec22B compelled (oneAttempt 272 "29A") = some true := by decide
theorem attempted_counts : sec22a compelled unarmed = some true ∧
    sec22B compelled unarmed = some true := by decide
theorem timing_required : associated listB ⟨⟨265,"26"⟩,some true,some false,some false⟩ = some false ∧
    associated listB ⟨⟨265,"26"⟩,some true,some false,none⟩ = none := by decide
theorem injury_definition_only : sec22B compelled injured = some true ∧
    sec22a compelled injured = none := by decide
theorem injury_causation : sec22B compelled {injured with
    substantial13J := {injured.substantial13J with causalUnder22B := some false}} = some false := by decide
theorem restraint_independent : sec22B compelled {clearFacts with gagged := some true} = some true := by decide
theorem administration_consent : dosing substance = some true ∧
    dosing {substance with withoutConsent := some false} = some false ∧
    sec22B compelled {clearFacts with agent := substance} = some true := by decide
theorem jansen : joint ⟨3,some false⟩ = some false ∧ joint ⟨2,none⟩ = none ∧
    sec22B compelled {clearFacts with concert := ⟨2,some true⟩} = some true := by decide
theorem constructive_knowledge :
    sec22B compelled {clearFacts with exposure := ⟨some true,some true,some false,some true⟩} = some true ∧
    exposureRisk ⟨some false,some true,some true,some true⟩ = some false := by decide

end MA265C

#print axioms MA265C.lesser_included
#print axioms MA265C.b_not_sufficient
#print axioms MA265C.baseline_needed
#print axioms MA265C.list_counts
#print axioms MA265C.reference_A_only
#print axioms MA265C.reference_B_only
#print axioms MA265C.attempted_counts
#print axioms MA265C.timing_required
#print axioms MA265C.injury_definition_only
#print axioms MA265C.injury_causation
#print axioms MA265C.restraint_independent
#print axioms MA265C.administration_consent
#print axioms MA265C.jansen
#print axioms MA265C.constructive_knowledge
