import Std
namespace MA.Homicide

-- A true proof input means that this proposition has been established.
-- No inference from silence in a data set. A missing input packet gives none.
inductive DefenseIssue where
 | notRaised | disproved | remains
 deriving DecidableEq
def satisfied (d : DefenseIssue) := d != .remains
structure Mind where
 kill : Bool
 grievous : Bool
 intendedAct : Bool
 plainStrongDeathRiskObjectivelyGivenKnownFacts : Bool
def malice (m : Mind) :=
 m.kill || m.grievous || (m.intendedAct && m.plainStrongDeathRiskObjectivelyGivenKnownFacts)
structure Record where
 mental : Mind
 causeByDefendant : Bool
 defense : DefenseIssue
 mitigation : DefenseIssue
 reflected : Bool
 extremeFound : Bool
 indifferenceOrPleasure : Bool
 prolongedSufferingLikely : Bool
 excessiveMeans : Bool
structure Predicate where
 committed : Bool
 attempted : Bool
 maxLife : Bool
 causedByParticipant : Bool
 duringOrConnectedUnderInstructions : Bool
 mergerInstructionApplies : Bool
 separateViolence : Bool
def direct (r : Record) :=
 r.causeByDefendant && satisfied r.defense && satisfied r.mitigation
def premeditation (r : Record) :=
 direct r && r.mental.kill && r.reflected
def extreme (r : Record) :=
 direct r && malice r.mental && r.extremeFound &&
 (r.indifferenceOrPleasure || r.prolongedSufferingLikely || r.excessiveMeans)
def felony (r : Record) (p : Predicate) :=
 (p.committed || p.attempted) && p.maxLife && (r.causeByDefendant || p.causedByParticipant) &&
 p.duringOrConnectedUnderInstructions && (!p.mergerInstructionApplies || p.separateViolence) &&
 malice r.mental && satisfied r.defense
structure Verdict where
 premed : Bool
 atrocity : Bool
 predicate : Bool
 deriving DecidableEq
def first (v : Verdict) := v.premed || v.atrocity || v.predicate
-- Each component requires agreement on that theory, including the identified predicate.
def routes (r : Record) (p : Predicate) (unanimity : Verdict) : Verdict :=
 ⟨unanimity.premed && premeditation r, unanimity.atrocity && extreme r,
  unanimity.predicate && felony r p⟩
inductive Degree where | firstDegree | secondDegree | unresolved deriving DecidableEq
def classify (packet : Option Verdict) (secondEstablished : Bool) :=
 match packet with
 | none => Degree.unresolved
 | some v => if first v then Degree.firstDegree
             else if secondEstablished then .secondDegree else .unresolved
def yes : Verdict := ⟨true,true,true⟩
def base : Record :=
 ⟨⟨true,false,false,false⟩,true,.notRaised,.notRaised,true,true,true,false,false⟩
def attempt : Predicate := ⟨false,true,true,true,true,true,true⟩
def zero : Mind := ⟨false,false,false,false⟩
theorem intentNecessary (r : Record) (h : r.mental.kill = false) :
 premeditation r = false := by simp [premeditation,h]
theorem maliceNecessary (r : Record) (p : Predicate) (h : malice r.mental = false) :
 felony r p = false ∧ extreme r = false := by simp [extreme,felony,h]
theorem merger (r : Record) (p : Predicate) (h : p.mergerInstructionApplies = true)
 (k : p.separateViolence = false) : felony r p = false := by simp [felony,h,k]
theorem defenseGate (r : Record) (p : Predicate) (h : r.defense = .remains) :
 routes r p yes = ⟨false,false,false⟩ := by
 simp [routes,yes,premeditation,extreme,felony,direct,satisfied,h]
theorem noInference : classify none true = .unresolved ∧
 classify (some ⟨false,false,false⟩) false = .unresolved ∧
 classify (some ⟨false,false,false⟩) true = .secondDegree := by decide
theorem multiple : routes base attempt yes = yes := by decide
theorem injuryOnly :
 routes {base with mental:=⟨false,true,false,false⟩} attempt yes =
 ⟨false,true,true⟩ := by decide
theorem thirdProng : malice ⟨false,false,true,true⟩ = true ∧
 malice ⟨false,false,false,true⟩ = false := by decide
theorem factorsInsufficient :
 extreme {base with extremeFound:=false} = false ∧
 extreme {base with indifferenceOrPleasure:=false} = false := by decide
theorem noConstructiveMalice :
 felony {base with mental:=zero} attempt = false ∧
 felony base attempt = true := by decide
theorem distinctRoutes : routes {base with causeByDefendant:=false} attempt yes =
 ⟨false,false,true⟩ := by decide
theorem mitigationScope : routes {base with mitigation:=.remains} attempt yes =
 ⟨false,false,true⟩ := by decide
theorem noPooling : classify (some (routes base attempt ⟨false,false,false⟩)) false =
 .unresolved := by decide
theorem noLife : felony base {attempt with maxLife:=false} = false := by decide
theorem timeAndCause : felony base {attempt with duringOrConnectedUnderInstructions:=false} =
 false ∧ felony {base with causeByDefendant:=false}
 {attempt with causedByParticipant:=false} = false := by decide

#print axioms MA.Homicide.intentNecessary
#print axioms MA.Homicide.maliceNecessary
#print axioms MA.Homicide.merger
#print axioms MA.Homicide.defenseGate
#print axioms MA.Homicide.noInference
#print axioms MA.Homicide.multiple
#print axioms MA.Homicide.injuryOnly
#print axioms MA.Homicide.thirdProng
#print axioms MA.Homicide.factorsInsufficient
#print axioms MA.Homicide.noConstructiveMalice
#print axioms MA.Homicide.distinctRoutes
#print axioms MA.Homicide.mitigationScope
#print axioms MA.Homicide.noPooling
#print axioms MA.Homicide.noLife
#print axioms MA.Homicide.timeAndCause
end MA.Homicide
