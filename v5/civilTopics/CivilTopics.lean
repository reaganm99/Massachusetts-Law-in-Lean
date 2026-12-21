import Std


namespace CivilTopics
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

-- Where amounts occur they are in like units of account.
def above (a : Option Nat) (k : Nat) := atLeast a (k+1)
def money (p : Prop) [Decidable p] : T := some (decide p)
def consensus (flag yes no : T) : T :=
  if yes == no then yes else match flag with | some true => yes | some false => no | none => none

def interval (x a b : Nat) := money (a ≤ x ∧ x ≤ b)
def agree (x z : T) := if x == z then x else none





-- Calendar dates are comparable keys. Callers supply lawful anniversaries, not multiples of days.
def byDate (a b : Option Nat) : T := do
  let x ← a
  let z ← b
  return decide (x ≤ z)
def same {α : Type} [DecidableEq α] (a b : α) := money (a = b)


-- 150C §14. Hearing and service requirements are distinct.
def notice14 (superiorApplication otherRule motionForm initial agreedDifferent summons : T)
    (noticeDays : Option Nat) :=
  (every [superiorApplication,neg otherRule,motionForm,atLeast noticeDays 14],
   every [superiorApplication,initial,neg agreedDifferent,neg summons])
-- 151A §40. Count from mailing, not receipt.
def review40 (claimant interested boardApplication : T) (mailed filed : Nat) :=
  every [alt claimant interested,boardApplication,money (mailed ≤ filed ∧ filed ≤ mailed+30)]
-- 153 §5. Other damages are outside this ceiling.
def aboveCap (sectionOne employeeInjury deathDamages : T) (cents : Nat) :=
  every [sectionOne,employeeInjury,neg deathDamages,money (400000 < cents)]
-- 155 §12. Each pair is outstanding voting stock, affirmative votes.
def classes (votes : List (Nat × Nat)) : Bool :=
  !votes.isEmpty && votes.all (fun (total,v) => decide (v ≤ total ∧ total < 2*v))
def hospital (votes : List (Nat × Nat)) (freeBeds inMA forEmployees annual : T) (cents : Nat) :=
  every [some (classes votes),freeBeds,inMA,forEmployees,
    consensus annual (money (cents ≤ 50000)) (money (cents ≤ 500000))]
-- 156 §7. Separate a missing stipulation from an unknown term.
def duration (covered realEstate chapter61Forest stated : T) (years : Option Nat) :=
  let applies := every [covered,realEstate,neg chapter61Forest]
  (applies,both applies (alt (neg stated) (above years 50)))
-- 156B §38A.
def filing38A (change clerk assistant perjury deliveredToSecretary : T) :=
  (change,every [change,alt clerk assistant,perjury,deliveredToSecretary])
-- 157A §§2,4. Denominator of members, not those present.
def member (natural admitted ownsMembershipShare : T) := every [natural,admitted,ownsMembershipShare]
def twoThirds (eligible yes : Nat) := money (0 < eligible ∧ yes ≤ eligible ∧ 2*eligible ≤ 3*yes)
def revokeElection (elected amendmentFiled72 : T) (members yes : Nat) :=
  every [elected,amendmentFiled72,twoThirds members yes]
-- 157B §7, 159A §14.
def nameTest (cooperative complies156B containsWord : T) := every [cooperative,complies156B,containsWord]
def exemptTransport (chapter163 trolleyMotor trackless : T) := both chapter163 (alt trolleyMotor trackless)
-- 159C §10. None for the undisclosed deadline, distinct from no qualifying action.
def timely10 (filed knewOrShouldPlus3 : Nat) (sameViolationStateProceeding : T)
    (terminationPlus3 : Option Nat) :=
  alt (money (filed ≤ knewOrShouldPlus3)) (both sameViolationStateProceeding (byDate (some filed) terminationPlus3))
-- 160 §28. 'equal to' tested literally and as a floor.
def railBar (threeFoot : T) (paid costWithEquipment : Nat) :=
  (both threeFoot (money (2*paid ≠ costWithEquipment)),both threeFoot (money (2*paid < costWithEquipment)))
-- 161A §50. Test one covered employee or retiree.
def searchable (authorityOrSuccessor covered annualMonthlyContributions searchableFormat aggregate
    compliesPublicLaw identityPosition annualSalary monthlyPension annualPension age years : T) :=
  every [authorityOrSuccessor,covered,annualMonthlyContributions,searchableFormat,aggregate,
    compliesPublicLaw,identityPosition,annualSalary,monthlyPension,annualPension,age,years]
