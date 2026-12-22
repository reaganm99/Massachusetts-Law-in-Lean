import Std
namespace CivicRegs

-- 109 CMR 10, source 5468
def youthResearch (program detained committed deidentifiedAggregate publicRecord possibleHarm : Bool) := let covered := (program || detained || committed) && !(deidentifiedAggregate || publicRecord); (covered, covered && (detained || committed) && possibleHarm)
theorem youthResearchCase : youthResearch true false true false false true = (true,true) ∧ youthResearch false true false true false false = (false,false) := by decide

-- 109 CMR 2, source 5477
def reviewRequest (aggrieved violation parallel past written deliveredOrMailed : Bool) := aggrieved && violation && !parallel && !past && written && deliveredOrMailed
theorem reviewRequestCase : reviewRequest true true false false true true ∧ ¬reviewRequest true true false true true true := by decide

-- 109 CMR 3, source 5483
def youthCopy (age : Nat) (written selfRequest parent guardian lawyer consent : Bool) := written && (selfRequest || ((parent || guardian) && decide (age < 18)) || (lawyer && consent))
theorem youthCopyCase : youthCopy 17 true false true false false false ∧ ¬youthCopy 18 true false true false false false ∧ youthCopy 18 true false false false true true := by decide

-- 109 CMR 4, source 5490
def rrt (businessDays : Nat) (heardOpportunity written evidence : Bool) := heardOpportunity && written && evidence && decide (businessDays ≤ 5)
theorem rrtCase : rrt 5 true true true ∧ ¬rrt 6 true true true ∧ ¬rrt 4 false true true := by decide

-- 109 CMR 5, source 5494
def confinement (punitive watch safety failed shortest management unavailable necessary : Bool) := !punitive && !watch && ((safety && failed && shortest) || (management && unavailable && necessary))
theorem confinementCase : confinement false false false false false true true true ∧ ¬confinement true false true true true false false false ∧ ¬confinement false true true true true true true true := by decide

-- 109 CMR 6, source 5500
def restraintReview (collections reviews : Nat) (witnessed reported : Bool) := decide (collections ≥ 1 ∧ reviews ≥ 1) && (!witnessed || reported)
theorem restraintReviewCase : restraintReview 1 1 false false ∧ ¬restraintReview 1 1 true false := by decide

-- 109 CMR 7, source 5501
def pass (committed eligible approved commissioner annual : Bool) := (committed && eligible && approved, commissioner && annual)
theorem passCase : pass true true false true true = (false,true) ∧ pass true true true true false = (true,false) := by decide

-- 109 CMR 8, source 5514
def youthDecision (days : Nat) (advisement reasonable written evidence preponderance : Bool) := written && evidence && preponderance && (decide (days ≤ 2) || (advisement && reasonable))
theorem youthDecisionCase : youthDecision 3 true true true true true ∧ ¬youthDecision 3 false true true true true := by decide

-- 109 CMR 9, source 5521
def voluntaryEnd (department youth notice opportunity : Bool) := notice && (department || youth) && (!department || opportunity)
theorem voluntaryEndCase : voluntaryEnd false true true false ∧ ¬voluntaryEnd true false true false := by decide

-- 115 CMR 1, source 6053
def ddsScope (operated licensed certified contracted contrary : Bool) := !contrary && (operated || licensed || certified || contracted)
theorem ddsScopeCase : ddsScope false false false true false ∧ ¬ddsScope true true true true true := by decide

-- 115 CMR 10, source 6065
def expedited (privateOnly approvedMinor historical anonymousStatistics disapprove : Bool) := !disapprove && (privateOnly || approvedMinor || historical || anonymousStatistics)
theorem expeditedCase : expedited false false true false false ∧ ¬expedited true true true true true := by decide

-- 115 CMR 12, source 6078
def conditionalHire (cori scheduled pending urgent : Bool) (days : Nat) := cori && scheduled && pending && urgent && decide (days ≤ 60)
theorem conditionalHireCase : conditionalHire true true true true 60 ∧ ¬conditionalHire true true true true 61 ∧ ¬conditionalHire true false true true 2 := by decide

-- 115 CMR 13, source 6087
def incidentFault (reportable major verbal area immediate : Bool) := reportable && major && !(verbal && area && immediate)
theorem incidentFaultCase : incidentFault true true true true false ∧ ¬incidentFault true false false false false := by decide

