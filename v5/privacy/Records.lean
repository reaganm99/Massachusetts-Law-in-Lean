import Std
namespace MA.Privacy

-- Closed-world checks on classified facts. A record item denotes one portion.
inductive Medium where
  | policeReport | officerVictimCommunication | policeOther
  | judicialAffidavit | judicialOther | unrelated
  deriving DecidableEq, BEq, Repr

structure Item where
  medium : Medium
  section265 : String
  arrestInvestigationComplaint : Bool
  relevantVictimName : Bool
  judicialConsentAtProperCourt : Bool
  sexualAssaultRapeOrAttempt : Bool
  abuse : Bool
  familyOrHousehold209A : Bool

def listed : List String := ["13B","13B1/2","13B3/4","22","22A","22B","22C",
  "23","23A","23B","24","24B","50"]

def nonpublicPortion (r : Item) := r.medium != .unrelated &&
  r.arrestInvestigationComplaint && r.relevantVictimName && listed.contains r.section265

def withhold24C (r : Item) := nonpublicPortion r && !r.judicialConsentAtProperCourt

def coveredMatter (r : Item) := r.sexualAssaultRapeOrAttempt ||
  (r.abuse && r.familyOrHousehold209A)

def report97D (r : Item) := r.medium == .policeReport && coveredMatter r
def communication97D (r : Item) :=
  r.medium == .officerVictimCommunication && coveredMatter r
def protected97D (r : Item) := report97D r || communication97D r
-- Only these two named bars. No positive right to release is returned.
def bars (r : Item) := withhold24C r || protected97D r

def sample : Item := ⟨.policeReport,"22",true,true,false,true,false,false⟩

theorem listedCount : listed.length = 13 ∧ listed.Nodup := by decide
theorem excludedNewerNumbers : listed.contains "22D" = false ∧
    listed.contains "23A1/2" = false ∧ listed.contains "50" = true := by decide
theorem consentNotReclassification (r : Item) :
    nonpublicPortion {r with judicialConsentAtProperCourt := true} = nonpublicPortion r ∧
    withhold24C {r with judicialConsentAtProperCourt := true} = false := by
  simp [withhold24C,nonpublicPortion]
theorem aloneInsufficient : withhold24C {sample with judicialConsentAtProperCourt := true} = false ∧
    bars {sample with judicialConsentAtProperCourt := true} = true := by decide
theorem redactAndCompare :
    bars {sample with relevantVictimName := false} = true ∧
    bars {sample with medium := .judicialAffidavit, relevantVictimName := false} = false ∧
    bars {sample with medium := .judicialAffidavit} = true := by decide
theorem prescott (r : Item) : protected97D {r with medium := .judicialAffidavit} = false ∧
    protected97D {r with medium := .judicialOther} = false := by
  exact ⟨rfl,rfl⟩
theorem moreThanNamed : bars {sample with section265 := "23A1/2"} = true ∧
    withhold24C {sample with section265 := "23A1/2"} = false := by decide
theorem otherDirection : withhold24C {sample with section265 := "50", sexualAssaultRapeOrAttempt := false} = true ∧
    protected97D {sample with section265 := "50", sexualAssaultRapeOrAttempt := false} = false := by decide
theorem noName (r : Item) :
    bars {r with relevantVictimName := false} = protected97D r := by
  simp [bars,withhold24C,nonpublicPortion,protected97D,report97D,communication97D,coveredMatter]
theorem householdConjunction :
    let x := {sample with sexualAssaultRapeOrAttempt := false, abuse := true}
    protected97D x = false ∧ protected97D {x with familyOrHousehold209A := true} = true := by decide
theorem noQualifyingFile :
    withhold24C {sample with arrestInvestigationComplaint := false} = false ∧
    withhold24C {sample with medium := .unrelated} = false := by decide

#print axioms MA.Privacy.listedCount
#print axioms MA.Privacy.excludedNewerNumbers
#print axioms MA.Privacy.consentNotReclassification
#print axioms MA.Privacy.aloneInsufficient
#print axioms MA.Privacy.redactAndCompare
#print axioms MA.Privacy.prescott
#print axioms MA.Privacy.moreThanNamed
#print axioms MA.Privacy.otherDirection
#print axioms MA.Privacy.noName
#print axioms MA.Privacy.householdConjunction
#print axioms MA.Privacy.noQualifyingFile
end MA.Privacy
