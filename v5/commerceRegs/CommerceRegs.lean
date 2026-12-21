import Std
namespace CommerceRegs

-- 940 CMR 11, source 16521
def accessFault (denied written : Bool) (days : Nat) := denied && (!written || decide (20 < days))
theorem accessFaultCase : accessFault true false 20 ∧ accessFault true true 21 ∧ ¬accessFault true true 20 := by decide

-- 940 CMR 12, source 16525
def raffle (member : Bool) (yearsPrior yearsKept : Nat) := member && decide (2 ≤ yearsPrior ∧ 2 ≤ yearsKept)
theorem raffleCase : raffle true 2 2 ∧ ¬raffle true 1 10 ∧ ¬raffle true 3 1 := by decide

-- 940 CMR 13, source 16535
def functions (priorCount durationMinutes : Nat) (continuous : Bool) := decide (priorCount < 2 ∧ durationMinutes ≤ 300) && continuous
theorem functionsCase : functions 1 300 true ∧ ¬functions 2 240 true ∧ ¬functions 0 301 true := by decide

-- 940 CMR 16, source 16547
def purveyor (person entity transfers maCustomer : Bool) := (person || entity) && transfers && maCustomer
theorem purveyorCase : purveyor true false true true ∧ ¬purveyor false true true false := by decide

-- 940 CMR 18, source 16563
def viaticalAd (settlement loan provider broker advert clearName : Bool) := (settlement || loan) && (provider || broker) && advert && !clearName
theorem viaticalAdCase : viaticalAd false true false true true false ∧ ¬viaticalAd true false true false true true := by decide

-- 940 CMR 19, source 16572
def powerOmission (retailSeller omitted material couldDeter : Bool) := retailSeller && omitted && material && couldDeter
theorem powerOmissionCase : powerOmission true true true true ∧ ¬powerOmission true true true false := by decide

-- 940 CMR 2, source 16577
def demand (businessDays : Nat) (reasonableThreat : Bool) := reasonableThreat || decide (3 ≤ businessDays)
theorem demandCase : demand 2 true ∧ ¬demand 2 false ∧ demand 3 false := by decide

-- 940 CMR 20, source 16580
def leave (askAfterNotice supplyAfterLeave : Nat) (unforeseen earliestPracticable : Bool) := (decide (askAfterNotice ≤ 2), unforeseen && (decide (supplyAfterLeave ≤ 2) || earliestPracticable))
theorem leaveCase : leave 2 4 true true = (true,true) ∧ leave 3 2 true false = (false,true) ∧ leave 1 3 true false = (true,false) := by decide

-- 940 CMR 21, source 16586
def agePrivacy (separate personal93H secondaryUse : Bool) := separate && !personal93H && !secondaryUse
theorem agePrivacyCase : agePrivacy true false false ∧ ¬agePrivacy true true false ∧ ¬agePrivacy false false false := by decide

-- 940 CMR 22, source 16593
def warningLabel (printed preprinted firmlyAttached destroyed : Bool) := printed || (preprinted && firmlyAttached && destroyed)
theorem warningLabelCase : warningLabel true false false false ∧ warningLabel false true true true ∧ ¬warningLabel false true true false := by decide

-- 940 CMR 23, source 16608
def calendar23 (start length skipped rolled : Nat) := start + length + (if length < 7 then skipped else 0) + rolled
theorem calendar23Case : calendar23 100 6 2 0 = 108 ∧ calendar23 100 7 2 1 = 108 ∧ calendar23 100 7 2 0 = 107 := by decide

-- 940 CMR 24, source 16614
def npmReturn (calendar reported : Nat) (families : List (Option Nat)) := decide (reported + 1 = calendar) && families.all Option.isSome
theorem npmReturnCase : npmReturn 2025 2024 [some 0,some 7] ∧ ¬npmReturn 2025 2024 [none,some 7] ∧ ¬npmReturn 2025 2025 [some 0] := by decide

-- 940 CMR 25, source 16620
def rescueAd (rescuePromotion servicePromotion rescueIntent preciseGoods preciseHelp : Bool) := rescuePromotion || (servicePromotion && (rescueIntent || !preciseGoods || !preciseHelp))
theorem rescueAdCase : rescueAd true false false true true ∧ rescueAd false true true true true ∧ ¬rescueAd false true false true true := by decide

-- 940 CMR 26, source 16626
def providerCoverage (collect : Bool) (agreements : List (Bool × Bool)) := collect && agreements.any (fun a => !(a.1 || a.2))
theorem providerCoverageCase : providerCoverage true [(true,false),(false,false)] ∧ ¬providerCoverage true [(true,false),(false,true)] := by decide

