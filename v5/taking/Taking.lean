import Std


namespace Taking
abbrev T := Option Bool
def y : T := some true
def n : T := some false
def both : T → T → T
  | some false, _ | _, some false => n
  | some true, some true => y
  | _, _ => none
def alt : T → T → T
  | some true, _ | _, some true => y
  | some false, some false => n
  | _, _ => none
def every (xs : List T) := xs.foldr both y
def anyOf (xs : List T) := xs.foldr alt n
def neg (v : T) := v.map Bool.not
def atLeast (a : Option Nat) (k : Nat) := a.map fun x => decide (k ≤ x)

-- All amounts in cents. A missing amount is not a zero.
def above (a : Option Nat) (k : Nat) := atLeast a (k+1)
def money (p : Prop) [Decidable p] : T := some (decide p)
def consensus (flag yes no : T) : T :=
  if yes == no then yes else match flag with | some true => yes | some false => no | none => none

/- §§30(1)–(5). Property qualification, attribution of land and trade-secret
   qualification are external inputs; see v3 Property for their separate tests. -/
structure Act where
  propertyOfAnother : T
  took : T
  moved : T
  permanentDeprivation : T
  ownerConsent : T
  honestRightClaim : T
  reasonableClaim : T
  falseFact : T
  knewOrBelievedFalse : T
  intendedReliance : T
  relied : T
  partedBecauseOfStatement : T
  entrustedInConfidence : T
  unlawful : T
  converted : T
  secreted : T
  intentToConvert : T
  intentToStealOrEmbezzle : T
def steal (a : Act) := every [a.took,a.moved,a.permanentDeprivation,neg a.ownerConsent,
  neg (both a.honestRightClaim a.reasonableClaim)]
def pretense (a : Act) := every [a.falseFact,a.knewOrBelievedFalse,a.intendedReliance,
  a.relied,a.partedBecauseOfStatement]
def conversion (a : Act) := every [a.unlawful,a.intentToStealOrEmbezzle,
  alt a.converted (both a.secreted a.intentToConvert)]
def embezzlement (a : Act) := every [a.entrustedInConfidence,conversion a,neg a.ownerConsent,a.permanentDeprivation]
def theft (a : Act) := both a.propertyOfAnother (anyOf [steal a,pretense a,embezzlement a])
def textTest (a : Act) := both a.propertyOfAnother (anyOf [steal a,pretense a,conversion a])
def settled (x z : T) := if x == z then x else none
def theft30 (a : Act) := settled (textTest a) (theft a)
structure Secret where
  qualifyingSecretOfAnother : T
  unlawfullyTook : T
  carried : T
  concealed : T
  copied : T
def trade30 (a : Act) (s : Secret) :=
  let common := anyOf [a.secreted,s.unlawfullyTook,s.carried,s.concealed]
  let undisputed := alt a.converted (both s.copied a.intentToConvert)
  let other := fun acts => every [a.unlawful,a.intentToStealOrEmbezzle,alt undisputed acts]
  both s.qualifyingSecretOfAnother (anyOf [steal a,pretense a,
    settled (other common) (other (both common a.intentToConvert))])
def firearm121 (qualifyingWeapon frameOrReceiver unfinishedFrameOrReceiver antique permanentlyInoperable : T) :=
  every [anyOf [qualifyingWeapon,frameOrReceiver,unfinishedFrameOrReceiver],
    neg antique,neg permanentlyInoperable]
def protectedVictim (years : Option Nat) (permanentOrLongTerm physicalOrMental
    limitsCare limitsProtection : T) :=
  alt (atLeast years 60) (every [permanentOrLongTerm,physicalOrMental,alt limitsCare limitsProtection])
def arrest30 (officer probableCause30 : T) (value : Option Nat) :=
  every [officer,probableCause30,above value 25000]

/- §30A. Document court findings about goods obtained separately from
   the conduct: an attempted reduced-price purchase need not yield goods. -/
structure Shop where
  retail : T
  intentional : T
  offeredForSale : T
  displayedHeldOrStored : T
  possessionCarryOrTransferDirectOrCaused : T
  deprivationOrConversionWithoutPayment : T
  concealed : T
  proceedsUseBenefitOrConversionWithoutPayment : T
  changedMovedRemovedValueMark : T
  attemptedUnderpricedPurchase : T
  changedContainer : T
  intentToDepriveAllOrPart : T
  understatedValue : T
  intentToDepriveFullValue : T
  removedCartFromPremises : T
  contemporaneousConsent : T
  permanentDeprivationOfCart : T
