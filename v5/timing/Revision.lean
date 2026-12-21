import Clock
namespace MA.Revision
open MA.Timing MA.Clock
-- Strict reading of St.2026 c.137 §89. Only legal predicates, no forensic workflow.
inductive Transition where
 | predatesAmendment | liveAtTransition | expiredBeforeEnactment
 | postEnactment | unknown deriving DecidableEq
inductive Outcome where
 | within | exceptionOnly | outside | needsEvidence | corroborated | notCorroborated
 | review | afterDeath deriving DecidableEq
structure File where
 citation : String
 role : Role
 residualConfirmed : Bool
 origin : Start
 filing : Nat
 anniversary : Nat
 excludedPeriods : List Span
 transition : Transition
 firstIdentification : Option Nat
 statutoryAnalysisProved : Bool
 contemporaneousCollection : Bool
 proof : Option ProofPacket
 deathBeforeFinding : Bool
-- anniversary for a finite case is the actual anniversary measured from the legal start;
-- for a corroboration case it is the 27th anniversary of the offense itself.
def classify (f : File) := checkedTrack f.citation f.role f.residualConfirmed
def possible (status : Transition) : Option Bool :=
 match status with
 | .liveAtTransition | .postEnactment => some true
 | .predatesAmendment | .expiredBeforeEnactment => some false
 | .unknown => none
def extension (f : File) (start : Nat) : Option Bool :=
 if !listedForNew f.citation f.role || !f.statutoryAnalysisProved ||
    !f.contemporaneousCollection then some false
 else do
  let live ← possible f.transition
  if !live then return false
  let i ← f.firstIdentification
  if i > f.filing || i < f.origin.offense then none
  else if i < start then return false
  else (deadlineMet start f.anniversary i f.excludedPeriods).map Bool.not
def limited (f : File) (a : Nat) :=
 match deadlineMet a f.anniversary f.filing f.excludedPeriods with
 | none => Outcome.review
 | some true => .within
 | some false => match extension f a with
   | none => .review | some true => .exceptionOnly | some false => .outside
def assess (f : File) : Outcome :=
 if f.filing < f.origin.offense then .review else
 match classify f with
 | none => .review
 | some .murder => if f.deathBeforeFinding then .afterDeath else .review
 | some .corroboration =>
    if f.anniversary ≤ f.origin.offense then .review
    else if f.filing ≤ f.anniversary then .within
    else match evidenceGate f.anniversary f.filing f.proof with
      | some true => .corroborated | some false => .notCorroborated | none => .needsEvidence
 | some _ =>
    match trigger f.citation f.role f.origin with
    | none => .review
    | some a => if f.anniversary ≤ a then .review
                else if f.filing < a then .within else limited f a
-- Abstract such that the 15-year anniversary is day 5479. Day 0 is the offense.
def exampleFile : File :=
 ⟨"265/22",.principal,false,⟨0,false,0,none⟩,5481,5479,[],.postEnactment,
  some 5480,true,true,none,false⟩
theorem afterExpiry : assess exampleFile = .exceptionOnly ∧
 assess {exampleFile with firstIdentification:=some 5479} = .outside ∧
 assess {exampleFile with firstIdentification:=some 5478} = .outside := by decide
theorem filedInTime : assess {exampleFile with filing:=5479,firstIdentification:=none} =
 .within := by decide
theorem evidenceNecessary :
 assess {exampleFile with contemporaneousCollection:=false} = .outside ∧
 assess {exampleFile with statutoryAnalysisProved:=false} = .outside ∧
 assess {exampleFile with firstIdentification:=none} = .review := by decide
theorem noRevival :
 assess {exampleFile with transition:=.expiredBeforeEnactment} = .outside ∧
 assess {exampleFile with transition:=.liveAtTransition} = .exceptionOnly ∧
 assess {exampleFile with transition:=.unknown} = .review := by decide
theorem effectiveClock :
 assess {exampleFile with excludedPeriods:=[⟨500,501⟩]} = .outside ∧
 assess {exampleFile with excludedPeriods:=[⟨500,502⟩]} = .within := by decide
theorem invalidChronology :
 assess {exampleFile with firstIdentification:=some 5482} = .review ∧
 assess {exampleFile with filing:=5480,firstIdentification:=some 5480} = .exceptionOnly := by decide
theorem sameDurationDifferentScope :
 assess {exampleFile with citation:="265/24"} = .outside ∧
 assess {exampleFile with role:=.conspiracy} = .outside := by decide
theorem noSwitch (f : File) (h : classify f = some .corroboration) :
 assess f ≠ .exceptionOnly := by
 unfold assess
 rw [h]
 grind
theorem example27 :
 assess {exampleFile with citation:="265/22A",filing:=10000,anniversary:=9862, firstIdentification:=some 9900,proof:=some deficient} = .notCorroborated := by decide
-- A naive rule treats any late filing with matching evidence as timely.
-- Time coordinates here have already been adjusted for lawful exclusions.
def late (deadline identified filed : Nat) := decide (deadline < identified ∧ identified ≤ filed)
theorem lostGuard (d i f : Nat) (h : i ≤ f) :
 decide (d < f) ≠ late d i f ↔ i ≤ d ∧ d < f := by
 simp [late,h]
 grind
theorem earliest (d i f : Nat) (h : late d i f = true) : d + 1 ≤ f := by
 simp [late] at h
 omega
-- §64. Exact corporate monetary cases. Arrest of judgment lacks an explicit anchor in the last clause.
inductive Defect where | abatedForForm | reversedOnError | arrested | other deriving DecidableEq
def special64 (corporation timelyReturned monetaryPenalty sameCause : Bool) (mode : Defect)
 (yearAfter filing : Nat) : Option Bool :=
 if !corporation || !timelyReturned || !monetaryPenalty || !sameCause then some false
 else match mode with
 | .abatedForForm | .reversedOnError => some (decide (filing ≤ yearAfter))
 | .arrested => none
 | .other => some false
theorem replacement :
 special64 true true true true .abatedForForm 600 600 = some true ∧
 special64 true true true true .reversedOnError 600 601 = some false ∧
 special64 true true true true .arrested 600 600 = none ∧
 special64 true false true true .abatedForForm 600 600 = some false := by decide

#print axioms MA.Revision.afterExpiry
#print axioms MA.Revision.filedInTime
#print axioms MA.Revision.evidenceNecessary
#print axioms MA.Revision.noRevival
#print axioms MA.Revision.effectiveClock
#print axioms MA.Revision.invalidChronology
#print axioms MA.Revision.sameDurationDifferentScope
#print axioms MA.Revision.noSwitch
#print axioms MA.Revision.example27
#print axioms MA.Revision.lostGuard
#print axioms MA.Revision.earliest
#print axioms MA.Revision.replacement
end MA.Revision