-- 940 CMR 27, source 16629
def inspectWisp (exempt privileged : Bool) := !(exempt || privileged)
theorem inspectWispCase : inspectWisp false false ∧ ¬inspectWisp true false ∧ ¬inspectWisp false true := by decide

-- 940 CMR 29, source 16635
def extraInfo (needed : Bool) (asked reply review : Nat) := needed && decide (asked ≤ 7 ∧ reply ≤ 10 ∧ review ≤ 10)
theorem extraInfoCase : extraInfo true 7 10 10 ∧ ¬extraInfo true 8 1 1 ∧ ¬extraInfo true 1 11 1 := by decide

-- 940 CMR 3, source 16653
def grossError (actual low : Nat) (neverIntended30 : Bool) := neverIntended30 && (if actual ≤ 2000 then decide (2*low < actual) else decide (5*low < 4*actual))
theorem grossErrorCase : grossError 2000 999 true ∧ ¬grossError 2000 1000 true ∧ grossError 2500 1999 true ∧ ¬grossError 2500 2000 true ∧ ¬grossError 2500 1000 false := by decide

-- 940 CMR 30, source 16661
def lotteryAuthority (prohibited271 omitted30 : Bool) := prohibited271 && omitted30
theorem lotteryAuthorityCase : lotteryAuthority true true ∧ ¬lotteryAuthority false true := by decide

-- 940 CMR 31, source 16668
def graduation (graduates enrolled day : Nat) : Option (Nat × Nat) := if 180 < day ∨ enrolled = 0 then none else some (graduates,enrolled)
theorem graduationCase : graduation 2 3 180 = some (2,3) ∧ graduation 2 3 181 = none ∧ graduation 0 0 10 = none := by decide

-- 940 CMR 32, source 16676
def dismissal (employerEnded paidFull lastDay : Bool) := employerEnded && !(paidFull && lastDay)
theorem dismissalCase : dismissal true true false ∧ dismissal true false true ∧ ¬dismissal true true true := by decide

-- 940 CMR 33, source 16682
def adjunctHours (classHours : Nat) := min 40 ((3 * classHours) / 30)
theorem adjunctHoursCase : adjunctHours 10 = 1 ∧ adjunctHours 399 = 39 ∧ adjunctHours 410 = 40 := by decide

-- 940 CMR 34, source 16706
def dfsReply (days : Nat) (written refused reasons needsInfo specific : Bool) := decide (days ≤ 10) && written && (!refused || reasons) && (!needsInfo || specific)
theorem dfsReplyCase : dfsReply 10 true false false true true ∧ ¬dfsReply 10 true true false false false ∧ ¬dfsReply 9 true false true true false := by decide

-- 940 CMR 37, source 16712
def registrarFault (judicial requested impedes efforts before : Bool) (days : Nat) := judicial && (!requested || (!impedes && !(efforts && before && decide (days ≤ 3))))
theorem registrarFaultCase : registrarFault true false true false false 5 ∧ ¬registrarFault true true true false false 5 ∧ registrarFault true true false true false 2 := by decide

-- 940 CMR 38, source 16718
def trialFault (target sale clearWritten prior obligations products instructions cancelDate chargeDate : Bool) := (target || sale) && !(clearWritten && prior && obligations && products && instructions && cancelDate && chargeDate)
theorem trialFaultCase : trialFault false true true true true true true false true ∧ ¬trialFault true false true true true true true true true := by decide

-- 940 CMR 4, source 16728
def roommate (emergency written : Bool) (hours : Nat) := !emergency && (!written || decide (hours < 48))
theorem roommateCase : roommate false true 47 ∧ ¬roommate true false 0 ∧ ¬roommate false true 48 := by decide

-- 940 CMR 40, source 16739
def feeDays (blocked : Bool) (removalLag : Nat) (reoccupy : Option Nat) := let start := if blocked then removalLag + 1 else 0; min 10 (reoccupy.getD (start+10) - start)
theorem feeDaysCase : feeDays false 5 (some 7) = 7 ∧ feeDays true 5 (some 7) = 1 ∧ feeDays true 5 none = 10 := by decide

-- 940 CMR 5, source 16745
def sellingBusiness (calendarSales : Nat) := decide (3 < calendarSales)
theorem sellingBusinessCase : sellingBusiness 4 ∧ ¬sellingBusiness 3 := by decide

-- 940 CMR 6, source 16752
def generalAdvertising (advert governed5 : Bool) := advert && !governed5
theorem generalAdvertisingCase : generalAdvertising true false ∧ ¬generalAdvertising true true := by decide

