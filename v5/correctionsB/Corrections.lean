import Std


namespace Corrections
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


def within (d : Option Nat) (maxVal : Nat) := neg (above d maxVal)
-- No new right inferred. The second component preserves the separate source.
inductive Right | procedural | substantive | privateAction
  deriving DecidableEq
def disclaimer (ch : Nat) (kind : Right) (stateLaw federalLaw : T) :=
  let other := alt stateLaw federalLaw
  let covered := money (ch = 453 ∨ ch = 477 ∨ 900 ≤ ch ∧ ch ≤ 979)
  (covered,other,both covered (neg other),
    every [covered,same kind .privateAction,money (ch ≠ 477)])
-- 453.04 and 900.03 have a separate 'nor any private cause' limb.
inductive Ground
  | c123s2 | c123s2A | b | c | d | e | f | g | i | q
  | s1A | s1B | s20 | s48 | s49 | s49A | s83B | s90A | s97 | s97A | s97B
  deriving DecidableEq,BEq,Repr
open Ground
def authority (ch : Nat) (footer : Bool) : List Ground :=
  match ch with
  | 453 => [e,f,g,q,s48,s83B]
  | 460 => [c123s2,c123s2A] ++ (if footer then [] else [b]) ++ [c,f,q,s20,s49A,s97,s97A]
  | 462 => [q,s97B]
  | 463 => [q,s90A]
  | 465 => [e,s48,s49,s49A] ++ (if footer then [] else [q])
  | 477 | 478 => [c,q]
  | 761 => [c,i,q]
  | 900 => (if footer then [c] else []) ++ [d,q,s1A,s1B]
  | _ => []
def cites (ch : Nat) (x : Ground) := ((authority ch false).contains x,(authority ch true).contains x)
def rulemaking124 (commissioner necessary incidental : T) :=
  every [commissioner,necessary,incidental]

-- 453.03–09. Definitions distinguish work, a slot and permission to fill it.
def scope453 (male preRelease minimumSecurity : T) := both male (alt preRelease minimumSecurity)
def adc453 (senior reportsToDeputy compliance standardization : T) :=
  every [senior,reportsToDeputy,compliance,standardization]
def cadre (core criminalSentence skillOrAbility directService preReleaseState standardSchedule : T) :=
  every [core,criminalSentence,skillOrAbility,directService,preReleaseState,standardSchedule]
def position (preExisting fullTime preReleaseState : T) := every [preExisting,fullTime,preReleaseState]
def classificationBoard (committee institutionStaff docStaff custodyAdvice programAdvice : T) :=
  every [committee,alt institutionStaff docStaff,custodyAdvice,programAdvice]
def roles453 (doc chiefExecutive : T) := (doc,both doc chiefExecutive)
def establish453 (superintendent preRelease approvedByADC : T) := every [superintendent,preRelease,approvedByADC]
inductive Bar | olderList | addedList | other
  deriving DecidableEq,Repr
-- olderList: c.265 §§22,22A,23,24. added: 22B,22C,23A,23B. Both include attempts.
def minimum453 (minimum420 plymouth : T) (serving : Bar) :=
  both minimum420 (neg (both plymouth (same serving .olderList)))
def camp83B (stateNotFramingham sentencedCounty maleLife firstDegree properJudgment : T)
    (servedYears : Option Nat) (serving : Bar) :=
  every [alt stateNotFramingham sentencedCounty,alt (neg maleLife) (atLeast servedYears 12),
    neg firstDegree,properJudgment,same serving .other]
def posting453 (established preRelease existing suitableFound : T) (vacancyDays : Option Nat) :=
  let screen := alt (both established preRelease) (both existing (within vacancyDays 60))
  (screen,both screen (neg suitableFound))
def postingComplete (skillsExperience duties notifiedAll deadline submissionADC : T) :=
  every [skillsExperience,duties,notifiedAll,deadline,submissionADC]
def highSchool48 (doc county degreeOrEquivalent : T) (months : Option Nat) :=
  every [alt doc county,neg degreeOrEquivalent,atLeast months 6]

-- 460.02 etc. Transfer grounds are not a decision; expiry changes the analysis.
def resident2A (civilCommitment criminalSentence expired : T) :=
  every [civilCommitment,criminalSentence,neg expired]
def criteria460 (unamenable unwilling noProgress danger publicSecurity directorFindsSixMonthFailure
    physicalRiskManifested writtenRequestToDirector : T) :=
  (anyOf [unamenable,unwilling,noProgress,danger,publicSecurity,directorFindsSixMonthFailure,
    physicalRiskManifested],writtenRequestToDirector)
def referral460 (eligible authorizedReferrer reasonableBelief approvedForm writtenReasons
    copied validWaiver : T) (hours : Option Nat) :=
  let referral := every [eligible,authorizedReferrer,reasonableBelief,approvedForm,writtenReasons]
  (referral,every [referral,copied,alt validWaiver (within hours 48)])
