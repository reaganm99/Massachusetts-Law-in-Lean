import Std
namespace MAConduct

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

-- Abstract findings only. For expressive incidents, identify the independent
-- non-expressive conduct, if any, rather than inferring it from the words.
inductive F where
| willful | interruption | disturbance | lawfulAssembly | historicalSchool
| schoolStudent | schoolBuilding | grounds | relatedEvent | pendingReform
| alcoholic | publicSchoolBuilding | schoolUse | publicControl | medicinal
| givesOrDelivers | sellsOrPossesses | committeeAuthorization | usePermission
| afterHours | publicOrganization | nonprofit | license138
| publicLibrary | connectedReadingRoom | assembled | openToPublic
| funeralAssembly | procession | serviceInProgress | listedBuilding | military | burial
| picketing | loitering | restrictionUpheld | protectedBasis
| conveyance | disorderlyTransit | annoysOrDisturbsTravelers | listedLanguage
| listedBehavior | mbtaFacility | smoking | flameOrListedArticle | tobacco270
| inStreet | atNight | attemptedSolicitation | habitual | purposeOnly | selectiveShowing
| knowing | explicitOrImplicit | contraryStandards | realDispleasure
| fightingOrThreatening | violentOrTumultuous | hazardous | physicallyOffensive | legitimate
| directed | aware | reasonableOffenseAndDisorder | pureSpeech | threatExpression
| intentFear | awareOfThreatRisk | consciouslyDisregardsThreatRisk | fightingWords | oppositeSex
| classifiedAct | publicSolicitation | statutoryContact | personalPurpose | offendPurpose
| visibilityIntent | recklessVisibility | privacySought | reasonablePrecautions
| keepsHouse | noisy | disorderlyHouse | classifiedExposure | toOther | intentional
| actuallyOffended | actualAlarm | likelyPublicEffect | publicPurpose | recklessPublicRisk
| unreasonableDisruption | actualDisturbance | subsequent
| statutoryService | agreedService | offeredService | inReturnForFee
| paid | agreedPayment | offeredPayment | paymentObject | targetIntent
| aidForCompensation | receivedPayment | agreedThirdPartyPayment | otherTargetIntent
| conductCompleted
deriving Repr, BEq, DecidableEq
structure Case where
  fact : F → T := fun _ => u
  distanceInches : Option Nat := none
  targetAge : Option Nat := none
  priorInYear : Option Nat := none
  priorProved : Option Nat := none
instance : CoeFun Case (fun _ => F → T) := ⟨Case.fact⟩
def school (x : Case) := x .schoolStudent ⋏ (x .schoolBuilding ⋎ x .grounds ⋎ x .relatedEvent)
def assembly (x : Case) := x .willful ⋏ x .lawfulAssembly ⋏ (x .interruption ⋎ x .disturbance)
def permitted40A (x : Case) (strict : Bool) :=
  x .committeeAuthorization ⋏ x .usePermission ⋏ x .afterHours ⋏ x .publicSchoolBuilding ⋏
   ((x .publicOrganization ⋏ (if strict then x .license138 else y)) ⋎ (x .nonprofit ⋏ x .license138))
def alcohol (x : Case) (strict : Bool) :=
  x .alcoholic ⋏ neg (x .medicinal) ⋏ (x .publicSchoolBuilding ⋎ (x .schoolUse ⋏ x .publicControl)) ⋏
  (x .givesOrDelivers ⋎ (x .sellsOrPossesses ⋏ neg (permitted40A x strict)))
def library (x : Case) := x .willful ⋏ x .disturbance ⋏ x .assembled ⋏
  x .openToPublic ⋏ (x .publicLibrary ⋎ x .connectedReadingRoom)
def procession (x : Case) (wide : Bool) :=
  (x .funeralAssembly ⋎ x .procession) ⋏ ((x .willful ⋏ x .interruption) ⋎
     (x .disturbance ⋏ (if wide then x .willful else y)))
def radius (x : Case) (inclusive : Bool) :=
  testNum x.distanceInches (fun d => d < 6000 || (inclusive && d == 6000))
def funeral (x : Case) (special inclusive : Bool) :=
  x .serviceInProgress ⋏ radius x inclusive ⋏ (x .picketing ⋎ x .loitering ⋎ x .disturbance) ⋏
   (if special then x .military ⋏ x .willful ⋏ (x .listedBuilding ⋎ x .burial) else x .listedBuilding)
def transit (x : Case) := x .conveyance ⋏ (x .disorderlyTransit ⋎
    (x .annoysOrDisturbsTravelers ⋏ (x .listedLanguage ⋎ x .listedBehavior)))
def smoking (x : Case) := (x .conveyance ⋎ x .mbtaFacility) ⋏
    (x .smoking ⋎ x .flameOrListedArticle ⋎ x .tobacco270)