-- 940 CMR 7, source 16770
def receivedPresumption (household knows shouldKnow : Bool) := household && !(knows || shouldKnow)
theorem receivedPresumptionCase : receivedPresumption true false false ∧ ¬receivedPresumption true false true := by decide

-- 940 CMR 8, source 16778
def mortgageAd (distributed accessible targeted : Bool) := (distributed || accessible) && targeted
theorem mortgageAdCase : mortgageAd false true true ∧ ¬mortgageAd true true false := by decide

-- 940 CMR 9, source 16790
def severance (holding wholeProvision sameApplication : Bool) := holding && (!wholeProvision && !sameApplication)
theorem severanceCase : severance true false false ∧ ¬severance true false true ∧ ¬severance true true false := by decide

-- 950 CMR 10, source 16958
def handFiled (day nextBusiness : Nat) (regularHours : Bool) := if regularHours then day else nextBusiness
theorem handFiledCase : handFiled 5 8 true = 5 ∧ handFiled 5 8 false = 8 := by decide

-- 950 CMR 101, source 16968
def papers (personal registered allParties : Bool) (lagProof : Nat) := (personal || registered) && allParties && decide (lagProof ≤ 10)
theorem papersCase : papers false true true 10 ∧ ¬papers true false true 11 ∧ ¬papers false false true 0 := by decide

-- 950 CMR 103, source 16984
def divisionClock (day len skipped closedLag : Nat) := day + len + (if len ≤ 5 then skipped else 0) + closedLag
theorem divisionClockCase : divisionClock 1 5 2 0 = 8 ∧ divisionClock 1 6 2 0 = 7 ∧ divisionClock 1 6 2 1 = 8 := by decide

-- 950 CMR 104, source 17002
def dissolutionBasis (years notice : Nat) (inactive publicInterest : Bool) := decide (90 ≤ notice) && (decide (2 ≤ years) || (inactive && publicInterest))
theorem dissolutionBasisCase : dissolutionBasis 2 90 false false ∧ dissolutionBasis 0 91 true true ∧ ¬dissolutionBasis 1 90 true false := by decide

-- 950 CMR 105, source 17017
def professionalDefault (basis noHearing publicBar reportCure10 taxCure10 revenueCertificate : Bool) := basis && noHearing && !(publicBar || reportCure10 || (taxCure10 && revenueCertificate))
theorem professionalDefaultCase : professionalDefault true true false false true false ∧ ¬professionalDefault true true false false true true ∧ ¬professionalDefault true true false true false false := by decide

-- 950 CMR 106, source 17022
def charter (days : Nat) (specialRequested : Bool) (paid : Nat) := (decide (days ≤ 30), specialRequested && decide (paid = 10))
theorem charterCase : charter 31 true 10 = (false,true) ∧ charter 30 true 9 = (true,false) := by decide

-- 950 CMR 107, source 17042
def foreignExtension (original written : Bool) (extraFee : Nat) : Option Nat := if original && written && extraFee == 2 then some 30 else none
theorem foreignExtensionCase : foreignExtension true true 2 = some 30 ∧ foreignExtension true false 2 = none := by decide

-- 950 CMR 108, source 17059
def lpAnnual (byAnniversary signed specifies agentChange : Bool) (fee : Nat) := byAnniversary && signed && specifies && !agentChange && fee == 500
theorem lpAnnualCase : lpAnnual true true true false 500 ∧ ¬lpAnnual true false true false 500 := by decide

-- 950 CMR 109, source 17082
def trustInspection (association trust regular : Bool) := (association || trust) && regular
theorem trustInspectionCase : trustInspection true false true ∧ ¬trustInspection false true false := by decide

-- 950 CMR 110, source 17085
def processCopies (duplicateOnFile : Bool) (retentionYears : Nat) := duplicateOnFile && decide (retentionYears ≥ 3)
theorem processCopiesCase : processCopies true 3 ∧ ¬processCopies true 2 := by decide

-- 950 CMR 111, source 17098
def partnership (reportFailure feeFailure mailed curedReports curedFees : Bool) (lead : Nat) := (reportFailure || feeFailure) && mailed && decide (60 ≤ lead) && !(curedReports && curedFees)
theorem partnershipCase : partnership true true true true false 60 ∧ ¬partnership true true true true true 60 ∧ ¬partnership true false true false true 59 := by decide

-- 950 CMR 112, source 17117
def llcAnnual (originalAnniv filed fee : Nat) (namedYear specified agentOrOffice : Bool) := decide (filed ≤ originalAnniv ∧ fee = 500) && namedYear && specified && !agentOrOffice
theorem llcAnnualCase : llcAnnual 100 100 500 true true false ∧ ¬llcAnnual 100 99 500 true true true := by decide

