import Duty
namespace MA.Support

structure Acknowledgment where
 jointWritten : Bool := true
 notarized : Bool := true
 filedWithRegistrarOrCourt : Bool := true
 daysSinceSigning : Nat := 0
 relatedProceedingBeforeExpiryWithoutRescission : Bool := false
 timelyDPHNotarized : Bool := false
 timelyPetitionInChildCountyWithNotice : Bool := false
 deriving Repr

def valid (a : Acknowledgment) := a.jointWritten && a.notarized && a.filedWithRegistrarOrCourt
def disputed (a : Acknowledgment) := a.timelyDPHNotarized || a.timelyPetitionInChildCountyWithNotice
def equivalent (a : Acknowledgment) : Option Bool :=
 if !valid a then some false
 else if disputed a then none
 else some (decide (a.daysSinceSigning > 60) || a.relatedProceedingBeforeExpiryWithoutRescission)

inductive Gate where | stayAndFile209C | conclusive | openQuestion deriving DecidableEq
def gate (adjudicated otherConclusive : Bool) (a : Acknowledgment) : Gate :=
 if adjudicated || otherConclusive then .conclusive
 else match equivalent a with
 | some true => .conclusive
 | some false => if valid a then .openQuestion else .stayAndFile209C
 | none => .openQuestion

def ground (withinOneYear fraud duress materialError : Bool) :=
 withinOneYear && (fraud || duress || materialError)
def suspensionPossible (pending courtOrder goodCause : Bool) := pending && courtOrder && goodCause
def notifyIVD (publicAid agencyJoined services : Bool) := (publicAid && !agencyJoined) || services
def mayDismiss (married legitimacy childInterest : Bool) := (married && legitimacy) || childInterest
def furtherBar (certifiedBestInterest : Bool) := certifiedBestInterest
def primaFacie7 (desertionProved neglectOrRefusalProved : Bool) :=
 desertionProved || neglectOrRefusalProved
def canApply18 (pending forfeitedOrRecovered courtDirection : Bool) :=
 pending && forfeitedOrRecovered && courtDirection
def agreementArrears18A (reasonable failed covered publicOfficial writtenWarning : Bool) :=
 reasonable && failed && covered && (!publicOfficial || writtenWarning)

theorem earlyEffect : equivalent {daysSinceSigning := 4, relatedProceedingBeforeExpiryWithoutRescission := true} = some true := by decide
theorem notAssumed : gate false false {daysSinceSigning := 60} = .openQuestion := by decide
theorem unchallenged : gate false false {daysSinceSigning := 61} = .conclusive := by decide
theorem stay : gate false false {jointWritten := false} = .stayAndFile209C := by decide
theorem pendingRescission : gate false false {daysSinceSigning := 61,timelyPetitionInChildCountyWithNotice := true} = .openQuestion := by decide
theorem independent (a : Acknowledgment) : gate true false a = .conclusive := rfl
theorem challenge : ground true false true false ∧ ¬ ground false true true true := by decide
theorem suspension : ¬ suspensionPossible true true false := by decide
theorem service : notifyIVD false true true ∧ ¬ notifyIVD true true false := by decide
theorem dismissalDistinct : mayDismiss true true false ∧ ¬ furtherBar false := by decide
theorem evidence : primaFacie7 false true ∧ ¬ route 2163 {isolated with deliberate := false} := by decide
theorem forfeiture : ¬ canApply18 true false true := by decide
theorem warning : agreementArrears18A true true true false false ∧ ¬ agreementArrears18A true true true true false := by decide

structure Elder where
 pastBirthday : Bool := true
 sufficient : Bool := true
 unreasonableOmission : Bool := true
 parentResident : Bool := true
 misfortune : Bool := true
 noFault : Bool := true
 destitute : Bool := true
 unableDueToAgeInfirmityIllness : Bool := true
 owedChildSupport : Bool := false
 receivedReasonableSupport : Bool := false
 children : Nat := 1
 contributed : Bool := false

def exception20 (x : Elder) :=
 (x.owedChildSupport && !x.receivedReasonableSupport) || (decide (2 ≤ x.children) && x.contributed)
def offense20 (x : Elder) :=
 x.pastBirthday && x.sufficient && x.unreasonableOmission && x.parentResident && x.misfortune &&
 x.noFault && x.destitute && x.unableDueToAgeInfirmityIllness && !exception20 x
def offense23 (isParent needy disabled unreasonableOmission : Bool) :=
 isParent && needy && disabled && unreasonableOmission
def venue21 (coversParent coversDefendant : Bool) := coversParent || coversDefendant
def complainant (parent child welfare : Bool) := parent || child || welfare
def trigger22 (beforeTrial consent guiltyOrNolo convicted : Bool) :=
 (beforeTrial && consent) || guiltyOrNolo || convicted

theorem defense (x : Elder) (h : exception20 x = true) : offense20 x = false := by simp [offense20,h]
theorem minorityDuty : offense20 {} ∧ ¬ offense20 {owedChildSupport := true} := by decide
theorem siblings : ¬ offense20 {children := 2,contributed := true} := by decide
theorem hardship : ¬ offense20 {noFault := false} ∧ ¬ offense20 {sufficient := false} := by decide
theorem notMinorTest : offense23 true true true true ∧ ¬ offense23 true false true true := by decide
theorem parentForum : venue21 true false ∧ complainant false true false := by decide
theorem timing : ¬ trigger22 true false false false ∧ trigger22 false false true false := by decide

#print axioms MA.Support.earlyEffect
#print axioms MA.Support.notAssumed
#print axioms MA.Support.unchallenged
#print axioms MA.Support.stay
#print axioms MA.Support.pendingRescission
#print axioms MA.Support.independent
#print axioms MA.Support.challenge
#print axioms MA.Support.suspension
#print axioms MA.Support.service
#print axioms MA.Support.dismissalDistinct
#print axioms MA.Support.evidence
#print axioms MA.Support.forfeiture
#print axioms MA.Support.warning
#print axioms MA.Support.defense
#print axioms MA.Support.minorityDuty
#print axioms MA.Support.siblings
#print axioms MA.Support.hardship
#print axioms MA.Support.notMinorTest
#print axioms MA.Support.parentForum
#print axioms MA.Support.timing
end MA.Support