-- 115 CMR 14, source 6100
def sds (participant budget termination : Bool) (days : Nat) := participant && (budget || termination) && decide (days ≤ 30)
theorem sdsCase : sds true true false 30 ∧ ¬sds true false true 31 := by decide

-- 115 CMR 2, source 6101
def intellectual (onset : Nat) (subaverage adaptive relatedConcurrent : Bool) := decide (onset < 18) && subaverage && adaptive && relatedConcurrent
theorem intellectualCase : intellectual 17 true true true ∧ ¬intellectual 18 true true true := by decide

-- 115 CMR 3, source 6103
def committeeTerm (priorConsecutive years : Nat) := decide (priorConsecutive < 2 ∧ years = 3)
theorem committeeTermCase : committeeTerm 1 3 ∧ ¬committeeTerm 2 3 := by decide

-- 115 CMR 4, source 6116
def representativeAccess (authorized requested relevant needsHelp : Bool) := let access := authorized && requested && relevant; (access, access && needsHelp)
theorem representativeAccessCase : representativeAccess true true false true = (false,false) ∧ representativeAccess true true true true = (true,true) := by decide

-- 115 CMR 5, source 6133
def stockViolation (community onSite prescribed : Bool) (days : Nat) := community && onSite && prescribed && decide (days > 30)
theorem stockViolationCase : stockViolation true true true 31 ∧ ¬stockViolation true true true 30 := by decide

-- 115 CMR 6, source 6155
def transferSilence (covered excluded noticeValid : Bool) (lead : Nat) (objectionInTime : Bool) := covered && !excluded && noticeValid && decide (45 ≤ lead) && !objectionInTime
theorem transferSilenceCase : transferSilence true false true 45 false ∧ ¬transferSilence true true true 45 false ∧ ¬transferSilence true false true 44 false := by decide

-- 115 CMR 7, source 6161
def residentialDrills (placement approvedAlternative quarterly : Bool) (night : Nat) := !placement && !approvedAlternative && (!quarterly || decide (night < 2))
theorem residentialDrillsCase : residentialDrills false false true 1 ∧ ¬residentialDrills false true true 1 := by decide

-- 115 CMR 8, source 6170
def deferLicense (partly missed followupAll : Bool) (allowed : Nat) := (partly && missed, partly && missed && followupAll && decide (allowed ≤ 60))
theorem deferLicenseCase : deferLicense true true false 60 = (true,false) ∧ deferLicense true true true 60 = (true,true) := by decide

-- 115 CMR 9, source 6199
def appealDays (days : Nat) := (decide (days ≤ 10), decide (days > 30))
theorem appealDaysCase : appealDays 10 = (true,false) ∧ appealDays 11 = (false,false) ∧ appealDays 30 = (false,false) ∧ appealDays 31 = (false,true) := by decide

-- 120 CMR 100, source 6273
def concurrent (servingMA addedMA expressConsecutive : Bool) := servingMA && addedMA && !expressConsecutive
theorem concurrentCase : concurrent true true false ∧ ¬concurrent true true true := by decide

-- 120 CMR 101, source 6274
def paroleHearing (jurisdiction : Bool) (sentenceDays hearing eligibility : Nat) := jurisdiction && decide (60 ≤ sentenceDays ∧ eligibility ≤ hearing)
theorem paroleHearingCase : paroleHearing true 60 12 12 ∧ ¬paroleHearing true 60 11 12 := by decide

-- 120 CMR 200, source 6285
def earlyHouse (compelling : Bool) (daysEarly : Nat) := (compelling && decide (1 ≤ daysEarly ∧ daysEarly ≤ 60), compelling && decide (60 < daysEarly))
theorem earlyHouseCase : earlyHouse true 60 = (true,false) ∧ earlyHouse true 61 = (false,true) ∧ earlyHouse false 20 = (false,false) := by decide

-- 120 CMR 300, source 6291
def feeBlock (assessed notified paid waived : Bool) := assessed && notified && !paid && !waived
theorem feeBlockCase : feeBlock true true false false ∧ ¬feeBlock true true false true := by decide

-- 120 CMR 301, source 6301
def quorum (total presentMembers : Nat) (_waived : Bool) := decide (total < 2*presentMembers ∧ presentMembers ≤ total)
theorem quorumCase : quorum 7 4 false ∧ ¬quorum 6 3 true := by decide

-- 120 CMR 302, source 6312
def cross (adverse examined crossAllowed cause : Bool) := adverse && (!examined || (!crossAllowed && !cause))
theorem crossCase : cross true true false false ∧ ¬cross true true false true := by decide

