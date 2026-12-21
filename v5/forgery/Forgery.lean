import Std


namespace Forgery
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


-- Predicates represent established facts only. No instrument identifiers,
-- operational procedures or evidence-gathering methods are modeled.
structure Purpose where
  injure : T
  defraud : T
def eitherPurpose (p : Purpose) := alt p.injure p.defraud
def bothPurposes (p : Purpose) := both p.injure p.defraud

-- §1 listed legal writings; official attestations require a legal-proof nexus.
inductive Writing
  | publicRecord | officialAttestation | charterDeedWillOrTestament
  | bondOrObligation | powerOfAttorney | policy | billOfLading
  | billOfExchange | promissoryNote | checkOrMoneyOrder | propertyOrder
  | acquittanceOrDischarge | creditCard | travellersCheck
  | billAcceptance | billOrNoteEndorsementOrAssignment | accountableReceipt
  | stockCertificate | titleEvidence | landRegistrationRecord | outside
  deriving DecidableEq
structure Paper where
  kind : Option Writing
  legalProofMatter : T
  payableInMoney : T
  travellerQualification : T
def listed1 (w : Paper) : T :=
  match w.kind with
  | none => none
  | some .outside => n
  | some .officialAttestation => w.legalProofMatter
  | some .billOrNoteEndorsementOrAssignment => w.payableInMoney
  | some .travellersCheck => w.travellerQualification
  | _ => y
structure InstrumentAct where
  falseMaking : T
  materialAlteration : T
  forgedOrCounterfeitDocument : T
  falseContents : T
  purpose : Purpose
def falseCreation (a : InstrumentAct) :=
  anyOf [a.falseMaking,a.materialAlteration,a.forgedOrCounterfeitDocument]
def forgery1 (w : Paper) (a : InstrumentAct) :=
  every [listed1 w,falseCreation a,eitherPurpose a.purpose]
def ticket2 (railTicket railMileage railPass purportsAdmissionToListedEvent : T) :=
  anyOf [railTicket,railMileage,railPass,purportsAdmissionToListedEvent]
def forgery2 (ticket : T) (a : InstrumentAct) :=
  every [ticket,falseCreation a,eitherPurpose a.purpose]
structure OfficialMark where
  qualifyingSealOrStamp : T
  forgedProcuredOrAssistedInForgery : T
  coveredDocument : T
  useProcurementOrAssistance : T
  genuineMark : T
  forgedMark : T
  lawfulAuthority : T
def mark (m : OfficialMark) := both m.qualifyingSealOrStamp (alt m.forgedProcuredOrAssistedInForgery
  (every [m.coveredDocument,m.useProcurementOrAssistance,alt m.genuineMark m.forgedMark,neg m.lawfulAuthority]))
def seal3 (m : OfficialMark) := mark m
def rail4 (m : OfficialMark) (railTicketOrMileageBook : T) :=
  mark {m with coveredDocument := both m.coveredDocument railTicketOrMileageBook}

structure Utterance where
  offeredOrPassedAsGenuine : T
  falseForgedOrAltered : T
  knewDefect : T
  purpose : Purpose
  acceptedByRecipient : T
def utter5 (writingWithin1Through4 : T) (u : Utterance) :=
  every [writingWithin1Through4,u.offeredOrPassedAsGenuine,u.falseForgedOrAltered,
    u.knewDefect,eitherPurpose u.purpose]
def utter6 (ticket : T) (u : Utterance) := utter5 ticket u
def expressDistrict26 (promissoryNoteOrOrder actionForgeryOrUttering : T) :=
  both promissoryNoteOrOrder actionForgeryOrUttering

structure FinancialInstrument where
  stateDebtCredit : T
  authorizedIssuingOfficer : T
  bankBillOrPromissory : T
  bearerOrOrder : T
  incorporatedBank : T
  travellerQualification : T
def state7 (i : FinancialInstrument) := both i.stateDebtCredit i.authorizedIssuingOfficer
def bank8 (i : FinancialInstrument) := alt i.travellerQualification
  (every [i.bankBillOrPromissory,i.bearerOrOrder,i.incorporatedBank])
