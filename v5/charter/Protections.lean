import Std
namespace MACharter
inductive Ground where
  | race | colour | sex | creed | nationalOrigin | disability | other
  deriving DecidableEq
def equality106 (g : Ground) := g != .disability && g != .other
def school111 (student publicSchool assignmentOrDenial : Bool) (g : Ground) :=
  student && publicSchool && assignmentOrDenial && equality106 g && g != .sex
def exclusion114 (otherwiseQualified inCommonwealth becauseOfDisability alone deniedBenefitOrParticipationOrDiscriminated : Bool) :=
  otherwiseQualified && inCommonwealth && becauseOfDisability && alone && deniedBenefitOrParticipationOrDiscriminated
-- @ 18294 18298|Sex is explicitly named in the equality text but not the public school list|No permission inferred from omission
theorem schoolLists : school111 true true true .creed = true ∧
    school111 true true true .sex = false ∧ equality106 .sex = true := by decide
-- @ 18301|A mixed reason fails the sole ground screen even where otherwise qualified|Other disability statutes external
theorem soleCause : exclusion114 true true true false true = false ∧
    exclusion114 true true true true true = true := by decide
def expressEquality (after106 : Bool) (g : Ground) := after106 && equality106 g
-- @ 18430 18294|No original express list of five grounds, express race protection after substitution|Text comparison only
theorem originalRights : expressEquality false .race = false ∧ expressEquality true .race = true := by decide

def remedy11 (lawfulRecourse noPurchase full prompt : Bool) := lawfulRecourse && noPurchase && full && prompt
def answer12 (plain full substantial formal : Bool) := plain && full && substantial && formal
def defense12 (evidence faceToFace fullHearing ownChoice : Bool) := evidence && faceToFace && fullHearing && ownChoice
def process12 (judgmentPeers lawLand : Bool) := judgmentPeers || lawLand
def jury12 (capital infamous militaryGovernance : Bool) := (capital || infamous) && !militaryGovernance
-- @ 18422|Full access does not cure delay or required purchase in the remedy standard|Promptness supplied
theorem prompt : remedy11 true true true false = false ∧ remedy11 true false true true = false := by decide
-- @ 18423|Judgment or law of land does not exhaust separate criminal jury safeguard|Military governance exception considered
theorem distinctJury : process12 false true = true ∧ jury12 false true false = true ∧ jury12 false true true = false := by decide
structure Warrant where
  priorOath : Bool := false
  priorAffirmation : Bool := true
  civilSearchArrestOrSeizure : Bool := true
  specialDesignation : Bool := true
  prescribedCase : Bool := true
  prescribedFormalities : Bool := true
def validForm14 (w : Warrant) := (w.priorOath || w.priorAffirmation) &&
  (!w.civilSearchArrestOrSeizure || w.specialDesignation) && w.prescribedCase && w.prescribedFormalities
-- @ 18425|An affirmation may support the warrant but does not cure deficient particularity|Separate reasonableness analysis required
theorem particularity : validForm14 {} = true ∧ validForm14 {specialDesignation := false} = false ∧
    validForm14 {priorAffirmation := false} = false := by decide
def jury15 (property civilSuit historicalOther maritimeOrWage necessaryLegislativeChange : Bool) :=
  (property || civilSuit) && !historicalOther && !(maritimeOrWage && necessaryLegislativeChange)
-- @ 18426|Maritime nexus alone does not remove the default jury protection|Historical practice and legislative necessity supplied
theorem sea : jury15 false true false true false = true ∧ jury15 false true false true true = false := by decide
def speech (modern press speechOnly : Bool) := press || (modern && speechOnly)
def privilege21 (inEitherBranch foundedOnDeliberationSpeechOrDebate elsewhere : Bool) :=
  inEitherBranch && foundedOnDeliberationSpeechOrDebate && elsewhere
-- @ 18427 18342 18433|Express speech protection added beyond press while the chamber privilege needs legislative nexus|No immunity for all conduct presumed
theorem speechShift : speech false false true = false ∧ speech true false true = true ∧
    speech false true false = true ∧ privilege21 false true true = false := by decide