-- 950 CMR 113, source 17151
def reserveName (available checked byPhoneOnly formWithFee : Bool) : Option Nat := if available && checked && !byPhoneOnly && formWithFee then some 60 else none
theorem reserveNameCase : reserveName true true true true = none ∧ reserveName true true false true = some 60 := by decide

-- 950 CMR 119, source 17199
def warrantor (due filed fee : Nat) (allInitial : Bool) := allInitial && decide (filed ≤ due ∧ fee = 250)
theorem warrantorCase : warrantor 8 8 250 true ∧ ¬warrantor 8 7 250 false := by decide

-- 950 CMR 12, source 17202
def massTransfer (agents fee lead : Nat) (roster shortened : Bool) := roster && decide (fee = agents * 75) && (shortened || decide (30 ≤ lead))
theorem massTransferCase : massTransfer 3 225 29 true true ∧ ¬massTransfer 3 225 29 true false ∧ ¬massTransfer 3 75 30 true true := by decide

-- 950 CMR 120, source 17210
def deeds (registry acquired override standards : Bool) := registry && acquired && !override && !standards
theorem deedsCase : deeds true true false false ∧ ¬deeds true true true false := by decide

-- 950 CMR 13, source 17219
def classRule (investmentCompany : Bool) (classes : Nat) := !investmentCompany && decide (1 ≤ classes)
theorem classRuleCase : classRule false 2 ∧ ¬classRule true 2 ∧ ¬classRule false 0 := by decide

-- 950 CMR 130, source 17224
def assistantValid (certified endedEarly : Bool) (elapsedMonths : Nat) := certified && !endedEarly && decide (elapsedMonths < 24)
theorem assistantValidCase : assistantValid true false 23 ∧ ¬assistantValid true true 12 ∧ ¬assistantValid true false 24 := by decide

-- 950 CMR 131, source 17241
def substitute (participant newRecord originalCard timelyRequest writtenExemption : Bool) := participant && newRecord && originalCard && timelyRequest && !writtenExemption
theorem substituteCase : substitute true true true true false ∧ ¬substitute true true true true true := by decide

-- 950 CMR 14, source 17253
def literature (file firstUse copies : Nat) := decide (file ≤ firstUse ∧ copies ≥ 1)
theorem literatureCase : literature 5 5 1 ∧ ¬literature 6 5 1 ∧ ¬literature 4 5 0 := by decide

-- 950 CMR 140, source 17266
def lapseYear (fileYear : Nat) (transmitting publicFinance manufacturedHome : Bool) : Option Nat := if transmitting then none else some (fileYear + if publicFinance || manufacturedHome then 30 else 5)
theorem lapseYearCase : lapseYear 2024 false false false = some 2029 ∧ lapseYear 2024 false true false = some 2054 ∧ lapseYear 2024 true true false = none := by decide

-- 950 CMR 20, source 17320
def formatException (written publicInterest : Bool) (sent notice : Nat) := written && publicInterest && decide (sent + 7 ≤ notice)
theorem formatExceptionCase : formatException true true 3 10 ∧ ¬formatException true true 4 10 := by decide

-- 950 CMR 21, source 17324
def centralDeadline (wed receivedMinutes : Nat) := decide (receivedMinutes + 6*1440 ≤ wed*1440 + 960)
theorem centralDeadlineCase : centralDeadline 13 (7*1440+960) ∧ ¬centralDeadline 13 (7*1440+961) := by decide

-- 950 CMR 31, source 17327
def amendment (initial allowed : Bool) (lag : Nat) := initial && allowed && decide (7 < lag)
theorem amendmentCase : amendment true true 8 ∧ ¬amendment true true 7 ∧ ¬amendment false true 8 := by decide

-- 950 CMR 32, source 17340
def extension (municipality prior goodCause : Bool) (days : Nat) := !prior && goodCause && decide (days ≤ if municipality then 30 else 20)
theorem extensionCase : extension true false true 21 ∧ ¬extension false false true 21 ∧ ¬extension true true true 10 := by decide

-- 950 CMR 33, source 17368
def objection (merit written offeredStatement : Bool) (days : Nat) := written && decide (days ≤ 30) && (merit || offeredStatement)
theorem objectionCase : objection false true true 30 ∧ ¬objection false true false 29 ∧ ¬objection true true true 31 := by decide

-- 950 CMR 34, source 17377
def flags (weather suitable flown : Bool) := !suitable || (weather && !flown)
theorem flagsCase : flags true true false ∧ ¬flags false true false ∧ flags false false true := by decide

-- 950 CMR 38, source 17396
def fragilePlan (denied needs procedure schedule informed : Bool) := denied && !(needs && procedure && schedule && informed)
theorem fragilePlanCase : fragilePlan true true true true false ∧ ¬fragilePlan true true true true true := by decide

