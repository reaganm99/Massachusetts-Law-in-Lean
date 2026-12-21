import Std


namespace Manslaughter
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

-- T records findings. In particular, n on "disproved" is an express failure
-- to carry the burden. none does not dispose of the burden either way.
def settled (x z : T) := if x == z then x else none
def inRange (a lo hi : Nat) := money (lo ≤ a ∧ a ≤ hi)

-- §§2(d), 3–5. No murder degree inferred here. The §2(d) trigger
-- presupposes a legally effective §152 commutation, not a mere application.
def paroleRegime2d (murderSentence governor council effectiveCommutation152 : T) :=
  every [murderSentence,governor,council,effectiveCommutation152]
structure Duel where
  inhabitant : T
  resident : T
  previousEngagementInMA : T
  duelOutsideMA : T
  mortalWoundInDuel : T
  causedDeath : T
  deathInMA : T
  fought : T
  inflicted : T
  wasSecond : T
  presentAsSecondAtWound : T
def commonDuel (f : Duel) := every [alt f.inhabitant f.resident,f.previousEngagementInMA,
  f.duelOutsideMA,f.mortalWoundInDuel,f.causedDeath,f.deathInMA]
def murder3 (f : Duel) := every [commonDuel f,f.fought,f.inflicted]
def accessory4 (f : Duel) := every [commonDuel f,f.wasSecond,f.presentAsSecondAtWound]
structure Plea where
  indicted3Or4 : T
  sameCrime : T
  otherStateOrForeignCountry : T
  convicted : T
  acquitted : T
  pleaded : T
  admitted : T
  established : T
def mayPlead5 (p : Plea) :=
  every [p.indicted3Or4,p.sameCrime,p.otherStateOrForeignCountry,alt p.convicted p.acquitted]
def bar5 (p : Plea) := every [mayPlead5 p,p.pleaded,alt p.admitted p.established]
def venue34 (basis deathCounty : T) (p : Plea) := every [basis,deathCounty,neg (bar5 p)]

-- Chapter 147 licenses are not a substitute for all regulatory predicates.
def currentLicense (issued approvedDate revoked prohibitedEvent : T) :=
  every [issued,approvedDate,neg revoked,neg prohibitedEvent]
def club50A (courseOrSparringOrExhibition sponsoredAndConductedByListed qualifiedSupervision : T) :=
  every [courseOrSparringOrExhibition,sponsoredAndConductedByListed,qualifiedSupervision]
structure Fight where
  priorAppointmentOrArrangement : T
  foughtAnother : T
  except32through50 : T
  present : T
  aidSecondOrSurgeon : T
  advised : T
  encouraged : T
  promoted : T
  residentOrInhabitant : T
  agreementInMA : T
  leftMAUnderAgreement : T
  fightOutside : T
def arranged (f : Fight) := both f.priorAppointmentOrArrangement f.foughtAnother
def fight9 (f : Fight) := both (arranged f) (neg f.except32through50)
def support10 (f : Fight) := every [arranged f,neg f.except32through50,
  anyOf [both f.present f.aidSecondOrSurgeon,f.advised,f.encouraged,f.promoted]]
def travel11 (f : Fight) := every [f.residentOrInhabitant,f.agreementInMA,f.leftMAUnderAgreement,
  f.fightOutside,f.foughtAnother]
structure Sport where
  listedUnarmedMatchOrSparring : T
  publicEvent : T
  privateEvent : T
  givesOrPromotes : T
  engages : T
  contestantsPaid : T
  contestantsPromised : T
  except32through50 : T
  qualified50A : T
def sport12 (s : Sport) :=
  let reward := alt s.contestantsPaid s.contestantsPromised
  let pub := both s.publicEvent (alt s.givesOrPromotes s.engages)
  let priv := every [s.privateEvent,s.engages,reward]
  every [s.listedUnarmedMatchOrSparring,neg (alt s.except32through50 s.qualified50A),
    settled (alt pub priv) (alt (both pub reward) priv)]

