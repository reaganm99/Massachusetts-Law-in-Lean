import Std
namespace MAEnterprise

inductive T where | y | n | u deriving DecidableEq, Repr
open T
def con : T → T → T
| y,b => b
| n,_ => n
| u,n => n
| u,_ => u
def dis : T → T → T
| n,b => b
| y,_ => y
| u,y => y
| u,_ => u
def neg : T → T | y => n | n => y | u => u
infixr:60 " ⋏ " => con
infixr:56 " ⋎ " => dis
def test (p : Bool) := if p then y else n
def testNum (v : Option Nat) (f : Nat → Bool) : T :=
  match v with
  | none => u
  | some a => test (f a)
def choose (v a b : T) : T :=
  match v with
  | y => a
  | n => b
  | u => if a = b then a else u
inductive Prior where
| s5 | s7 | s8 | s9 | s11 | s15 | s16 | s17 | s17A | unlisted
deriving Repr, DecidableEq, BEq
structure History where
  provision : Prior
  afterConvictionWithinFiveYears : T
def repeat10 : Option (List History) → T
| none => u
| some xs => xs.foldr (fun z seen =>
    (test (z.provision != .unlisted) ⋏ z.afterConvictionWithinFiveYears) ⋎ seen) n

-- Each entry is a distinct individual on the relevant branch. Bare customers
-- supply no services; naming in an illustrative indictment is not a count gate.
structure Worker where
  named : Bool
  serviceOrAid : T
  excluded : T
def countable (w : Worker) := w.serviceOrAid ⋏ neg w.excluded
def four : Option (List Worker) → T
| none => u
| some xs =>
  if 4 ≤ (xs.filter fun w => decide (countable w = y)).length then y
  else if (xs.filter fun w => decide (countable w ≠ n)).length < 4 then n
  else u

-- Disjoint statutory charges in cents over num/den years.
structure Loan where
  principal : Nat
  num : Nat
  den : Nat
  interest : Nat
  charges : Nat
  includedDefault : Nat
  thirdParty : Nat
  lenderKnew : T
  discoverable : T
def crosses (l : Loan) (other : Nat) :=
  if l.principal = 0 ∨ l.num = 0 ∨ l.den = 0 then u else
  test (l.principal * l.num < 5 * (l.interest + l.charges + l.includedDefault + other) * l.den)
def above20 : Option Loan → T
| none => u
| some l => choose (l.lenderKnew ⋎ l.discoverable) (crosses l l.thirdParty) (crosses l 0)

-- Holdings after purchase in one class. Avoid counting a share twice.
structure Holding where
  purchaser : Nat
  family : Nat
  coveredAssociates : Nat
  outstanding : Nat
def belowOne (h : Holding) : T :=
  let held := h.purchaser + h.family + h.coveredAssociates
  if h.outstanding = 0 ∨ h.outstanding < held then u else test (100 * held < h.outstanding)
def allClasses : Option (List Holding) → T
| none | some [] => u
| some xs => xs.foldr (fun h a => belowOne h ⋏ a) y

