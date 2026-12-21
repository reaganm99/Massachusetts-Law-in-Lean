import Std
namespace MA.Supervision
-- This file reconstructs the text and separates invalidation from imposition.
-- Numeric category names follow Pagan and are not statutory labels.
def firstSet := ["265/13B","265/13F","265/13H"]
def secondSet := ["265/22","265/22A","265/23","265/24","265/24B","265/26","272/3","272/35A"]
def repeatSet := ["265/13B","265/13B½","265/13B¾","265/13F","265/13H","265/22",
 "265/22A","265/22B","265/22C","265/23","265/23A","265/23B","265/24","265/24B","265/26"]
structure Judgment where
 key : String
 isAttempt274s6 : Bool
 firstParagraph13F : Bool
 childUnder16 : Bool
 firstOffense : Bool
 afterQualifyingPriorConviction : Bool
 priorChargedInIndictment : Bool
def discretionary (r : Judgment) :=
 firstSet.contains r.key && !r.isAttempt274s6 && (r.key != "265/13F" || r.firstParagraph13F)
def presumptive (r : Judgment) :=
 secondSet.contains r.key && (r.key != "265/26" || r.childUnder16)
def mandatory (r : Judgment) := repeatSet.contains r.key && r.afterQualifyingPriorConviction
def prosecutorHearing (r : Judgment) := r.firstOffense && firstSet.contains r.key
def defenseHearing (r : Judgment) (mitigating : Bool) :=
 r.firstOffense && secondSet.contains r.key && mitigating
def waiverOnMotion (r : Judgment) (motionReceived : Bool) :=
 r.firstOffense && secondSet.contains r.key && motionReceived
structure Hearing where
 afterConvictionBeforeSentence : Bool
 counselRight : Bool
 cannotAfford : Bool
 appointment : Bool
 mayTestifyCallCrossAndPresent : Bool
 judgeConsideredCircumstances : Bool
 clearConvincingFor : Bool
 clearConvincingNoReasons : Bool
def fairProcess (h : Hearing) :=
 h.afterConvictionBeforeSentence && h.counselRight && (!h.cannotAfford || h.appointment) &&
 h.mayTestifyCallCrossAndPresent && h.judgeConsideredCircumstances
inductive HearingResult where
 | unsupported | forSupervision | against | undetermined | inconsistent deriving DecidableEq
def hearingRead (h : Hearing) :=
 if !fairProcess h then HearingResult.unsupported else
 match h.clearConvincingFor,h.clearConvincingNoReasons with
 | true,true => .inconsistent
 | true,false => .forSupervision
 | false,true => .against
 | false,false => .undetermined

inductive Authority where | printed | paganScreen | cole deriving DecidableEq
inductive Effect where
 | noTrigger | discretionaryText | presumptiveText | mandatoryText | waiver
 | invalidFirstProcedure | missingAllegation | barredCPSL | unresolved
 deriving DecidableEq
def textOnly (j : Judgment) (waiver : Bool) :=
 if j.firstOffense && j.afterQualifyingPriorConviction then Effect.unresolved
 else if mandatory j then .mandatoryText
 else if presumptive j then
  if waiverOnMotion j waiver then .waiver else .presumptiveText
 else if discretionary j then .discretionaryText
 else if prosecutorHearing j || defenseHearing j true then .unresolved
 else .noTrigger
def evaluate (layer : Authority) (r : Judgment) (motion : Bool) : Effect :=
 let raw := textOnly r motion
 match layer with
 | .printed => raw
 | .paganScreen => match raw with
   | .mandatoryText => if r.priorChargedInIndictment then raw else .missingAllegation
   | .presumptiveText | .discretionaryText =>
      if r.firstOffense then .invalidFirstProcedure else .unresolved
   | _ => raw
 | .cole => match raw with
   | .noTrigger | .waiver => raw
   | _ => .barredCPSL
def positive : Effect → Bool
 | .mandatoryText | .discretionaryText | .presumptiveText => true
 | _ => false
inductive Scope where | familyRepresentation | supervisionScheme deriving DecidableEq
def topic (citation : String) : Option Scope :=
 if citation == "133C" then some .familyRepresentation
 else if citation == "133D" then some .supervisionScheme else none
def firstCite (harmonize : Bool) := if harmonize then "133D" else "133C"
def referenceMismatch (harmonize : Bool) := topic (firstCite harmonize) != topic "133D"
def sample : Judgment := ⟨"265/13B",false,false,true,true,false,false⟩
def listed : Judgment := {sample with key:="265/22"}
def previous : Judgment := {listed with firstOffense:=false,afterQualifyingPriorConviction:=true}
def hearing : Hearing := ⟨true,true,true,true,true,true,false,false⟩
theorem uncertainty : hearingRead hearing = .undetermined ∧
 hearingRead {hearing with clearConvincingNoReasons:=true} = .against ∧
 hearingRead {hearing with clearConvincingFor:=true} = .forSupervision := by decide
theorem appointments : hearingRead {hearing with appointment:=false} = .unsupported ∧
 hearingRead {hearing with clearConvincingFor:=true,clearConvincingNoReasons:=true} = .inconsistent :=
 by decide
