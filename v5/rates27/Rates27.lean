import Std
namespace Rates27

-- 101 CMR 305, source 162
def psychAssociate (training masters doctorate participation : Bool) (qualifiedYears internship : Nat) := training && masters && doctorate && participation && decide (2 ≤ qualifiedYears + internship)
theorem psychAssociateCase : psychAssociate true true true true 1 1 ∧ ¬psychAssociate true true false true 2 1 := by decide

-- 101 CMR 306, source 167
def multiFamily (jointVisit authorized : Bool) (families : List (Nat × Bool)) := jointVisit && authorized && decide (2 ≤ families.length) && families.all (fun p => decide (2 ≤ p.1) && p.2)
theorem multiFamilyCase : multiFamily true true [(2,true),(2,true)] ∧ ¬multiFamily true true [(3,true),(1,true)] ∧ ¬multiFamily true true [(2,true),(2,false)] := by decide

-- 101 CMR 309, source 177
def agreement (surrogate soleManagement trainingType frequency : Bool) := (surrogate || soleManagement) && trainingType && frequency
theorem agreementCase : ¬agreement false false true true ∧ ¬agreement true false true false ∧ agreement false true true true := by decide

-- 101 CMR 310, source 189
def adultDay (minutes : Nat) := (decide (minutes > 180), decide (minutes > 360))
theorem adultDayCase : adultDay 180 = (false,false) ∧ adultDay 360 = (true,false) ∧ adultDay 361 = (true,true) := by decide

-- 101 CMR 312, source 194
def separateListing (component independent immediateRelation : Bool) := component && independent && !immediateRelation
theorem separateListingCase : separateListing true true false ∧ ¬separateListing true true true := by decide

-- 101 CMR 315, source 205
def consultNotes (requestNeed opinionOrders communicated tookOver : Bool) := (requestNeed && opinionOrders && communicated, tookOver)
theorem consultNotesCase : consultNotes true true true true = (true,true) ∧ consultNotes true true false false = (false,false) := by decide

-- 101 CMR 317, source 217
def cans (psychiatrist nurseSpecialist massHealth interview complete : Bool) (age : Nat) := (psychiatrist || nurseSpecialist) && massHealth && interview && complete && decide (age < 21)
theorem cansCase : cans false true true true true 20 ∧ ¬cans true false true true true 21 ∧ ¬cans true false true false true 17 := by decide

-- 101 CMR 319, source 226
def doulaGate (purchaseConditions massHealth rules463 rules450 : Bool) := purchaseConditions && (!massHealth || (rules463 && rules450))
theorem doulaGateCase : doulaGate true false false false ∧ ¬doulaGate true true true false ∧ doulaGate true true true true := by decide

-- 101 CMR 323, source 250
def binaural (oneEach sameProvider : Bool) (months : Nat) := oneEach && sameProvider && decide (months ≤ 6)
theorem binauralCase : binaural true true 6 ∧ ¬binaural true true 7 ∧ ¬binaural false true 5 := by decide

-- 101 CMR 327, source 265
def supplement (eligible funded approvedNotice : Bool) (approval quarterEnd : Nat) := if eligible && funded && approvedNotice then some (max (approval + 180) quarterEnd) else none
theorem supplementCase : supplement true true false 10 70 = none ∧ supplement true true true 10 70 = some 190 ∧ supplement true true true 10 250 = some 250 := by decide

-- 101 CMR 345, source 319
def filingExtension (exceptional prevents : Bool) (request due length : Nat) := exceptional && prevents && decide (request ≤ due ∧ length ≤ 15)
theorem filingExtensionCase : filingExtension true true 30 30 15 ∧ ¬filingExtension true true 31 30 1 ∧ ¬filingExtension true false 29 30 5 := by decide

