import Std
namespace GamingRegs

-- 205 CMR 10.00, source 8212
def hardship (current payStub illness tragedy : Bool) := current && payStub && (illness || tragedy)
theorem hardshipCase : hardship true true false true ∧ ¬hardship true false true false := by decide

-- 205 CMR 101.00, source 8219
def newIssue (raisedBelow inBrief : Bool) := inBrief && !raisedBelow
theorem newIssueCase : newIssue false true ∧ ¬newIssue true true := by decide

-- 205 CMR 102.00, source 8223
def deemedDenied (days : Nat) (actedInTime : Bool) := decide (60 < days) && !actedInTime
theorem deemedDeniedCase : deemedDenied 61 false ∧ ¬deemedDenied 61 true := by decide

-- 205 CMR 104.00, source 8229
def delegated (original amended suspended modified revoked : Bool) := original && !(amended || suspended || modified || revoked)
theorem delegatedCase : delegated true false false false false ∧ ¬delegated true false true false false := by decide

-- 205 CMR 105.00, source 8235
def procedure (forfeiture complies94C : Bool) := forfeiture && !complies94C
theorem procedureCase : procedure true false ∧ ¬procedure true true := by decide

-- 205 CMR 106.00, source 8242
def timely (due actual : Nat) (_electronic : Bool) := decide (actual ≤ due)
theorem timelyCase : ∀ d t, timely d t true = timely d t false := by intros; rfl

-- 205 CMR 107.00, source 8246
def selfOnly (natural bar ex1 ex2 other : Bool) := natural && !bar && !ex1 && !ex2 && other
theorem selfOnlyCase : selfOnly true false false false true ∧ ¬selfOnly true false true false true := by decide

-- 205 CMR 108.00, source 8250
def missingDisclosure (required name date nature : Bool) := required && !(name && date && nature)
theorem missingDisclosureCase : missingDisclosure true true true false ∧ ¬missingDisclosure false true true false := by decide

-- 205 CMR 109.00, source 8251
def reasonable (emergency promptlyPossible : Bool) := emergency && promptlyPossible
theorem reasonableCase : reasonable true true ∧ ¬reasonable true false := by decide

-- 205 CMR 11.00, source 8252
def generalFund (remaining : Nat) := remaining - 4500000
theorem generalFundCase : generalFund 4500001 = 1 ∧ generalFund 4500000 = 0 := by decide

-- 205 CMR 110.00, source 8257
def phases (category : Nat) : Option Nat := if category = 1 ∨ category = 2 then some 2 else none
theorem phasesCase : phases 1 = phases 2 ∧ phases 2 = some 2 ∧ phases 3 = none := by decide

-- 205 CMR 111.00, source 8263
def surrenderEnd (grantYear : Nat) := grantYear + 5
theorem surrenderEndCase : surrenderEnd 2023 = 2028 ∧ surrenderEnd 2023 ≠ 2027 := by decide

-- 205 CMR 112.00, source 8265
def infoDue (days : Nat) (specified : Option Nat) := decide (days ≤ specified.getD 10)
theorem infoDueCase : infoDue 11 (some 12) ∧ ¬infoDue 11 none := by decide

-- 205 CMR 114.00, source 8269
def fundResponse (served now : Nat) := decide (served ≤ now ∧ now ≤ served + 7)
theorem fundResponseCase : fundResponse 20 27 ∧ ¬fundResponse 20 28 := by decide

-- 205 CMR 115.00, source 8276
def barPhaseTwo (positive entertained : Bool) := entertained && !positive
theorem barPhaseTwoCase : barPhaseTwo false true ∧ ¬barPhaseTwo true true := by decide

-- 205 CMR 116.00, source 8286
def rfaVoid (covered qualification : Bool) (file closeDay : Nat) := covered && qualification && decide (closeDay < file + 121)
theorem rfaVoidCase : rfaVoid true true 8 128 ∧ ¬rfaVoid true true 8 129 := by decide