def shopRoutes (s : Shop) : List T :=
  let stock := alt s.offeredForSale s.displayedHeldOrStored
  [every [stock,s.possessionCarryOrTransferDirectOrCaused,s.deprivationOrConversionWithoutPayment],
   every [s.offeredForSale,s.concealed,s.proceedsUseBenefitOrConversionWithoutPayment],
   every [stock,s.changedMovedRemovedValueMark,s.attemptedUnderpricedPurchase,s.intentToDepriveAllOrPart],
   every [stock,s.changedContainer,s.intentToDepriveAllOrPart],
   both s.understatedValue s.intentToDepriveFullValue,
   every [s.removedCartFromPremises,neg s.contemporaneousConsent,s.permanentDeprivationOfCart]]
def shoplifting (s : Shop) := every [s.retail,s.intentional,anyOf (shopRoutes s)]
def excludes30 (shop : T) (retail : Option Nat) := both shop (neg (atLeast retail 25000))
def afterShop (offense shop : T) (retail : Option Nat) := both offense (neg (excludes30 shop retail))
def arrest30A (officer jurisdiction otherProbableCause merchantEmployeeAgentStatement : T) :=
  every [officer,jurisdiction,alt otherProbableCause merchantEmployeeAgentStatement]

/- §30B. Condition (c) connects EACH design to its own intended use. -/
structure Detector where
  knowing : T
  possesses : T
  makes : T
  sellsOffersOrDistributes : T
  shieldingPurpose : T
  intentToCommitAidOrAbetTheft : T
  designedForDeactivation : T
  designedForRemoval : T
  intendedDeactivation : T
  intendedRemoval : T
  permissionMerchant : T
  permissionOwner : T
  permissionLawfulHolder : T
  intentionallyDeactivated : T
  intentionallyRemoved : T
  priorToPurchase : T
  retailEstablishment : T
  intentToStealThisItem : T
def distribution (f : Detector) := both f.knowing (alt f.makes f.sellsOffersOrDistributes)
def noPermission (f : Detector) := neg (anyOf [f.permissionMerchant,f.permissionOwner,f.permissionLawfulHolder])
def shieldA (f : Detector) := both (distribution f) f.shieldingPurpose
def shieldB (f : Detector) := every [f.knowing,f.possesses,f.shieldingPurpose,f.intentToCommitAidOrAbetTheft]
def toolC (f : Detector) := every [f.knowing,f.possesses,noPermission f,
  alt (both f.designedForDeactivation f.intendedDeactivation) (both f.designedForRemoval f.intendedRemoval)]
def toolD (f : Detector) := every [distribution f,noPermission f,
  alt f.designedForDeactivation f.designedForRemoval]
def removalE (f : Detector) := every [alt f.intentionallyDeactivated f.intentionallyRemoved,
  f.priorToPurchase,f.retailEstablishment,f.intentToStealThisItem]
def receipt30C (intentToCheatOrDefraudRetailer salesOrReturnReceipt priceTicket upcLabel
    possessesUsesUttersTransfers makesAltersCounterfeitsReproduces : T) :=
  every [intentToCheatOrDefraudRetailer,anyOf [salesOrReturnReceipt,priceTicket,upcLabel],
    alt possessesUsesUttersTransfers makesAltersCounterfeitsReproduces]

/- §30D. Input is a selected series in a candidate period, not all historical
   events. Each event describes a distinct, legally valued taking. -/
structure Event where
  day : Nat
  county : Nat
  cents : Option Nat
  tangibleRetailStock : T
  stolen : T
  embezzled : T
  fraudOrFalsePretense : T
  otherIllegalMeans : T
  resaleOrReentry : T
def eligibleEvent (e : Event) := every [e.tangibleRetailStock,e.resaleOrReentry,
   anyOf [e.stolen,e.embezzled,e.fraudOrFalsePretense,e.otherIllegalMeans]]
def amount (values : List (Option Nat)) := values.foldr (fun a b => do
    let x ← a
    let z ← b
    pure (x+z)) (some 0)
def seriesTotal (es : List Event) := amount (es.map Event.cents)
def withinWindow (start : Nat) (e : Event) := money (start ≤ e.day ∧ e.day < start + 180)
def organized (aggravated : Bool) (others : Option Nat) (start : Nat) (es : List Event) :=
  every [atLeast others 2,every (es.map (fun e => both (withinWindow start e) (eligibleEvent e))),
    above (seriesTotal es) (if aggravated then 1000000 else 250000)]
def venue (organizedTheft : T) (es : List Event) (county : Nat) :=
  both organizedTheft (some (es.any (fun e => e.county == county)))
def leader (conspiresWithOthers organizer supervisor financier manager targetsB targetsC : T) :=
  every [conspiresWithOthers,anyOf [organizer,supervisor,financier,manager],alt targetsB targetsC]

