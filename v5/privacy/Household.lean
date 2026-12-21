import Records
namespace MA.Privacy

structure Family where
  nowOrOnceMarried : Bool
  nowOrOnceSameHousehold : Bool
  nowOrOnceBloodOrMarriage : Bool
  childInCommon : Bool
  substantiveDatingOrEngagement : Option Bool

def family (r : Family) : Option Bool :=
  if r.nowOrOnceMarried || r.nowOrOnceSameHousehold ||
     r.nowOrOnceBloodOrMarriage || r.childInCommon then some true
  else r.substantiveDatingOrEngagement

structure Acts where
  actualOrAttemptedPhysicalHarm : Bool
  fearImminentSeriousPhysicalHarm : Bool
  involuntarySexByForceThreatDuress : Bool
  pattern : Bool
  singleAct : Bool
  harmChildRelativeOrAttempt : Bool
  abuseConnectedAnimalOrAttempt : Bool
  publishExplicitImagesOrAttempt : Bool
  intendedStatutoryControl : Bool
  causesReasonablePhysicalFear : Bool
  causesReducedSafetyOrAutonomy : Bool

def coercion (a : Acts) := a.intendedStatutoryControl &&
  (a.causesReasonablePhysicalFear || a.causesReducedSafetyOrAutonomy) &&
  (a.pattern || (a.singleAct &&
    (a.harmChildRelativeOrAttempt || a.abuseConnectedAnimalOrAttempt ||
      a.publishExplicitImagesOrAttempt)))

def abuseAct (a : Acts) := a.actualOrAttemptedPhysicalHarm ||
  a.fearImminentSeriousPhysicalHarm || a.involuntarySexByForceThreatDuress || coercion a

-- Police report only. An undetermined relationship matters iff neither
-- the independent subject matter nor the absence of abuse settles the result.
def confidentialReport (sex : Bool) (r : Family) (a : Acts) : Option Bool :=
  if sex then some true else if abuseAct a then family r else some false

def rel : Family := ⟨false,false,false,false,none⟩
def one : Acts := ⟨false,false,false,false,true,false,false,false,true,false,true⟩

theorem bridge (r : Family) (a : Acts) (sex fam : Bool) (h : family r = some fam) :
    confidentialReport sex r a = some (report97D {sample with sexualAssaultRapeOrAttempt := sex, abuse := abuseAct a, familyOrHousehold209A := fam}) := by
  change confidentialReport sex r a = some (sex || (abuseAct a && fam))
  unfold confidentialReport
  rw [h]
  cases sex <;> cases abuseAct a <;> rfl
theorem patternNotClosedList :
    coercion one = false ∧ coercion {one with pattern := true,singleAct := false} = true := by decide
theorem closedSingleAct :
    coercion {one with harmChildRelativeOrAttempt := true} = true ∧
    coercion {one with abuseConnectedAnimalOrAttempt := true} = true ∧
    coercion {one with publishExplicitImagesOrAttempt := true} = true := by decide
theorem intentEffect (a : Acts) (h : coercion a = true) :
    a.intendedStatutoryControl = true ∧
      (a.causesReasonablePhysicalFear = true ∨ a.causesReducedSafetyOrAutonomy = true) := by
  simp only [coercion,Bool.and_eq_true,Bool.or_eq_true] at h
  exact h.1
theorem uncertainty :
    let a := {one with actualOrAttemptedPhysicalHarm := true}
    confidentialReport false rel a = none ∧
    confidentialReport true rel a = some true ∧
    confidentialReport false rel one = some false := by decide
theorem childWithoutMarriage :
    confidentialReport false {rel with childInCommon := true}
      {one with abuseConnectedAnimalOrAttempt := true} = some true := by decide
theorem relationshipPath :
    let a := {one with fearImminentSeriousPhysicalHarm := true}
    confidentialReport false {rel with substantiveDatingOrEngagement := some true} a = some true ∧
    confidentialReport false {rel with substantiveDatingOrEngagement := some false} a = some false := by decide
theorem previousHousehold :
    confidentialReport false {rel with nowOrOnceSameHousehold := true}
      {one with involuntarySexByForceThreatDuress := true} = some true := by decide

#print axioms MA.Privacy.bridge
#print axioms MA.Privacy.patternNotClosedList
#print axioms MA.Privacy.closedSingleAct
#print axioms MA.Privacy.intentEffect
#print axioms MA.Privacy.uncertainty
#print axioms MA.Privacy.childWithoutMarriage
#print axioms MA.Privacy.relationshipPath
#print axioms MA.Privacy.previousHousehold
end MA.Privacy