def forgery78 (eligible : T) (a : InstrumentAct) :=
  every [eligible,falseCreation a,eitherPurpose a.purpose]
def notes9 (sameTimeSimilarQualifiedCount : Option Nat) (bearerOrOrder knowledge intentPass : T) (p : Purpose) :=
  every [atLeast sameTimeSimilarQualifiedCount 10,bearerOrOrder,knowledge,intentPass,eitherPurpose p]
def tender10 (i : FinancialInstrument) (u : Utterance) := utter5 (alt (state7 i) (bank8 i)) u
def possess12 (broughtIntoMA possessed qualifiedBankResemblance traveller knownSpurious intendedAsTrue : T) :=
  every [alt broughtIntoMA possessed,alt qualifiedBankResemblance traveller,knownSpurious,intendedAsTrue]

-- §§11 and 19: separate predicates; charge IDs are unique legal charges.
structure Charge where
  id : Nat
  sitting : Nat
  under10 : T
  under18 : T
  convicted : T
def properConviction (coin : Bool) (c : Charge) :=
  both c.convicted (if coin then c.under18 else c.under10)
def serial (coin : Bool) (first next : Charge) (secondOffenseAfterFirstConviction : T) :=
  every [properConviction coin first,properConviction coin next,money (first.id ≠ next.id),
    secondOffenseAfterFirstConviction]
def three (coin : Bool) (sitting : Nat) (complete : T) (charges : List Charge) :=
  let group := charges.filter (fun c => c.sitting == sitting)
  let definite := ((group.filter fun c => properConviction coin c == y).map Charge.id).eraseDups.length
  let possible := ((group.filter fun c => properConviction coin c != n).map Charge.id).eraseDups.length
  if definite ≥ 3 then y else if complete == y && possible < 3 then n else none
def common (serialConviction threeThisSitting : T) := alt serialConviction threeThisSitting

-- §13, §20: statutory classifications remain external; no description of technology.
def equipment13 (coveredActOrBeginning coveredMaterialsAct coveredPossession
    adaptionAndDesign intendedUseBySelfOrAnother : T) :=
  let direct := alt coveredActOrBeginning coveredMaterialsAct
  both adaptionAndDesign (alt (agree direct (both direct intendedUseBySelfOrAnother))
    (both coveredPossession intendedUseBySelfOrAnother))
def equipment20 (coveredAct knowingPossession qualifyingDesign intentUse : T) :=
  every [alt coveredAct knowingPossession,qualifyingDesign,intentUse]
def dispense14 (specifiedProsecution residenceOutsideMA : T) (miles : Option Nat) :=
  both specifiedProsecution (alt residenceOutsideMA (above miles 40))
def alternativeWitness14 (specifiedProsecution acquaintedWithSignature distinguishesAuthenticity : T) :=
  both specifiedProsecution (alt acquaintedWithSignature distinguishesAuthenticity)
def statutoryCertificate15 (coveredPublicSecurityProsecution authorizedOfficer sworn relevantIssuer : T) :=
  every [coveredPublicSecurityProsecution,authorizedOfficer,sworn,relevantIssuer]
def fictitious16 (purportedCorporateDebt pretendedOfficerOrAgentSignature fraudulentlyAffixed
    intendedPassAsTrue _personExisted : T) :=
  every [purportedCorporateDebt,pretendedOfficerOrAgentSignature,fraudulentlyAffixed,intendedPassAsTrue]

structure Coin where
  currentGoldOrSilverByLawOrUsage : T
  counterfeited : T
  simultaneousFalseCoinCount : Option Nat
  knowsFalse : T
  intentPassAsTrue : T
  actuallyUtteredPassedOrTenderedAsTrue : T
def possessedCoin (c : Coin) :=
  every [c.currentGoldOrSilverByLawOrUsage,c.knowsFalse,c.intentPassAsTrue,atLeast c.simultaneousFalseCoinCount 1]
