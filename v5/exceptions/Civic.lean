import Std
namespace MA.Civic

-- §51:35. "omitted" denotes a missing voter record.
def coverage (boston specialLaw : Bool) := boston || !specialLaw
def compareDuty (boston specialLaw omitted : Bool) := coverage boston specialLaw && omitted
def enterDuty (boston specialLaw omitted satisfiedPriorEntitlement : Bool) :=
 compareDuty boston specialLaw omitted && satisfiedPriorEntitlement
def timelyEntry (day nextPrimaryOrElection : Nat) := decide (day ≤ nextPrimaryOrElection)
def attestation (covered entryOrCorrection : Bool) := covered && entryOrCorrection
theorem priority (s : Bool) : coverage true s = true := rfl
theorem cityPair : enterDuty true true true true ∧ ¬ enterDuty false true true true := by decide
theorem compareBefore : compareDuty false false true ∧ ¬ enterDuty false false true false := by decide
theorem inclusive (d : Nat) : timelyEntry d d = true := by simp [timelyEntry]
theorem correction : attestation true true ∧ ¬ attestation false true := by decide

-- §59:75. Calendar dates are independently supplied (no equivalence months = days).
structure Omission where
 personal : Bool
 unintentional : Bool
 clerical : Bool
 processing : Bool
 goodFaith : Bool
 examination31A : Bool
def ordinary (o : Omission) := o.unintentional && (o.clerical || o.processing || o.goodFaith)
def audit (o : Omission) := o.personal && o.examination31A
def assess (o : Omission) := ordinary o || audit o
structure TaxYear where
 march22 : Nat
 june20 : Nat
 june30 : Nat
 mailed : Nat
 duePlus42Months : Nat
 filedPlus42Months : Option Nat
def auditLimit (y : TaxYear) := y.filedPlus42Months.map (max y.duePlus42Months)
def ordinaryLimit (y : TaxYear) := max y.june20 (y.mailed + 90)
def cutoff (o : Omission) (y : TaxYear) :=
 if !assess o then none else if audit o then auditLimit y else some (ordinaryLimit y)
def reportLimit (y : TaxYear) := if y.march22 < y.mailed then y.mailed + 100 else y.june30
def collection (listed warrantDelivered collected paidOver : Bool) :=
 listed && warrantDelivered && collected && paidOver
def invalidSolelyByExcess (_exceeded : Bool) := false
def exampleTax : TaxYear := ⟨0,90,100,1,1250,some 1300⟩
def assessment : Omission := ⟨true,false,false,false,false,true⟩
theorem examBasis : assess assessment ∧ ¬ ordinary assessment := by decide
theorem realty : ¬ assess {assessment with personal := false} := by decide
theorem precedence : cutoff {assessment with unintentional := true,clerical := true} exampleTax = some 1300 := by decide
theorem unresolvedFiling : cutoff assessment {exampleTax with filedPlus42Months := none} = none := by decide
theorem mailAfter : ordinaryLimit exampleTax = 91 ∧ reportLimit exampleTax = 101 := by decide
theorem twoTimelines (y : TaxYear) (h : y.june20 = y.march22 + 90) (k : y.june30 = y.march22 + 100) :
 reportLimit y = ordinaryLimit y + 10 := by
 unfold reportLimit ordinaryLimit
 split <;> omega
theorem noMaxConflict (y : TaxYear) : y.june20 ≤ ordinaryLimit y ∧ y.mailed + 90 ≤ ordinaryLimit y := by
 unfold ordinaryLimit; omega
theorem collectionDistinct : ¬ collection true true true false := by decide
theorem safeHarbor : invalidSolelyByExcess true = false := rfl

-- §82:34
inductive Use where
 | horse | bike | nonsteamRail | steamRail | drain | sewer | electric | treesGrass | planting | unrelated
 deriving DecidableEq
def listed : Use → Bool
 | .steamRail | .unrelated => false
 | _ => true
def mayReserve (currentAcceptance earlierEquivalent authorized betweenLines : Bool) (use : Use) :=
 (currentAcceptance || earlierEquivalent) && authorized && betweenLines && listed use
def travelerRights (pedestrian injuredByRailCar onSuchRailSpace : Bool) :=
 pedestrian && injuredByRailCar && onSuchRailSpace
theorem previousLaw : mayReserve false true true true .bike := by decide
theorem railSplit : mayReserve true false true true .nonsteamRail ∧ ¬ mayReserve true false true true .steamRail := by decide
theorem pedestrian : travelerRights true true true ∧ ¬ travelerRights true true false := by decide

-- §156D:4.02
def properApplication (delivered applicantName applicantAddress proposedName : Bool) :=
 delivered && applicantName && applicantAddress && proposedName
def reserveDuty (proper available : Bool) := proper && available
def extendDuty (reserved applicant written : Bool) (ordinal : Nat) :=
 reserved && applicant && written && decide (1 ≤ ordinal ∧ ordinal ≤ 60)
def reservedThrough (extendsOnce : Bool) : Nat := if extendsOnce then 120 else 60
def transfer (holder delivered signed namesTransferee address : Bool) :=
 holder && delivered && signed && namesTransferee && address
theorem mandatory : reserveDuty (properApplication true true true true) true := by decide
theorem requestBoundary : extendDuty true true true 60 ∧ ¬ extendDuty true true true 61 := by decide
theorem extensionLength : reservedThrough true = reservedThrough false + 60 := by decide
theorem noRolling : ¬ extendDuty true true true 90 := by decide
theorem addressRequirement : ¬ transfer true true true true false := by decide

-- §281:3 addresses only revival by this Act's repeal.
inductive Prior where | repealedLaw | supersededLaw | abolishedOffice | other deriving DecidableEq
def blocksRevival (byThisAct : Bool) (p : Prior) := byThisAct && p != .other
theorem superseded : blocksRevival true .supersededLaw ∧ blocksRevival true .abolishedOffice := by decide
theorem limited (p : Prior) : blocksRevival false p = false := rfl

#print axioms MA.Civic.priority
#print axioms MA.Civic.cityPair
#print axioms MA.Civic.compareBefore
#print axioms MA.Civic.inclusive
#print axioms MA.Civic.correction
#print axioms MA.Civic.examBasis
#print axioms MA.Civic.realty
#print axioms MA.Civic.precedence
#print axioms MA.Civic.unresolvedFiling
#print axioms MA.Civic.mailAfter
#print axioms MA.Civic.twoTimelines
#print axioms MA.Civic.noMaxConflict
#print axioms MA.Civic.collectionDistinct
#print axioms MA.Civic.safeHarbor
#print axioms MA.Civic.previousLaw
#print axioms MA.Civic.railSplit
#print axioms MA.Civic.pedestrian
#print axioms MA.Civic.mandatory
#print axioms MA.Civic.requestBoundary
#print axioms MA.Civic.extensionLength
#print axioms MA.Civic.noRolling
#print axioms MA.Civic.addressRequirement
#print axioms MA.Civic.superseded
#print axioms MA.Civic.limited
end MA.Civic