inductive F where
| moneyLottery | outsideState | printAid | organizingRole | authorized128A5
| ticketOrShare | saleOrOffer | possesses | negotiationIntent | assistsDisposition
| whistBridgeChance | admissionEntirelyDonated | licensed10 | beanoOrCoveredSale
| knowingly | organizes | receivesReturns | illegalLottery | illegalBetsOrPools | merelyBettor
| covered17 | keepsOccupiesOrFound | apparatusForPurpose | present | engagedBusiness
| relevantActor | actualBetBusiness | premisesRole | knowinglyAllows | deviceUseOrPermission
| compensatedDepositary | compliantOrganizer23K | compliantOrganizer23N
| trackOwnerOnly | noKnowledgeOrConsent | mereTrackPresence | participates
| authorized23N | useOfCommunication | controlsPremises | subscriber | knowinglyPermits
| fictitiousProcurement | purpose17A | placementAuthorized5C
| managesPolicy | enumeratedArticleAct | receivesValue | dispositionPurpose | assistsTicketAct
| primaFacieArticle19 | issuanceOrDelivery | placeInProceeding | markings21
| competentOfficer | reasonableCause | coveredObstruction | firstOrder
| personal | ownerUnavailable | bothPostings | neglectSevenDays | removed
| secondObstructionWithinYear | secondOrderWithinYear | servedSecond | ownerAtSecond
| furtherWithinTwoOfSecondNotice | furtherServiceInTime | servedFurther | ownerAtFurther
| moreThanTwoSinceThird
| equineStakeMA | competesOrAssists | agriculturalTrial | authorized180 | pursuant23K
| racingMeeting | sendsResults | sendsProgressWhileRunning | knowsUnlawfulUse
| newspaperNews | broadcastNews | deliberately | entersOrDrives | competingForPrize
| designatedSponsor | disguisedOrDifferent | wrongClass
| raceGround | localConsentAndLocation | otherContravention | controlsUsesOrAids
| securityOrCommodity | creditOrMargin | noBonaFideTrade | quotationSettlement
| thresholdSettlement | noDeliveryAndDifferences | makesOrOffers | shopAtWhichContractOffered
| keeperOrAssists | firstConviction | continuesAfterFirst | secondConviction
| quotationCommunication | intentProhibitedContract | intentAidProhibitedContract
| actualTransaction38 | customerDemand | noStatementIn24Hours
| businessAffairs | valuableBenefit | offersGivesAgrees | agentOfAnother | influenceIntent
| agentOrFiduciary | solicitsAcceptsAgrees | sourceNotExcluded | influenceUnderstanding
| oralWrittenPrinted | economicThreat | opportunityThreat | compelAgainstWill | valueDisposition
| laborDispute150A | sportsConnection | influenceLoss | limitVictory | coveredTarget | promisesOffersGives
| coveredRecipient | solicitsAccepts | boxingOrSparring | wagerOrPools
| moneyOrProperty | contractsChargesOrReceives | otherRateRegulation | regulatedLender
| priorAGNotice | accurateNameAddress | validTwoYears | maintainsCompleteRecords
| recordOfSameLoan | knowsContents | holderExemptD | borrowerPetition | equityCourt
| lender | publicizesNotice | solicitsWithNotice | privateAnswerOnly
| coveredPaper | sellsArrangesOrAssists | reasonToKnow | otherUsesForCredit
| representedAsOriginal | noAttribution | educationalInstitution | examForAnother | inMA
| related | notIsolated | atLeastOneAfterEffective | lastWithinFiveOfAnother
| illegalGamingDebt | unenforceableUsuryDebt | collection | enterprise | licensedNexus | ancillaryNexus
| acquiresOrRetains | receivesProceeds | reinvestsProceeds | realPropertyForGaming
| establishesOperates | employmentOrAssociation | conductsAffairs
| attempt123 | conspiracy123 | attemptConspiracy123
| openMarketPurchase | investmentPurpose | controlPurpose | assistControl | powerLegal | powerActual
deriving BEq, DecidableEq, Repr
structure Case where
  facts : F → T := fun _ => u
  history : Option (List History) := none
  managed : Option (List Worker) := none
  payers : Option (List Worker) := none
  loan : Option Loan := none
  incidents : Option Nat := none
  holdings : Option (List Holding) := none
instance : CoeFun Case (fun _ => F → T) := ⟨Case.facts⟩
def chapterDefense (x : Case) := (x .whistBridgeChance ⋏ x .admissionEntirelyDonated) ⋎
    (x .licensed10 ⋏ x .beanoOrCoveredSale)
def outside (x : Case) := x .moneyLottery ⋏ x .outsideState
def aid15 (x : Case) := outside x ⋏ neg (x .authorized128A5) ⋏ (x .printAid ⋎ x .organizingRole)
def section16 (x : Case) (inheritException : Bool) :=
  outside x ⋏ x .ticketOrShare ⋏ (if inheritException then neg (x .authorized128A5) else y) ⋏
    (x .saleOrOffer ⋎ (x .possesses ⋏ x .negotiationIntent) ⋎ x .assistsDisposition)
def group16A (x : Case) := x .knowingly ⋏ neg (x .merelyBettor) ⋏
  (x .illegalLottery ⋎ x .illegalBetsOrPools) ⋏
  ((x .organizes ⋏ four x.managed) ⋎ (x .receivesReturns ⋏ four x.payers))
def protection24 (x : Case) :=
  ((x .trackOwnerOnly ⋏ x .noKnowledgeOrConsent) ⋎ x .mereTrackPresence) ⋏ neg (x .participates)
def section17 (x : Case) := x .covered17 ⋏ neg (protection24 x) ⋏
  neg (x .compliantOrganizer23K ⋎ x .compliantOrganizer23N) ⋏
  ((x .keepsOccupiesOrFound ⋏ x .apparatusForPurpose) ⋎ (x .present ⋏ x .engagedBusiness) ⋎
   (x .relevantActor ⋏ x .actualBetBusiness) ⋎ (x .premisesRole ⋏ (x .knowinglyAllows ⋎ x .deviceUseOrPermission)) ⋎
   x .compensatedDepositary)