-- 101 CMR 346, source 323
def caseWeek (enrolled : Bool) (visits : List Nat) := enrolled && decide (visits.sum ≤ 60) && visits.all (fun m => decide (15 ≤ m))
theorem caseWeekCase : caseWeek true [15,45] ∧ ¬caseWeek true [14,46] ∧ ¬caseWeek false [30] := by decide

-- 101 CMR 348, source 333
def reengage (noIntervalUse sustained priorClaim : Bool) (day : Nat) := noIntervalUse && sustained && !priorClaim && decide (45 ≤ day)
theorem reengageCase : reengage true true false 45 ∧ ¬reengage true true false 44 ∧ ¬reengage true true true 50 := by decide

-- 101 CMR 349, source 338
def assessmentHours (prior professionals hours : Nat) := decide (prior + professionals * hours ≤ 10)
theorem assessmentHoursCase : assessmentHours 7 3 1 ∧ ¬assessmentHours 8 3 1 ∧ assessmentHours 8 1 1 := by decide

-- 101 CMR 352, source 355
def billWeeks (days : List Nat) := (days.map (fun d => d / 7)).eraseDups.length
theorem billWeeksCase : billWeeks [6,7] = 2 ∧ billWeeks [7,8] = 1 ∧ billWeeks [] = 0 := by decide

-- 101 CMR 358, source 375
def behaviorEligibility (authorized participation statutory full part : Bool) := (authorized && participation, statutory && (full || part))
theorem behaviorEligibilityCase : behaviorEligibility true false true false true = (false,true) ∧ behaviorEligibility true true false true false = (true,false) := by decide

-- 101 CMR 359, source 379
def abiAdaptation (abiRH shared24 : Bool) := abiRH && shared24
theorem abiAdaptationCase : ¬abiAdaptation true false ∧ abiAdaptation true true := by decide

-- 101 CMR 361, source 385
def holiday (actualOfficial shiftedFromWeekend : Bool) := (actualOfficial, shiftedFromWeekend && !actualOfficial)
theorem holidayCase : holiday true false = (true,false) ∧ holiday false true = (false,true) ∧ holiday true true = (true,false) := by decide

-- 101 CMR 410, source 397
def integratedJob (community integrated employerPays wageMatch benefitMatch : Bool) := community && integrated && employerPays && wageMatch && benefitMatch
theorem integratedJobCase : ¬integratedJob true true true true false ∧ integratedJob true true true true true := by decide

-- 101 CMR 412, source 407
def familyFlex (available stipend reimbursement directed qualified : Bool) := available && (stipend || reimbursement || (directed && qualified))
theorem familyFlexCase : familyFlex true true false false false ∧ ¬familyFlex true false false true false ∧ ¬familyFlex false true false false false := by decide

-- 101 CMR 413, source 412
def residentialYouth (age : Nat) (assessed courtDYS hardware staff : Bool) := decide (12 ≤ age ∧ age ≤ 20) && assessed && courtDYS && (hardware || staff)
theorem residentialYouthCase : residentialYouth 20 true true false true ∧ ¬residentialYouth 21 true true true true ∧ ¬residentialYouth 16 true false true true := by decide

-- 101 CMR 414, source 417
def network (trained sixDay emergency24 : Bool) := trained && sixDay && emergency24
theorem networkCase : ¬network true true false ∧ network true true true := by decide

-- 101 CMR 415, source 422
def activeTreatment (nursingFacility improve maintain selfDirection preventRegression : Bool) := nursingFacility && (improve || maintain) && selfDirection && preventRegression
theorem activeTreatmentCase : activeTreatment true false true true true ∧ ¬activeTreatment true true false true false := by decide

-- 101 CMR 417, source 432
def asap (qualifyingEntity designated contracted interagency : Bool) := qualifyingEntity && designated && contracted && interagency
theorem asapCase : ¬asap true true false true ∧ asap true true true true := by decide