-- 120 CMR 303, source 6334
def waiver (notice written dated staffWitness : Bool) (months : Nat) := let valid := notice && written && dated && staffWitness; (valid, valid && decide (months ≤ 12))
theorem waiverCase : waiver true true true true 13 = (true,false) ∧ waiver true true true false 10 = (false,false) := by decide

-- 120 CMR 304, source 6341
def further (panelDenied fullInitial : Bool) (days : Nat) := panelDenied && !fullInitial && decide (days ≤ 30)
theorem furtherCase : further true false 30 ∧ ¬further true true 2 ∧ ¬further true false 31 := by decide

-- 120 CMR 400, source 6344
def dateChange (old newDay : Nat) := decide (old+14 ≤ newDay ∨ newDay+14 ≤ old)
theorem dateChangeCase : dateChange 20 6 ∧ dateChange 20 34 ∧ ¬dateChange 20 33 := by decide

-- 120 CMR 401, source 6350
def victimNotice (written phone : Bool) (lead : Nat) := (written || phone) && decide (30 ≤ lead)
theorem victimNoticeCase : victimNotice false true 30 ∧ ¬victimNotice true false 29 := by decide

-- 120 CMR 500, source 6357
def evaluation (written offender representative verified riskPerson riskFacility confidential deliberative : Bool) := written && (offender || (representative && verified)) && !(riskPerson || riskFacility || confidential || deliberative)
theorem evaluationCase : evaluation true true false false false false false false ∧ ¬evaluation true false true true false false false true := by decide

-- 120 CMR 700, source 6363
def termination (satisfactoryMonths totalMonths : Nat) (lowReduced moderateStandard clean noOpen compliant camp due : Bool) := due && ((decide (12 ≤ satisfactoryMonths) && (lowReduced || (moderateStandard && decide (120 ≤ totalMonths))) && clean && noOpen && compliant) || (camp && decide (4 ≤ satisfactoryMonths)))
theorem terminationCase : termination 4 4 false false false false true true true ∧ ¬termination 12 119 false true true true true false true ∧ termination 12 120 false true true true true false true := by decide

-- 120 CMR 900, source 6370
def pardonBar (submitted denied timedOut withinYear changed waiverGranted : Bool) := submitted && (denied || timedOut) && withinYear && !(changed && waiverGranted)
theorem pardonBarCase : pardonBar true false true true true false ∧ ¬pardonBar true true false true true true := by decide

-- 430 CMR 10, source 13626
def emac (liability : Bool) (fromSent fromDecision : Nat) := (liability && decide (fromSent ≤ 10), decide (fromDecision ≤ 30))
theorem emacCase : emac true 10 31 = (true,false) ∧ emac true 11 30 = (false,true) := by decide

-- 430 CMR 11, source 13636
def paymentChange (otherwiseEntitled redetermined changed : Bool) := otherwiseEntitled && !redetermined && changed
theorem paymentChangeCase : paymentChange true false true ∧ ¬paymentChange true true true := by decide

-- 430 CMR 12, source 13645
def seasonal (weeks lag : Nat) (written : Bool) := decide (20 ≤ weeks) && (!written || decide (5 < lag))
theorem seasonalCase : seasonal 20 6 true ∧ ¬seasonal 20 5 true ∧ ¬seasonal 19 6 false := by decide

-- 430 CMR 13, source 13653
def deferral (firstTotal deferred : Nat) (reports paidOther includesExcise : Bool) := reports && paidOther && !includesExcise && decide (3*deferred ≤ firstTotal ∧ 100*deferred ≤ 34*firstTotal)
theorem deferralCase : deferral 300 100 true true false ∧ ¬deferral 300 102 true true false ∧ ¬deferral 300 80 true true true := by decide

-- 430 CMR 14, source 13661
def grantBar (dollars months : Nat) := decide (250000 < dollars ∨ 24 < months)
theorem grantBarCase : grantBar 250001 12 ∧ grantBar 1 25 ∧ ¬grantBar 250000 24 := by decide

-- 430 CMR 21, source 13670
def supplementFiling (postmark : Option Nat) (received minute nextBusiness : Nat) := postmark.getD (if 1020 < minute then nextBusiness else received)
theorem supplementFilingCase : supplementFiling none 5 1020 8 = 5 ∧ supplementFiling none 5 1021 8 = 8 ∧ supplementFiling (some 4) 5 1021 8 = 4 := by decide

