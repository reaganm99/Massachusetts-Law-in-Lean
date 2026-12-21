import Std
/- Massachusetts c.266 §§34,37,75. Independent model of stipulated transactions.
 c.266 §§30,33,33A, c.274 §6 Fourth, c.93 §40A are partial dependencies.
 A positive local test is neither a verdict nor a sentencing recommendation.
 All values are integer cents. All day counts have been legally determined externally. -/
namespace MALarceny
abbrev T := Option Bool
def yes : T := some true
def no : T := some false
def both : T → T → T
 | some false,_ | _,some false => no
 | some true,some true => yes
 | _,_ => none
def either : T → T → T
 | some true,_ | _,some true => yes
 | some false,some false => no
 | _,_ => none
def neg (f : T) := f.map Bool.not
def every (xs : List T) := xs.foldr both yes
def anyOf (xs : List T) := xs.foldr either no

-- §34 references the BENEFITS in §§33 and 33A. A person inducing another
-- to surrender one of them has a distinct test from the recipient offense.
inductive Provider where
 | bank | trust | bankingInstitution | mortgageLender255E | habitualRetailCreditSeller | other
 deriving DecidableEq, Repr
inductive Benefit where
 | instrument (billOrNote makeAcceptOrEndorse : T)
 | security (collateralOrOther releaseOrSubstitute : T)
 | extension (timeToPayObligation : T)
 | contract (written releaseOrAlterObligation : T)
 | credit (provider : Provider)
 | computing (useOfCoveredSystem accessOrCopyData offeredToOthers monetaryConsideration : T)
 | other
 deriving Repr
def eligibleBenefit : Benefit → T
 | .instrument a b | .security a b | .contract a b => both a b
 | .extension f => f
 | .credit provider => some (decide (provider ≠ .other))
 | .computing u a offer money => every [either u a,offer,money]
 | .other => no
structure Deception where
 falseFact : T
 knownOrBelievedFalse : T
 intendedReliance : T
 actualReliance : T
 causalParting : T
 intentToDefraud : T
 propertyAnyKind : T
 benefits : List Benefit
 deriving Repr
def induced (d : Deception) :=
 every [d.falseFact,d.knownOrBelievedFalse,d.intendedReliance,d.actualReliance,d.causalParting]
def section34 (d : Deception) :=
 every [d.intentToDefraud,induced d,either d.propertyAnyKind (anyOf (d.benefits.map eligibleBenefit))]
-- Separate checks for acquisition. The civil or criminal consequences of the
-- credit transaction are not inferred merely from eligibility under §34.
def credit33 (provider : Provider) (intent falseWritten financialConditionOrAbility obtained : T) :=
 every [eligibleBenefit (.credit provider),intent,falseWritten,financialConditionOrAbility,obtained]
def computing33A (service : Benefit) (intent got attempted helped coveredMeans : T) :=
 match service with
 | .computing .. => every [intent,eligibleBenefit service,anyOf [got,attempted,helped],coveredMeans]
 | _ => no

-- §75. Parameterize where the trailing cards/instruments qualification attaches.
inductive Attachment where | residualOnly | allMeans deriving Repr, DecidableEq
structure Trick where
 game : T
 device : T
 sleight : T
 feignedFortune : T
 trickOrOther : T
 cardsOrImplementsOrInstruments : T
 fraud : T
 propertyFromAnotherByThisMeans : T
 deriving Repr
def section75 (t : Trick) (a : Attachment) :=
 let listed := anyOf [t.game,t.device,t.sleight,t.feignedFortune]
 let used := match a with
  | .residualOnly => either listed (both t.trickOrOther t.cardsOrImplementsOrInstruments)
  | .allMeans => both (either listed t.trickOrOther) t.cardsOrImplementsOrInstruments
 every [used,t.fraud,t.propertyFromAnotherByThisMeans]
def agreed75 (t : Trick) :=
 let x := section75 t .residualOnly
 if x == section75 t .allMeans then x else none

-- Instruments and actions shared across §37 and §40A.
inductive Kind where | check | draft | order | other deriving Repr, DecidableEq
structure Act where
 kind : Option Kind
 forMoney : T
 bankOrDepositary : T
 made : T
 drew : T
 uttered : T
 delivered : T
 deriving Repr
def covered (a : Act) :=
 every [a.kind.map (fun k => decide (k ≠ .other)),a.forMoney,a.bankOrDepositary,
        anyOf [a.made,a.drew,a.uttered,a.delivered]]

