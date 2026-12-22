import Std
namespace HealthRegs24

-- 102 CMR 1, source 595
def fineBand (dayCare : Bool) (dollars : Nat) := decide (50 ≤ dollars ∧ dollars ≤ (if dayCare then 250 else 1000))
theorem fineBandCase : ¬ fineBand true 251 ∧ fineBand false 251 := by decide

-- 102 CMR 12, source 600
def awardGate (qualified exempt agency secretary threat unique safety conflict : Bool) := qualified || exempt || (agency && secretary && (threat || (unique && safety) || conflict))
theorem awardGateCase : awardGate false false true true false true true false ∧ ¬awardGate false false true false true true true true := by decide

-- 105 CMR 150, source 2730
def menuOK (planned written : Nat) (postedChanges : Bool) := decide (7 ≤ planned ∧ 7 ≤ written ∧ postedChanges)
theorem menuOKCase : ¬menuOK 8 6 true ∧ menuOK 7 7 true := by decide

-- 105 CMR 153, source 2831
def deemedSuitable (consent : Bool) (extensionDays sinceComplete : Nat) (writtenInTime : Bool) := decide (sinceComplete > 90 + (if consent then min 30 extensionDays else 0) ∧ writtenInTime = false)
theorem deemedSuitableCase : deemedSuitable false 30 91 false ∧ ¬ deemedSuitable true 30 91 false ∧ deemedSuitable true 30 121 false := by decide

-- 105 CMR 168, source 3162
def repeatApplication (denied : Bool) (alreadyReapplied : Nat) := decide (denied = true ∧ alreadyReapplied < 2)
theorem repeatApplicationCase : repeatApplication true 1 ∧ ¬ repeatApplication true 2 := by decide

-- 105 CMR 221, source 3480
def noticeRecipient (initial exempt220 parentGuardian : Bool) (age : Nat) := initial && !exempt220 && (parentGuardian || decide (18 ≤ age))
theorem noticeRecipientCase : noticeRecipient true false false 18 ∧ ¬noticeRecipient true true false 18 ∧ noticeRecipient true false true 12 := by decide

-- 105 CMR 300, source 3541
def forwardLate (direct : Bool) (hours : Nat) := decide (direct = true ∧ 24 < hours)
theorem forwardLateCase : forwardLate true 25 ∧ ¬forwardLate false 25 ∧ ¬forwardLate true 24 := by decide

-- 105 CMR 305, source 3599
def blockedLink (confidential commissioner : Bool) := confidential && !commissioner
theorem blockedLinkCase : blockedLink true false ∧ ¬blockedLink true true := by decide

-- 105 CMR 309, source 3605
def relevanceGate (actualEffect treatment equipment technique : Bool) := actualEffect && !(treatment || equipment || technique)
theorem relevanceGateCase : ¬relevanceGate true false true false ∧ ¬relevanceGate false false false false := by decide

-- 105 CMR 335, source 3624
def unpayable (claimed ACIP : Bool) := claimed && !ACIP
theorem unpayableCase : unpayable true false ∧ ¬unpayable true true := by decide

-- 105 CMR 360, source 3630
def planTeam (unit facility program residenceBoard agencies : Bool) := unit && facility && program && residenceBoard && agencies
theorem planTeamCase : ¬planTeam true true true false true ∧ planTeam true true true true true := by decide

-- 105 CMR 460, source 4215
def orderFine (days total : Nat) := decide (days * 10 ≤ total ∧ total ≤ days * 500)
theorem orderFineCase : orderFine 2 501 ∧ ¬orderFine 1 501 ∧ ¬orderFine 2 19 := by decide

-- 105 CMR 480, source 4315
def varianceGate (submitted approved timelyComment : Bool) (days : Nat) := submitted && (approved || (!timelyComment && decide (30 < days)))
theorem varianceGateCase : varianceGate true false false 31 ∧ ¬varianceGate true false true 31 ∧ ¬varianceGate false false false 31 := by decide

-- 105 CMR 590, source 4367
def renewPermit (annual prescribedForm : Bool) (prior : Nat) := annual && prescribedForm && decide (30 ≤ prior)
theorem renewPermitCase : renewPermit true true 30 ∧ ¬renewPermit true false 31 ∧ ¬renewPermit true true 29 := by decide

-- 105 CMR 605, source 4381
def listRequired (restaurant : Bool) (seats : Nat) := restaurant && decide (25 ≤ seats)
theorem listRequiredCase : listRequired true 25 ∧ ¬listRequired true 24 := by decide