-- 430 CMR 4, source 13721
def earnings (gross weeks : Nat) : Option (Nat × Nat) := if weeks = 0 then none else some (gross,min 13 weeks)
theorem earningsCase : earnings 1200 12 = some (1200,12) ∧ earnings 1200 14 = some (1200,13) ∧ earnings 100 0 = none := by decide

-- 430 CMR 5, source 13737
def successorBar (plusBalance : Bool) (lag : Nat) (causeFound : Bool) := plusBalance && decide (120 < lag) && (!causeFound || decide (180 < lag))
theorem successorBarCase : successorBar true 181 true ∧ ¬successorBar true 180 true ∧ successorBar true 121 false := by decide

-- 430 CMR 6, source 13763
def stopCollection (finalDebt waiverReceived waiverFinal : Bool) := !finalDebt || (waiverReceived && !waiverFinal)
theorem stopCollectionCase : stopCollection true true false ∧ stopCollection false false false ∧ ¬stopCollection true true true := by decide

-- 430 CMR 9, source 13771
def training (afterBenefitYear specialAuthority second impossibleBeyondControl : Bool) := (afterBenefitYear && !specialAuthority, second && !impossibleBeyondControl)
theorem trainingCase : training true false true true = (true,false) ∧ training true true true false = (false,true) := by decide

-- 454 CMR 21, source 13785
def trainingCost (normal shift free retained : Bool) := (normal || shift) && free && retained
theorem trainingCostCase : trainingCost false true true true ∧ ¬trainingCost true false false true := by decide

-- 454 CMR 22, source 13791
def leadWaiver (listed ownProperty prescribed signed : Bool) (elapsedMonths : Nat) := (listed || ownProperty) && prescribed && signed && decide (elapsedMonths < 60)
theorem leadWaiverCase : leadWaiver false true true true 59 ∧ ¬leadWaiver true false true true 60 := by decide

-- 454 CMR 23, source 13809
def dailyPenalty (violations : List Bool) := 500 * violations.count true
theorem dailyPenaltyCase : dailyPenalty [true,false,true] = 1000 ∧ dailyPenalty [] = 0 := by decide

-- 454 CMR 24, source 13826
def complaintHearing (complainant respondent posting hearing : Nat) := decide (hearing ≤ 14 ∧ complainant + 5 ≤ hearing ∧ respondent + 5 ≤ hearing ∧ posting+1 ≤ hearing)
theorem complaintHearingCase : complaintHearing 9 9 13 14 ∧ ¬complaintHearing 9 10 12 14 := by decide

-- 454 CMR 25, source 13836
def correctionDefect (violation written citation remedy dateSet : Bool) (lag : Nat) := violation && (!(written && citation && remedy && dateSet) || decide (lag > 180))
theorem correctionDefectCase : correctionDefect true true true true true 181 ∧ ¬correctionDefect true true true true true 180 := by decide

-- 454 CMR 26, source 13849
def apprenticeWindow (asked goodCause granted : Bool) := if asked && goodCause && granted then 60 else 30
theorem apprenticeWindowCase : apprenticeWindow true true true = 60 ∧ apprenticeWindow true true false = 30 := by decide

-- 454 CMR 27, source 13860
def worksite (allSites certified : Bool) (term : Nat) := allSites && certified && decide (term ≤ 24)
theorem worksiteCase : worksite true true 24 ∧ ¬worksite false true 12 ∧ ¬worksite true true 25 := by decide

-- 454 CMR 28, source 13871
def asbestosCredential (ageMonths : Nat) (licensed training : Bool) := licensed && training && decide (ageMonths < 12)
theorem asbestosCredentialCase : asbestosCredential 11 true true ∧ ¬asbestosCredential 12 true true := by decide

-- 454 CMR 29, source 13888
def injunction (issued : Bool) (uncuredDays : Nat) := if issued then uncuredDays*10000 else 0
theorem injunctionCase : injunction true 3 = 30000 ∧ injunction false 3 = 0 := by decide

-- 454 CMR 30, source 13893
def peoSchedule (employees : Nat) : Option (Nat × Bool) := if 15 < employees then some (5,true) else if employees ≤ 14 then some (30,false) else none
theorem peoScheduleCase : peoSchedule 14 = some (30,false) ∧ peoSchedule 15 = none ∧ peoSchedule 16 = some (5,true) := by decide