/- §§31–33A. The actors, writing, title and transaction are event-specific. -/
def signature31 (fraudIntent falsePretenseCausedSignature writtenInstrument forgeryIfFalselyMade : T) :=
  every [fraudIntent,falsePretenseCausedSignature,writtenInstrument,forgeryIfFalselyMade]
structure Captain where
  isCaptain : T
  embezzled : T
  fraudulentConversionOrAppropriation : T
  heldPossessedDelivered : T
  belongsInPartToCrew : T
  belongsInPartToOwners : T
  belongsInPartToSuppliers : T
  jointChartererOrPartner : T
def captain32 (f : Captain) := every [f.isCaptain,alt f.embezzled f.fraudulentConversionOrAppropriation,
  f.heldPossessedDelivered,anyOf [f.belongsInPartToCrew,f.belongsInPartToOwners,f.belongsInPartToSuppliers]]
def transaction33 (fraudIntent obtainedByFalsePretense billOrNoteMadeAcceptedEndorsed
    securityReleasedSubstituted paymentTimeExtended writtenObligationReleasedAltered : T) :=
  every [fraudIntent,obtainedByFalsePretense,anyOf [billOrNoteMadeAcceptedEndorsed,
    securityReleasedSubstituted,paymentTimeExtended,writtenObligationReleasedAltered]]
structure Credit where
  fraudIntent : T
  falseInWriting : T
  financialConditionMeansAbilitySelfOrOther : T
  therebyObtainedCreditForSelfOrOther : T
  bankTrustOrBankingInstitution : T
  businessMakingMortgageLoans : T
  businessIssuingMortgageCommitments : T
  retailSellerGoodsOrServices : T
  accustomedToGrantCredit : T
def credit33 (f : Credit) := every [f.fraudIntent,f.falseInWriting,
  f.financialConditionMeansAbilitySelfOrOther,f.therebyObtainedCreditForSelfOrOther,
  anyOf [f.bankTrustOrBankingInstitution,f.businessMakingMortgageLoans,f.businessIssuingMortgageCommitments,
    both f.retailSellerGoodsOrServices f.accustomedToGrantCredit]]
structure Service where
  computerSystemProgramOrNetworkUse : T
  accessOrCopyData : T
  offeredToOthersByProprietorOrOperator : T
  monetaryConsideration : T
  intentToDefraud : T
  obtained : T
  attempted : T
  assistedAnotherObtaining : T
  falseRepresentationOrStatement : T
  unauthorizedCharge : T
  installingOrTampering : T
  otherMeans : T
def computer33A (f : Service) := every [alt f.computerSystemProgramOrNetworkUse f.accessOrCopyData,
  f.offeredToOthersByProprietorOrOperator,f.monetaryConsideration,f.intentToDefraud,
  anyOf [f.obtained,f.attempted,f.assistedAnotherObtaining],
  anyOf [f.falseRepresentationOrStatement,f.unauthorizedCharge,f.installingOrTampering,f.otherMeans]]

-- Custody choices are mutually exclusive. Noncustodial sentences require months=0.
inductive Place | absent | state | house | jail | unspecified deriving DecidableEq
structure Sentence where
  place : Place
  months : Nat
  fine : Nat
def term (s : Sentence) (p : Place) (minMonths maxMonths : Nat) :=
  money (s.place = p ∧ minMonths ≤ s.months ∧ s.months ≤ maxMonths)
def fineIn (s : Sentence) (lo hi : Nat) := money (lo ≤ s.fine ∧ s.fine ≤ hi)
def alone (s : Sentence) (fine : T) := both (term s .absent 0 0) fine
def custody (s : Sentence) (test : T) := both test (money (s.fine = 0))
def optionalBoth (s : Sentence) (imprison fine : T) :=
  alt (alone s fine) (both imprison (alt (money (s.fine = 0)) fine))
def highPenalty (s : Sentence) :=
  alt (custody s (term s .state 1 60)) (both (term s .jail 1 24) (fineIn s 1 2500000))
def lowPenalty (s : Sentence) :=
  alt (custody s (term s .jail 1 12)) (alone s (fineIn s 1 150000))
def ordinaryHigh (gun : T) (v : Option Nat) := alt gun (above v 120000)
def penalty30 (gun : T) (v : Option Nat) (s : Sentence) :=
  consensus (ordinaryHigh gun v) (highPenalty s) (lowPenalty s)
def penaltyElder (v : Option Nat) (s : Sentence) :=
  consensus (above v 25000)
    (optionalBoth s (alt (term s .state 1 120) (term s .house 1 30)) (fineIn s 1 5000000))
    (optionalBoth s (term s .house 1 30) (fineIn s 1 100000))
def restitutionMay (convictedUnder5 : T) (propertyValue proposed : Option Nat) :=
  both convictedUnder5 (do
    let v ← propertyValue
    let r ← proposed
    pure (v == r))