-- 101 CMR 418, source 437
def youthBands (age : Nat) := (decide (13 ≤ age ∧ age ≤ 17), decide (16 ≤ age ∧ age ≤ 20))
theorem youthBandsCase : youthBands 16 = (true,true) ∧ youthBands 17 = (true,true) ∧ youthBands 18 = (false,true) := by decide

-- 101 CMR 419, source 442
def transportLast (publicT para privateT : Bool) := publicT && para && privateT
theorem transportLastCase : ¬transportLast true false true ∧ transportLast true true true := by decide

-- 101 CMR 420, source 447
def adultResidential (adult extendedOvernight supports subject71 : Bool) := adult && extendedOvernight && supports && !subject71
theorem adultResidentialCase : adultResidential true true true false ∧ ¬adultResidential true true true true := by decide

-- 101 CMR 421, source 452
def relapseHousing (risk mental substance : Bool) := risk && mental && substance
theorem relapseHousingCase : ¬relapseHousing true true false ∧ relapseHousing true true true := by decide

-- 101 CMR 422, source 457
def independentTech (severe functional selection acquisition useDevice : Bool) := severe && functional && (selection || acquisition || useDevice)
theorem independentTechCase : independentTech true true true false false ∧ ¬independentTech true false true true true := by decide

-- 101 CMR 423, source 462
def homeSupport (necessary group24 room upkeep : Bool) := necessary && !(group24 || room || upkeep)
theorem homeSupportCase : homeSupport true false false false ∧ ¬homeSupport true false true false ∧ ¬homeSupport true true false false := by decide

-- 101 CMR 424, source 467
def tap (age : Nat) (specialEducation : Bool) := specialEducation && decide (14 ≤ age ∧ age ≤ 22)
theorem tapCase : tap 22 true ∧ ¬tap 23 true ∧ ¬tap 16 false := by decide

-- 101 CMR 425, source 472
def ypp (accepted : Bool) (hours employedDays : Nat) (contractMet : Bool) := (accepted && decide (40 ≤ hours), contractMet && decide (30 ≤ employedDays))
theorem yppCase : ypp true 40 29 true = (true,false) ∧ ypp true 40 30 false = (true,false) ∧ ypp true 40 30 true = (true,true) := by decide

-- 101 CMR 426, source 477
def intensiveLocation (specialModel referred designated : Bool) := specialModel && referred && designated
theorem intensiveLocationCase : ¬intensiveLocation true true false ∧ intensiveLocation true true true := by decide

-- 101 CMR 427, source 482
def alternativeLockup (juvenile police statusOffense nonviolentDelinquency nonsecure : Bool) := juvenile && police && (statusOffense || nonviolentDelinquency) && nonsecure
theorem alternativeLockupCase : alternativeLockup true true true false true ∧ ¬alternativeLockup true false false true true := by decide

-- 101 CMR 428, source 487
def livingRoutes (selfIdentifies peer seekingEmployment vocational : Bool) := (selfIdentifies && peer, seekingEmployment && vocational)
theorem livingRoutesCase : livingRoutes true true false true = (true,false) ∧ livingRoutes false false true true = (false,true) := by decide

-- 101 CMR 429, source 492
def housingFlex (survivor ineligible exhausted current permanent : Bool) := survivor && (ineligible || exhausted) && (current || permanent)
theorem housingFlexCase : housingFlex true false true true false ∧ housingFlex true true false false true ∧ ¬housingFlex true false false true true := by decide

-- 101 CMR 430, source 497
def gle (beds : Nat) (staff24 admission facilityLicense : Bool) := decide (beds = 5) && staff24 && admission && facilityLicense
theorem gleCase : ¬gle 5 true true false ∧ ¬gle 5 true false true ∧ gle 5 true true true := by decide

-- 101 CMR 431, source 502
def respite (short community personCentered site mobile : Bool) := short && community && personCentered && (site || mobile)
theorem respiteCase : respite true true true false true ∧ ¬respite false true true true false := by decide