def timing460 (procedural superintendent commissioner designee : T) :=
  both procedural (anyOf [superintendent,commissioner,designee])
def suspension (emergencyRequires authorizedOfficer commissionerApproved : T) (hours : Option Nat) :=
  every [emergencyRequires,authorizedOfficer,alt (within hours 48) commissionerApproved]
def return460 (transferred process09 approval expired civilUndischarged : T) :=
  let trigger := every [transferred,expired,civilUndischarged]
  (alt trigger (every [transferred,process09,approval]),trigger)
def status460 (transferred treatmentOnly expressOverride : T) :=
  (transferred,every [transferred,treatmentOnly,neg expressOverride])
def safeguards2A (board notice heard writtenDecision notified appeal periodic : T) :=
  every [board,notice,heard,writtenDecision,notified,appeal,periodic]
def transfer97 (sentenced stateState stateCounty countyState countyCounty life cedar sheriffApproval : T) :=
  both sentenced (alt stateState (both sheriffApproval
    (anyOf [both stateCounty (neg life),both countyState (neg cedar),countyCounty])))
def transfer97A (stateSentence federalApproval suitableOrAvailable federalInstitution continentalUS : T) :=
  every [stateSentence,federalApproval,suitableOrAvailable,federalInstitution,continentalUS]
inductive UnitKind | article | sect | subsection | sentence | clause | phrase | other
  deriving DecidableEq
def listed (kind : UnitKind) (sentenceIncluded : Bool) :=
  money (kind ≠ .other ∧ (kind ≠ .sentence ∨ sentenceIncluded = true))
def sever (chapter : Nat) (trigger remainder : UnitKind)
    (holding unconstitutional statutoryConflict excess otherwiseInoperative distinct : T) :=
  let allowed := money (chapter ∈ [460,462,761,900])
  every [allowed,holding,anyOf [unconstitutional,statutoryConflict,excess,otherwiseInoperative],
    distinct,listed trigger (chapter != 460),listed remainder (chapter != 761)]
-- 462.04 and 462.06 pull in different directions for an out-of-state placement.
inductive Placement | doc | county | otherState | federal | other
  deriving DecidableEq
def foreign462 (usCitizen dual : T) := alt (neg usCitizen) dual
def scope462 (maSentence usCitizen dual inMAStatePrison : T) (location : Placement) :=
  let broad := every [maSentence,foreign462 usCitizen dual,money (location ≠ .other)]
  let narrow := both broad inMAStatePrison
  (broad,narrow,agree broad narrow)
def notice462 (applies stateCommitment intakeOrClassification : T) :=
  (applies,every [applies,stateCommitment,intakeOrClassification],applies)
def request462 (applies treatyParty receivingNational criminalThere hypotheticalCriminal : T) :=
  every [applies,treatyParty,receivingNational,alt criminalThere hypotheticalCriminal]
def initiate462 (eligible submittedToOfficer : T) := both eligible submittedToOfficer
def review462 (receipt schedule classification420 superintendentDecision adminApproval commissionerApproval : T)
    (daysUntilScheduled : Option Nat) :=
  let forwardAdmin := every [receipt,classification420,superintendentDecision]
  let forwardCommissioner := both forwardAdmin adminApproval
  (every [receipt,schedule,within daysUntilScheduled 30],forwardAdmin,forwardCommissioner,
   both forwardCommissioner commissionerApproval,both forwardCommissioner (neg commissionerApproval))
def consent97B (treatyEffective homeNationality writtenConsent governorApproval treatyCompliant : T) :=
  every [treatyEffective,homeNationality,writtenConsent,governorApproval,treatyCompliant]
-- Each approval is an actual decision. Pending is none. Governor's office ≠ governor personally.
def decide462 (commissioner governorOffice justice receiving magistrateConsents noMAPending
    waivesAll statutoryConsent : T) :=
  let three := every [governorOffice,justice,receiving]
  let hearing := both commissioner three
  (neg three,hearing,every [hearing,magistrateConsents,noMAPending,waivesAll,statutoryConsent])
def reapply462 (denial : T) (anniversary today : Option Nat) :=
  both denial (byDate anniversary today)
def sentence462 (transferred modifiedByTreaty : T) :=
  (both transferred (neg modifiedByTreaty),transferred) -- nature/duration binding, no aggravation
def staff462 (superintendent administrator administratorDelegate : T) :=
  (superintendent,alt administrator administratorDelegate)
def audit462 (commissioner delegate annual memo copyFile revisionsOrDeletions updatedDOJ : T) :=
  every [alt commissioner delegate,annual,memo,copyFile,revisionsOrDeletions,updatedDOJ]

-- 463.07–08; c.127 §90A. State channel, nominal days measured in hours.
def relative90A (parentChildSiblingSpouse grandparentUncleAuntFoster raisedAsParent : T) :=
  alt parentChildSiblingSpouse (both grandparentUncleAuntFoster raisedAsParent)