def shopLowPenalty (prior : Option Nat) (s : Sentence) :=
  consensus (atLeast prior 2)
    (optionalBoth s (term s .jail 1 24) (fineIn s 1 50000))
    (consensus (atLeast prior 1) (alone s (fineIn s 10000 50000)) (alone s (fineIn s 1 25000)))
def penalty30A (retail prior : Option Nat) (s : Sentence) :=
  consensus (atLeast retail 25000)
    (optionalBoth s (term s .house 1 30) (fineIn s 1 100000)) (shopLowPenalty prior s)
def penalty30BC (isB : Bool) (s : Sentence) :=
  optionalBoth s (alt (term s .house 1 30) (term s .state 1 60))
    (fineIn s 1 (if isB then 2500000 else 1000000))
def penalty30D (aggravated : Bool) (s : Sentence) :=
  custody s (term s .state 1 (if aggravated then 180 else 120))
def penaltyLeader (seizedAtArrest : Option Nat) (s : Sentence) :=
  optionalBoth s (term s .state 1 240)
    (both (money (s.fine > 0)) (alt (money (s.fine ≤ 25000000))
      (seizedAtArrest.map fun v => decide (s.fine ≤ 5*v))))
def penalty31 (s : Sentence) :=
  alt (custody s (term s .state 1 120)) (both (term s .jail 1 24) (fineIn s 1 50000))
def penalty33A (s : Sentence) := optionalBoth s (term s .house 1 30) (fineIn s 1 300000)
-- §32/33 punishments via separately confirmed legal link; no firearm or
-- special victim assumed in directory examples.
def linked (offense ordinaryLinkApplies : T) (value : Option Nat) (s : Sentence) :=
  every [offense,ordinaryLinkApplies,penalty30 n value s]

-- Historical comparator only. St.2018 c.69 §137 removed this provision.
def oldCarrier (prior : Bool) (s : Sentence) :=
  optionalBoth s (term s .unspecified (if prior then 18 else 6) 30)
    (fineIn s (if prior then 15000 else 5000) 60000)
def carrierClause (newVersion fromConveyanceOfCarrierOrExpress theftFound : T) :=
  every [neg newVersion,fromConveyanceOfCarrierOrExpress,theftFound]

-- The directory's advisory groups do not change the statutory sentence.
inductive Tier | low | under10 | middle | upper deriving DecidableEq
def tier (threshold : Nat) (v : Option Nat) (t : Tier) := v.map fun c =>
  match t with
  | .low => decide (c ≤ threshold)
  | .under10 => decide (threshold < c ∧ c < 1000000)
  | .middle => decide (1000000 ≤ c ∧ c < 5000000)
  | .upper => decide (5000000 ≤ c)
structure Episode where
  conduct : Act
  applicableShop : T
  retailOfGoodsObtained : Option Nat
  theftValue : Option Nat
def chargeable (e : Episode) := afterShop (theft30 e.conduct) e.applicableShop e.retailOfGoodsObtained
def scheme (singleContinuingPlan chargedTogether : T) (events : List Episode) :=
  every [singleContinuingPlan,chargedTogether,money (2 ≤ events.length),every (events.map chargeable)]
def aggregate (events : List Episode) := amount (events.map Episode.theftValue)
def schemeRow (onePlan together : T) (events : List Episode) (group : Tier) (s : Sentence) :=
  every [scheme onePlan together events,tier 120000 (aggregate events) group,penalty30 n (aggregate events) s]
def elderRow (e : Episode) (protectedFinding : T) (group : Tier) (s : Sentence) :=
  every [chargeable e,protectedFinding,tier 25000 e.theftValue group,penaltyElder e.theftValue s]
def singleRow (e : Episode) (group : Tier) (s : Sentence) :=
  every [chargeable e,tier 120000 e.theftValue group,penalty30 n e.theftValue s]
def linkedRow (offense confirmed : T) (value : Option Nat) (group : Tier) (s : Sentence) :=
  both (tier 120000 value group) (linked offense confirmed value s)

