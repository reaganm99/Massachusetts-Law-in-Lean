import Std
namespace MA.Child110

/-- 18.10–11. The risk determination is never inferred from one factor. -/
def riskEvidence (officialWritten officialUnavailableOrInsufficient requested qualifiedWritten : Bool) :=
  officialWritten || (officialUnavailableOrInsufficient && requested && qualifiedWritten)
def review1811 (presumptive qualifiedFurther discretionary offerWithdrawn : Bool) :=
  !offerWithdrawn && ((presumptive && qualifiedFurther) || discretionary)
structure Factors where
  elapsed : Bool
  ageAtOffense : Bool
  circumstances : Bool
  work : Bool
  number : Bool
  rehabilitation : Bool
  otherRelevant : Bool
def considered (x : Factors) :=
  x.elapsed && x.ageAtOffense && x.circumstances && x.work && x.number &&
    x.rehabilitation && x.otherRelevant
def hireRecord (x : Factors) (noDanger writtenRationale sentImmediately : Bool) :=
  considered x && noDanger && writtenRationale && sentImmediately
inductive ReviewWindow where
  | policy | outside | hold | veto | windowCleared
  deriving DecidableEq
def window1811 (fosterOrPreAdoptive tableAorB tableC priorReviewRequired vetoWithinPeriod : Bool)
    (completedBusinessDays : Nat) : ReviewWindow :=
  if fosterOrPreAdoptive then .policy
  else if !(tableAorB || tableC) then .outside
  else if tableAorB || priorReviewRequired then
    if vetoWithinPeriod then .veto else if completedBusinessDays < 5 then .hold else .windowCleared
  else .windowCleared
def annual1811 (writtenDetermination tableC : Bool) := writtenDetermination && tableC
def mayRequirePrior1811 (annualOrOtherInfo raisesConcern : Bool) := annualOrOtherInfo && raisesConcern
def kinship1811 (allThreeOfficials noRisk noCrimeAgainstOrInvolvingChild preexistingBond
    agreesQualifiedAssessment factorsAndBestInterest : Bool) (agreedDays : Nat) :=
  allThreeOfficials && noRisk && noCrimeAgainstOrInvolvingChild && preexistingBond &&
    agreesQualifiedAssessment && decide (agreedDays ≤ 30) && factorsAndBestInterest
def misdemeanor1811 (firstSevenConsidered assigned reportsConsidered policeReportOrDiscussion
    discussionInappropriate discussedWithChild : Bool) :=
  firstSevenConsidered && (!assigned || reportsConsidered) && policeReportOrDiscussion &&
    (discussionInappropriate || discussedWithChild)
theorem withdrawn (p q d : Bool) : review1811 p q d true = false := by rfl
theorem noBypass :
    riskEvidence false false true true = false ∧
    review1811 false false true false = true ∧ review1811 true false false false = false := by decide
theorem fiveDays :
    window1811 false true false false false 4 = .hold ∧
    window1811 false true false false false 5 = .windowCleared ∧
    window1811 false false true false false 0 = .windowCleared ∧
    window1811 false false true true true 5 = .veto ∧
    window1811 true true false false false 5 = .policy := by decide
theorem kinshipLimits : kinship1811 true true true true true true 30 = true ∧
    kinship1811 true true true true true true 31 = false ∧
    kinship1811 true true false true true true 2 = false := by decide
theorem discussionLimits : misdemeanor1811 true false false true true false = true ∧
    misdemeanor1811 true true false true true true = false := by decide

/-- 7.100(1)-(3). Evaluate every relevant individual and household member
    separately. These are screening gates, not approvals. -/
def recruiting7100 (need appropriateExternal : Bool) := (need, need && appropriateExternal)
def initialScreen (contactsToApply : Bool) := contactsToApply
structure Exceptions where
  postLegalization : Bool
  receivingForWard : Bool
  prospectiveKinship : Bool
  teenParentOfChild : Bool
  noSpecifiedAllegation : Bool
  bestInterest : Bool
  bioNonApplicantDisabled : Bool
  centralRecommendation : Bool
  commissionerApproved : Bool
  otherCircumstance : Bool
  regionalRecommendation : Bool
  assistantApproved : Bool
def openCaseException (x : Exceptions) :=
  x.postLegalization || x.receivingForWard ||
    (x.prospectiveKinship && x.teenParentOfChild && x.noSpecifiedAllegation && x.bestInterest) ||
    (x.bioNonApplicantDisabled && x.centralRecommendation && x.commissionerApproved) ||
    (x.otherCircumstance && x.regionalRecommendation && x.assistantApproved)
