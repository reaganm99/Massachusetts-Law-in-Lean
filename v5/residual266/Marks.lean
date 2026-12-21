import Recordings
namespace MA266R

structure Trademark where
  identifiesGoodsOrServices : Bool
  stateRegisteredFiledOrRecorded : Bool
  federalPrincipalRegister : Bool
  unauthorizedCopy : Bool
  unauthorizedAffixingAndKnowingCommerce : Bool
  unauthorizedServiceIdentification : Bool
def counterfeit (t : Trademark) := t.identifiesGoodsOrServices &&
  (t.stateRegisteredFiledOrRecorded || t.federalPrincipalRegister) &&
  (t.unauthorizedCopy || t.unauthorizedAffixingAndKnowingCommerce || t.unauthorizedServiceIdentification)

structure MarkedConduct where
  mark : Trademark
  willfully : Bool
  manufacture : Bool
  useDisplayAdvertiseDistributeOfferSell : Bool
  possession : Bool
  intentSellOrDistribute : Bool
def offense147 (x : MarkedConduct) := counterfeit x.mark && x.willfully &&
  (x.manufacture || x.useDisplayAdvertiseDistributeOfferSell || (x.possession && x.intentSellOrDistribute))
def intentPresumption (numberInPossessionCustodyControl : Nat) :=
  decide (25 < numberInPossessionCustodyControl)
def primaFacieFacts (stateCertificate federalCertificate : Bool) := stateCertificate || federalCertificate

-- Every identified item counted once across all relevant marks. Amounts in cents.
structure Batch where
  quantity : Nat
  counterfeiterPrice : Nat
  componentFinishedPrice : Option Nat
def retail (x : Batch) := x.quantity * x.componentFinishedPrice.getD x.counterfeiterPrice
def totals (xs : List Batch) (services : Nat) :=
  ((xs.map Batch.quantity).sum, (xs.map retail).sum + services)

structure Exposure where
  items : Nat
  cents : Nat
  priorCount : Nat
  makesMarkedItems : Bool
  producesDangerousItems : Bool
  itemsThreatenHealthSafety : Bool

def bottom (x : Exposure) := decide ((x.items ≤ 100 ∨ x.cents ≤ 100000) ∧ x.priorCount = 0)
def alternativeScope (x : Exposure) := decide (x.items ≤ 100 ∨ (x.cents ≤ 100000 ∧ x.priorCount = 0))
def middle (x : Exposure) := decide ((100 < x.items ∧ x.items < 1000) ∨
  (100000 < x.cents ∧ x.cents < 1000000) ∨ x.priorCount = 1)
def upper (x : Exposure) := decide (1000 ≤ x.items ∨ 1000000 ≤ x.cents ∨ 2 ≤ x.priorCount) ||
  x.makesMarkedItems || x.producesDangerousItems
def branches (x : Exposure) : List Clause :=
  (if bottom x then [.i] else []) ++ (if middle x then [.ii] else []) ++ (if upper x then [.iii] else [])
def markExposure (facts : MarkedConduct) (lots : List Batch) (services prior : Nat)
    (dangerProduction threat : Bool) :=
  let amounts := totals lots services
  if offense147 facts then branches ⟨amounts.1,amounts.2,prior,facts.manufacture,dangerProduction,threat⟩ else []
def prison147 : Clause → Nat × Nat
  | .i => (30,0)
  | .ii => (0,60)
  | .iii => (0,120)
-- §147(e) and (f) distinct; (f) returns quarter cents without rounding.
def fineCap (x : Exposure) (extenuating : Bool) :=
  if extenuating then none else some (3*x.cents)
def extraQuarterCents (x : Exposure) :=
  if x.itemsThreatenHealthSafety then 3*x.cents else 0
inductive Outcome where
  | releaseToOwner | destroy | permittedAlternative
  deriving DecidableEq
def disposition (ownerRequests ownerConsentsOther : Bool) : Outcome :=
  if ownerRequests then .releaseToOwner else if ownerConsentsOther then .permittedAlternative else .destroy
def seizure (violation markedItems usedInConnection : Bool) := violation && (markedItems || usedInConnection)

def marked : MarkedConduct := ⟨⟨true,false,true,true,false,false⟩,true,false,true,false,false⟩
def small : Exposure := ⟨100,100000,0,false,false,false⟩
theorem quantity_is_evidence :
    intentPresumption 25 = false ∧ intentPresumption 26 = true ∧
    offense147 {marked with useDisplayAdvertiseDistributeOfferSell := false, possession := true} = false := by decide
theorem registration_needed :
    offense147 {marked with mark := {marked.mark with federalPrincipalRegister := false}} = false := by decide
theorem component_valuation :
    totals [⟨1,50,some 100000⟩,⟨2,50,none⟩] 20 = (3,100120) := by decide
theorem mixed_price : branches {small with cents := 100001} = [.i,.ii] := by decide
theorem production_overlap :
    branches {small with makesMarkedItems := true} = [.i,.iii] := by decide
theorem all_three : branches {small with cents := 100001, makesMarkedItems := true} = [.i,.ii,.iii] := by decide
theorem repeat_alternative :
    bottom {small with priorCount := 1} = false ∧ alternativeScope {small with priorCount := 1} = true := by decide
theorem no_whole_dollar_rounding :
    middle {small with cents := 999999} = true ∧ upper {small with cents := 1000000} = true := by decide
theorem fine_even_with_mitigation :
    fineCap small true = none ∧ extraQuarterCents {small with itemsThreatenHealthSafety := true} = 300000 := by decide
theorem seizure_options :
    disposition true false = .releaseToOwner ∧ disposition false false = .destroy ∧
    disposition false true = .permittedAlternative := by decide
theorem at_least_one (x : Exposure) : bottom x = true ∨ middle x = true ∨ upper x = true := by
  simp [bottom,middle,upper]
  omega

end MA266R

#print axioms MA266R.quantity_is_evidence
#print axioms MA266R.registration_needed
#print axioms MA266R.component_valuation
#print axioms MA266R.mixed_price
#print axioms MA266R.production_overlap
#print axioms MA266R.all_three
#print axioms MA266R.repeat_alternative
#print axioms MA266R.no_whole_dollar_rounding
#print axioms MA266R.fine_even_with_mitigation
#print axioms MA266R.seizure_options
#print axioms MA266R.at_least_one