theorem attemptedFirst : prosecutorHearing {sample with isAttempt274s6:=true} = true ∧
 discretionary {sample with isAttempt274s6:=true} = false ∧
 textOnly {sample with isAttempt274s6:=true} false = .unresolved := by decide
theorem abductionQualification :
 presumptive {listed with key:="265/26",childUnder16:=false} = false ∧
 mandatory {previous with key:="265/26",childUnder16:=false} = true := by decide
theorem firstMotion : textOnly listed true = .waiver ∧ textOnly listed false = .presumptiveText ∧
 defenseHearing listed false = false ∧ defenseHearing listed true = true := by decide
theorem oldPrior : textOnly previous true = .mandatoryText ∧
 evaluate .paganScreen previous true = .missingAllegation ∧
 evaluate .paganScreen {previous with priorChargedInIndictment:=true} true = .mandatoryText :=
 by decide
theorem sequence : evaluate .printed sample false = .discretionaryText ∧
 evaluate .paganScreen sample false = .invalidFirstProcedure ∧
 evaluate .cole sample false = .barredCPSL := by decide
theorem noCPSL (j : Judgment) (m : Bool) : positive (evaluate .cole j m) = false := by
 unfold evaluate
 cases textOnly j m <;> rfl
theorem preciseChange (j : Judgment) (m : Bool) :
 positive (evaluate .printed j m) ≠ positive (evaluate .cole j m) ↔ positive (textOnly j m) = true := by
 rw [noCPSL]
 change positive (textOnly j m) ≠ false ↔ _
 simp
theorem correctionInsufficient (h : Bool) :
 referenceMismatch h = !h ∧ positive (evaluate .cole sample false) = false := by
 cases h <;> decide
theorem noPrefixMatch : mandatory {previous with key:="265/13H½"} = false ∧
 mandatory {previous with key:="265/23A½"} = false ∧
 mandatory {previous with key:="265/23A"} = true := by decide

-- §133D is considered solely as an invalidated historical text.
def petitionTiming (yearsOn yearsSinceDenial : Nat) (deniedBefore : Bool) :=
 decide (15 ≤ yearsOn) && (!deniedBefore || decide (3 ≤ yearsSinceDenial))
def schedule (hearingDay checkDay noticeDay : Nat) :=
 decide (hearingDay ≤ 60 ∧ checkDay + 30 ≤ hearingDay ∧ noticeDay + 30 ≤ hearingDay)
def termination (votes total : Nat) (hearingValid proofNoOffense proofNoThreat
 proofNoPublicBenefit : Bool) :=
 decide (votes ≤ total ∧ total < 2 * votes) && hearingValid && proofNoOffense && proofNoThreat &&
 proofNoPublicBenefit
inductive Penalty where | d30 | d180 | year | unresolved | noCPSL deriving DecidableEq
def custody (applyCole exhausted criminal : Bool) (ordinal : Nat) :=
 if applyCole then Penalty.noCPSL
 else if !exhausted || criminal then .unresolved
 else match ordinal with
 | 0 => .unresolved
 | 1 => .d30
 | 2 => .d180
 | _ => .year
def mustVacateCPSL (imposedUnder45 imposedUnder178H : Bool) :=
 imposedUnder45 || imposedUnder178H
def doubleJeopardyScreen (completedThisCount newProbation aggregateIncrease : Bool) :=
 (completedThisCount && newProbation) || aggregateIncrease
theorem noNewConfinement (x y : Bool) (n : Nat) :
 custody true x y n = .noCPSL := rfl
theorem invalidatedLadder : custody false true false 1 = .d30 ∧
 custody false true false 2 = .d180 ∧ custody false true false 3 = .year ∧
 custody false true true 3 = .unresolved := by decide
theorem threshold15 : petitionTiming 14 4 true = false ∧ petitionTiming 15 2 true = false ∧
 petitionTiming 15 3 true = true := by decide
theorem notice : schedule 60 30 30 = true ∧ schedule 60 30 31 = false ∧
 schedule 61 20 20 = false := by decide
theorem vote : termination 3 6 true true true true = false ∧
 termination 4 6 true true true true = true ∧ termination 4 6 true true true false = false := by decide
theorem vacatur : mustVacateCPSL true false = true ∧ mustVacateCPSL false true = true ∧
 doubleJeopardyScreen true true false = true ∧ doubleJeopardyScreen false true true = true :=
 by decide

#print axioms MA.Supervision.uncertainty
#print axioms MA.Supervision.appointments
#print axioms MA.Supervision.attemptedFirst
#print axioms MA.Supervision.abductionQualification
#print axioms MA.Supervision.firstMotion
#print axioms MA.Supervision.oldPrior
#print axioms MA.Supervision.sequence
#print axioms MA.Supervision.noCPSL
#print axioms MA.Supervision.preciseChange
#print axioms MA.Supervision.correctionInsufficient
#print axioms MA.Supervision.noPrefixMatch
#print axioms MA.Supervision.noNewConfinement
#print axioms MA.Supervision.invalidatedLadder
#print axioms MA.Supervision.threshold15
#print axioms MA.Supervision.notice
#print axioms MA.Supervision.vote
#print axioms MA.Supervision.vacatur
end MA.Supervision
