import Supervision
import Contact
namespace MA.Registry
open MA.Contact MA.Supervision
inductive Act where | failedRegister | failedVerify | failedNotice | providedFalse | other
 deriving DecidableEq
structure Facts where
 duty : Bool
 act : Act
 knowingly : Bool
def violation (f : Facts) := f.duty && f.act != .other && f.knowingly
def venue (f : Facts) (conductInCounty : Bool) := violation f && conductInCounty
-- c.6 §178H(a)(1): compare separate-venue and shared lower-bound readings.
def custodyChoices (later sharedLower : Bool) : List Band :=
 if later then [⟨.state,60,none,false⟩]
 else [⟨.house,6,some 30,false⟩,⟨.state,(if sharedLower then 6 else 0),some 60,false⟩]
def baseScreen (later sharedLower : Bool) (detention : Option (Venue × Term))
 (fine : Option Nat) :=
 let finePass := fine.all fun d => !later && decide (0 < d ∧ d ≤ 1000)
 let custodyPass := detention.all fun p => offered (custodyChoices later sharedLower) p.1 p.2
 (detention.isSome || fine.isSome) && finePass && custodyPass
def listedKeys := ["13B","13B½","13B¾","13F","22A","22B","22C","23","23A","23B","24B","26"]
inductive Role where | underlying | conspiracy | accessory | unlisted deriving DecidableEq
def listedPredicate (key : String) (role : Role) (foreignLike adjudicatedOrConvicted : Bool) :=
 adjudicatedOrConvicted && ((listedKeys.contains key && role != .unlisted) || foreignLike)
def clauses (later predicate : Bool) (level : Nat) :=
 let risk := level == 2 || level == 3
 (!later && predicate, later && risk, risk)
def additional (later predicate : Bool) (level : Nat) :=
 let flags := clauses later predicate level
 flags.1 || flags.2.1 || flags.2.2
def operative (postCole later predicate : Bool) (level : Nat) :=
 additional later predicate level && !postCole
def outcome (f : Facts) (later predicate : Bool) (level : Nat) (postCole : Bool)
 (term : Option (Venue × Term)) (fine : Option Nat) :=
 (violation f && baseScreen later false term fine,
 violation f && operative postCole later predicate level)
def demo : Facts := ⟨true,.failedVerify,true⟩
theorem knowledge : violation {demo with knowingly:=false} = false ∧
 violation {demo with duty:=false} = false ∧ venue demo false = false := by decide
theorem coverage : violation {demo with act:=.providedFalse} = true ∧
 violation {demo with act:=.failedNotice} = true ∧ venue demo true = true := by decide
theorem firstFine : baseScreen false false none (some 1000) = true ∧
 baseScreen false false (some (.house,.months 6)) (some 1001) = false ∧
 baseScreen false false (some (.house,.months 5)) none = false := by decide
theorem repeated : baseScreen true false none (some 100) = false ∧
 baseScreen true false (some (.state,.months 59)) none = false ∧
 baseScreen true false (some (.state,.months 60)) none = true := by decide
theorem readingDelta (n : Nat) :
 offered (custodyChoices false true) .state (.months n) ≠
 offered (custodyChoices false false) .state (.months n) ↔ 0 < n ∧ n < 6 := by
 simp [offered,custodyChoices,allows]
 grind
theorem clauseThree (later predicate : Bool) (level : Nat) :
 additional later predicate level = true ↔
 (later = false ∧ predicate = true) ∨ level = 2 ∨ level = 3 := by
 simp [additional,clauses]
 grind
theorem noStacking : clauses true false 2 = (false,true,true) ∧
 clauses false true 3 = (true,false,true) ∧ clauses false false 2 = (false,false,true) := by decide
theorem differentLists : listedPredicate "13H" .underlying false true = false ∧
 priorQualifies history = true ∧ listedPredicate "23A" .accessory false true = true := by decide
theorem baseIndependent (f : Facts) (later pred : Bool) (level : Nat)
 (term : Option (Venue × Term)) (fine : Option Nat) :
 outcome f later pred level true term fine =
 ((outcome f later pred level false term fine).1,false) := by simp [outcome,operative]
theorem survives : outcome demo false false 2 false none (some 500) = (true,true) ∧
 outcome demo false false 2 true none (some 500) = (true,false) := by decide

#print axioms MA.Registry.knowledge
#print axioms MA.Registry.coverage
#print axioms MA.Registry.firstFine
#print axioms MA.Registry.repeated
#print axioms MA.Registry.readingDelta
#print axioms MA.Registry.clauseThree
#print axioms MA.Registry.noStacking
#print axioms MA.Registry.differentLists
#print axioms MA.Registry.baseIndependent
#print axioms MA.Registry.survives
end MA.Registry