def purpose90A (relative funeral critical services unavailableInside impossibleHospital
    prospectiveEmployer residence reintegration : T) :=
  anyOf [both relative (alt funeral critical),every [services,unavailableInside,impossibleHospital],
    prospectiveEmployer,residence,reintegration]
def grant90A (statePrison withinMA conditions purpose murderFirst lifeOrListed
    recommended approved : T) (hours rolling12Including : Nat) :=
  every [statePrison,withinMA,conditions,purpose,neg murderFirst,
    alt (neg lifeOrListed) (both recommended approved),
    money (0 < hours ∧ hours ≤ 168 ∧ hours ≤ rolling12Including ∧ rolling12Including ≤ 336)]
def initial463 (lifeSecond firstDegree withinThree priorCertified laterRemoved felonyWarrantOrDetainer
    foundNotDangerous mandatoryRestriction classificationApproved : T)
    (years : Option Nat) (elapsed earliestInterval : Nat) :=
  let normal := both (money (2*elapsed ≥ earliestInterval))
    (alt withinThree (both priorCertified (neg laterRemoved)))
  let special := atLeast years 12
  let common := every [neg firstDegree,neg felonyWarrantOrDetainer,foundNotDangerous,
      neg mandatoryRestriction,classificationApproved]
  (both common (consensus lifeSecond special normal),every [common,normal,alt (neg lifeSecond) special])
def budget463 (firstHalf preRelease lastTwoWeeks : T) (yearTotal halfTotal unusedHalf : Nat) :=
  every [money (halfTotal ≤ yearTotal ∧ yearTotal ≤ 336),
    alt (neg firstHalf) (alt preRelease (money (halfTotal ≤ 168))),
    alt lastTwoWeeks (money (unusedHalf ≥ 12))]
def carry463 (sameYear firstToSecond : T) := both sameYear firstToSecond
def halfHours463 (minutes : Nat) := (minutes / 30, (minutes + 29) / 30)
def date463 (firstEvent reinstated : T) := (firstEvent,reinstated) -- anchor, retain on reinstatement

-- 465.07; G.L. c.127 §§48,49,49A.
def gate49 (paroleWithin18 lifeOrListed recommended approved docSex completedTreatment
    sexOffender dangerous sexualOffense sec24B : T) :=
  let firstGate := every [paroleWithin18,alt (neg lifeOrListed) (both recommended approved),
    alt (neg docSex) completedTreatment]
  (firstGate,both firstGate (neg (anyOf [docSex,sexOffender,dangerous,sexualOffense,sec24B])))
def education465 (paroleWithin18 dischargeWithin18 otherwise49 mandatoryServed approvedLevel12
    identified446 : T) :=
  every [alt paroleWithin18 dischargeWithin18,otherwise49,mandatoryServed,approvedLevel12,neg identified446]
def committee49A (maxMedium officer community securityEmployee interview records writtenVote
    appointed properMembership : T) (members : Option Nat) :=
  every [atLeast members 3,alt (neg maxMedium) officer,alt (neg community) securityEmployee,
    interview,records,writtenVote,appointed,properMembership]
def responsible49A (outside parole responsible deserving : T) :=
  every [outside,neg parole,responsible,deserving]

-- 477.01 in contents, printed 471.01 in body. No fabricated 477.14.
def participant477 (withinDOC employee inmate : T) := both withinDOC (alt employee inmate)
def policy477 (commissionerOrDelegate designated approvedHobby safe provided written conforms
    writtenApproval materialChange : T) :=
  let discretion := every [commissionerOrDelegate,designated,approvedHobby,safe]
  (discretion,provided,every [provided,written,conforms,writtenApproval,neg materialChange],
    both provided writtenApproval)
-- Library coordination duties attach to actors even before collaboration occurs.
inductive Job
  | institutionLibrarian | treatmentDirector | reentryADC | trainingDivision | superintendent
  | libraryStaff | commissioner | deputy | assistantDeputy | divisionHead | other
  deriving DecidableEq
def assignment478 (job : Job) :=
  (money (job = .institutionLibrarian ∨ job = .treatmentDirector),
   same job .reentryADC,same job .trainingDivision,
   same job .superintendent,same job .libraryStaff)
def performance478 (librarians directors adcDirection trainingMonitoring trainingReview
    superintendent libraryStaff implementation procedures : T) :=
  (every [librarians,directors,adcDirection],both trainingMonitoring trainingReview,
    every [superintendent,libraryStaff,implementation,procedures])
def responsible505 (job : Job) :=
  let assigned := money (job ∈ [Job.commissioner,.deputy,.assistantDeputy,.superintendent,.divisionHead,.reentryADC])
  (assigned,assigned)

