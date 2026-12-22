import Std
namespace MA.Services25
-- 701 CMR 4.03, two-state companies with a designated maximum-revenue affiliate from each state.
def home (ma other : Nat) (carrier authority : Bool) : Option Bool :=
  if !(carrier && authority) then some false else
  if ma = other then none else some (decide (other < ma))
theorem revenue (n : Nat) : home n n true true = none ∧
    home (n+1) n true true = some true ∧ home n (n+1) true true = some false ∧
    home (n+1) n true false = some false := by simp [home]

-- 702 CMR. A hearing, a discretionary waiver and the effect of a permit denial are different.
inductive Hearing where | suspension | approachDenial | investigation | statutoryRequest
def adjudicate (formalDecision : Bool) : Hearing → Bool
  | .investigation => formalDecision
  | _ => true
theorem hearingType : adjudicate false .approachDenial ∧ adjudicate false .suspension ∧
    ¬ adjudicate false .investigation ∧ adjudicate true .investigation := by decide
def waiver (requiredByLaw consistent noInterference publicSafe hardship requestValid : Bool) :=
  !requiredByLaw && consistent && noInterference && publicSafe && hardship && requestValid
theorem hardshipInsufficient : waiver false true true true true true ∧
    ¬ waiver true true true true true true ∧ ¬ waiver false true false true true true ∧
    ¬ waiver false true true false true true := by decide
def meet (schedule allEvents priorPermit : Bool) := schedule && allEvents && priorPermit
theorem permission : ¬ meet true true false ∧ ¬ meet true false true ∧ meet true true true := by decide
def deviation (emergency necessary written explained : Bool) (days : Nat) :=
  (emergency && necessary,written && explained && decide (days ≤ 7))
theorem independentReview : deviation true true true true 8 = (true,false) ∧
    deviation true false true true 7 = (false,true) := by decide
def exclusion (privateArea massport federal notified safe standards : Bool) :=
  (privateArea || massport || federal,
    privateArea && !(notified && safe && standards))
theorem privateDuties : exclusion true false false false true true = (true,true) ∧
    exclusion true false false true true true = (true,false) ∧
    exclusion false true false false false false = (true,false) := by decide
inductive Reporter where | outside | command | substitute
  deriving DecidableEq
def report (inMA pilotRequired craftRequired incapacitated accident serious defect : Bool) :=
  if inMA || pilotRequired || craftRequired then
    (if incapacitated then Reporter.substitute else Reporter.command,
      accident && (serious || defect))
  else (Reporter.outside,false)
theorem substitution : report false false true true true false true = (.substitute,true) ∧
    report true false false false false false false = (.command,false) ∧
    report false false false true true true true = (.outside,false) := by decide

-- 703 CMR. Separate number of charges from the posted prices for each session.
def charges (completed initialReentries : Nat) := completed+initialReentries
def evasion (act attempt intent : Bool) := (act || attempt) && intent
theorem sessions (n : Nat) : charges 1 (n+1) = charges 1 n + 1 ∧
    evasion false true true ∧ ¬ evasion true false false := by simp [charges,evasion,Nat.add_assoc]
def employee (state authority thirdParty manager secretary ethics : Bool) :=
  (!state && !authority && (!thirdParty || (manager && secretary)),ethics)
theorem outsideCompensation :
    employee false false true true true false = (true,false) ∧
    employee false false true true false true = (false,true) ∧
    employee true false false true true true = (false,true) := by decide
inductive Request where | adoptOrAmend | repeal | ruling
def content (text precise facts legalQuestion : Bool) : Request → Bool
  | .adoptOrAmend => text
  | .repeal => precise
  | .ruling => facts && legalQuestion
theorem differentPetitions : content false true true false .repeal ∧
    ¬ content false true true false .adoptOrAmend ∧ ¬ content false true true false .ruling := by decide
-- Validated lookback history: each Boolean represents a prior event within the legal period.
def priors (events : List Bool) := (events.filter id).length
def baseFine (priorCount : Nat) :=
  if priorCount = 0 then 0 else if priorCount < 4 then 50 else 100
def fare (fraud : Bool) (n : Nat) :=
  (decide (n = 0),fraud,if fraud then baseFine n + baseFine n / 2 else baseFine n)
theorem lookback (h : List Bool) :
    fare true (priors (false::h)) = fare true (priors h) ∧
    fare true 0 = (true,true,0) ∧ fare false 3 = (false,false,50) ∧
    fare true 3 = (false,true,75) ∧ fare true 4 = (false,true,150) := by
  simp [priors,fare,baseFine]
theorem fraudRatio (n : Nat) :
    2*(fare true n).2.2 = 3*(fare false n).2.2 := by
  by_cases h : n = 0
  · simp [fare,baseFine,h]
  · by_cases k : n < 4 <;> simp [fare,baseFine,h,k]
-- Camera records: specific unredacted restriction adds to general court-order restrictions.
def camera (statutory liability order privateImage owner : Bool) :=
  ((statutory || order) && (!privateImage || owner),
    (liability || order) && (!privateImage || owner))
def retention (days : Nat) (required necessary : Bool) :=
  decide (120 < days) && !required && !necessary
theorem orderInsufficient (s l : Bool) :
    camera s l true true false = (false,false) ∧
    camera true false false false false = (true,false) ∧
    retention 121 false false ∧ ¬ retention 121 false true ∧ ¬ retention 120 false false := by
  simp [camera,retention]
end MA.Services25
#print axioms MA.Services25.revenue
#print axioms MA.Services25.hearingType
#print axioms MA.Services25.hardshipInsufficient
#print axioms MA.Services25.permission
#print axioms MA.Services25.independentReview
#print axioms MA.Services25.privateDuties
#print axioms MA.Services25.substitution
#print axioms MA.Services25.sessions
#print axioms MA.Services25.outsideCompensation
#print axioms MA.Services25.differentPetitions
#print axioms MA.Services25.lookback
#print axioms MA.Services25.fraudRatio
#print axioms MA.Services25.orderInsufficient
