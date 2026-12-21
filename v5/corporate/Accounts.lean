import Std
namespace MA.Corporate

-- Complete, same-event facts. The higher-order consensus function keeps
-- competing readings apart. No inference that missing evidence is false.
def compareReadings (x y : Bool) := if x == y then some x else none
inductive Thing where
  | boat | nonmotorVehicle | motorVehicle | draughtAnimal | other
  deriving BEq, DecidableEq
structure UseCase where
  thing : Thing
  takesOrUses : Bool
  drivesOrRides : Bool
  willful : Bool
  mischievous : Bool
  withoutRight : Bool
  ofAnother : Bool
  consentOwnerOrCustodian : Bool
  takenWithTheftIntent : Bool
  claimOfRight : Bool
  presumedConsent : Bool
def use63 (x : UseCase) :=
  x.willful && x.mischievous && x.withoutRight && x.ofAnother &&
  !x.consentOwnerOrCustodian && !x.takenWithTheftIntent && !x.claimOfRight &&
  !x.presumedConsent &&
  match x.thing with
  | .boat | .nonmotorVehicle => x.takesOrUses
  | .draughtAnimal => x.takesOrUses || x.drivesOrRides
  | _ => false

structure Hire where
  horseCarriageVehicle : Bool
  intentCheatOrDefraudOwner : Bool
  hires : Bool
  ownerOrAgent : Bool
  atHiring : Bool
  falsePlannedDistance : Bool
  afterUse : Bool
  falseActualDistance : Bool
  lawfulTownFare : Bool
  refusesPaymentForUse : Bool
def hire64 (h : Hire) :=
  h.horseCarriageVehicle && h.intentCheatOrDefraudOwner &&
  ((h.ownerOrAgent && ((h.hires && h.atHiring && h.falsePlannedDistance) ||
    (h.afterUse && h.falseActualDistance))) || (h.lawfulTownFare && h.refusesPaymentForUse))

inductive Instrument where | stock | obligationInCorporateName | other deriving BEq
structure Paper where
  kind : Instrument
  excessiveByLaw : Bool
  excessiveByValidVote : Bool
  issues : Bool
  signs : Bool
  endorses : Bool
  intentIssue : Bool
  negotiateTransferDispose : Bool
  fraudulent : Bool
  transfers : Bool
  recipientNotEntitled : Bool
  intentIssueOrTransferToIneligible : Bool

def excess65 (p : Paper) :=
  (p.excessiveByLaw || p.excessiveByValidVote) &&
  match p.kind with
  | .stock => p.issues || (p.signs && p.intentIssue) ||
      (p.negotiateTransferDispose && p.fraudulent)
  | .obligationInCorporateName => p.issues || ((p.signs || p.endorses) && p.intentIssue)
  | _ => false
def ineligible66 (p : Paper) :=
  p.kind == .stock && p.fraudulent &&
    (((p.issues || p.transfers) && p.recipientNotEntitled) ||
      (p.signs && p.intentIssueOrTransferToIneligible))

structure Book where
  corporateOfficerOrCoveredWorker : Bool
  principalBook : Bool
  falseEntry : Bool
  omissionTrueEntry : Bool
  fraudIntent : Bool
  dutyCorporateStockEntry : Bool
  stockTransferIssueCancelOrAmount : Bool
  omittedTrueStockRecord : Bool
def books67 (b : Book) :=
  b.fraudIntent && ((b.corporateOfficerOrCoveredWorker && b.principalBook &&
    (b.falseEntry || b.omissionTrueEntry)) ||
  (b.dutyCorporateStockEntry && b.stockTransferIssueCancelOrAmount && b.omittedTrueStockRecord))

structure Trade where
  dishonestyIntent : Bool
  pretendsBusiness : Bool
  pretendsOrdinaryTrade : Bool
  fromPersonGoodsOrChattels : Bool
  byPretence : Bool
def trade73 (t : Trade) := t.dishonestyIntent && t.pretendsBusiness &&
  t.pretendsOrdinaryTrade && t.fromPersonGoodsOrChattels && t.byPretence

structure Officer where
  coveredPosition : Bool
  incorporatedHere : Bool
  doesBusinessHere : Bool
  willfulUseOfCorporateOrOfficialName : Bool
  obtainMoneyOnCorporateCreditPurpose : Bool
  ownUseOrBenefit : Bool
  authorized : Bool
  lendsInvestsAppropriatesMoney : Bool
  disposesCorporateProperty : Bool
  converts : Bool
  fraudulentIntent : Bool