-- 205 CMR 117.00, source 8288
def boundSecond (phaseOne bindingByFirst : Bool) := phaseOne && bindingByFirst
theorem boundSecondCase : boundSecond true true ∧ ¬boundSecond true false := by decide

-- 205 CMR 118.00, source 8294
def actionWindow (days : Nat) := decide (30 ≤ days ∧ days ≤ 90)
theorem actionWindowCase : actionWindow 30 ∧ actionWindow 90 ∧ ¬actionWindow 91 := by decide

-- 205 CMR 119.00, source 8299
def startReview (submitted complete : Bool) := submitted && complete
theorem startReviewCase : startReview true true ∧ ¬startReview true false := by decide

-- 205 CMR 12.00, source 8307
def enclosure (clean sanitized : Bool) := clean && sanitized
theorem enclosureCase : enclosure true true ∧ ¬enclosure true false := by decide

-- 205 CMR 120.00, source 8314
def environment (inFindings necessaryForCh30 : Bool) := inFindings && necessaryForCh30
theorem environmentCase : environment true true ∧ ¬environment true false := by decide

-- 205 CMR 121.00, source 8317
def fiscalStart (year month : Nat) := if month < 7 then year - 1 else year
theorem fiscalStartCase : fiscalStart 2024 6 = 2023 ∧ fiscalStart 2024 7 = 2024 := by decide

-- 205 CMR 122.00, source 8321
def capitalOne (usd : Nat) := decide (500000000 ≤ usd)
theorem capitalOneCase : capitalOne 500000000 ∧ ¬capitalOne 499999999 := by decide

-- 205 CMR 123.00, source 8326
def posting (promptWeb agreement summary : Bool) := promptWeb && agreement && summary
theorem postingCase : posting true true true ∧ ¬posting true true false := by decide

-- 205 CMR 124.00, source 8331
def polls (opens closes : Nat) := decide (345 ≤ opens ∧ opens ≤ 420 ∧ opens + 780 ≤ closes ∧ 1200 ≤ closes)
theorem pollsCase : polls 345 1200 ∧ ¬polls 345 1125 ∧ polls 420 1200 := by decide

-- 205 CMR 125.00, source 8334
def reply (written : Bool) (daysAfterReceipt : Nat) := written && decide (daysAfterReceipt ≤ 10)
theorem replyCase : reply true 10 ∧ ¬reply false 10 := by decide

-- 205 CMR 126.00, source 8335
def venueArbitrate (elapsed : Nat) (agreementBy30 : Bool) := decide (30 < elapsed) && !agreementBy30
theorem venueArbitrateCase : venueArbitrate 31 false ∧ ¬venueArbitrate 31 true := by decide

-- 205 CMR 127.00, source 8340
def mitigation (order now : Nat) (agreedBy60 : Bool) := decide (now > order + 60) && !agreedBy60
theorem mitigationCase : mitigation 4 65 false ∧ ¬mitigation 4 65 true := by decide

-- 205 CMR 128.00, source 8343
def display (copy inside conspicuous continuous : Bool) := copy && inside && conspicuous && continuous
theorem displayCase : display true true true true ∧ ¬display true true true false := by decide

-- 205 CMR 129.00, source 8344
def assumption (covered change exception : Bool) := covered && change && !exception
theorem assumptionCase : assumption true true false ∧ ¬assumption true true true := by decide

-- 205 CMR 13.00, source 8345
def oldPrivilege (racing issued validOnDate : Bool) := racing && issued && validOnDate
theorem oldPrivilegeCase : oldPrivilege true true true ∧ ¬oldPrivilege true true false := by decide

-- 205 CMR 130.00, source 8350
def bond (filed starts : Nat) (executed approved payable : Bool) := decide (filed < starts) && executed && approved && payable
theorem bondCase : bond 1 2 true true true ∧ ¬bond 2 2 true true true := by decide

-- 205 CMR 131.00, source 8353
def thirdNeutral (elapsed : Nat) (selectedBy5 : Bool) := !selectedBy5 && decide (elapsed > 5)
theorem thirdNeutralCase : thirdNeutral 6 false ∧ ¬thirdNeutral 6 true := by decide