def contrary26 (excessiveBailOrSureties excessiveFine cruel unusual : Bool) :=
  excessiveBailOrSureties || excessiveFine || cruel || unusual
def capitalPower116 (welfare purposeEnacted courtJurisdiction : Bool) :=
  welfare && purposeEnacted && courtJurisdiction
-- @ 18438 18304 18423|Capital authorization does not dispense with jury protection or override excessive bail constraints|No operative capital statute inferred
theorem distinct116 : capitalPower116 true false true = false ∧ jury12 true false false = true ∧
    contrary26 true false false false = true ∧ contrary26 false false false true = true := by decide

def quarter27 (peace owner civilMagistrate lawfulManner : Bool) :=
  if peace then owner else civilMagistrate && lawfulManner
def standing17 (peace army consent civilControl : Bool) := civilControl && (!peace || !army || consent)
def forces54 (trainingInstructionParade rebellion invasion lawEnforcement : Bool) :=
  trainingInstructionParade || rebellion || invasion || lawEnforcement
-- @ 18428 18439 18318|Power to assemble forces cannot by itself replace civilian control or owner consent in peacetime|Assembly purposes and housing distinct
theorem military : forces54 true false false false = true ∧ standing17 true true true false = false ∧
    quarter27 true false true true = false ∧ quarter27 false false true true = true := by decide
def suspend20 (legislature delegated expressCases : Bool) := legislature || (delegated && expressCases)
def habeas (legislature urgent limited : Bool) (months : Nat) :=
  legislature && urgent && limited && months ≤ 12
-- @ 18432 18416|A general delegated suspension path does not establish the special legislative habeas exception|No affirmative power asserted
theorem twelve : suspend20 false true true = true ∧ habeas false true true 1 = false ∧
    habeas true true true 12 = true ∧ habeas true true true 13 = false := by decide
def continuesVI (historicAdoptionUseApproval practiced alteredOrRepealed repugnant : Bool) :=
  historicAdoptionUseApproval && practiced && !alteredOrRepealed && !repugnant
-- @ 18415|A repugnant portion cannot pass the historical law continuity test even absent repeal|Applied per provision
theorem severed (a b c : Bool) : continuesVI a b c true = false := by simp [continuesVI]
inductive Power where
  | legislative | executive | judicial
  deriving DecidableEq
def trespass30 (actor function : Power) (otherwiseConstitutionallyAuthorized : Bool) :=
  actor != function && !otherwiseConstitutionallyAuthorized
def retained4 (expresslyDelegated : Bool) := !expresslyDelegated
def accountable8 (constitutionallyTimed regularElectionOrAppointment : Bool) :=
  constitutionallyTimed && regularElectionOrAppointment
-- @ 18443 18463|State retention of a power leaves intrastate allocation to the competent branch|Text only, federal supremacy and implied powers separate
theorem separation : retained4 false = true ∧ trespass30 .executive .judicial false = true ∧
    trespass30 .executive .executive false = false := by decide
-- @ 18507|Neither regular procedure nor timing alone satisfies both periodic accountability criteria|No independent recall mechanism
theorem periodic : accountable8 true false = false ∧ accountable8 false true = false := by decide
def possession58 (larceny heldInCandidateCounty : Bool) := larceny && heldInCandidateCounty
-- @ 45134|Actual possession in the candidate county changes the larceny venue branch|No other venue rules decided
theorem heldGoods : possession58 true true = true ∧ possession58 true false = false := by decide
end MACharter
#print axioms MACharter.schoolLists
#print axioms MACharter.soleCause
#print axioms MACharter.originalRights
#print axioms MACharter.prompt
#print axioms MACharter.distinctJury
#print axioms MACharter.particularity
#print axioms MACharter.sea
#print axioms MACharter.speechShift
#print axioms MACharter.distinct116
#print axioms MACharter.military
#print axioms MACharter.twelve
#print axioms MACharter.severed
#print axioms MACharter.separation
#print axioms MACharter.periodic
#print axioms MACharter.heldGoods