def coins17 (c : Coin) := alt (both c.currentGoldOrSilverByLawOrUsage c.counterfeited)
  (both (possessedCoin c) (atLeast c.simultaneousFalseCoinCount 10))
def coins17Conservative (c : Coin) :=
  agree (coins17 c) (every [coins17 c,c.knowsFalse,c.intentPassAsTrue])
def few18 (c : Coin) := both (possessedCoin c) (neg (atLeast c.simultaneousFalseCoinCount 10))
def utter18 (c : Coin) := every [c.currentGoldOrSilverByLawOrUsage,c.knowsFalse,
  c.actuallyUtteredPassedOrTenderedAsTrue]

structure Circulation where
  issuedOrPassedListedInstrument : T
  circulationAsCurrencyIntent : T
  foreignBillOfExchange : T
  usOrStateBankException : T
  britishProvinceBankException : T
  face : Option Nat
  due : Option Nat
def base21 (c : Circulation) :=
  every [c.issuedOrPassedListedInstrument,c.circulationAsCurrencyIntent,neg c.usOrStateBankException]
def issue21 (c : Circulation) :=
  every [base21 c,neg c.foreignBillOfExchange,neg c.britishProvinceBankException]
def issue22 (c : Circulation) :=
  both (base21 c) (alt (neg (atLeast c.face 500)) (neg (atLeast c.due 500)))
def fractional23 (receivedOrCirculatedAsCurrency qualifyingBankBill fractionalPart : T) :=
  every [receivedOrCirculatedAsCurrency,qualifyingBankBill,fractionalPart]
def deemed24 (fraudulentStatutoryAct multipleGenuineInstruments oneAdditionalResult
    intentPassAllAsGenuine : T) :=
  every [fraudulentStatutoryAct,multipleGenuineInstruments,oneAdditionalResult,intentPassAllAsGenuine]
def impaired25 (willful malicious bankInMA damaged usefulnessImpaired : T) :=
  every [willful,malicious,bankInMA,damaged,usefulnessImpaired]
def barredEvidence25 (charged possessionOrUtterance otherLinkingCircumstances : T) :=
  every [charged,possessionOrUtterance,neg otherLinkingCircumstances]
def retention26 (currentBankPaper malicious gatheredRetained assisted
    injureOrImpede compelOutsideOrdinaryCourse : T) :=
  every [currentBankPaper,malicious,alt gatheredRetained assisted,alt injureOrImpede compelOutsideOrdinaryCourse]
def aggregate26 (prosecution26 someAmountAverredAndProved : T) := both prosecution26 someAmountAverredAndProved

structure Worthless where
  simultaneousCount : Option Nat
  noncurrentAndWorthless : T
  knowsWorthlessness : T
  otherPaperResemblingBill : T
  purportedNonexistentBank : T
  knowsPaperCharacter : T
  intentToPassOrProcure : T
  purpose : Purpose
  actuallyTenderedAsTrue : T
  knowsWorthlessAndNoncurrent : T
def paperClass (w : Worthless) := alt w.otherPaperResemblingBill w.purportedNonexistentBank
def possess27 (w : Worthless) :=
  let first := every [atLeast w.simultaneousCount 5,w.noncurrentAndWorthless,w.knowsWorthlessness]
  let other := both (paperClass w) w.knowsPaperCharacter
  let intent := both w.intentToPassOrProcure (eitherPurpose w.purpose)
  agree (both (alt first other) intent) (alt first (both other intent))
def tender28 (w : Worthless) :=
  every [w.actuallyTenderedAsTrue,alt w.noncurrentAndWorthless (paperClass w),
    w.knowsWorthlessAndNoncurrent,bothPurposes w.purpose]
def ad29 (coveredConduct advertisementOrShopBill specifiedBankResemblance generalBankAppearance
    specifiedUSResemblance generalUSAppearance : T) :=
  every [coveredConduct,advertisementOrShopBill,
    anyOf [specifiedBankResemblance,generalBankAppearance,specifiedUSResemblance,generalUSAppearance]]
