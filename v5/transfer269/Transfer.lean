import Std
namespace MATransfer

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

-- Legal classifications only. Dates mean the law applicable to the event.
def select (flag new old : T) :=
  match flag with
  | y => new
  | n => old
  | u => if new = old then new else u
def afterReform (ymd : Nat) := test (20241002 ≤ ymd)
def observe (a : Option Nat) (p : Nat → Bool) :=
  match a with
  | some v => test (p v)
  | none => u
inductive F where
| covered10A | additionalClass2024 | listedDealing | disposal | agencySubmission
| useOrPossess | licensedMaker | authorizedTrainingAgent | swornAuthorized
| dutyScope | directApproval | uses | statutory10C | crimePurpose
| felony | attemptedFelony | protectedCategory | wears
| firearm121 | historicalE | historicalF | historicalH | historicalI | historicalJ
| historicalK | historical11 | knowing | intentional | authorizedByLaw
| statutoryTransfer | single | series | withinTwelveCalendarMonths
| highCapacityFirearm | highCapacityDevice | completedTransfer | saleOfferOrStock | loan
| permit140 | permit10F | priorLikeOffense
| license131 | license131F | carry | vehicleControl | loaded | knowsLoaded | impaired
| intoState | criminalUsePurpose | unlawfulDistributionPurpose | prohibited121F
| prohibited131Old | section131LinkAccepted | causalLaterDeath
| breaks | enters | building | shipVesselVehicle | theftPurpose | distributionPurpose
| injuryInProcess | dwelling | retailer | wholesaler | manufacturer | ammunition121
| unlawfulAcquisitionIntent | unlawfullyObtainedByEntry | distributedSameUnlawfully
| control | possession | identifierImpaired | unserialized | knowsStatus
| legacyActOrParticipation | listedDirect | listedParticipation
| purchaseForValue | knowingReceipt | evidenceNoKnowledge | evidenceNoGuiltyKnowledge
deriving DecidableEq, BEq, Repr
structure Case where
  fact : F → T := fun _ => u
  modern : T := u
  quantity : Option Nat := none
  recipientYears : Option Nat := none
  bacThousandthsPercent : Option Nat := none
instance : CoeFun Case (fun _ => F → T) := ⟨Case.fact⟩
def exemptionA (x : Case) := x .licensedMaker ⋎ x .authorizedTrainingAgent ⋎
  (x .swornAuthorized ⋏ x .dutyScope ⋏ x .directApproval)
def sectionA (x : Case) :=
  (x .covered10A ⋎ (x.modern ⋏ x .additionalClass2024)) ⋏ neg (exemptionA x) ⋏
  (x .listedDealing ⋎ (x .disposal ⋏ neg (x .agencySubmission)) ⋎ x .useOrPossess)
def duringFelony (x : Case) := x .felony ⋎ x .attemptedFelony
def basisE (x : Case) :=
  select x.modern (x .firearm121) (x .historicalE) ⋏ x .statutoryTransfer ⋏
  neg (x .authorizedByLaw) ⋏ (x .knowing ⋎ x .intentional) ⋏
  (x .single ⋎ (x .series ⋏ x .withinTwelveCalendarMonths))
def small (q : Nat) := 1 ≤ q && q < 3
def middle (q : Nat) := 3 ≤ q && q < 10
def large (q : Nat) : Bool := 10 ≤ q
def objectF (x : Case) := select x.modern (x .highCapacityFirearm ⋎ x .highCapacityDevice) (x .historicalF)
def adultF (x : Case) := observe x.recipientYears (· ≥ 18) ⋏ objectF x ⋏
  (x .completedTransfer ⋎ x .saleOfferOrStock) ⋏ neg (x .permit140 ⋎ x .permit10F)
def minorF (x : Case) := observe x.recipientYears (· < 18) ⋏ objectF x ⋏
  (x .completedTransfer ⋎ x .loan) ⋏ neg (x .permit140)
def alcohol (x : Case) := x.modern ⋏ observe x.bacThousandthsPercent (· ≥ 80)
def licenseH (x : Case) := x .license131 ⋎ x .license131F
def conductH (x : Case) :=
  select x.modern (x .firearm121) (x .historicalH) ⋏ (x .carry ⋎ x .vehicleControl) ⋏ x .loaded
