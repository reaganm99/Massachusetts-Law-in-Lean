import Premises
namespace MA266R
structure Vehicle where
  vehicleOrTrailer : Bool
  partOnly : Bool
  requiredManufacturerID : Bool
  restoredOrSubstitutedByLaw : Bool
  alteredAsListed : Bool
  causedAlteration : Bool
  intentionalMalicious : Bool
  disposesOrAttempts : Bool
  buysReceivesPossessesControls : Bool
  possesses : Bool
  knows : Bool
  reasonToBelieve : Bool
  shouldKnow : Bool
  authorizedByLaw : Bool

def id139 (x : Vehicle) := (x.requiredManufacturerID || x.restoredOrSubstitutedByLaw) && x.alteredAsListed
def alter139 (x : Vehicle) := x.vehicleOrTrailer && id139 x && x.causedAlteration && x.intentionalMalicious
def presumption139 (x : Vehicle) := x.vehicleOrTrailer && id139 x && x.possesses &&
  (x.knows || x.shouldKnow || x.reasonToBelieve)
def common139 (x : Vehicle) := (x.vehicleOrTrailer || x.partOnly) && id139 x &&
  (x.knows || x.reasonToBelieve) && !x.authorizedByLaw
def sell139 (x : Vehicle) := common139 x && x.disposesOrAttempts
def buy139 (x : Vehicle) := common139 x && (x.buysReceivesPossessesControls || x.possesses)
def plate139 (takesAndCarries attachedOther assignedOther : Bool) :=
  takesAndCarries && (attachedOther || assignedOther)
def arrest139 (authorized probableCause : Bool) := authorized && probableCause
def reportRevoke (convicted juvenileAdjudication _appeal : Bool) := convicted || juvenileAdjudication
def barLifted (favorable subsequent : Bool) (days : Nat) (calendarYearPassed : Bool) :=
  favorable || (if subsequent then calendarYearPassed else decide (60 ≤ days))

def machine139A (altersOrCauses conceal defraud hinderCompetition preventDetection : Bool) :=
  altersOrCauses && (conceal || defraud || hinderCompetition || preventDetection)
def machineEvidence (altered possesses : Bool) := altered && possesses
def machineSale (altered dealOrAttempt knowsOrReason : Bool) := altered && dealOrAttempt && knowsOrReason
def key140 (transactionOrOfferOrSolicitation fitsMultiple knowsOrReasonIllegalPurpose : Bool) :=
  transactionOrOfferOrSolicitation && fitsMultiple && knowsOrReasonIllegalPurpose

structure Gauge where
  auxiliaryTripOnly : Bool
  inaccurateDeviceConduct : Bool
  resetOrAlter : Bool
  intentChangeMiles : Bool
  fraudulentKnowingRoadUseOfNonfunctional : Bool
  readjustsSpeedometer : Bool
  misrepresentToPurchaser : Bool
  dealerOrRequiredLicense : Bool
  repairOrReplacement : Bool
  sameMileage : Bool
  sameImpossible : Bool
  zeroAndOwnerWrittenMileageDateLeftFrame : Bool

def protectedRepair (x : Gauge) := x.repairOrReplacement &&
  (x.sameMileage || (x.sameImpossible && x.zeroAndOwnerWrittenMileageDateLeftFrame))
def civil141 (x : Gauge) := !x.auxiliaryTripOnly &&
  (x.inaccurateDeviceConduct || (x.resetOrAlter && x.intentChangeMiles && !protectedRepair x) ||
    x.fraudulentKnowingRoadUseOfNonfunctional)
def damages141 (actual costs legalFees : Nat) := max (3*actual) 1500 + costs + legalFees
def conduct141A (x : Gauge) := x.readjustsSpeedometer ||
  (x.resetOrAlter && !x.auxiliaryTripOnly && !protectedRepair x)
def criminal141A (x : Gauge) := conduct141A x && x.misrepresentToPurchaser
def evidence141A (x : Gauge) := x.dealerOrRequiredLicense && conduct141A x

structure Purchase where
  business : Bool
  priceCents : Nat
  description : Bool
  quantity : Bool
  priceRecorded : Bool
  sellerNameAddress : Bool
  refusedAuthorizedInspection : Bool
  priorPhotoID : Bool
def recorded (x : Purchase) := x.description && x.quantity && x.priceRecorded && x.sellerNameAddress
def wire142 (x : Purchase) := x.business && (!recorded x || x.refusedAuthorizedInspection)
def buyer142A (x : Purchase) := x.business &&
  ((decide (5000 ≤ x.priceCents) && !recorded x) || x.refusedAuthorizedInspection)
def seller142A (x : Purchase) := !x.priorPhotoID

def vin : Vehicle :=
  ⟨true,false,true,false,true,true,true,true,true,true,true,false,false,false⟩
def gauge : Gauge := ⟨false,false,true,true,false,false,true,true,false,false,false,false⟩
def sale : Purchase := ⟨true,5000,false,true,true,true,false,false⟩
theorem inference_only :
    presumption139 {vin with causedAlteration := false} = true ∧
    alter139 {vin with causedAlteration := false} = false := by decide
theorem parts_distinct :
    sell139 {vin with vehicleOrTrailer := false,partOnly := true} = true ∧
    alter139 {vin with vehicleOrTrailer := false,partOnly := true} = false := by decide
theorem authorized : buy139 {vin with authorizedByLaw := true} = false ∧
    sell139 {vin with authorizedByLaw := true} = false := by decide
theorem no_stay : reportRevoke false true true = true ∧
    barLifted false false 59 false = false ∧ barLifted false false 60 false = true ∧
    barLifted true true 1 false = true := by decide
theorem machine_evidence_only : machineEvidence true true = true ∧
    machine139A true false false false false = false := by decide
theorem multi_vehicle_not_enough : key140 true true false = false := by decide
theorem dealer_inference : evidence141A gauge = true ∧
    criminal141A {gauge with misrepresentToPurchaser := false} = false := by decide
theorem repair_exception :
    criminal141A {gauge with repairOrReplacement := true,sameMileage := true} = false := by decide
theorem civil_floor (a c f : Nat) : 1500 + c + f ≤ damages141 a c f := by unfold damages141; omega
theorem metal_threshold : buyer142A sale = true ∧ buyer142A {sale with priceCents := 4999} = false ∧
    seller142A {sale with priceCents := 4999} = true ∧ wire142 {sale with priceCents := 4999} = true := by decide


theorem registry_number_material :
    sell139 {vin with requiredManufacturerID := false} = false ∧
    sell139 {vin with requiredManufacturerID := false, restoredOrSubstitutedByLaw := true} = true := by decide
end MA266R
#print axioms MA266R.inference_only
#print axioms MA266R.parts_distinct
#print axioms MA266R.authorized
#print axioms MA266R.no_stay
#print axioms MA266R.machine_evidence_only
#print axioms MA266R.multi_vehicle_not_enough
#print axioms MA266R.dealer_inference
#print axioms MA266R.repair_exception
#print axioms MA266R.civil_floor
#print axioms MA266R.metal_threshold
#print axioms MA266R.registry_number_material
