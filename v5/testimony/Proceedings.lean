import PublicReports
namespace MA.Testimony

structure Protected where
  witnessOrPotential : Bool
  informationHolderNowOrFormer : Bool
  listedOfficialOrCounsel : Bool
  investigatorAuthorized : Bool
  withinOfficialDuties : Bool
  attendeePastPresentOrDeclared : Bool
  familyOfCoveredPerson : Bool
def covered (x : Protected) := x.witnessOrPotential || x.informationHolderNowOrFormer ||
  x.listedOfficialOrCounsel || (x.investigatorAuthorized && x.withinOfficialDuties) ||
  x.attendeePastPresentOrDeclared || x.familyOfCoveredPerson

structure Interference where
  target : Protected
  willfulDirectOrIndirect : Bool
  threatAttemptOrInjuryDamage : Bool
  giftOfferPromiseOfValue : Bool
  intimidates : Bool
  misleadsAsLegallyDetermined : Bool
  directedSpecific : Bool
  seriouslyAlarmsOrAnnoys : Bool
  reasonableSubstantialDistress : Bool
  interferenceWithListedMatter : Bool
  retaliationForOwnOrFamilyParticipation : Bool
  intent : Bool
  recklessDisregard : Bool
def harassment (i : Interference) :=
  i.directedSpecific && i.seriouslyAlarmsOrAnnoys && i.reasonableSubstantialDistress
def intimidation13B (i : Interference) :=
  covered i.target && i.willfulDirectOrIndirect &&
  (i.threatAttemptOrInjuryDamage || i.giftOfferPromiseOfValue || i.intimidates ||
   i.misleadsAsLegallyDetermined || harassment i) &&
  (i.interferenceWithListedMatter || i.retaliationForOwnOrFamilyParticipation) &&
  (i.intent || i.recklessDisregard)
def misleadInvestigator (intendedFalseImpression likelyMaterialMisdirection : Bool) :=
  intendedFalseImpression && likelyMaterialMisdirection
def enhanced (investigationOrProsecution paroleAfterConviction crimePunishableByLife : Bool) :=
  crimePunishableByLife && (investigationOrProsecution || paroleAfterConviction)
def venue13B (forumWhereHeldOrOngoing conductThere : Bool) :=
  forumWhereHeldOrOngoing || conductThere

structure Disclosure where
  transcriptOrSubstantiallyVerbatim : Bool
  knowingly : Bool
  distributes : Bool
  possesses : Bool
  intentDistribute : Bool
  intentInterfereCriminalProceeding : Bool
  intentInterfereProtectedParticipation : Bool
  actingOfficiallyUnderRules : Bool
  defenseAttorney : Bool
  fromProsecutorRelated : Bool
  clientOrCoveredTeam : Bool
  assistsAnotherCriminalDefense : Bool
  violatesProtectiveOrder : Bool
  firstAmendmentProtected : Bool
def permittedTransfer (d : Disclosure) := d.distributes && d.defenseAttorney &&
  d.fromProsecutorRelated && (d.clientOrCoveredTeam || d.assistsAnotherCriminalDefense) &&
  !d.violatesProtectiveOrder
def distribution13D (d : Disclosure) := d.transcriptOrSubstantiallyVerbatim &&
  d.knowingly && (d.distributes || (d.possesses && d.intentDistribute)) &&
  (d.intentInterfereCriminalProceeding || d.intentInterfereProtectedParticipation) &&
  !d.actingOfficiallyUnderRules && !permittedTransfer d && !d.firstAmendmentProtected
def sealRequired (filed citesOrDescribesOrTranscript grandJuryPerjuryProsecution : Bool) :=
  filed && citesOrDescribesOrTranscript && !grandJuryPerjuryProsecution
def orderPrerequisites (motion hearing violentAccusation specificFactsThreat
    opportunityCrossExam consideredExceptionalNeed : Bool) :=
  motion && hearing && violentAccusation && specificFactsThreat && opportunityCrossExam &&
    consideredExceptionalNeed

structure Official where
  courtOrGrandJury : Bool
  stateAgencyOrCommission : Bool
  authorized : Bool
  criminalStatute : Bool
  listedRegulatorLaw : Bool
  civilInvestigativeDemandAvailable : Bool
def official (applyQualifierToAll : Bool) (o : Official) :=
  (o.courtOrGrandJury || o.stateAgencyOrCommission) &&
  ((!applyQualifierToAll && o.courtOrGrandJury) ||
  (o.authorized && (o.criminalStatute || o.listedRegulatorLaw || o.civilInvestigativeDemandAvailable)))

structure Evidence where
  proceeding : Official
  coveredObject : Bool
  statutoryAct : Bool
  specificAttemptIntent : Bool
  sufficientOvertAct : Bool
  impairmentIntentForProceeding : Bool
  alreadyPending : Bool
  admissible : Bool
  privileged : Bool