def memberGate (adverseRecord openInPrior12Months excepted flaggedReport regionRecommended
    directorApproved adverseHistory : Bool) :=
  !adverseRecord && (!openInPrior12Months || excepted) &&
    (!flaggedReport || (regionRecommended && directorApproved)) && !adverseHistory
def wholeHousehold (individual : Bool) (members : List Bool) := individual && members.all id
def residency (ma residentStateApproved : Bool) := (!ma, !ma && residentStateApproved)
def registryChecks (registry computer livedElsewhereInFiveYears allStatesChecked : Bool) :=
  registry && computer && (!livedElsewhereInFiveYears || allStatesChecked)
def process7100 (visits interviews : Nat) (physicalAssessment applicationProvided : Bool) :=
  decide (1 ≤ visits ∧ 1 ≤ interviews) && physicalAssessment && applicationProvided

/-- 7.100(4). The printed introductory negative and the positive later
    predicates are in tension. Compare readings of individual items only. -/
def physicalFailure (meets105 spaceForOne : Bool) := !meets105 || !spaceForOne
inductive School where
  | preschool | gradeOneOrLater | unclassified
  deriving DecidableEq
def withinHours (s : School) (minutes : Nat) : Option Bool :=
  match s with
  | .preschool => some (decide (minutes ≤ 3000))
  | .gradeOneOrLater => some (decide (minutes ≤ 1500))
  | .unclassified => none
def positiveFactors (income housing literate coApplicantLiterate phone notParent
    statusSpecified premisesSafe : Bool) (age : Nat) :=
  income && housing && (literate || coApplicantLiterate) && phone && decide (18 ≤ age) &&
    notParent && statusSpecified && premisesSafe
def possibleBars (positiveItem : Bool) : Bool × Bool := (positiveItem, !positiveItem)
def decision7100 (ineligible soleRecord : Bool) :=
  (ineligible, ineligible && soleRecord)
def withdrawal7100 (withdrawn writtenConfirmation documented : Bool) :=
  !withdrawn || (writtenConfirmation && documented)

theorem recommendationsSeparate :
    memberGate false true true true true false false = false ∧
    memberGate false true true true true true false = true ∧
    wholeHousehold true [true,false] = false := by decide
theorem fiveYearTrigger : registryChecks true true true false = false ∧
    registryChecks true true false false = true := by decide
theorem childcareEndpoints :
    withinHours .preschool 3000 = some true ∧ withinHours .preschool 3001 = some false ∧
    withinHours .gradeOneOrLater 1500 = some true ∧ withinHours .gradeOneOrLater 1501 = some false ∧
    withinHours .unclassified 1501 = none := by decide
theorem readingsDiffer (x : Bool) : (possibleBars x).1 ≠ (possibleBars x).2 := by cases x <;> decide
theorem submissionNotHearing : decision7100 true true = (true,true) ∧
    decision7100 true false = (true,false) ∧ withdrawal7100 true true false = false := by decide


/-- The first output records required written notification with reasons,
    the second the opportunity to submit accuracy/relevance evidence,
    the third the exclusion of a departmental fair hearing at this stage. -/
def reviewInitial (denied onlyRecord : Bool) :=
  let result := decision7100 denied onlyRecord
  (result.1, result.2, denied)
theorem evidenceAndExclusion : reviewInitial true true = (true,true,true) ∧
    reviewInitial true false = (true,false,true) := by decide
theorem positiveAgeReading :
    possibleBars (positiveFactors true true true false true true true true 18) = (true,false) ∧
    possibleBars (positiveFactors true true true false true true true true 17) = (false,true) := by decide

end MA.Child110

#print axioms MA.Child110.withdrawn
#print axioms MA.Child110.noBypass
#print axioms MA.Child110.fiveDays
#print axioms MA.Child110.kinshipLimits
#print axioms MA.Child110.discussionLimits
#print axioms MA.Child110.recommendationsSeparate
#print axioms MA.Child110.fiveYearTrigger
#print axioms MA.Child110.childcareEndpoints
#print axioms MA.Child110.readingsDiffer
#print axioms MA.Child110.submissionNotHearing
#print axioms MA.Child110.evidenceAndExclusion
#print axioms MA.Child110.positiveAgeReading
