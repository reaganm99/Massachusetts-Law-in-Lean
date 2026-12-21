import Std
namespace EcoRegs

-- 301 CMR 10, source 10672
def petitionComment (complete written : Bool) (days : Nat) : Option Bool := if complete && written then some (decide (days ≤ 20)) else none
theorem petitionCommentCase : petitionComment true true 20 = some true ∧ petitionComment true true 21 = some false := by decide

-- 301 CMR 11, source 10693
def monitorIssue (issues lag : Nat) (by15AtFive : Bool) := issues == 2 && (!by15AtFive || decide (7 ≤ lag ∧ lag ≤ 10))
theorem monitorIssueCase : monitorIssue 2 7 true ∧ monitorIssue 2 10 true ∧ ¬monitorIssue 2 11 true := by decide

-- 301 CMR 12, source 10702
def areaHearing (beforeDesignation : Bool) (miles lead : Nat) (nearestSuitable : Bool) := beforeDesignation && (decide (miles ≤ 25) || nearestSuitable) && decide (30 ≤ lead)
theorem areaHearingCase : areaHearing true 26 30 true ∧ ¬areaHearing true 26 30 false ∧ ¬areaHearing true 25 29 true := by decide

-- 301 CMR 13, source 10713
def publicBenefit (close decision : Nat) := decide (close ≤ decision ∧ decision ≤ close + 30)
theorem publicBenefitCase : publicBenefit 50 80 ∧ ¬publicBenefit 50 81 ∧ ¬publicBenefit 50 49 := by decide

-- 301 CMR 14, source 10718
def conservationCredit (agencyTransfer doubtfulByYearEnd : Bool) (withdraw carry : Bool) := agencyTransfer && doubtfulByYearEnd && (withdraw || carry)
theorem conservationCreditCase : conservationCredit true true false true ∧ ¬conservationCredit false true true false := by decide

-- 301 CMR 15, source 10730
def loanTerms (primeBps fixedBps years monthsToCommit : Nat) := (decide (2*fixedBps ≤ max 400 primeBps ∧ years ≤ 20), decide (monthsToCommit > 24))
theorem loanTermsCase : loanTerms 601 300 20 24 = (true,false) ∧ loanTerms 601 301 20 25 = (false,true) := by decide

-- 301 CMR 16, source 10736
def cranberryWithdrawal (notice : Bool) (days : Nat) (allInfo : Bool) := notice && (!allInfo || decide (15 < days))
theorem cranberryWithdrawalCase : cranberryWithdrawal true 15 false ∧ cranberryWithdrawal true 16 true ∧ ¬cranberryWithdrawal true 15 true := by decide

-- 301 CMR 20, source 10742
def coastalReview (covered listed effects federalOverride : Bool) := covered && listed && effects && !federalOverride
theorem coastalReviewCase : coastalReview true true true false ∧ ¬coastalReview true true true true := by decide

-- 301 CMR 23, source 10749
def harbor (writtenExtension : Bool) (requestedMonths leadNotice : Nat) := (writtenExtension && decide (requestedMonths ≤ 12), decide (leadNotice ≥ 6))
theorem harborCase : harbor true 12 6 = (true,true) ∧ harbor true 13 5 = (false,false) := by decide

-- 301 CMR 25, source 10755
def designationReport (days : Nat) (written published proposedAreas maps : Bool) := decide (days ≤ 30) && written && published && proposedAreas && maps
theorem designationReportCase : designationReport 30 true true true true ∧ ¬designationReport 30 true true true false := by decide

-- 301 CMR 26, source 10766
def reimbursement (cost matchFunds billed spent : Nat) (invoices : Bool) := decide (4*billed ≤ 3*cost ∧ cost ≤ 4*matchFunds ∧ billed ≤ spent) && invoices
theorem reimbursementCase : reimbursement 100 25 75 75 true ∧ ¬reimbursement 100 24 75 75 true ∧ ¬reimbursement 100 25 76 76 true := by decide

-- 301 CMR 27, source 10774
def mapRevision (noticeDays : Nat) (office monitor description reason maps : Bool) := noticeDays == 21 && office && monitor && description && reason && maps
theorem mapRevisionCase : mapRevision 21 true true true true true ∧ ¬mapRevision 21 true true true false true := by decide

-- 301 CMR 28, source 10782
def oceanReview (years : Nat) (plan baseline provisions : Bool) := decide (years ≤ 5) && plan && baseline && provisions
theorem oceanReviewCase : oceanReview 5 true true true ∧ ¬oceanReview 4 true false true := by decide

