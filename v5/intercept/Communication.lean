import Std
namespace MA.Intercept

inductive Content where
 | wire | oral | broadcastOnly | vitaBrowsing | other
 deriving DecidableEq
def communication : Content → Bool
 | .wire | .oral => true
 | _ => false

structure Case where
 content : Content := .oral
 capable : Bool := true
 corrective : Bool := false
 ordinaryCarrier : Bool := false
 tariffBusiness : Bool := false
 knownToAll : Bool := false
 allPrior : Bool := false
 recordingOrTransmission : Bool := true
 officer : Bool := false
 partyOrAuthorized : Bool := false
 listed : Bool := false
 organized : Bool := false
 intentional : Bool := true
 completedOrAided : Bool := true
 attempted : Bool := false
 procuredOrProcuredAttempt : Bool := false
 officialPolice : Bool := false
 publicSpace : Bool := false
 protectedAudioRecording : Bool := false

def device (x : Case) := x.capable && !(x.corrective || x.ordinaryCarrier || x.tariffBusiness)
def b4 (x : Case) := x.officer && x.recordingOrTransmission && x.partyOrAuthorized && x.listed && x.organized
def target (x : Case) := communication x.content && device x && !x.knownToAll && !x.allPrior && !b4 x

structure Ex where
 carrierStaff : Bool := false
 normalEmployment : Bool := false
 serviceProtectionOr14A : Bool := false
 observing : Bool := false
 qualityCheck : Bool := false
 businessOfficeSystem : Bool := false
 federalAuthorized : Bool := false
 authorizedWarrant : Bool := false
 undercoverOrWitnessSafety : Bool := false
 institutionalCall : Bool := false
 ordinaryCourse : Bool := false
 noticePolicy : Bool := false

def carrier (e : Ex) := e.carrierStaff && e.normalEmployment && e.serviceProtectionOr14A &&
 (!e.observing || e.qualityCheck)
def otherD (e : Ex) := carrier e || e.businessOfficeSystem || e.federalAuthorized ||
 e.authorizedWarrant || (e.institutionalCall && e.ordinaryCourse && e.noticePolicy)
def exceptionD (e : Ex) := otherD e || e.undercoverOrWitnessSafety
def c1 (x : Case) (e : Ex) := x.intentional && target x && !exceptionD e &&
 (x.completedOrAided || x.attempted || x.procuredOrProcuredAttempt)
def martin (x : Case) := x.officialPolice && x.publicSpace && x.protectedAudioRecording
def afterMartin (x : Case) (e : Ex) := c1 x e && !martin x
def unlawfulP (x : Case) (e : Ex) := target x && x.completedOrAided && !otherD e
def safety : Ex := {undercoverOrWitnessSafety := true}
def publicDuty : Case := {officialPolice := true, publicSpace := true, protectedAudioRecording := true}
def investigation : Case := {officer := true, partyOrAuthorized := true, listed := true}

theorem basic : c1 {} {} := by decide
theorem noPrivacyElement : c1 publicDuty {} ∧ ¬ afterMartin publicDuty {} := by decide
theorem narrow : afterMartin {publicDuty with officialPolice := false} {} := by decide
theorem known : ¬ c1 {knownToAll := true} {} := by decide
theorem prior : ¬ c1 {allPrior := true} {} := by decide
theorem vita : ¬ c1 {content := .vitaBrowsing} {} := by decide
theorem correctiveUse : ¬ c1 {corrective := true} {} := by decide
theorem listedInsufficient : c1 investigation {} ∧ ¬ c1 {investigation with organized := true} {} := by decide
theorem safetyWitness : ¬ c1 {officer := true} safety ∧ unlawfulP {officer := true} safety := by decide
theorem noSingleFlag :
 ¬ ∃ f : Bool → Bool, ∀ e : Ex, f (c1 {officer := true} e) = unlawfulP {officer := true} e := by
 rintro ⟨f,h⟩
 have a : f false = true := h safety
 have b : f false = false := h {authorizedWarrant := true}
 rw [a] at b
 contradiction
