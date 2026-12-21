import Std


namespace Instrument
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

def interval (x a b : Nat) := money (a ≤ x ∧ x ≤ b)
def agree (x z : T) := if x == z then x else none




-- 3-114. Result favors first term. Ties or inconsistent priorities have no winner here.
inductive Script | printed | typed | written
def rank : Script → Nat | .printed => 0 | .typed => 1 | .written => 2
def prefer (a b : Script) (wordsA wordsB : Bool) : T :=
  match compare (rank a) (rank b), compare wordsA.toNat wordsB.toNat with
  | .eq, .eq | .lt, .gt | .gt, .lt => none
  | .gt, _ | _, .gt => y
  | _, _ => n

-- 3-311. Inputs comprise findings made under the specified burdens.
structure Accord where
  goodFullTender : T := y
  unliquidated : T := y
  disputed : T := n
  obtainedPayment : T := y
  conspicuousItem : T := y
  conspicuousWriting : T := n
  org : T := n
  timelyConspicuousDirection : T := n
  designatedReceived : T := n
  repaymentTender : T := n
  elapsed : Option Nat := none
  knowsClaimant : T := n
  agentKnows : T := n
  directResponsibility : T := n
  reasonablyBeforeCollection : T := n
def discharge (a : Accord) : T :=
  let base := every [a.goodFullTender, alt a.unliquidated a.disputed,a.obtainedPayment]
  let designated := both a.org a.timelyConspicuousDirection
  let excluded := consensus designated (neg a.designatedReceived)
      (both a.repaymentTender (neg (above a.elapsed 90)))
  let knew := both a.reasonablyBeforeCollection
      (alt a.knowsClaimant (both a.agentKnows a.directResponsibility))
  both base (alt knew (both (alt a.conspicuousItem a.conspicuousWriting) (neg excluded)))

-- 3-406. First failure shown by asserting party. Second by precluded party.
def preclude (firstFailure substantial alteration forged good paid value collection : T) :=
  every [firstFailure, substantial, alt alteration forged,good,anyOf [paid,value,collection]]
def allocate (bar secondFailure substantialLoss : T) := every [bar,secondFailure,substantialLoss]
def exactShare (loss weightA weightB partA : Nat) :=
  money (0 < weightA+weightB ∧ partA ≤ loss ∧ (weightA+weightB)*partA = loss*weightA)

-- 3-412 + 3-415. Indorser route only.
def payingIndorser (paid dishonor noRecourse noticeNeeded notice bankAccepted checkItem : T)
    (presentOrCollectionAfterEndorsement : Option Nat) :=
  every [paid,dishonor,neg noRecourse,alt (neg noticeNeeded) notice,neg bankAccepted,
    alt (neg checkItem) (neg (above presentOrCollectionAfterEndorsement 30))]
def issuerDuty (note cashier selfDraft enforce indorser : T) :=
  both (anyOf [note,cashier,selfDraft]) (alt enforce indorser)
inductive Basis | issue | firstHolder | completion | discharged | unresolved
  deriving DecidableEq, Repr
def initial (issued : T) := match issued with
  | some true => Basis.issue | some false => .firstHolder | none => .unresolved
-- 3-115, 3-407. unauthorized = established lack of authority.
def terms (issued signedIncomplete completed unauthorized fraudulent affected assent barred
    payorOrDraweePaid tookValue good noNotice : T) : Basis :=
  let changed := both completed unauthorized
  let safe := every [alt (both payorOrDraweePaid fraudulent) tookValue, good,noNotice]
  let released := every [changed,fraudulent,affected,neg assent,neg barred,neg safe]
  let useCompleted := every [signedIncomplete,completed,alt (neg unauthorized) safe]
  match released,useCompleted with
  | some true,_ => .discharged
  | some false,some true => .completion
  | some false,some false => initial issued
  | _,_ => .unresolved
def effective601 (article simpleContract acquiredHdcRights notice : T) :=
  both (alt article simpleContract) (neg (both acquiredHdcRights (neg notice)))