-- 2026 SJC model instructions VI–VII. "caused" uses the ordinary single-cause
-- pattern; exceptional causation or justification issues have external gates.
structure Issue where
  raised : T
  disprovedBeyondReasonableDoubt : T
def cleared (i : Issue) := alt (neg i.raised) i.disprovedBeyondReasonableDoubt
def live (i : Issue) := both i.raised (neg i.disprovedBeyondReasonableDoubt)
structure Death where
  died : T
  butFor : T
  naturalContinuousChain : T
  properDefense : Issue
  criminalResponsibilityEstablishedOrUncontested : T
def caused (c : Death) := every [c.died,c.butFor,c.naturalContinuousChain]
def unlawful (c : Death) := every [caused c,cleared c.properDefense,
  c.criminalResponsibilityEstablishedOrUncontested]

structure Passion where
  ordinaryPersonProvoked : T
  actuallyProvoked : T
  beforeOrdinaryPersonCooled : T
  beforeActualCooling : T
  killedBecauseOfPassion : T
def passion (p : Passion) := every [p.ordinaryPersonProvoked,p.actuallyProvoked,
  p.beforeOrdinaryPersonCooled,p.beforeActualCooling,p.killedBecauseOfPassion]
def provocation (p : Passion) (provocationByVictimOrRecognizedException : T) :=
  both (passion p) provocationByVictimOrRecognizedException
def combat (p : Passion) (sudden mutualAssault : T) := every [passion p,sudden,mutualAssault]
def excessive (defenseInIssue otherGroundsDisproved excessProved : T) :=
  every [defenseInIssue,neg otherGroundsDisproved,excessProved]
-- Factual screens above do not decide whether an issue was raised or disproved.
def lesserVI (d : Death) (remainingMurderElements : T) (provoked sudden : Issue)
    (forceMitigation : T) :=
  every [unlawful d,remainingMurderElements,anyOf [live provoked,live sudden,forceMitigation]]
def directVI (d : Death) (intentionalInjury likelyDeathGivenKnownCircumstances : T)
    (accident : Issue) :=
  every [unlawful d,intentionalInjury,likelyDeathGivenKnownCircumstances,cleared accident]

structure Risk where
  intentionalConduct : T
  highLikelihoodSubstantialHarm : T
  consciouslyDisregardedGraveRisk : T
  reasonablePersonWithSameKnowledgeAppreciates : T
def riskTest (r : Risk) := every [r.intentionalConduct,r.highLikelihoodSubstantialHarm,
  alt r.consciouslyDisregardedGraveRisk r.reasonablePersonWithSameKnowledgeAppreciates]
def recklessVII (d : Death) (r : Risk) := both (unlawful d) (riskTest r)
structure Omission where
  existingLegalDuty : T
  createdGraveDanger : T
  resultingDutyRecognized : T
  ableToTakeReasonableSteps : T
  failedToTakeReasonableSteps : T
  failureIntentional : T
  highLikelihoodSubstantialHarm : T
  realizedGraveRisk : T
  reasonablePersonWouldRecognizeAndAct : T
def omissionVII (d : Death) (o : Omission) := every [unlawful d,
  alt o.existingLegalDuty (both o.createdGraveDanger o.resultingDutyRecognized),
  o.ableToTakeReasonableSteps,o.failedToTakeReasonableSteps,o.failureIntentional,
  o.highLikelihoodSubstantialHarm,alt o.realizedGraveRisk o.reasonablePersonWouldRecognizeAndAct]
structure Battery where
  intentionalUnlawfulBatteryOnDeceased : T
  felony : T
  endangeredHumanLife : T
  knew : T
  reasonablyShouldKnow : T
def batteryVII (d : Death) (f : Battery) := every [unlawful d,
  f.intentionalUnlawfulBatteryOnDeceased,neg f.felony,f.endangeredHumanLife,
  alt f.knew f.reasonablyShouldKnow]
def involuntaryVII (act omission battery : T) := anyOf [act,omission,battery]

-- Life Care, 456 Mass. 826. Same-person attribution and no closed-world
-- inference from an incomplete roster.
structure Employee where
  attributable : T
  death : Death
  conduct : Risk
