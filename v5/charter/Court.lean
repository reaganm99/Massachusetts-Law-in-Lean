import Std
namespace MACharter
structure Division where
  yes : Nat
  voting : Nat
  roll : Bool := true
def majority (d : Division) := d.yes ≤ d.voting && 2*d.yes > d.voting
def twoThirds (d : Division) := d.voting > 0 && d.yes ≤ d.voting && 3*d.yes ≥ 2*d.voting
def recorded (d : Division) := d.roll && twoThirds d
def both (s h : Division) := recorded s && recorded h
def quorum (present members : Nat) := present ≤ members && 2*present > members
def oldQuorum (senate : Bool) (present : Nat) := decide (present ≥ if senate then 16 else 60)
-- @ 18460 18471 18401|The former fixed chamber minima can fail the majority quorum test|Illustrative membership 40 and 160, not historical counts
theorem changedQuorum : oldQuorum true 16 = true ∧ oldQuorum false 60 = true ∧
    quorum 16 40 = false ∧ quorum 60 160 = false ∧ quorum 21 40 = true := by decide
def mayProceed (present members : Nat) (adjournDayOrCompel : Bool) :=
  quorum present members || (0 < present && present < members && adjournDayOrCompel)
def selfAdjourn (days : Nat) := decide (days ≤ 2)
def recess (modern concurrent : Bool) (totalDays lastAssemblyDay : Nat) :=
  concurrent && totalDays ≤ 30 && (modern || lastAssemblyDay ≤ 60)
-- @ 18401 18457 18470|Subquorum adjournment exception is narrower than the separate chamber two-day limit|Daily adjournment or compulsory attendance only
theorem daily : mayProceed 10 40 false = false ∧ mayProceed 10 40 true = true ∧
    selfAdjourn 2 = true ∧ selfAdjourn 3 = false := by decide
-- @ 18316 18289|Concurrent recesses retain the aggregate thirty-day cap while losing the old sixtieth-day endpoint|Concurrent votes required
theorem recessLimit : recess true true 30 61 = true ∧ recess false true 30 61 = false ∧
    recess true true 31 60 = false := by decide
def disagreement (housesDisagree governorCouncilAdvice publicGood : Bool) (days : Nat) :=
  housesDisagree && governorCouncilAdvice && publicGood && days ≤ 90
-- @ 18481|Inter-house disagreement allows a separate ninety-day executive route|Council advice and public good findings assumed
theorem ninety : disagreement true true true 90 = true ∧ disagreement true true true 91 = false ∧
    disagreement false true true 30 = false := by decide
def interval (biennial repealed : Bool) := if biennial && !repealed then 2 else 1
-- @ 18446 18336 18340|Repeal of the biennial provision restores the annual meeting interval|No assertion of continued May meeting date
theorem annual : interval false false = 1 ∧ interval true false = 2 ∧ interval true true = 1 := by decide
def bill (money originHouse senateApproved houseApproved : Bool) :=
  (!money || originHouse) && senateApproved && houseApproved
-- @ 18446 18469|Senate concurrence cannot repair money bill origination, either branch can block|Money bill classification supplied
theorem originate : bill true false true true = false ∧ bill true true false true = false ∧
    bill true true true true = true := by decide
def limit (modern : Bool) := if modern then 10 else 5
def pocket (modern objects unapproved prevented : Bool) (adjournedDay : Nat) :=
  objects && unapproved && prevented && adjournedDay ≤ limit modern
def recommend (modern secondReturn : Bool) (day : Nat) := !secondReturn && day ≤ limit modern
def itemLaw (transmittedDays : Option Nat) (adjournmentPrevented overridePassed : Bool) :=
  if transmittedDays.any (fun n => n ≤ 10) then overridePassed else !adjournmentPrevented
def overridePass (origin other : Division) (objectionsEntered namesPublic : Bool) :=
  objectionsEntered && namesPublic && both origin other
-- @ 18309 18359 18447|Day-seven obstructive adjournment enters the replacement exception to default enactment|Counted legal days supplied
theorem adjournment : pocket false true true true 7 = false ∧ pocket true true true true 7 = true ∧
    pocket true true true false 7 = false := by decide