-- 481.07. A waiver is limited to MASAC and to the particular matter.
def mailScope (stateInstitution employeeOrInmate masac superintendentWaivesThisPart : T) :=
  every [stateInstitution,employeeOrInmate,neg (both masac superintendentWaivesThisPart)]
def mailPolicy (superintendent written implements conforms commissionerOrDelegateApproval : T) :=
  every [superintendent,written,implements,conforms,commissionerOrDelegateApproval]
def daily (applies sunday postalHoliday : T) := every [applies,neg sunday,neg postalHoliday]
def outgoing (employee directLocked scheduled verifiedIdentity verifiedSealed reverseStamp blueOnly
    exactNotice handledByInmate mailroom : T) (times : Option Nat) :=
  (every [employee,directLocked,scheduled,atLeast times 1],
   every [verifiedIdentity,verifiedSealed,reverseStamp,blueOnly,exactNotice,neg handledByInmate,mailroom])
def incoming (employee electronic scheduled held15 held16 publication detention
    superintendentWithholds inmateHandled leftAccessible : T) (times : Option Nat) :=
  let permitted := every [publication,detention,superintendentWithholds]
  let delivered := every [alt employee electronic,scheduled,atLeast times 1]
  let exception := alt permitted (alt held15 held16)
  (alt exception delivered,every [neg inmateHandled,neg leftAccessible],permitted)
def heldCrossrefs (sec15 sec16 sec17 : T) :=
  (alt sec15 sec16,alt sec16 sec17,both sec15 sec16,both sec16 sec17)
def postalRoute (held16 held17 collectAndDeliver pickUpAndProcess : T) :=
  alt (alt held16 held17) (both collectAndDeliver pickUpAndProcess)
def unlimited481 (except09 : T) := (neg except09,neg except09)
def postage481 (indigent firstClass necessary courtOfficial suppliedPer10 : T)
    (letterNumber weightHundredthOz : Nat) :=
  (both indigent (alt (every [firstClass,interval letterNumber 1 3,money (weightHundredthOz ≤ 100)])
    (both necessary courtOfficial)),suppliedPer10)
def modify481 (secNum : Nat) (superintendent commissioner appropriate : T) :=
  every [money (secNum = 15 ∨ secNum = 16),alt superintendent commissioner,appropriate]

-- 761.13. The following severability paragraph belongs to 761.14, not a second annual review.
def annual761 (commissioner delegate periodCovered : T) :=
  both (alt commissioner delegate) periodCovered

-- 900.01–11, 124 §1(d)(q), 127 §§1A–1B.
def countyRange (ch : Nat) := interval ch 900 979
def countyPurpose (ch : Nat) (countyFacility committed employee : T) :=
  let applicable := both (countyRange ch) countyFacility
  (both applicable committed,applicable,both applicable employee)
inductive OldRule | cmr | policy | bulletin | directive | order | notice | outside
  deriving DecidableEq
def cancel900 (kind : OldRule) (prior county committed housed careCustody inconsistent : T) :=
  every [money (kind ≠ .outside),prior,county,alt committed housed,careCustody,inconsistent]
def standards1A (visit consult recommendations includesSheriffsAndBoston periodicReports : T) :=
  (every [visit,consult,recommendations,includesSheriffsAndBoston],periodicReports)
def inspect1B (commissioner delegate inspected annualSummary access : T)
    (inspection sixthMonth : Option Nat) :=
  (every [alt commissioner delegate,inspected,byDate inspection sixthMonth],annualSummary,access)
structure Notice where
  commissionerFinds : T := y
  suffolkHouse : T := n
  sheriff : T := y
  countyCommissioners : T := y
  bostonCommissioner : T := n
  specifiesStandards : T := y
  hearingOpportunity : T := y
  reasonableTimeSinceNotice : T := y
  commissionerStillFinds : T := y
  localSuperiorEquity : T := y
def petition1B (a : Notice) :=
  let recipients := consensus a.suffolkHouse a.bostonCommissioner (both a.sheriff a.countyCommissioners)
  let notice := every [a.commissionerFinds,recipients,a.specifiesStandards]
  let process := every [notice,a.hearingOpportunity,a.reasonableTimeSinceNotice]
  (notice,process,every [process,a.commissionerStillFinds,a.localSuperiorEquity])
def codes900 (county statutoryCode securityInterference : T) :=
  every [county,statutoryCode,neg securityInterference]
def local900 (countyOfficials ownEmployeesOrFacilities conflictCMR conflictLaw : T) :=
  every [countyOfficials,ownEmployeesOrFacilities,neg conflictCMR,neg conflictLaw]
def equal900 (confined deniedEqualProtection listedDiscrimination : T) :=
  both confined (alt deniedEqualProtection listedDiscrimination)
def access900 (county facilityCopy allEmployees appropriate applicable inmateAccess : T) :=
  every [county,facilityCopy,allEmployees,alt (neg (both appropriate applicable)) inmateAccess]