def agentWhole (e : Employee) := both e.attributable (recklessVII e.death e.conduct)
def attributed (rosterComplete : T) (xs : List Employee) :=
  alt (anyOf (xs.map agentWhole)) (consensus rosterComplete n none)
def badPooling (xs : List Employee) := both
  (anyOf (xs.map (fun e => both e.attributable (unlawful e.death))))
  (anyOf (xs.map (fun e => both e.attributable (riskTest e.conduct))))

-- §13. Only temporally concurrent violations trigger this aggravation.
structure Predicate where
  s102a : T
  s102b : T
  s102c : T
  s102A : T
  s102B : T
  s102C : T
  duringViolation : T
def explosive (p : Predicate) :=
  both p.duringViolation (anyOf [p.s102a,p.s102b,p.s102c,p.s102A,p.s102B,p.s102C])
def ordinary13 (manslaughter organization : T) (p : Predicate) :=
  every [manslaughter,neg organization,neg (explosive p)]
def aggravated13 (manslaughter organization : T) (p : Predicate) :=
  every [manslaughter,neg organization,explosive p]
def organization13 (manslaughter organization : T) := both manslaughter organization
def debar13 (convictedOrganization corporation competentOfficial process29F : T) (months : Nat) :=
  every [convictedOrganization,consensus corporation y none,competentOfficial,process29F,inRange months 1 120]
-- Njuguna (2025). Limited to the same act and the convictions examined there.
def duplicateReview (sameAct involuntary motorHomicideNegligent operatingToEndanger : T) :=
  every [sameAct,involuntary,alt motorHomicideNegligent operatingToEndanger]
def retainAllThree (sameAct involuntary motorHomicideNegligent operatingToEndanger : T) :=
  consensus (every [sameAct,involuntary,motorHomicideNegligent,operatingToEndanger]) n none

-- §13½. §24(1)(a) land and §8A(1),(2) vessel are not interchangeable.
-- BAC input: ten-thousandths of a percent (0.0800 percent = 800).
structure Condition where
  weightBAC : Option Nat
  liquor : T
  marijuana : T
  narcotic : T
  depressant : T
  stimulant : T
  inhaledToxicVapors : T
def impaired (c : Condition) := anyOf [atLeast c.weightBAC 800,c.liquor,c.marijuana,
  c.narcotic,c.depressant,c.stimulant,c.inhaledToxicVapors]
structure Road where
  operatingMotorVehicle : T
  way : T
  publicRight : T
  accessAsInvitees : T
  accessAsLicensees : T
def land24 (r : Road) (c : Condition) := every [r.operatingMotorVehicle,
  anyOf [r.way,r.publicRight,r.accessAsInvitees,r.accessAsLicensees],impaired c]
structure Injury where
  bodilyInjury : T
  substantialRiskDeath : T
  totalDisability : T
  lossOrSubstantialImpairment : T
  substantialPeriod : T
def serious8A (i : Injury) := every [i.bodilyInjury,anyOf [i.substantialRiskDeath,
  i.totalDisability,both i.lossOrSubstantialImpairment i.substantialPeriod]]
structure Water where
  operatedVessel : T
  watersMA : T
  operationCausedInjury : T
  bodily : Injury
  reckless : T
  negligent : T
  endangerment : T
  alsoMotorVehicleUnder13half : T
def boat2 (w : Water) (c : Condition) := every [w.operatedVessel,w.watersMA,impaired c,
  w.operationCausedInjury,serious8A w.bodily]
def boat1 (w : Water) (c : Condition) := every [boat2 w c,alt w.reckless w.negligent,w.endangerment]
def boat8A (w : Water) (c : Condition) := alt (boat1 w c) (boat2 w c)
def operationReading (motorRequired : Bool) (r : Road) (w : Water) (c : Condition) :=
  alt (land24 r c) (both (boat8A w c) (if motorRequired then w.alsoMotorVehicleUnder13half else y))
def sectionHalf (manslaughter contemporaneous : T) (r : Road) (w : Water) (c : Condition) :=
  every [manslaughter,contemporaneous,
    settled (operationReading true r w c) (operationReading false r w c)]