-- 456 CMR 10, source 13910
def dlrRule (beforeDLR under150E : Bool) (chapter : Nat) := beforeDLR && under150E && decide (10 ≤ chapter ∧ chapter ≤ 23)
theorem dlrRuleCase : dlrRule true true 23 ∧ ¬dlrRule true true 24 := by decide

-- 456 CMR 11, source 13913
def party (individual employer union participating right intervenor : Bool) := (individual || employer || union) && participating && (right || intervenor)
theorem partyCase : party false false true true false true ∧ ¬party true false false true false false := by decide

-- 456 CMR 12, source 13926
def laborFiling (second today nextDay : Nat) : Option Nat := if second < 86340 then some today else if 86340 < second then some nextDay else none
theorem laborFilingCase : laborFiling 86339 1 2 = some 1 ∧ laborFiling 86340 1 2 = none ∧ laborFiling 86341 1 2 = some 2 := by decide

-- 456 CMR 13, source 13941
def brief (replyPermission written : Bool) (lead : Nat) := (replyPermission,written && decide (3 ≤ lead))
theorem briefCase : brief false true 3 = (false,true) ∧ brief true true 2 = (true,false) := by decide

-- 456 CMR 14, source 13962
def deferralRequest (bothAffiliated servedAll : Bool) (received filed hearing : Nat) := bothAffiliated && servedAll && decide (received ≤ filed ∧ filed ≤ received + 10 ∧ filed+3 ≤ hearing)
theorem deferralRequestCase : deferralRequest true true 0 9 12 ∧ ¬deferralRequest true true 0 10 12 := by decide

-- 456 CMR 15, source 13972
def amendCharge (responseReceived permission : Bool) := !responseReceived || permission
theorem amendChargeCase : amendCharge false false ∧ ¬amendCharge true false ∧ amendCharge true true := by decide

-- 456 CMR 16, source 13983
def bargaining (duty : Bool) (_advisoryFiled : Bool) := duty
theorem bargainingCase : bargaining true true ∧ ¬bargaining false true := by decide

-- 456 CMR 17, source 13996
def deemedAdmission (denied explained lacksKnowledge goodCause : Bool) := !(denied || explained || lacksKnowledge || goodCause)
theorem deemedAdmissionCase : deemedAdmission false false false false ∧ ¬deemedAdmission false false true false := by decide

-- 456 CMR 18, source 14002
def agent (employed attorney designated : Bool) := employed && attorney && designated
theorem agentCase : agent true true true ∧ ¬agent false true true := by decide

-- 456 CMR 2, source 14007
def contractBar (agreement daysLeft : Nat) (valid cause classification : Bool) := valid && !cause && !classification && decide (agreement < 36 ∧ (daysLeft < 60 ∨ 90 < daysLeft))
theorem contractBarCase : contractBar 30 59 true false false ∧ ¬contractBar 30 60 true false false ∧ ¬contractBar 36 91 true false false := by decide

-- 456 CMR 20, source 14013
def severability (competent finalOrder invalid : Bool) := competent && finalOrder && invalid
theorem severabilityCase : severability true true true ∧ ¬severability true false true := by decide

-- 456 CMR 21, source 14018
def impasse (elapsed : Nat) (notifiedNoByTen found : Bool) := found || (decide (elapsed > 10) && !notifiedNoByTen)
theorem impasseCase : impasse 11 false false ∧ ¬impasse 11 true false ∧ ¬impasse 10 false false := by decide

-- 456 CMR 22, source 14037
def mediationFees (agreedDifferent : Bool) (filing partyF mediator partyM : Nat) := decide (2*partyF = filing) && (agreedDifferent || decide (2*partyM = mediator))
theorem mediationFeesCase : mediationFees true 10 5 40 11 ∧ ¬mediationFees true 10 6 40 20 := by decide

-- 456 CMR 23, source 14042
def arbitrationPanel (single staffNeutral directorNeutral labor employer consulted : Bool) := if single then staffNeutral else directorNeutral && labor && employer && consulted
theorem arbitrationPanelCase : arbitrationPanel true true false false false false ∧ ¬arbitrationPanel false false true true true false := by decide

-- 456 CMR 24, source 14061
def resetDate (setDate : Bool) (months : Nat) := setDate && decide (months ≤ 36)
theorem resetDateCase : resetDate true 36 ∧ ¬resetDate true 37 ∧ ¬resetDate false 20 := by decide