-- 4-205, 4-206, 4-211
def bankHolder (customerDelivery collection holderAtDelivery received _indorsement : T) :=
  every [customerDelivery,collection,holderAtDelivery,received]
def bankWarranty (delivery collection collector payor drawer paid credited : T) :=
  let owed := every [delivery,collection,anyOf [collector,payor,drawer]]
  (owed,both owed (neg (alt paid credited)))
def identify (bankToBank agreed identifiesTransferor : T) :=
  every [bankToBank,agreed,identifiesTransferor]
def hdcOther (holder regular good overdueNotice dishonorNotice defaultNotice tamperingNotice
    claimNotice defenseNotice remaining302 : T) :=
  every [holder,regular,good,neg overdueNotice,neg dishonorNotice,neg defaultNotice,
    neg tamperingNotice,neg claimNotice,neg defenseNotice,remaining302]
def credit210 (used available : Nat) (advance : T) :=
  anyOf [money (used > 0),money (available > 0),advance]
def value211 (other302 subsistingInterest : T) (secured portion : Nat) :=
  every [other302,subsistingInterest,money (0 < portion ∧ portion ≤ secured)]

-- 4-215, as of time t, events are cumulative, lapse includes defective revocation.
def final215 (cash irrevocable provisional lapse : T) :=
  anyOf [cash,irrevocable,both provisional lapse]
def propagate (final clearingOrAccounts entryInChain : T) :=
  every [final,clearingOrAccounts,entryInChain]
def accountable (collectorReceivedFinal provisionalCredit : T) :=
  (collectorReceivedFinal,both collectorReceivedFinal provisionalCredit)
def withdraw (credit provisionalNowFinal returnTimeElapsed timelyReturn sameBank final
    timeLawPermits offsetFree : T) (bankingDay : Option Nat) :=
  every [credit,timeLawPermits,offsetFree,
    alt (every [provisionalNowFinal,returnTimeElapsed,neg timelyReturn])
        (every [sameBank,final,atLeast bankingDay 2])]
def moneyDeposit (timeLawPermits offsetFree : T) (bankingDay : Option Nat) :=
  every [timeLawPermits,offsetFree,atLeast bankingDay 1]
inductive Right407 | hdcVsDrawer | holderVsDrawer | drawerVsHolder
def sub407 (route : Right407) (paid stop closed other preventEnrichment existing onItem underlying : T)
    (necessary amount : Nat) :=
  every [paid,anyOf [stop,closed,other],preventEnrichment,existing,money (0 < amount ∧ amount ≤ necessary),
    match route with
    | .hdcVsDrawer => onItem
    | .holderVsDrawer => alt onItem underlying
    | .drawerVsHolder => underlying]

-- 4A-209 / 212. Events evaluated at candidate time.
structure Order where
  beneficiaryBank : T := y
  received : T := y
  originatorBank : T := n
  paymentDateReached : T := n
  executionDateReached : T := n
  executed : T := n
  paidBeneficiary : T := n
  notified : T := n
  rejectingOrLocked : T := n
  legalOpenAccount : T := y
  full403 : T := n
  nextDayOpen : T := n
  coveredAtOpen : T := n
  timelyRejected : T := n
def acceptance (a : Order) :=
  let dateReached := consensus a.beneficiaryBank a.paymentDateReached a.executionDateReached
  let direct := alt a.paidBeneficiary (both a.notified (neg a.rejectingOrLocked))
  let funded := both a.legalOpenAccount (alt a.full403
      (every [a.nextDayOpen,a.coveredAtOpen,neg a.timelyRejected]))
  every [a.received,alt (neg a.originatorBank) dateReached,
    consensus a.beneficiaryBank (alt direct funded) a.executed]
def effect212 (accepted expressDue agreementRelief articleBreachRelief articleAcceptanceRelief : T) :=
  let breach := both expressDue (neg accepted)
  (breach,both breach (alt agreementRelief articleBreachRelief),
   both accepted articleAcceptanceRelief)
def duties212 (article express : T) := (alt article express,n) -- duty, agency