def seize30 (coveredOfficer awareOfSpecifiedProperty : T) := both coveredOfficer awareOfSpecifiedProperty
def destruction30 (deliveredToSuperiorCourt coveredProperty : T) := both deliveredToSuperiorCourt coveredProperty
def compensation31 (secNum : Nat) (conviction appearanceRecognizanceForfeited eligibleRecipient : T) :=
  every [some ([7,8,17,18,20,28].contains secNum),alt conviction appearanceRecognizanceForfeited,eligibleRecipient]


inductive Site | free | jail | house | unspecified | state | life deriving DecidableEq
structure Sentence where
  site : Site
  months : Nat
  cents : Nat
def custody (s : Sentence) (site : Site) (lo hi : Nat) :=
  s.site == site && lo ≤ s.months && s.months ≤ hi
def fine (s : Sentence) (maxCents : Nat) :=
  s.site == .free && s.months == 0 && 0 < s.cents && s.cents ≤ maxCents
def term (s : Sentence) (site : Site) (hi : Nat) := custody s site 1 hi && s.cents == 0
def coupled (s : Sentence) (site : Site) (hi cap : Nat) :=
  custody s site 1 hi && 0 < s.cents && s.cents ≤ cap
def relief11 (eligible showsNoPriorSimilar discretion : T) (s : Sentence) (site : Site) (hi cap : Nat) :=
  alt (some (coupled s site hi cap))
    (every [eligible,showsNoPriorSimilar,discretion,some (term s site hi || fine s cap)])
inductive Branch
  | writing | ticket | unlimited | light | heavy | repeat11 | repeat19 | hoard | worthless | advertisement
def penalty (b : Branch) (s : Sentence) : T := some (match b with
  | .writing => term s .state 120 || term s .jail 24
  | .ticket => term s .state 36 || term s .jail 24 || fine s 50000
  | .unlimited => s.cents == 0 && ((s.site == .life && s.months == 0) ||
      (s.site == .state && s.months > 0 && s.months % 12 == 0))
  | .light => term s .state 60 || coupled s .jail 12 100000
  | .heavy => term s .state 120 || coupled s .jail 24 100000
  | .repeat11 => term s .state 120
  | .repeat19 => term s .state 240
  | .hoard => term s .unspecified 24 || fine s 50000
  | .worthless => term s .state 60 || coupled s .house 30 50000
  | .advertisement => term s .jail 3 || fine s 5000)
def via24 (resolved8 : T) (s : Sentence) := consensus resolved8 (penalty .unlimited s) (penalty .writing s)
-- Conflict test when both substantive categories can qualify.
-- "none" for neither identified branch preserves the possibility of other law.
def classified24 (isWriting isBank : T) (s : Sentence) : T :=
  match isWriting, isBank with
  | some true, some false => via24 n s
  | some false, some true => via24 y s
  | some false, some false => none
  | _, _ => via24 none s
def ancillary (secNum cents : Nat) := money
  ((secNum ∈ [21,22] ∧ cents = 5000) ∨ (secNum = 23 ∧ cents = 2500) ∨
    (secNum = 25 ∧ 1 ≤ cents ∧ cents ≤ 1000))

-- c.267A
def criminalActivity (maStatePrison otherJurisdictionFelony : T) := alt maStatePrison otherJurisdictionFelony
def transaction (generalDisposition qualifyingInstitution coveredInstitutionAct : T) :=
  alt generalDisposition (both qualifyingInstitution coveredInstitutionAct)
structure Origin where
  knowingConduct : T
  monetaryInstrumentOrOtherProperty : T
  derivedFromCrime : T
  knownDerived : T
  reasonablyBelievedDerived : T
  promotionIntent : T
def basic (o : Origin) := both o.knowingConduct o.monetaryInstrumentOrOtherProperty
def route1 (o : Origin) (transport possession : T) :=
  every [basic o,alt transport possession,o.derivedFromCrime,o.promotionIntent,agree y o.knownDerived]