-- 205 CMR 132.00, source 8354
def civilPenalty (bureauFinding s36 : Bool) (_recommended : Bool) := bureauFinding && s36
theorem civilPenaltyCase : civilPenalty true true true ∧ civilPenalty true true false := by decide

-- 205 CMR 133.00, source 8358
def receipt (gaming : Bool) (dayAfter : Nat) := gaming && decide (1 ≤ dayAfter ∧ dayAfter ≤ 7)
theorem receiptCase : receipt true 7 ∧ ¬receipt true 8 := by decide

-- 205 CMR 134.00, source 8378
def employeeTerm (renewal : Bool) := if renewal then 3 else 5
theorem employeeTermCase : employeeTerm true = 3 ∧ employeeTerm false = 5 := by decide

-- 205 CMR 135.00, source 8386
def construction (toCommission toRep : Bool) (days : Nat) := (toCommission || toRep) && decide (days ≤ 10)
theorem constructionCase : construction false true 10 ∧ ¬construction true false 11 := by decide

-- 205 CMR 136.00, source 8394
def beverageExpiry (issue : Nat) := issue + 3
theorem beverageExpiryCase : beverageExpiry 2025 = 2028 := by decide

-- 205 CMR 137.00, source 8402
def inventory (change update : Nat) := decide (change ≤ update ∧ update ≤ change + 10)
theorem inventoryCase : inventory 10 20 ∧ ¬inventory 10 21 := by decide

-- 205 CMR 138.00, source 8411
def layout (days extensions : Nat) := decide (extensions ≤ 1 ∧ days ≤ 30 + extensions * 30)
theorem layoutCase : layout 60 1 ∧ ¬layout 31 0 ∧ ¬layout 61 2 := by decide

-- 205 CMR 139.00, source 8485
def casinoAuditLate (required written : Bool) (days : Nat) := required && (!written || decide (15 < days))
theorem casinoAuditLateCase : casinoAuditLate true false 15 ∧ ¬casinoAuditLate false false 16 := by decide

-- 205 CMR 140.00, source 8491
def report (taxYear filed : Nat) := decide (filed ≤ (taxYear + 1) * 10000 + 315)
theorem reportCase : report 2024 20250315 ∧ ¬report 2024 20250316 := by decide

-- 205 CMR 141.00, source 8497
def retest (failed present : Bool) (months : Nat) := present && (if failed then decide (months < 12) else decide (months = 12))
theorem retestCase : retest false true 12 ∧ ¬retest true true 12 := by decide

-- 205 CMR 142.00, source 8503
def office (ordinary inUse : Bool) := ordinary || inUse
theorem officeCase : office false true ∧ ¬office false false := by decide

-- 205 CMR 143.00, source 8504
def threshold (gross _stake : Nat) := decide (1200 ≤ gross)
theorem thresholdCase : threshold 1200 1 ∧ ¬threshold 1199 0 := by decide

-- 205 CMR 144.00, source 8521
def labRenew (paid : Nat) (existing : Bool) := existing && decide (paid = 2000)
theorem labRenewCase : labRenew 2000 true ∧ ¬labRenew 1999 true := by decide

-- 205 CMR 145.00, source 8522
def filings (beforeStart : Bool) (gapDays : Nat) := beforeStart && decide (gapDays = 30)
theorem filingsCase : filings true 30 ∧ ¬filings false 30 := by decide

-- 205 CMR 146.00, source 8576
def tiles (hours : Nat) := decide (hours ≤ 12)
theorem tilesCase : tiles 12 ∧ ¬tiles 13 := by decide

-- 205 CMR 147.00, source 8589
def trial (first last opens closes : Nat) := decide (first = opens ∧ last = closes)
theorem trialCase : trial 1 9 1 9 ∧ ¬trial 1 9 1 8 := by decide