def misuse74 (o : Officer) :=
  o.coveredPosition && (o.incorporatedHere || o.doesBusinessHere) &&
  ((o.willfulUseOfCorporateOrOfficialName && o.obtainMoneyOnCorporateCreditPurpose &&
    o.ownUseOrBenefit && !o.authorized) ||
    ((o.lendsInvestsAppropriatesMoney || o.disposesCorporateProperty || o.converts) &&
      o.fraudulentIntent))

def boat : UseCase := ⟨.boat,true,false,true,true,true,true,false,false,false,false⟩
def fare : Hire := ⟨true,true,false,false,false,false,false,false,true,true⟩
def share : Paper := ⟨.stock,true,false,true,false,false,false,false,true,false,true,false⟩
def book : Book := ⟨false,false,false,false,true,true,true,true⟩
def trade : Trade := ⟨true,true,true,true,true⟩
def company : Officer := ⟨true,false,true,false,false,false,true,false,true,false,true⟩

theorem consentFork : use63 boat = true ∧
    use63 {boat with presumedConsent := true} = false ∧
    use63 {boat with consentOwnerOrCustodian := true} = false ∧
    use63 {boat with claimOfRight := true} = false ∧
    use63 {boat with takenWithTheftIntent := true} = false := by decide
theorem objectLimit : use63 {boat with thing := .motorVehicle} = false ∧
    use63 {boat with thing := .draughtAnimal,takesOrUses := false,drivesOrRides := true} = true := by decide
theorem distinctFare : hire64 fare = true ∧ hire64 {fare with lawfulTownFare := false} = false ∧
    hire64 {fare with intentCheatOrDefraudOwner := false} = false := by decide
theorem timeMatchesDistance :
    let h := {fare with refusesPaymentForUse := false, ownerOrAgent := true, hires := true, atHiring := true}
    hire64 {h with falseActualDistance := true} = false ∧
    hire64 {h with falsePlannedDistance := true} = true ∧
    hire64 {h with atHiring := false, afterUse := true, falseActualDistance := true} = true := by decide
theorem independentStocks :
    let x := {share with excessiveByLaw := false}
    let y := {share with recipientNotEntitled := false}
    excess65 share = true ∧ ineligible66 share = true ∧
    excess65 x = false ∧ ineligible66 x = true ∧
    excess65 y = true ∧ ineligible66 y = false := by decide
theorem signedBeforeTransfer :
    let s := {share with signs := true, issues := false, intentIssueOrTransferToIneligible := true}
    ineligible66 s = true ∧ excess65 s = false ∧ excess65 {s with intentIssue := true} = true := by decide
theorem instrumentFork :
    let s := {share with issues := false, endorses := true, intentIssue := true}
    excess65 s = false ∧ excess65 {s with kind := .obligationInCorporateName} = true ∧
    ineligible66 {share with kind := .obligationInCorporateName} = false := by decide
theorem dutyBranch : books67 book = true ∧ books67 {book with dutyCorporateStockEntry := false} = false ∧
    books67 {book with fraudIntent := false} = false := by decide
theorem workerBranch :
    let b := {book with dutyCorporateStockEntry := false,corporateOfficerOrCoveredWorker := true,principalBook := true}
    books67 {b with falseEntry := true} = true ∧
    books67 {b with omissionTrueEntry := true} = true ∧
    books67 {b with falseEntry := true,fraudIntent := false} = false := by decide
theorem noRelianceSubstitute : trade73 trade = true ∧ trade73 {trade with byPretence := false} = false ∧
    trade73 {trade with pretendsOrdinaryTrade := false} = false := by decide
theorem dow : misuse74 company = true ∧ misuse74 {company with fraudulentIntent := false} = false ∧
    misuse74 {company with doesBusinessHere := false} = false := by decide
theorem noFraudulentDisposition (o : Officer) (f : o.fraudulentIntent = false)
    (a : o.authorized = true) : misuse74 o = false := by simp [misuse74,f,a]
theorem creditBranch :
    let o := {company with willfulUseOfCorporateOrOfficialName := true, obtainMoneyOnCorporateCreditPurpose := true, ownUseOrBenefit := true, fraudulentIntent := false}
    misuse74 o = false ∧ misuse74 {o with authorized := false} = true := by decide

#print axioms MA.Corporate.consentFork
#print axioms MA.Corporate.objectLimit
#print axioms MA.Corporate.distinctFare
#print axioms MA.Corporate.timeMatchesDistance
#print axioms MA.Corporate.independentStocks
#print axioms MA.Corporate.signedBeforeTransfer
#print axioms MA.Corporate.instrumentFork
#print axioms MA.Corporate.dutyBranch
#print axioms MA.Corporate.workerBranch
#print axioms MA.Corporate.noRelianceSubstitute
#print axioms MA.Corporate.dow
#print axioms MA.Corporate.noFraudulentDisposition
#print axioms MA.Corporate.creditBranch
end MA.Corporate