-- 163 §9. Loss applies to the identified portion only.
def lapse (permit6 afterHearing extensionGranted : T) (original extended observed : Nat)
    (inOperationByOriginal inOperationByExtension : T) :=
  let expiry := fun endDate operating => both (money (endDate < observed)) (neg operating)
  both permit6 (consensus (both afterHearing extensionGranted)
    (expiry extended inOperationByExtension) (expiry original inOperationByOriginal))
-- 164B §4
def steam (system company164 detailedInspection maintenance filedWithDepartment everyTwoYears : T) :=
  let exempt := every [system,neg company164,detailedInspection,maintenance,filedWithDepartment,everyTwoYears]
  (exempt,exempt)
-- 166 §22N. Full dates are supplied as keys, below is month arithmetic only.
def nextJanuaryYear (yr mo : Nat) := yr + (mo-1+9)/12 + 1
def startYear (fromC fromD : T) (yr mo : Nat) : Option Nat :=
  if both (alt fromC fromD) (interval mo 1 12) == y then some (nextJanuaryYear yr mo) else none
-- 167 §20: per applicable three-year period.
def savingsCheck (bank verified extent manner commissionerRules : T) :=
  (bank,every [bank,verified,extent,manner,commissionerRules])
-- 167I §11 and 170 §3.
def federalBank (mutualOrStock dulyCalled mailEach mailCommissioner federalTransaction federalCompliance : T)
    (noticeDays total yes : Nat) :=
  every [mutualOrStock,dulyCalled,mailEach,mailCommissioner,federalTransaction,federalCompliance,
    money (60 ≤ noticeDays),twoThirds total yes]
def rename (formedUnder2 called executive clerk perjury recitesChangeAndAdoption delivered : T)
    (presentVoting yes days : Nat) :=
  let authorized := every [formedUnder2,called,twoThirds presentVoting yes]
  (authorized,every [authorized,executive,clerk,perjury,recitesChangeAndAdoption,delivered,money (days ≤ 60)])
-- 171 §43. The institution can elect whether to invoke the notice period.
def withdrawal (shareholderOrDepositor invoked shares : T) (days : Nat) :=
  every [shareholderOrDepositor,invoked,consensus shares (money (days < 90)) (money (days < 60))]
-- 174B §6, 175F §9.
def security (licensed filedBond treasurerEvidenceSatisfactory : T) (amount : Nat) :=
  both licensed (alt (both filedBond (money (amount = 10000000))) treasurerEvidenceSatisfactory)
def amendment (trustee trustInstrument originalApplication3 noticeCommissioner : T) (days : Nat) :=
  let required := both trustee (alt trustInstrument originalApplication3)
  (required,every [required,noticeCommissioner,money (days ≤ 30)])
-- 176D §10. Number of distinct proven violations fixed externally.
def enforcement (order7 final inForce commissionerOrders : T) (count proposedCents : Nat) :=
  let applies := every [order7,final,inForce,money (0 < count)]
  (applies,both applies (money (proposedCents ≤ 1000000*count)),both applies commissionerOrders)
-- 176E §8A.
def equipment (dentalCorporation electronicData fullyAmortized : T) (costCents years : Nat) :=
  every [dentalCorporation,electronicData,fullyAmortized,money (10000000 ≤ costCents ∧ years ≤ 10)]
-- 176J §5.
inductive Basis | age | occupation | actualHealth | expectedHealth | claims | duration | medical | other
 deriving DecidableEq
def exclusion (eligibleIndividual eligibleEmployee eligibleDependent excludedForReason : T) (basis : Basis) :=
  every [anyOf [eligibleIndividual,eligibleEmployee,eligibleDependent],excludedForReason,money (basis ≠ .other)]
-- 176O §19.
def card (carrier administered newCard ordinaryCourse yearElapsed name phone : T) :=
  every [carrier,administered,newCard,ordinaryCourse,yearElapsed,neg (both name phone)]
-- 176V §§4–5 and 8, 176W §§2,7. Same penalty schedule, separate duties.
def groupExempt (ownPremium groupPremium : Nat) :=
  money (ownPremium < 50000000000 ∧ groupPremium < 100000000000)
def orsa (request withinAnnual groupMember leadState finalExempt : T) :=
  both (neg finalExempt) (alt (both request withinAnnual) (both groupMember leadState))
def cgad (reportObligation leadStateCompliant : T) (submitted juneFirst : Nat) :=
  every [reportObligation,leadStateCompliant,money (submitted ≤ juneFirst)]
