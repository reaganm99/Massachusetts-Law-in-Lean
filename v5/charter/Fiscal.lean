import Court
namespace MACharter
def taking10 (owner representatives publicExigency reasonableCompensation : Bool) :=
  (owner || representatives) && (!publicExigency || reasonableCompensation)
def excess39 (specialAct highwayPurpose specified withinLots : Bool) :=
  specialAct && highwayPurpose && specified && withinLots
def resale39 (neededFirst forValue : Bool) := neededFirst && forValue
def resale43 (authorized congestionHomes : Bool) (price cost : Nat) :=
  authorized && congestionHomes && price ≥ cost
-- @ 18420 18403 18377|An authorization for value on remainder land differs from the housing cost floor and compensation duty|Distinct public projects, fair valuation external
theorem projects : excess39 true true true false = false ∧ resale39 true true = true ∧
    resale43 true true 99 100 = false ∧ taking10 false true true false = false := by decide
def historic51 (historicalInterest preserving statutoryTerms justCompensation : Bool) :=
  historicalInterest && preserving && statutoryTerms && justCompensation
def conservation97 (coveredLandOrEasement otherUse disposal : Bool) (s h : Division) :=
  !coveredLandOrEasement || !(otherUse || disposal) || both s h
def expressDisposalRule (modern : Bool) := modern
-- @ 18315 18367 18379|Compensation for acquisition does not supply the later recorded disposal votes added by XCVII|Protected acquisition purpose and applicable voting denominators supplied
theorem protectedLand : historic51 true true true true = true ∧ expressDisposalRule false = false ∧
    conservation97 true false true ⟨2,3,true⟩ ⟨3,3,false⟩ = false ∧
    conservation97 true true false ⟨2,3,true⟩ ⟨2,3,true⟩ = true := by decide
def ad50 (publicWay publicPlace privateVisible : Bool) := publicWay || publicPlace || privateVisible
def district60 (useOrConstruction districtDefined : Bool) := useOrConstruction && districtDefined
def industry88 (municipalIndustrial legislativelyProvided : Bool) := municipalIndustrial && legislativelyProvided
def shelter47 (war exigency emergency distress authorized : Bool) :=
  (war || exigency || emergency || distress) && authorized
-- @ 18314 18324 18353 18382|Private visibility, district limits, industrial development and emergency relief have distinct enabling conditions|No affirmative permit or preemption conclusion
theorem authorizations : ad50 false false true = true ∧ district60 true false = false ∧
    industry88 true true = true ∧ shelter47 false false false false true = false := by decide
def credit84 (individual privateAssociation privatelyOwned privatelyManaged : Bool) (s h : Division) :=
  both s h && !(individual || privateAssociation || (privatelyOwned && privatelyManaged))
def borrowing62 (defenseOrWar receiptAnticipation repaySameRevenueYear : Bool) (s h : Division) :=
  defenseOrWar || (receiptAnticipation && repaySameRevenueYear) || both s h
def spend62 (samePurpose principalReduction : Bool) := samePurpose || principalReduction
def education96 (authorized resident tuitionOrBoard higherEducation : Bool) :=
  authorized && resident && tuitionOrBoard && higherEducation
-- @ 18326 18348 18366|Recorded supermajority does not alone authorize private credit support; resident education loans have a separate route|Direct loan distinguished from pledge, terms external
theorem credit : credit84 true false false false ⟨2,3,true⟩ ⟨2,3,true⟩ = false ∧
    borrowing62 false true true ⟨0,3,true⟩ ⟨0,3,true⟩ = true ∧
    spend62 false true = true ∧ education96 true true true true = true := by decide
def treasury (exceptedDebtService signedWarrant adviceConsent conformingUse : Bool) :=
  exceptedDebtService || (signedWarrant && adviceConsent && conformingUse)
def specialBudget (generalFinal recommendation specificMeans : Bool) :=
  (generalFinal || recommendation) && specificMeans
-- @ 18487 18327|Early special appropriation requires recommendation and specific funding; warrant requirement has a debt-service exception|No actual expenditure approval
theorem cashFlow : specialBudget false true false = false ∧ specialBudget false true true = true ∧
    treasury false false true true = false ∧ treasury true false false false = true := by decide
def revenue78 (newVersion inLieuPropertyTax highwayCategory massTransit : Bool) : Option Bool :=
  if inLieuPropertyTax then none else some (highwayCategory || (newVersion && massTransit))
-- @ 18343 18291|Transit use added by replacement, in-lieu excise remains outside both|Covered vehicle revenues assumed
theorem transit : revenue78 false false false true = some false ∧ revenue78 true false false true = some true ∧
    revenue78 true true false false = none := by decide
def consent23 (people elected : Bool) := people || elected
def uniform44 (samePropertyClass : Bool) (a b : Nat) := !samePropertyClass || a == b
def classes112 (classes : Nat) (proportionalWithin : Bool) := classes ≤ 4 && proportionalWithin
-- @ 18435 18378 18299|Consent does not cure same-class rate variation or a fifth realty class|Separate income and realty screens, before surtax and exemptions
theorem classes : consent23 false true = true ∧ uniform44 true 5 6 = false ∧
    uniform44 false 5 6 = true ∧ classes112 5 true = false ∧ classes112 4 true = true := by decide
def farmland (hundredthsAcre precedingYears : Nat) (active purpose : Bool) :=
  active && purpose && hundredthsAcre ≥ 500 && precedingYears ≥ 2
def landMethods (modern forestWild naturalPreservation recreational : Bool) :=
  if modern then (forestWild && naturalPreservation) || recreational else forestWild
-- @ 18364 18375 18297|Five-acre and two-year floors apply to agricultural valuation; recreational use enters the replacement land-method text|Does not award discount or fix tax rate
theorem parcel : farmland 499 2 true true = false ∧ farmland 500 1 true true = false ∧
    farmland 500 2 true true = true ∧ landMethods false false false true = false ∧
    landMethods true false false true = true := by decide
def privateAid (newVersion privateCollege grantByCommonwealth priorObligationOrLibraryOrHome church : Bool) :=
  !church && (priorObligationOrLibraryOrHome || (newVersion && privateCollege && grantByCommonwealth))
def sectOnly (localSchoolMoney exclusivelySectSchool : Bool) := localSchoolMoney && exclusivelySectSchool
def worship46 (willing minor guardianConsent : Bool) := willing && (!minor || guardianConsent)
-- @ 18387 18381 18290|Old sect-only school bar differs in scope from new private college grant carve-out, direct church aid remains barred|No federal free exercise judgment
theorem aid : sectOnly true true = true ∧ privateAid false true true false false = false ∧
    privateAid true true true false false = true ∧ privateAid true true true false true = false := by decide
def peace2 (disturbs obstructs : Bool) := !disturbs && !obstructs
def exit11 (written filedWithClerk laterContract : Bool) := written && filedWithClerk && laterContract
-- @ 18441 18369 18381|Peaceful exercise, religious membership termination and institutional compulsion have distinct predicates|Institutional minor case assumes no independent consent exception
theorem conscience : peace2 false true = false ∧ exit11 true true false = false ∧
    exit11 true true true = true ∧ worship46 false true true = false := by decide
end MACharter
#print axioms MACharter.projects
#print axioms MACharter.protectedLand
#print axioms MACharter.authorizations
#print axioms MACharter.credit
#print axioms MACharter.cashFlow
#print axioms MACharter.transit
#print axioms MACharter.classes
#print axioms MACharter.parcel
#print axioms MACharter.aid
#print axioms MACharter.conscience