-- 950 CMR 39, source 17401
def microfilmPrep (removed arranged customary : Bool) := removed && arranged && customary
theorem microfilmPrepCase : microfilmPrep true true true ∧ ¬microfilmPrep false true true := by decide

-- 950 CMR 41, source 17404
def monument (form detailed educational community professional : Bool) := form && detailed && educational && community && professional
theorem monumentCase : monument true true true true true ∧ ¬monument true false true true true := by decide

-- 950 CMR 46, source 17410
def auditBox (office candidate yesNo blank over : Bool) := (if office then candidate && !yesNo else yesNo && !candidate) && !blank && !over || (!candidate && !yesNo && xor blank over)
theorem auditBoxCase : auditBox true false false false true ∧ auditBox false false true false false ∧ ¬auditBox false true false false false := by decide

-- 950 CMR 47, source 17427
def earlyBallot (received election : Nat) (polls central : Bool) := (central && decide (election ≤ received)) || (decide (received = election) && !polls)
theorem earlyBallotCase : earlyBallot 8 8 false true ∧ ¬earlyBallot 8 8 true false ∧ ¬earlyBallot 7 8 false true := by decide

-- 950 CMR 48, source 17441
def protectedCertification (breach48 referenced55 breachSeven : Bool) := (breach48 || referenced55) && !breachSeven
theorem protectedCertificationCase : protectedCertification true false false ∧ ¬protectedCertification false true true := by decide

-- 950 CMR 49, source 17451
def confidentialMail (qualified : Bool) (election sent copies : Nat) := qualified && decide (sent + 28 = election ∧ copies = 1)
theorem confidentialMailCase : confidentialMail true 100 72 1 ∧ ¬confidentialMail true 100 73 1 := by decide

-- 950 CMR 50, source 17463
def equipment (approved : Option Nat) (used submit reported : Nat) (materials : Bool) := (approved.any (· < used), materials && decide (submit ≤ reported ∧ reported ≤ submit + 30))
theorem equipmentCase : equipment (some 5) 5 1 31 true = (false,true) ∧ equipment (some 4) 5 1 32 true = (true,false) := by decide

-- 950 CMR 51, source 17468
def thresholdDoor (clear left right : Nat) (hardware : Bool) := decide (3200 ≤ clear ∧ left ≤ 50 ∧ right ≤ 50) && hardware
theorem thresholdDoorCase : thresholdDoor 3200 50 50 true ∧ ¬thresholdDoor 3200 50 51 true := by decide

-- 950 CMR 52, source 17473
def announceFault (announced balancedFirst : Bool) := announced && !balancedFirst
theorem announceFaultCase : announceFault true false ∧ ¬announceFault true true := by decide

-- 950 CMR 53, source 17476
def guard (official voting police permission clerkRep childAccompanies disruptive : Bool) := official || voting || (police && permission) || clerkRep || (childAccompanies && !disruptive)
theorem guardCase : guard false false false false false true false ∧ ¬guard false false true false false true true := by decide

-- 950 CMR 54, source 17480
def equipmentCheck (initial frequent broken repaired isolated : Bool) := initial && frequent && (!broken || repaired || isolated)
theorem equipmentCheckCase : equipmentCheck true true true false true ∧ ¬equipmentCheck true false false false true := by decide

-- 950 CMR 55, source 17487
def primarySignature (properParty unenrolled : Bool) := properParty || unenrolled
theorem primarySignatureCase : primarySignature true false ∧ primarySignature false true ∧ ¬primarySignature false false := by decide

-- 950 CMR 56, source 17492
def havaReferral (days : Nat) (decided : Bool) (consentLimit : Option Nat) := !decided && decide (consentLimit.getD 90 < days)
theorem havaReferralCase : havaReferral 91 false none ∧ ¬havaReferral 91 false (some 100) ∧ ¬havaReferral 100 true none := by decide

-- 950 CMR 57, source 17497
def mailAffidavit (timelyPostmark : Option Bool) (daysLate : Nat) := timelyPostmark.getD (decide (daysLate ≤ 5))
theorem mailAffidavitCase : mailAffidavit none 5 ∧ ¬mailAffidavit none 6 ∧ ¬mailAffidavit (some false) 2 ∧ mailAffidavit (some true) 6 := by decide

-- 950 CMR 58, source 17505
def queue (business reviewed complete certified added incompleteMail : Bool) := (!business || reviewed) && (if complete then certified && added else incompleteMail)
theorem queueCase : queue true true false false false true ∧ ¬queue true false true true true false := by decide

