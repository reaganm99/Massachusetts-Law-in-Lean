import Std
/- MGL c.274. Typed inputs concern a specific criminal objective, governing version,
   actor and event. Monetary limits in USD, terms in whole months. -/
namespace MA274
abbrev Tri := Option Bool
def both : Tri → Tri → Tri
 | some false, _ | _, some false => some false
 | some true, some true => some true
 | _, _ => none
def either : Tri → Tri → Tri
 | some true, _ | _, some true => some true
 | some false, some false => some false
 | _, _ => none
def neg (a : Tri) := a.map Bool.not
infixr:56 " ⋏ " => both
infixr:52 " ⋎ " => either
-- A complete maximum classification for this branch, not the sentence imposed.
-- 'death' only represents a textual condition, not an operative death penalty.
inductive Target where
 | noncrime | localOrFine | state (maxMonths : Nat) | life | death | unknown
 deriving DecidableEq, Repr
def crime : Target → Tri
 | .unknown => none | .noncrime => some false | _ => some true
def felony : Target → Tri
 | .unknown => none | .noncrime | .localOrFine => some false | _ => some true
def stateAvailable : Target → Tri
 | .death => none
 | t => felony t
inductive Local where | jail | eitherLocal deriving DecidableEq, Repr
-- A local alternative stands for jail only or jail/house of correction.
-- fine = unlisted means no fine in this particular provision. unspecified
-- means a fine is listed without an explicit numerical maximum here.
inductive Fine where | unlisted | unspecified | usd (maximum : Nat) deriving DecidableEq, Repr
structure Menu where
  stateMonths : Option Nat
  localTerm : Option (Local × Nat)
  fine : Fine
  mayCombine : Bool
  deriving DecidableEq, Repr
inductive Clause where | first | second | third | fourth deriving DecidableEq, Repr
def attemptMenu : Clause → Menu
 | .first => ⟨some 120,none,.unlisted,false⟩
 | .second => ⟨some 60,some (.eitherLocal,30),.unlisted,false⟩
 | .third => ⟨none,some (.eitherLocal,12),.usd 300,false⟩
 | .fourth => ⟨none,some (.eitherLocal,30),.unspecified,true⟩
def sharedMenu (venue : Local) : Clause → Menu
 | .first => ⟨some 240,some (venue,30),.usd 10000,true⟩
 | .second => ⟨some 120,some (venue,30),.usd 10000,true⟩
 | .third => ⟨some 60,some (venue,30),.usd 5000,true⟩
 | .fourth => ⟨none,some (venue,30),.usd 2000,true⟩
def conspiracyMenu := sharedMenu .jail
def solicitationMenu := sharedMenu .eitherLocal
inductive Result where
 | pending | outside | special | separateReview
 | general (c : Clause) (menu : Menu)
 | multiple (choices : List (Clause × Menu))
 deriving DecidableEq, Repr
-- A special provision displaces the general penalty, not the evidence test.
def govern (elements special : Tri) (ordinary : Result) :=
  match elements,special with
  | some false,_ => Result.outside
  | some true,some true => .special
  | some true,some false => ordinary
  | _,_ => .pending

-- §6. Failure is not an affirmative essential element (LaBrie).
structure Attempt where
  specificIntent : Tri := none
  overtAct : Tri := none
  reasonablyClose : Tri := none
  failedInterruptedPrevented : Tri := none
def Attempt.elements (a : Attempt) := a.specificIntent ⋏ a.overtAct ⋏ a.reasonablyClose
def Attempt.naive (a : Attempt) := a.elements ⋏ a.failedInterruptedPrevented
-- Highest statutory maximum convention for alternative local/state punishments.
-- The separate function below exposes the overlap under a disjunctive reading.
def generalAttempt (t : Target) (larceny30 : Tri) : Result :=
  let out := fun c => Result.general c (attemptMenu c)
  match t,larceny30 with
  | .noncrime,_ => .outside
  | .death,some false => out .first
  | .death,_ => .separateReview
  | _,some true => out .fourth
  | .life,some false => out .second
  | .state n,some false => if 60 ≤ n then out .second else out .third
  | .localOrFine,some false => out .third
  | _,_ => .pending
def attempt (a : Attempt) (t : Target) (larceny30 special : Tri) :=
  govern (a.elements ⋏ crime t) special (generalAttempt t larceny30)
def attemptFiniteLiteral (n : Nat) (alsoLocalOrFine : Bool) : List Clause :=
  (if 60 ≤ n then [.second] else []) ++
    (if n < 60 ∨ alsoLocalOrFine = true then [.third] else [])