-- 301 CMR 4, source 10789
def containerRefusal (samePerson24 : Nat) := decide (120 < samePerson24)
theorem containerRefusalCase : containerRefusal 121 ∧ ¬containerRefusal 120 := by decide

-- 301 CMR 40, source 10798
def feeApplication (fteHundredths mmdd : Nat) (user : Bool) := user && decide (fteHundredths < 10000 ∧ mmdd ≤ 701)
theorem feeApplicationCase : feeApplication 9999 701 true ∧ ¬feeApplication 10000 701 true ∧ ¬feeApplication 9000 702 true := by decide

-- 301 CMR 41, source 10802
def listChange (added removed year : Nat) : Option Nat := if added ≤ 10 ∧ removed ≤ 10 then some (year+1) else none
theorem listChangeCase : listChange 10 10 2024 = some 2025 ∧ listChange 11 0 2024 = none := by decide

-- 301 CMR 5, source 10809
def grantDeadline (deadline : Nat) (altered published : Bool) (lead : Nat) := if altered then published && decide (90 ≤ lead) else decide (deadline ≤ 815)
theorem grantDeadlineCase : grantDeadline 815 false false 0 ∧ grantDeadline 916 true true 90 ∧ ¬grantDeadline 916 true true 89 := by decide

-- 301 CMR 51, source 10823
def acquisition (week month : Nat) (agreement complete recAndApproval : Bool) (business : Nat) := (agreement || decide (week ≤ 5 ∧ month ≤ 15), complete && !recAndApproval && decide (10 < business))
theorem acquisitionCase : acquisition 6 15 false true false 11 = (false,true) ∧ acquisition 6 16 true false false 12 = (true,false) := by decide

-- 310 CMR 1, source 10898
def electronic (allowed regular : Bool) (received nextBusiness : Nat) : Option Nat := if allowed then some (if regular then received else nextBusiness) else none
theorem electronicCase : electronic true false 5 8 = some 8 ∧ electronic false true 5 8 = none := by decide

-- 310 CMR 10, source 10905
def delineation (issued years : Nat) := decide (issued ≤ years ∧ years < issued + 3)
theorem delineationCase : delineation 2023 2025 ∧ ¬delineation 2023 2026 := by decide

-- 310 CMR 11, source 10945
def emergency (failures : List Bool) (complied written : Bool) (days : Nat) := (failures.count true, complied && written && decide (days ≤ 7))
theorem emergencyCase : emergency [true,false,true] true true 7 = (2,true) ∧ emergency [true,true] false true 7 = (2,false) := by decide

-- 310 CMR 12, source 10955
def restriction (coastal ordered repealed : Bool) (_years : Nat) := coastal && ordered && !repealed
theorem restrictionCase : restriction true true false 100 ∧ ¬restriction true true true 1 := by decide

-- 310 CMR 13, source 10980
def inspectionForm (submitted proper : Bool) := (submitted && !proper, submitted && proper)
theorem inspectionFormCase : inspectionForm true false = (true,false) ∧ inspectionForm true true = (false,true) := by decide

-- 310 CMR 15, source 11085
def sharedDue (shared divided combined : Bool) (years : Nat) := (shared && decide (3 ≤ years)) || divided || combined
theorem sharedDueCase : sharedDue true false false 3 ∧ sharedDue false true false 0 ∧ ¬sharedDue true false false 2 := by decide

-- 310 CMR 16, source 11130
def appealFiling (delivered nextBusiness : Nat) (officeHours : Bool) (postal : Option Nat) := postal.getD (if officeHours then delivered else nextBusiness)
theorem appealFilingCase : appealFiling 6 8 false (some 4) = 4 ∧ appealFiling 6 8 false none = 8 := by decide

-- 310 CMR 17, source 11141
def grantWindow (days filed cutoff : Nat) := (decide (30 ≤ days), decide (filed < cutoff))
theorem grantWindowCase : grantWindow 30 50 50 = (true,false) ∧ grantWindow 29 49 50 = (false,true) := by decide

-- 310 CMR 19, source 11180
def wasteBase (covered ownerOnly saugusAgreement : Bool) (tons : Nat) : Option Nat := if covered && !ownerOnly && !saugusAgreement then some tons else none
theorem wasteBaseCase : wasteBase true false false 80 = some 80 ∧ wasteBase true true false 80 = none ∧ wasteBase true false true 80 = none := by decide

-- 310 CMR 2, source 11235
def depSubmissions (days : Nat) (allRelevantConsidered : Bool) := (decide (days ≤ 10), !allRelevantConsidered)
theorem depSubmissionsCase : depSubmissions 10 false = (true,true) ∧ depSubmissions 11 true = (false,false) := by decide