-- 101 CMR 432, source 507
def icEvidence (designated invoice tuition market : Bool) := designated && (invoice || tuition || market)
theorem icEvidenceCase : icEvidence true false true false ∧ ¬icEvidence false true true true := by decide

-- 101 CMR 449, source 522
def workforceScope (covered government stateAide homemaker listedWaiver : Bool) := covered && government && (stateAide || (homemaker && listedWaiver))
theorem workforceScopeCase : workforceScope true true true false false ∧ ¬workforceScope true true false true false := by decide

-- 101 CMR 451, source 528
def comprehensive (team planned response24 : Bool) := team && planned && response24
theorem comprehensiveCase : ¬comprehensive true true false ∧ comprehensive true true true := by decide

-- 101 CMR 512, source 533
def patientDay (admit discharge ordinary hold leaveDay : Bool) := admit || (!discharge && (ordinary || hold || leaveDay))
theorem patientDayCase : patientDay true true false false false ∧ ¬patientDay false true true false false ∧ patientDay false false false true false := by decide

-- 101 CMR 514, source 543
def closure (closed acquired merged outstanding : Bool) (elapsed : Nat) := outstanding && (closed || acquired || merged) && decide (elapsed > 30)
theorem closureCase : closure false true false true 31 ∧ ¬closure false false true true 30 := by decide

-- 101 CMR 515, source 550
def partialCredit (payment current penalty : Nat) := (min current payment, min penalty (payment-current))
theorem partialCreditCase : partialCredit 99 100 20 = (99,0) ∧ partialCredit 112 100 20 = (100,12) := by decide

-- 103 CMR 423, source 825
def protectiveLimit (pregnant unrelated personallyApproved : Bool) (initial : Nat) (extensions : List Nat) := !pregnant && unrelated && decide (initial ≤ 45 ∧ initial + extensions.sum ≤ 90) && extensions.all (fun d => personallyApproved && decide (d ≤ 15))
theorem protectiveLimitCase : protectiveLimit false true true 45 [15,15,15] ∧ ¬protectiveLimit false true true 45 [16] ∧ ¬protectiveLimit false true true 45 [15,15,15,1] := by decide

-- 103 CMR 424, source 842
def phaseOne (generalGate offHours officer risk pending nextDay : Bool) := (generalGate && offHours && officer && risk && pending, generalGate && offHours && officer && risk && pending && !nextDay)
theorem phaseOneCase : phaseOne true true true true true false = (true,true) ∧ phaseOne true false true true true true = (false,false) := by decide

-- 103 CMR 471, source 1059
def faithSwitch (prior simultaneous : Nat) (written : Bool) := written && decide (prior = 0 ∧ simultaneous ≤ 1)
theorem faithSwitchCase : faithSwitch 0 1 true ∧ ¬faithSwitch 1 1 true ∧ ¬faithSwitch 0 2 true := by decide

-- 103 CMR 485, source 1170
def boundaries (training approval : Nat) := decide (training < approval)
theorem boundariesCase : boundaries 5 6 ∧ ¬boundaries 6 6 ∧ ¬boundaries 7 6 := by decide

-- 103 CMR 910, source 1303
def manual (allStaff distribution reviewed needed updated : Bool) := allStaff && distribution && reviewed && (!needed || updated)
theorem manualCase : manual true true true false false ∧ ¬manual true true false true true ∧ ¬manual false true true true true := by decide

-- 103 CMR 911, source 1315
def transaction (permitted staffApproval : Bool) := permitted && staffApproval
theorem transactionCase : ¬transaction true false ∧ ¬transaction false true ∧ transaction true true := by decide

-- 104 CMR 26, source 1494
def unitPart (direct contract inside governed : Bool) := (direct || contract) && inside && governed
theorem unitPartCase : unitPart false true true true ∧ ¬unitPart true false true false := by decide

