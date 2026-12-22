import Std
namespace Practice25

-- 245 CMR 2, source 9811
def residualStatus (competent invalid : Bool) (prior : Option Bool) := if competent && invalid then some prior else none
theorem residualStatusCase : residualStatus true true (some false) = some (some false) ∧ residualStatus true true none = some none ∧ residualStatus false true (some true) = none := by decide

-- 248 CMR 10, source 9979
def temporaryGate (written permit lacksFixtures barred priorDenial unsafeFinding : Bool) (days : Nat) := written && permit && !(lacksFixtures || barred || priorDenial || unsafeFinding) && decide (days ≤ 60)
theorem temporaryGateCase : temporaryGate true true false false false false 60 ∧ ¬temporaryGate true true false false false false 61 ∧ ¬temporaryGate true true false true false false 10 := by decide

-- 248 CMR 11, source 9998
def trainingExceptions (licensed hardshipLost enrolled : Bool) := (licensed, !licensed, hardshipLost && enrolled)
theorem trainingExceptionsCase : trainingExceptions true true true = (true,false,true) ∧ trainingExceptions false false false = (false,true,false) := by decide

-- 248 CMR 3, source 10007
def plansDue (necessary requested minor : Bool) := !minor && (necessary || requested)
theorem plansDueCase : plansDue false true false ∧ ¬plansDue true true true := by decide

-- 248 CMR 4, source 10012
def largeGasRoute (fuelGas nfpa85 nfpa86 : Bool) (chamber : Nat) := fuelGas && !(nfpa85 || nfpa86) && decide (400000 < chamber)
theorem largeGasRouteCase : largeGasRoute true false false 400001 ∧ ¬largeGasRoute true false false 400000 ∧ ¬largeGasRoute true false true 600000 := by decide

-- 248 CMR 5, source 10019
def testTime (feet : Nat) := min 24 (max 1 ((feet + 99) / 100))
theorem testTimeCase : testTime 100 = 1 ∧ testTime 101 = 2 ∧ testTime 2401 = 24 := by decide

-- 248 CMR 7, source 10029
def burnerDuties (firingRate : Nat) := (decide (1000000 ≤ firingRate), decide (2500000 ≤ firingRate))
theorem burnerDutiesCase : burnerDuties 1000000 = (true,false) ∧ burnerDuties 2500000 = (true,true) := by decide

-- 248 CMR 8, source 10033
def jurisdiction (inspector board otherApproved : Bool) := inspector || board || otherApproved
theorem jurisdictionCase : jurisdiction false false true ∧ ¬jurisdiction false false false := by decide

-- 249 CMR 2, source 10039
def independentPractice (full otherLimitation : Bool) := full && !otherLimitation
theorem independentPracticeCase : independentPractice true false ∧ ¬independentPractice false false ∧ ¬independentPractice true true := by decide

-- 249 CMR 3, source 10046
def reinstatementA (form current missed late satisfactory : Bool) (periodHours : List Nat) := form && current && missed && late && satisfactory && periodHours.all (fun n => decide (15 ≤ n))
theorem reinstatementACase : reinstatementA true true true true true [15,15] ∧ ¬reinstatementA true true true true true [14,16] := by decide

-- 249 CMR 5, source 10058
def responseLate (validDispatch : Bool) (fromSend : Nat) := validDispatch && decide (30 < fromSend)
theorem responseLateCase : responseLate true 31 ∧ ¬responseLate true 30 ∧ ¬responseLate false 31 := by decide

-- 304 CMR 7, source 10829
def bikeExclusion (researchNatural listedBackcountry necessaryDCR : Bool) := (researchNatural || listedBackcountry) && !necessaryDCR
theorem bikeExclusionCase : bikeExclusion true false false ∧ ¬bikeExclusion false false false ∧ ¬bikeExclusion false true true := by decide

-- 309 CMR 2, source 10838
def feeConsequences (noticed paid30 paidInSuspension : Bool) (elapsed : Nat) := (noticed && !paid30, noticed && !paid30 && decide (elapsed > 90) && !paidInSuspension)
theorem feeConsequencesCase : feeConsequences true false true 91 = (true,false) ∧ feeConsequences true false false 91 = (true,true) := by decide

