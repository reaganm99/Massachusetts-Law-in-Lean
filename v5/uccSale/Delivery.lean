import Formation
namespace MASale

structure Sale where
  transfer : Bool := true
  deliver : Bool := true
  accept : Bool := true
  pay : Bool := true
def sellerPerformed (x : Sale) := x.transfer && x.deliver
def buyerPerformed (x : Sale) := x.accept && x.pay
theorem reciprocal : sellerPerformed {deliver := false} = false ∧
    buyerPerformed {deliver := false} = true ∧ buyerPerformed {pay := false} = false := by decide

structure Tender where
  proper : Bool := true
  differentPaymentAgreement : Option Bool := none
  deliveredGoodsOrTitle : Bool := true
  paymentDueOnDelivery : Bool := true
  demanded : Bool := true
  paid : Bool := false
def acceptanceCondition (x : Tender) := x.proper
def paymentCondition (x : Tender) := x.differentPaymentAgreement.getD x.proper
def condition507 (x : Tender) := x.deliveredGoodsOrTitle && x.paymentDueOnDelivery && x.demanded
def conditionalFailure (x : Tender) := condition507 x && !x.paid
theorem alternatePayment :
    acceptanceCondition {proper := false,differentPaymentAgreement := some true} = false ∧
    paymentCondition {proper := false,differentPaymentAgreement := some true} = true := by decide
theorem demandNecessary : conditionalFailure {} = true ∧
    conditionalFailure {demanded := false} = false ∧ conditionalFailure {paid := true} = false := by decide

inductive Consignee where
  | seller | nominee | buyer | agency | other
  deriving DecidableEq
inductive Reservation where
  | interest | possession | noInterest | refer507 | outside
  deriving DecidableEq
structure Shipment where
  identifiedByShipment : Bool := true
  procured : Bool := true
  negotiable : Bool := true
  named : Consignee := .buyer
  retainedControl : Bool := false
  termsViolated : Bool := false
  authorizedShipment : Bool := true
  destinationRequired : Bool := false
  agreementChangesRule : Bool := false
  properTransport : Bool := true
  notifiedPromptly : Bool := true
  materialDelayOrLoss : Bool := false
def reserves (x : Shipment) (t : Tender) : Reservation :=
  if !x.identifiedByShipment || !x.procured then .outside
  else if x.negotiable then .interest
  else match x.named with
    | .seller | .nominee => .possession
    | .buyer => if condition507 t then .refer507 else .noInterest
    | _ => .outside
def expectedAssignment (x : Shipment) := x.identifiedByShipment && x.procured && x.negotiable &&
  (x.named == .buyer || x.named == .agency)
def improper505 (x : Shipment) (shipmentWithSecurity : Bool) :=
  shipmentWithSecurity && x.termsViolated
def unaffected505 (existingRight violation : Bool) := existingRight && violation
def reject504 (x : Shipment) (shipmentWithSecurity : Bool) :=
  x.authorizedShipment && !x.destinationRequired && !x.agreementChangesRule &&
  (!x.properTransport || improper505 x shipmentWithSecurity || !x.notifiedPromptly) &&
  x.materialDelayOrLoss
theorem expectationNotTransfer : reserves {} {} = .interest ∧ expectedAssignment {} = true := by decide
theorem controlIrrelevant (x : Shipment) (t : Tender) :
    reserves {x with retainedControl := true} t = reserves {x with retainedControl := false} t := rfl
theorem conditionalScope :
    reserves {negotiable := false,retainedControl := true} {demanded := false} = .noInterest ∧
    reserves {negotiable := false} {} = .refer507 ∧
    reserves {negotiable := false,named := .nominee} {} = .possession := by decide
theorem improperNotEnough :
    improper505 {termsViolated := true} true = true ∧
    reject504 {termsViolated := true} true = false ∧
    reject504 {termsViolated := true,materialDelayOrLoss := true} true = true := by decide

structure Draft where
  agency : Bool := true
  shipmentRelated : Bool := true
  paid : Bool := false
  purchasedForValue : Bool := true
  paymentOrPurchase : Nat := 60
  shipperHasStopRight : Bool := true
  shipperHasHonorRight : Bool := true
  actedInGoodFaith : Bool := true
  honoredOrPurchased : Bool := true
  buyerCommitment : Bool := false
  buyerAuthority : Bool := true
  existingReimbursement : Bool := true
  apparentlyRegular : Bool := true
  defectLater : Bool := true
def succeeds506 (x : Draft) := x.agency && x.shipmentRelated && (x.paid || x.purchasedForValue)
def extent506 (x : Draft) (rightAmount : Nat) :=
  if succeeds506 x then min x.paymentOrPurchase rightAmount else 0