-- 105 CMR 120, source 1661
def review (annual : Bool) (retained : Nat) (deficiency corrected : Bool) := annual && decide (3 ≤ retained) && (!deficiency || corrected)
theorem reviewCase : review true 3 false false ∧ ¬review true 3 true false ∧ ¬review false 4 false false := by decide

-- 105 CMR 125, source 2191
def radiology (days : Nat) (imposed : Bool) (sinceFinal : Nat) := (days*100000, imposed && decide (30 < sinceFinal))
theorem radiologyCase : radiology 2 true 30 = (200000,false) ∧ radiology 2 true 31 = (200000,true) := by decide

-- 105 CMR 141, source 2619
def recordRetention (deathOrDischarge : Option Nat) (todayYear : Nat) := deathOrDischarge.map (fun y => decide (todayYear < y + 7))
theorem recordRetentionCase : recordRetention (some 2020) 2026 = some true ∧ recordRetention none 2026 = none ∧ recordRetention (some 2020) 2027 = some false := by decide

-- 105 CMR 164, source 3027
def clinicHours (total outside satelliteOpen satelliteStaff : Nat) := (decide (total = 40 ∧ 7 ≤ outside ∧ outside ≤ total),decide (20 ≤ satelliteOpen ∧ 40 < satelliteStaff))
theorem clinicHoursCase : clinicHours 40 7 20 40 = (true,false) ∧ clinicHours 40 6 20 41 = (false,true) := by decide

-- 105 CMR 201, source 3426
def returnBar (head suspected signs unconscious sameDay clearance authorization : Bool) := (head || suspected || signs || unconscious) && (sameDay || !(clearance && authorization))
theorem returnBarCase : returnBar false false false true true true true ∧ returnBar false true false false false true false ∧ ¬returnBar true false false false false true true := by decide

-- 105 CMR 210, source 3459
def schoolOrders (telephone change verbal nurse confirmed : Bool) (schoolDays : Nat) := (!(telephone || change) || nurse) && (!verbal || (confirmed && decide (schoolDays ≤ 3)))
theorem schoolOrdersCase : schoolOrders true false true true true 3 ∧ ¬schoolOrders true false true true true 4 ∧ ¬schoolOrders false true false false true 1 := by decide

-- 105 CMR 270, source 3527
def residualDeadline (allWrittenRequest : Option Nat) := min 192 (allWrittenRequest.getD 180 + 12)
theorem residualDeadlineCase : residualDeadline none = 192 ∧ residualDeadline (some 12) = 24 ∧ residualDeadline (some 188) = 192 := by decide

-- 105 CMR 432, source 3955
def earlyAction (approved healthBoard department writtenEmergency : Bool) := approved || ((healthBoard || department) && writtenEmergency)
theorem earlyActionCase : earlyAction false true false true ∧ ¬earlyAction false true false false ∧ ¬earlyAction false false false true := by decide

-- 105 CMR 450, source 4080
def bedroom (occupants gross belowEight : Nat) := decide (0 < occupants ∧ belowEight ≤ gross ∧ (if occupants = 1 then 70 else 50*occupants) ≤ gross - belowEight)
theorem bedroomCase : bedroom 1 70 0 ∧ ¬bedroom 1 70 1 ∧ bedroom 2 110 10 ∧ ¬bedroom 2 110 11 := by decide

-- 105 CMR 451, source 4117
def padDue (months : Nat) (needed : Bool) := needed || decide (3 ≤ months)
theorem padDueCase : padDue 1 true ∧ ¬padDue 2 false ∧ padDue 3 false := by decide

-- 105 CMR 722, source 4518
def waiver (hardship spirit risk limitsCare documents : Bool) := hardship && spirit && !risk && !limitsCare && documents
theorem waiverCase : waiver true true false false true ∧ ¬waiver true true false true true ∧ ¬waiver true true false false false := by decide