-- §7. An agreement is needed, no step toward completion is required.
-- Purpose and means are independently characterized. Unlawful conduct
-- need not automatically have an established criminal penalty here.
structure Agreement where
  atLeastTwoAgreed : Tri := none
  unlawfulObjectiveOrMeans : Tri := none
  knowinglyJoined : Tri := none
  intendsToHelp : Tri := none
def Agreement.elements (a : Agreement) :=
  a.atLeastTwoAgreed ⋏ a.unlawfulObjectiveOrMeans ⋏ a.knowinglyJoined ⋏ a.intendsToHelp
def predicate7 (c : Clause) : Target → Tri
 | .unknown => none
 | .life | .death => some (decide (c = .first))
 | .state n => some (if n > 120 then decide (c = .second) else decide (c = .third))
 | .localOrFine => some (decide (c = .fourth))
 | .noncrime => some false
def exists7 (xs : List Target) (c : Clause) :=
  xs.foldr (fun t rest => predicate7 c t ⋎ rest) (some false)
def firstTrue (xs : List Target) : List Clause → Result
 | [] => .separateReview
 | c :: cs => match exists7 xs c with
   | some true => .general c (conspiracyMenu c)
   | some false => firstTrue xs cs
   | none => .pending
def tier7 (purpose : Target) (means : List Target) :=
  firstTrue (purpose :: means) [.first,.second,.third,.fourth]
def conspiracy (a : Agreement) (purpose : Target) (means : List Target) (special : Tri) :=
  govern a.elements special (tier7 purpose means)
-- Chapter 94C §40. Check a proposed component against the corresponding
-- supplied ceiling of the objective. No ceiling inferred from the absence of data.
def cap94C (designated : Tri) (maximum proposed : Option Nat) : Tri :=
  if designated = some true then do
    let m ← maximum
    let p ← proposed
    return decide (p ≤ m)
  else none

-- §8. Distinguish the two inclusive finite thresholds. There is no explicit
-- "if preceding clauses do not apply" in these sentences, unlike §7.
structure Solicitation where
  solicitedCounselledAdvisedOrEnticedAnother : Tri := none
  intendedActualCommission : Tri := none
  intendedActualProcurement : Tri := none
def Solicitation.elements (s : Solicitation) (t : Target) :=
  s.solicitedCounselledAdvisedOrEnticedAnother ⋏
  (s.intendedActualCommission ⋎ s.intendedActualProcurement) ⋏ stateAvailable t
def finiteText (n : Nat) : List Clause :=
  (if 120 ≤ n then [.second] else []) ++ (if 60 ≤ n then [.third] else [.fourth])
def finiteCatalog (n : Nat) : List Clause :=
  (if 120 < n then [.second] else []) ++ (if 60 < n then [.third] else []) ++
  (if n < 60 then [.fourth] else [])
def choose8 : List Clause → Result
 | [] => .separateReview
 | [c] => .general c (solicitationMenu c)
 | cs => .multiple (cs.map fun c => (c,solicitationMenu c))
def tier8 : Target → Result
 | .unknown | .death => .pending
 | .life => choose8 [.first]
 | .state n => choose8 (finiteText n)
 | _ => .outside
def solicitation (s : Solicitation) (t : Target) (special : Tri) :=
  govern (s.elements t) special (tier8 t)
def tried : Attempt := ⟨some true,some true,some true,none⟩
def agreed : Agreement := ⟨some true,some true,some true,some true⟩
def sought : Solicitation := ⟨some true,some false,some true⟩

theorem physicalStep :
    ({ tried with overtAct := some false } : Attempt).elements = some false ∧
    ({ tried with reasonablyClose := some false } : Attempt).elements = some false := by decide
theorem failureNotElement (a : Attempt) (h : a.elements = some true) :
    a.naive ≠ a.elements ↔ a.failedInterruptedPrevented ≠ some true := by
  simp only [Attempt.naive,h]
  cases a.failedInterruptedPrevented with
  | none => decide
  | some b => cases b <;> decide
theorem unknownCompletion : tried.naive = none ∧ tried.elements = some true := by decide
theorem completedCounterexample :
    let a := { tried with failedInterruptedPrevented := some false }
    a.naive = some false ∧ a.elements = some true := by decide
theorem attemptThreshold :
    generalAttempt (.state 59) (some false) = .general .third (attemptMenu .third) ∧
    generalAttempt (.state 60) (some false) = .general .second (attemptMenu .second) := by decide