def tampering13E (v : Bool) (e : Evidence) :=
  official v e.proceeding && e.coveredObject &&
  (e.statutoryAct || (e.specificAttemptIntent && e.sufficientOvertAct)) &&
  e.impairmentIntentForProceeding
def venue13E (forumHeldWouldConvene conductThere : Bool) := forumHeldWouldConvene || conductThere

def recipient : Protected := ⟨false,false,false,true,true,false,false⟩
def event : Interference :=
  ⟨recipient,true,false,false,false,false,true,true,true,true,false,false,true⟩
def disclosure : Disclosure :=
  ⟨true,true,true,false,false,true,false,false,false,false,false,false,false,false⟩
def tribunal : Official := ⟨false,true,true,false,true,false⟩
def evidence : Evidence := ⟨tribunal,true,false,true,true,true,false,false,true⟩

theorem harassBoth : intimidation13B event = true ∧
    intimidation13B {event with reasonableSubstantialDistress := false} = false ∧
    intimidation13B {event with seriouslyAlarmsOrAnnoys := false} = false := by decide
theorem tejeda :
    let x := {event with directedSpecific := false, intent := true}
    intimidation13B {x with misleadsAsLegallyDetermined := misleadInvestigator true false} = false ∧
    intimidation13B {x with misleadsAsLegallyDetermined := misleadInvestigator true true} = true := by decide
theorem dualMentalElements : intimidation13B {event with willfulDirectOrIndirect := false} = false ∧
    intimidation13B {event with recklessDisregard := false} = false ∧
    intimidation13B {event with intent := true, recklessDisregard := false} = true := by decide
theorem indirectRetaliation :
    let t := {recipient with withinOfficialDuties := false}
    let i := {event with target := t,interferenceWithListedMatter := false,retaliationForOwnOrFamilyParticipation := true}
    intimidation13B i = false ∧
    intimidation13B {i with target := {t with familyOfCoveredPerson := true}} = true := by decide
theorem lifeCondition : enhanced true false true = true ∧ enhanced false true true = true ∧
    enhanced false false true = false ∧ enhanced true true false = false := by decide
theorem sealedNotNecessarilyPublic :
    sealRequired true true false = true ∧ sealRequired true true true = false := by decide
theorem permissionAndOrder :
    let d := {disclosure with defenseAttorney := true, fromProsecutorRelated := true, clientOrCoveredTeam := true}
    permittedTransfer d = true ∧ distribution13D d = false ∧
    permittedTransfer {d with violatesProtectiveOrder := true} = false ∧
    distribution13D {d with violatesProtectiveOrder := true,intentInterfereCriminalProceeding := false} = false := by decide
theorem distributionAndMerePossession :
    let d := {disclosure with distributes := false, possesses := true}
    distribution13D disclosure = true ∧ distribution13D d = false ∧
    distribution13D {d with intentDistribute := true} = true ∧
    distribution13D {disclosure with actingOfficiallyUnderRules := true} = false ∧
    distribution13D {disclosure with firstAmendmentProtected := true} = false := by decide
theorem hearingRequired : orderPrerequisites true true true true true true = true ∧
    orderPrerequisites true false true true true true = false ∧
    orderPrerequisites true true true true true false = false := by decide
theorem pendingNotNeeded (e : Evidence) (v p a r : Bool) :
    tampering13E v {e with alreadyPending := p,admissible := a,privileged := r} =
    tampering13E v e := rfl
theorem statutoryAttempt :
    tampering13E true evidence = true ∧
    tampering13E true {evidence with sufficientOvertAct := false} = false ∧
    tampering13E true {evidence with specificAttemptIntent := false} = false ∧
    tampering13E true {evidence with impairmentIntentForProceeding := false} = false := by decide
theorem construal :
    let o := {tribunal with stateAgencyOrCommission := false,courtOrGrandJury := true,listedRegulatorLaw := false}
    official true o = false ∧ official false o = true ∧
    official true {tribunal with listedRegulatorLaw := false} = false := by decide
theorem twoVenues : venue13E true false = true ∧ venue13E false true = true ∧
    venue13B false false = false := by decide

#print axioms MA.Testimony.harassBoth
#print axioms MA.Testimony.tejeda
#print axioms MA.Testimony.dualMentalElements
#print axioms MA.Testimony.indirectRetaliation
#print axioms MA.Testimony.lifeCondition
#print axioms MA.Testimony.sealedNotNecessarilyPublic
#print axioms MA.Testimony.permissionAndOrder
#print axioms MA.Testimony.distributionAndMerePossession
#print axioms MA.Testimony.hearingRequired
#print axioms MA.Testimony.pendingNotNeeded
#print axioms MA.Testimony.statutoryAttempt
#print axioms MA.Testimony.construal
#print axioms MA.Testimony.twoVenues
end MA.Testimony