-- Monetary units in cents, positive whole months, life separately tagged.
inductive Place | absent | state | jail | house | life deriving DecidableEq
structure Sentence where
  place : Place
  months : Nat
  fine : Nat
def term (s : Sentence) (p : Place) (lo hi : Nat) :=
  both (money (s.place = p)) (inRange s.months lo hi)
def clean (s : Sentence) (test : T) := both test (money (s.fine = 0))
def fineOnly (s : Sentence) (cap : Nat) := both (term s .absent 0 0) (inRange s.fine 1 cap)
def stateOnly (s : Sentence) (months : Nat) := clean s (term s .state 1 months)
def penalty9 (s : Sentence) := alt (stateOnly s 120) (fineOnly s 500000)
def penalty10 (s : Sentence) :=
  alt (stateOnly s 60) (both (term s .jail 1 30) (inRange s.fine 1 100000))
def penalty11 (s : Sentence) := alt (stateOnly s 60) (fineOnly s 500000)
def penalty12 (s : Sentence) :=
  alt (fineOnly s 500000) (both (term s .house 1 3) (inRange s.fine 0 500000))
def normalSentence (s : Sentence) := alt (stateOnly s 240)
  (both (alt (term s .jail 1 30) (term s .house 1 30)) (inRange s.fine 1 100000))
def enhancedSentence (s : Sentence) :=
  clean s (alt (term s .life 0 0) (money (s.place = .state ∧ 0 < s.months ∧ s.months % 12 = 0)))
def corporateSentence (s : Sentence) := fineOnly s 25000000
def penaltyHalf (s : Sentence) := both (term s .state 60 240) (inRange s.fine 1 2500000)
def review13 (basis organization : T) (p : Predicate) (s : Sentence) :=
  both basis (consensus organization (consensus (explosive p) none (corporateSentence s))
      (consensus (explosive p) (enhancedSentence s) (normalSentence s)))
def reductionBar (newMonths : Nat) := money (newMonths < 60)
def earlyBar (served : Option Nat) := neg (atLeast served 60)
inductive Benefit | probation | parole | furlough | goodConductDeduction | suspension
def barred (b : Benefit) (served : Option Nat) := match b with
  | .suspension => y
  | _ => earlyBar served

structure Release where
  committedHere : T
  institutionalRecommendation : T
  countyAdministratorRecommendation : T
  officerCustody : T
  relativeFuneral : T
  criticallyIllRelativeVisit : T
  emergencyMedicalOrPsychiatric : T
  unavailableInside : T
  workReleaseEmployment : T
def temporaryMay (r : Release) := every [r.committedHere,
  alt r.institutionalRecommendation r.countyAdministratorRecommendation,r.officerCustody,
  anyOf [r.relativeFuneral,r.criticallyIllRelativeVisit,
    both r.emergencyMedicalOrPsychiatric r.unavailableInside,r.workReleaseEmployment]]

inductive Period | months (n : Nat) | lifetime deriving DecidableEq
def longEnough : Period → T
  | .lifetime => y
  | .months m => money (180 ≤ m)
def registrarMay (noticeOfConviction : T) (p : Period) := both noticeOfConviction (longEnough p)
def appeal (aggrieved registrarDecision filedInSuperiorCourt : T) :=
  every [aggrieved,registrarDecision,filedInSuperiorCourt]
def smaller (old replacement : Period) := match old,replacement with
  | .lifetime,.months _ => y
  | .months x,.months z => money (z < x)
  | _,_ => n
def courtMayReduce (appealValid abuseFound : T) (old replacement : Period) :=
  every [appealValid,abuseFound,smaller old replacement,longEnough replacement]
-- Separate consequences only when there is a distinct §8A conviction.
def vesselRevocation8A (convicted laterInDefendantFavor : T) (months : Nat) :=
  every [convicted,neg laterInDefendantFavor,money (months = 24)]