-- 310 CMR 21, source 11241
def assessment (due julyFirst sent : Nat) (written : Bool) := written && decide (julyFirst < due ∧ sent+45 ≤ due)
theorem assessmentCase : assessment 50 49 5 true ∧ ¬assessment 50 50 5 true ∧ ¬assessment 50 49 6 true := by decide

-- 310 CMR 22, source 11260
def waterCycle (noTreatment groundwaterOnly : Bool) : Option Nat := if noTreatment then some (if groundwaterOnly then 3 else 1) else none
theorem waterCycleCase : waterCycle true true = some 3 ∧ waterCycle true false = some 1 ∧ waterCycle false false = none := by decide

-- 310 CMR 23, source 11303
def completionCert (months extensionMonths : Nat) (justCause granted : Bool) := decide (months ≤ 60) || (justCause && granted && decide (extensionMonths ≤ 36 ∧ months ≤ 60 + extensionMonths))
theorem completionCertCase : completionCert 96 36 true true ∧ ¬completionCert 97 37 true true ∧ ¬completionCert 61 1 true false := by decide

-- 310 CMR 27, source 11317
def wellRecords (registered : Bool) (classNo keptYears extra : Nat) := registered && (classNo == 4 || classNo == 5) && decide (keptYears < 3 + extra)
theorem wellRecordsCase : wellRecords true 5 3 1 ∧ ¬wellRecords true 4 3 0 ∧ ¬wellRecords true 3 2 0 := by decide

-- 310 CMR 3, source 11338
def secretGate (written marked : Bool) := written && marked
theorem secretGateCase : secretGate true true ∧ ¬secretGate false true ∧ ¬secretGate true false := by decide

-- 310 CMR 30, source 11752
def researchRenew (prior termMonths leadMonths : Nat) := decide (prior < 3 ∧ termMonths ≤ 12 ∧ 1 ≤ leadMonths)
theorem researchRenewCase : researchRenew 2 12 1 ∧ ¬researchRenew 3 12 1 ∧ ¬researchRenew 0 12 0 := by decide

-- 310 CMR 32, source 11786
def landCertificate (specified : Bool) (termMonths : Nat) := specified && decide (termMonths ≤ 12)
theorem landCertificateCase : landCertificate true 12 ∧ ¬landCertificate false 11 ∧ ¬landCertificate true 13 := by decide

-- 310 CMR 33, source 11806
def takesEffect (published nowDay : Nat) := decide (published + 90 ≤ nowDay)
theorem takesEffectCase : takesEffect 7 97 ∧ ¬takesEffect 7 96 := by decide

-- 310 CMR 36, source 11835
def withdrawalRecords (kept term anniversary : Nat) := (decide (kept ≥ 10), decide (5 < term ∧ 0 < anniversary ∧ anniversary ≤ term ∧ anniversary % 5 = 0))
theorem withdrawalRecordsCase : withdrawalRecords 10 5 5 = (true,false) ∧ withdrawalRecords 9 11 10 = (false,true) := by decide

-- 310 CMR 4, source 11850
def firstYearExclusion (issued : Nat) (sameFiscal fresh special2 fee405 : Bool) := decide (19910101 < issued) && sameFiscal && fresh && !special2 && !fee405
theorem firstYearExclusionCase : firstYearExclusion 19910102 true true false false ∧ ¬firstYearExclusion 19910102 true false false false ∧ ¬firstYearExclusion 19910102 true true false true := by decide

-- 310 CMR 40, source 12092
def commissionClock (request recommendation decision : Nat) := decide (request + 60 ≤ decision ∧ recommendation ≤ decision ∧ decision ≤ recommendation + 30)
theorem commissionClockCase : commissionClock 2 32 62 ∧ ¬commissionClock 2 31 62 ∧ ¬commissionClock 2 31 61 := by decide

-- 310 CMR 42, source 12230
def labRetention (performance : Bool) (specific : Option Nat) (kept : Nat) := decide ((if performance then 5 else specific.getD 10) ≤ kept)
theorem labRetentionCase : labRetention true none 5 ∧ ¬labRetention false none 5 ∧ labRetention false (some 4) 5 := by decide

-- 310 CMR 43, source 12260
def screen (approvedZones inInterim : Bool) := !approvedZones && inInterim
theorem screenCase : screen false true ∧ ¬screen true true := by decide