-- @ 18321 18359|The longer amendment-return window preserves the one-return restriction|Return to originating chamber assumed
theorem onceOnly : recommend false false 7 = false ∧ recommend true false 7 = true ∧
    recommend true true 7 = false := by decide
-- @ 18359 18327|Appropriation items without timely reasons survive unless adjournment blocked transmission|Disapproved amount only, current ten-day rule
theorem itemEffect : itemLaw (some 11) false false = true ∧ itemLaw none true false = false ∧
    itemLaw (some 10) false false = false := by decide
-- @ 18447|Even unanimous override votes do not satisfy the public record requirement without names|First chamber denominator treated as supplied
theorem recordedOverride (s h : Division) : overridePass s h true false = false := by simp [overridePass]
def impeachment (houseAccuses commonwealthOfficer misconduct senateTries membersSworn : Bool) :=
  houseAccuses && commonwealthOfficer && misconduct && senateTries && membersSworn
def judgmentWithin (removes disqualifies additionalPunishment : Bool) :=
  (removes || disqualifies) && !additionalPunishment
-- @ 18459 18468|House charge and sworn Senate trial are distinct from any further criminal punishment|Separate indictment remains possible
theorem trial : impeachment true true true true false = false ∧ impeachment true true true true true = true ∧
    judgmentWithin true true true = false := by decide
def contempt (outsider misconductInPresence : Bool) (days : Nat) :=
  outsider && misconductInPresence && days ≤ 30
def choosesOfficer (senate choosesPresident : Bool) := senate == choosesPresident
-- @ 18472 18473 18458|Parallel chamber authority has a thirty-day contempt ceiling and different presiding officers|Only outsider misconduct in presence
theorem chambers : contempt true true 30 = true ∧ contempt true true 31 = false ∧
    choosesOfficer true true = true ∧ choosesOfficer false true = false := by decide
def barredAppointment (duringElectedTerm created raisedPay : Bool) :=
  duringElectedTerm && (created || raisedPay)
def additionalPayBar (recessCommission examiningGeneralRevision : Bool) := recessCommission && !examiningGeneralRevision
def adjustYear (year : Nat) := year ≥ 2001 && year % 2 == 1
def baseNumerator (base newMedian : Nat) := base*newMedian
-- @ 18330 18306|Biennial base adjustment is distinct from the recess pay ban and the higher-paid office restriction|Rate uses governor findings, rounding omitted
theorem pay : adjustYear 2001 = true ∧ adjustYear 2002 = false ∧
    barredAppointment true false true = true ∧ additionalPayBar true true = false := by decide
def heardAndReported (hearing report : Nat) := hearing ≤ 30 && hearing ≤ report && report ≤ hearing+10
def reorg (elapsed : Nat) (prorogued : Bool) (s h : Division) :=
  elapsed ≥ 60 && !prorogued && !majority s && !majority h
def oldDepartmentCap (under66 : Bool) (departmentCount : Nat) : Option Bool :=
  if under66 then some (decide (departmentCount ≤ 20)) else none
-- @ 18331 18352|Prior twenty-department rule displaced, one chamber majority can defeat reorganization|Plan regularity assumed, no inference of unlimited departments
theorem plan : oldDepartmentCap true 21 = some false ∧ oldDepartmentCap false 21 = none ∧
    reorg 60 false ⟨1,2,true⟩ ⟨2,3,true⟩ = false ∧
    reorg 60 false ⟨1,2,true⟩ ⟨1,2,true⟩ = true ∧ heardAndReported 30 41 = false := by decide
end MACharter
#print axioms MACharter.changedQuorum
#print axioms MACharter.daily
#print axioms MACharter.recessLimit
#print axioms MACharter.ninety
#print axioms MACharter.annual
#print axioms MACharter.originate
#print axioms MACharter.adjournment
#print axioms MACharter.onceOnly
#print axioms MACharter.itemEffect
#print axioms MACharter.recordedOverride
#print axioms MACharter.trial
#print axioms MACharter.chambers
#print axioms MACharter.pay
#print axioms MACharter.plan