-- 105 CMR 724, source 4524
def panelFiles (physicians : Nat) (appointed timely advised filed copied : Bool) := decide (physicians = 3) && appointed && timely && advised && filed && copied
theorem panelFilesCase : panelFiles 3 true true true true true ∧ ¬panelFiles 3 true true true true false ∧ ¬panelFiles 2 true true true true true := by decide

-- 105 CMR 802, source 4556
def correction (submitted received today : Nat) (timelyReply : Bool) := (decide (submitted ≤ 10), !timelyReply && decide (received + 10 < today))
theorem correctionCase : correction 10 12 21 false = (true,false) ∧ correction 10 12 23 false = (true,true) ∧ correction 10 12 23 true = (true,false) := by decide

-- 105 CMR 803, source 4576
def contactHours (qualified : Bool) (blocks : List Nat) := qualified && decide (12 ≤ (blocks.map (fun n => n/50)).sum)
theorem contactHoursCase : contactHours true [300,300] ∧ ¬contactHours true [299,301] ∧ ¬contactHours false [600] := by decide

-- 106 CMR 704, source 5107
def grant (nonmonthly change verified shortfall : Bool) := (nonmonthly,!change,verified && shortfall)
theorem grantCase : grant true false true true = (true,true,true) ∧ grant false true false true = (false,false,false) := by decide

theorem partialInvariant (p a b : Nat) (h : p ≤ a+b) :
    (partialCredit p a b).1 + (partialCredit p a b).2 = p := by
  simp [partialCredit]
  omega

theorem penaltyLast (p a b : Nat) :
    0 < (partialCredit p a b).2 ↔ a < p ∧ 0 < b := by
  simp [partialCredit]
  omega

def deadlineAfterLater (approval quarterEnd : Nat) := max approval quarterEnd + 180
theorem laterDifference (a q : Nat) :
    max (a+180) q < deadlineAfterLater a q ↔ a < q := by
  unfold deadlineAfterLater
  omega

theorem intervalOverlap (age : Nat) :
    ((youthBands age).1 && (youthBands age).2) = true ↔ age = 16 ∨ age = 17 := by
  simp [youthBands]
  omega

theorem validExtension (e due requested len : Nat) (h : filingExtension true true requested due len = true)
    (used : e ≤ due + len) : e ≤ due + 15 := by
  simp [filingExtension] at h
  omega

theorem overlapDaily (m : Nat) :
    (adultDay m).2 = true → (adultDay m).1 = true := by
  simp [adultDay]
  omega

theorem hoursForThree (prior duration : Nat) :
    assessmentHours prior 3 duration = true ↔ prior ≤ 10 ∧ duration ≤ (10-prior)/3 := by
  simp [assessmentHours]
  omega

theorem weeklyConstraint (a b c d e : Nat) :
    caseWeek true [a,b,c,d,e] = false := by
  simp [caseWeek]
  omega

theorem noApprovalExpansion (initial : Nat) (xs : List Nat)
    (ok : protectiveLimit false true true initial xs = true) : initial + xs.sum ≤ 90 := by
  simp [protectiveLimit] at ok
  omega

theorem areaFloor (n gross low : Nat) (many : 2 ≤ n) :
    bedroom n gross low = true ↔ low + 50*n ≤ gross := by
  have h : n ≠ 1 := by omega
  simp [bedroom,h]
  omega

theorem earliestCeiling (r : Nat) :
    residualDeadline (some r) ≤ 192 ∧ residualDeadline (some r) ≤ r+12 := by
  simp [residualDeadline]
  omega

theorem noSameDay (a b c d e f : Bool) (trigger : (a || b || c || d) = true) :
    returnBar a b c d true e f = true := by simp [returnBar,trigger]

theorem minimumTraining (x y : Nat) (h : contactHours true [x,y] = true) :
    600 ≤ x+y := by
  simp [contactHours] at h
  omega

theorem supportExclusions (needed room upkeep : Bool) :
    homeSupport needed true room upkeep = false := by simp [homeSupport]

theorem unavailableFunds (a b c d : Bool) :
    familyFlex false a b c d = false := by simp [familyFlex]