-- 205 CMR 149.00, source 8596
def splitFund (associations : Nat) := decide (1 < associations)
theorem splitFundCase : splitFund 2 ∧ ¬splitFund 1 := by decide

-- 205 CMR 14.00, source 8487
def horseMeeting (inState intends : Bool) := inState && intends
theorem horseMeetingCase : horseMeeting true true ∧ ¬horseMeeting false true := by decide

-- 205 CMR 15.00, source 8599
def raceSuitability (durableAge : Option Nat) (temporaryLast simultaneous : Bool) := (durableAge.any (· ≤ 4)) || temporaryLast || simultaneous
theorem raceSuitabilityCase : raceSuitability (some 4) false false ∧ ¬raceSuitability (some 5) false false ∧ raceSuitability none false true := by decide

-- 205 CMR 150.00, source 8610
def underageReport (ieb : Bool) (day : Nat) := ieb && decide (1 ≤ day ∧ day ≤ 10)
theorem underageReportCase : underageReport true 10 ∧ ¬underageReport true 11 := by decide

-- 205 CMR 151.00, source 8611
def barCasino (k cmr applicable : Bool) := !(k && cmr && applicable)
theorem barCasinoCase : barCasino true false true ∧ ¬barCasino true true true := by decide

-- 205 CMR 152.00, source 8618
def service (registered certified receipt dailyGeneral week : Bool) := ((registered || certified) && receipt) || (dailyGeneral && week)
theorem serviceCase : service false false false true true ∧ ¬service true false false false false := by decide

-- 205 CMR 153.00, source 8626
def appropriation (beforeFeb written emergency : Bool) := (beforeFeb && written) || emergency
theorem appropriationCase : appropriation false true true ∧ ¬appropriation false true false := by decide

-- 205 CMR 16.00, source 8631
def siteCure (deficient corrected : Bool) (gap : Nat) := deficient && corrected && decide (gap ≤ 60)
theorem siteCureCase : siteCure true true 60 ∧ ¬siteCure true true 61 := by decide

-- 205 CMR 17.00, source 8642
def raceVoid (license interest property needsReview : Bool) (gap : Nat) := (license || interest || property) && needsReview && decide (gap < 121)
theorem raceVoidCase : raceVoid false true false true 120 ∧ ¬raceVoid true false false false 120 := by decide

-- 205 CMR 202.00, source 8646
def use102 (definedHere defined102 contrary : Bool) := !definedHere && defined102 && !contrary
theorem use102Case : use102 false true false ∧ ¬use102 true true false ∧ ¬use102 false true true := by decide

-- 205 CMR 211.00, source 8648
def surveyClosure (missed authorized : Bool) := missed && !authorized
theorem surveyClosureCase : surveyClosure true false ∧ ¬surveyClosure true true := by decide

-- 205 CMR 212.00, source 8649
def sportsInfo (requestUnder12 : Bool) (days : Nat) (special : Option Nat) := requestUnder12 && infoDue days special
theorem sportsInfoCase : sportsInfo true 9 none ∧ ¬sportsInfo true 9 (some 8) := by decide

-- 205 CMR 213.00, source 8650
def withdraw (written before hearing direct examiner express goodCause : Bool) := written && before && (!(hearing || direct || examiner) || (express && goodCause))
theorem withdrawCase : withdraw true true false false false false false ∧ ¬withdraw true true true false false true false := by decide

-- 205 CMR 214.00, source 8652
def extraCosts (investigation initial : Nat) := investigation - initial
theorem extraCostsCase : extraCosts 210000 200000 = 10000 ∧ extraCosts 150000 200000 = 0 := by decide

-- 205 CMR 215.00, source 8654
def qualifierForm (designated filed : Nat) (complete : Bool) := complete && decide (designated ≤ filed ∧ filed ≤ designated + 30)
theorem qualifierFormCase : qualifierForm 5 35 true ∧ ¬qualifierForm 5 36 true := by decide

