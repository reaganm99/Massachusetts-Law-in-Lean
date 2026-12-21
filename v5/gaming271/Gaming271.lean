import Std


namespace Gaming271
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



-- Statutory time units. Years use anniversaries; a month of imprisonment
-- alone is fixed at 30 days (c.4 §7 cl.19). No invented 30-month local cap.
def jailMonths (k : Nat) : Nat := 30*k
def leap (year : Nat) : Bool :=
  year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
def yearDays (year : Nat) := if leap year then 366 else 365
def sumYears (first : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => sumYears first k + yearDays (first+k)
-- For a valid date other than Feb 29, an anniversary span contains
-- this year's leap day iff its start was in January or February.
structure Start where
  year : Nat
  afterFebruary : Bool
  leapDay : Bool
def anniversary (s : Start) (k : Nat) : Option Nat :=
  if s.leapDay then none else some (sumYears (if s.afterFebruary then s.year+1 else s.year) k)
def withinYears (s : Start) (days k : Nat) := atLeast (anniversary s k) days
def underTwoAndHalf (s : Start) (days : Nat) (judicialCapDays : Option Nat) :=
  -- No rule equating a fractional year and a multiple of statutory months.
  if withinYears s days 2 == y then y
  else if withinYears s days 3 == n then n
  else atLeast judicialCapDays days
def withinFive (convicted : Start) (elapsed : Option Nat) : T :=
  match elapsed,anniversary convicted 5 with
  | some d, some endpoint =>
    if d == endpoint then none else money (d < endpoint)
  | _,_ => none

-- Lawful exceptions requiring distinct findings rather than just a venue label.
structure Relief where
  gaming23K : T
  sports23N : T
  specific22A : T
  specific22B : T
  protected7A : T
def excluded (r : Relief) := anyOf [r.specific22A,r.specific22B,r.protected7A]
def permitted (r : Relief) := anyOf [r.gaming23K,r.sports23N,excluded r]
def exception22A (namedCardGame protectedRole chancePrize allReceiptsDedicated lawfulPurpose : T) :=
  every [namedCardGame,protectedRole,chancePrize,allReceiptsDedicated,lawfulPurpose]
def exception22B (coveredBeanoActivity authorizedTicketActivity directorLicense37Or38 : T) :=
  both (alt coveredBeanoActivity authorizedTicketActivity) directorLicense37Or38
def place1A (ordinary vessel territorial : T) := alt ordinary (both vessel territorial)
def forfeit1 (timelyProsecution conviction oneSitting gamingOrWager receivedOrSecured : T)
    (r : Relief) (valueCents : Option Nat) :=
  every [timelyProsecution,conviction,oneSitting,gamingOrWager,receivedOrSecured,
    neg (permitted r),atLeast valueCents 500]
def double1 (valueCents : Nat) := 2*valueCents

structure PublicGame where
  conveyance : T
  publicPlace : T
  privatePlace : T
  trespass : T
  gameForValue : T
  played : T
  betOnPlay : T
  established : T
  allowed : T
  relief : Relief
def locus2 (p : PublicGame) := anyOf [p.conveyance,p.publicPlace,both p.privatePlace p.trespass]
def participant2 (p : PublicGame) :=
  every [locus2 p,alt (both p.played p.gameForValue) p.betOnPlay,neg (permitted p.relief)]
def host2 (p : PublicGame) :=
  every [locus2 p,p.gameForValue,alt p.established p.allowed,neg (permitted p.relief)]

structure House where
  innholder : T
  commonVictualler : T
  occupies : T
  keepsOrAllowsEquipment : T
  amusementForReward : T
  permittedUseForStake : T
  permittedUnlawfulSport : T
  relief : Relief
def operator3 (p : House) :=
  anyOf [p.innholder,p.commonVictualler,every [p.occupies,p.keepsOrAllowsEquipment,p.amusementForReward]]
def prohibited3 (p : House) :=
  every [operator3 p,alt p.permittedUseForStake p.permittedUnlawfulSport,neg (permitted p.relief)]
def recognizance3 (sureties reasonable goodBehavior sectionsOneToSix : T) (yearsFromBond : Nat) :=
  every [sureties,reasonable,goodBehavior,sectionsOneToSix,money (yearsFromBond = 3)]
def participant4 (coveredVenue participates stakePurpose unlawfulGame licensedObject : T) :=
  alt (both coveredVenue (alt (both participates stakePurpose) unlawfulGame))
    (every [licensedObject,participates,stakePurpose])

structure CommonHouse where
  keeps : T
  assists : T
  commonHouse : T
  purpose23 : T
  foundPlaying : T
  present : T
  materials23Found : T
  judicialPresenceSufficient : T
  commonlyKeepsOrAllows : T
  usesAndOccupies : T
  unlawfulGameForValue : T
  relief : Relief
def route23 (f : CommonHouse) := alt f.foundPlaying
  (every [f.present,f.materials23Found,f.judicialPresenceSufficient])
def violation5 (f : CommonHouse) :=
  both (neg (permitted f.relief)) (anyOf [
    both (alt f.keeps f.assists) (alt f.commonHouse f.purpose23),route23 f,
    every [f.commonlyKeepsOrAllows,f.usesAndOccupies,f.unlawfulGameForValue]])
def antiquePresumption (ageAtArrest ageAtSeizure : Option Nat) :=
  alt (atLeast ageAtArrest 30) (atLeast ageAtSeizure 30)
def defense5A (antique noGamblingOperationDuringPossession : T) := both antique noGamblingOperationDuringPossession
def offense5A (coveredAct qualifiedDevice licensedException defense : T) :=
  every [coveredAct,qualifiedDevice,neg licensedException,neg defense]

structure Electronic where
  statutory5AObject : T
  operatedBySpecifiedMeans : T
  sponsorNexus : T
  intendedForEntrant : T
  usesEnergy : T
  displayCapable : T
  promotionOrGame : T
  eligible : T
  valuablePrize : T
  determinedByChance : T
  payment : T
  gameplayDisplay : T
  visibleToEntrant : T
  knowingPossession : T
  intentOperate : T
  knowingOperation : T
  conduct : T
  promote : T
def device5B (f : Electronic) := alt f.statutory5AObject
  (every [f.operatedBySpecifiedMeans,f.sponsorNexus,f.intendedForEntrant,f.usesEnergy,f.displayCapable])
def sweepstakes (f : Electronic) :=
  every [f.promotionOrGame,f.eligible,f.valuablePrize,f.determinedByChance]
structure Safe5B where
  lawfulCommission : T
  lawfulRacing : T
  lawfulBingo : T
  lawfulCharitable : T
  lawful23 : T
  lawfulGrocer : T
  primaryGroceries : T
  directlyRelated : T
  cashRedeemable : T
  discountOnlyAtRetailer : T
def saved5B (e : Safe5B) := anyOf [e.lawfulCommission,e.lawfulRacing,e.lawfulBingo,
  e.lawfulCharitable,e.lawful23,
  every [e.lawfulGrocer,e.primaryGroceries,e.directlyRelated,neg e.cashRedeemable,e.discountOnlyAtRetailer]]
def violation5B (f : Electronic) (e : Safe5B) :=
  every [device5B f,sweepstakes f,f.gameplayDisplay,f.visibleToEntrant,
    alt (both f.knowingPossession f.intentOperate) f.knowingOperation,
    alt f.conduct f.promote,neg (saved5B e)]

def disposition5A (violation : T) (fineDollars : Nat) (municipalCents commonwealthCents : Nat) :=
  every [violation,money (0 < fineDollars ∧ fineDollars ≤ 5000),
    money (municipalCents = 50 * fineDollars ∧ commonwealthCents = 50 * fineDollars)]
def gathering6 (illegalGaming eventOfListedKind duringOrWithinTwelveHours withinOneMile : T) :=
  every [illegalGaming,eventOfListedKind,duringOrWithinTwelveHours,withinOneMile]
structure Plan where
  setsUpOrPromotes : T
  saleForConsideration : T
  agreementRecruit : T
  furtherSimilarPurchases : T
  renewedAgreements : T
  eachEntitled : T
  dependentOnNumberJoining : T
def deemed6A (p : Plan) :=
  every [p.setsUpOrPromotes,p.saleForConsideration,p.agreementRecruit,
    p.furtherSimilarPurchases,p.renewedAgreements,p.eachEntitled,p.dependentOnNumberJoining]
def equity6A (plan agPetition : T) := both plan agPetition
def deemed6B (promotes namedGame similarGame licensed22B : T) :=
  every [promotes,alt namedGame similarGame,neg licensed22B]

-- The court complaint form describes the historic window. The repeal is
-- independently confirmed by St.1998 c.1. No claim about earlier enactments.
def former6C (fuelDealer listedGameConduct chanceBenefit saleNexus : T) :=
  every [fuelDealer,listedGameConduct,chanceBenefit,saleNexus]
def asOf6C (date : Option Nat) (historicalElements : T) : T :=
  match date with
  | none => both historicalElements none
  | some d =>
    if d ≥ 19980407 then n else if d ≥ 19720920 then historicalElements else none

structure Lottery where
  price : T
  prize : T
  chancePredominant : T
def lottery (l : Lottery) := every [l.price,l.prize,l.chancePredominant]
structure Acts7 where
  promotesOrSetsUpForValue : T
  disposesByLottery : T
  pretext : T
  disposalOfferAttempt : T
  chanceLinkedIntent : T
  additionalInducement : T
  licensedEstablishment : T
  qualifyingAidOrConcern : T
  protectedActivity : T
def pretext7 (f : Acts7) :=
  every [f.pretext,f.disposalOfferAttempt,f.chanceLinkedIntent,f.additionalInducement,neg f.licensedEstablishment]
def violation7 (f : Acts7) (l : Lottery) :=
  every [neg f.protectedActivity,anyOf [
    both (lottery l) (alt f.promotesOrSetsUpForValue f.disposesByLottery),
    pretext7 f,f.qualifyingAidOrConcern]]

-- §7A: distinguish definition, eligibility, authorization, subsequent duties
-- and criminal liability. Failing to qualify is not itself an offense.
def raffle (fundraisingTickets byChanceAfterSale entitlesPrize : T) :=
  every [fundraisingTickets,byChanceAfterSale,entitlesPrize]
def atMost (count : Option Nat) (k : Nat) := neg (above count k)
def bazaar (sponsorPlace chance merchandise cash : T) (largestCashCents : Option Nat) :=
  every [sponsorPlace,chance,alt merchandise cash,alt (neg cash) (atMost largestCashCents 25000)]
def organizer (veteran religious fraternal educationOrCharity civicService
    exclusivelyRecreationalNonprofit privateBenefit : T) :=
  anyOf [veteran,religious,fraternal,educationOrCharity,civicService,
    both exclusivelyRecreationalNonprofit (neg privateBenefit)]
structure Event where
  qualifyingOrganization : T
  activeNonprofitYearsMA : Option Nat
  exclusivelySponsoredAndConducted : T
  qualifiedMembersOnly : T
  remunerated : T
  statedAndAuthorizedUse : T
  issuedUnrevokedPermit : T
  withinPermitYear : T
  raffleDefined : T
  bazaarDefined : T
  beano : T
  annualBazaarCount : Option Nat
  dailyBazaarCount : Option Nat
  consecutiveMinutes : Option Nat
def eligibility (e : Event) := both e.qualifyingOrganization (atLeast e.activeNonprofitYearsMA 2)
def limits7A (e : Event) := every [atMost e.annualBazaarCount 3,atMost e.dailyBazaarCount 1,
  atMost e.consecutiveMinutes 300]
def conditions7A (e : Event) := every [eligibility e,e.exclusivelySponsoredAndConducted,
  e.qualifiedMembersOnly,neg e.remunerated,e.statedAndAuthorizedUse,e.issuedUnrevokedPermit,
  e.withinPermitYear,neg e.beano,alt (neg e.bazaarDefined) (limits7A e)]
def shield7A (e : Event) (connected : T) :=
  every [alt e.raffleDefined e.bazaarDefined,conditions7A e,connected]
def unlawfulOperation7A (e : Event) (conducts : T) :=
  every [conducts,alt e.raffleDefined e.bazaarDefined,neg e.beano,neg (conditions7A e)]
def printer7A (pursuantToPermit certifiedCopyBeforeUndertaking : T) :=
  both pursuantToPermit certifiedCopyBeforeUndertaking
def applicationFee (localRule : T) (cents : Nat) :=
  consensus localRule (money (cents ≤ 5000)) (money (cents = 1000))
def permitApplication (eligible properClerk approvedForm allDetails changeNotified fee : T) (responsible : Nat) :=
  every [eligible,properClerk,approvedForm,allDetails,changeNotified,fee,money (responsible = 3)]
def issuance (application clerkConforms chiefEndorses : T) := every [application,clerkConforms,chiefEndorses]
def review10 (named refusalRevocationOrThirtyDayInaction : T) (daysAfterTrigger : Option Nat) :=
  every [named,refusalRevocationOrThirtyDayInaction,atMost daysAfterTrigger 10]
def appeal20 (aggrieved revocationForViolation : T) (daysAfterNotification : Option Nat) :=
  every [aggrieved,revocationForViolation,atMost daysAfterNotification 20]
def namesRequired (prizeCents : Option Nat) := above prizeCents 25000
def report7A (afterExpiryDays : Option Nat) (contents certificatesByThreeAndAccountant twoCopies : T) :=
  every [atMost afterExpiryDays 30,contents,certificatesByThreeAndAccountant,twoCopies]
def records7A (yearPreserved available : T) := both yearPreserved available
def tax7A (afterEventDays : Option Nat) (returnFiled : T) (grossCents paidCents : Nat) :=
  -- Exact cent equality when representable. Otherwise leave rounding open.
  every [returnFiled,atMost afterEventDays 10,
    if grossCents % 20 == 0 then money (paidCents * 20 = grossCents) else none]
def revoke7A (issued violation : T) := both issued violation
def renewRefusalGround (reportObligation failedToFile : T) :=
  both reportObligation failedToFile
def disqualifyingChange (permitAlreadyIssued changedFacts noLongerQualifies : T) :=
  every [permitAlreadyIssued,changedFacts,noLongerQualifies]
def courtMayIssue (properPetition hearing noReasonableGround notProhibited : T) :=
  every [properPetition,hearing,noReasonableGround,notProhibited]
def bar7A (permitteeViolation : T) (fullYearsSinceViolation : Option Nat) :=
  both permitteeViolation (neg (atLeast fullYearsSinceViolation 3))
def violation7A (violation falseApplication falseReport : T) := anyOf [violation,falseApplication,falseReport]

structure Premises where
  ownsOccupiesControls : T
  knowingPermission : T
  lotteryActivity : T
  disposalOrAttempt : T
  ticketOrEquivalentSale : T
  knowinglyAllowsRaffleOrGame : T
  knowinglyAllowsSportsWager : T
  relief : Relief
def violation8 (f : Premises) :=
  both (neg (excluded f.relief)) (anyOf [
    every [f.ownsOccupiesControls,f.knowingPermission,
      anyOf [f.lotteryActivity,f.disposalOrAttempt,f.ticketOrEquivalentSale]],
    both f.knowinglyAllowsRaffleOrGame (neg f.relief.gaming23K),
    both f.knowinglyAllowsSportsWager (neg f.relief.sports23N)])
def violation9 (specifiedInterest sellsOrOffers possession intentDisposition aids protectedActivity : T) :=
  every [specifiedInterest,anyOf [sellsOrOffers,both possession intentDisposition,aids],neg protectedActivity]
def violation11 (adForSale setUpOrExhibits designsForDisplay indicatesSource
    solicits attempts protectedActivity : T) :=
  both (neg protectedActivity) (anyOf [adForSale,both (alt setUpOrExhibits designsForDisplay) indicatesSource,
    solicits,attempts])
def violation12 (fictitiousClass knowing makesOrSells possesses disposalIntent assistsListedAct
    receivesValue purportedPrize : T) :=
  every [fictitiousClass,knowing,anyOf [makesOrSells,both possesses disposalIntent,assistsListedAct,
    both receivesValue purportedPrize]]

inductive Charge
  | public2 | host2 | premises3 | house5 | sweep5B | deemed6A | deemed6B | historic6C
  | lottery7 | raffle7A | premises8 | sales9 | advertising11 | false12
  | foreign15 | foreign16 | bets17 | calls17A | other18 | parcel22
  deriving DecidableEq
def grouped10 (c : Charge) :=
  some ([Charge.house5,.lottery7,.premises8,.sales9,.advertising11,.foreign15,.foreign16,
    .bets17,.calls17A].contains c)
structure Prior where
  prior : Charge
  convicted : T
  start : Start
  elapsedDays : Option Nat
  beforeNewConduct : T
def trigger10 (c : Charge) (p : Prior) :=
  every [grouped10 c,grouped10 p.prior,p.convicted,p.beforeNewConduct,withinFive p.start p.elapsedDays]
def repeat10 (c : Charge) (ps : List Prior) (complete : T) :=
  let hit := anyOf (ps.map (trigger10 c))
  if hit == y || complete == y then hit else none
def warrantless10A (c : Charge) (discoveredInAct officerLawfullyThere : T) :=
  every [some ([Charge.lottery7,.premises8,.sales9,.false12,.foreign16,.bets17,.calls17A,
    .other18,.parcel22].contains c),discoveredInAct,officerLawfullyThere]
def complaint10A (asSoonPracticable : T) (minutesExcludingSundayAndHoliday : Option Nat) :=
  both asSoonPracticable (atMost minutesExcludingSundayAndHoliday 1440)
def custodyLimit2or6 (qualified discoveredInAct : T) (countedMinutes : Option Nat) :=
  every [qualified,discoveredInAct,atMost countedMinutes 1440]

inductive Site | noCustody | general | house | jail | state deriving DecidableEq
inductive Monetary | noneDue | fine | forfeiture deriving DecidableEq
structure Sentence where
  site : Site
  days : Nat
  monetary : Monetary
  dollars : Nat
  suspended : T
def financial (s : Sentence) (kind : Monetary) (lo hi : Nat) :=
  money (s.monetary = kind ∧ lo ≤ s.dollars ∧ s.dollars ≤ hi)
def noMoney (s : Sentence) := financial s .noneDue 0 0
def noCustody (s : Sentence) := money (s.site = .noCustody ∧ s.days = 0)
def monetaryOnly (s : Sentence) (kind : Monetary) (lo hi : Nat) :=
  both (noCustody s) (financial s kind lo hi)
def monthsOnly (s : Sentence) (lo hi : Nat) :=
  both (noMoney s) (money (s.site = .general ∧ 0 < s.days ∧ jailMonths lo ≤ s.days ∧ s.days ≤ jailMonths hi))
def termYears (s : Sentence) (site : Site) (start : Start) (k : Nat) :=
  both (money (s.site = site ∧ 0 < s.days)) (withinYears start s.days k)
def yearsOnly (s : Sentence) (site : Site) (start : Start) (k : Nat) :=
  both (noMoney s) (termYears s site start k)
def penalty2 (host : Bool) (s : Sentence) :=
  if host then alt (monthsOnly s 3 12) (monetaryOnly s .fine 50 100)
  else alt (monthsOnly s 0 3) (monetaryOnly s .forfeiture 1 50)
def penalty3 (repeatOffense bond : T) (s : Sentence) (start : Start) :=
  both bond (consensus repeatOffense (yearsOnly s .general start 1)
    (alt (monthsOnly s 0 3) (monetaryOnly s .forfeiture 1 100)))
def form3B (bond : T) (s : Sentence) :=
  both bond (alt (monthsOnly s 0 3) (monetaryOnly s .forfeiture 1 100))
def penalty5 (s : Sentence) := alt (monthsOnly s 0 3) (monetaryOnly s .fine 1 50)
def fineCap5B (placed : Option Nat) (s : Sentence) :=
  both (money (s.monetary = .fine ∧ 0 < s.dollars))
    (placed.map fun count => decide (s.dollars ≤ count * 250000))
def combined (custody payment : T) (s : Sentence) :=
  anyOf [both custody (noMoney s),both (noCustody s) payment,both custody payment]
def penalty5B (placed : Option Nat) (s : Sentence) (start : Start) :=
  combined (termYears s .state start 15) (fineCap5B placed s) s
def penalty6C (s : Sentence) (start : Start) :=
  alt (yearsOnly s .general start 1) (monetaryOnly s .fine 1 2000)
def penalty7 (s : Sentence) (start : Start) (halfCap : Option Nat) :=
  anyOf [monetaryOnly s .fine 1 3000,yearsOnly s .state start 3,
    every [money ((s.site = .house ∨ s.site = .jail) ∧ s.days > 0),noMoney s,
      underTwoAndHalf start s.days halfCap]]
def penalty7A (s : Sentence) (start : Start) :=
  combined (termYears s .house start 1) (financial s .fine 1 1000) s
def penalty8 (s : Sentence) (start : Start) :=
  alt (yearsOnly s .house start 1) (monetaryOnly s .fine 1 2000)
def penalty9or11 (s : Sentence) (start : Start) :=
  alt (yearsOnly s .general start 1) (monetaryOnly s .fine 1 2000)
def penalty12 (s : Sentence) (start : Start) := yearsOnly s .state start 3
def repeatFine (c : Charge) : Option Nat :=
  match c with
  | .house5 => some 50
  | .lottery7 => some 3000
  | .premises8 | .sales9 | .advertising11 => some 2000
  | _ => none
def sentence10 (c : Charge) (s : Sentence) (start : Start) :=
  match repeatFine c with
  | some cap => every [termYears s .general start 1,money (jailMonths 3 ≤ s.days),
      financial s .fine 1 cap,neg s.suspended]
  | none => none
def ordinary (c : Charge) (s : Sentence) (start : Start) :=
  match c with
  | .house5 => penalty5 s
  | .lottery7 => penalty7 s start none
  | .premises8 => penalty8 s start
  | .sales9 | .advertising11 => penalty9or11 s start
  | _ => none
def graded (c : Charge) (ps : List Prior) (complete : T) (s : Sentence) (start : Start) :=
  consensus (repeat10 c ps complete) (sentence10 c s start) (ordinary c s start)

def commonYear : Start := ⟨2025,false,false⟩
def leapYear : Start := ⟨2024,false,false⟩
def custody (k : Nat) : Sentence := ⟨.general,k,.noneDue,0,n⟩
def state (k : Nat) : Sentence := ⟨.state,k,.noneDue,0,n⟩
def fine (amount : Nat) : Sentence := ⟨.noCustody,0,.fine,amount,n⟩
def combination (k amount : Nat) : Sentence := ⟨.general,k,.fine,amount,n⟩
def noRelief : Relief := ⟨n,n,n,n,n⟩
def publicGame : PublicGame := ⟨n,y,n,n,y,y,n,n,y,noRelief⟩
def venue : House := ⟨y,n,y,n,n,y,n,noRelief⟩
def bond := recognizance3 y y y y 3
def commonRoom : CommonHouse := ⟨n,y,y,n,n,n,n,n,n,n,n,noRelief⟩
def electronic : Electronic := ⟨n,y,y,y,y,y,y,y,y,y,n,y,y,y,y,y,y,n⟩
def ordinary5B : Safe5B := ⟨n,n,n,n,n,n,n,n,n,n⟩
def grocer : Safe5B := ⟨n,n,n,n,n,y,y,y,n,y⟩
def plan : Plan := ⟨y,y,y,y,y,y,y⟩
def lot : Lottery := ⟨y,y,y⟩
def acts : Acts7 := ⟨y,n,n,n,n,n,n,n,n⟩
def event : Event := ⟨y,some 2,y,y,n,y,y,y,n,y,n,some 3,some 1,some 300⟩
def premises : Premises := ⟨y,y,y,n,n,n,n,noRelief⟩
def offer9 := violation9 y y n n n n
def request11 := violation11 n n n n n y n
def first (c : Charge) (valid : T) (s : Sentence) :=
  both valid (graded c [] y s commonYear)
def next (c : Charge) (valid : T) (dollars : Nat) :=
  both valid (graded c [⟨.foreign15,y,commonYear,some 122,y⟩] y (combination 90 dollars) commonYear)
def historicalTest :=
  let f := former6C y y y y
  every [asOf6C (some 19980406) f,penalty6C (fine 2000) ⟨1998,true,false⟩,
    neg (asOf6C (some 19980407) f),neg (asOf6C (some 20261221) f)]

def rows : List (Nat × T) := [
  (2007,both (participant2 publicGame) (penalty2 false (custody 90))),
  (2008,both (host2 publicGame) (penalty2 true (custody 360))),
  (2009,both (prohibited3 venue) (penalty3 n bond (custody 90) commonYear)),
  (2010,both (prohibited3 venue) (penalty3 y bond (custody 365) commonYear)),
  (2011,first .house5 (violation5 commonRoom) (fine 50)),
  (2012,next .house5 (violation5 commonRoom) 50),
  (2013,both (violation5B electronic ordinary5B)
    (penalty5B (some 2) ⟨.state,100,.fine,500000,n⟩ commonYear)),
  (2014,both (deemed6A plan) (penalty7 (fine 3000) commonYear none)),
  (2015,both (deemed6B y n y n) (penalty7 (state 1000) commonYear none)),
  (2016,historicalTest),
  (2017,first .lottery7 (violation7 acts lot) (state 1000)),
  (2018,next .lottery7 (violation7 acts lot) 3000),
  (2019,both (violation7A (unlawfulOperation7A {event with remunerated := y} y) n n)
    (penalty7A ⟨.house,365,.fine,1000,n⟩ commonYear)),
  (2020,first .premises8 (violation8 premises) ⟨.house,365,.noneDue,0,n⟩),
  (2021,next .premises8 (violation8 premises) 2000),
  (2022,first .sales9 offer9 (custody 365)),
  (2023,next .sales9 offer9 2000),
  (2024,first .advertising11 request11 (fine 2000)),
  (2025,next .advertising11 request11 2000),
  (2026,both (violation12 y y n y y n n n) (penalty12 (state 1095) commonYear))]

theorem feeCeiling : applicationFee y 5000 = y ∧ applicationFee y 5001 = n ∧ applicationFee n 5000 = n := by decide
theorem disqualification : disqualifyingChange y y y = y ∧ disqualifyingChange n y y = n := by decide
theorem reissue : bar7A y (some 2) = y ∧ bar7A y (some 3) = n := by decide
theorem courtLimited : courtMayIssue y n y y = n := by decide
theorem fineAllocation : disposition5A y 5000 250000 250000 = y ∧ disposition5A y 5001 250050 250050 = n := by decide
theorem placementUncertain : device5B {electronic with operatedBySpecifiedMeans := none} = none := by decide
theorem indirectEligibility : device5B {electronic with statutory5AObject := y, intendedForEntrant := n} = y := by decide
theorem mixedProceedings : graded .lottery7 [] n (state 730) commonYear = none := by decide
theorem months : jailMonths 12 = 360 ∧ jailMonths 3 = 90 := by decide
theorem melo : anniversary leapYear 1 = some 366 ∧ anniversary commonYear 1 = some 365 := by decide
theorem afterFebruary : anniversary ⟨2024,true,false⟩ 1 = some 365 := by decide
theorem noFeb29Guess : anniversary ⟨2024,false,true⟩ 1 = none := by decide
theorem leapCentury : yearDays 1900 = 365 ∧ yearDays 2000 = 366 := by decide
theorem differentClocks : penalty2 true (custody 361) = n ∧ penalty3 y bond (custody 361) commonYear = y := by decide
theorem halfYearNotMonths : penalty7 ⟨.house,901,.noneDue,0,n⟩ commonYear none = none := by decide
theorem break2 : participant2 {publicGame with publicPlace := n,privatePlace := y} = n := by decide
theorem stakeThreshold : forfeit1 y y y y y noRelief (some 499) = n ∧ double1 500 = 1000 := by decide
theorem savings : host2 {publicGame with relief := {noRelief with gaming23K := y}} = n := by decide
theorem bothBonds : penalty3 y n (custody 90) commonYear = n ∧ penalty3 n n (custody 90) commonYear = n := by decide
theorem formOnly : let s : Sentence := ⟨.noCustody,0,.forfeiture,100,n⟩
                   form3B bond s = y ∧ penalty3 y bond s commonYear = n := by decide
theorem actOnly : form3B bond (custody 91) = n ∧ penalty3 y bond (custody 91) commonYear = y := by decide
theorem formCommon : form3B bond (custody 90) = y ∧ penalty3 y bond (custody 90) commonYear = y := by decide
theorem uncertainPresence : route23 {commonRoom with present := y,materials23Found := y, judicialPresenceSufficient := none} = none := by decide
theorem notDefense : antiquePresumption (some 30) (some 29) = y ∧ defense5A y n = n := by decide
theorem noPrice : sweepstakes electronic = y ∧ lottery ⟨n,y,y⟩ = n := by decide
theorem mixedGame : lottery ⟨y,y,n⟩ = n := by decide
theorem grocery : violation5B electronic grocer = n ∧
    violation5B electronic {grocer with cashRedeemable := y} = y := by decide
theorem placement : violation5B {electronic with knowingOperation := n} ordinary5B = y ∧
    penalty5B (some 0) (fine 1) commonYear = n ∧ penalty5B (some 0) (state 365) commonYear = y := by decide
theorem twoCaps : penalty5B (some 2) (fine 500000) commonYear = y ∧
    penalty5B (some 2) (fine 500001) commonYear = n := by decide
theorem undisclosedCount : penalty5B none (fine 1) commonYear = none := by decide
theorem missingRecruitment : deemed6A {plan with renewedAgreements := n} = n := by decide
theorem licensed : deemed6B y y n (exception22B y n y) = n := by decide
theorem historical : historicalTest = y := by decide
theorem repeal (d : Nat) (f : T) (h : d ≥ 19980407) : asOf6C (some d) f = n := by simp [asOf6C,h]
theorem shield : shield7A event y = y ∧ unlawfulOperation7A event y = n := by decide
theorem cash : bazaar y y n y (some 25000) = y ∧ bazaar y y n y (some 25001) = n := by decide
theorem disclosure : namesRequired (some 25000) = n ∧ namesRequired (some 25001) = y := by decide
theorem excess : limits7A {event with annualBazaarCount := some 4} = n ∧
    limits7A {event with consecutiveMinutes := some 301} = n := by decide
theorem beano : shield7A {event with beano := y} y = n := by decide
theorem timeLimits : review10 y y (some 11) = n ∧ appeal20 y y (some 11) = y := by decide
theorem tax : tax7A (some 10) y 10000 500 = y ∧ tax7A (some 11) y 10000 500 = n := by decide
theorem differentDates : report7A (some 30) y y y = y ∧ tax7A (some 30) y 10000 500 = n := by decide
theorem noPrivateGain : organizer n n n n n y y = n := by decide
theorem falseReport : violation7A n n y = y := by decide
theorem printing : printer7A y n = n := by decide
theorem sales : violation9 y n y n n n = n ∧ offer9 = y := by decide
theorem candidate : repeat10 .lottery7 [⟨.house5,y,commonYear,some 20,y⟩] y = y := by decide
theorem notCandidate : trigger10 .lottery7 ⟨.raffle7A,y,commonYear,some 20,y⟩ = n := by decide
theorem unresolved : repeat10 .sales9 [] n = none := by decide
theorem timeBoundary : withinFive commonYear (some 1825) = y ∧ withinFive commonYear (some 1826) = none ∧
    withinFive commonYear (some 1827) = n := by decide
theorem nonsuspend : sentence10 .house5 {combination 90 50 with suspended := y} commonYear = n := by decide
theorem conjunction : sentence10 .lottery7 (fine 100) commonYear = n ∧
    sentence10 .lottery7 (custody 100) commonYear = n := by decide
theorem distinctLists : grouped10 .advertising11 = y ∧ warrantless10A .advertising11 y y = n ∧
    warrantless10A .false12 y y = y ∧ grouped10 .false12 = n := by decide
theorem deadline : complaint10A y (some 1441) = n ∧ complaint10A n (some 1440) = n := by decide
theorem advertising : violation11 n y n n n n n = n ∧ request11 = y := by decide
theorem falseTicket : violation12 y n y n n n n n = n ∧ violation12 y y n y n n n n = n := by decide
theorem commonRange (d : Nat) : (0 < d ∧ d ≤ jailMonths 3) ∧ (0 < d ∧ d ≤ 365) ↔ 1 ≤ d ∧ d ≤ 90 := by
  unfold jailMonths
  omega
theorem monotoneCap (k f : Nat) (h : f ≤ k * 250000) : f ≤ (k+1) * 250000 := by omega
theorem daysGap (d : Nat) : d ≤ 365 ∧ ¬ d ≤ jailMonths 12 ↔ 361 ≤ d ∧ d ≤ 365 := by
  unfold jailMonths
  omega

def check : IO Unit := do
  for (i,z) in rows do
    unless z == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for yr in [2000:2400] do
    let s : Start := ⟨yr,false,false⟩
    IO.println s!"CAL {yr} {yearDays yr}"
    for d in [359:368] do
      unless penalty2 true (custody d) == some (decide (d ≤ 360)) &&
        penalty3 y bond (custody d) s == some (decide (d ≤ yearDays yr)) do
        throw (IO.userError "calendar")
      count := count + 1
  IO.println s!"PASS {count} pairs"
#eval check
end Gaming271

#print axioms Gaming271.feeCeiling
#print axioms Gaming271.disqualification
#print axioms Gaming271.reissue
#print axioms Gaming271.courtLimited
#print axioms Gaming271.fineAllocation
#print axioms Gaming271.placementUncertain
#print axioms Gaming271.indirectEligibility
#print axioms Gaming271.mixedProceedings
#print axioms Gaming271.months
#print axioms Gaming271.melo
#print axioms Gaming271.afterFebruary
#print axioms Gaming271.noFeb29Guess
#print axioms Gaming271.leapCentury
#print axioms Gaming271.differentClocks
#print axioms Gaming271.halfYearNotMonths
#print axioms Gaming271.break2
#print axioms Gaming271.stakeThreshold
#print axioms Gaming271.savings
#print axioms Gaming271.bothBonds
#print axioms Gaming271.formOnly
#print axioms Gaming271.actOnly
#print axioms Gaming271.formCommon
#print axioms Gaming271.uncertainPresence
#print axioms Gaming271.notDefense
#print axioms Gaming271.noPrice
#print axioms Gaming271.mixedGame
#print axioms Gaming271.grocery
#print axioms Gaming271.placement
#print axioms Gaming271.twoCaps
#print axioms Gaming271.undisclosedCount
#print axioms Gaming271.missingRecruitment
#print axioms Gaming271.licensed
#print axioms Gaming271.historical
#print axioms Gaming271.repeal
#print axioms Gaming271.shield
#print axioms Gaming271.cash
#print axioms Gaming271.disclosure
#print axioms Gaming271.excess
#print axioms Gaming271.beano
#print axioms Gaming271.timeLimits
#print axioms Gaming271.tax
#print axioms Gaming271.differentDates
#print axioms Gaming271.noPrivateGain
#print axioms Gaming271.falseReport
#print axioms Gaming271.printing
#print axioms Gaming271.sales
#print axioms Gaming271.candidate
#print axioms Gaming271.notCandidate
#print axioms Gaming271.unresolved
#print axioms Gaming271.timeBoundary
#print axioms Gaming271.nonsuspend
#print axioms Gaming271.conjunction
#print axioms Gaming271.distinctLists
#print axioms Gaming271.deadline
#print axioms Gaming271.advertising
#print axioms Gaming271.falseTicket
#print axioms Gaming271.commonRange
#print axioms Gaming271.monotoneCap
#print axioms Gaming271.daysGap