-- 105 CMR 630, source 4389
def bagFineCap (prior : Nat) := if prior = 0 then 100 else 500
theorem bagFineCapCase : bagFineCap 0 = 100 ∧ bagFineCap 1 = 500 := by decide

-- 105 CMR 650, source 4402
def snuffLabel (warning lacksLocal : Bool) := (!warning, warning && lacksLocal)
theorem snuffLabelCase : snuffLabel false true = (true,false) ∧ snuffLabel true true = (false,true) := by decide

-- 105 CMR 660, source 4412
def testReport (packs tested : Nat) (twoEach averageReported : Bool) := twoEach && averageReported && decide (tested = 100 ∧ packs * 2 = tested)
theorem testReportCase : testReport 50 100 true true ∧ ¬testReport 50 100 false true := by decide

-- 105 CMR 665, source 4431
def retailFine (retailerOrAgent otherRule : Bool) (prior : Nat) (within36 : Bool) : Option Nat := if !retailerOrAgent || otherRule then none else if prior = 0 then some 1000 else if prior = 1 && within36 then some 2000 else none
theorem retailFineCase : retailFine true false 1 true = some 2000 ∧ retailFine false false 1 true = none := by decide

-- 105 CMR 670, source 4440
def needsWriting (physicianRequest emergency : Bool) := physicianRequest && !emergency
theorem needsWritingCase : needsWriting true false ∧ ¬needsWriting true true := by decide

-- 105 CMR 675, source 4456
def provisionalExpired (provisional meets345 : Bool) (days : Nat) := provisional && !meets345 && decide (30 < days)
theorem provisionalExpiredCase : provisionalExpired true false 31 ∧ ¬provisionalExpired true true 31 := by decide

-- 105 CMR 700, source 4468
def termination (death : Bool) (lead : Nat) := (!death && decide (lead < 30), death)
theorem terminationCase : termination false 29 = (true,false) ∧ termination true 0 = (false,true) := by decide

-- 105 CMR 721, source 4510
def mailFollowup (federalLimit post delivery : Nat) (markedOral : Bool) := markedOral && decide (post ≤ min 7 federalLimit ∧ delivery ≤ min 7 federalLimit)
theorem mailFollowupCase : ¬mailFollowup 5 5 6 true ∧ mailFollowup 9 6 7 true := by decide

-- 105 CMR 920, source 4627
def employerBan (employer oral written : Bool) := employer && (oral || written)
theorem employerBanCase : employerBan true false true ∧ employerBan true true false := by decide

-- 105 CMR 960, source 4639
def countyTerm (knowing007 : Bool) (years : Nat) := knowing007 && decide (5 ≤ years ∧ years ≤ 10)
theorem countyTermCase : countyTerm true 5 ∧ ¬countyTerm true 4 ∧ ¬countyTerm true 11 := by decide

-- 106 CMR 363, source 4809
def lumpAsset (received exempt140 : Bool) := received && !exempt140
theorem lumpAssetCase : lumpAsset true false ∧ ¬lumpAsset true true := by decide

-- 106 CMR 367, source 4960
def collection (suspendedYears : Nat) (relatedReferral : Bool) := (decide (3 ≤ suspendedYears), relatedReferral)
theorem collectionCase : collection 2 true = (false,true) ∧ collection 3 false = (true,false) := by decide

-- 106 CMR 706, source 5183
def adh (hearing decision : Nat) := decide (30 ≤ hearing ∧ hearing ≤ decision ∧ decision ≤ 90)
theorem adhCase : adh 30 90 ∧ ¬adh 60 91 := by decide

-- 106 CMR 708, source 5234
def fep (employer participant patternEarly : Bool) := (employer || participant, patternEarly)
theorem fepCase : fep false true false = (true,false) ∧ fep true false true = (true,true) := by decide

-- 110 CMR 2, source 5665
def calendarDefault (contextOverride expressWorking : Bool) := !(contextOverride || expressWorking)
theorem calendarDefaultCase : calendarDefault false false ∧ ¬calendarDefault false true := by decide

-- 111 CMR 1, source 5880
def skipInterior (period : Nat) (closed : Bool) := closed && decide (period < 7)
theorem skipInteriorCase : skipInterior 6 true ∧ ¬skipInterior 7 true ∧ ¬skipInterior 6 false := by decide

-- 111 CMR 10, source 5894
def sspGate (criteria aged blind disabled : Bool) := criteria && (aged || blind || disabled)
theorem sspGateCase : ¬sspGate false false true false ∧ sspGate true false false true := by decide

-- 111 CMR 11, source 5897
def mcbBlocked (chapter11 otherLaw : Bool) := !chapter11 && !otherLaw
theorem mcbBlockedCase : mcbBlocked false false ∧ ¬mcbBlocked false true := by decide