-- 5-105, 110, 117
inductive Act | issue | amend | transfer | cancel | outside
inductive Paper | letter | advice | confirmation | outside
def waived (a : Act) (p : Paper) (_consideration : T) :=
  match a,p with | .outside,_ | _,.outside => n | _,_ => y
def warranty110 (honored issuer presentedTo applicant forged materialFraud
    facilitatesMaterialFraud violatesBilateral violatesAugmented otherWarranty : T) :=
  let noFraud := both honored (anyOf [issuer,presentedTo,applicant])
  let contract := both honored applicant
  (noFraud,contract,both noFraud (anyOf [forged,materialFraud,facilitatesMaterialFraud]),
    both contract (alt violatesBilateral violatesAugmented),otherWarranty)
inductive Right117 | issuerToBeneficiary | issuerToApplicant | applicantToIssuer
  | applicantToBeneficiary | nomineeToIssuer | nomineeToBeneficiary | nomineeToApplicant
def sub117 (route : Right117) (honor otherPay reimburse nomineePays nomineeValue
    demand matchedSecondaryRight _contraryTerm : T) :=
  both matchedSecondaryRight (match route with
    | .issuerToBeneficiary | .issuerToApplicant => honor
    | .applicantToIssuer => both reimburse (alt honor otherPay)
    | .applicantToBeneficiary => both reimburse honor
    | _ => both demand (alt nomineePays nomineeValue))

-- 7-306, 506, 507, 508
def original306 (bill unauthorizedAlter unauthorizedBlank : T) :=
  both bill (alt unauthorizedAlter unauthorizedBlank)
def title506 (transfer negotiable tangible necessary supplied otherwiseNegotiated : T) :=
  let scope := every [transfer,negotiable,tangible]
  (every [scope,necessary,neg supplied],every [scope,otherwiseNegotiated,alt (neg necessary) supplied])
def intermediary (bankOrOther known entrustedForOther collectionAgainstDelivery _advance : T) :=
  every [bankOrOther,known,alt entrustedForOther collectionAgainstDelivery]
def warranties (negotiated delivered value middle varied immediate genuine
    knowsImpairment rightful effectiveDoc effectiveGoods good authority : T) :=
  let full := every [alt negotiated delivered,value,neg middle,neg varied,immediate]
  let limited := both delivered middle
  (full,limited,both full (anyOf [neg genuine,knowsImpairment,neg rightful,neg effectiveDoc,neg effectiveGoods]),
    both limited (alt (neg good) (neg authority)))

-- 8-301. Possession or registration on behalf must be by a non-intermediary.
def delivery (cert direct thirdNonIntermediary thirdOnBehalf priorAcknowledged
    intermediaryOnBehalf registered named ordered specialEffective blankOrIntermediary : T) :=
  let third := both thirdNonIntermediary (alt thirdOnBehalf priorAcknowledged)
  let through := every [cert,intermediaryOnBehalf,registered,
      anyOf [named,ordered,both specialEffective (neg blankOrIntermediary)]]
  anyOf [direct,third,through]
def entitlement (book receivedForCredit accepted legalDuty heldForPerson namedOrOrderedOrSpecial
    blankOrIntermediary : T) :=
  let direct := every [heldForPerson,namedOrOrderedOrSpecial,neg blankOrIntermediary]
  both (neg direct) (anyOf [book,both receivedForCredit accepted,legalDuty])
def acquisition (security purchaser delivered entitlement501 extent503 differentContext : T) :=
  let acquired := alt (every [security,purchaser,delivered]) entitlement501
  (acquired,entitlement501,both entitlement501 extent503,both acquired (neg differentContext))

-- 8-105. past means strictly after the calendar anniversary.
structure Notice where
  knows : T := n
  probability : T := n
  avoids : T := n
  statutoryDuty : T := n
  wouldFind : T := n
  representativeTransfer : T := n
  knowsPersonalBenefit : T := n
  knowsBreach : T := n
  pastRedemptionYear : T := n
  pastSixMonths : T := n
  moneyAvailableThen : T := n
  certificatePurchaser : T := n
  restrictive : T := n
  bearer : T := n
  otherOwnerUnambiguous : T := n
  nameOnly : T := n
  filing : T := n