def mustRestore8A (revoked ultimateFavorableOutcome : T) := both revoked ultimateFavorableOutcome
def certificateHearingTimely (revoked applied : T) (daysAfter : Nat) :=
  every [revoked,applied,money (daysAfter ≤ 15)]

def duel : Duel := ⟨n,y,y,y,y,y,y,y,y,n,n⟩
def prior : Plea := ⟨y,y,y,n,y,y,n,y⟩
def fighter : Fight := ⟨y,y,n,n,n,n,n,y,y,y,y,y⟩
def display : Sport := ⟨y,y,n,y,n,n,y,n,n⟩
def clear : Issue := ⟨n,n⟩
def unresolvedDefense : Issue := ⟨y,none⟩
def remaining : Issue := ⟨y,n⟩
def base : Death := ⟨y,y,y,clear,y⟩
def passionExample : Passion := ⟨y,y,y,y,y⟩
def objectiveRisk : Risk := ⟨y,y,n,y⟩
def omission : Omission := ⟨n,y,y,y,y,y,y,n,y⟩
def struck : Battery := ⟨y,n,y,n,y⟩
def actor : Employee := ⟨y,base,objectiveRisk⟩
def onlyCause : Employee := ⟨y,base,{objectiveRisk with highLikelihoodSubstantialHarm := n}⟩
def onlyRisk : Employee := ⟨y,{base with butFor := n},objectiveRisk⟩
def cleanPredicate : Predicate := ⟨n,n,n,n,n,n,n⟩
def aggravated : Predicate := {cleanPredicate with s102B := y,duringViolation := y}
def threshold : Condition := ⟨some 800,n,n,n,n,n,n⟩
def driver : Road := ⟨y,n,n,y,n⟩
def ashore : Water := ⟨n,n,n,⟨n,n,n,n,n⟩,n,n,n,n⟩
def boating : Water := ⟨y,y,y,⟨y,y,n,n,n⟩,n,n,n,n⟩
def emergency : Release := ⟨y,n,y,y,n,n,y,y,n⟩
def inv := recklessVII base objectiveRisk
def vol := lesserVI base y remaining clear n
def regular := Sentence.mk .state 240 0
def oui := Sentence.mk .state 60 2500000

theorem effectiveCommutation : paroleRegime2d y y y n = n ∧
    paroleRegime2d y y y y = y ∧ paroleRegime2d y y none y = none := by decide
theorem deathLocation : murder3 duel = y ∧ murder3 {duel with deathInMA := n} = n ∧
    murder3 {duel with previousEngagementInMA := none} = none := by decide
theorem secondOnly :
    let f := {duel with fought := n,inflicted := n,wasSecond := y,presentAsSecondAtWound := y}
    accessory4 f = y ∧ murder3 f = n ∧ accessory4 {f with presentAsSecondAtWound := n} = n := by decide
theorem pleaAndVenue : venue34 (murder3 duel) y prior = n ∧
    venue34 y y {prior with pleaded := n} = y ∧ bar5 {prior with established := none} = none ∧
    bar5 {prior with sameCrime := n} = n ∧ bar5 {prior with acquitted := n,convicted := y} = y := by decide
theorem licenseBoundaries : currentLicense y n n n = n ∧ currentLicense y y y n = n ∧
    currentLicense y y n y = n ∧ currentLicense y y n n = y := by decide
theorem distinctExceptions :
    fight9 {fighter with except32through50 := y} = n ∧
    support10 {fighter with except32through50 := y} = n ∧
    travel11 {fighter with except32through50 := y} = y ∧
    sport12 {display with qualified50A := club50A y y y} = n := by decide
theorem supportPresence : support10 fighter = y ∧
    support10 {fighter with promoted := n,aidSecondOrSurgeon := y} = n ∧
    support10 {fighter with promoted := n,aidSecondOrSurgeon := y,present := y} = y ∧
    support10 {fighter with priorAppointmentOrArrangement := n} = n := by decide
theorem travelNexus : travel11 {fighter with agreementInMA := n} = n ∧
    travel11 {fighter with fightOutside := n} = n ∧
    travel11 {fighter with residentOrInhabitant := none} = none := by decide
