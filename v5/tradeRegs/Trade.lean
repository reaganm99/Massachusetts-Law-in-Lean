import Std
namespace MA.TradeRegs

-- 204 CMR: licensing, reporting and fee rules
def memberFactor (count : Nat) := count - 200
theorem clubEvidence (n : Nat) : memberFactor n > 0 ↔ n ≥ 201 := by unfold memberFactor; omega
def vessel (lead : Nat) (commissionPeriod : Option Nat) (current temporary : Bool) :=
  decide (lead = commissionPeriod.getD 30) && (current || temporary)
theorem vesselRenewal : vessel 30 none false true = true ∧ vessel 30 none false false = false ∧
    vessel 20 (some 20) true false = true := by decide
def storage (day : Nat) (form kind quantity : Bool) :=
  decide (1 < day ∧ day ≤ 11) && form && kind && quantity
theorem monthClock : storage 11 true true true = true ∧ storage 12 true true true = false ∧
    storage 10 true true false = false := by decide
def compromise (written appeal judicial other : Bool) := written && appeal && judicial && other
theorem doubleWaiver : compromise true true false true = false ∧
    compromise true false true true = false ∧ compromise true true true true = true := by decide
def bottler (bottles distributes : Bool) (periodEnd submission : Nat) :=
  (bottles || distributes) && decide (periodEnd+60 < submission)
theorem lateReturn (x : Nat) : bottler false true x (x+60) = false ∧
    bottler true false x (x+61) = true := by simp [bottler]
def drinks (wineContainer meal shared : Bool) (singleRecipient : Nat) :=
  decide (2 < singleRecipient) && !(wineContainer && (meal || shared))
theorem wineException : drinks true true false 3 = false ∧ drinks false true false 3 = true ∧
    drinks false false false 2 = false := by decide
def renew (month fee : Nat) := decide (month < 12 ∧ fee = 250)
theorem december : renew 11 250 = true ∧ renew 12 250 = false := by decide
def prompt (days : Nat) (stated : Bool) := stated && decide (days ≤ 10)
theorem invoice : prompt 10 true = true ∧ prompt 11 true = false ∧ prompt 1 false = false := by decide
def specialDays (municipal golf : Bool) := if municipal && golf then 245 else 30
theorem golf : specialDays true true = 245 ∧ specialDays true false = 30 ∧
    specialDays false true = 30 := by decide
def kegCharges (quarts : Nat) := if 24 ≤ quarts then (10,10) else (1,4)
def returned (seller correct legible attached : Bool) (days : Nat) :=
  (seller,seller && correct && legible && attached && decide (days ≤ 60))
theorem deposit : kegCharges 23 = (1,4) ∧ kegCharges 24 = (10,10) ∧
    returned true true true true 60 = (true,true) ∧ returned true true true true 61 = (true,false) ∧
    returned true false true true 1 = (true,false) := by decide

-- 207 CMR
def businessCount (duration elapsed weekdays : Nat) :=
  if duration ≤ 5 then decide (duration ≤ weekdays) else decide (duration ≤ elapsed)
theorem Friday : businessCount 5 6 4 = false ∧ businessCount 6 6 4 = true ∧
    businessCount 5 7 5 = true := by decide
def rateNotice (increase substantial written department issuer subscribers : Bool) (lead : Nat) :=
  (increase || substantial) && !(written && department && issuer && subscribers && decide (30 ≤ lead))
theorem allRecipients : rateNotice false true true true true false 60 = true ∧
    rateNotice true false true true true true 30 = false ∧
    rateNotice true false true true true true 29 = true := by decide
def tariff (filed : Nat) (expedited : Option Nat) := expedited.getD (filed+30)
theorem fastRequest (d : Nat) : tariff d none = d+30 ∧ tariff d (some (d+10)) = d+10 := by simp [tariff]
def carrier (age : Nat) (demonstrated : Bool) := decide (18 ≤ age) || demonstrated
theorem authorizedMinor : carrier 17 false = false ∧ carrier 17 true = true ∧ carrier 18 false = true := by decide
def accelerated (days : Nat) (goodFaith certified : Bool) := decide (10 ≤ days) && goodFaith && certified
theorem efforts : accelerated 9 true true = false ∧ accelerated 10 true false = false ∧
    accelerated 10 true true = true := by decide
def cable (written form : Bool) := written && form
theorem prescribed : cable true false = false ∧ cable false true = false ∧ cable true true = true := by decide
def petition (residents signers : Nat) := decide (residents ≤ 200*signers ∨ 500 ≤ signers)
theorem capped (r : Nat) : petition r 500 = true ∧ (petition r 499 = true ↔ r ≤ 99800) := by
  simp [petition]
def exchange (afterDate : Bool) (days : Nat) (approved : Bool) :=
  (afterDate && decide (30 < days),afterDate && approved)
theorem noAutoEffect : exchange true 30 false = (false,false) ∧ exchange true 31 true = (true,true) := by decide
def transferHearing (days : Nat) (parties publicAccess : Bool) :=
  decide (days ≤ 60) && parties && publicAccess
theorem openMeeting : transferHearing 60 true true = true ∧ transferHearing 61 true true = false ∧
    transferHearing 45 true false = false := by decide
def basic (request interest notifyIssuer notifyOperator : Bool) :=
  request || (interest && notifyIssuer && notifyOperator)
theorem ownMotion : basic false true true false = false ∧ basic false true true true = true ∧
    basic true false false false = true := by decide
end MA.TradeRegs
#print axioms MA.TradeRegs.clubEvidence
#print axioms MA.TradeRegs.vesselRenewal
#print axioms MA.TradeRegs.monthClock
#print axioms MA.TradeRegs.doubleWaiver
#print axioms MA.TradeRegs.lateReturn
#print axioms MA.TradeRegs.wineException
#print axioms MA.TradeRegs.december
#print axioms MA.TradeRegs.invoice
#print axioms MA.TradeRegs.golf
#print axioms MA.TradeRegs.deposit
#print axioms MA.TradeRegs.Friday
#print axioms MA.TradeRegs.allRecipients
#print axioms MA.TradeRegs.fastRequest
#print axioms MA.TradeRegs.authorizedMinor
#print axioms MA.TradeRegs.efforts
#print axioms MA.TradeRegs.prescribed
#print axioms MA.TradeRegs.capped
#print axioms MA.TradeRegs.noAutoEffect
#print axioms MA.TradeRegs.openMeeting
#print axioms MA.TradeRegs.ownMotion