-- 111 CMR 3, source 5914
def committeeStart (year month day : Nat) := decide (year % 2 = 1 ∧ month = 10 ∧ day = 1)
theorem committeeStartCase : committeeStart 2025 10 1 ∧ ¬committeeStart 2026 10 1 := by decide

-- 111 CMR 6, source 5920
def fifthYear (approved specializedFive cooperative : Bool) := approved && (specializedFive || cooperative)
theorem fifthYearCase : fifthYear true false true ∧ ¬fifthYear false true true := by decide

-- 111 CMR 8, source 5931
def rmvReply (written sent blocked : Bool) := (written, written && sent && !blocked)
theorem rmvReplyCase : rmvReply true true true = (true,false) ∧ rmvReply true true false = (true,true) := by decide

-- 112 CMR 1, source 5940
def reviewBreach (daysUntilStart : Nat) (staffInterference : Bool) := staffInterference || decide (daysUntilStart > 20)
theorem reviewBreachCase : reviewBreach 20 true ∧ ¬reviewBreach 20 false ∧ reviewBreach 21 false := by decide

-- 112 CMR 3, source 5955
def interpreterViolation (signContractor employees subcontractors : Bool) := signContractor && (employees || subcontractors)
theorem interpreterViolationCase : interpreterViolation true false true ∧ interpreterViolation true true false := by decide

-- 112 CMR 6, source 5963
def discretionary (years : Nat) (officialSafe unavailable insufficient clinicianSafe : Bool) := decide (5 ≤ years) || officialSafe || ((unavailable || insufficient) && clinicianSafe)
theorem discretionaryCase : ¬discretionary 4 false false false true ∧ discretionary 4 false true false true ∧ discretionary 5 false false false false := by decide

-- 113 CMR 1, source 5978
def deemedDenied (answerFiled specificAdmission : Bool) := !(answerFiled && specificAdmission)
theorem deemedDeniedCase : deemedDenied false true ∧ deemedDenied true false ∧ ¬deemedDenied true true := by decide

-- 113 CMR 2, source 5981
def comparable (regular samePeriod similar interchangeable whole substantial : Bool) := regular && samePeriod && (similar || interchangeable) && (whole || substantial)
theorem comparableCase : comparable true true false true false true ∧ ¬comparable true false true true true true := by decide

-- 114.1 CMR 39, source 5986
def rateLimit (calculated avgCharge : Nat) := min calculated avgCharge
theorem rateLimitCase : rateLimit 300 250 = 250 ∧ rateLimit 210 250 = 210 := by decide

-- 114.1 CMR 40, source 6002
def intensityInput (provedNet : Bool) (intermediate rateYear : Nat) := if provedNet then some (max intermediate rateYear) else none
theorem intensityInputCase : intensityInput false 9 8 = none ∧ intensityInput true 9 8 = some 9 := by decide

-- 114.1 CMR 41, source 6014
def altSources (divisionInadequate divisionUnrepresentative : Bool) := divisionInadequate || divisionUnrepresentative
theorem altSourcesCase : altSources false true ∧ ¬altSources false false := by decide

-- 114.3 CMR 40, source 6023
def purchaseLimit (price : Nat) (months : List Nat) := decide (months.length = 10 ∧ price ≤ months.sum)
theorem purchaseLimitCase : purchaseLimit 99 [9,10,10,10,10,10,10,10,10,10] ∧ ¬purchaseLimit 100 [9,10,10,10,10,10,10,10,10,10] := by decide

-- 114.5 CMR 23, source 6030
def groupReport (memberMonths : Nat) (secondaryOrTertiary : Bool) : Option Bool := if secondaryOrTertiary then none else some (decide (36000 ≤ memberMonths))
theorem groupReportCase : groupReport 35999 false = some false ∧ groupReport 36000 false = some true ∧ groupReport 36000 true = none := by decide

-- 114.5 CMR 4, source 6037
def rateCompliant (costReimb : Bool) (charge approved payment : Nat) := decide (approved ≤ charge) && (costReimb || decide (approved ≤ payment))
theorem rateCompliantCase : rateCompliant true 50 50 40 ∧ ¬rateCompliant false 50 50 40 ∧ ¬rateCompliant true 50 60 60 := by decide

-- 114.6 CMR 10, source 6051
def diversionCap (improper : Nat) (collected : Nat) (creditedFund : Bool) := decide (collected ≤ 10000 * improper) && (decide (collected = 0) || creditedFund)
theorem diversionCapCase : diversionCap 2 15000 true ∧ ¬diversionCap 1 15000 true ∧ ¬diversionCap 2 15000 false := by decide