-- 310 CMR 44, source 12276
def cost (approved : Nat) (audit : Option Nat) := audit.getD approved
theorem costCase : cost 80 none = 80 ∧ cost 80 (some 65) = 65 := by decide

-- 310 CMR 45, source 12286
def affordability (charges income : Nat) := decide (0 < income ∧ income ≤ 100*charges ∧ 400*charges ≤ 7*income)
theorem affordabilityCase : affordability 100 10000 ∧ affordability 175 10000 ∧ ¬affordability 176 10000 := by decide

-- 310 CMR 46, source 12294
def temporaryCertificate (eligible : Bool) (days charged annual : Nat) := eligible && decide (days ≤ 90 ∧ charged = annual)
theorem temporaryCertificateCase : temporaryCertificate true 90 5 5 ∧ ¬temporaryCertificate true 91 5 5 ∧ ¬temporaryCertificate true 90 4 5 := by decide

-- 310 CMR 5, source 12330
def penaltyDelay (authorized express written : Bool) := authorized && express && written
theorem penaltyDelayCase : penaltyDelay true true true ∧ ¬penaltyDelay true true false := by decide

-- 310 CMR 50, source 12341
def correction (written : Bool) (noticed corrected : Nat) := written && decide (noticed ≤ 14 ∧ noticed ≤ corrected ∧ corrected ≤ noticed + 30)
theorem correctionCase : correction true 14 44 ∧ ¬correction true 10 41 ∧ ¬correction true 15 20 := by decide

-- 310 CMR 6, source 12390
def average (available sum : Nat) : Option (Nat × Nat) := if 4*available ≥ 3*8 ∧ available ≤ 8 then some (sum,available) else none
theorem averageCase : average 5 100 = none ∧ average 6 100 = some (100,6) ∧ average 7 100 = some (100,7) := by decide

-- 310 CMR 60, source 12393
def horizon (base first second : Nat) := decide (base ≤ first ∧ first ≤ base + 10 ∧ first < second ∧ second ≤ first + 10)
theorem horizonCase : horizon 2020 2030 2040 ∧ ¬horizon 2020 2031 2035 ∧ ¬horizon 2020 2025 2036 := by decide

-- 310 CMR 7, source 12416
def coatings (whenDay : Nat) (listedMarket application exclusivelyOutside : Bool) := decide (20090101 ≤ whenDay) && ((listedMarket && !exclusivelyOutside) || application)
theorem coatingsCase : coatings 20090101 true false false ∧ ¬coatings 20090101 true false true ∧ coatings 20090101 false true false := by decide

-- 310 CMR 70, source 12441
def erpOmission (periodic dueFiled nonapp prescribed : Bool) := periodic && !dueFiled && !(nonapp && prescribed)
theorem erpOmissionCase : erpOmission true false true false ∧ ¬erpOmission true false true true := by decide

-- 310 CMR 71, source 12447
def printer (covered onsite sixCategories : Bool) (years : Nat) := covered && !(onsite && sixCategories && decide (3 ≤ years))
theorem printerCase : printer true true false 3 ∧ ¬printer true true true 3 := by decide

-- 310 CMR 72, source 12454
def dryCleaner (subject initial : Bool) (annualMMDD : Nat) := subject && (!initial || decide (915 < annualMMDD))
theorem dryCleanerCase : dryCleaner true true 916 ∧ ¬dryCleaner true true 915 := by decide

-- 310 CMR 73, source 12461
def dental (days : Nat) (form : Bool) (year : Nat) := (form && decide (days ≤ 60), decide (2016 ≤ year ∧ year % 2 = 0))
theorem dentalCase : dental 60 true 2024 = (true,true) ∧ dental 61 true 2025 = (false,false) := by decide

-- 310 CMR 74, source 12467
def alternate (writtenRecyclers writtenScrap : Bool) (days : Nat) := writtenRecyclers && writtenScrap && decide (21 ≤ days)
theorem alternateCase : alternate true true 21 ∧ ¬alternate true false 25 := by decide

-- 310 CMR 75, source 12477
def mercury (years leadMonths : Nat) (meets : Bool) := (decide (years ≤ 3), meets && decide (6 ≤ leadMonths))
theorem mercuryCase : mercury 3 5 true = (true,false) ∧ mercury 3 6 true = (true,true) := by decide

-- 310 CMR 76, source 12481
def disposalScope (date : Nat) (generates collects processes wasteCollector : Bool) := decide (20080501 ≤ date) && (generates || collects || processes || wasteCollector)
theorem disposalScopeCase : disposalScope 20080501 false false false true ∧ ¬disposalScope 20080430 true true true true := by decide