-- 205 CMR 218.00, source 8657
def sportsCure (due notice filed : Nat) := decide (max due notice < filed ∧ filed ≤ max due notice + 14)
theorem sportsCureCase : sportsCure 10 5 24 ∧ ¬sportsCure 10 5 25 ∧ sportsCure 10 20 34 := by decide

-- 205 CMR 219.00, source 8665
def temporaryExpires (first yearPassed award timely finalDecision cureFailed windDown : Bool) := (yearPassed || (!first && award)) && !(timely && !finalDecision && !cureFailed) && !windDown
theorem temporaryExpiresCase : temporaryExpires false false true false false false false ∧ ¬temporaryExpires true true false true false false false := by decide

-- 205 CMR 220.00, source 8667
def sportsStart (certificate begins : Nat) := decide (certificate < begins)
theorem sportsStartCase : sportsStart 1 2 ∧ ¬sportsStart 2 2 := by decide

-- 205 CMR 221.00, source 8670
def excessYear (fiscal : Nat) := fiscal + 1
theorem excessYearCase : excessYear 2025 = 2026 := by decide

-- 205 CMR 222.00, source 8675
def reasonDuty (rejected notifiedReasons : Bool) := rejected && !notifiedReasons
theorem reasonDutyCase : reasonDuty true false ∧ ¬reasonDuty false false := by decide

-- 205 CMR 229.00, source 8680
def sportsVoid (sportsSubject coveredReview : Bool) (application scheduled : Nat) := sportsSubject && coveredReview && decide (scheduled < application + 121)
theorem sportsVoidCase : sportsVoid true true 25 145 ∧ ¬sportsVoid true true 25 146 := by decide

-- 205 CMR 230.00, source 8683
def publicDecision (openMeeting approve reject : Bool) := openMeeting && xor approve reject
theorem publicDecisionCase : publicDecision true false true ∧ ¬publicDecision false true false ∧ ¬publicDecision true true true := by decide

-- 205 CMR 231.00, source 8684
def renewFee (granted : Bool) (days paid : Nat) := granted && decide (days ≤ 30 ∧ paid = 5000000)
theorem renewFeeCase : renewFee true 30 5000000 ∧ ¬renewFee true 31 5000000 := by decide

-- 205 CMR 232.00, source 8686
def hearingRequest (bureauRecommendation : Bool) (businessDays : Nat) := bureauRecommendation && decide (businessDays ≤ 10)
theorem hearingRequestCase : hearingRequest true 10 ∧ ¬hearingRequest true 11 := by decide

-- 205 CMR 233.00, source 8693
def policyMiss (operator : Bool) (reviews : Nat) := operator && decide (reviews = 0)
theorem policyMissCase : policyMiss true 0 ∧ ¬policyMiss true 1 := by decide

-- 205 CMR 234.00, source 8701
def registrationAge (yearsAtFiling : Nat) := decide (18 ≤ yearsAtFiling)
theorem registrationAgeCase : registrationAge 18 ∧ ¬registrationAge 17 := by decide

-- 205 CMR 235.00, source 8715
def occupational (year nowDate : Nat) (timely sufficient decided : Bool) := decide ((year+3)*10000 + 301 ≤ nowDate) && !(timely && sufficient && !decided)
theorem occupationalCase : occupational 2023 20260301 false true false ∧ ¬occupational 2023 20260301 true true false := by decide

-- 205 CMR 238.00, source 8743
def notifyCount (cents : Nat) := decide (50000 < cents)
theorem notifyCountCase : notifyCount 50001 ∧ ¬notifyCount 50000 := by decide

-- 205 CMR 239.00, source 8775
def sportsAudit (adverse required written : Bool) (gap : Nat) := adverse && required && (!written || decide (gap > 15))
theorem sportsAuditCase : sportsAudit true true true 16 ∧ ¬sportsAudit true false true 16 := by decide

-- 205 CMR 240.00, source 8778
def remit (form : Bool) (calendarDay : Nat) := form && decide (1 ≤ calendarDay ∧ calendarDay ≤ 15)
theorem remitCase : remit true 15 ∧ ¬remit false 15 := by decide