-- 121 CMR 1, source 6389
def hearingLead (days : Nat) (appellant representative : Bool) := (decide (10 ≤ days), appellant || representative)
theorem hearingLeadCase : hearingLead 9 false true = (false,true) ∧ hearingLead 10 false false = (true,false) := by decide

-- 121 CMR 2, source 6477
def careProof (completedYears : Nat) (selfDeclaration : Bool) := decide (completedYears < 2) && !selfDeclaration
theorem careProofCase : careProof 1 false ∧ ¬careProof 2 false ∧ ¬careProof 1 true := by decide

-- 121 CMR 3, source 6489
def continueRecovery (cashEnded outstanding ORInegative : Bool) := cashEnded && outstanding && !ORInegative
theorem continueRecoveryCase : continueRecovery true true false ∧ ¬continueRecovery true true true := by decide

-- 122 CMR 1, source 6504
def recordWindow (noRecord : Bool) (businessOrdinal : Nat) := noRecord && decide (1 ≤ businessOrdinal ∧ businessOrdinal ≤ 45)
theorem recordWindowCase : recordWindow true 45 ∧ ¬recordWindow true 46 ∧ ¬recordWindow false 1 := by decide

-- 123 CMR 2, source 6521
def witnessNotice (privateSession representation writtenToOVA prior : Bool) := privateSession && representation && !(writtenToOVA && prior)
theorem witnessNoticeCase : witnessNotice true true true false ∧ ¬witnessNotice true true true true := by decide

-- 124 CMR 2, source 6534
def funeralBounds (loss elsewhere award : Nat) := decide (award ≤ 13000 ∧ award ≤ loss - elsewhere)
theorem funeralBoundsCase : ¬funeralBounds 15000 3000 13000 ∧ funeralBounds 15000 3000 12000 ∧ ¬funeralBounds 20000 0 14000 := by decide

-- 129 CMR 2, source 6549
def dischargeCode (military : Bool) (digits : Nat) := military && decide (digits = 2 ∨ digits = 4)
theorem dischargeCodeCase : dischargeCode true 2 ∧ dischargeCode true 4 ∧ ¬dischargeCode false 4 := by decide

-- 129 CMR 3, source 6555
def dataDisposal (purposeComplete boardDestroy returnedAll destroyedAll : Bool) := purposeComplete && !(if boardDestroy then destroyedAll else returnedAll)
theorem dataDisposalCase : dataDisposal true true true false ∧ ¬dataDisposal true false true false := by decide

-- 129 CMR 4, source 6560
def claimsViolation (disclosed toCouncil stateLaw federalLaw : Bool) := disclosed && !(toCouncil || stateLaw || federalLaw)
theorem claimsViolationCase : claimsViolation true false false false ∧ ¬claimsViolation true true false false ∧ ¬claimsViolation true false false true := by decide

-- 130 CMR 416, source 6894
def repairCover (months : Nat) (written allDefects : Bool) := written && allDefects && decide (6 ≤ months)
theorem repairCoverCase : repairCover 6 true true ∧ ¬repairCover 6 true false ∧ ¬repairCover 5 true true := by decide

-- 101 CMR 314, source 203
def dentalGates (serviceDate : Nat) (agencyAuthorized agencyApproved : Bool) := (decide (20240601 ≤ serviceDate), agencyAuthorized && agencyApproved)
theorem dentalGatesCase : dentalGates 20240601 false false = (true,false) ∧ dentalGates 20240531 true true = (false,true) := by decide

theorem reviewUpper (consent : Bool) (e n : Nat) (h : 120 < n) :
    deemedSuitable consent e n false = true := by
  cases consent <;> simp [deemedSuitable] <;> omega

theorem serviceAuthority (d : Nat) (h : 20240601 ≤ d) (approval : Bool) :
    dentalGates d false approval = (true,false) := by simp [dentalGates,h]

theorem fineNonUnique (n : Nat) (h : 0 < n) :
    orderFine n (10*n) = true ∧ orderFine n (500*n) = true ∧ 10*n ≠ 500*n := by
  simp [orderFine]
  omega

theorem varianceComment (s : Bool) (d : Nat) :
    varianceGate s false true d = false := by simp [varianceGate]

theorem federalBound (f post delivery : Nat) (m : Bool)
    (h : mailFollowup f post delivery m = true) :
    post ≤ f ∧ delivery ≤ f ∧ post ≤ 7 ∧ delivery ≤ 7 := by
  simp [mailFollowup] at h
  omega