theorem rewardScope : sport12 {display with contestantsPromised := n} = none ∧
    sport12 {display with publicEvent := n,privateEvent := y} = n ∧
    sport12 {display with publicEvent := n,privateEvent := y,engages := y} = y ∧
    sport12 {display with publicEvent := n,privateEvent := y,engages := y,contestantsPromised := n} = n := by decide
theorem differentSentences : penalty9 ⟨.state,61,0⟩ = y ∧ penalty11 ⟨.state,61,0⟩ = n ∧
    penalty10 ⟨.jail,30,0⟩ = n ∧ penalty10 ⟨.jail,30,100000⟩ = y ∧
    penalty10 ⟨.absent,0,100000⟩ = n ∧ penalty12 ⟨.house,3,500000⟩ = y := by decide
theorem chainRequired : recklessVII {base with butFor := n} objectiveRisk = n ∧
    recklessVII {base with naturalContinuousChain := n} objectiveRisk = n ∧
    recklessVII {base with died := none} objectiveRisk = none := by decide
theorem defenseIssueNotMissing : recklessVII {base with properDefense := remaining} objectiveRisk = n ∧
    recklessVII {base with properDefense := unresolvedDefense} objectiveRisk = none ∧
    recklessVII {base with properDefense := ⟨y,y⟩} objectiveRisk = y := by decide
theorem voluntaryBurden : vol = y ∧ lesserVI base y clear clear n = n ∧
    lesserVI base y unresolvedDefense clear n = none ∧ lesserVI base n remaining clear n = n ∧
    lesserVI {base with properDefense := remaining} y remaining clear n = n := by decide
theorem hotAndCold : provocation passionExample y = y ∧
    provocation {passionExample with beforeActualCooling := n} y = n ∧
    combat {passionExample with beforeOrdinaryPersonCooled := n} y y = n ∧
    combat passionExample y n = n ∧ combat passionExample y y = y := by decide
theorem forceAlone : excessive y n y = y ∧ excessive y y y = n ∧
    lesserVI {base with properDefense := ⟨y,y⟩} y clear clear (excessive y n y) = y := by decide
theorem independentCharge : directVI base y y clear = y ∧ directVI base y y remaining = n ∧
    directVI base y n clear = n ∧ lesserVI base y clear clear n = n := by decide
theorem objectiveOrSubjective : inv = y ∧
    recklessVII base {objectiveRisk with reasonablePersonWithSameKnowledgeAppreciates := n,consciouslyDisregardedGraveRisk := y} = y ∧
    recklessVII base {objectiveRisk with reasonablePersonWithSameKnowledgeAppreciates := n} = n ∧
    recklessVII base {objectiveRisk with highLikelihoodSubstantialHarm := n} = n := by decide
theorem dutyOmission : omissionVII base omission = y ∧
    omissionVII base {omission with resultingDutyRecognized := n} = n ∧
    omissionVII base {omission with existingLegalDuty := y,createdGraveDanger := n} = y ∧
    omissionVII base {omission with failureIntentional := n} = n ∧
    omissionVII base {omission with ableToTakeReasonableSteps := none} = none := by decide
theorem batteryNarrow : batteryVII base struck = y ∧ batteryVII base {struck with felony := y} = n ∧
    batteryVII base {struck with endangeredHumanLife := n} = n ∧
    batteryVII base {struck with reasonablyShouldKnow := n} = n ∧
    involuntaryVII inv n (batteryVII base {struck with felony := y}) = y := by decide
theorem noCollectiveFault : badPooling [onlyCause,onlyRisk] = y ∧
    attributed y [onlyCause,onlyRisk] = n ∧ attributed n [onlyCause,onlyRisk] = none ∧
    attributed n [onlyCause,onlyRisk,actor] = y := by decide
theorem corporateLimits : corporateSentence ⟨.absent,0,25000000⟩ = y ∧
    corporateSentence ⟨.absent,0,25000001⟩ = n ∧ corporateSentence regular = n ∧
    debar13 y y y y 120 = y ∧ debar13 y y y y 121 = n ∧ debar13 y n y y 120 = none := by decide