def unreducedDollars (days : Nat) := min (500*days) 10000
def fine (required justCause notice hearing hardship : T) (days : Nat) :=
  let assess := every [required,neg justCause,notice,hearing,money (days > 0)]
  (assess,both assess hardship,if assess == y then some (unreducedDollars days) else none)
-- 183C §§2,6. Multiply by 20 rather than rounding a fraction of a cent.
def excess (face financed : Nat) := 80000 < financed ∧ face < 20*financed
def overcharge (highCost : T) (face financed : Nat) :=
  every [highCost,money (80000 < financed),money (face < 20*financed)]
-- 184 §9. Returns the effect of the overgrant itself, not a complete title determination.
def overgrant (life years greater : T) :=
  let trigger := both (alt life years) greater
  (trigger,trigger) -- no forfeiture on this ground, passes all lawfully conveyable estate
-- 185 §71, 185C §22.
def register (registeredLand lease qualifyingNotice183 : T) (expiry seventhAnniversary : Nat) :=
  every [registeredLand,alt lease qualifyingNotice183,money (seventhAnniversary < expiry)]
def dated (housing judgmentOrOrder notedAtEntry : T) (actual instrument docket eDocket : Nat) :=
  every [housing,judgmentOrOrder,notedAtEntry,money (actual = instrument ∧ actual = docket ∧ actual = eDocket)]
-- 186 §15D. Check once delivery deadline has closed. Waiver is tested independently.
def leaseCopy (oral obtainedSignature delivered executed waiverInRental : T) (days fineCents : Nat) :=
  let violation := every [oral,obtainedSignature,neg (every [delivered,executed,money (days ≤ 30)])]
  (violation,waiverInRental,both violation (money (fineCents ≤ 30000)))
-- 187 §2. Necessary only.
def adverseBar (adverse onOtherLand uninterrupted : T) (years : Nat) :=
  every [adverse,onOtherLand,neg (both uninterrupted (money (20 ≤ years)))]
-- 191B §§2,11.
def predecease (validStatutoryWill : T) (daysSurvived : Nat) :=
  both validStatutoryWill (money (daysSurvived < 30))
-- 194 §1.
inductive County | middlesex | suffolk | other deriving DecidableEq
def seats (county : County) (count : Nat) (governor adviceConsent : T) (termYears : Nat) :=
  every [governor,adviceConsent,interval count 1 (if county = .other then 5 else 6),money (termYears = 5)]
-- 200B §5. First day of unencumbered ownership is after the period ends.
def museum (possession lenderOrClaimantKnown canIdentify claimedWithin7 stolen confiscated : T)
    (asOf lastDay : Nat) :=
  every [possession,neg lenderOrClaimantKnown,neg canIdentify,neg claimedWithin7,
    neg stolen,neg confiscated,money (lastDay < asOf)]
-- 202 §12, 202 §18, 204 §8.
def guardianBar (guardian residentSpendthrift realEstate departmentNotified : T) (days : Nat) :=
  every [guardian,residentSpendthrift,realEstate,neg (both departmentNotified (money (7 ≤ days)))]
def licenseBar (listedFiduciary executorOrAdmin specifiedLand actionPossession : T)
    (sale grantAnniversary : Nat) (possessionAnniversary : Option Nat) :=
  let later := every [executorOrAdmin,specifiedLand,actionPossession,byDate (some sale) possessionAnniversary]
  every [listedFiduciary,money (grantAnniversary < sale),neg later]
-- 205 §35. Branch on presence at discharge, not a later trip.
def suretyBar (bondGuardianOrConservator outsideAtDischarge : T)
    (filing dischargePlusFour : Nat) (returnPlusFour : Option Nat) :=
  every [bondGuardianOrConservator,money (dischargePlusFour < filing),
    neg (both outsideAtDischarge (byDate (some filing) returnPlusFour))]
-- 208 §2.
def divorce (federal penalOrReformatoryState life adjudgedForThisCause laterPardon : T) (years : Nat) :=
  let ground := both (alt federal penalOrReformatoryState) (alt life (money (5 ≤ years)))
  (ground,every [ground,adjudgedForThisCause,laterPardon])
-- 209 §32E, 209C §18 and 119A §12(a). Wider referral does not invert.
def support (under209 under209C issued reviewed modified complies12 rest119A : T) :=
  let action := anyOf [issued,reviewed,modified]
  (every [under209,action,complies12],every [under209C,action,complies12,rest119A])