-- 651 CMR 1, source 15028
def asapReview (written : Bool) (grantNotice meeting : Nat) := written && decide (grantNotice ≤ 7 ∧ grantNotice ≤ meeting ∧ meeting ≤ 21)
theorem asapReviewCase : asapReview true 7 21 ∧ ¬asapReview true 8 18 ∧ ¬asapReview true 6 22 := by decide

-- 651 CMR 11, source 15041
def secretary (days : Nat) (writtenToParties : Bool) := writtenToParties && decide (days ≤ 14)
theorem secretaryCase : secretary 14 true ∧ ¬secretary 12 false := by decide

-- 651 CMR 12, source 15057
def council (months : Nat) (quarterly annual disclosedPeople disclosedCourt : Bool) := months == 12 && quarterly && annual && disclosedPeople && disclosedCourt
theorem councilCase : council 12 true true true true ∧ ¬council 12 true true false true := by decide

-- 651 CMR 14, source 15064
def accountant (openCompetition independent newspaper : Bool) (years letters : Nat) := openCompetition && independent && decide (years ≤ 3) && (newspaper || decide (3 ≤ letters))
theorem accountantCase : accountant true true false 3 3 ∧ ¬accountant true true false 3 2 ∧ accountant true true true 3 0 := by decide

-- 651 CMR 15, source 15071
def plan (complete written : Bool) (day workdays : Nat) := complete && written && decide (day = 1 ∧ workdays ≤ 40)
theorem planCase : plan true true 1 40 ∧ ¬plan true true 2 30 := by decide

-- 651 CMR 16, source 15091
def homeData (other law order consent aggregate anonymous statistical priorApproval : Bool) := other || law || order || consent || (aggregate && anonymous && statistical && priorApproval)
theorem homeDataCase : homeData false false false false true true true true ∧ ¬homeData false false false false true true true false := by decide

-- 651 CMR 3, source 15098
def nonpayment (overdueMonths afterNotice : Nat) (collection paid planAgreed protectedClient safeguards : Bool) := decide (2 ≤ overdueMonths ∧ 14 < afterNotice) && collection && !paid && !planAgreed && (!protectedClient || safeguards)
theorem nonpaymentCase : nonpayment 2 15 true false false false false ∧ ¬nonpayment 2 15 true false true false false ∧ ¬nonpayment 2 15 true false false true false := by decide

-- 651 CMR 4, source 15104
def nutrition (yearsAfterFiscal : Nat) (records menus : Bool) := records && menus && decide (3 ≤ yearsAfterFiscal)
theorem nutritionCase : nutrition 3 true true ∧ ¬nutrition 4 true false := by decide

-- 651 CMR 5, source 15126
def nonEmergency (notice hearing : Nat) := decide (notice+5 ≤ hearing ∧ hearing ≤ 14)
theorem nonEmergencyCase : nonEmergency 9 14 ∧ ¬nonEmergency 10 14 ∧ ¬nonEmergency 8 15 := by decide

-- 651 CMR 9, source 15152
def statement (received filed : Nat) (written : Bool) := written && decide (received ≤ filed ∧ filed ≤ received + 7)
theorem statementCase : statement 10 17 true ∧ ¬statement 10 18 true := by decide

-- Extra rules recomputed from visual PDF glyphs. Served and term are comparable sentence units.
def stateEarly (offenseDate term served : Nat) (twoThirds : Bool) :=
  twoThirds && decide (offenseDate < 19940701 ∧ term > 0 ∧ 3*served ≥ term)

theorem stateCutoff :
    stateEarly 19940630 90 30 true = true ∧
    stateEarly 19940701 90 30 true = false ∧
    stateEarly 19940630 90 29 true = false ∧
    stateEarly 19940630 90 30 false = false := by decide

-- A Q2 deferral may not silently move Q1 money beyond its own due date.
def quarterTwo (q2 prior deferred : Nat) (reports paidOther includesExcise : Bool) :=
  reports && paidOther && !includesExcise &&
    decide (3*deferred ≤ q2 ∧ 100*deferred ≤ 34*(q2+prior))

theorem firstCapStrict (total amount : Nat) (h : 3*amount ≤ total) :
    100*amount ≤ 34*total := by omega

theorem secondCapStrict (q prior amount : Nat) :
    quarterTwo q prior amount true true false = true ↔ 3*amount ≤ q := by
  simp [quarterTwo]
  omega

theorem roundingCounterexample :
    deferral 300 102 true true false = false ∧ 100*102 = 34*300 ∧
    quarterTwo 300 50 102 true true false = false := by decide