-- 309 CMR 3, source 10845
def examCompliance (exams : Nat) (multipleChoice regulatory technical : Bool) := decide (1 ≤ exams) && multipleChoice && regulatory && technical
theorem examComplianceCase : ¬examCompliance 2 true true false ∧ examCompliance 1 true true true := by decide

-- 309 CMR 4, source 10853
def influence (client prospect claimsImproper inducement threat : Bool) := (client || prospect) && claimsImproper && (inducement || threat)
theorem influenceCase : influence false true true false true ∧ ¬influence true false true false false := by decide

-- 309 CMR 5, source 10859
def redact (published identifying writtenConsent : Bool) := published && identifying && !writtenConsent
theorem redactCase : redact true true false ∧ ¬redact true true true := by decide

-- 309 CMR 6, source 10860
def sealViolation (opinion responsible transferred prepared supervised : Bool) := !opinion || !responsible || transferred || !(prepared || supervised)
theorem sealViolationCase : sealViolation true false false false true ∧ ¬sealViolation true true false false true ∧ sealViolation true true true true true := by decide

-- 309 CMR 7, source 10867
def deemedAdmission (answerDay : Option Nat) := decide (21 < answerDay.getD 22)
theorem deemedAdmissionCase : ¬deemedAdmission (some 21) ∧ deemedAdmission (some 22) ∧ deemedAdmission none := by decide

-- 309 CMR 8, source 10893
def laterPayment (board express written : Bool) (ordinary special : Nat) := if board && express && written then special else ordinary
theorem laterPaymentCase : laterPayment true true false 15 45 = 15 ∧ laterPayment true true true 15 45 = 45 := by decide

-- 309 CMR 9, source 10895
def inactiveAllowed (inactiveMonths sinceActive : Nat) := decide (inactiveMonths ≤ 24 ∧ sinceActive ≤ 24)
theorem inactiveAllowedCase : ¬inactiveAllowed 1 25 ∧ inactiveAllowed 24 24 := by decide

-- 312 CMR 2, source 12634
def dispositionElection (specialUse board secretary : Bool) (months : Nat) := !specialUse && board && secretary && decide (months ≤ 6)
theorem dispositionElectionCase : dispositionElection false true true 6 ∧ ¬dispositionElection true true true 1 ∧ ¬dispositionElection false true false 5 := by decide

-- 313 CMR 11, source 12638
def watershedFiling (hand inHours : Bool) (delivered nextBusiness received : Nat) := if hand then (if inHours then delivered else nextBusiness) else received
theorem watershedFilingCase : watershedFiling false true 1 2 4 = 4 ∧ watershedFiling true false 1 2 4 = 2 := by decide

-- 313 CMR 4, source 12659
def basinReview (unchanged significant failsCriteria heard : Bool) := (unchanged, (significant || failsCriteria) && heard)
theorem basinReviewCase : basinReview true false true true = (true,true) ∧ basinReview false true false false = (false,false) := by decide

-- 320 CMR 2, source 12828
def emergencyDuties (immediate contrary repairClosure : Bool) (days : Nat) := (immediate && contrary && !repairClosure && decide (days > 90), repairClosure)
theorem emergencyDutiesCase : emergencyDuties true true false 91 = (true,false) ∧ emergencyDuties true true true 91 = (false,true) ∧ emergencyDuties true true false 90 = (false,false) := by decide

-- 321 CMR 10, source 12832
def alterationAppeal (aggrievedOwner certified reasonable : Bool) (file hearing decision : Nat) := aggrievedOwner && certified && reasonable && decide (file ≤ 21 ∧ file ≤ hearing ∧ hearing ≤ 120 ∧ hearing ≤ decision ∧ decision ≤ hearing + 60)
theorem alterationAppealCase : alterationAppeal true true true 21 120 180 ∧ ¬alterationAppeal true true true 21 121 180 := by decide

-- 321 CMR 11, source 12833
def specialMeeting (written : Bool) (members : Nat) := written && decide (2 ≤ members)
theorem specialMeetingCase : specialMeeting true 2 ∧ ¬specialMeeting false 3 ∧ ¬specialMeeting true 1 := by decide

-- 321 CMR 2, source 12834
def preserveLog (retainedTwo reasonable authorized available : Bool) := !retainedTwo || (reasonable && authorized && !available)
theorem preserveLogCase : preserveLog true true true false ∧ ¬preserveLog true true false false := by decide