-- 205 CMR 241.00, source 8781
def monitor (area facility authority142 : Bool) := (area || facility) && authority142
theorem monitorCase : monitor false true true ∧ ¬monitor true false false := by decide

-- 205 CMR 243.00, source 8782
def biennial (independent writing : Bool) (months : Nat) := independent && writing && decide (months ≤ 24)
theorem biennialCase : biennial true true 24 ∧ ¬biennial true false 23 := by decide

-- 205 CMR 244.00, source 8787
def statement (parts interactions whole : Bool) := parts && interactions && whole
theorem statementCase : statement true true true ∧ ¬statement true false true := by decide

-- 205 CMR 247.00, source 8794
def dataNotice (written cessation : Nat) := decide (written + 7 ≤ cessation)
theorem dataNoticeCase : dataNotice 10 17 ∧ ¬dataNotice 10 16 := by decide

-- 205 CMR 248.00, source 8805
def access (termsBefore privacyBefore termsAfter privacyAfter : Bool) := termsBefore && privacyBefore && termsAfter && privacyAfter
theorem accessCase : access true true true true ∧ ¬access true false true true := by decide

-- 205 CMR 250.00, source 8819
def prevent (age : Nat) (employee solelyDuties : Bool) := decide (age < 21) && !(employee && solelyDuties && decide (18 ≤ age))
theorem preventCase : prevent 17 true true ∧ ¬prevent 18 true true ∧ prevent 20 true false ∧ ¬prevent 21 false false := by decide

-- 205 CMR 251.00, source 8823
def barSports (n cmr law : Bool) := !(n && cmr && law)
theorem barSportsCase : barSports false true true ∧ ¬barSports true true true := by decide

-- 205 CMR 254.00, source 8827
def temporary (elected now : Nat) := decide (elected ≤ now)
theorem temporaryCase : temporary 7 7 ∧ ¬temporary 7 6 := by decide

-- 205 CMR 255.00, source 8834
def playData (months : Nat) := decide (24 ≤ months)
theorem playDataCase : playData 24 ∧ ¬playData 23 := by decide

-- 205 CMR 256.00, source 8841
def adBar (age : Nat) (participation endorsement : Bool) := decide (age < 21) && (participation || endorsement)
theorem adBarCase : adBar 20 false true ∧ ¬adBar 21 false true := by decide

-- 205 CMR 257.00, source 8851
def privacyOption (erase anonymize : Bool) := erase || anonymize
theorem privacyOptionCase : privacyOption true true ∧ privacyOption false true ∧ ¬privacyOption false false := by decide

-- 205 CMR 258.00, source 8859
def archive (sufficient : Bool) (years : Nat) := sufficient && decide (7 ≤ years)
theorem archiveCase : archive true 7 ∧ ¬archive false 8 := by decide

-- 205 CMR 3.00, source 8870
def harness (judge starter : Bool) := judge || starter
theorem harnessCase : harness false true ∧ ¬harness false false := by decide

-- 205 CMR 4.00, source 8905
def flatRacing (steward : Bool) (approved : Bool) := steward && approved
theorem flatRacingCase : flatRacing true true ∧ ¬flatRacing true false := by decide

-- 205 CMR 5.00, source 8963
def dogFine (hours : Nat) (paid : Bool) := decide (48 < hours) && !paid
theorem dogFineCase : dogFine 49 false ∧ ¬dogFine 48 false := by decide

-- 205 CMR 6.00, source 8985
def claimOriginal (original : Bool) (hours : Nat) := original && decide (hours ≤ 48)
theorem claimOriginalCase : claimOriginal true 48 ∧ ¬claimOriginal false 47 := by decide

-- 205 CMR 7.00, source 9035
def guestCheck (guest : Bool) (cents : Nat) := guest && decide (500000 < cents)
theorem guestCheckCase : guestCheck true 500001 ∧ ¬guestCheck true 500000 := by decide

