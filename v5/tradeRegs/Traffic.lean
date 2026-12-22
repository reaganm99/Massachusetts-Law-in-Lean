import Std
namespace MA.TradeRegs

-- 700 CMR
def appeal11 (invoice received notified : Nat) :=
  decide (invoice ≤ received ∧ received ≤ invoice+120 ∧ received ≤ notified ∧ notified ≤ received+60)
def appeal7 (arrival processing : Nat) := decide (arrival ≤ 120 ∧ processing ≤ 60)
theorem clocks (x y : Nat) :
    (appeal11 0 x (x+y) = appeal7 x y) ∧
    (appeal7 x y = true → x+y ≤ 180) ∧ appeal7 121 59 = false := by
  constructor
  · apply Bool.eq_iff_iff.mpr; simp [appeal11,appeal7]
  · simp [appeal7]; omega
def highway (complete : Option Nat) (issued : Nat) (written : Bool) :=
  complete.map fun d => written && decide (d ≤ issued ∧ issued ≤ d+10)
theorem receipt : highway none 20 true = none ∧ highway (some 10) 20 true = some true ∧
    highway (some 0) 20 true = some false := by decide
def venture (months : Nat) (writtenEnd : Bool) := decide (months < 12) && !writtenEnd
theorem withdrawal : venture 11 true = false ∧ venture 11 false = true ∧ venture 12 false = false := by decide
def aggregate (ownership name : Bool) (days : Nat) := (ownership || name) && decide (days > 30)
theorem manufacturer : aggregate true false 30 = false ∧ aggregate false true 31 = true := by decide
def intent (lead : Nat) (written copy : Bool) := decide (5 ≤ lead) && (!written || copy)
theorem copies : intent 5 true false = false ∧ intent 5 false false = true ∧ intent 4 true true = false := by decide
def abandoned (months : Nat) (neglected missing : Bool) := decide (3 ≤ months) || neglected || missing
theorem banner : abandoned 2 true false = true ∧ abandoned 2 false false = false ∧
    abandoned 3 false false = true := by decide
def rail (benefit growth independent operating : Bool) (years : Nat) :=
  (benefit || growth) && independent && !operating && decide (20 ≤ years)
theorem irap : rail false true true false 20 = true ∧ rail true true true true 25 = false ∧
    rail true true false false 20 = false := by decide
def citation (possible : Bool) (mailed court : Nat) := (possible || decide (mailed ≤ 15),decide (court ≤ 2))
theorem twoCopies : citation false 15 3 = (true,false) ∧ citation false 16 2 = (false,true) := by decide
def speedRoad (limit volume : Nat) := decide (45 ≤ limit ∧ volume < 4000)
theorem lowTraffic : speedRoad 45 4000 = false ∧ speedRoad 45 3999 = true ∧ speedRoad 44 50 = false := by decide
def trailer (noPower axles air drawn : Bool) (borne gross : Nat) :=
  noPower && axles && air && drawn && decide (95*gross ≤ 100*borne)
theorem weightGate : trailer true true true true 95 100 = true ∧ trailer true true true true 94 100 = false ∧
    trailer true false true true 99 100 = false := by decide
def flashes (perMinute : Nat) := decide (50 ≤ perMinute ∧ perMinute ≤ 60)
theorem signal (n : Nat) : flashes n = true ↔ ∃ k : Nat, k ≤ 10 ∧ n = k+50 := by
  simp [flashes]
  constructor
  · intro h; exact ⟨n-50, by omega, by omega⟩
  · rintro ⟨k,h,rfl⟩; omega

-- 740 CMR
def bridge (advertise solicit sell distribute priorWritten : Bool) :=
  (advertise || solicit || sell || distribute) && !priorWritten
theorem solicitation : bridge false true false false false = true ∧ bridge true false false true true = false := by decide
def executive (valid : Bool) (days : Nat) (petitioners : Bool) :=
  valid && (!petitioners || decide (30 < days))
theorem schedules : executive true 30 false = true ∧ executive true 30 true = false ∧
    executive true 31 true = true := by decide
def helicopter (turning moving : Bool) (minimumFeet : Nat) :=
  turning && moving && decide (minimumFeet < 50)
theorem clearArea : helicopter true true 49 = true ∧ helicopter true true 50 = false := by decide
def carts (emergency : Bool) (inches : Nat) : Option Nat :=
  if emergency || inches == 120 then none else some (if inches < 120 then 6 else 4)
theorem gap : carts false 119 = some 6 ∧ carts false 120 = none ∧ carts false 121 = some 4 ∧
    carts true 119 = none := by decide
def newspapers (lead weeks outlets : Nat) :=
  decide (30 ≤ lead ∧ 3 ≤ weeks ∧ 2 ≤ outlets)
theorem groundFees : newspapers 30 3 2 = true ∧ newspapers 45 3 1 = false ∧ newspapers 29 4 3 = false := by decide
def entrant (operationsLastYear : Nat) := decide (operationsLastYear = 0)
def bos (civil atBos landing takeoff : Bool) := civil && atBos && (landing || takeoff)
theorem distinction : entrant 1 = false ∧ entrant 0 = true ∧ bos true true false true = true ∧
    bos false true true false = false := by decide
def hanscom (night : Bool) (weight days : Nat) : Option (Nat × Bool) :=
  if night then some (if weight ≤ 12500 then 30 else 220,decide (days ≤ 30)) else none
theorem baseRate : hanscom true 12500 30 = some (30,true) ∧ hanscom true 12501 31 = some (220,false) := by decide
def recommended (written documented : Bool) (days : Nat) := written && documented && decide (90 ≤ days)
theorem agreement : recommended true true 89 = false ∧ recommended true true 90 = true ∧
    recommended true false 120 = false := by decide
def fines (prior : Nat) : Option (Nat × Nat) :=
  if prior = 0 then none else if prior = 1 then some (50,150) else some (150,250)
theorem sharedEndpoint : fines 1 = some (50,150) ∧ fines 2 = some (150,250) := by decide
def loss (negligent first : Bool) : Option Nat :=
  if negligent && first then some 50 else none
theorem credential : loss false true = none ∧ loss true true = some 50 := by decide
def danger (owned operated actual likely injuryRisk : Bool) :=
  (owned || operated) && (actual || likely) && !injuryRisk
theorem riskException : danger false true false true false = true ∧
    danger true true true true true = false := by decide
end MA.TradeRegs
#print axioms MA.TradeRegs.clocks
#print axioms MA.TradeRegs.receipt
#print axioms MA.TradeRegs.withdrawal
#print axioms MA.TradeRegs.manufacturer
#print axioms MA.TradeRegs.copies
#print axioms MA.TradeRegs.banner
#print axioms MA.TradeRegs.irap
#print axioms MA.TradeRegs.twoCopies
#print axioms MA.TradeRegs.lowTraffic
#print axioms MA.TradeRegs.weightGate
#print axioms MA.TradeRegs.signal
#print axioms MA.TradeRegs.solicitation
#print axioms MA.TradeRegs.schedules
#print axioms MA.TradeRegs.clearArea
#print axioms MA.TradeRegs.gap
#print axioms MA.TradeRegs.groundFees
#print axioms MA.TradeRegs.distinction
#print axioms MA.TradeRegs.baseRate
#print axioms MA.TradeRegs.agreement
#print axioms MA.TradeRegs.sharedEndpoint
#print axioms MA.TradeRegs.credential
#print axioms MA.TradeRegs.riskException
