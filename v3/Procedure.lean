import Property
namespace MADepth.Procedure
open MADepth.Property
-- Each path is a reading of the identified text only. A permission is not
-- a directive. A blocked path says nothing about powers under other laws.
-- c.212 §29. The appeal input is the statute's "so held" category.
structure Petition where
  jailedOnEligibleIndictment : Tri := none
  soHeldOnAppeal : Tri := none
  countyCriminalSitting : Tri := none
  severalHeldOnSameCharge : Tri := none
  allJoined : Tri := none
  districtAttorneyNotified : Tri := none
  districtAttorneyConsented : Tri := none
  deriving Repr
def mayPetition (p : Petition) :=
  joint [or3 p.jailedOnEligibleIndictment p.soHeldOnAppeal,
    deny p.countyCriminalSitting, or3 (deny p.severalHeldOnSameCharge) p.allJoined]
def mayGrant (p : Petition) (petitionFiled : Tri) :=
  joint [mayPetition p,petitionFiled,p.districtAttorneyNotified,p.districtAttorneyConsented]
def keeper (entitledAtCommitment signed : Tri) :=
  (entitledAtCommitment,entitledAtCommitment,and3 entitledAtCommitment signed)
-- Above tuple: notice, furnish blank, transmit signed petition.
def sample : Petition := {jailedOnEligibleIndictment := some true,countyCriminalSitting := some false, severalHeldOnSameCharge := some true, allJoined := some true}
theorem joinNecessary : mayPetition {sample with allJoined := some false} = some false := by decide
theorem filingNotGrant : mayPetition sample = some true ∧ mayGrant sample (some true) = none := by decide
theorem unsigned : keeper (some true) (some false) = (some true,some true,some false) := by decide

-- c.276 §52A. Permission under prosecutorial approval, duty under a judicial
-- order, special destination, duty to return after either actual transfer.
structure Transfer where
  anotherCountyPermitted : Tri
  anotherCountyRequired : Tri
  commonwealthFacilityPermitted : Tri
  returnRequired : Tri
  deriving Repr,DecidableEq
def transfer (jailedForTrial daApproval orderOfSuperiorCourt previousCommonwealthFelonyIncarceration
    removedUnderEitherPath daRequestsReturn : Tri) : Transfer :=
  ⟨and3 jailedForTrial daApproval,and3 jailedForTrial orderOfSuperiorCourt,
   joint [jailedForTrial,previousCommonwealthFelonyIncarceration,daApproval],
   and3 removedUnderEitherPath daRequestsReturn⟩
theorem authoritySplit : transfer (some true) (some true) (some false) (some false) (some false) (some true)
    = ⟨some true,some false,some false,some false⟩ := by decide
theorem orderWithoutApproval : (transfer (some true) none (some true) none none none).anotherCountyRequired
    = some true := by decide
theorem actualReturn : (transfer none none none none (some true) (some true)).returnRequired
    = some true := by decide

-- c.279 §1 final paragraph. The material facts below describe the content
-- of the notice, not whether a default or a commitment actually occurred.
def fineTrigger (sentencedToFine assessedExpensesAtDisposition : Tri) :=
  or3 sentencedToFine assessedExpensesAtDisposition
def noticeContents (possibleCommitment dateCertain possibleDefault hardshipHearingRight : Tri) :=
  joint [possibleCommitment,dateCertain,possibleDefault,hardshipHearingRight]
theorem costsAlone : fineTrigger (some false) (some true) = some true := by decide
theorem incompleteNotice : noticeContents (some true) (some true) (some true) (some false)
    = some false := by decide

-- c.279 §25(d). This models the warning, not the underlying sentencing rule.
def warningDue (qualifyingSentence beforeAcceptingCoveredPlea : Tri) :=
  or3 qualifyingSentence beforeAcceptingCoveredPlea
def warningGiven (implication possibleMaximum noReductionOrSuspension possibleIneligibility : Tri) :=
  joint [implication,possibleMaximum,noReductionOrSuspension,possibleIneligibility]
def failure (due given : Tri) := and3 due (deny given)
def barsSoleGround (otherwiseValid failureIsSoleGround : Tri) :=
  and3 otherwiseValid failureIsSoleGround
theorem failureWithoutVacatur :
    let due := warningDue (some false) (some true)
    let given := warningGiven (some true) (some true) (some true) (some false)
    failure due given = some true ∧ barsSoleGround (some true) (some true) = some true := by decide
theorem noOtherGroundInference : barsSoleGround (some true) none = none := by decide

-- c.279 §7. Liability for nonpayment must be independently established.
def venuePath (convictedFineEligible independentlyLiableForJail : Tri) :=
  and3 convictedFineEligible independentlyLiableForJail
theorem fineInsufficient : venuePath (some true) none = none := by decide

-- c.279 §71. Historic text only. The invalidated capital punishment scheme
-- is excluded from present applications. Never activate it on textual presence.
def historyOnly (arbitrary unsupportedAggravator unsupportedBalancing disproportionate : Tri) :=
  alt [arbitrary,unsupportedAggravator,unsupportedBalancing,disproportionate]
def currentRemand (_historicalTrigger : Tri) : Answer := .unreviewed
theorem quarantine (a b c d : Tri) : currentRemand (historyOnly a b c d) = .unreviewed := by rfl
end MADepth.Procedure
#print axioms MADepth.Procedure.joinNecessary
#print axioms MADepth.Procedure.filingNotGrant
#print axioms MADepth.Procedure.unsigned
#print axioms MADepth.Procedure.authoritySplit
#print axioms MADepth.Procedure.orderWithoutApproval
#print axioms MADepth.Procedure.actualReturn
#print axioms MADepth.Procedure.costsAlone
#print axioms MADepth.Procedure.incompleteNotice
#print axioms MADepth.Procedure.failureWithoutVacatur
#print axioms MADepth.Procedure.noOtherGroundInference
#print axioms MADepth.Procedure.fineInsufficient
#print axioms MADepth.Procedure.quarantine