-- 205 CMR 8.00, source 9040
def humane (racing retired death kind : Bool) := (racing || retired) && death && !kind
theorem humaneCase : humane false true true false ∧ ¬humane true false true true := by decide

-- 205 CMR 9.00, source 9050
def injury (commission : Bool) (heldYears : Nat) := commission && decide (7 ≤ heldYears)
theorem injuryCase : injury true 7 ∧ ¬injury true 6 := by decide
-- Applicability already fixed in each theorem. No converse implying permission.
theorem threeTransfers (file gap : Nat) :
    rfaVoid true true file (file+gap) = raceVoid true false false true gap ∧
    sportsVoid true true file (file+gap) = raceVoid true false false true gap := by
  simp [rfaVoid, sportsVoid, raceVoid]

theorem pollsFloor (o c : Nat) (starts : o ≤ 420) (ends : 1200 ≤ c) :
    780 + o ≤ c := by omega

theorem twoClocks (d : Nat) (h : 15 ≤ d) (e : d ≤ 60) :
    siteCure true true d = true ∧ sportsCure 0 0 d = false := by
  simp [siteCure, sportsCure]
  omega

theorem publicFundBalance (r : Nat) :
    generalFund r + min r 4500000 = r := by
  unfold generalFund
  omega

theorem independentGrounds :
    barCasino true true true = false ∧ barSports false true true = true ∧
    barCasino false true true = true ∧ barSports true true true = false := by decide

theorem noOfficeSurprise (ordinary active : Bool) :
    monitor true false (office ordinary active) = (ordinary || active) := by
  simp [monitor, office]

theorem employmentNotAdException (age : Nat) (a : age ≥ 18) (b : age < 21) :
    prevent age true true = false ∧ adBar age false true = true := by
  simp [prevent, adBar, a, b]

theorem specifiedAlternative (d s : Nat) :
    infoDue d (some s) = sportsInfo true d (some s) := by
  simp [sportsInfo]

theorem hearingDaysDiffer :
    hearingRequest true 10 = true ∧ infoDue 14 none = false := by decide

theorem bothAudits (r w : Bool) (d : Nat) :
    sportsAudit true r w d = casinoAuditLate r w d := by
  simp [sportsAudit, casinoAuditLate]

theorem selectionNotAutomatic (t : Nat) :
    mitigation 0 t true = false ∧ venueArbitrate t true = false := by
  simp [mitigation, venueArbitrate]

theorem activityNotCalendar :
    occupational 2023 20260301 true true false = false ∧
    occupational 2023 20260301 true true true = true ∧
    temporaryExpires true true false true false false false = false := by decide

end GamingRegs