def notice (a : Notice) :=
  anyOf [a.knows,both a.probability a.avoids,both a.statutoryDuty a.wouldFind,
    both a.representativeTransfer (alt a.knowsPersonalBenefit a.knowsBreach),
    a.pastRedemptionYear,both a.pastSixMonths a.moneyAvailableThen,
    both a.certificatePurchaser (alt a.restrictive (both a.bearer a.otherOwnerUnambiguous))]
def ineffective204 (issuerRestriction known cert conspicuous ownerNotified : T) :=
  every [issuerRestriction,neg known,neg (consensus cert conspicuous ownerNotified)]
def lienBar (issuerLien cert purchaser conspicuous : T) :=
  every [issuerLien,cert,purchaser,neg conspicuous]
def protected303 (purchaser value adverse control : T) :=
  every [purchaser,value,neg adverse,control]
def passes302 (purchaser owned power inPurchasedScope cert priorWithNotice protectedSeller
    improves : T) :=
  every [purchaser,alt owned power,inPurchasedScope,
    neg (every [cert,priorWithNotice,protectedSeller,improves])]
def agent407 (issuerAgent registration issue cancellation performed holderOrOwner issuerDuty : T) :=
  every [issuerAgent,anyOf [registration,issue,cancellation],performed,holderOrOwner,issuerDuty]
def priority511 (secured sameAsset otherThanCreditor shortage control clearing : T) :=
  let scope := both secured sameAsset
  let superior := alt control (both clearing shortage)
  (both scope superior,every [scope,otherThanCreditor,shortage,neg superior])

def control106 (cert bearer delivered effectiveOrBlank registeredToBuyer instructions : T) :=
  consensus cert (both delivered (anyOf [bearer,effectiveOrBlank,registeredToBuyer]))
    (alt delivered instructions)
def clawback503 (insolvency shortfall transferViolation value control collusion
    trusteeDeclines unsatisfied : T) :=
  let trustee := every [insolvency,shortfall,transferViolation,neg (every [value,control,neg collusion])]
  (trustee,every [trustee,trusteeDeclines,unsatisfied])
def limits302 (legalProcess bulkOutsideOrdinary successor predecessorHDC : T) :=
  alt predecessorHDC (neg (anyOf [legalProcess,bulkOutsideOrdinary,successor]))
def cap302 (item promised performed amount : Nat) :=
  money (0 < promised ∧ performed ≤ promised ∧ amount*promised ≤ item*performed)
def bankHDC (delivery collector customerHolder received indorse regular good overdueNotice
    dishonorNotice defaultNotice tamperNotice claimNotice defenseNotice rest interest : T)
    (secured amount : Nat) :=
  let holder := bankHolder delivery collector customerHolder received indorse
  let other := hdcOther holder regular good overdueNotice dishonorNotice defaultNotice
    tamperNotice claimNotice defenseNotice rest
  value211 other interest secured amount

def sample90 : Accord := {repaymentTender := y,elapsed := some 90}
def sampleOrg : Accord :=
  {sample90 with org := y,timelyConspicuousDirection := y,designatedReceived := y}
def sampleBar := preclude y y n y y n n y
def sampleMiddle := intermediary y y n y y
def sampleSeller := protected303 y y (notice {}) (control106 n n n n n y)
def sampleHDC (x : Nat) :=
  bankHDC y y y y n y y n n n n n n (limits302 n n n n) (credit210 0 25 n) 25 x
def assertT {α : Type} [DecidableEq α] (a b : α) := money (a = b)

-- 1-302. A different standard or time, not a disclaimer of the protected duty.
def agreement302 (agreed otherBar protectedDisclaimer standardOrTime manifestUnreasonable : T) :=
  every [agreed,neg otherBar,neg protectedDisclaimer,neg (both standardOrTime manifestUnreasonable)]