theorem attemptAlternativeOverlap (n : Nat) :
    attemptFiniteLiteral n true = [.second,.third] ↔ 60 ≤ n := by
  by_cases h : 60 ≤ n <;> simp [attemptFiniteLiteral,h]
theorem larcenyOverrides :
    generalAttempt (.state 60) (some true) = .general .fourth (attemptMenu .fourth) ∧
    generalAttempt (.state 60) none = .pending := by decide
theorem specialBars (r : Result) : govern (some true) (some true) r = .special := rfl
theorem noApprovalByDefault (r : Result) : govern (some true) none r = .pending := rfl
theorem mereKnowledge :
    ({ agreed with knowinglyJoined := some false } : Agreement).elements = some false ∧
    ({ agreed with intendsToHelp := some false } : Agreement).elements = some false := by decide
theorem noOvertActNeeded :
    conspiracy agreed .noncrime [.localOrFine] (some false) = .general .fourth (conspiracyMenu .fourth) ∧
    attempt { tried with overtAct := some false } .localOrFine (some false) (some false) = .outside := by decide
theorem meansOverride :
    tier7 .localOrFine [.state 121,.life] = .general .first (conspiracyMenu .first) ∧
    tier7 .noncrime [.state 121] = .general .second (conspiracyMenu .second) := by decide
theorem incompleteMeans :
    tier7 (.state 120) [.unknown] = .pending ∧
    tier7 .life [.unknown] = .general .first (conspiracyMenu .first) := by decide
theorem tenYearBoundary :
    tier7 (.state 120) [] = .general .third (conspiracyMenu .third) ∧
    tier7 (.state 121) [] = .general .second (conspiracyMenu .second) := by decide
theorem capChecked :
    cap94C (some true) (some 36) (some 37) = some false ∧
    cap94C (some true) (some 36) (some 36) = some true ∧
    cap94C (some true) none (some 36) = none := by decide
theorem criminalityUnresolved : tier7 .noncrime [.noncrime] = .separateReview := by decide
theorem localOnlyNotSolicitation :
    solicitation sought .localOrFine (some false) = .outside ∧
    conspiracy agreed .localOrFine [] (some false) = .general .fourth (conspiracyMenu .fourth) := by decide
theorem noSolicitationIntent :
    solicitation { sought with intendedActualProcurement := some false } (.state 60) (some false) = .outside := by decide
theorem fiveYearGap (n : Nat) : finiteCatalog n = [] ↔ n = 60 := by
  unfold finiteCatalog
  split <;> split <;> split <;> simp <;> omega
theorem literalOverlap (n : Nat) : finiteText n = [.second,.third] ↔ 120 ≤ n := by
  unfold finiteText
  split <;> split <;> simp <;> omega
theorem disagreement (n : Nat) :
    finiteText n ≠ finiteCatalog n ↔ n = 60 ∨ n = 120 := by
  unfold finiteText finiteCatalog
  split <;> split <;> split <;> split <;> split <;> simp <;> omega
theorem noPrecedenceAssumed :
    finiteText 120 = [.second,.third] ∧ finiteCatalog 120 = [.third] ∧
    finiteText 60 = [.third] ∧ finiteCatalog 60 = [] := by decide
theorem sameNumbersOtherVenue :
    (conspiracyMenu .third).stateMonths = (solicitationMenu .third).stateMonths ∧
    conspiracyMenu .third ≠ solicitationMenu .third := by decide
end MA274
#print axioms MA274.physicalStep
#print axioms MA274.failureNotElement
#print axioms MA274.unknownCompletion
#print axioms MA274.completedCounterexample
#print axioms MA274.attemptThreshold
#print axioms MA274.attemptAlternativeOverlap
#print axioms MA274.larcenyOverrides
#print axioms MA274.specialBars
#print axioms MA274.noApprovalByDefault
#print axioms MA274.mereKnowledge
#print axioms MA274.noOvertActNeeded
#print axioms MA274.meansOverride
#print axioms MA274.incompleteMeans
#print axioms MA274.tenYearBoundary
#print axioms MA274.capChecked
#print axioms MA274.criminalityUnresolved
#print axioms MA274.localOnlyNotSolicitation
#print axioms MA274.noSolicitationIntent
#print axioms MA274.fiveYearGap
#print axioms MA274.literalOverlap
#print axioms MA274.disagreement
#print axioms MA274.noPrecedenceAssumed
#print axioms MA274.sameNumbersOtherVenue