def withholding (included suspensionC healthOrder : T) :=
  (both included healthOrder,both included (neg suspensionC))
-- 209B §13. Preservation and certified production have different conditions.
def records (custodyMA existsRecord appropriateOtherStateCourt payment : T) (age : Nat) :=
  (every [custodyMA,existsRecord,money (age < 18)],every [custodyMA,existsRecord,appropriateOtherStateCourt,payment])
-- 210 §5E. No fixed assumption on which reporting interval maps to which filing quarter.
def quarterly (department filedWithCenter jointlyDefined number nature : T) (month day : Nat) :=
  every [department,filedWithCenter,jointlyDefined,number,nature,
    money (month ∈ [1,4,7,10] ∧ day = 1)]

theorem splitNotice : notice14 y n n y y n (some 14) = (n,n) ∧
    notice14 y n y y n n (some 14) = (y,y) := by decide
theorem mailing : review40 n y y 10 40 = y ∧ review40 n y y 10 41 = n := by decide
theorem deathException : aboveCap y y n 400001 = y ∧ aboveCap y y y 400001 = n := by decide
theorem classVeto : hospital [(10,10),(4,2)] y y y n 500000 = n ∧
  hospital [(10,10),(4,3)] y y y n 500000 = y ∧ hospital [(10,10),(4,3)] y y y y 500000 = n := by decide
theorem forest : duration y y y y (some 51) = (n,n) ∧ duration y y n y (some 51) = (y,y) := by decide
theorem clerk : filing38A y n y y y = (y,y) ∧ filing38A y y n n y = (y,n) := by decide
theorem bothSteps : revokeElection y n 6 4 = n ∧ revokeElection y y 6 4 = y ∧ revokeElection y y 7 4 = n := by decide
theorem ownership : member y y n = n := by decide
theorem wording : nameTest y y n = n ∧ nameTest y n y = n := by decide
theorem trackless : exemptTransport y n y = y ∧ exemptTransport n n y = n := by decide
theorem laterClock : timely10 12 10 y (some 12) = y ∧ timely10 12 10 n (some 12) = n ∧
  timely10 12 10 y none = none := by decide
theorem railReading : railBar y 51 100 = (y,n) ∧ railBar y 50 100 = (n,n) := by decide
theorem noMonthly : searchable y y y y y y y y n y y y = n := by decide
theorem portion : lapse y y y 10 15 12 n n = n ∧ lapse y n y 10 15 12 n n = y := by decide
theorem steamConditions : steam y n y y y y = (y,y) ∧ steam y y y y y y = (n,n) := by decide
theorem aprilCliff (yr : Nat) : nextJanuaryYear yr 4 = nextJanuaryYear yr 3 + 1 := by
  unfold nextJanuaryYear
  omega
theorem verification : savingsCheck y y y n y = (y,n) := by decide
theorem bothNotices : federalBank y y y y y y 60 9 6 = y ∧ federalBank y y y n y y 60 9 6 = n ∧
    federalBank y y y y y y 59 9 6 = n := by decide
theorem differentDenominator : rename y y y y y y y 6 4 60 = (y,y) ∧ twoThirds 9 4 = n := by decide
theorem lateAmendment : rename y y y y y y y 6 4 61 = (y,n) := by decide
theorem noticeDelta : withdrawal y y y 60 = y ∧ withdrawal y y n 60 = n := by decide
theorem substitute : security y n y 0 = y ∧ security y y n 9999999 = n := by decide
theorem amendmentClock : amendment y n y y 31 = (y,n) ∧ amendment y y n y 30 = (y,y) := by decide
theorem multiplied : enforcement y y y n 2 2000000 = (y,y,n) ∧ enforcement y n y y 2 1 = (n,n,n) := by decide
theorem acquisition : equipment y y y 10000000 10 = y ∧ equipment y y y 10000000 11 = n := by decide
theorem dependent : exclusion n n y y .expectedHealth = y ∧ exclusion n n n y .expectedHealth = n := by decide
theorem phone : card y y y y y y n = y ∧ card y y y y n y n = n := by decide
theorem ceiling (days : Nat) : unreducedDollars days = 10000 ↔ 20 ≤ days := by unfold unreducedDollars; omega
theorem exemptionBoundary : groupExempt 49999999999 99999999999 = y ∧
    groupExempt 50000000000 99999999999 = n := by decide
theorem distinctReports : orsa n y n n n = n ∧ cgad y y 6 6 = y := by decide
theorem reductionNotAutomatic : fine y n y y y 24 = (y,y,some 10000) ∧ fine y n y n y 24 = (n,n,none) := by decide
theorem exactCap (face fee : Nat) : excess face fee ↔ max 1600000 face < 20*fee := by
  unfold excess
  omega