-- 321 CMR 3, source 12835
def falconRenew (annualReport divisionForm fee25 : Bool) := annualReport && divisionForm && fee25
theorem falconRenewCase : falconRenew true true true ∧ ¬falconRenew true false true := by decide

-- 321 CMR 4, source 12836
def troutLimit (brook brown tiger rainbow : Nat) := decide (brook + brown + tiger + rainbow ≤ 8)
theorem troutLimitCase : troutLimit 2 2 2 2 ∧ ¬troutLimit 3 3 3 0 := by decide

-- 321 CMR 5, source 12837
def cfrRequest (written reasons biological : Bool) (noticeDay : Nat) (noticeWritten : Bool) := (written && reasons && biological, noticeWritten && decide (noticeDay ≤ 60))
theorem cfrRequestCase : cfrRequest true true true 61 true = (true,false) ∧ cfrRequest true true true 60 true = (true,true) := by decide

-- 321 CMR 7, source 12838
def sanctuaryAlcohol (inside beverage useOrConsume possess : Bool) := inside && beverage && (useOrConsume || possess)
theorem sanctuaryAlcoholCase : sanctuaryAlcohol true true false true ∧ ¬sanctuaryAlcohol true false true true := by decide

-- 321 CMR 9, source 12839
def amphibianRoute (amphibian categorical otherPermit : Bool) := (amphibian && !categorical, otherPermit)
theorem amphibianRouteCase : amphibianRoute true false true = (true,true) ∧ amphibianRoute true true false = (false,false) := by decide

-- 323 CMR 1, source 12983
def falseTitle (falsify soldFalse repeatOffense : Bool) (fine : Nat) := (falsify || soldFalse) && (if repeatOffense then decide (1000 ≤ fine ∧ fine ≤ 2000) else decide (fine = 500))
theorem falseTitleCase : falseTitle false true false 500 ∧ ¬falseTitle false true true 500 ∧ falseTitle true false true 1000 := by decide

-- 323 CMR 2, source 12988
def boatClocks (death missingRisk injury graveRisk : Bool) (damage : Nat) := let trigger := death || missingRisk || injury || decide (500 ≤ damage); (trigger && !(death || graveRisk), death || graveRisk)
theorem boatClocksCase : boatClocks false false false false 499 = (false,false) ∧ boatClocks false false false false 500 = (true,false) ∧ boatClocks false false true true 0 = (false,true) := by decide

-- 323 CMR 3, source 13004
def arrestorBreach (operates recreational snowmobile equipped : Bool) := operates && recreational && !snowmobile && !equipped
theorem arrestorBreachCase : arrestorBreach true true false false ∧ ¬arrestorBreach true true true false := by decide

-- 323 CMR 4, source 13009
def headway (minimumSteerable kneeling sitting : Bool) := minimumSteerable && (kneeling || sitting)
theorem headwayCase : ¬headway true false false ∧ headway true true false := by decide

-- 323 CMR 6, source 13016
def commercialTube (age adult : Nat) (accompanied direct : Bool) := decide (10 ≤ age) && (decide (15 ≤ age) || (accompanied && direct && decide (18 ≤ adult)))
theorem commercialTubeCase : ¬commercialTube 9 30 true true ∧ commercialTube 10 18 true true ∧ ¬commercialTube 14 17 true true ∧ commercialTube 15 0 false false := by decide

-- 325 CMR 2, source 13024
def returnSalmon (damZone otherViolation : Bool) := damZone || otherViolation
theorem returnSalmonCase : returnSalmon true false ∧ returnSalmon false true := by decide

-- 345 CMR 1, source 13376
def writtenComment (written : Bool) (elapsed : Nat) := written && decide (elapsed ≤ 60)
theorem writtenCommentCase : writtenComment true 60 ∧ ¬writtenComment true 61 := by decide

-- 345 CMR 3, source 13392
def decisions (tentative objectionsClosed finalDay : Nat) := decide (tentative ≤ 30 ∧ tentative ≤ objectionsClosed ∧ objectionsClosed ≤ finalDay ∧ finalDay ≤ objectionsClosed + 45)
theorem decisionsCase : decisions 30 50 95 ∧ ¬decisions 30 50 96 := by decide

