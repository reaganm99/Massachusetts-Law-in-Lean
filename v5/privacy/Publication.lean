import Records
namespace MA.Privacy

inductive Conduct where
  | publishes | disseminates | otherwiseDiscloses | other
  deriving BEq,DecidableEq

structure Speech where
  action : Conduct
  identifiedAllegedVictimName : Bool
  offense : String
  exceptionUnderSection : Option Bool
  newspaperPublication : Bool
  lawfullyObtained : Bool
  truthful : Bool
  publicSignificance : Bool
  narrowTailoringToHighestInterest : Option Bool

inductive Review where
  | outsideText | exceptionUnknown | excepted | constitutionalBar
  | justificationUnknown | necessaryTestOnly | otherReview
  deriving DecidableEq,BEq

def raw (s : Speech) := s.action != .other && s.identifiedAllegedVictimName &&
  listed.contains s.offense
def protectedSetting (s : Speech) := s.action == .publishes &&
  s.newspaperPublication && s.lawfullyObtained && s.truthful && s.publicSignificance

-- No path returns an automatic conviction. Absence of this bar does not suffice.
def review (s : Speech) : Review :=
  if !raw s then .outsideText
  else match s.exceptionUnderSection with
  | none => .exceptionUnknown
  | some true => .excepted
  | some false =>
    if !protectedSetting s then .otherReview
    else match s.narrowTailoringToHighestInterest with
    | some false => .constitutionalBar
    | none => .justificationUnknown
    | some true => .necessaryTestOnly

def hypothetical : Speech :=
  ⟨.publishes,true,"22",some false,true,true,true,true,some false⟩

theorem speechFork : raw hypothetical = true ∧ review hypothetical = .constitutionalBar := by decide
theorem truthAlone :
    review {hypothetical with lawfullyObtained := false} = .otherReview ∧
    review {hypothetical with publicSignificance := false} = .otherReview ∧
    review {hypothetical with newspaperPublication := false} = .otherReview := by decide
theorem unresolved :
    review {hypothetical with exceptionUnderSection := none} = .exceptionUnknown ∧
    review {hypothetical with exceptionUnderSection := some true} = .excepted ∧
    review {hypothetical with narrowTailoringToHighestInterest := none} = .justificationUnknown ∧
    review {hypothetical with narrowTailoringToHighestInterest := some true} = .necessaryTestOnly := by decide
theorem neitherInspectionNorTruthRequiredByRaw :
    raw {hypothetical with truthful := false, action := .otherwiseDiscloses} = true ∧
    review {hypothetical with action := .disseminates} = .otherReview ∧
    review {hypothetical with action := .other} = .outsideText := by decide
theorem blocker (s : Speech) (a : raw s = true) (b : protectedSetting s = true)
    (c : s.exceptionUnderSection = some false)
    (d : s.narrowTailoringToHighestInterest = some false) :
    review s = .constitutionalBar := by simp [review,a,b,c,d]
theorem allegedNameRequired (s : Speech) (h : s.identifiedAllegedVictimName = false) :
    review s = .outsideText := by simp [review,raw,h]

-- Positive whole-dollar / whole-month statutory options, given separate findings.
def fine24C (violation : Bool) (fine months : Nat) : Prop :=
  violation = true ∧ 2500 ≤ fine ∧ fine ≤ 10000 ∧ months = 0
def options97D (violation : Bool) (fine months : Nat) : Prop :=
  violation = true ∧ (0 < fine ∨ 0 < months) ∧ fine ≤ 1000 ∧ months ≤ 12
theorem disjointOptions (a b : Bool) (f m : Nat) :
    ¬ (fine24C a f m ∧ options97D b f m) := by
  unfold fine24C options97D
  omega
theorem endpoints : fine24C true 2500 0 ∧ fine24C true 10000 0 ∧
    ¬ fine24C true 2499 0 ∧ ¬ fine24C true 10001 0 ∧ ¬ fine24C true 2500 1 := by
  unfold fine24C
  decide
theorem permittedCombination : options97D true 1000 12 ∧ options97D true 0 12 ∧
    options97D true 1000 0 ∧ ¬ options97D true 0 0 ∧ ¬ options97D true 0 13 ∧
    ¬ options97D true 1001 0 := by
  unfold options97D
  decide
theorem conditionalOnly (f m : Nat) :
    ¬ fine24C false f m ∧ ¬ options97D false f m := by simp [fine24C,options97D]

#print axioms MA.Privacy.speechFork
#print axioms MA.Privacy.truthAlone
#print axioms MA.Privacy.unresolved
#print axioms MA.Privacy.neitherInspectionNorTruthRequiredByRaw
#print axioms MA.Privacy.blocker
#print axioms MA.Privacy.allegedNameRequired
#print axioms MA.Privacy.disjointOptions
#print axioms MA.Privacy.endpoints
#print axioms MA.Privacy.permittedCombination
#print axioms MA.Privacy.conditionalOnly
end MA.Privacy