def stop506 (x : Draft) := succeeds506 x && x.shipperHasStopRight
def honor506 (x : Draft) := succeeds506 x && x.shipperHasHonorRight
def saved506 (x : Draft) := x.agency && x.actedInGoodFaith && x.honoredOrPurchased &&
  (x.buyerCommitment || x.buyerAuthority) && x.existingReimbursement && x.apparentlyRegular && x.defectLater
theorem extentBound (x : Draft) (a : Nat) :
    extent506 x a ≤ x.paymentOrPurchase ∧ extent506 x a ≤ a := by
  unfold extent506
  split <;> omega
theorem separate506 : succeeds506 {buyerAuthority := false} = true ∧
    saved506 {buyerAuthority := false} = false ∧ saved506 {} = true := by decide
theorem noCreation506 : stop506 {shipperHasStopRight := false} = false ∧
    honor506 {shipperHasStopRight := false} = true := by decide

inductive Deal where
  | sale | lease
  deriving DecidableEq
structure Defect where
  rejected : Bool := true
  stated : Bool := false
  ascertainable : Bool := true
  sellerOrLessorCouldCure : Bool := false
  supplierCouldCure : Bool := false
  betweenMerchants : Bool := true
  writtenRequest : Bool := true
  afterRejection : Bool := true
  fullFinalWrittenList : Bool := true
  bySellerOrLessor : Bool := false
  bySupplier : Bool := true
def request (d : Deal) (x : Defect) := x.betweenMerchants && x.writtenRequest &&
  x.afterRejection && x.fullFinalWrittenList && (x.bySellerOrLessor || (d == .lease && x.bySupplier))
def relianceBar (d : Deal) (x : Defect) := x.rejected && !x.stated && x.ascertainable &&
  (x.sellerOrLessorCouldCure || (d == .lease && x.supplierCouldCure) || request d x)
def recoveryBar (paymentAgainstDocuments reserved apparentDefect : Bool) :=
  paymentAgainstDocuments && !reserved && apparentDefect
def cureWindow (rejectedNonconforming seasonableNotice withinContract reasonableBelief
    withinFurtherReasonableTime : Bool) :=
  rejectedNonconforming && seasonableNotice &&
    (withinContract || (reasonableBelief && withinFurtherReasonableTime))
theorem supplierDifference : relianceBar .sale {} = false ∧ relianceBar .lease {} = true := by decide
theorem latentDefect (d : Deal) (x : Defect) :
    relianceBar d {x with ascertainable := false} = false := by simp [relianceBar]
theorem distinctMerchantTest : relianceBar .sale {betweenMerchants := false,sellerOrLessorCouldCure := true} = true ∧
    relianceBar .lease {betweenMerchants := false} = false := by decide
theorem documentReservation : recoveryBar true false true = true ∧ recoveryBar true true true = false := by decide
theorem furtherCure : cureWindow true true false true true = true ∧
    cureWindow true false false true true = false := by decide
def survive505 (x : Shipment) (secured buyerShipmentRight sellerHolderPower : Bool) :=
  (unaffected505 buyerShipmentRight (improper505 x secured),
   unaffected505 sellerHolderPower (improper505 x secured))
-- Show saved rights only on the improper-shipment branch.
theorem preservedPower : survive505 {termsViolated := true} true false true = (false,true) := by decide
def combined506 (x : Draft) (independentDraft independentTitle : Bool) :=
  (independentDraft, independentTitle, stop506 x, honor506 x)
theorem independentRights : combined506 {shipmentRelated := false} true true =
    (true,true,false,false) := by decide
theorem saleImpliesLease (x : Defect) (h : relianceBar .sale x = true) :
    relianceBar .lease x = true := by
  simp [relianceBar,request] at h ⊢
  grind
end MASale

#print axioms MASale.reciprocal
#print axioms MASale.alternatePayment
#print axioms MASale.demandNecessary
#print axioms MASale.expectationNotTransfer
#print axioms MASale.controlIrrelevant
#print axioms MASale.conditionalScope
#print axioms MASale.improperNotEnough
#print axioms MASale.extentBound
#print axioms MASale.separate506
#print axioms MASale.noCreation506
#print axioms MASale.supplierDifference
#print axioms MASale.latentDefect
#print axioms MASale.distinctMerchantTest
#print axioms MASale.documentReservation
#print axioms MASale.furtherCure
#print axioms MASale.preservedPower
#print axioms MASale.independentRights
#print axioms MASale.saleImpliesLease