theorem ordinaryAlternatives : normalSentence regular = y ∧ normalSentence ⟨.state,241,0⟩ = n ∧
    normalSentence ⟨.jail,30,100000⟩ = y ∧ normalSentence ⟨.house,30,100000⟩ = y ∧
    normalSentence ⟨.absent,0,100000⟩ = n ∧ normalSentence ⟨.house,30,0⟩ = n := by decide
theorem predicateTiming : ordinary13 y n {aggravated with duringViolation := n} = y ∧
    aggravated13 y n {aggravated with duringViolation := n} = n ∧
    review13 y n aggravated ⟨.life,0,0⟩ = y ∧ review13 y n cleanPredicate ⟨.life,0,0⟩ = n ∧
    review13 y n {aggravated with duringViolation := none} ⟨.life,0,0⟩ = none := by decide
theorem longTerm : review13 y n aggravated ⟨.state,252,0⟩ = y ∧
    review13 y n cleanPredicate ⟨.state,252,0⟩ = n ∧
    review13 y y aggravated ⟨.absent,0,100000⟩ = none := by decide
theorem njugunaTest : duplicateReview y inv y y = y ∧ retainAllThree y inv y y = n ∧
    retainAllThree n inv y y = none ∧ duplicateReview n inv y y = n := by decide
theorem impairmentBoundary : impaired threshold = y ∧ impaired {threshold with weightBAC := some 799} = n ∧
    impaired {threshold with weightBAC := none,narcotic := y} = y ∧
    impaired {threshold with weightBAC := none} = none := by decide
theorem noPresumptionFromOUI :
    sectionHalf n y driver ashore threshold = n ∧ sectionHalf y n driver ashore threshold = n ∧
    sectionHalf none y driver ashore threshold = none ∧
    sectionHalf inv y {driver with accessAsInvitees := n} ashore threshold = n := by decide
theorem vesselInjuryOnly : boat1 boating threshold = n ∧ boat2 boating threshold = y ∧
    boat8A {boating with operationCausedInjury := n} threshold = n ∧
    serious8A ⟨y,n,n,y,n⟩ = n ∧ serious8A ⟨y,n,n,y,y⟩ = y := by decide
theorem vesselScope :
    let noCar := {driver with operatingMotorVehicle := n}
    operationReading true noCar boating threshold = n ∧
    operationReading false noCar boating threshold = y ∧
    sectionHalf inv y noCar boating threshold = none ∧
    sectionHalf inv y noCar {boating with alsoMotorVehicleUnder13half := y} threshold = y := by decide
theorem mandatoryBoth : penaltyHalf oui = y ∧ penaltyHalf {oui with months := 59} = n ∧
    penaltyHalf {oui with fine := 0} = n ∧ penaltyHalf {oui with months := 240} = y ∧
    penaltyHalf {oui with months := 241} = n ∧ penaltyHalf {oui with fine := 2500001} = n := by decide
theorem cannotMatchOrdinary (m f : Nat) :
    ¬ (penaltyHalf ⟨.state,m,f⟩ = y ∧ normalSentence ⟨.state,m,f⟩ = y) := by
  by_cases h : f = 0
  · subst f
    simp [penaltyHalf,term,inRange,money,y,n,both]
    split <;> simp_all
  · by_cases a : 1 ≤ m <;> by_cases b : m ≤ 240 <;>
      simp [normalSentence,stateOnly,term,clean,inRange,money,y,n,both,alt,h,a,b]
theorem restrictions : barred .furlough (some 59) = y ∧ barred .probation (some 60) = n ∧
    barred .goodConductDeduction none = none ∧ barred .suspension (some 61) = y ∧
    reductionBar 59 = y ∧ reductionBar 60 = n := by decide
theorem releaseException : temporaryMay emergency = y ∧ barred .furlough (some 1) = y ∧
    temporaryMay {emergency with unavailableInside := n} = n ∧
    temporaryMay {emergency with countyAdministratorRecommendation := n} = n ∧
    temporaryMay {emergency with officerCustody := n} = n := by decide