def section17A (x : Case) := neg (x .authorized23N ⋎ x .placementAuthorized5C) ⋏
  x .purpose17A ⋏ (x .useOfCommunication ⋎ ((x .controlsPremises ⋎ x .subscriber) ⋏ x .knowinglyPermits) ⋎
    x .fictitiousProcurement)
def policy18 (x : Case) := x .managesPolicy ⋎ x .enumeratedArticleAct ⋎ x .receivesValue ⋎
    (x .possesses ⋏ x .dispositionPurpose) ⋎ x .assistsTicketAct
def evidence19 (x : Case) := x .primaFacieArticle19 ⋎ x .issuanceOrDelivery
def evidence21 (x : Case) := x .placeInProceeding ⋏ x .markings21
def order25 (x : Case) := x .competentOfficer ⋏ x .reasonableCause ⋏ x .coveredObstruction ⋏
    x .firstOrder ⋏ (x .personal ⋎ (x .ownerUnavailable ⋏ x .bothPostings))
def removal25 (x : Case) := order25 x ⋏ x .neglectSevenDays
def second26 (x : Case) (form : Bool) := order25 x ⋏ x .removed ⋏ x .servedSecond ⋏
    (if form then x .secondOrderWithinYear else x .secondObstructionWithinYear)
def further26 (x : Case) (form : Bool) :=
  second26 x form ⋏ x .ownerAtFurther ⋏ x .servedFurther ⋏ neg (x .moreThanTwoSinceThird) ⋏
    (if form then x .furtherServiceInTime else x .furtherWithinTwoOfSecondNotice)
def race31 (x : Case) := x .equineStakeMA ⋏ x .competesOrAssists ⋏
    neg (x .agriculturalTrial ⋎ x .authorized180 ⋎ x .pursuant23K)
def section31A (x : Case) := x .racingMeeting ⋏ x .knowsUnlawfulUse ⋏ neg (x .broadcastNews) ⋏
    ((x .sendsResults ⋏ neg (x .newspaperNews)) ⋎ x .sendsProgressWhileRunning)
def section32 (x : Case) := x .knowingly ⋏ x .deliberately ⋏ x .entersOrDrives ⋏
    x .competingForPrize ⋏ ((x .designatedSponsor ⋏ x .disguisedOrDifferent) ⋎ x .wrongClass)
def nuisance34 (x : Case) := x .raceGround ⋏
  (neg (x .localConsentAndLocation) ⋎ race31 x ⋎ x .otherContravention)
-- The three settlement findings encode the defined parties' or keeper's intent.
def contract35 (x : Case) := x .securityOrCommodity ⋏ x .creditOrMargin ⋏
  ((x .noBonaFideTrade ⋏ (x .quotationSettlement ⋎ x .thresholdSettlement)) ⋎ x .noDeliveryAndDifferences)
def keeper (x : Case) := x .shopAtWhichContractOffered ⋏ x .keeperOrAssists
def section36 (x : Case) := (contract35 x ⋏ x .makesOrOffers) ⋎ keeper x
def deemedSecond (x : Case) := keeper x ⋏ x .firstConviction ⋏ x .continuesAfterFirst
def repeat36 (x : Case) := x .secondConviction ⋎ deemedSecond x
def section37 (x : Case) := x .securityOrCommodity ⋏ x .quotationCommunication ⋏
    (x .intentProhibitedContract ⋎ x .intentAidProhibitedContract)
def evidence38 (x : Case) := x .actualTransaction38 ⋏ x .customerDemand ⋏ x .noStatementIn24Hours
def bribe (x : Case) := x .businessAffairs ⋏ x .valuableBenefit ⋏
  ((x .offersGivesAgrees ⋏ x .agentOfAnother ⋏ x .influenceIntent) ⋎
   (x .agentOrFiduciary ⋏ x .solicitsAcceptsAgrees ⋏ x .sourceNotExcluded ⋏ x .influenceUnderstanding))
def threat (x : Case) := neg (x .laborDispute150A) ⋏ x .oralWrittenPrinted ⋏
    (x .economicThreat ⋎ x .opportunityThreat) ⋏ x .compelAgainstWill ⋏ x .valueDisposition
def sports (x : Case) := x .valuableBenefit ⋏ x .sportsConnection ⋏
  (x .influenceLoss ⋎ x .limitVictory) ⋏
  ((x .coveredTarget ⋏ x .promisesOffersGives) ⋎ (x .coveredRecipient ⋏ x .solicitsAccepts))
