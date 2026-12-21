import Requests
import Publication
import Household
namespace MA.Privacy

-- Conduct flags describe the same item and request. No inference of mens rea.
structure Decision where
  policeCustodian : Bool
  madePublic : Bool
  refusedQualifiedRequest : Bool
  otherAuthorityOrConflict : Option Bool
  independentCulpabilityConfirmed : Option Bool

def mismatch (v : Reading) (r : Item) (q : Request) (d : Decision) :=
  d.policeCustodian && ((protected97D r && d.madePublic) ||
    (d.refusedQualifiedRequest && respond v r q == .mustAllowReport))

def possible140 (v : Reading) (r : Item) (q : Request) (d : Decision) : Option Bool :=
  if !mismatch v r q d then some false
  else match d.otherAuthorityOrConflict with
    | some false => d.independentCulpabilityConfirmed
    | _ => none

def refused : Decision := ⟨true,false,true,some false,some true⟩
def releasePublic : Decision := ⟨true,true,false,some false,some true⟩

theorem refusalScope :
    possible140 .onlySecond sample q1 refused = some true ∧
    possible140 .bothGroups sample q1 refused = some false := by decide
theorem noAutomaticPenalty :
    possible140 .onlySecond sample q1 {refused with otherAuthorityOrConflict := some true} = none ∧
    possible140 .onlySecond sample q1 {refused with independentCulpabilityConfirmed := none} =
      none := by decide
theorem mayNotShall :
    possible140 .onlySecond msg {q1 with dutyNecessary := true} refused = some false ∧
    possible140 .onlySecond msg {q1 with dutyNecessary := true} releasePublic = some true := by decide
theorem noCourtSubstitution :
    possible140 .bothGroups {sample with medium := .judicialAffidavit} q1 releasePublic =
      some false ∧
    possible140 .bothGroups {sample with relevantVictimName := false} q1 releasePublic =
      some true := by decide
theorem requiredInputs (r : Item) (q : Request) (v : Reading) (d : Decision)
    (h : possible140 v r q d = some true) :
    d.policeCustodian = true ∧ d.otherAuthorityOrConflict = some false ∧
    d.independentCulpabilityConfirmed = some true := by
  unfold possible140 at h
  split at h
  · contradiction
  · split at h
    · simp only [mismatch,Bool.not_eq_true] at *
      grind
    · contradiction
theorem exposure140 :
    possible140 .bothGroups sample q1 releasePublic = some true ∧
    options97D true 1000 12 ∧ ¬ options97D true 1000 13 := by
  unfold options97D
  decide

#print axioms MA.Privacy.refusalScope
#print axioms MA.Privacy.noAutomaticPenalty
#print axioms MA.Privacy.mayNotShall
#print axioms MA.Privacy.noCourtSubstitution
#print axioms MA.Privacy.requiredInputs
#print axioms MA.Privacy.exposure140
end MA.Privacy