theorem deadlineGap (d : Nat) :
    appealDays d = (false,false) ↔ 11 ≤ d ∧ d ≤ 30 := by
  simp [appealDays]
  omega

theorem neverBoth (d : Nat) : appealDays d ≠ (true,true) := by
  simp [appealDays]
  omega

theorem exactMissingBand (n : Nat) :
    peoSchedule n = none ↔ n = 15 := by
  unfold peoSchedule
  split
  · simp; omega
  · split <;> simp <;> omega

def peoResponse (employees workNotice workFile calendarFile : Nat) (decline : Bool) : Option Bool :=
  if decline then some true
  else (peoSchedule employees).map fun limit =>
    decide (workNotice ≤ 5 ∧ (if limit.2 then workFile else calendarFile) ≤ limit.1)

theorem routeDistinction :
    peoResponse 15 9 8 10 true = some true ∧ peoResponse 15 2 3 5 false = none ∧
    peoResponse 14 5 10 14 false = some true ∧ peoResponse 16 5 10 14 false = some false := by decide

theorem secondUnresolved (sec today nextDay : Nat) :
    laborFiling sec today nextDay = none ↔ sec = 86340 := by
  unfold laborFiling
  split
  · simp; omega
  · split <;> simp <;> omega

def allowedMode (sensitiveEvidence electronic fax : Bool) :=
  !(sensitiveEvidence && (electronic || fax))

theorem filingTimelinessSeparate :
    laborFiling 60000 2 3 = some 2 ∧ allowedMode true true false = false ∧
    allowedMode true false false = true := by decide

theorem successorOuter (d : Nat) (h : d > 180) (cause : Bool) :
    successorBar true d cause = true := by
  have lo : 120 < d := by omega
  simp [successorBar, h,lo]

theorem employmentWindow (a b p : Nat) :
    (∃ h, complaintHearing a b p h = true) ↔ a ≤ 9 ∧ b ≤ 9 ∧ p ≤ 13 := by
  simp only [complaintHearing,decide_eq_true_eq]
  constructor
  · rintro ⟨h,h'⟩
    omega
  · intro e
    exact ⟨14,by omega⟩

theorem protectionWindow (n : Nat) :
    (∃ h, nonEmergency n h = true) ↔ n ≤ 9 := by
  simp only [nonEmergency,decide_eq_true_eq]
  constructor
  · rintro ⟨h,h'⟩
    omega
  · intro e
    exact ⟨14,by omega⟩

theorem sameCalendarDifferentParties :
    nonEmergency 9 14 = true ∧ complaintHearing 9 10 10 14 = false := by decide

theorem noProcessBypass (age : Nat) (parent guardian : Bool) (h : age ≥ 18) :
    youthCopy age true false parent guardian false false = false := by
  have q : ¬age < 18 := by omega
  simp [youthCopy,q]

theorem watchExclusion (a b c d e f g : Bool) :
    confinement a true b c d e f g = false := by simp [confinement]

theorem beyondPanel (d : Nat) (h : 60 < d) :
    earlyHouse true d = (false,true) := by
  have q : ¬d ≤ 60 := by omega
  simp [earlyHouse,q,h]

theorem majorityStrict (members presentMembers : Nat) (h : 2*presentMembers ≤ members) :
    quorum members presentMembers true = false := by
  have p : ¬members < 2*presentMembers := by omega
  simp [quorum,p]

theorem adjustmentSymmetric (x y : Nat) : dateChange x y = dateChange y x := by
  simp [dateChange,or_comm]

theorem hearingShortfall (notice hearing : Nat) (early : hearing < notice + 3) :
    ¬∃ f, deferralRequest true true notice f hearing = true := by
  simp [deferralRequest]
  omega

theorem noFeeOverride (filing partyF mediator partyM : Nat)
    (h : mediationFees true filing partyF mediator partyM = true) :
    2*partyF = filing := by simpa [mediationFees] using h

end CivicRegs