-- At the time of the act, not inferred from a later refusal. For combined funding,
-- the second sufficiency input is evaluated for the uncovered balance.
structure Merits where
 sufficientFunds : T
 paymentArrangementOrUnderstanding : T
 creditCoversShortfall : T
 knewOfInsufficiency : T
 intentToDefraud : T
 gotMoneyByAct : T
 gotPropertyByAct : T
 gotServicesByAct : T
 deriving Repr
def insufficient (m : Merits) :=
 neg (either m.sufficientFunds (both m.paymentArrangementOrUnderstanding m.creditCoversShortfall))
def obtained (m : Merits) := anyOf [m.gotMoneyByAct,m.gotPropertyByAct,m.gotServicesByAct]
def conduct37 (a : Act) (m : Merits) :=
 every [covered a,insufficient m,m.knewOfInsufficiency,m.intentToDefraud]
def completed37 (a : Act) (m : Merits) := both (conduct37 a m) (obtained m)
def attemptOnly37 (a : Act) (m : Merits) := both (conduct37 a m) (neg (obtained m))

-- Observations about the first point at which all required payment was made.
-- Each timeline has its own legally confirmed anchor. Pending is not nonpayment.
inductive Payment where
 | settled (elapsedDays : Nat)
 | notSettledThroughEndOfDay (day : Nat)
 | unknown
 deriving Repr
def missed (limit : Nat) : Payment → T
 | .settled n => some (decide (limit < n))
 | .notSettledThroughEndOfDay n => if limit ≤ n then yes else none
 | .unknown => none
structure Receipt where
 elapsed : Nat
 correctParties : T
 principalPaid : Nat
 costsPaid : Nat
 protestPaid : Nat
 deriving Repr
def fullyPaid (principal costs protest : Nat) (r : Receipt) :=
 every [r.correctParties,some (decide (principal ≤ r.principalPaid)),
        some (decide (costs ≤ r.costsPaid)),some (decide (protest ≤ r.protestPaid))]
-- A single partial payment does not establish failure to cure by the end of day 2.
def documentedPayment (principal costs protest : Nat) (r : Receipt) :=
 if fullyPaid principal costs protest r == yes then Payment.settled r.elapsed else .unknown
structure Evidence where
 againstMakerOrDrawer : T
 presentedToDrawee : T
 refusedByDrawee : T
 noticeOfDishonorReceived : T
 totalToHolderIncludingCostsAndProtest : Payment
 deriving Repr
-- Deliberately conservative on missing receipt or a window not yet elapsed.
def asPrinted (a : Act) (e : Evidence) :=
 every [covered a,e.againstMakerOrDrawer,e.presentedToDrawee,e.refusedByDrawee,
        e.noticeOfDishonorReceived,missed 2 e.totalToHolderIncludingCostsAndProtest]
inductive RuleSet where | printedOnly | littlesApplies | undetermined deriving Repr, DecidableEq
def statutoryShortcut (law : RuleSet) (a : Act) (e : Evidence) : T :=
 match law with
 | .printedOnly => asPrinted a e
 | .littlesApplies => no
 | .undetermined => both none (asPrinted a e)

-- Teaching countermodel. No reverse burden of persuasion is encoded.
inductive EvidenceStatus where
 | unavailable | unresolved | textOnlyUncontested | textOnlyContested
 deriving Repr, DecidableEq
def contest (law : RuleSet) (a : Act) (e : Evidence) (contraryEvidence : T) : EvidenceStatus :=
 match statutoryShortcut law a e, contraryEvidence with
 | some false, _ => .unavailable
 | some true,some true => .textOnlyContested
 | some true,some false => .textOnlyUncontested
 | _,_ => .unresolved
-- A possible evidentiary use is a question for the fact-finder. Relevance and
-- admissibility must be established independently, with no automatic sufficiency.
def ordinaryEvidence (e : Evidence) (relevant admissible : T) :=
 every [e.refusedByDrawee,e.noticeOfDishonorReceived,
        missed 2 e.totalToHolderIncludingCostsAndProtest,relevant,admissible]
-- There is deliberately NO mapping from textOnlyUncontested to guilt.
-- Independent evidence is weighed outside this model.
def assess37 (a : Act) (m : Merits) (e : Evidence) (contrary : T) :=
 (completed37 a m,attemptOnly37 a m,contest .littlesApplies a e contrary)