-- 950 CMR 59, source 17510
def deposition (reasonableNotice oral empowered sworn crossRight : Bool) := reasonableNotice && oral && empowered && sworn && crossRight
theorem depositionCase : deposition true true true true true ∧ ¬deposition true true true true false := by decide

-- 950 CMR 60, source 17517
def firstPayment (fiscal quarter : Nat) := (if quarter ≥ 3 then fiscal+1 else fiscal, 2)
theorem firstPaymentCase : firstPayment 2026 2 = (2026,2) ∧ firstPayment 2026 3 = (2027,2) := by decide

-- 950 CMR 62, source 17537
def modernSpecimen (width height : Nat) (signed actualUse : Bool) := signed && actualUse && decide (width ≤ 300 ∧ height ≤ 300)
theorem modernSpecimenCase : modernSpecimen 300 300 true true ∧ ¬modernSpecimen 301 250 true true := by decide

-- 950 CMR 64, source 17547
def legacyTerm (under110B : Bool) (registered : Nat) : Option Nat := if under110B then some (registered+10) else none
theorem legacyTermCase : legacyTerm true 2004 = some 2014 ∧ legacyTerm false 2024 = none := by decide

-- 950 CMR 70, source 17556
def archeology (complete denialBy60 : Bool) (elapsed : Nat) := complete && !denialBy60 && decide (60 < elapsed)
theorem archeologyCase : archeology true false 61 ∧ ¬archeology true false 21 ∧ ¬archeology true true 61 := by decide

-- 950 CMR 71, source 17572
def emergencyProject (emergency stateBody proponent : Bool) (lag : Nat) := emergency && (stateBody || proponent) && decide (lag ≤ 30)
theorem emergencyProjectCase : emergencyProject true false true 30 ∧ ¬emergencyProject true true false 31 := by decide

-- 950 CMR 72, source 17578
def rehab (historic attached necessary newSpace design integrity landscape : Bool) (months : Nat) := !landscape && decide (months ≤ 36) && (historic || (attached && necessary && !newSpace) || design || integrity)
theorem rehabCase : rehab false true true false false false false 36 ∧ ¬rehab false true true true false false false 30 ∧ ¬rehab true false false false false false true 6 := by decide

-- 950 CMR 73, source 17591
def emergencyGrant (ownerNeglect demonstrated : Bool) (years : Nat) := !ownerNeglect && demonstrated && decide (years ≤ 3)
theorem emergencyGrantCase : emergencyGrant false true 3 ∧ ¬emergencyGrant true true 2 := by decide
-- 110H §6, 950 CMR 62.16 and 64.05. Branch on origin and on the transition.
inductive Origin where
  | prior (inForce : Bool) (oldExpiration : Nat)
  | modern (registration : Nat)

def expiration : Origin → Option Nat
  | .prior true untilYear => some untilYear
  | .prior false _ => none
  | .modern year => some (year + 5)

def currentRenewal (o : Origin) (monthsPrior : Nat) (beforeExpiry fee verified past ongoing specimen requirements : Bool) : Option Nat :=
  if beforeExpiry && decide (monthsPrior ≤ 6) && fee && verified && past && ongoing && specimen && requirements
  then (expiration o).map (· + 5)
  else none

theorem priorSurvival (y : Nat) : expiration (.prior true y) = some y ∧
    expiration (.prior false y) = none ∧ expiration (.modern y) = some (y + 5) := by
  exact ⟨rfl, rfl, rfl⟩

theorem renewalBoundaries :
    currentRenewal (.modern 2025) 6 true true true true true true true = some 2035 ∧
    currentRenewal (.modern 2025) 7 true true true true true true true = none ∧
    currentRenewal (.prior true 2014) 4 true true true true true false true = none ∧
    currentRenewal (.prior true 2014) 4 true true true true true true true = some 2019 := by decide

theorem staleTermConflict (y : Nat) :
    legacyTerm true y ≠ expiration (.modern y) ∧ legacyTerm false y = none := by
  simp [legacyTerm, expiration]

theorem transitionCounterexample :
    legacyTerm true 2004 = some 2014 ∧ expiration (.prior true 2014) = some 2014 ∧
    expiration (.modern 2004) ≠ some 2014 ∧
    currentRenewal (.prior true 2014) 5 true true true true true true true ≠ some 2024 := by decide

theorem noExpiredRevival (y m : Nat) (a b c d e f g : Bool) :
    currentRenewal (.prior false y) m a b c d e f g = none := by
  simp [currentRenewal, expiration]

-- Distinguish §32.06(4)(d), (e) and the special relief under (f).
def recordPetition (written narrative : Bool) (sinceRequest : Nat) (sinceDetermination : Option Nat) :=
  written && narrative && (decide (sinceRequest ≤ 20) || sinceDetermination.any (· ≤ 10))