def route2 (o : Origin) (transacts knowsConcealmentDesign knowsAvoidanceDesign _incidentalEffect : T) :=
  every [basic o,transacts,o.derivedFromCrime,o.knownDerived,
    anyOf [o.promotionIntent,knowsConcealmentDesign,knowsAvoidanceDesign]]
def route3 (o : Origin) (directionOrOtherListedRole transportOrTransaction : T) :=
  every [basic o,directionOrOtherListedRole,transportOrTransaction,
    alt (both o.derivedFromCrime o.knownDerived) (both o.reasonablyBelievedDerived (agree y o.derivedFromCrime))]
def cap (subseq : Bool) (value : Nat) :=
  if subseq then max 50000000 (3*value) else max 25000000 (2*value)
def withinCap (subseq : Bool) (value : Option Nat) (f : Nat) : T :=
  if f ≤ cap subseq 0 then y else value.map fun v => decide (f ≤ cap subseq v)
def moneyPackage (subseq : Bool) (value : Option Nat) (s : Sentence) :=
  let termOk := if subseq then custody s .state 24 96 else custody s .state 1 72
  both (some (termOk || (s.site == .free && s.months == 0 && s.cents > 0)))
    (withinCap subseq value s.cents)
def launderingPenalty (subseq : T) (value : Option Nat) (s : Sentence) :=
  consensus subseq (moneyPackage true value s) (moneyPackage false value s)
def report3 (institution federalCondition requestedByAG coveredReports : T) :=
  every [institution,federalCondition,requestedByAG,coveredReports]
def immunity3 (coveredReporter providedUnderSection causallyLinkedLoss : T) :=
  every [coveredReporter,providedUnderSection,causallyLinkedLoss]
def disclosureException3 (obtainedByAGUnderSection otherStateOrFederalEnforcement : T) :=
  both obtainedByAGUnderSection otherStateOrFederalEnforcement
def voluntaryContact3 (institution reasonableSuspicion appropriateAgency : T) :=
  every [institution,reasonableSuspicion,appropriateAgency]
def shieldFromPublic3 (agObtainedUnderSection : T) := agObtainedUnderSection
def privateAction3 : T := n
def subject4 (violation2 qualifyingProperty obtainedDirectlyAsResult : T) :=
  every [violation2,qualifyingProperty,obtainedDirectlyAsResult]
def initialBurden4 (agOrDA inRem probableCause : T) := every [agOrDA,inRem,probableCause]

def gamingDistribution4 (bureau23K qualifiesUnder47d : T) :=
  both bureau23K qualifiesUnder47d