def night (x : Case) := x .inStreet ⋏ x .atNight ⋏ x .attemptedSolicitation
def street (x : Case) (requireHabit : Bool) :=
  x .inStreet ⋏ x .attemptedSolicitation ⋏ (if requireHabit then x .habitual else y)
def oldForm (x : Case) (nightOnly : Bool) :=
  x .inStreet ⋏ x .purposeOnly ⋏ x .habitual ⋏ (if nightOnly then x .atNight else y)
def trueThreat (x : Case) := x .threatExpression ⋏
  (x .intentFear ⋎ x .awareOfThreatRisk ⋎ x .consciouslyDisregardsThreatRisk)
def disorder (x : Case) := x .fightingOrThreatening ⋎ x .violentOrTumultuous ⋎
    ((x .hazardous ⋎ x .physicallyOffensive) ⋏ neg (x .legitimate))
def accost (x : Case) := x .knowing ⋏ x .explicitOrImplicit ⋏ x .contraryStandards ⋏
  x .realDispleasure ⋏ disorder x ⋏ x .directed ⋏ x .aware ⋏ x .reasonableOffenseAndDisorder ⋏
  (neg (x .pureSpeech) ⋎ trueThreat x ⋎ x .fightingWords)
def accostAt (x : Case) (date : Nat) := accost x ⋏ (test (date ≥ 20150324) ⋎ x .oppositeSex)
def lewd (x : Case) := (x .classifiedAct ⋎ x .publicSolicitation) ⋏ x .statutoryContact ⋏
   (x .personalPurpose ⋎ x .offendPurpose) ⋏ (x .visibilityIntent ⋎ x .recklessVisibility) ⋏
   neg (x .privacySought ⋏ x .reasonablePrecautions)
def house (x : Case) := x .knowing ⋏ x .keepsHouse ⋏ x .noisy ⋏ x .disorderlyHouse
def exposure (x : Case) := x .classifiedExposure ⋏ x .intentional ⋏ x .toOther ⋏ x .actuallyOffended
def publicDisorder (x : Case) := disorder x ⋏ x .likelyPublicEffect ⋏
    (x .publicPurpose ⋎ x .recklessPublicRisk) ⋏ neg (x .protectedBasis)
def peace (x : Case) := x .unreasonableDisruption ⋏ x .intentional ⋏
    x .actualDisturbance ⋏ neg (x .protectedBasis)
def provider (x : Case) := (x .statutoryService ⋎ x .agreedService ⋎ x .offeredService) ⋏ x .inReturnForFee
def payment (x : Case) := x .paid ⋎ x .agreedPayment ⋎ x .offeredPayment
def c53 (x : Case) := testNum x.targetAge (· < 18) ⋏
    ((payment x ⋏ x .targetIntent) ⋎ (x .aidForCompensation ⋏ x .otherTargetIntent ⋏
       (x .receivedPayment ⋎ x .agreedPayment ⋎ x .agreedThirdPartyPayment)))
-- Historical/complaint-form branch only. Imported penalties in §§42,43
-- reflect the form's same-offense count, not a separate current enhancement.
def legacy : Nat → Bool
| 2096 | 2100 | 2104 => true
| _ => false
def oldBase (x : Case) : Nat → T
| 2096 => assembly x ⋎ (x .historicalSchool ⋏ x .willful ⋏ (x .interruption ⋎ x .disturbance))
| 2100 => procession x false
| 2104 => transit x
| _ => n
def legacyRepeat (x : Case) (i : Nat) := oldBase x i ⋏ testNum x.priorInYear (· ≥ 2)
def applies (x : Case) : Nat → T
| 2095 => assembly x
| 2096 | 2100 | 2104 => n
| 2097 => alcohol x false
| 2098 => library x
| 2099 => procession x false
| 2101 => funeral x false true
| 2102 => funeral x true true
| 2103 => transit x
| 2105 => smoking x
| 2106 => night x
| 2107 => street x true
| 2108 => accost x
| 2109 => lewd x
| 2110 => house x
| 2111 => exposure x
| 2112 => publicDisorder x ⋏ x .subsequent
| 2113 => peace x ⋏ x .subsequent
| 2114 => provider x
| 2115 => payment x ⋏ x .paymentObject
| 2116 => c53 x
| _ => u
def ordinary : Nat → Nat
| 2096 => 2095
| 2100 => 2099
| 2104 => 2103
| i => i
def currentBase (x : Case) (i : Nat) := applies x (ordinary i)
def speechGate (x : Case) : Nat → T
| 2101 | 2102 => neg (x .protectedBasis) ⋏
    (neg (x .picketing ⋎ x .loitering) ⋎ x .restrictionUpheld)
| 2095 | 2098 | 2099 | 2103 | 2108 | 2109 => neg (x .protectedBasis)
| _ => y
def screened (x : Case) (i : Nat) := applies x i ⋏ speechGate x i ⋏
    (if i = 2106 then neg (x .selectiveShowing) else y)
end MAConduct