def staff900 (sheriff administrator : T) := (sheriff,alt sheriff administrator)
def review900 (commissionerOrDelegate annualFromEffective msaCooperation memo copyFile changes
    recommendedForWrittenApproval requested positionIncluded : T) :=
  every [commissionerOrDelegate,annualFromEffective,msaCooperation,memo,copyFile,changes,
    recommendedForWrittenApproval,alt (neg requested) positionIncluded]

def foreignCase := scope462 y n n n .federal
def sampleApproval := consent97B y y y y y
def listedCase := gate49 y y y y y y y n n n
def isPreserved (chapter : Nat) := sever chapter .sentence .clause y n y n n y
def dateSample := inspect1B n y y y y (some 20260701) (some 20260701)
theorem row920 : scope453 y n y = y := by decide
theorem row921 : disclaimer 453 .privateAction y n = (y,y,n,y) := by decide
theorem row923 : cadre y y y y y n = n := by decide
theorem row924 : establish453 y y n = n := by decide
theorem row925 : minimum453 y y .addedList = y := by decide
theorem row926 : posting453 n y y n (some 60) = (y,y) := by decide
theorem row953 : cites 460 .b = (true,false) := by decide
theorem row958 : criteria460 n n n n n y n n = (y,n) := by decide
theorem row959 : referral460 y y y y y y n (some 49) = (y,n) := by decide
theorem row962 : return460 y n n y y = (y,y) := by decide
theorem row963 : timing460 y n n y = y := by decide
theorem row964 : status460 y y n = (y,y) := by decide
theorem row965 : suspension y y n (some 48) = y := by decide
theorem row968 : isPreserved 460 = n := by decide
theorem row970 : cites 462 .s97B = (true,true) := by decide
theorem row972 : foreignCase = (y,n,none) := by decide
theorem row974 : foreign462 y y = y := by decide
theorem row975 : notice462 y y n = (y,n,y) := by decide
theorem row976 : request462 y y y n y = y := by decide
theorem row977 : initiate462 y n = n := by decide
theorem row978 : review462 y y y y y n (some 30) = (y,y,y,n,y) := by decide
theorem row979 : decide462 y y n y y y y y = (y,n,n) := by decide
theorem row980 : sentence462 y y = (n,y) := by decide
theorem row982 : suspension y y n (some 49) = n := by decide
theorem row983 : staff462 y n y = (y,y) := by decide
theorem row984 : audit462 n y y y y y n = n := by decide
theorem row985 : isPreserved 462 = y := by decide
theorem row989 : cites 463 .s90A = (true,true) := by decide
theorem row992 : initial463 n n y n n n y n y none 5 10 = (y,y) := by decide
theorem row993 : budget463 y n n 157 157 11 = n := by decide
theorem row1036 : cites 465 .q = (true,false) := by decide
theorem row1041 : education465 n y n y y n = n := by decide
theorem row1070 : disclaimer 477 .substantive n n = (y,n,y,n) := by decide
theorem row1071 : cites 477 .c = (true,true) := by decide
theorem row1073 : participant477 y n y = y := by decide
theorem row1076 : policy477 y y y y y y y y y = (y,y,n,y) := by decide
theorem row1083 : disclaimer 477 .privateAction n y = (y,y,n,n) := by decide
theorem row1096 : performance478 y y n y y y y y y = (n,y,y) := by decide
theorem row1101 : mailScope y y y y = n := by decide
theorem row1104 : mailPolicy y y y y n = n := by decide
theorem row1105 : heldCrossrefs y n n = (y,n,n,n) := by decide
theorem row1106 : unlimited481 n = (y,y) := by decide
theorem row1107 : postage481 y y n n n 3 100 = (y,n) := by decide
theorem row1120 : modify481 17 y y y = n := by decide
theorem row1222 : responsible505 .divisionHead = (y,y) := by decide
theorem row1257 : annual761 n y y = y := by decide
theorem row1258 : sever 761 .clause .sentence y y n n n y = n := by decide
theorem row1259 : countyPurpose 979 y y n = (y,y,n) := by decide
theorem row1260 : cancel900 .directive y y n y y y = y := by decide
theorem row1261 : cites 900 .c = (false,true) := by decide
theorem row1262 : isPreserved 900 = y := by decide
theorem row1263 : codes900 y y y = n := by decide
theorem row1264 : local900 y y n y = n := by decide
theorem row1265 : equal900 y n y = y := by decide
theorem row1266 : countyPurpose 900 y n y = (n,y,y) := by decide
theorem row1267 : access900 y y y y y n = n := by decide
theorem row1268 : staff900 n y = (n,y) := by decide
theorem row1269 : review900 y y y y y y y y n = n := by decide
theorem scopeOnlyMale : scope453 n y y = n := by decide
theorem mixedCamp : camp83B y n n n y none .addedList = n := by decide
theorem lifeBoundary : camp83B y n y n y (some 12) .other = y := by decide
theorem lifeShort : camp83B y n y n y (some 11) .other = n := by decide
theorem post61 : posting453 n y y n (some 61) = (n,n) := by decide
theorem slotDistinct : position y n y = n := by decide
theorem diploma : highSchool48 n y n (some 6) = y := by decide
theorem expired : resident2A y y y = n := by decide
theorem waived : referral460 y y y y y y y (some 49) = (y,y) := by decide
theorem notWaived : referral460 y y y y y n y (some 49) = (y,n) := by decide
theorem transport : transfer97 y n y n n y n y = n := by decide
theorem stateToFederal : transfer97A y y y y n = n := by decide
theorem complete : safeguards2A y y y y y y n = n := by decide
theorem sentenceInverse : isPreserved 761 = y ∧ sever 460 .clause .sentence y y n n n y = y := by decide
theorem noJudgment : sever 900 .clause .clause n y y y y y = n := by decide
theorem notAnother : sever 900 .clause .clause y y y y y n = n := by decide
theorem notApplicable : scope462 n n n y .doc = (n,n,n) := by decide
theorem dual : scope462 y y y y .doc = (y,y,y) := by decide
theorem singleUS : scope462 y y n y .doc = (n,n,n) := by decide
theorem approved : decide462 y y y y y y y sampleApproval = (n,y,y) := by decide
theorem notWritten : decide462 y y y y y y y (consent97B y y n y y) = (n,y,n) := by decide
theorem pendingAppeal : decide462 y y y y y n y y = (n,y,n) := by decide
theorem oneYear : reapply462 y (some 20270101) (some 20261231) = n := by decide
theorem onAnniversary : reapply462 y (some 20270101) (some 20270101) = y := by decide
theorem lateSchedule : (review462 y y y y y y (some 31)).1 = n := by decide
theorem raised : relative90A n y y = y ∧ relative90A n y n = n := by decide
theorem medical : purpose90A n n n y y n n n n = n := by decide
theorem fourteenDays : grant90A y y y y n n n n 168 336 = y := by decide
theorem rollingExcess : grant90A y y y y n n n n 100 337 = n := by decide
theorem singleExcess : grant90A y y y y n n n n 169 200 = n := by decide
theorem absoluteFirst : grant90A y y y y y y y y 1 1 = n := by decide
theorem lifeReading : initial463 y n n n n n y n y (some 12) 12 26 = (y,n) := by decide
theorem reserved : budget463 y n n 156 156 12 = y := by decide
theorem noCarry : carry463 n y = n := by decide
theorem rounding : halfHours463 31 = (1,2) := by decide
theorem completedButBarred : listedCase = (y,n) := by decide
theorem threeMembers : committee49A y y n n y y y y y (some 3) = y := by decide
theorem notEnough : committee49A y y n n y y y y y (some 2) = n := by decide
theorem normalRelease : education465 y n y y y n = y := by decide
theorem notAutomatic : policy477 y y y y n n n n n = (y,n,n,n) := by decide
theorem divisionReview : assignment478 .trainingDivision = (n,n,y,n,n) := by decide
theorem staffOnly : assignment478 .libraryStaff = (n,n,n,n,y) := by decide
theorem noDirector : responsible505 .treatmentDirector = (n,n) := by decide
theorem sunday : daily y y n = n := by decide
theorem postHoliday : daily y n y = n := by decide
theorem inmateHandling : outgoing y y y y y y y y y y (some 1) = (y,n) := by decide
theorem electronicMail : incoming n y y n n n n n n n (some 1) = (y,y,n) := by decide
theorem detentionOnly : incoming n n n n n n y y n n (some 0) = (n,y,n) := by decide
theorem publication : incoming n n n n n y y y n n (some 0) = (y,y,y) := by decide
theorem differentHolds : heldCrossrefs n n y = (n,y,n,n) := by decide
theorem normalPostal : postalRoute n n y n = n := by decide
theorem fourth : postage481 y y n n n 4 100 = (n,n) := by decide
theorem courtOfficial : postage481 y y y y y 4 200 = (y,y) := by decide
theorem annualUnknown : annual761 y n none = none := by decide
theorem noConflict : cancel900 .policy y y y y y n = n := by decide
theorem futureOrder : cancel900 .order n y y y y y = n := by decide
theorem overRange : countyPurpose 980 y y y = (n,n,n) := by decide
theorem externalRight : disclaimer 900 .procedural n y = (y,y,n,n) := by decide
theorem consultation : standards1A y y n y y = (n,y) := by decide
theorem deadline : dateSample = (y,y,y) := by decide
theorem suffolk : petition1B {suffolkHouse := y} = (n,n,n) := by decide
theorem suffolkSpecial : petition1B {suffolkHouse := y, sheriff := n, countyCommissioners := n, bostonCommissioner := y} = (y,y,y) := by decide
theorem tooSoon : petition1B {reasonableTimeSinceNotice := n} = (y,n,n) := by decide
theorem ambiguousCounty : petition1B {suffolkHouse := none} = (none,none,none) := by decide
theorem noPriorOrder (county committed housed care inconsistent : T) :
    cancel900 .order n county committed housed care inconsistent = n := by
  have h (v : T) : both n v = n := by
    cases v with
    | none => rfl
    | some w => cases w <;> rfl
  simp only [cancel900,every,List.foldr,h]
  rfl