-- 310 CMR 77, source 12488
def thermostat (exception recycled hazardous universal conform30 : Bool) := !exception && !(recycled || ((hazardous || universal) && conform30))
theorem thermostatCase : thermostat false false true false false ∧ ¬thermostat false true false false false := by decide

-- 310 CMR 78, source 12494
def inspectionTime (regular reasonable : Bool) (_notice : Bool) := regular || reasonable
theorem inspectionTimeCase : inspectionTime false true false ∧ ¬inspectionTime false false true := by decide

-- 310 CMR 8, source 12505
def standbyPlan (covered requested : Bool) (lag : Nat) := covered && requested && decide (lag > 30)
theorem standbyPlanCase : standbyPlan true true 31 ∧ ¬standbyPlan true false 31 := by decide

-- 310 CMR 80, source 12536
def oldGauging (date installed gallons : Nat) (emergencyEngine : Bool) : Option Nat := if date < 20221013 ∧ installed < 20150102 ∧ emergencyEngine then some (if gallons ≤ 1000 then 7 else 30) else none
theorem oldGaugingCase : oldGauging 20221012 20140101 1000 true = some 7 ∧ oldGauging 20221012 20140101 1001 true = some 30 ∧ oldGauging 20261001 20140101 1001 true = none := by decide

-- 310 CMR 9, source 12620
def shortTerm (feet years : Nat) (unable : Bool) := decide (75 < feet ∧ years ≤ 10) && unable
theorem shortTermCase : shortTerm 76 10 true ∧ ¬shortTerm 75 10 true ∧ ¬shortTerm 76 11 true := by decide

-- 314 CMR 12, source 12667
def safetyIntervals (functionMonths integrityMonths : Nat) := decide (functionMonths ≤ 6 ∧ integrityMonths ≤ 60)
theorem safetyIntervalsCase : safetyIntervals 6 60 ∧ ¬safetyIntervals 7 50 ∧ ¬safetyIntervals 5 61 := by decide

-- 314 CMR 16, source 12679
def sewerWebsite (combined applicable : Bool) (postLag years : Nat) := combined && (decide (15 < postLag) || (applicable && decide (years < 3)))
theorem sewerWebsiteCase : sewerWebsite true true 15 2 ∧ ¬sewerWebsite true false 15 2 ∧ sewerWebsite true false 16 3 := by decide

-- 314 CMR 18, source 12696
def industrialTransfer (transfer board written : Bool) := transfer && !(board && written)
theorem industrialTransferCase : industrialTransfer true true false ∧ ¬industrialTransfer true true true := by decide

-- 314 CMR 19, source 12703
def vesselReport (reportMonth currentMonth day : Nat) (officialForm : Bool) := officialForm && decide (reportMonth+1 = currentMonth ∧ day ≤ 15)
theorem vesselReportCase : vesselReport 12 13 15 true ∧ ¬vesselReport 12 12 14 true ∧ ¬vesselReport 12 13 16 true := by decide

-- 314 CMR 2, source 12706
def permitBar (individual generalCoverage receivedComplete : Bool) := (individual || generalCoverage) && !receivedComplete
theorem permitBarCase : permitBar false true false ∧ permitBar true false false ∧ ¬permitBar true false true := by decide

-- 314 CMR 20, source 12735
def reuseAgreement (required : Bool) (filed signed : Nat) := required && decide (signed ≤ filed)
theorem reuseAgreementCase : reuseAgreement true 3 3 ∧ ¬reuseAgreement true 2 3 := by decide

-- 314 CMR 21, source 12747
def fiveYearReport (start now ending : Nat) := decide (start < now ∧ now ≤ ending ∧ (now-start)%5 = 0)
theorem fiveYearReportCase : fiveYearReport 2022 2027 2030 ∧ ¬fiveYearReport 2022 2032 2030 ∧ ¬fiveYearReport 2022 2022 2030 := by decide

-- 314 CMR 3, source 12760
def surfacePermit (fixed : Bool) (months : Nat) := fixed && decide (0 < months ∧ months ≤ 60)
theorem surfacePermitCase : surfacePermit true 24 ∧ surfacePermit true 60 ∧ ¬surfacePermit true 61 := by decide

-- 314 CMR 4, source 12771
def discharge (adequate participation coordination : Bool) := adequate && participation && coordination
theorem dischargeCase : discharge true true true ∧ ¬discharge true false true ∧ ¬discharge false true true := by decide

-- 314 CMR 5, source 12785
def interimDates (gaps : List Nat) := gaps.all (fun m => decide (m ≤ 12))
theorem interimDatesCase : interimDates [12,10,11] ∧ ¬interimDates [13,2] := by decide