def specialRelief (series frivolous harass intimidate broadPublicPurpose : Bool) :=
  series && (frivolous || harass || intimidate) && !broadPublicPurpose

theorem extensionRoutes :
    recordPetition true true 24 (some 10) = true ∧
    recordPetition true true 24 none = false ∧
    extension false false true 25 = false ∧
    specialRelief true false false true false = true ∧
    specialRelief true false false true true = false := by decide

theorem fixedDivergence (days : Nat) (lo : 20 < days) (hi : days ≤ 30) :
    extension false false true days = false ∧ extension true false true days = true := by
  simp [extension, hi]
  omega

theorem sixDayGap (s skip : Nat) (nonzero : skip > 0) :
    divisionClock s 6 skip 0 < calendar23 s 6 skip 0 := by
  simp [divisionClock, calendar23]
  omega

theorem shortClocks (s skip len : Nat) (h : len ≤ 5) :
    divisionClock s len skip 0 = calendar23 s len skip 0 := by
  have h' : len < 7 := by omega
  simp [divisionClock, calendar23, h, h']

def lowestObligation (actual advertised labeled register : Nat)
    (neverIntended30 otherUnitOnlyHigher tampered : Bool) : Option Nat :=
  let low := min advertised (min labeled register)
  if grossError actual low neverIntended30 || otherUnitOnlyHigher || tampered
  then none else some low

theorem priceDiscontinuity :
    lowestObligation 2000 1500 2000 2000 true false false = some 1500 ∧
    lowestObligation 2001 1500 2001 2001 true false false = none ∧
    lowestObligation 2001 1500 2001 2001 false false false = some 1500 ∧
    lowestObligation 2001 1500 2001 2001 false false true = none := by decide

theorem noGrossWithoutIntentCondition (price low : Nat) : grossError price low false = false := by
  simp [grossError]

theorem cap (hours : Nat) : adjunctHours hours ≤ 40 := by
  unfold adjunctHours
  omega

theorem terminalFeeBound (blocked : Bool) (lag : Nat) (newResident : Option Nat) :
    feeDays blocked lag newResident ≤ 10 := by
  simp only [feeDays]
  omega

theorem benefitAtTen (n : Nat) (h : n ≤ 40) : adjunctHours (10*n) = n := by
  unfold adjunctHours
  omega

theorem workdayContrast :
    leave 2 7 true true = (true,true) ∧
    dfsReply 11 true false false false false = false ∧
    extraInfo true 7 10 10 = true := by decide

theorem ageDataIndependent (b : Bool) :
    agePrivacy b true false = false ∧ agePrivacy b false true = false := by
  simp [agePrivacy]

theorem ambiguousPostmark (d : Nat) (h : d ≤ 5) :
    mailAffidavit none d = true ∧ mailAffidavit (some false) d = false := by
  simp [mailAffidavit,h]

theorem grantNotFromTarget (n : Nat) (h : n ≤ 60) :
    archeology true false n = false := by
  simp [archeology]
  omega

theorem samePriceDifferentVessel :
    lpAnnual true false true false 500 = false ∧
    llcAnnual 90 90 500 true true false = true := by decide

theorem cureBlocks (a b sent : Bool) (d : Nat) :
    partnership a b sent true true d = false := by
  simp [partnership]

theorem timelyTransferCost (n fee : Nat) :
    massTransfer n fee 30 true false = true ↔ fee = 75*n := by
  simp [massTransfer,Nat.mul_comm]

theorem jointStart (year : Nat) :
    firstPayment year 2 ≠ firstPayment year 3 ∧ firstPayment year 3 = firstPayment year 4 := by
  simp [firstPayment]

end CommerceRegs

#print axioms CommerceRegs.accessFaultCase
#print axioms CommerceRegs.raffleCase
#print axioms CommerceRegs.functionsCase
#print axioms CommerceRegs.purveyorCase
#print axioms CommerceRegs.viaticalAdCase
#print axioms CommerceRegs.powerOmissionCase
#print axioms CommerceRegs.demandCase
#print axioms CommerceRegs.leaveCase
#print axioms CommerceRegs.agePrivacyCase
#print axioms CommerceRegs.warningLabelCase
#print axioms CommerceRegs.calendar23Case
#print axioms CommerceRegs.npmReturnCase
#print axioms CommerceRegs.rescueAdCase
#print axioms CommerceRegs.providerCoverageCase
#print axioms CommerceRegs.inspectWispCase
#print axioms CommerceRegs.extraInfoCase
#print axioms CommerceRegs.grossErrorCase
#print axioms CommerceRegs.lotteryAuthorityCase
#print axioms CommerceRegs.graduationCase
#print axioms CommerceRegs.dismissalCase
#print axioms CommerceRegs.adjunctHoursCase
#print axioms CommerceRegs.dfsReplyCase
#print axioms CommerceRegs.registrarFaultCase
#print axioms CommerceRegs.trialFaultCase
#print axioms CommerceRegs.roommateCase
#print axioms CommerceRegs.feeDaysCase
#print axioms CommerceRegs.sellingBusinessCase
#print axioms CommerceRegs.generalAdvertisingCase
#print axioms CommerceRegs.receivedPresumptionCase
#print axioms CommerceRegs.mortgageAdCase
#print axioms CommerceRegs.severanceCase
#print axioms CommerceRegs.handFiledCase
#print axioms CommerceRegs.papersCase
#print axioms CommerceRegs.divisionClockCase
#print axioms CommerceRegs.dissolutionBasisCase
#print axioms CommerceRegs.professionalDefaultCase
#print axioms CommerceRegs.charterCase
#print axioms CommerceRegs.foreignExtensionCase
#print axioms CommerceRegs.lpAnnualCase
#print axioms CommerceRegs.trustInspectionCase
#print axioms CommerceRegs.processCopiesCase
#print axioms CommerceRegs.partnershipCase
#print axioms CommerceRegs.llcAnnualCase
#print axioms CommerceRegs.reserveNameCase
#print axioms CommerceRegs.warrantorCase
#print axioms CommerceRegs.massTransferCase
#print axioms CommerceRegs.deedsCase
#print axioms CommerceRegs.classRuleCase
#print axioms CommerceRegs.assistantValidCase
#print axioms CommerceRegs.substituteCase
#print axioms CommerceRegs.literatureCase
#print axioms CommerceRegs.lapseYearCase
#print axioms CommerceRegs.formatExceptionCase
#print axioms CommerceRegs.centralDeadlineCase
#print axioms CommerceRegs.amendmentCase
#print axioms CommerceRegs.extensionCase
#print axioms CommerceRegs.objectionCase
#print axioms CommerceRegs.flagsCase
#print axioms CommerceRegs.fragilePlanCase
#print axioms CommerceRegs.microfilmPrepCase
#print axioms CommerceRegs.monumentCase
#print axioms CommerceRegs.auditBoxCase
#print axioms CommerceRegs.earlyBallotCase
#print axioms CommerceRegs.protectedCertificationCase
#print axioms CommerceRegs.confidentialMailCase
#print axioms CommerceRegs.equipmentCase
#print axioms CommerceRegs.thresholdDoorCase
#print axioms CommerceRegs.announceFaultCase
#print axioms CommerceRegs.guardCase
#print axioms CommerceRegs.equipmentCheckCase
#print axioms CommerceRegs.primarySignatureCase
#print axioms CommerceRegs.havaReferralCase
#print axioms CommerceRegs.mailAffidavitCase
#print axioms CommerceRegs.queueCase
#print axioms CommerceRegs.depositionCase
#print axioms CommerceRegs.firstPaymentCase
#print axioms CommerceRegs.modernSpecimenCase
#print axioms CommerceRegs.legacyTermCase
#print axioms CommerceRegs.archeologyCase
#print axioms CommerceRegs.emergencyProjectCase
#print axioms CommerceRegs.rehabCase
#print axioms CommerceRegs.emergencyGrantCase
#print axioms CommerceRegs.priorSurvival
#print axioms CommerceRegs.renewalBoundaries
#print axioms CommerceRegs.staleTermConflict
#print axioms CommerceRegs.transitionCounterexample
#print axioms CommerceRegs.noExpiredRevival
#print axioms CommerceRegs.extensionRoutes
#print axioms CommerceRegs.fixedDivergence
#print axioms CommerceRegs.sixDayGap
#print axioms CommerceRegs.shortClocks
#print axioms CommerceRegs.priceDiscontinuity
#print axioms CommerceRegs.noGrossWithoutIntentCondition
#print axioms CommerceRegs.cap
#print axioms CommerceRegs.terminalFeeBound
#print axioms CommerceRegs.benefitAtTen
#print axioms CommerceRegs.workdayContrast
#print axioms CommerceRegs.ageDataIndependent
#print axioms CommerceRegs.ambiguousPostmark
#print axioms CommerceRegs.grantNotFromTarget
#print axioms CommerceRegs.samePriceDifferentVessel
#print axioms CommerceRegs.cureBlocks
#print axioms CommerceRegs.timelyTransferCost
#print axioms CommerceRegs.jointStart