def basic : Act := ⟨y,y,y,y,n,n,n,n,n,n,n,n,n,n,n,n,n,n⟩
def noTaking : Act := { basic with took := n, moved := n }
def lied : Act := { noTaking with falseFact := y,knewOrBelievedFalse := y,intendedReliance := y,relied := y,partedBecauseOfStatement := y }
def hidden : Act := { noTaking with entrustedInConfidence := y,unlawful := y,secreted := y,intentToConvert := y,intentToStealOrEmbezzle := y }
def incident (v : Nat) : Episode := ⟨basic,n,none,some v⟩
def shopBase : Shop := ⟨y,y,y,n,n,n,n,n,n,n,n,n,n,n,n,n,n⟩
def shopExample : Shop := { shopBase with possessionCarryOrTransferDirectOrCaused := y,deprivationOrConversionWithoutPayment := y }
def tools : Detector := ⟨y,y,n,y,y,y,y,n,y,n,n,n,n,n,y,y,y,y⟩
def event (day county value : Nat) : Event := ⟨day,county,some value,y,y,n,n,n,y⟩
def pairOf (v : Nat) := [incident (v/2),incident (v-v/2)]
def series (v : Nat) := [event 0 1 200000,event 179 2 v]
def captain : Captain := ⟨y,n,y,y,n,n,y,y⟩
def credit : Credit := ⟨y,y,y,y,n,n,y,n,n⟩
def service : Service := ⟨n,y,y,y,y,n,y,n,n,n,n,y⟩
def legalVictim := protectedVictim (some 60) n n n n
def regular := Sentence.mk .state 60 0
def small := Sentence.mk .jail 12 0
def gun := firearm121 n n y n n
def target := transaction33 y y n n y n
def tradeExample := trade30 hidden ⟨y,n,n,n,n⟩
def detectorRow (elements : T) := both elements (penalty30BC true regular)
theorem claimOfRight : theft30 basic = y ∧
    theft30 {basic with honestRightClaim := y,reasonableClaim := y} = n ∧
    theft30 {basic with honestRightClaim := y,reasonableClaim := none} = none := by decide
theorem possessionAndPurpose : theft30 {basic with moved := n} = n ∧
    theft30 {basic with permanentDeprivation := n} = n ∧ theft30 {basic with propertyOfAnother := none} = none := by decide
theorem relianceNecessary : theft30 lied = y ∧ theft30 {lied with relied := n} = n ∧
    theft30 {lied with knewOrBelievedFalse := none} = none ∧
    theft30 {lied with partedBecauseOfStatement := n} = n := by decide
theorem secretedWithIntent : theft30 hidden = y ∧ theft30 {hidden with intentToConvert := n} = n ∧
    theft30 {hidden with entrustedInConfidence := n} = none := by decide
theorem tradeAmbiguity : tradeExample = y ∧
    trade30 {hidden with intentToConvert := n} ⟨y,n,n,n,n⟩ = none ∧
    trade30 {hidden with secreted := n,intentToConvert := n} ⟨y,n,n,n,y⟩ = n := by decide
theorem ordinaryBoundary : ordinaryHigh n (some 120000) = n ∧
    ordinaryHigh n (some 120001) = y ∧ ordinaryHigh none (some 120001) = y ∧
    ordinaryHigh none (some 1) = none := by decide
theorem excludedFirearms : gun = y ∧ ordinaryHigh gun none = y ∧
    firearm121 y n n y n = n ∧ firearm121 y n n n y = n := by decide
theorem conjunctionHighOnly : highPenalty ⟨.jail,24,0⟩ = n ∧ highPenalty ⟨.absent,0,1⟩ = n ∧
    highPenalty ⟨.jail,24,2500000⟩ = y ∧ lowPenalty ⟨.jail,12,1⟩ = n := by decide
theorem elderBoundary : legalVictim = y ∧ protectedVictim (some 59) n y y y = n ∧
    protectedVictim none y y n y = y ∧ protectedVictim (some 59) y y n n = n := by decide
theorem elderMoney : penaltyElder (some 25000) ⟨.state,1,0⟩ = n ∧
    penaltyElder (some 25001) ⟨.state,120,5000000⟩ = y ∧
    penaltyElder none ⟨.house,30,0⟩ = y ∧ restitutionMay y (some 1) (some 1) = y := by decide
theorem shopVsArrest : penalty30A (some 25000) none ⟨.house,30,0⟩ = y ∧
    arrest30 y y (some 25000) = n ∧ arrest30 y y (some 25001) = y ∧
    arrest30A y y n y = y ∧ arrest30A y n n y = n := by decide
theorem preciseDivergence (v : Nat) :
    (atLeast (some v) 25000 = y ∧ above (some v) 25000 = n) ↔ v = 25000 := by
  simp [atLeast,above,y,n]; omega
theorem shopEvenIfFirearm : afterShop (theft30 basic) (shoplifting shopExample) (some 24999) = n ∧
    ordinaryHigh gun (some 24999) = y ∧ afterShop y y (some 25000) = y ∧ afterShop y y none = none := by decide
theorem concealmentNeedsOffer :
    shoplifting {shopBase with concealed := y,proceedsUseBenefitOrConversionWithoutPayment := y} = y ∧
    shoplifting {shopBase with offeredForSale := n,displayedHeldOrStored := y,concealed := y,proceedsUseBenefitOrConversionWithoutPayment := y} = n := by decide