def p : Purpose := ⟨y,n⟩
def act : InstrumentAct := ⟨y,n,n,n,p⟩
def chk : Paper := ⟨some .checkOrMoneyOrder,n,n,n⟩
def offer : Utterance := ⟨y,y,y,p,n⟩
def official : OfficialMark := ⟨y,n,y,y,y,n,n⟩
def bank : FinancialInstrument := ⟨n,n,y,y,y,n⟩
def coin (k : Nat) : Coin := ⟨y,n,some k,y,y,n⟩
def charge (i : Nat) : Charge := ⟨i,1,y,n,y⟩
def paper : Worthless := ⟨some 5,y,y,n,n,n,y,p,y,y⟩
def o : Origin := ⟨y,y,y,y,n,n⟩
def ten : Sentence := ⟨.state,120,0⟩
def life : Sentence := ⟨.life,0,0⟩
def ticket := ticket2 y n n n
def small : Sentence := ⟨.free,0,50000⟩
def rows : List (Nat × T) :=
  [(1828,both (forgery1 chk act) (penalty .writing ten)),
   (1829,both (forgery1 ⟨some .billOrNoteEndorsementOrAssignment,n,y,n⟩ act) (penalty .writing ten)),
   (1830,both (forgery1 ⟨some .publicRecord,n,n,n⟩ act) (penalty .writing ten)),
   (1831,both (forgery2 ticket act) (penalty .ticket small)),
   (1832,both (seal3 official) (penalty .writing ten)),
   (1833,both (rail4 official y) (penalty .ticket small)),
   (1834,both (utter5 (listed1 chk) offer) (penalty .writing ten)),
   (1835,both (utter6 ticket offer) (penalty .ticket small)),
   (1836,both (forgery78 (state7 ⟨y,y,n,n,n,n⟩) act) (penalty .unlimited life)),
   (1837,both (forgery78 (bank8 bank) act) (penalty .unlimited life)),
   (1838,both (notes9 (some 10) y y y p) (penalty .unlimited life)),
   (1839,both (tender10 bank offer) (penalty .light ⟨.jail,12,100000⟩)),
   (1840,both (common n (three false 1 y [charge 1,charge 2,charge 3])) (penalty .repeat11 ten)),
   (1841,both (possess12 n y y n y y) (penalty .light ⟨.state,60,0⟩)),
   (1842,both (equipment13 n n y y y) (penalty .heavy ten)),
   (1843,both (coins17 (coin 10)) (penalty .unlimited life)),
   (1844,both (few18 (coin 9)) (penalty .heavy ten)),
   (1845,both (utter18 {(coin 0) with actuallyUtteredPassedOrTenderedAsTrue := y}) (penalty .heavy ten)),
   (1846,both (common (serial true ⟨1,1,n,y,y⟩ ⟨2,2,n,y,y⟩ y) n) (penalty .repeat19 ⟨.state,240,0⟩)),
   (1847,both (equipment20 n y y y) (penalty .heavy ten)),
   (1848,both (deemed24 y y y y) (classified24 y y ten)),
   (1849,both (retention26 y y n y y n) (penalty .hoard small)),
   (1850,both (possess27 paper) (penalty .worthless ⟨.house,30,50000⟩)),
   (1851,both (tender28 {paper with purpose := ⟨y,y⟩}) (penalty .worthless ⟨.state,60,0⟩)),
   (1852,both (ad29 y y n y n n) (penalty .advertisement ⟨.jail,3,0⟩)),
   (1853,both (route2 o y y n n) (launderingPenalty n none ⟨.state,72,25000000⟩)),
   (1854,both (route3 o y y) (launderingPenalty y none ⟨.state,96,50000000⟩))]

theorem ticketScope : rail4 official n = n ∧ seal3 official = y := by decide
theorem noPurpose : forgery1 chk {act with purpose := ⟨n,n⟩} = n := by decide
theorem firstClause : coins17Conservative {coin 0 with counterfeited := y, intentPassAsTrue := n} = none := by decide
theorem conflicts24 : classified24 y y life = none ∧ classified24 n y life = y ∧ classified24 y n life = n := by decide
theorem unavailable : classified24 n n ten = none := by decide
theorem reduced : relief11 y n y small .house 30 50000 = n := by decide
theorem noStatutoryDuty : report3 y n y y = n ∧ voluntaryContact3 y y y = y := by decide
theorem treatment : criminalActivity n y = y ∧ criminalActivity n n = n := by decide
theorem evidence : barredEvidence25 y y n = y ∧ barredEvidence25 y y y = n := by decide
theorem amount : issue22 ⟨y,y,n,n,n,some 500,some 499⟩ = y ∧
    issue22 ⟨y,y,n,n,n,some 500,some 500⟩ = n := by decide
theorem british : let c : Circulation := ⟨y,y,n,n,y,some 490,some 490⟩
                  issue21 c = n ∧ issue22 c = y := by decide
theorem agency : compensation31 11 y n y = n ∧ compensation31 18 n y y = y := by decide
theorem contents : forgery1 chk ⟨n,n,n,y,p⟩ = n := by decide
theorem authority : seal3 {official with lawfulAuthority := y} = n := by decide
theorem offerEnough : utter5 y offer = y ∧ utter5 y {offer with knewDefect := none} = none := by decide
theorem overlap : utter5 ticket offer = y ∧ utter6 ticket offer = y ∧
    penalty .writing ten ≠ penalty .ticket ten := by decide