-- Candidate time in minutes from common epoch. 4A-209(b)(3)
def rejectionInTime (bankOpen senderOpen rejection : Nat) :=
  money (rejection ≤ max bankOpen senderOpen + 60)
-- 8-301(a)(3), alternative scope of the trailing condition.
def broad301 (registered named ordered specialEffective blankOrIntermediary : T) :=
  every [registered,anyOf [named,ordered,specialEffective],neg blankOrIntermediary]
-- §8-105 calendar inputs are ordered date keys supplied by calendar computation.
def late105 (transfer anniversary : Option Nat) : T := do
  let t ← transfer
  let a ← anniversary
  return decide (t > a)

def bit (m j : Nat) := some (m.testBit j)
def digit (x : T) := match x with | some true => "1" | some false => "0" | none => "?"
def matrix : IO Unit := do
  let mut s := ""
  for m in [:256] do
    for d in [89,90,91] do
      let a : Accord := {goodFullTender := bit m 0, conspicuousItem := bit m 1, org := bit m 2, timelyConspicuousDirection := bit m 3, designatedReceived := bit m 4, repaymentTender := bit m 5, elapsed := some d, knowsClaimant := bit m 6, reasonablyBeforeCollection := bit m 7}
      s := s ++ digit (discharge a)
  IO.println ("ACCORD " ++ s)
  let mut p := ""
  for m in [:64] do
    let (c,h) := priority511 (bit m 0) (bit m 1) (bit m 2) (bit m 3) (bit m 4) (bit m 5)
    p := p ++ digit c ++ digit h
  IO.println ("PRIORITY " ++ p)
#eval matrix
theorem noDisclaimer : agreement302 y n y n n = n := by decide
theorem laterHour : rejectionInTime 480 540 600 = y ∧ rejectionInTime 480 540 601 = n := by decide
theorem narrowDiffers : delivery y n n n n y y y n n y = y ∧ broad301 y y n n y = n := by decide
theorem calendarBoundary : late105 (some 20260701) (some 20260701) = n ∧
    late105 (some 20260702) (some 20260701) = y := by decide