theorem sevenDayBound (a z : Nat) (h : 168 < a) :
    grant90A y y y y n n n n a z = n := by
  simp [grant90A,money,Nat.not_le_of_lt h,every,both,n,y,alt,neg]
def bit (m j : Nat) := some (m.testBit j)
def digit (x : T) := match x with | some true => "1" | some false => "0" | none => "?"
def linked : List (Nat × T) := [
  (920,same (scope453 y n y) (y)),
  (921,same (disclaimer 453 .privateAction y n) ((y,y,n,y))),
  (923,same (cadre y y y y y n) (n)),
  (924,same (establish453 y y n) (n)),
  (925,same (minimum453 y y .addedList) (y)),
  (926,same (posting453 n y y n (some 60)) ((y,y))),
  (953,same (cites 460 .b) ((true,false))),
  (958,same (criteria460 n n n n n y n n) ((y,n))),
  (959,same (referral460 y y y y y y n (some 49)) ((y,n))),
  (962,same (return460 y n n y y) ((y,y))),
  (963,same (timing460 y n n y) (y)),
  (964,same (status460 y y n) ((y,y))),
  (965,same (suspension y y n (some 48)) (y)),
  (968,same (isPreserved 460) (n)),
  (970,same (cites 462 .s97B) ((true,true))),
  (972,same (foreignCase) ((y,n,none))),
  (974,same (foreign462 y y) (y)),
  (975,same (notice462 y y n) ((y,n,y))),
  (976,same (request462 y y y n y) (y)),
  (977,same (initiate462 y n) (n)),
  (978,same (review462 y y y y y n (some 30)) ((y,y,y,n,y))),
  (979,same (decide462 y y n y y y y y) ((y,n,n))),
  (980,same (sentence462 y y) ((n,y))),
  (982,same (suspension y y n (some 49)) (n)),
  (983,same (staff462 y n y) ((y,y))),
  (984,same (audit462 n y y y y y n) (n)),
  (985,same (isPreserved 462) (y)),
  (989,same (cites 463 .s90A) ((true,true))),
  (992,same (initial463 n n y n n n y n y none 5 10) ((y,y))),
  (993,same (budget463 y n n 157 157 11) (n)),
  (1036,same (cites 465 .q) ((true,false))),
  (1041,same (education465 n y n y y n) (n)),
  (1070,same (disclaimer 477 .substantive n n) ((y,n,y,n))),
  (1071,same (cites 477 .c) ((true,true))),
  (1073,same (participant477 y n y) (y)),
  (1076,same (policy477 y y y y y y y y y) ((y,y,n,y))),
  (1083,same (disclaimer 477 .privateAction n y) ((y,y,n,n))),
  (1096,same (performance478 y y n y y y y y y) ((n,y,y))),
  (1101,same (mailScope y y y y) (n)),
  (1104,same (mailPolicy y y y y n) (n)),
  (1105,same (heldCrossrefs y n n) ((y,n,n,n))),
  (1106,same (unlimited481 n) ((y,y))),
  (1107,same (postage481 y y n n n 3 100) ((y,n))),
  (1120,same (modify481 17 y y y) (n)),
  (1222,same (responsible505 .divisionHead) ((y,y))),
  (1257,same (annual761 n y y) (y)),
  (1258,same (sever 761 .clause .sentence y y n n n y) (n)),
  (1259,same (countyPurpose 979 y y n) ((y,y,n))),
  (1260,same (cancel900 .directive y y n y y y) (y)),
  (1261,same (cites 900 .c) ((false,true))),
  (1262,same (isPreserved 900) (y)),
  (1263,same (codes900 y y y) (n)),
  (1264,same (local900 y y n y) (n)),
  (1265,same (equal900 y n y) (y)),
  (1266,same (countyPurpose 900 y n y) ((n,y,y))),
  (1267,same (access900 y y y y y n) (n)),
  (1268,same (staff900 n y) ((n,y))),
  (1269,same (review900 y y y y y y y y n) (n))]