theorem penny : overcharge y 1600001 80001 = y ∧ overcharge y 1600001 80000 = n := by decide
theorem noForfeiture : overgrant n y y = (y,y) ∧ overgrant n n y = (n,n) := by decide
theorem leaseSeven : register y y n 7 7 = n ∧ register y n y 8 7 = y := by decide
theorem electronic : dated y n y 1 1 1 1 = n ∧ dated y y y 1 1 1 2 = n ∧ dated y y y 1 1 1 1 = y := by decide
theorem waiverInvalid : leaseCopy y y y y y 31 30000 = (y,y,y) ∧ leaseCopy y y y y y 30 30000 = (n,y,n) := by decide
theorem uninterrupted : adverseBar y y n 21 = y ∧ adverseBar y y y 20 = n := by decide
theorem survival : predecease y 29 = y ∧ predecease y 30 = n := by decide
theorem countyLimit : seats .suffolk 6 y y 5 = y ∧ seats .other 6 y y 5 = n := by decide
theorem nextDay : museum y n n n n n 7 7 = n ∧ museum y n n n n n 8 7 = y ∧
  museum y n n n y n 8 7 = n := by decide
theorem noticeSeven : guardianBar y y y y 6 = y ∧ guardianBar y y y y 7 = n := by decide
theorem secondClock : licenseBar y y y y 12 10 (some 12) = n ∧ licenseBar y n y y 12 10 (some 12) = y := by decide
theorem absentAtDischarge : suretyBar y y 12 10 (some 12) = n ∧ suretyBar y n 12 10 (some 12) = y := by decide
theorem pardon : divorce y n n y y 5 = (y,y) ∧ divorce y n n n y 4 = (n,n) := by decide
theorem crossReference : support y n n y n y n = (y,n) ∧ support n y n y n y n = (n,n) := by decide
theorem suspended : withholding y y y = (y,n) := by decide
theorem ageEighteen : records y y y y 18 = (n,y) ∧ records y y y n 17 = (y,n) := by decide
theorem quarter : quarterly y y y y y 4 1 = y ∧ quarterly y y y y y 4 2 = n ∧ quarterly y y y y y 5 1 = n := by decide
end CivilTopics

#print axioms CivilTopics.splitNotice
#print axioms CivilTopics.mailing
#print axioms CivilTopics.deathException
#print axioms CivilTopics.classVeto
#print axioms CivilTopics.forest
#print axioms CivilTopics.clerk
#print axioms CivilTopics.bothSteps
#print axioms CivilTopics.ownership
#print axioms CivilTopics.wording
#print axioms CivilTopics.trackless
#print axioms CivilTopics.laterClock
#print axioms CivilTopics.railReading
#print axioms CivilTopics.noMonthly
#print axioms CivilTopics.portion
#print axioms CivilTopics.steamConditions
#print axioms CivilTopics.aprilCliff
#print axioms CivilTopics.verification
#print axioms CivilTopics.bothNotices
#print axioms CivilTopics.differentDenominator
#print axioms CivilTopics.lateAmendment
#print axioms CivilTopics.noticeDelta
#print axioms CivilTopics.substitute
#print axioms CivilTopics.amendmentClock
#print axioms CivilTopics.multiplied
#print axioms CivilTopics.acquisition
#print axioms CivilTopics.dependent
#print axioms CivilTopics.phone
#print axioms CivilTopics.ceiling
#print axioms CivilTopics.exemptionBoundary
#print axioms CivilTopics.distinctReports
#print axioms CivilTopics.reductionNotAutomatic
#print axioms CivilTopics.exactCap
#print axioms CivilTopics.penny
#print axioms CivilTopics.noForfeiture
#print axioms CivilTopics.leaseSeven
#print axioms CivilTopics.electronic
#print axioms CivilTopics.waiverInvalid
#print axioms CivilTopics.uninterrupted
#print axioms CivilTopics.survival
#print axioms CivilTopics.countyLimit
#print axioms CivilTopics.nextDay
#print axioms CivilTopics.noticeSeven
#print axioms CivilTopics.secondClock
#print axioms CivilTopics.absentAtDischarge
#print axioms CivilTopics.pardon
#print axioms CivilTopics.crossReference
#print axioms CivilTopics.suspended
#print axioms CivilTopics.ageEighteen
#print axioms CivilTopics.quarter