def jacksonH (x : Case) := conductH x ⋏ x .knowsLoaded ⋏ (x .impaired ⋎ alcohol x)
def instruction2022 (x : Case) := conductH x ⋏ x .impaired
def disputedPlacementH (x : Case) :=
  licenseH x ⋏ (alcohol x ⋎ (conductH x ⋏ x .knowsLoaded ⋏ x .impaired))
def incoming (x : Case) := x .intoState ⋏ select x.modern (x .firearm121) (x .historicalI)
def unlawfulI (x : Case) := incoming x ⋏ x .unlawfulDistributionPurpose ⋏
    select x.modern (x .prohibited121F) (x .prohibited131Old)
def entering (x : Case) := x .breaks ⋏ x .enters
def theftJ (x : Case) :=
  entering x ⋏ (x .building ⋎ x .shipVesselVehicle) ⋏ x .theftPurpose ⋏
    select x.modern (x .firearm121) (x .historicalJ)
def distributeJ (x : Case) := theftJ x ⋏ x .distributionPurpose ⋏
    select x.modern (select (x .section131LinkAccepted) (x .prohibited121F) u) (x .prohibited131Old)
def businessK (x : Case) := entering x ⋏ x .building ⋏ (x .retailer ⋎ x .wholesaler ⋎ x .manufacturer)
def itemK (x : Case) := select x.modern (x .firearm121 ⋎ x .ammunition121) (x .historicalK)
def object11 (x : Case) := select x.modern
    (x .firearm121 ⋏ (x .identifierImpaired ⋎ x .unserialized))
    (x .historical11 ⋏ x .identifierImpaired)
def custody11 (x : Case) := x .possession ⋎ x .control
def text11B (x : Case) := duringFelony x ⋏ object11 x ⋏ custody11 x
def instruction11B (x : Case) := text11B x ⋏ x .knowsStatus
def proofTrigger (x : Case) := object11 x ⋏ custody11 x
def contestedInference (x : Case) :=
  proofTrigger x ⋏ (x .evidenceNoKnowledge ⋎ x .evidenceNoGuiltyKnowledge)
def modern11C (x : Case) :=
  x .knowsStatus ⋏ (((x .listedDirect ⋎ x .listedParticipation) ⋏ x .knowing) ⋎
    x .purchaseForValue ⋎ x .knowingReceipt)
def old11C (x : Case) := x .legacyActOrParticipation ⋎ (x .knowingReceipt ⋏ x .knowsStatus)
def instruction11C (x : Case) (d : Bool) := object11 x ⋏
  (if d then (x .listedDirect ⋎ x .listedParticipation) ⋏ x .knowing
   else x .purchaseForValue ⋎ x .knowingReceipt) ⋏ x .knowsStatus
def applies (x : Case) : Nat → T
| 1956 => sectionA x
| 1957 => x .uses ⋏ x .statutory10C ⋏ x .crimePurpose
| 1958 => duringFelony x ⋏ (x .uses ⋎ x .wears) ⋏ x .protectedCategory
| 1959 => basisE x ⋏ observe x.quantity small
| 1960 => basisE x ⋏ observe x.quantity middle
| 1961 => basisE x ⋏ observe x.quantity large
| 1962 => adultF x ⋏ neg (x .priorLikeOffense)
| 1963 => adultF x ⋏ x .priorLikeOffense
| 1964 => minorF x
| 1965 => licenseH x ⋏ jacksonH x
| 1966 => incoming x ⋏ x .criminalUsePurpose
| 1967 => unlawfulI x
| 1968 => unlawfulI x ⋏ x .causalLaterDeath
| 1969 | 1970 => theftJ x
| 1971 | 1972 => distributeJ x
| 1973 | 1974 => theftJ x ⋏ x .injuryInProcess
| 1975 => businessK x
| 1976 => businessK x ⋏ itemK x ⋏ x .unlawfulAcquisitionIntent
| 1977 => businessK x ⋏ itemK x ⋏ x .unlawfullyObtainedByEntry ⋏ x .distributedSameUnlawfully
| 1978 => instruction11B x
| 1979 => object11 x ⋏ select x.modern (modern11C x) (old11C x)
| _ => u
def gridFactor (x : Case) : Nat → T
| 1969 | 1971 | 1973 => neg (x .dwelling)
| 1970 | 1972 | 1974 => x .dwelling
| _ => y
def catalog (x : Case) (i : Nat) := applies x i ⋏ gridFactor x i
end MATransfer