-- 345 CMR 4, source 13402
def assessmentDay (writtenNotice : Option Nat) := writtenNotice.map (fun d => d + 90)
theorem assessmentDayCase : assessmentDay (some 8) = some 98 ∧ assessmentDay none = none := by decide

-- 360 CMR 1, source 13409
def authorityFiling (hand inHours : Bool) (sent delivered nextBusiness : Nat) := if hand then (if inHours then delivered else nextBusiness) else sent
theorem authorityFilingCase : authorityFiling false false 2 6 7 = 2 ∧ authorityFiling true false 2 6 7 = 7 := by decide

-- 360 CMR 10, source 13438
def dischargeCharge (hours : Nat) (minimal : Bool) (waiver : Nat) := let gross := 60 * max 3 hours; if waiver ≤ gross && (minimal || waiver = 0) then some (gross - waiver) else none
theorem dischargeChargeCase : dischargeCharge 1 false 0 = some 180 ∧ dischargeCharge 4 true 240 = some 0 ∧ dischargeCharge 4 false 1 = none := by decide

-- 360 CMR 11, source 13496
def continuationTimely (letter endDay : Nat) := decide (letter + 180 ≤ endDay)
theorem continuationTimelyCase : continuationTimely 10 190 ∧ ¬continuationTimely 11 190 := by decide

-- 360 CMR 12, source 13515
def leakReport (month day : Nat) (priorCalendar allActivities : Bool) := priorCalendar && allActivities && decide (month < 6 ∨ (month = 6 ∧ day ≤ 30))
theorem leakReportCase : leakReport 6 30 true true ∧ ¬leakReport 6 30 false true ∧ ¬leakReport 7 1 true true := by decide

-- 360 CMR 2, source 13538
def waterCap (dailyViolations : List Nat) := dailyViolations.sum * 10000
theorem waterCapCase : waterCap [2] = 20000 ∧ waterCap [1,1] = 20000 ∧ waterCap [2,1] = 30000 := by decide

-- 400 CMR 10, source 13547
def creditGate (succeedingIndex assigned tax used : Nat) := decide (succeedingIndex ≤ 5 ∧ used ≤ assigned ∧ used ≤ tax)
theorem creditGateCase : creditGate 5 75 75 75 ∧ ¬creditGate 6 75 75 1 ∧ ¬creditGate 1 75 60 75 := by decide

-- 400 CMR 2, source 13559
def newPermit (identifiedDays extensionDays : Nat) (newlyNeeded : Bool) := newlyNeeded && decide (identifiedDays ≤ 150 ∧ extensionDays ≤ 30)
theorem newPermitCase : newPermit 150 30 true ∧ ¬newPermit 151 30 true ∧ ¬newPermit 149 31 true := by decide

-- 400 CMR 3, source 13576
def appealClocks (automatic noticeBoth administrative postIssue : Bool) := (automatic && noticeBoth, administrative && postIssue)
theorem appealClocksCase : appealClocks true false true true = (false,true) ∧ appealClocks true true false true = (true,false) := by decide

-- 400 CMR 4, source 13579
def registryLate (feasible : Bool) (hoursSinceDOR : Nat) := feasible && decide (hoursSinceDOR > 24)
theorem registryLateCase : registryLate true 25 ∧ ¬registryLate false 25 ∧ ¬registryLate true 24 := by decide

-- 400 CMR 7, source 13583
def annualRoom (issued proposed : Nat) := decide (issued + proposed ≤ 1000000)
theorem annualRoomCase : annualRoom 999999 1 ∧ ¬annualRoom 999999 2 := by decide

-- 400 CMR 8, source 13594
def noticeBreach (ordinalReading statusLost suspended revoked materialOther : Bool) (days : Nat) := if ordinalReading then some ((statusLost || suspended || revoked || materialOther) && decide (5 < days)) else none
theorem noticeBreachCase : noticeBreach true true false false false 6 = some true ∧ noticeBreach false true false false false 6 = none := by decide

-- 400 CMR 9, source 13602
def dataCenter (complete : Bool) (elapsed : Nat) (decisionDay : Option Nat) := complete && decide (elapsed > 60) && decide (decisionDay.getD 61 > 60)
theorem dataCenterCase : dataCenter true 61 none ∧ ¬dataCenter true 61 (some 60) ∧ ¬dataCenter false 99 none := by decide