theorem adhGap (h d : Nat) (ok : adh h d = true) : d - h ≤ 60 := by
  simp [adh] at ok
  omega

theorem noResidual (cost paid award : Nat) (h : cost ≤ paid)
    (k : funeralBounds cost paid award = true) : award = 0 := by
  simp [funeralBounds] at k
  omega

theorem referralSeparate (n : Nat) :
    (collection n true).1 = (collection n false).1 := by rfl

theorem dispositionRequired (n : Nat) (u i : Bool) (young : n < 5)
    (h : discretionary n false u i true = true) :
    u = true ∨ i = true := by
  simp [discretionary,Nat.not_le.mpr young] at h
  exact h

theorem disclosureBoundary (a b c : Bool) :
    claimsViolation true a b c = true ↔ a = false ∧ b = false ∧ c = false := by
  cases a <;> cases b <;> cases c <;> decide

end HealthRegs24

#print axioms HealthRegs24.fineBandCase
#print axioms HealthRegs24.awardGateCase
#print axioms HealthRegs24.menuOKCase
#print axioms HealthRegs24.deemedSuitableCase
#print axioms HealthRegs24.repeatApplicationCase
#print axioms HealthRegs24.noticeRecipientCase
#print axioms HealthRegs24.forwardLateCase
#print axioms HealthRegs24.blockedLinkCase
#print axioms HealthRegs24.relevanceGateCase
#print axioms HealthRegs24.unpayableCase
#print axioms HealthRegs24.planTeamCase
#print axioms HealthRegs24.orderFineCase
#print axioms HealthRegs24.varianceGateCase
#print axioms HealthRegs24.renewPermitCase
#print axioms HealthRegs24.listRequiredCase
#print axioms HealthRegs24.bagFineCapCase
#print axioms HealthRegs24.snuffLabelCase
#print axioms HealthRegs24.testReportCase
#print axioms HealthRegs24.retailFineCase
#print axioms HealthRegs24.needsWritingCase
#print axioms HealthRegs24.provisionalExpiredCase
#print axioms HealthRegs24.terminationCase
#print axioms HealthRegs24.mailFollowupCase
#print axioms HealthRegs24.employerBanCase
#print axioms HealthRegs24.countyTermCase
#print axioms HealthRegs24.lumpAssetCase
#print axioms HealthRegs24.collectionCase
#print axioms HealthRegs24.adhCase
#print axioms HealthRegs24.fepCase
#print axioms HealthRegs24.calendarDefaultCase
#print axioms HealthRegs24.skipInteriorCase
#print axioms HealthRegs24.sspGateCase
#print axioms HealthRegs24.mcbBlockedCase
#print axioms HealthRegs24.committeeStartCase
#print axioms HealthRegs24.fifthYearCase
#print axioms HealthRegs24.rmvReplyCase
#print axioms HealthRegs24.reviewBreachCase
#print axioms HealthRegs24.interpreterViolationCase
#print axioms HealthRegs24.discretionaryCase
#print axioms HealthRegs24.deemedDeniedCase
#print axioms HealthRegs24.comparableCase
#print axioms HealthRegs24.rateLimitCase
#print axioms HealthRegs24.intensityInputCase
#print axioms HealthRegs24.altSourcesCase
#print axioms HealthRegs24.purchaseLimitCase
#print axioms HealthRegs24.groupReportCase
#print axioms HealthRegs24.rateCompliantCase
#print axioms HealthRegs24.diversionCapCase
#print axioms HealthRegs24.hearingLeadCase
#print axioms HealthRegs24.careProofCase
#print axioms HealthRegs24.continueRecoveryCase
#print axioms HealthRegs24.recordWindowCase
#print axioms HealthRegs24.witnessNoticeCase
#print axioms HealthRegs24.funeralBoundsCase
#print axioms HealthRegs24.dischargeCodeCase
#print axioms HealthRegs24.dataDisposalCase
#print axioms HealthRegs24.claimsViolationCase
#print axioms HealthRegs24.repairCoverCase
#print axioms HealthRegs24.dentalGatesCase
#print axioms HealthRegs24.reviewUpper
#print axioms HealthRegs24.serviceAuthority
#print axioms HealthRegs24.fineNonUnique
#print axioms HealthRegs24.varianceComment
#print axioms HealthRegs24.federalBound
#print axioms HealthRegs24.adhGap
#print axioms HealthRegs24.noResidual
#print axioms HealthRegs24.referralSeparate
#print axioms HealthRegs24.dispositionRequired
#print axioms HealthRegs24.disclosureBoundary
