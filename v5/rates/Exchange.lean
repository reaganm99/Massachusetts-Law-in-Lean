import Std
namespace MA.Exchange
-- Separate 2019 and 2027 snapshots. Dates are ordered YYYYMMDD keys on valid calendar dates.
inductive Edition where | old | future deriving DecidableEq
inductive Hospital where | acute | psych deriving DecidableEq
inductive Reading where | schedule | clause | both deriving DecidableEq
def reportPurpose (v : Edition) (extraReporting : Bool) :=
 !extraReporting || v == .future
def adtDates : Edition → Hospital → Option (Nat × Nat × Nat × Nat)
 | .old, .acute => some (20200101,20200701,20200701,30000)
 | .old, .psych => none
 | .future, .acute => some (20210401,20211001,20211001,30000)
 | .future, .psych => some (20280101,20280101,20300701,10000)
-- Annual schedule amount exposed under a hypothetical reading. Zero means this branch is off.
-- An unlisted category remains none. Actual discretionary assessment is outside this model.
def exposure (v : Edition) (h : Hospital) (r : Reading) (date : Nat)
    (failed coveredByWaiver : Bool) : Option Nat := do
 let (_,tab,body,usd) ← adtDates v h
 let start := match r with
 | .schedule => tab
 | .clause => body
 | .both => max tab body
 return if failed && !coveredByWaiver && decide (start ≤ date) then usd else 0

theorem exactGap (t : Nat) (failure waiver : Bool) :
 exposure .future .psych .schedule t failure waiver ≠ exposure .future .psych .clause t failure waiver ↔
 failure = true ∧ waiver = false ∧ 20280101 ≤ t ∧ t < 20300701 := by
 cases failure <;> cases waiver <;> simp [exposure, adtDates] <;> split <;> split <;> omega
theorem jointRule (t : Nat) (failure waiver : Bool) :
 exposure .future .psych .both t failure waiver = exposure .future .psych .clause t failure waiver := by rfl
theorem acuteStable (v : Edition) (t : Nat) (f w : Bool) :
 exposure v .acute .schedule t f w = exposure v .acute .clause t f w := by cases v <;> rfl
theorem witness :
 exposure .future .psych .schedule 20290101 true false = some 10000 ∧
 exposure .future .psych .clause 20290101 true false = some 0 := by decide
theorem neverBackfill : adtDates .old .psych = none ∧ ¬ reportPurpose .old true := by decide
theorem boundary : exposure .future .psych .clause 20300701 true false = some 10000 := by decide

inductive Provider where | acute | large | medium | largeCH | smallCH | excluded deriving DecidableEq
def practice (outpatientMA community behavioralPrimary : Bool) (juneCount : Nat) :=
 if !outpatientMA || community || behavioralPrimary then Provider.excluded
 else if juneCount > 50 then .large else if juneCount ≥ 10 then .medium else .excluded
def center (qualifies : Bool) (juneCount : Nat) :=
 if !qualifies then Provider.excluded else if juneCount ≥ 10 then .largeCH else .smallCH
def yearFour : Provider → Option (Nat × Nat)
 | .acute => some (20200101,30000)
 | .large => some (20210101,20000)
 | .medium | .largeCH => some (20210101,5000)
 | .smallCH => some (20220101,1000)
 | .excluded => none
structure Use where
 anyOther : Bool
 peerSent : Bool
 peerReceived : Bool
 narrative : Bool
def connection (y : Nat) (u : Use) : Option Bool :=
 match y with
 | 1 => some (u.narrative && (u.anyOther || u.peerSent || u.peerReceived))
 | 2 => some (u.narrative && (u.peerSent || u.peerReceived))
 | 3 => some (u.narrative && u.peerSent && u.peerReceived)
 | _ => none
def potential (org : Provider) (t : Nat) (unmet waiver : Bool) : Option Nat := do
 let (start,fee) ← yearFour org
 return if unmet && !waiver && decide (t ≥ start) then fee else 0
def renewal (request expiry : Nat) := decide (request + 30 ≤ expiry)
def timelySupplement (requested provided : Nat) := decide (requested ≤ provided ∧ provided ≤ requested + 60)
def appealReceived (finalDate board agency : Nat) :=
 decide (finalDate ≤ board ∧ finalDate ≤ agency ∧ max board agency ≤ finalDate + 30)

theorem practiceBand (n : Nat) : practice true false false n = .medium ↔ 10 ≤ n ∧ n ≤ 50 := by
 simp [practice]; split <;> simp_all <;> split <;> simp_all <;> omega
theorem step : yearFour (practice true false false 50) = some (20210101,5000) ∧
 yearFour (practice true false false 51) = some (20210101,20000) := by decide
theorem exclusion (n : Nat) : practice true true false n = .excluded := by rfl
theorem centerThreshold : center true 9 = .smallCH ∧ center true 10 = .largeCH := by decide
theorem narrow : connection 2 ⟨false,true,false,true⟩ = some true ∧ connection 3 ⟨false,true,false,true⟩ = some false := by decide
theorem late : potential .smallCH 20211231 true false = some 0 ∧ potential .smallCH 20220101 true false = some 1000 := by decide
theorem waiver : potential .acute 20220101 true true = some 0 := by decide
theorem renewalMonth : renewal 70 100 ∧ ¬ renewal 71 100 := by decide
theorem supplement : timelySupplement 10 70 ∧ ¬ timelySupplement 10 71 := by decide
theorem bothReceived (t b a : Nat) : appealReceived t b a ↔ t ≤ a ∧ a ≤ t+30 ∧ t ≤ b ∧ b ≤ t+30 := by
 simp [appealReceived]; omega


#print axioms MA.Exchange.exactGap
#print axioms MA.Exchange.jointRule
#print axioms MA.Exchange.acuteStable
#print axioms MA.Exchange.witness
#print axioms MA.Exchange.neverBackfill
#print axioms MA.Exchange.boundary
#print axioms MA.Exchange.practiceBand
#print axioms MA.Exchange.step
#print axioms MA.Exchange.exclusion
#print axioms MA.Exchange.centerThreshold
#print axioms MA.Exchange.narrow
#print axioms MA.Exchange.late
#print axioms MA.Exchange.waiver
#print axioms MA.Exchange.renewalMonth
#print axioms MA.Exchange.supplement
#print axioms MA.Exchange.bothReceived
end MA.Exchange