theorem typedPrinted : prefer .typed .printed false false = y := by decide
theorem refund90 : discharge sample90 = n := by decide
theorem compareFault : allocate sampleBar y y = y := by decide
theorem issuerIndorser : issuerDuty n y n n (payingIndorser y y n y y n y (some 30)) = y := by decide
theorem withoutNotice : effective601 y n y n = n := by decide
theorem noEndorsement : bankHolder y y y y n = y := by decide
theorem identification : identify y y y = y := by decide
theorem undrawnInterest : sampleHDC 25 = y := by decide
theorem bankSecond : withdraw y n n n y (final215 n n y y) y y (some 2) = y := by decide
theorem noItemReverse : sub407 .drawerVsHolder y y n n y y y n 50 10 = n := by decide
theorem expressOnly : effect212 (acceptance {}) y y n y = (y,y,n) := by decide
theorem cancelAdvice : waived .cancel .advice n = y := by decide
theorem presenterOnly : warranty110 y n y n y n n y n y = (y,n,y,n,y) := by decide
theorem prospective : sub117 .applicantToIssuer n n y y y y y y = n := by decide
theorem fillBlank : original306 y n y = y := by decide
theorem specificRight : title506 y y y y n y = (y,n) := by decide
theorem realGoods : warranties y y y n n y y n y y n y y = (y,n,y,n) := by decide
theorem advanceLimited : warranties y y y sampleMiddle n y n y n n n y y = (n,y,n,n) := by decide
theorem indirect : acquisition n n n (entitlement y n n n n n n) n n = (y,y,n,y) := by decide
theorem nameFiling : notice {filing := y,nameOnly := y,certificatePurchaser := y,bearer := y} = n := by decide
theorem restriction : ineffective204 y y y n n = n := by decide
theorem issuerLien : lienBar y y y n = y := by decide
theorem throughBlank : delivery y n n n n y y n n y y = n := by decide
theorem noImprovement : passes302 y n y y y y sampleSeller y = n := by decide
theorem otherFunction : agent407 y n y n n y y = n := by decide
theorem clearingFirst : priority511 y y y y n y = (y,n) := by decide
theorem collision : prefer .written .typed false true = none := by decide
theorem wordsWin : prefer .typed .typed true false = y := by decide
theorem handWins : prefer .written .typed true true = y := by decide
theorem refundLate : discharge { sample90 with elapsed := some 91 } = y := by decide
theorem refundUnknown : discharge { sample90 with elapsed := none } = none := by decide
theorem orgNoRefundRoute : discharge sampleOrg = y := by decide
theorem orgNotReceived : discharge { sampleOrg with designatedReceived := n } = n := by decide
theorem agentIndirect : discharge { sample90 with agentKnows := y, reasonablyBeforeCollection := y } = n := by decide
theorem knowledgeOverrides : discharge { sample90 with agentKnows := y, directResponsibility := y, reasonablyBeforeCollection := y, conspicuousItem := n } = y := by decide
theorem baseSurvives : discharge { sample90 with obtainedPayment := n, knowsClaimant := y, reasonablyBeforeCollection := y } = n := by decide
theorem unproved : allocate sampleBar none y = none := by decide
theorem noGoodFaith : preclude y y y y n y y y = n := by decide
theorem ratio : exactShare 90 1 2 30 = y ∧ exactShare 90 1 2 31 = n := by decide
theorem indorserLate : payingIndorser y y n n n n y (some 31) = n := by decide
theorem firstHeld : terms n n n n n n n n n n n n = .firstHolder := by decide
theorem completed : terms y y y y y y n n n y y y = .completion := by decide
theorem fraudDischarges : terms y y y y y y n n n y n y = .discharged := by decide
theorem barPrevents : terms y n y y y y n sampleBar n n n n = .issue := by decide
theorem simpleDischarge : effective601 n y y y = y := by decide
theorem warrantySeparate : bankWarranty y y n n y n n = (y,y) := by decide
theorem unknownAgreement : identify y none y = none := by decide
theorem outsideCap : sampleHDC 26 = n := by decide
theorem partialCap : cap302 100 3 1 33 = y ∧ cap302 100 3 1 34 = n := by decide
theorem provisional : final215 n n y n = n := by decide
theorem notAvailable : withdraw y n n n y y y y (some 1) = n := by decide
theorem cashDeposit : moneyDeposit y y (some 1) = y := by decide
theorem offsetStops : moneyDeposit y n (some 1) = n := by decide
theorem chain : propagate y y y = y ∧ accountable y y = (y,y) := by decide
theorem extent407 : sub407 .holderVsDrawer y n y n y y n y 50 51 = n := by decide
theorem pastClose : sub407 .holderVsDrawer y n y n y y n y 50 50 = y := by decide
theorem locked : acceptance {notified := y, rejectingOrLocked := y} = n := by decide
theorem closedAccount : acceptance {legalOpenAccount := n,full403 := y} = n := by decide
theorem directPayment : acceptance {legalOpenAccount := n,paidBeneficiary := y} = y := by decide
theorem tooEarly : acceptance {originatorBank := y,executed := y,beneficiaryBank := n} = n := by decide
theorem agreementNotAgency : duties212 n y = (y,n) := by decide
theorem outside105 : waived .issue .outside n = n := by decide
theorem applicantBreach : warranty110 y n n y n n n y n n = (y,y,n,y,n) := by decide
theorem nomineeIndependent : sub117 .nomineeToIssuer n n n n y y y n = y := by decide
theorem paymentGate : sub117 .applicantToIssuer n y y n n n y n = y := by decide
theorem authorized : original306 y n n = n := by decide
theorem laterNegotiation : title506 y y y y y y = (n,y) := by decide
theorem remote : warranties y y y n n n n y n n n y y = (n,n,n,n) := by decide
theorem limitedBreach : warranties y y y sampleMiddle n y y n y y y n y = (n,y,n,y) := by decide
theorem directHolding : entitlement y n n n y y n = n := by decide
theorem notSecurity : acquisition n y y n y n = (n,n,n,n) := by decide
theorem probabilityOnly : notice {probability := y} = n := by decide
theorem avoidance : notice {probability := y,avoids := y} = y := by decide
theorem sixMonths : notice {pastSixMonths := y,moneyAvailableThen := n} = n := by decide
theorem noticeLater : notice {pastSixMonths := y,moneyAvailableThen := y} = y := by decide
theorem notifyOwner : ineffective204 y n n n y = n := by decide
theorem noNotice204 : ineffective204 y n n y n = y := by decide
theorem noBar209 : lienBar y y y y = n := by decide
theorem priorPossession : delivery n n y n y n n n n n n = y := by decide
theorem limitedInterest : passes302 y y n n n n y n = n := by decide
theorem issuerAgent : agent407 y y n n y y y = y := by decide
theorem holderFirst : priority511 y y y y n n = (n,y) := by decide
theorem controlWithoutShortfall : priority511 y y y n y n = (y,n) := by decide
theorem noShortage : priority511 y y y n n y = (n,n) := by decide
theorem uncertainControl : priority511 y y y y none n = (none,none) := by decide
theorem recourse : clawback503 y y y y y n y y = (n,n) ∧ clawback503 y y y y y y y y = (y,y) := by decide
theorem holderNoEndorsementRule (a b c d e f : T) :
    bankHolder a b c d e = bankHolder a b c d f := rfl