theorem lateNoResponse (s r today : Nat) (submitted : s ≤ 10) (delivery : r = s)
    (now : 20 < today) :
    correction s r today false = (true,true) := by
  simp [correction]
  omega

end Rates27

#print axioms Rates27.psychAssociateCase
#print axioms Rates27.multiFamilyCase
#print axioms Rates27.agreementCase
#print axioms Rates27.adultDayCase
#print axioms Rates27.separateListingCase
#print axioms Rates27.consultNotesCase
#print axioms Rates27.cansCase
#print axioms Rates27.doulaGateCase
#print axioms Rates27.binauralCase
#print axioms Rates27.supplementCase
#print axioms Rates27.filingExtensionCase
#print axioms Rates27.caseWeekCase
#print axioms Rates27.reengageCase
#print axioms Rates27.assessmentHoursCase
#print axioms Rates27.billWeeksCase
#print axioms Rates27.behaviorEligibilityCase
#print axioms Rates27.abiAdaptationCase
#print axioms Rates27.holidayCase
#print axioms Rates27.integratedJobCase
#print axioms Rates27.familyFlexCase
#print axioms Rates27.residentialYouthCase
#print axioms Rates27.networkCase
#print axioms Rates27.activeTreatmentCase
#print axioms Rates27.asapCase
#print axioms Rates27.youthBandsCase
#print axioms Rates27.transportLastCase
#print axioms Rates27.adultResidentialCase
#print axioms Rates27.relapseHousingCase
#print axioms Rates27.independentTechCase
#print axioms Rates27.homeSupportCase
#print axioms Rates27.tapCase
#print axioms Rates27.yppCase
#print axioms Rates27.intensiveLocationCase
#print axioms Rates27.alternativeLockupCase
#print axioms Rates27.livingRoutesCase
#print axioms Rates27.housingFlexCase
#print axioms Rates27.gleCase
#print axioms Rates27.respiteCase
#print axioms Rates27.icEvidenceCase
#print axioms Rates27.workforceScopeCase
#print axioms Rates27.comprehensiveCase
#print axioms Rates27.patientDayCase
#print axioms Rates27.closureCase
#print axioms Rates27.partialCreditCase
#print axioms Rates27.protectiveLimitCase
#print axioms Rates27.phaseOneCase
#print axioms Rates27.faithSwitchCase
#print axioms Rates27.boundariesCase
#print axioms Rates27.manualCase
#print axioms Rates27.transactionCase
#print axioms Rates27.unitPartCase
#print axioms Rates27.reviewCase
#print axioms Rates27.radiologyCase
#print axioms Rates27.recordRetentionCase
#print axioms Rates27.clinicHoursCase
#print axioms Rates27.returnBarCase
#print axioms Rates27.schoolOrdersCase
#print axioms Rates27.residualDeadlineCase
#print axioms Rates27.earlyActionCase
#print axioms Rates27.bedroomCase
#print axioms Rates27.padDueCase
#print axioms Rates27.waiverCase
#print axioms Rates27.panelFilesCase
#print axioms Rates27.correctionCase
#print axioms Rates27.contactHoursCase
#print axioms Rates27.grantCase
#print axioms Rates27.partialInvariant
#print axioms Rates27.penaltyLast
#print axioms Rates27.laterDifference
#print axioms Rates27.intervalOverlap
#print axioms Rates27.validExtension
#print axioms Rates27.overlapDaily
#print axioms Rates27.hoursForThree
#print axioms Rates27.weeklyConstraint
#print axioms Rates27.noApprovalExpansion
#print axioms Rates27.areaFloor
#print axioms Rates27.earliestCeiling
#print axioms Rates27.noSameDay
#print axioms Rates27.minimumTraining
#print axioms Rates27.supportExclusions
#print axioms Rates27.unavailableFunds
#print axioms Rates27.lateNoResponse