def check : IO Unit := do
  for (idx,z) in linked do
    unless z == y do throw (IO.userError s!"row {idx}")
    if [953,970,989,1036,1071,1083].contains idx then IO.println s!"OTHER {idx}"
    else IO.println s!"LAW {idx}"
  let mut s := ""
  for m in [:256] do
    let (rejected,hearing,must) := decide462 (bit m 0) (bit m 1) (bit m 2) (bit m 3) (bit m 4) (bit m 5) (bit m 6) (bit m 7)
    s := s ++ digit rejected ++ digit hearing ++ digit must
  IO.println ("REVIEW " ++ s)
#eval check
end Corrections

#print axioms Corrections.row920
#print axioms Corrections.row921
#print axioms Corrections.row923
#print axioms Corrections.row924
#print axioms Corrections.row925
#print axioms Corrections.row926
#print axioms Corrections.row953
#print axioms Corrections.row958
#print axioms Corrections.row959
#print axioms Corrections.row962
#print axioms Corrections.row963
#print axioms Corrections.row964
#print axioms Corrections.row965
#print axioms Corrections.row968
#print axioms Corrections.row970
#print axioms Corrections.row972
#print axioms Corrections.row974
#print axioms Corrections.row975
#print axioms Corrections.row976
#print axioms Corrections.row977
#print axioms Corrections.row978
#print axioms Corrections.row979
#print axioms Corrections.row980
#print axioms Corrections.row982
#print axioms Corrections.row983
#print axioms Corrections.row984
#print axioms Corrections.row985
#print axioms Corrections.row989
#print axioms Corrections.row992
#print axioms Corrections.row993
#print axioms Corrections.row1036
#print axioms Corrections.row1041
#print axioms Corrections.row1070
#print axioms Corrections.row1071
#print axioms Corrections.row1073
#print axioms Corrections.row1076
#print axioms Corrections.row1083
#print axioms Corrections.row1096
#print axioms Corrections.row1101
#print axioms Corrections.row1104
#print axioms Corrections.row1105
#print axioms Corrections.row1106
#print axioms Corrections.row1107
#print axioms Corrections.row1120
#print axioms Corrections.row1222
#print axioms Corrections.row1257
#print axioms Corrections.row1258
#print axioms Corrections.row1259
#print axioms Corrections.row1260
#print axioms Corrections.row1261
#print axioms Corrections.row1262
#print axioms Corrections.row1263
#print axioms Corrections.row1264
#print axioms Corrections.row1265
#print axioms Corrections.row1266
#print axioms Corrections.row1267
#print axioms Corrections.row1268
#print axioms Corrections.row1269
#print axioms Corrections.scopeOnlyMale
#print axioms Corrections.mixedCamp
#print axioms Corrections.lifeBoundary
#print axioms Corrections.lifeShort
#print axioms Corrections.post61
#print axioms Corrections.slotDistinct
#print axioms Corrections.diploma
#print axioms Corrections.expired
#print axioms Corrections.waived
#print axioms Corrections.notWaived
#print axioms Corrections.transport
#print axioms Corrections.stateToFederal
#print axioms Corrections.complete
#print axioms Corrections.sentenceInverse
#print axioms Corrections.noJudgment
#print axioms Corrections.notAnother
#print axioms Corrections.notApplicable
#print axioms Corrections.dual
#print axioms Corrections.singleUS
#print axioms Corrections.approved
#print axioms Corrections.notWritten
#print axioms Corrections.pendingAppeal
#print axioms Corrections.oneYear
#print axioms Corrections.onAnniversary
#print axioms Corrections.lateSchedule
#print axioms Corrections.raised
#print axioms Corrections.medical
#print axioms Corrections.fourteenDays
#print axioms Corrections.rollingExcess
#print axioms Corrections.singleExcess
#print axioms Corrections.absoluteFirst
#print axioms Corrections.lifeReading
#print axioms Corrections.reserved
#print axioms Corrections.noCarry
#print axioms Corrections.rounding
#print axioms Corrections.completedButBarred
#print axioms Corrections.threeMembers
#print axioms Corrections.notEnough
#print axioms Corrections.normalRelease
#print axioms Corrections.notAutomatic
#print axioms Corrections.divisionReview
#print axioms Corrections.staffOnly
#print axioms Corrections.noDirector
#print axioms Corrections.sunday
#print axioms Corrections.postHoliday
#print axioms Corrections.inmateHandling
#print axioms Corrections.electronicMail
#print axioms Corrections.detentionOnly
#print axioms Corrections.publication
#print axioms Corrections.differentHolds
#print axioms Corrections.normalPostal
#print axioms Corrections.fourth
#print axioms Corrections.courtOfficial
#print axioms Corrections.annualUnknown
#print axioms Corrections.noConflict
#print axioms Corrections.futureOrder
#print axioms Corrections.overRange
#print axioms Corrections.externalRight
#print axioms Corrections.consultation
#print axioms Corrections.deadline
#print axioms Corrections.suffolk
#print axioms Corrections.suffolkSpecial
#print axioms Corrections.tooSoon
#print axioms Corrections.ambiguousCounty
#print axioms Corrections.noPriorOrder
#print axioms Corrections.sevenDayBound