-- 314 CMR 7, source 12801
def sewerRetention (years : Nat) (departmentLonger enforcement : Bool) := decide (years < 3) || departmentLonger || enforcement
theorem sewerRetentionCase : sewerRetention 3 false true ∧ ¬sewerRetention 3 false false ∧ sewerRetention 2 false false := by decide

-- 314 CMR 8, source 12812
def supplementHW (item days : Nat) (requested : Bool) := decide (5 ≤ item ∧ item ≤ 14) && requested && decide (180 < days)
theorem supplementHWCase : supplementHW 5 181 true ∧ ¬supplementHW 14 180 true ∧ ¬supplementHW 6 200 false := by decide

-- 314 CMR 9, source 12820
def dredgeException (outstanding : Bool) (listed : Nat) (determination : Bool) := outstanding && !(decide (1 ≤ listed ∧ listed ≤ 5) && determination)
theorem dredgeExceptionCase : dredgeException true 1 false ∧ dredgeException true 0 true ∧ ¬dredgeException true 5 true := by decide

-- 322 CMR 1, source 12840
def boarding (owner operator authorized immediate safe : Bool) := (owner || operator) && authorized && !(immediate && safe)
theorem boardingCase : boarding false true true true false ∧ ¬boarding true false true true true := by decide

-- 322 CMR 10, source 12848
def pickup (hours : Nat) (allCollected : Bool) := decide (hours ≤ 24) && allCollected
theorem pickupCase : pickup 24 true ∧ ¬pickup 25 true ∧ ¬pickup 20 false := by decide

-- 322 CMR 12, source 12857
def lineMark (greenLine white green : Bool) := if greenLine then white else green
theorem lineMarkCase : lineMark true true false ∧ ¬lineMark true false true ∧ lineMark false false true := by decide

-- 322 CMR 14, source 12861
def fillet (farmed hybrid filleted skin : Bool) := farmed && hybrid && filleted && !skin
theorem filletCase : fillet true true true false ∧ ¬fillet true true true true := by decide

-- 322 CMR 15, source 12871
def aquaAnnual (dataYear year januaryDay : Nat) := decide (dataYear+1 = year ∧ 1 ≤ januaryDay ∧ januaryDay < 31)
theorem aquaAnnualCase : aquaAnnual 2025 2026 30 ∧ ¬aquaAnnual 2025 2026 31 := by decide

-- 322 CMR 16, source 12877
def shell (chapter10 warm thermalException sameDay maWholesale : Bool) (hours : Nat) := !chapter10 && (!sameDay || !maWholesale || (warm && !thermalException && decide (18 < hours)))
theorem shellCase : shell false true true false true 2 ∧ shell false true false true true 19 ∧ ¬shell true true false false false 25 := by decide

-- 322 CMR 2, source 12888
def oralHearing (interested representative offered : Bool) (_durationLimited : Bool) := (interested || representative) && !offered
theorem oralHearingCase : oralHearing false true false true ∧ ¬oralHearing true false true true := by decide

-- 322 CMR 4, source 12893
def permitCap (imposed : Option Nat) (already : Nat) := imposed.any (fun limit => decide (limit ≤ already))
theorem permitCapCase : permitCap (some 12) 12 ∧ ¬permitCap none 12 := by decide

-- 322 CMR 5, source 12907
def shrimp (activity handOnly poweredAboard : Bool) := (activity && !handOnly) || poweredAboard
theorem shrimpCase : shrimp false true true ∧ shrimp true false false ∧ ¬shrimp true true false := by decide

-- 322 CMR 6, source 12938
def trapTags (issueYear : Nat) := issueYear * 10000 + 1231
theorem trapTagsCase : trapTags 2026 = 20261231 := by decide

-- 322 CMR 7, source 12956
def upgrade (baseFt newFt : Nat) (priorFive remnantFederal exceptionGranted : Bool) := !priorFive && decide (newFt ≤ 72) && (decide (10*newFt ≤ 11*baseFt) || (exceptionGranted && !remnantFederal && decide (baseFt ≤ 45 ∧ newFt ≤ 50)))
theorem upgradeCase : upgrade 45 50 false false true ∧ ¬upgrade 45 50 false true true ∧ ¬upgrade 40 43 true false false ∧ ¬upgrade 70 73 false false false := by decide

-- 322 CMR 8, source 12964
def atSea (stateWaters harbor moored alongside docked : Bool) := stateWaters && (harbor || moored || alongside || docked)
theorem atSeaCase : atSea true false false false true ∧ atSea true true false false false ∧ ¬atSea false true false false false := by decide