theorem priceTagNeedsAttempt :
    shoplifting {shopBase with changedMovedRemovedValueMark := y,intentToDepriveAllOrPart := y} = n ∧
    shoplifting {shopBase with changedMovedRemovedValueMark := y,intentToDepriveAllOrPart := y,attemptedUnderpricedPurchase := y} = y := by decide
theorem priceAndContainer :
    shoplifting {shopBase with changedContainer := y,intentToDepriveAllOrPart := y} = y ∧
    shoplifting {shopBase with understatedValue := y,intentToDepriveFullValue := y} = y ∧
    shoplifting {shopBase with understatedValue := y,intentToDepriveAllOrPart := y} = n := by decide
theorem cartConsent :
    shoplifting {shopBase with removedCartFromPremises := y,permanentDeprivationOfCart := y} = y ∧
    shoplifting {shopBase with removedCartFromPremises := y,permanentDeprivationOfCart := y,contemporaneousConsent := y} = n := by decide
theorem shopPriorCount : shopLowPenalty (some 0) ⟨.absent,0,9999⟩ = y ∧
    shopLowPenalty (some 1) ⟨.absent,0,9999⟩ = n ∧
    shopLowPenalty (some 1) ⟨.absent,0,10000⟩ = y ∧
    shopLowPenalty (some 1) ⟨.jail,1,0⟩ = n ∧ shopLowPenalty (some 2) ⟨.jail,1,0⟩ = y ∧
    shopLowPenalty none ⟨.absent,0,10000⟩ = y := by decide
theorem shieldingIntent :
    shieldA {tools with intentToCommitAidOrAbetTheft := n} = y ∧
    shieldB {tools with intentToCommitAidOrAbetTheft := n} = n := by decide
theorem pairedUse :
    toolC {tools with intendedDeactivation := n,intendedRemoval := y} = n ∧
    toolC {tools with permissionLawfulHolder := y} = n ∧
    toolD {tools with permissionOwner := none} = none ∧
    removalE {tools with priorToPurchase := n} = n := by decide
theorem receiptRequiresFraud : receipt30C n y n n y n = n ∧ receipt30C y n y n y n = y ∧
    penalty30BC false ⟨.state,60,1000001⟩ = n ∧ penalty30BC true ⟨.state,60,1000001⟩ = y := by decide
theorem windowLastDay : organized false (some 2) 0 (series 50001) = y ∧
    organized false (some 2) 0 [event 0 1 200000,event 180 2 50001] = n ∧
    organized false (some 1) 0 (series 50001) = n := by decide
theorem strictSeries : organized false (some 2) 0 (series 50000) = n ∧
    organized false (some 2) 0 (series 800000) = y ∧ organized true (some 2) 0 (series 800000) = n ∧
    organized true (some 2) 0 (series 800001) = y ∧ organized false (some 2) 0 (series 800001) = y := by decide
theorem aggravatedImpliesOrdinaryValue (v : Nat) (h : 1000000 < v) : 250000 < v := by omega
theorem purposeAndPlace : organized false (some 2) 0 [{event 1 7 400000 with resaleOrReentry := n}] = n ∧
    venue y (series 50001) 2 = y ∧ venue y (series 50001) 3 = n := by decide
theorem leaderIndependent : leader y n n y n y n = y ∧ leader y n n n n y y = n ∧
    penaltyLeader none ⟨.state,240,25000000⟩ = y ∧
    penaltyLeader none ⟨.state,240,25000001⟩ = none ∧
    penaltyLeader (some 6000000) ⟨.absent,0,30000000⟩ = y := by decide
theorem seizureCrossing (v : Nat) : 5*v > 25000000 ↔ v > 5000000 := by omega
theorem oldPenaltyWitness : oldCarrier false ⟨.unspecified,6,0⟩ = y ∧
    oldCarrier true ⟨.unspecified,6,0⟩ = n ∧ oldCarrier true ⟨.unspecified,18,0⟩ = y ∧
    lowPenalty ⟨.jail,18,0⟩ = n ∧ carrierClause y y y = n := by decide
theorem carrierDateUnresolved : carrierClause none y y = none ∧
    oldCarrier true ⟨.absent,0,15000⟩ = y ∧ oldCarrier false ⟨.absent,0,4999⟩ = n := by decide
theorem chargeElection : schemeRow y y (pairOf 120001) .under10 regular = y ∧
    schemeRow y n (pairOf 120001) .under10 regular = n ∧
    schemeRow none y (pairOf 120001) .under10 regular = none ∧
    penalty30 n (some 60001) regular = n := by decide