theorem independentPermission : ¬ unlawfulP {} {safety with authorizedWarrant := true} := by decide
theorem completionUnnecessary : c1 {completedOrAided := false, attempted := true} {} := by decide
theorem monitoring : ¬ carrier {carrierStaff := true, normalEmployment := true, serviceProtectionOr14A := true, observing := true} := by decide
theorem notice : c1 {} {institutionalCall := true,ordinaryCourse := true} ∧
 ¬ c1 {} {institutionalCall := true,ordinaryCourse := true,noticePolicy := true} := by decide

def editing (intentional altered attempted planToPresent presented fullDisclosure exempt : Bool) :=
 !exempt && !fullDisclosure && ((intentional && (altered || attempted) && planToPresent) || presented)
def narrowerModifier (intentional altered attempted planToPresent presented fullDisclosure exempt : Bool) :=
 !exempt && ((intentional && altered) || (attempted && planToPresent) || (presented && !fullDisclosure))
def d2 (authorized officerDuty swornCriminalTestimony byWarrant goodCause disclosure : Bool) :=
 (authorized && (officerDuty || (disclosure && swornCriminalTestimony))) || (disclosure && byWarrant && goodCause)
def c3 (willful knowsIntercept useOrDiscloseOrAttempt exempt : Bool) :=
 willful && knowsIntercept && useOrDiscloseOrAttempt && !exempt
def c4 (willful coveredPapers disclosed exempt : Bool) :=
 willful && coveredPapers && disclosed && !exempt
def c5 (instrument unlawfulAim possess intentShown permitsUse knowsAim : Bool) :=
 instrument && unlawfulAim && ((possess && (intentShown || knowsAim)) || permitsUse)
def prima1 (installation intentUnlawful : Bool) := installation && intentUnlawful
def prima5 (installation permission direction : Bool) := installation || permission || direction
def jury (secretDeliberations deviceOrEquivalent purpose heard tried triedThroughOther : Bool) :=
 secretDeliberations && deviceOrEquivalent && purpose && (heard || tried || triedThroughOther)

theorem modifierReading : ¬ editing true true false false false true false ∧
 narrowerModifier true true false false false true false := by decide
theorem edited : editing true true false true false false false := by decide
theorem admissibleTestimony : ¬ c3 true true true (d2 true false true false false true) := by decide
theorem useException : c3 true true true (d2 true false true false false false) := by decide
theorem attemptSplit : c3 true true true false ∧ ¬ c4 true true false false := by decide
theorem possessionAlone : ¬ c5 true true true false false false := by decide
theorem primaNotFinal : prima5 false true false ∧ ¬ prima1 false false := by decide
theorem juryRoute : jury true true true false false true ∧ ¬ jury true true false true false false := by decide

#print axioms MA.Intercept.basic
#print axioms MA.Intercept.noPrivacyElement
#print axioms MA.Intercept.narrow
#print axioms MA.Intercept.known
#print axioms MA.Intercept.prior
#print axioms MA.Intercept.vita
#print axioms MA.Intercept.correctiveUse
#print axioms MA.Intercept.listedInsufficient
#print axioms MA.Intercept.safetyWitness
#print axioms MA.Intercept.noSingleFlag
#print axioms MA.Intercept.independentPermission
#print axioms MA.Intercept.completionUnnecessary
#print axioms MA.Intercept.monitoring
#print axioms MA.Intercept.notice
#print axioms MA.Intercept.modifierReading
#print axioms MA.Intercept.edited
#print axioms MA.Intercept.admissibleTestimony
#print axioms MA.Intercept.useException
#print axioms MA.Intercept.attemptSplit
#print axioms MA.Intercept.possessionAlone
#print axioms MA.Intercept.primaNotFinal
#print axioms MA.Intercept.juryRoute
end MA.Intercept