-- Separate civil liability. The §40A demand is not the §37 notice.
structure Demand where
 writtenByPayee : T
 deliveredByRegularMail : T
 deliveredByCertifiedMail : T
 returnReceiptRequested : T
 prescribedFormComplete : T
 english : T
 spanish : T
 smallestTypePoints : Option Nat
 deriving Repr
def validDemand (d : Demand) :=
 every [d.writtenByPayee,d.deliveredByRegularMail,d.deliveredByCertifiedMail,
        d.returnReceiptRequested,d.prescribedFormComplete,d.english,d.spanish,
        d.smallestTypePoints.map fun n => decide (10 ≤ n)]
structure Civil where
 refusedBecauseNoAccount : T
 refusedBecauseInsufficientDeposit : T
 demand : Demand
 statutoryClockAnchored : T
 faceAmountPaidAfterDemand : Payment
 deriving Repr
def liable40A (a : Act) (c : Civil) :=
 every [covered a,either c.refusedBecauseNoAccount c.refusedBecauseInsufficientDeposit,
        validDemand c.demand,c.statutoryClockAnchored,missed 30 c.faceAmountPaidAfterDemand]
def award40A (a : Act) (c : Civil) (face courtAdditional : Nat) : Option Nat :=
 if liable40A a c == yes && decide (10000 ≤ courtAdditional ∧ courtAdditional ≤ 50000)
 then some (face+courtAdditional) else none

-- Ordinary §30(1) penalty path only, for completed conduct and an independently
-- established legal bridge. No assumption of statutory incorporation by number.
inductive Source where | falsePretence | byCheck | byTrick deriving Repr, DecidableEq
inductive Tier where | lower | upper deriving Repr, DecidableEq
structure Referral where
 legalLink : T
 ordinaryPath : T
 noApplicableExclusion : T
 value : Option Nat
 statutoryFirearm : T
 deriving Repr
def tier30 (r : Referral) : Option Tier :=
 (either r.statutoryFirearm (r.value.map fun n => decide (120000 < n))).map
   (fun b => if b then .upper else .lower)
def route (result : T) (r : Referral) : Option Tier :=
 if every [result,r.legalLink,r.ordinaryPath,r.noApplicableExclusion] == yes then tier30 r else none
def route34 (d : Deception) (r : Referral) := route (section34 d) r
def route37 (a : Act) (m : Merits) (r : Referral) := route (completed37 a m) r
-- The §75 like-value comparison is offered only for confirmed ordinary,
-- non-firearm facts. Special-property cases need an independent interpretation.
def route75 (t : Trick) (r : Referral) := route (both (agreed75 t) (neg r.statutoryFirearm)) r
inductive Sanction where
 | jail (months : Nat) | state (months : Nat) | fine (cents : Nat)
 | fineAndJail (cents months : Nat)
 deriving Repr,DecidableEq
def penalty30 (tier : Tier) : List Sanction :=
 match tier with
 | .lower => [.jail 12,.fine 150000]
 | .upper => [.state 60,.fineAndJail 2500000 24]
-- §274:6 Fourth is conditional on the attempt falling under the specified larceny.
-- No numeric fine ceiling is read into the clause.
structure AttemptOptions where
 jailOrCorrectionMaxMonths : Nat
 canFineAlone : Bool
 canCombine : Bool
 deriving Repr,DecidableEq
def attemptOptions (a : Act) (m : Merits) (coveredByFourth : T) :=
 if both (attemptOnly37 a m) coveredByFourth == yes
 then some (AttemptOptions.mk 30 true true) else none

-- Literal catalogue audit, deliberately not sentencing law.
-- "to" can include or exclude the right endpoint. Both readings are tested.
def labelMatch (s : Source) (level value : Nat) (closedTo : Bool) : Bool :=
 match level with
 | 2 => decide (value < 120000)
 | 3 => decide (120000 < value ∧ value < 1000000)
 | 4 => decide (1000000 ≤ value) && (if closedTo then decide (value ≤ 5000000) else decide (value < 5000000))
 | 5 => if s = .byTrick then decide (5000000 < value) else decide (5000000 ≤ value)
 | _ => false
def labels (s : Source) (value : Nat) (closedTo : Bool) :=
 [2,3,4,5].filter (fun l => labelMatch s l value closedTo)
def rowNumber (s : Source) (l : Nat) :=
 (match s with | .falsePretence => 1609 | .byCheck => 1615 | .byTrick => 1710) + (l-2)
def matchedRows (s : Source) (value : Nat) (closedTo : Bool) :=
 (labels s value closedTo).map (rowNumber s)
end MALarceny