theorem shopBeforeAggregation :
    scheme y y [⟨basic,y,some 20000,some 20000⟩,incident 110000] = n ∧
    scheme y y [incident 20000,incident 110000] = y := by decide
theorem distinctAdvisoryTiers :
    tier 120000 (some 5000000) .upper = y ∧ tier 120000 (some 5000000) .middle = n ∧
    tier 120000 (some 1000000) .under10 = n ∧ tier 120000 (some 1000000) .middle = y := by decide
theorem forgedIfFalselyMade : signature31 y y y n = n ∧ penalty31 ⟨.jail,24,0⟩ = n ∧
    penalty31 ⟨.jail,24,50000⟩ = y ∧ penalty31 ⟨.absent,0,50000⟩ = n := by decide
theorem captainPartnership (c : Captain) : captain32 {c with jointChartererOrPartner := y} =
    captain32 {c with jointChartererOrPartner := n} := by rfl
theorem ownershipAndLink : captain32 {captain with belongsInPartToSuppliers := n} = n ∧
    linked (captain32 captain) none (some 120001) regular = none ∧ linked target n (some 120001) regular = n := by decide
theorem falseTransaction : transaction33 y y n n n n = n ∧ target = y ∧
    transaction33 y y n y n n = y ∧ transaction33 y n n y n n = n := by decide
theorem creditWriting :
    credit33 {credit with falseInWriting := n} = n ∧
    credit33 {credit with businessIssuingMortgageCommitments := n,retailSellerGoodsOrServices := y} = n ∧
    credit33 {credit with businessIssuingMortgageCommitments := n,retailSellerGoodsOrServices := y,accustomedToGrantCredit := y} = y := by decide
theorem commercialAttempt : computer33A service = y ∧
    computer33A {service with monetaryConsideration := n} = n ∧
    computer33A {service with attempted := n,assistedAnotherObtaining := y} = y ∧
    penalty33A ⟨.house,30,300000⟩ = y ∧ penalty33A ⟨.house,30,300001⟩ = n := by decide

theorem consentDistinguished : theft30 {basic with ownerConsent := y} = n ∧
    theft30 {lied with ownerConsent := y} = y ∧
    theft30 {hidden with ownerConsent := none} = none := by decide
theorem twoLowRetailEvents :
    scheme y y [⟨basic,y,some 20000,some 20000⟩,⟨basic,y,some 20000,some 20000⟩] = n ∧
    afterShop y y (some (20000+20000)) = y := by decide
theorem historicalTermDisjoint (m : Nat) : ¬ (18 ≤ m ∧ m ≤ 30 ∧ 1 ≤ m ∧ m ≤ 12) := by omega
theorem exactOlderWindow (c : Nat) :
    (above (some c) 25000 = y ∧ ordinaryHigh n (some c) = n) ↔
      (25001 ≤ c ∧ c ≤ 120000) := by
  simp [above,atLeast,ordinaryHigh,alt,n,y]
  split <;> simp_all <;> omega
theorem noSharedWindow (s : Nat) :
    ¬ (withinWindow s (event 0 1 150000) = y ∧ withinWindow s (event 180 1 150000) = y) := by
  simp [withinWindow,event,money,y]; omega
theorem aggregateWindow (a b : Nat) :
    (a ≤ 120000 ∧ b ≤ 120000 ∧ a+b > 120000) ↔
      (a ≤ 120000 ∧ 120001-a ≤ b ∧ b ≤ 120000) := by omega