theorem registrarAndCourt : registrarMay y .lifetime = y ∧ registrarMay n .lifetime = n ∧
    courtMayReduce (appeal y y y) y .lifetime (.months 180) = y ∧
    courtMayReduce y y .lifetime (.months 179) = n ∧
    courtMayReduce y n .lifetime (.months 180) = n ∧
    courtMayReduce y y (.months 180) (.months 180) = n := by decide
theorem possibleReduction (m : Nat) :
    (∃ r : Nat, 180 ≤ r ∧ r < m) ↔ 181 ≤ m := by
  constructor
  · rintro ⟨r,hr,hm⟩; omega
  · intro h; exact ⟨180,by omega,by omega⟩
theorem differentLicenseEffects : vesselRevocation8A y n 24 = y ∧ registrarMay y (.months 24) = n ∧
    vesselRevocation8A y y 24 = n ∧ mustRestore8A y y = y ∧
    certificateHearingTimely y y 15 = y ∧ certificateHearingTimely y y 16 = n := by decide

def rows : List (Nat × T) :=
  [(1318,venue34 (murder3 duel) y {prior with convicted := n,acquitted := n}),
   (1319,both (fight9 fighter) (penalty9 ⟨.state,120,0⟩)),
   (1320,both (support10 fighter) (penalty10 ⟨.state,60,0⟩)),
   (1321,both (travel11 fighter) (penalty11 ⟨.state,60,0⟩)),
   (1322,both (sport12 display) (penalty12 ⟨.house,3,0⟩)),
   (1323,review13 inv n cleanPredicate regular),
   (1324,review13 vol n cleanPredicate regular),
   (1325,review13 inv n aggravated ⟨.life,0,0⟩),
   (1326,both (sectionHalf inv y driver ashore threshold) (penaltyHalf oui))]
def check : IO Unit := do
  for (i,a) in rows do
    unless a == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut k := 0
  for old in [0:242] do
    for target in [0:242] do
      unless (courtMayReduce y y (.months old) (.months target) == y) == (180 ≤ target && target < old) do
        throw (IO.userError "license boundary")
      k := k+1
  IO.println s!"PASS {k} pairs"
#eval check
end Manslaughter

#print axioms Manslaughter.effectiveCommutation
#print axioms Manslaughter.deathLocation
#print axioms Manslaughter.secondOnly
#print axioms Manslaughter.pleaAndVenue
#print axioms Manslaughter.licenseBoundaries
#print axioms Manslaughter.distinctExceptions
#print axioms Manslaughter.supportPresence
#print axioms Manslaughter.travelNexus
#print axioms Manslaughter.rewardScope
#print axioms Manslaughter.differentSentences
#print axioms Manslaughter.chainRequired
#print axioms Manslaughter.defenseIssueNotMissing
#print axioms Manslaughter.voluntaryBurden
#print axioms Manslaughter.hotAndCold
#print axioms Manslaughter.forceAlone
#print axioms Manslaughter.independentCharge
#print axioms Manslaughter.objectiveOrSubjective
#print axioms Manslaughter.dutyOmission
#print axioms Manslaughter.batteryNarrow
#print axioms Manslaughter.noCollectiveFault
#print axioms Manslaughter.corporateLimits
#print axioms Manslaughter.ordinaryAlternatives
#print axioms Manslaughter.predicateTiming
#print axioms Manslaughter.longTerm
#print axioms Manslaughter.njugunaTest
#print axioms Manslaughter.impairmentBoundary
#print axioms Manslaughter.noPresumptionFromOUI
#print axioms Manslaughter.vesselInjuryOnly
#print axioms Manslaughter.vesselScope
#print axioms Manslaughter.mandatoryBoth
#print axioms Manslaughter.cannotMatchOrdinary
#print axioms Manslaughter.restrictions
#print axioms Manslaughter.releaseException
#print axioms Manslaughter.registrarAndCourt
#print axioms Manslaughter.possibleReduction
#print axioms Manslaughter.differentLicenseEffects