theorem noControlOverride (s k o l c : T) :
    (priority511 s k o l y c).2 = n := by
  have h (v : T) : both v n = n := by
    cases v with
    | none => rfl
    | some b => cases b <;> rfl
  have g (v : T) : alt y v = y := by
    cases v with
    | none => rfl
    | some b => cases b <;> rfl
  simp only [priority511, g]
  change both (both s k) (both o (both l n)) = n
  rw [h,h,h]
theorem capRule (s x : Nat) (h : s < x) : value211 y y s x = n := by
  simp [value211, money, Nat.not_le_of_lt h, every, y, n, both]
def linked : List (Nat × T) := [
  (29619,assertT (prefer .typed .printed false false) y),
  (29642,assertT (discharge sample90) n),
  (29649,assertT (allocate sampleBar y y) y),
  (29655,assertT (issuerDuty n y n n (payingIndorser y y n y y n y (some 30))) y),
  (29669,assertT (effective601 y n y n) n),
  (29689,assertT (bankHolder y y y y n) y),
  (29690,assertT (identify y y y) y),
  (29695,assertT (sampleHDC 25) y),
  (29699,assertT (withdraw y n n n y (final215 n n y y) y y (some 2)) y),
  (29710,assertT (sub407 .drawerVsHolder y y n n y y y n 50 10) n),
  (29734,assertT (effect212 (acceptance {}) y y n y) (y,y,n)),
  (29757,assertT (waived .cancel .advice n) y),
  (29762,assertT (warranty110 y n y n y n n y n y) (y,n,y,n,y)),
  (29769,assertT (sub117 .applicantToIssuer n n y y y y y y) n),
  (29792,assertT (original306 y n y) y),
  (29805,assertT (title506 y y y y n y) (y,n)),
  (29806,assertT (warranties y y y n n y y n y y n y y) (y,n,y,n)),
  (29807,assertT (warranties y y y sampleMiddle n y n y n n n y y) (n,y,n,n)),
  (29815,assertT (acquisition n n n (entitlement y n n n n n n) n n) (y,y,n,y)),
  (29816,assertT (notice {filing := y,nameOnly := y,certificatePurchaser := y,bearer := y}) n),
  (29831,assertT (ineffective204 y y y n n) n),
  (29836,assertT (lienBar y y y n) y),
  (29838,assertT (delivery y n n n n y y n n y y) n),
  (29839,assertT (passes302 y n y y y y sampleSeller y) n),
  (29851,assertT (agent407 y n y n n y y) n),
  (29862,assertT (priority511 y y y y n y) (y,n))]
