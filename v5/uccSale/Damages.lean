import Std
namespace MASale
-- All money in cents, signed differences. No final judgment or rounding.
def collateral701 (sale ancillaryPromise breach existingRemedy : Bool) :=
  sale && ancillaryPromise && breach && existingRemedy
theorem noRemedyCreated (a b c : Bool) : collateral701 a b c false = false := by simp [collateral701]

inductive Side where
  | seller | buyer
  deriving DecidableEq
inductive Place where
  | tender | arrival
  deriving DecidableEq
structure Reference where
  tenderAt : Nat := 10
  learnedAt : Nat := 5
  trialAt : Nat := 11
  anticipatory : Bool := true
  rejectedAfterArrival : Bool := false
  revoked : Bool := false
def requiredTime (s : Side) (x : Reference) :=
  if s == .buyer || (x.anticipatory && decide (x.trialAt < x.tenderAt))
  then x.learnedAt else x.tenderAt
def requiredPlace (s : Side) (x : Reference) :=
  if s == .buyer && (x.rejectedAfterArrival || x.revoked) then Place.arrival else .tender
theorem strictTrial : requiredTime .seller {trialAt := 9} = 5 ∧
    requiredTime .seller {trialAt := 10} = 10 ∧ requiredTime .buyer {trialAt := 10} = 5 := by decide
theorem arrivalOnlyBuyer : requiredPlace .buyer {revoked := true} = .arrival ∧
    requiredPlace .seller {revoked := true} = .tender := by decide

structure Quote where
  price : Nat := 7000
  time : Nat := 10
  place : Place := .tender
  prescribedReadilyAvailable : Bool := true
  reasonableTimeSubstitute : Bool := false
  reasonableCommercialPlace : Bool := false
  properTransportAdjustment : Option Int := none
  sufficientNotice : Bool := false

def price723 (side : Side) (r : Reference) (q : Quote) : Option Int := do
  let t := q.time == requiredTime side r
  let p := q.place == requiredPlace side r
  if t && p then return q.price
  if q.prescribedReadilyAvailable || !q.sufficientNotice then none
  else if (!t && !q.reasonableTimeSubstitute) || (!p && !q.reasonableCommercialPlace) then none
  else
    let adj ← if p then some 0 else q.properTransportAdjustment
    let result := Int.ofNat q.price + adj
    if result < 0 then none else some result

def substitute : Quote := {place := .arrival, prescribedReadilyAvailable := false, reasonableCommercialPlace := true, properTransportAdjustment := some (-200), sufficientNotice := true}
theorem sufficientNoticeNecessary : price723 .seller {} substitute = some 6800 ∧
    price723 .seller {} {substitute with sufficientNotice := false} = none := by decide
theorem properTransport : price723 .seller {} {substitute with properTransportAdjustment := none} = none ∧
    price723 .seller {} {substitute with prescribedReadilyAvailable := true} = none := by decide

structure SellerLoss where
  nonacceptance : Bool := true
  repudiation : Bool := false
  unpaidPrice : Nat := 10000
  incidental : Nat := 400
  commerciallyReasonableAndCaused : Bool := true
  savedExpenses : Nat := 500
  inadequate : Option Bool := some false
  profitIncludingOverhead : Int := 4200
  reasonableCosts : Nat := 600
  creditPayments : Nat := 300
  creditResale : Nat := 200
def incidental710 (x : SellerLoss) : Int :=
  if x.commerciallyReasonableAndCaused then x.incidental else 0
def market708 (x : SellerLoss) (market : Int) :=
  Int.ofNat x.unpaidPrice - market + incidental710 x - Int.ofNat x.savedExpenses
def profit708 (x : SellerLoss) :=
  x.profitIncludingOverhead + incidental710 x + Int.ofNat x.reasonableCosts -
    Int.ofNat x.creditPayments - Int.ofNat x.creditResale
def sellerMeasure (x : SellerLoss) (r : Reference) (q : Quote) : Option Int := do
  if !(x.nonacceptance || x.repudiation) then none
  else if ← x.inadequate then return profit708 x
  else return market708 x (← price723 .seller r q)

theorem ordinaryAmount : sellerMeasure {} {} {} = some 2900 := by decide
theorem inadequacyNotElection : sellerMeasure {inadequate := some true} {} {} = some 4700 ∧
    sellerMeasure {inadequate := none} {} {} = none := by decide
theorem noSubstituteForProof : sellerMeasure {} {} {time := 3} = none := by decide
theorem negativePreserved : sellerMeasure {} {} {price := 11500} = some (-1600) := by decide
theorem sellerMonotone (x : SellerLoss) (a b : Int) (h : a ≤ b) :
    market708 x b ≤ market708 x a := by unfold market708; omega

structure BuyerLoss where
  nondelivery : Bool := true
  repudiation : Bool := false
  fullPrice : Nat := 5000
  reasonableExpensesRightfulRejection : Nat := 100
  reasonableCoverExpenses : Nat := 200
  otherReasonableIncidentals : Nat := 0
  needsLoss : Nat := 800
  reasonToKnowAtContract : Bool := true
  reasonablyPreventable : Bool := false
  injuryLoss : Nat := 0
  proximateWarrantyBreach : Bool := false
  savedExpenses : Nat := 400
def incidental715 (x : BuyerLoss) := x.reasonableExpensesRightfulRejection +
  x.reasonableCoverExpenses + x.otherReasonableIncidentals
def consequential715 (x : BuyerLoss) :=
  (if x.reasonToKnowAtContract && !x.reasonablyPreventable then x.needsLoss else 0) +
  (if x.proximateWarrantyBreach then x.injuryLoss else 0)
def market713 (x : BuyerLoss) (market : Int) :=
  market - Int.ofNat x.fullPrice + Int.ofNat (incidental715 x) +
    Int.ofNat (consequential715 x) - Int.ofNat x.savedExpenses
def buyerMeasure (x : BuyerLoss) (r : Reference) (q : Quote) : Option Int :=
  if x.nondelivery || x.repudiation then (price723 .buyer r q).map (market713 x) else none
theorem learningDate : buyerMeasure {} {} {time := 5} = some 2700 ∧
    buyerMeasure {} {} {} = none := by decide
theorem buyerMonotone (x : BuyerLoss) (a b : Int) (h : a ≤ b) :
    market713 x a ≤ market713 x b := by unfold market713; omega
theorem injurySeparate :
    consequential715 {reasonablyPreventable := true,injuryLoss := 600,proximateWarrantyBreach := true} = 600 ∧
    consequential715 {reasonToKnowAtContract := false} = 0 := by decide
end MASale
#print axioms MASale.noRemedyCreated
#print axioms MASale.strictTrial
#print axioms MASale.arrivalOnlyBuyer
#print axioms MASale.sufficientNoticeNecessary
#print axioms MASale.properTransport
#print axioms MASale.ordinaryAmount
#print axioms MASale.inadequacyNotElection
#print axioms MASale.noSubstituteForProof
#print axioms MASale.negativePreserved
#print axioms MASale.sellerMonotone
#print axioms MASale.learningDate
#print axioms MASale.buyerMonotone
#print axioms MASale.injurySeparate