-- 425 CMR 2, source 13609
def barRoutes (denied removed uncooperative badInfo substantive : Bool) := ((denied || removed) && (uncooperative || badInfo), removed && substantive)
theorem barRoutesCase : barRoutes true false false false true = (false,false) ∧ barRoutes false true true false true = (true,true) := by decide

-- 429 CMR 2, source 13614
def taxTerm (agreement proposed : Nat) := decide (proposed ≤ agreement ∧ proposed ≤ 20)
theorem taxTermCase : taxTerm 25 20 ∧ ¬taxTerm 25 21 ∧ ¬taxTerm 12 13 := by decide

-- 453 CMR 3, source 13777
def employmentBreach (knowinglyUnauthorized bonaFide completed retained supporting : Bool) := knowinglyUnauthorized && !(bonaFide || (completed && retained && supporting))
theorem employmentBreachCase : ¬employmentBreach true false true true true ∧ employmentBreach true false true false true := by decide

-- 458 CMR 2, source 14071
def coverageLost (elected : Bool) (missed : Nat) := elected && decide (2 < missed ∧ missed ≤ 4)
theorem coverageLostCase : ¬coverageLost true 2 ∧ coverageLost true 3 ∧ ¬coverageLost false 4 := by decide

/- 249 CMR 3.04(3). Evidence common to (a) is kept distinct from
   (a)'s introductory time scope. "overFive" is a strict anniversary
   comparison, not a count of full years. -/
structure Reinstatement where
  overFive : Bool
  twoYearsElsewhere : Bool
  itemsA : Bool
  allCertified : Bool
  competent : Bool

def shortPath (s : Reinstatement) := !s.overFive && s.itemsA

def itemsB (s : Reinstatement) := s.itemsA && s.allCertified

def pathB (s : Reinstatement) := s.overFive && s.twoYearsElsewhere && itemsB s

def fullAReference (s : Reinstatement) :=
  s.overFive && s.twoYearsElsewhere && shortPath s && s.allCertified

def sameSenseC (s : Reinstatement) :=
  s.overFive && !pathB s && pathB s && s.competent

def documentsC (s : Reinstatement) :=
  s.overFive && !pathB s && itemsB s && s.competent

def stagedC (entry finalState : Reinstatement) :=
  entry.overFive && !pathB entry && pathB finalState && finalState.competent

theorem bDeadOnFullA (s : Reinstatement) : fullAReference s = false := by
  unfold fullAReference shortPath
  cases h : s.overFive <;> simp

theorem cDeadSameScope (s : Reinstatement) : sameSenseC s = false := by
  unfold sameSenseC
  cases h : pathB s <;> simp

theorem documentsExact (s : Reinstatement) :
    documentsC s = true ↔ s.overFive = true ∧ s.twoYearsElsewhere = false ∧
      s.itemsA = true ∧ s.allCertified = true ∧ s.competent = true := by
  rcases s with ⟨o,t,a,b,c⟩
  cases o <;> cases t <;> cases a <;> cases b <;> cases c <;> decide

theorem scopeWitness :
    let s : Reinstatement := ⟨true,false,true,true,true⟩
    documentsC s = true ∧ sameSenseC s = false ∧ pathB s = false := by decide

theorem cureWitness :
    let intake : Reinstatement := ⟨true,true,true,false,true⟩
    let decision : Reinstatement := { intake with allCertified := true }
    stagedC intake decision = true ∧ documentsC intake = false ∧
    documentsC decision = false ∧ sameSenseC decision = false := by decide

theorem stagedRequiresChange (s : Reinstatement) : stagedC s s = false := by
  exact cDeadSameScope s

theorem twoDates (sent received due : Nat) (h : sent ≤ due) (r : due < received) :
    authorityFiling false true sent received received ≤ due ∧
    due < watershedFiling false true sent received received := by
  exact ⟨h,r⟩

theorem outerAppeal (f h d : Nat) (ok : alterationAppeal true true true f h d = true) :
    d ≤ 180 := by
  simp [alterationAppeal] at ok
  omega

theorem burnerNested (r : Nat) (h : (burnerDuties r).2 = true) :
    (burnerDuties r).1 = true := by
  simp [burnerDuties] at *
  omega

theorem durationConflict (feet : Nat) (h : 2400 < feet) :
    testTime feet = 24 ∧ testTime feet < (feet + 99) / 100 := by
  unfold testTime
  omega

