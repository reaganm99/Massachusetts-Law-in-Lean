import Std
namespace MA266A

structure Facility where
  offersOrPerformsAbortions : Bool
  hospitalOrGrounds : Bool
  buildingOrGrounds : Bool
  publicStreetToParkingUsed : Bool
  parkingOwnedOrLeased : Bool
def covered (x : Facility) := x.offersOrPerformsAbortions && !x.hospitalOrGrounds &&
  (x.buildingOrGrounds || x.publicStreetToParkingUsed || x.parkingOwnedOrLeased)
inductive Anchor where
  | abuttingDoor | sidewalkPathIntersection | driveway | other
  deriving DecidableEq
def correctAnchor (a : Anchor) (abuts streetToParking : Bool) :=
  match a with
  | .abuttingDoor => abuts
  | .sidewalkPathIntersection => !abuts
  | .driveway => streetToParking
  | .other => false

structure Order where
  place : Facility
  authorizedOfficer : Bool
  businessWhenIssued : Bool
  substantialImpedimentByRecipientToday : Bool
  atEntranceOrDrivewayAccessOrDeparture : Bool
  written : Bool
  statesConduct : Bool
  statesArrestProsecutionAndImmediateWithdrawal : Bool
  statesMinimum25 : Bool
  statesEarlierOfEightHoursOrClosing : Bool
  boundaryMarked25 : Bool
  postedOutsideABC : Bool
  minutesToCloseAtIssue : Nat

def issueGate (o : Order) := covered o.place && o.authorizedOfficer && o.businessWhenIssued &&
  o.substantialImpedimentByRecipientToday && o.atEntranceOrDrivewayAccessOrDeparture &&
  o.boundaryMarked25 && o.postedOutsideABC && decide (0 < o.minutesToCloseAtIssue)
def valid (o : Order) := issueGate o && o.written && o.statesConduct &&
  o.statesArrestProsecutionAndImmediateWithdrawal && o.statesMinimum25 &&
  o.statesEarlierOfEightHoursOrClosing
def duration (o : Order) := min 480 o.minutesToCloseAtIssue
def effective (o : Order) (elapsed : Nat) := valid o && decide (elapsed < duration o)
def breachC (o : Order) (elapsed : Nat) (noncompliance : Option Bool) : Option Bool :=
  if effective o elapsed then noncompliance else some false
-- Conservative spatial test. The 25-foot boundary itself and wider orders require review.
def stayed25 (a : Anchor) (abuts drive : Bool) (inches : Nat)
    (standardOrder : Bool) : Option Bool :=
  if !correctAnchor a abuts drive || !standardOrder || inches == 300 then none
  else some (decide (inches < 300))
-- Historical geometry only, never used as a current offense.
def oldGeometry (dInches : Nat) (inExtendedRectangle : Bool) :=
  decide (dInches < 420) || inExtendedRectangle

def clinic : Facility := ⟨true,false,true,false,false⟩
def proper : Order := ⟨clinic,true,true,true,true,true,true,true,true,true,true,true,600⟩
def near := stayed25 .abuttingDoor true false 240 true

theorem hospital_excluded : covered {clinic with hospitalOrGrounds := true} = false := by decide
theorem leased_lot : covered ⟨true,false,false,false,true⟩ = true ∧
    covered ⟨true,false,false,false,false⟩ = false := by decide
theorem proximity_not_conduct :
    oldGeometry 240 false = true ∧ near = some true ∧
    breachC {proper with substantialImpedimentByRecipientToday := false} 1 near = some false := by decide
theorem thirty_feet : oldGeometry 360 false = true ∧
    breachC proper 1 (stayed25 .abuttingDoor true false 360 true) = some false := by decide
theorem boundary_open : stayed25 .abuttingDoor true false 300 true = none ∧
    stayed25 .abuttingDoor false false 240 true = none ∧
    stayed25 .sidewalkPathIntersection false false 240 true = some true := by decide
theorem notice_not_order :
    breachC {proper with written := false} 1 near = some false ∧
    breachC {proper with postedOutsideABC := false} 1 near = some false ∧
    breachC {proper with boundaryMarked25 := false} 1 near = some false := by decide
theorem finding_alone : issueGate proper = true ∧
    valid {proper with statesConduct := false} = false := by decide
theorem exact_window (o : Order) (t : Nat) :
    effective o t = true ↔ valid o = true ∧ t < 480 ∧ t < o.minutesToCloseAtIssue := by
  simp [effective,duration,Nat.lt_min]
theorem expired (o : Order) (t : Nat) (n : Option Bool) (h : 480 ≤ t ∨ o.minutesToCloseAtIssue ≤ t) :
    breachC o t n = some false := by
  have ne : effective o t ≠ true := by
    intro e
    have p := (exact_window o t).mp e
    omega
  simp [breachC,ne]
theorem closing_first :
    breachC {proper with minutesToCloseAtIssue := 30} 29 near = some true ∧
    breachC {proper with minutesToCloseAtIssue := 30} 30 near = some false := by decide
theorem eight_hours_first : breachC proper 479 near = some true ∧
    breachC proper 480 near = some false := by decide
theorem uncertain_compliance : breachC proper 1 none = none := by decide

end MA266A

#print axioms MA266A.hospital_excluded
#print axioms MA266A.leased_lot
#print axioms MA266A.proximity_not_conduct
#print axioms MA266A.thirty_feet
#print axioms MA266A.boundary_open
#print axioms MA266A.notice_not_order
#print axioms MA266A.finding_alone
#print axioms MA266A.exact_window
#print axioms MA266A.expired
#print axioms MA266A.closing_first
#print axioms MA266A.eight_hours_first
#print axioms MA266A.uncertain_compliance