def rows : List (Nat × T) :=
  [(1568,schemeRow y y (pairOf 115000) .low small),
   (1569,singleRow (incident 115000) .low small),
   (1570,every [carrierClause n y (theft30 basic),oldCarrier false ⟨.unspecified,6,0⟩,neg (carrierClause y y y)]),
   (1571,every [carrierClause n y (theft30 basic),oldCarrier true ⟨.unspecified,18,0⟩,neg (carrierClause y y y)]),
   (1572,both (chargeable (incident 1)) (penalty30 gun (some 1) regular)),
   (1573,singleRow (incident 150000) .under10 regular),
   (1574,singleRow (incident 1600000) .middle regular),
   (1575,singleRow (incident 5200000) .upper regular),
   (1576,schemeRow y y (pairOf 150000) .under10 regular),
   (1577,schemeRow y y (pairOf 1600000) .middle regular),
   (1578,schemeRow y y (pairOf 5200000) .upper regular),
   (1579,both (afterShop tradeExample n none) (highPenalty regular)),
   (1580,elderRow (incident 25000) legalVictim .low ⟨.house,30,0⟩),
   (1581,elderRow (incident 150000) legalVictim .under10 ⟨.state,120,0⟩),
   (1582,elderRow (incident 1600000) legalVictim .middle ⟨.state,120,0⟩),
   (1583,elderRow (incident 5200000) legalVictim .upper ⟨.state,120,0⟩),
   (1584,both (shoplifting shopExample) (penalty30A (some 24999) (some 2) ⟨.jail,24,50000⟩)),
   (1585,both (shoplifting shopExample) (penalty30A (some 25000) none ⟨.house,30,0⟩)),
   (1586,detectorRow (shieldA tools)),
   (1587,detectorRow (shieldB tools)),
   (1588,detectorRow (toolC tools)),
   (1589,detectorRow (toolD tools)),
   (1590,detectorRow (removalE tools)),
   (1591,both (receipt30C y n n y y n) (penalty30BC false regular)),
   (1592,both (organized false (some 2) 0 (series 50001)) (penalty30D false ⟨.state,120,0⟩)),
   (1593,both (organized true (some 2) 0 (series 800001)) (penalty30D true ⟨.state,180,0⟩)),
   (1594,both (leader y n n y n y n) (penaltyLeader (some 6000000) ⟨.state,240,30000000⟩)),
   (1595,both (signature31 y y y y) (penalty31 ⟨.state,120,0⟩)),
   (1596,linkedRow (captain32 captain) y (some 115000) .low small),
   (1597,linkedRow (captain32 captain) y (some 150000) .under10 regular),
   (1598,linkedRow (captain32 captain) y (some 1600000) .middle regular),
   (1599,linkedRow (captain32 captain) y (some 5200000) .upper regular),
   (1600,linkedRow target y (some 115000) .low small),
   (1601,linkedRow target y (some 150000) .under10 regular),
   (1602,linkedRow target y (some 1600000) .middle regular),
   (1603,linkedRow target y (some 5200000) .upper regular),
   (1604,linkedRow (credit33 credit) y (some 115000) .low small),
   (1605,linkedRow (credit33 credit) y (some 150000) .under10 regular),
   (1606,linkedRow (credit33 credit) y (some 1600000) .middle regular),
   (1607,linkedRow (credit33 credit) y (some 5200000) .upper regular),
   (1608,both (computer33A service) (penalty33A ⟨.house,30,300000⟩))]
def check : IO Unit := do
  for (i,a) in rows do
    unless a == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for c in [24500:25501] do
    let v := some c
    unless (excludes30 y v == y) == (c < 25000) &&
      (penalty30A v (some 0) ⟨.house,30,0⟩ == y) == (c ≥ 25000) &&
      (penaltyElder v ⟨.state,120,0⟩ == y) == (c > 25000) &&
      (arrest30 y y v == y) == (c > 25000) do
      throw (IO.userError "shop/elder/arrest boundary")
    count := count + 1
  IO.println s!"PASS {count} amounts"
#eval check
end Taking

#print axioms Taking.claimOfRight
#print axioms Taking.possessionAndPurpose
#print axioms Taking.relianceNecessary
#print axioms Taking.secretedWithIntent
#print axioms Taking.tradeAmbiguity
#print axioms Taking.ordinaryBoundary
#print axioms Taking.excludedFirearms
#print axioms Taking.conjunctionHighOnly
#print axioms Taking.elderBoundary
#print axioms Taking.elderMoney
#print axioms Taking.shopVsArrest
#print axioms Taking.preciseDivergence
#print axioms Taking.shopEvenIfFirearm
#print axioms Taking.concealmentNeedsOffer
#print axioms Taking.priceTagNeedsAttempt
#print axioms Taking.priceAndContainer
#print axioms Taking.cartConsent
#print axioms Taking.shopPriorCount
#print axioms Taking.shieldingIntent
#print axioms Taking.pairedUse
#print axioms Taking.receiptRequiresFraud
#print axioms Taking.windowLastDay
#print axioms Taking.strictSeries
#print axioms Taking.aggravatedImpliesOrdinaryValue
#print axioms Taking.purposeAndPlace
#print axioms Taking.leaderIndependent
#print axioms Taking.seizureCrossing
#print axioms Taking.oldPenaltyWitness
#print axioms Taking.carrierDateUnresolved
#print axioms Taking.chargeElection
#print axioms Taking.shopBeforeAggregation
#print axioms Taking.distinctAdvisoryTiers
#print axioms Taking.forgedIfFalselyMade
#print axioms Taking.captainPartnership
#print axioms Taking.ownershipAndLink
#print axioms Taking.falseTransaction
#print axioms Taking.creditWriting
#print axioms Taking.commercialAttempt
#print axioms Taking.consentDistinguished
#print axioms Taking.twoLowRetailEvents
#print axioms Taking.historicalTermDisjoint
#print axioms Taking.exactOlderWindow
#print axioms Taking.noSharedWindow
#print axioms Taking.aggregateWindow