theorem childMinimum (age adult : Nat) (a d : Bool)
    (ok : commercialTube age adult a d = true) (child : age < 15) :
    10 ≤ age ∧ 18 ≤ adult ∧ a = true ∧ d = true := by
  simp [commercialTube,Nat.not_le.mpr child] at ok
  exact ⟨ok.1,ok.2.2,ok.2.1.1,ok.2.1.2⟩

theorem lateDetermination (d t : Nat) (early : 60 < d) (past : 60 < t) :
    dataCenter true t (some d) = true := by simp [dataCenter,early,past]

theorem surplusCannotCure (n : Nat) (h : n < 15) (others : List Nat) :
    reinstatementA true true true true true (n :: others) = false := by
  simp [reinstatementA,Nat.not_le.mpr h]

theorem unboundedObjectionClose (bound : Nat) :
    decisions 30 (bound+30) (bound+75) = true ∧ bound < bound+75 := by
  simp [decisions]

end Practice25

#print axioms Practice25.residualStatusCase
#print axioms Practice25.temporaryGateCase
#print axioms Practice25.trainingExceptionsCase
#print axioms Practice25.plansDueCase
#print axioms Practice25.largeGasRouteCase
#print axioms Practice25.testTimeCase
#print axioms Practice25.burnerDutiesCase
#print axioms Practice25.jurisdictionCase
#print axioms Practice25.independentPracticeCase
#print axioms Practice25.reinstatementACase
#print axioms Practice25.responseLateCase
#print axioms Practice25.bikeExclusionCase
#print axioms Practice25.feeConsequencesCase
#print axioms Practice25.examComplianceCase
#print axioms Practice25.influenceCase
#print axioms Practice25.redactCase
#print axioms Practice25.sealViolationCase
#print axioms Practice25.deemedAdmissionCase
#print axioms Practice25.laterPaymentCase
#print axioms Practice25.inactiveAllowedCase
#print axioms Practice25.dispositionElectionCase
#print axioms Practice25.watershedFilingCase
#print axioms Practice25.basinReviewCase
#print axioms Practice25.emergencyDutiesCase
#print axioms Practice25.alterationAppealCase
#print axioms Practice25.specialMeetingCase
#print axioms Practice25.preserveLogCase
#print axioms Practice25.falconRenewCase
#print axioms Practice25.troutLimitCase
#print axioms Practice25.cfrRequestCase
#print axioms Practice25.sanctuaryAlcoholCase
#print axioms Practice25.amphibianRouteCase
#print axioms Practice25.falseTitleCase
#print axioms Practice25.boatClocksCase
#print axioms Practice25.arrestorBreachCase
#print axioms Practice25.headwayCase
#print axioms Practice25.commercialTubeCase
#print axioms Practice25.returnSalmonCase
#print axioms Practice25.writtenCommentCase
#print axioms Practice25.decisionsCase
#print axioms Practice25.assessmentDayCase
#print axioms Practice25.authorityFilingCase
#print axioms Practice25.dischargeChargeCase
#print axioms Practice25.continuationTimelyCase
#print axioms Practice25.leakReportCase
#print axioms Practice25.waterCapCase
#print axioms Practice25.creditGateCase
#print axioms Practice25.newPermitCase
#print axioms Practice25.appealClocksCase
#print axioms Practice25.registryLateCase
#print axioms Practice25.annualRoomCase
#print axioms Practice25.noticeBreachCase
#print axioms Practice25.dataCenterCase
#print axioms Practice25.barRoutesCase
#print axioms Practice25.taxTermCase
#print axioms Practice25.employmentBreachCase
#print axioms Practice25.coverageLostCase
#print axioms Practice25.bDeadOnFullA
#print axioms Practice25.cDeadSameScope
#print axioms Practice25.documentsExact
#print axioms Practice25.scopeWitness
#print axioms Practice25.cureWitness
#print axioms Practice25.stagedRequiresChange
#print axioms Practice25.twoDates
#print axioms Practice25.outerAppeal
#print axioms Practice25.burnerNested
#print axioms Practice25.durationConflict
#print axioms Practice25.childMinimum
#print axioms Practice25.lateDetermination
#print axioms Practice25.surplusCannotCure
#print axioms Practice25.unboundedObjectionClose