def check : IO Unit := do
  for (i,z) in linked do
    unless z == y do throw (IO.userError s!"row {i}")
    IO.println s!"LAW {i}"
#eval check
end Instrument

#print axioms Instrument.noDisclaimer
#print axioms Instrument.laterHour
#print axioms Instrument.narrowDiffers
#print axioms Instrument.calendarBoundary
#print axioms Instrument.typedPrinted
#print axioms Instrument.refund90
#print axioms Instrument.compareFault
#print axioms Instrument.issuerIndorser
#print axioms Instrument.withoutNotice
#print axioms Instrument.noEndorsement
#print axioms Instrument.identification
#print axioms Instrument.undrawnInterest
#print axioms Instrument.bankSecond
#print axioms Instrument.noItemReverse
#print axioms Instrument.expressOnly
#print axioms Instrument.cancelAdvice
#print axioms Instrument.presenterOnly
#print axioms Instrument.prospective
#print axioms Instrument.fillBlank
#print axioms Instrument.specificRight
#print axioms Instrument.realGoods
#print axioms Instrument.advanceLimited
#print axioms Instrument.indirect
#print axioms Instrument.nameFiling
#print axioms Instrument.restriction
#print axioms Instrument.issuerLien
#print axioms Instrument.throughBlank
#print axioms Instrument.noImprovement
#print axioms Instrument.otherFunction
#print axioms Instrument.clearingFirst
#print axioms Instrument.collision
#print axioms Instrument.wordsWin
#print axioms Instrument.handWins
#print axioms Instrument.refundLate
#print axioms Instrument.refundUnknown
#print axioms Instrument.orgNoRefundRoute
#print axioms Instrument.orgNotReceived
#print axioms Instrument.agentIndirect
#print axioms Instrument.knowledgeOverrides
#print axioms Instrument.baseSurvives
#print axioms Instrument.unproved
#print axioms Instrument.noGoodFaith
#print axioms Instrument.ratio
#print axioms Instrument.indorserLate
#print axioms Instrument.firstHeld
#print axioms Instrument.completed
#print axioms Instrument.fraudDischarges
#print axioms Instrument.barPrevents
#print axioms Instrument.simpleDischarge
#print axioms Instrument.warrantySeparate
#print axioms Instrument.unknownAgreement
#print axioms Instrument.outsideCap
#print axioms Instrument.partialCap
#print axioms Instrument.provisional
#print axioms Instrument.notAvailable
#print axioms Instrument.cashDeposit
#print axioms Instrument.offsetStops
#print axioms Instrument.chain
#print axioms Instrument.extent407
#print axioms Instrument.pastClose
#print axioms Instrument.locked
#print axioms Instrument.closedAccount
#print axioms Instrument.directPayment
#print axioms Instrument.tooEarly
#print axioms Instrument.agreementNotAgency
#print axioms Instrument.outside105
#print axioms Instrument.applicantBreach
#print axioms Instrument.nomineeIndependent
#print axioms Instrument.paymentGate
#print axioms Instrument.authorized
#print axioms Instrument.laterNegotiation
#print axioms Instrument.remote
#print axioms Instrument.limitedBreach
#print axioms Instrument.directHolding
#print axioms Instrument.notSecurity
#print axioms Instrument.probabilityOnly
#print axioms Instrument.avoidance
#print axioms Instrument.sixMonths
#print axioms Instrument.noticeLater
#print axioms Instrument.notifyOwner
#print axioms Instrument.noNotice204
#print axioms Instrument.noBar209
#print axioms Instrument.priorPossession
#print axioms Instrument.limitedInterest
#print axioms Instrument.issuerAgent
#print axioms Instrument.holderFirst
#print axioms Instrument.controlWithoutShortfall
#print axioms Instrument.noShortage
#print axioms Instrument.uncertainControl
#print axioms Instrument.recourse
#print axioms Instrument.holderNoEndorsementRule
#print axioms Instrument.noControlOverride
#print axioms Instrument.capRule