#print axioms GamingRegs.hardshipCase
#print axioms GamingRegs.newIssueCase
#print axioms GamingRegs.deemedDeniedCase
#print axioms GamingRegs.delegatedCase
#print axioms GamingRegs.procedureCase
#print axioms GamingRegs.timelyCase
#print axioms GamingRegs.selfOnlyCase
#print axioms GamingRegs.missingDisclosureCase
#print axioms GamingRegs.reasonableCase
#print axioms GamingRegs.generalFundCase
#print axioms GamingRegs.phasesCase
#print axioms GamingRegs.surrenderEndCase
#print axioms GamingRegs.infoDueCase
#print axioms GamingRegs.fundResponseCase
#print axioms GamingRegs.barPhaseTwoCase
#print axioms GamingRegs.rfaVoidCase
#print axioms GamingRegs.boundSecondCase
#print axioms GamingRegs.actionWindowCase
#print axioms GamingRegs.startReviewCase
#print axioms GamingRegs.enclosureCase
#print axioms GamingRegs.environmentCase
#print axioms GamingRegs.fiscalStartCase
#print axioms GamingRegs.capitalOneCase
#print axioms GamingRegs.postingCase
#print axioms GamingRegs.pollsCase
#print axioms GamingRegs.replyCase
#print axioms GamingRegs.venueArbitrateCase
#print axioms GamingRegs.mitigationCase
#print axioms GamingRegs.displayCase
#print axioms GamingRegs.assumptionCase
#print axioms GamingRegs.oldPrivilegeCase
#print axioms GamingRegs.bondCase
#print axioms GamingRegs.thirdNeutralCase
#print axioms GamingRegs.civilPenaltyCase
#print axioms GamingRegs.receiptCase
#print axioms GamingRegs.employeeTermCase
#print axioms GamingRegs.constructionCase
#print axioms GamingRegs.beverageExpiryCase
#print axioms GamingRegs.inventoryCase
#print axioms GamingRegs.layoutCase
#print axioms GamingRegs.casinoAuditLateCase
#print axioms GamingRegs.reportCase
#print axioms GamingRegs.retestCase
#print axioms GamingRegs.officeCase
#print axioms GamingRegs.thresholdCase
#print axioms GamingRegs.labRenewCase
#print axioms GamingRegs.filingsCase
#print axioms GamingRegs.tilesCase
#print axioms GamingRegs.trialCase
#print axioms GamingRegs.splitFundCase
#print axioms GamingRegs.horseMeetingCase
#print axioms GamingRegs.raceSuitabilityCase
#print axioms GamingRegs.underageReportCase
#print axioms GamingRegs.barCasinoCase
#print axioms GamingRegs.serviceCase
#print axioms GamingRegs.appropriationCase
#print axioms GamingRegs.siteCureCase
#print axioms GamingRegs.raceVoidCase
#print axioms GamingRegs.use102Case
#print axioms GamingRegs.surveyClosureCase
#print axioms GamingRegs.sportsInfoCase
#print axioms GamingRegs.withdrawCase
#print axioms GamingRegs.extraCostsCase
#print axioms GamingRegs.qualifierFormCase
#print axioms GamingRegs.sportsCureCase
#print axioms GamingRegs.temporaryExpiresCase
#print axioms GamingRegs.sportsStartCase
#print axioms GamingRegs.excessYearCase
#print axioms GamingRegs.reasonDutyCase
#print axioms GamingRegs.sportsVoidCase
#print axioms GamingRegs.publicDecisionCase
#print axioms GamingRegs.renewFeeCase
#print axioms GamingRegs.hearingRequestCase
#print axioms GamingRegs.policyMissCase
#print axioms GamingRegs.registrationAgeCase
#print axioms GamingRegs.occupationalCase
#print axioms GamingRegs.notifyCountCase
#print axioms GamingRegs.sportsAuditCase
#print axioms GamingRegs.remitCase
#print axioms GamingRegs.monitorCase
#print axioms GamingRegs.biennialCase
#print axioms GamingRegs.statementCase
#print axioms GamingRegs.dataNoticeCase
#print axioms GamingRegs.accessCase
#print axioms GamingRegs.preventCase
#print axioms GamingRegs.barSportsCase
#print axioms GamingRegs.temporaryCase
#print axioms GamingRegs.playDataCase
#print axioms GamingRegs.adBarCase
#print axioms GamingRegs.privacyOptionCase
#print axioms GamingRegs.archiveCase
#print axioms GamingRegs.harnessCase
#print axioms GamingRegs.flatRacingCase
#print axioms GamingRegs.dogFineCase
#print axioms GamingRegs.claimOriginalCase
#print axioms GamingRegs.guestCheckCase
#print axioms GamingRegs.humaneCase
#print axioms GamingRegs.injuryCase
#print axioms GamingRegs.threeTransfers
#print axioms GamingRegs.pollsFloor
#print axioms GamingRegs.twoClocks
#print axioms GamingRegs.publicFundBalance
#print axioms GamingRegs.independentGrounds
#print axioms GamingRegs.noOfficeSurprise
#print axioms GamingRegs.employmentNotAdException
#print axioms GamingRegs.specifiedAlternative
#print axioms GamingRegs.hearingDaysDiffer
#print axioms GamingRegs.bothAudits
#print axioms GamingRegs.selectionNotAutomatic
#print axioms GamingRegs.activityNotCalendar