#print axioms CivicRegs.youthResearchCase
#print axioms CivicRegs.reviewRequestCase
#print axioms CivicRegs.youthCopyCase
#print axioms CivicRegs.rrtCase
#print axioms CivicRegs.confinementCase
#print axioms CivicRegs.restraintReviewCase
#print axioms CivicRegs.passCase
#print axioms CivicRegs.youthDecisionCase
#print axioms CivicRegs.voluntaryEndCase
#print axioms CivicRegs.ddsScopeCase
#print axioms CivicRegs.expeditedCase
#print axioms CivicRegs.conditionalHireCase
#print axioms CivicRegs.incidentFaultCase
#print axioms CivicRegs.sdsCase
#print axioms CivicRegs.intellectualCase
#print axioms CivicRegs.committeeTermCase
#print axioms CivicRegs.representativeAccessCase
#print axioms CivicRegs.stockViolationCase
#print axioms CivicRegs.transferSilenceCase
#print axioms CivicRegs.residentialDrillsCase
#print axioms CivicRegs.deferLicenseCase
#print axioms CivicRegs.appealDaysCase
#print axioms CivicRegs.concurrentCase
#print axioms CivicRegs.paroleHearingCase
#print axioms CivicRegs.earlyHouseCase
#print axioms CivicRegs.feeBlockCase
#print axioms CivicRegs.quorumCase
#print axioms CivicRegs.crossCase
#print axioms CivicRegs.waiverCase
#print axioms CivicRegs.furtherCase
#print axioms CivicRegs.dateChangeCase
#print axioms CivicRegs.victimNoticeCase
#print axioms CivicRegs.evaluationCase
#print axioms CivicRegs.terminationCase
#print axioms CivicRegs.pardonBarCase
#print axioms CivicRegs.emacCase
#print axioms CivicRegs.paymentChangeCase
#print axioms CivicRegs.seasonalCase
#print axioms CivicRegs.deferralCase
#print axioms CivicRegs.grantBarCase
#print axioms CivicRegs.supplementFilingCase
#print axioms CivicRegs.earningsCase
#print axioms CivicRegs.successorBarCase
#print axioms CivicRegs.stopCollectionCase
#print axioms CivicRegs.trainingCase
#print axioms CivicRegs.trainingCostCase
#print axioms CivicRegs.leadWaiverCase
#print axioms CivicRegs.dailyPenaltyCase
#print axioms CivicRegs.complaintHearingCase
#print axioms CivicRegs.correctionDefectCase
#print axioms CivicRegs.apprenticeWindowCase
#print axioms CivicRegs.worksiteCase
#print axioms CivicRegs.asbestosCredentialCase
#print axioms CivicRegs.injunctionCase
#print axioms CivicRegs.peoScheduleCase
#print axioms CivicRegs.dlrRuleCase
#print axioms CivicRegs.partyCase
#print axioms CivicRegs.laborFilingCase
#print axioms CivicRegs.briefCase
#print axioms CivicRegs.deferralRequestCase
#print axioms CivicRegs.amendChargeCase
#print axioms CivicRegs.bargainingCase
#print axioms CivicRegs.deemedAdmissionCase
#print axioms CivicRegs.agentCase
#print axioms CivicRegs.contractBarCase
#print axioms CivicRegs.severabilityCase
#print axioms CivicRegs.impasseCase
#print axioms CivicRegs.mediationFeesCase
#print axioms CivicRegs.arbitrationPanelCase
#print axioms CivicRegs.resetDateCase
#print axioms CivicRegs.asapReviewCase
#print axioms CivicRegs.secretaryCase
#print axioms CivicRegs.councilCase
#print axioms CivicRegs.accountantCase
#print axioms CivicRegs.planCase
#print axioms CivicRegs.homeDataCase
#print axioms CivicRegs.nonpaymentCase
#print axioms CivicRegs.nutritionCase
#print axioms CivicRegs.nonEmergencyCase
#print axioms CivicRegs.statementCase
#print axioms CivicRegs.stateCutoff
#print axioms CivicRegs.firstCapStrict
#print axioms CivicRegs.secondCapStrict
#print axioms CivicRegs.roundingCounterexample
#print axioms CivicRegs.deadlineGap
#print axioms CivicRegs.neverBoth
#print axioms CivicRegs.exactMissingBand
#print axioms CivicRegs.routeDistinction
#print axioms CivicRegs.secondUnresolved
#print axioms CivicRegs.filingTimelinessSeparate
#print axioms CivicRegs.successorOuter
#print axioms CivicRegs.employmentWindow
#print axioms CivicRegs.protectionWindow
#print axioms CivicRegs.sameCalendarDifferentParties
#print axioms CivicRegs.noProcessBypass
#print axioms CivicRegs.watchExclusion
#print axioms CivicRegs.beyondPanel
#print axioms CivicRegs.majorityStrict
#print axioms CivicRegs.adjustmentSymmetric
#print axioms CivicRegs.hearingShortfall
#print axioms CivicRegs.noFeeOverride