theorem dedup : three false 1 y [charge 1,charge 2,charge 2] = n := by decide
theorem incomplete : three false 1 n [charge 1,charge 2] = none := by decide
theorem distinct : serial false (charge 1) (charge 1) y = n := by decide
theorem sameSitting : three false 1 y [charge 1,charge 2,{charge 3 with sitting := 2}] = n := by decide
theorem witness : dispense14 y n (some 40) = n ∧ dispense14 y n (some 41) = y := by decide
theorem fiction : fictitious16 y y y y n = y := by decide
theorem split : coins17 (coin 9) = n ∧ few18 (coin 10) = n := by decide
theorem reuse : via24 n life = n ∧ via24 y life = y ∧ via24 none life = none := by decide
theorem divergence : via24 none ⟨.state,132,0⟩ = none ∧ via24 none ten = y := by decide
theorem missingIntent : possess27 {paper with intentToPassOrProcure := n} = none := by decide
theorem disjunction : possess27 paper = y ∧ tender28 paper = n := by decide
theorem localRelief : penalty .worthless small = n ∧ relief11 y y y small .house 30 50000 = y := by decide
theorem effect : route2 o y n n y = n := by decide
theorem differentRoles : let v := {o with knownDerived := n, reasonablyBelievedDerived := y}
                        route2 v y y n n = n ∧ route3 v y y = y := by decide
theorem nexus : subject4 y y n = n ∧ subject4 y y none = none := by decide
theorem repeatTerm : launderingPenalty y none ⟨.state,23,0⟩ = n ∧ launderingPenalty y none small = y := by decide
theorem unknownValue : launderingPenalty n none ⟨.free,0,25000001⟩ = none := by decide
theorem capOne (x : Nat) : cap false x > 25000000 ↔ x ≥ 12500001 := by simp [cap]; omega
theorem capTwo (x : Nat) : cap true x > 50000000 ↔ x ≥ 16666667 := by simp [cap]; omega
theorem monotone (x : Nat) : cap false x < cap true x := by simp [cap]; omega

def check : IO Unit := do
  for (i,a) in rows do
    unless a == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for x in [0:31] do
    for z in [0:31] do
      unless coins17 (coin x) == some (decide (x ≥ 10)) && few18 (coin x) == some (decide (0 < x ∧ x < 10))
        && notes9 (some z) y y y p == some (decide (z ≥ 10)) do
        throw (IO.userError "count check")
      count := count + 1
  IO.println s!"PASS {count} pairs"
#eval check
end Forgery

#print axioms Forgery.ticketScope
#print axioms Forgery.noPurpose
#print axioms Forgery.firstClause
#print axioms Forgery.conflicts24
#print axioms Forgery.unavailable
#print axioms Forgery.reduced
#print axioms Forgery.noStatutoryDuty
#print axioms Forgery.treatment
#print axioms Forgery.evidence
#print axioms Forgery.amount
#print axioms Forgery.british
#print axioms Forgery.agency
#print axioms Forgery.contents
#print axioms Forgery.authority
#print axioms Forgery.offerEnough
#print axioms Forgery.overlap
#print axioms Forgery.dedup
#print axioms Forgery.incomplete
#print axioms Forgery.distinct
#print axioms Forgery.sameSitting
#print axioms Forgery.witness
#print axioms Forgery.fiction
#print axioms Forgery.split
#print axioms Forgery.reuse
#print axioms Forgery.divergence
#print axioms Forgery.missingIntent
#print axioms Forgery.disjunction
#print axioms Forgery.localRelief
#print axioms Forgery.effect
#print axioms Forgery.differentRoles
#print axioms Forgery.nexus
#print axioms Forgery.repeatTerm
#print axioms Forgery.unknownValue
#print axioms Forgery.capOne
#print axioms Forgery.capTwo
#print axioms Forgery.monotone