def regulated (x : Case) := x .otherRateRegulation ⋎ x .regulatedLender
def notified (x : Case) := x .priorAGNotice ⋏ x .accurateNameAddress ⋏ x .validTwoYears ⋏ x .maintainsCompleteRecords
def prohibitedRate (x : Case) := x .moneyOrProperty ⋏ above20 x.loan ⋏ neg (regulated x ⋎ notified x)
def usury (x : Case) := prohibitedRate x ⋏ x .knowingly ⋏ x .contractsChargesOrReceives
def records (x : Case) := usury x ⋏ x .recordOfSameLoan ⋏ x .possesses ⋏ x .knowsContents ⋏ neg (x .holderExemptD)
def discretionaryEquity (x : Case) := prohibitedRate x ⋏ x .borrowerPetition ⋏ x .equityCourt
def misuse (x : Case) := neg (regulated x) ⋏ x .lender ⋏
    (x .publicizesNotice ⋎ x .solicitsWithNotice) ⋏ neg (x .privateAnswerOnly)
def academic (x : Case) := x .educationalInstitution ⋏ ((x .examForAnother ⋏ x .inMA) ⋎
    (x .coveredPaper ⋏ x .sellsArrangesOrAssists ⋏ (x .knowingly ⋎ x .reasonToKnow) ⋏
     x .otherUsesForCredit ⋏ x .representedAsOriginal ⋏ x .noAttribution))
def pattern271A (x : Case) := testNum x.incidents (· ≥ 3) ⋏ x .related ⋏ x .notIsolated ⋏
    x .atLeastOneAfterEffective ⋏ x .lastWithinFiveOfAnother
def debt271A (x : Case) := x .collection ⋏ (x .illegalGamingDebt ⋎ x .unenforceableUsuryDebt)
def protectedPurchase (x : Case) := x .openMarketPurchase ⋏ x .investmentPurpose ⋏
    neg (x .controlPurpose ⋎ x .assistControl ⋎ x .powerLegal ⋎ x .powerActual) ⋏ allClasses x.holdings
def businessNexus (x : Case) := x .enterprise ⋏ (x .licensedNexus ⋎ x .ancillaryNexus)
def completed271A (x : Case) := (pattern271A x ⋎ debt271A x) ⋏
  ((businessNexus x ⋏ x .acquiresOrRetains) ⋎
   (x .receivesProceeds ⋏ x .reinvestsProceeds ⋏
     (x .realPropertyForGaming ⋎ (businessNexus x ⋏ x .establishesOperates))) ⋎
   (businessNexus x ⋏ x .employmentOrAssociation ⋏ x .conductsAffairs))
def crime271A (x : Case) := x .knowingly ⋏ neg (protectedPurchase x) ⋏
    (completed271A x ⋎ x .attempt123 ⋎ x .conspiracy123 ⋎ x .attemptConspiracy123)
def counted (x : Case) (base : T) (repeatCase : Bool) :=
  neg (chapterDefense x) ⋏ base ⋏ (if repeatCase then repeat10 x.history else neg (repeat10 x.history))
def applies (x : Case) : Nat → T
| 2027 => counted x (aid15 x) false
| 2028 => counted x (aid15 x) true
| 2029 => counted x (section16 x true) false
| 2030 => counted x (section16 x true) true
| 2031 => group16A x ⋏ neg (chapterDefense x)
| 2032 => counted x (section17 x) false
| 2033 => counted x (section17 x) true
| 2034 => counted x (section17A x) false
| 2035 => counted x (section17A x) true
| 2036 => policy18 x ⋏ neg (chapterDefense x)
| 2037 => further26 x false
| 2038 => race31 x
| 2039 => section31A x
| 2040 => section32 x
| 2041 => nuisance34 x ⋏ x .controlsUsesOrAids
| 2042 => section36 x ⋏ neg (repeat36 x)
| 2043 => section36 x ⋏ repeat36 x
| 2044 => section37 x ⋏ neg (x .secondConviction)
| 2045 => section37 x ⋏ x .secondConviction
| 2046 => bribe x
| 2047 => threat x
| 2048 => sports x
| 2049 => x .boxingOrSparring ⋏ x .wagerOrPools ⋏ neg (x .authorized23N)
| 2050 => usury x
| 2051 => records x
| 2052 => academic x
| 2053 => crime271A x
| _ => u
end MAEnterprise