-- 322 CMR 9, source 12974
def herring (spawn total : Nat) := if 0 < total ∧ total ≤ 5*spawn then 56 else 42
theorem herringCase : herring 20 100 = 56 ∧ herring 19 100 = 42 := by decide
-- Derived conditional compatibility of the linked dates.
theorem recommendationWindow (r a : Nat) :
    (∃ d, commissionClock r a d = true) ↔ r + 30 ≤ a := by
  simp only [commissionClock, decide_eq_true_eq]
  constructor
  · rintro ⟨d,h⟩
    omega
  · intro h
    exact ⟨a+30,by omega⟩

theorem dayThirtyUnique (r d : Nat) :
    commissionClock r (r+30) d = true ↔ d = r+60 := by
  simp [commissionClock]
  omega

theorem earlierIncompatible :
    ¬∃ d, commissionClock 0 29 d = true := by
  rw [recommendationWindow]
  decide

theorem noOutOfTime (d i g : Nat) (h : 20221013 < d) (e : Bool) :
    oldGauging d i g e = none := by
  have q : ¬d < 20221013 := by omega
  simp [oldGauging,q]

theorem grossAmounts (cost matching billed spent : Nat) (b : Bool)
    (h : reimbursement cost matching billed spent b = true) : billed ≤ 3*matching ∧ billed ≤ spent := by
  simp [reimbursement] at h
  omega

theorem noUnderSix (available sum : Nat) (h : available < 6) :
    average available sum = none := by
  have n : ¬4*available ≥ 3*8 := by omega
  simp [average,n]

theorem timelyCorrection (first second : Nat) (h : correction true first second = true) :
    second ≤ 44 := by
  simp [correction] at h
  omega

theorem tenPlusTen (year : Nat) :
    listChange 10 10 year = some (year+1) ∧ listChange 11 0 year = none := by
  simp [listChange]

theorem permitTermDifferent :
    surfacePermit true 60 = true ∧ landCertificate true 60 = false ∧
    completionCert 60 0 false false = true := by decide

theorem auditOverrides (a b : Nat) : cost a (some b) = b := by rfl

theorem noFalsePresentation (r n : Bool) :
    inspectionTime r n true = inspectionTime r n false := by rfl

theorem noSameDayEscape (warm heat : Bool) (t : Nat) :
    shell false warm heat false true t = true := by
  simp [shell]

theorem exceptionScope (m : Nat) (h : m > 18) :
    shell false true false true true m = true ∧ shell false true true true true m = false := by
  simp [shell,h]

theorem thirtyOneExcluded (y : Nat) :
    aquaAnnual y (y+1) 31 = false := by
  simp [aquaAnnual]

theorem writtenExtensionOnly (m : Nat) (h : m > 12) :
    (harbor true m 6).1 = false := by
  simp [harbor]
  omega

theorem noExpansionPastCap (old newLen : Nat) (h : 72 < newLen) (a b c : Bool) :
    upgrade old newLen a b c = false := by
  have q : ¬newLen ≤ 72 := by omega
  simp [upgrade,q]

theorem shortReviewPeriods :
    mapRevision 22 true true true true true = false ∧ alternate true true 22 = true := by decide

theorem spawnTrigger (spawn total : Nat) (h : 0 < total) :
    herring spawn total = 56 ↔ total ≤ 5 * spawn := by
  simp [herring,h]

theorem coveredOutside (d : Nat) :
    coatings d true false true = false := by simp [coatings]

theorem jointFacts :
    permitBar true false false = true ∧ discharge true true true = true := by decide

end EcoRegs

#print axioms EcoRegs.petitionCommentCase
#print axioms EcoRegs.monitorIssueCase
#print axioms EcoRegs.areaHearingCase
#print axioms EcoRegs.publicBenefitCase
#print axioms EcoRegs.conservationCreditCase
#print axioms EcoRegs.loanTermsCase
#print axioms EcoRegs.cranberryWithdrawalCase
#print axioms EcoRegs.coastalReviewCase
#print axioms EcoRegs.harborCase
#print axioms EcoRegs.designationReportCase
#print axioms EcoRegs.reimbursementCase
#print axioms EcoRegs.mapRevisionCase
#print axioms EcoRegs.oceanReviewCase
#print axioms EcoRegs.containerRefusalCase
#print axioms EcoRegs.feeApplicationCase
#print axioms EcoRegs.listChangeCase
#print axioms EcoRegs.grantDeadlineCase
#print axioms EcoRegs.acquisitionCase
#print axioms EcoRegs.electronicCase
#print axioms EcoRegs.delineationCase
#print axioms EcoRegs.emergencyCase
#print axioms EcoRegs.restrictionCase
#print axioms EcoRegs.inspectionFormCase
#print axioms EcoRegs.sharedDueCase
#print axioms EcoRegs.appealFilingCase
#print axioms EcoRegs.grantWindowCase
#print axioms EcoRegs.wasteBaseCase
#print axioms EcoRegs.depSubmissionsCase
#print axioms EcoRegs.assessmentCase
#print axioms EcoRegs.waterCycleCase
#print axioms EcoRegs.completionCertCase
#print axioms EcoRegs.wellRecordsCase
#print axioms EcoRegs.secretGateCase
#print axioms EcoRegs.researchRenewCase
#print axioms EcoRegs.landCertificateCase
#print axioms EcoRegs.takesEffectCase
#print axioms EcoRegs.withdrawalRecordsCase
#print axioms EcoRegs.firstYearExclusionCase
#print axioms EcoRegs.commissionClockCase
#print axioms EcoRegs.labRetentionCase
#print axioms EcoRegs.screenCase
#print axioms EcoRegs.costCase
#print axioms EcoRegs.affordabilityCase
#print axioms EcoRegs.temporaryCertificateCase
#print axioms EcoRegs.penaltyDelayCase
#print axioms EcoRegs.correctionCase
#print axioms EcoRegs.averageCase
#print axioms EcoRegs.horizonCase
#print axioms EcoRegs.coatingsCase
#print axioms EcoRegs.erpOmissionCase
#print axioms EcoRegs.printerCase
#print axioms EcoRegs.dryCleanerCase
#print axioms EcoRegs.dentalCase
#print axioms EcoRegs.alternateCase
#print axioms EcoRegs.mercuryCase
#print axioms EcoRegs.disposalScopeCase
#print axioms EcoRegs.thermostatCase
#print axioms EcoRegs.inspectionTimeCase
#print axioms EcoRegs.standbyPlanCase
#print axioms EcoRegs.oldGaugingCase
#print axioms EcoRegs.shortTermCase
#print axioms EcoRegs.safetyIntervalsCase
#print axioms EcoRegs.sewerWebsiteCase
#print axioms EcoRegs.industrialTransferCase
#print axioms EcoRegs.vesselReportCase
#print axioms EcoRegs.permitBarCase
#print axioms EcoRegs.reuseAgreementCase
#print axioms EcoRegs.fiveYearReportCase
#print axioms EcoRegs.surfacePermitCase
#print axioms EcoRegs.dischargeCase
#print axioms EcoRegs.interimDatesCase
#print axioms EcoRegs.sewerRetentionCase
#print axioms EcoRegs.supplementHWCase
#print axioms EcoRegs.dredgeExceptionCase
#print axioms EcoRegs.boardingCase
#print axioms EcoRegs.pickupCase
#print axioms EcoRegs.lineMarkCase
#print axioms EcoRegs.filletCase
#print axioms EcoRegs.aquaAnnualCase
#print axioms EcoRegs.shellCase
#print axioms EcoRegs.oralHearingCase
#print axioms EcoRegs.permitCapCase
#print axioms EcoRegs.shrimpCase
#print axioms EcoRegs.trapTagsCase
#print axioms EcoRegs.upgradeCase
#print axioms EcoRegs.atSeaCase
#print axioms EcoRegs.herringCase
#print axioms EcoRegs.recommendationWindow
#print axioms EcoRegs.dayThirtyUnique
#print axioms EcoRegs.earlierIncompatible
#print axioms EcoRegs.noOutOfTime
#print axioms EcoRegs.grossAmounts
#print axioms EcoRegs.noUnderSix
#print axioms EcoRegs.timelyCorrection
#print axioms EcoRegs.tenPlusTen
#print axioms EcoRegs.permitTermDifferent
#print axioms EcoRegs.auditOverrides
#print axioms EcoRegs.noFalsePresentation
#print axioms EcoRegs.noSameDayEscape
#print axioms EcoRegs.exceptionScope
#print axioms EcoRegs.thirtyOneExcluded
#print axioms EcoRegs.writtenExtensionOnly
#print axioms EcoRegs.noExpansionPastCap
#print axioms EcoRegs.shortReviewPeriods
#print axioms EcoRegs.spawnTrigger
#print axioms EcoRegs.coveredOutside
#print axioms EcoRegs.jointFacts
