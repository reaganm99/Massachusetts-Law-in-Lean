import Intent
namespace MA265C

inductive Count where
  | aggravated22 | ordinary22 | childA | childB | childC | assault24 | assault24B
  deriving DecidableEq
inductive Variation where
  | first | later | firearm | laterFirearm
  deriving DecidableEq

-- "Such offense" must be resolved separately for each charged offense and gun form.
structure History where
  repeatedBase : Known
  repeatedFirearm : Known
  armed121 : Known
  actorAge : AtOffense

def ageGate (c : Count) (h : History) :=
  if c == .assault24B then over18 h.actorAge else some true
def hasVariants (c : Count) := [Count.aggravated22,.ordinary22,.assault24,.assault24B].contains c
def trigger (c : Count) (v : Variation) (element : Known) (h : History) : Known :=
  if v == .first then element
  else if !hasVariants c then some false
  else andK element (match v with
    | .first => some true
    | .later => andK (ageGate c h) h.repeatedBase
    | .firearm => h.armed121
    | .laterFirearm => andK h.armed121 (andK (ageGate c h) h.repeatedFirearm))

-- Paragraphs on firearm aggravation state a floor; ordinary maxima left explicit as a second reading.
inductive Maximum where
  | years (n : Nat) | life | notStated
  deriving DecidableEq
structure Penalty where
  minimumYears : Nat
  maximum : Maximum
  jailOrHouseMonths : Nat
  deriving DecidableEq
def basic : Count → Penalty
  | .ordinary22 => ⟨0,.years 20,0⟩
  | .assault24 => ⟨0,.years 20,30⟩
  | .childB => ⟨15,.life,0⟩
  | .childC => ⟨20,.life,0⟩
  | _ => ⟨0,.life,0⟩
def schedule (c : Count) (v : Variation) : Option Penalty :=
  if v == .first then some (basic c)
  else if !hasVariants c then none
  else some (match v with
    | .first => basic c
    | .later => ⟨if c == .assault24B then 5 else 0,.life,0⟩
    | .firearm =>
      if c == .assault24B then ⟨10,.life,0⟩
      else ⟨if c == .assault24 then 5 else 10,.notStated,0⟩
    | .laterFirearm => ⟨if c == .assault24 then 20 else 15,.life,0⟩)
def layered (c : Count) (v : Variation) :=
  (schedule c v).map (fun p =>
    if p.maximum == .notStated then {p with maximum := (basic c).maximum} else p)
def applyRoute (c : Count) (v : Variation) (element : Known) (h : History) :=
  (trigger c v element h).map (fun yes => if yes then schedule c v else none)

def withinText (p : Penalty) (y : Nat) := decide (0 < y ∧ p.minimumYears ≤ y) &&
  match p.maximum with
  | .years cap => decide (y ≤ cap)
  | .life | .notStated => true
def localTerm (p : Penalty) (months : Nat) := decide (0 < months ∧ months ≤ p.jailOrHouseMonths)
def lifeExplicit (p : Penalty) : Known :=
  match p.maximum with
  | .life => some true
  | .years _ => some false
  | .notStated => none
def excludedDisposition (c : Count) :=
  [Count.childA,.childB,.childC].contains c
def childLock (c : Count) := if c == .childB then 15 else if c == .childC then 20 else 0
def forbiddenReductionOrSuspension (c : Count) (reducedYears : Nat) (suspended : Bool) :=
  decide (0 < childLock c) && (suspended || decide (reducedYears < childLock c))
inductive Benefit where
  | probation | parole | workRelease | furlough | goodConduct
def childRestriction (c : Count) (_ : Benefit) (servedYears : Nat) :=
  decide (servedYears < childLock c)

-- Use the same time unit on both sides. Do not round a fractional minimum down.
inductive Arrangement where
  | individual (minimum : Nat)
  | nonConcurrent (a b : Nat) (rest : List Nat)
def minimumTotal : Arrangement → Nat
  | .individual m => m
  | .nonConcurrent a b rest => a + b + rest.sum
inductive Outside where
  | furlough | temporaryRelease | outsideEducation | outsideTraining | outsideEmployment
def barredOutside (c : Count) (repeatSuch : Known) (_ : Outside) (a : Arrangement) (served : Nat) :=
  andK (some ([Count.ordinary22,.aggravated22,.assault24].contains c))
    (andK repeatSuch (some (decide (3 * served < 2 * minimumTotal a))))

def first : History := ⟨some false,some false,some false,.missing⟩
def repeated : History := ⟨some true,some false,some false,.after18⟩
def armed : History := ⟨some false,some false,some true,.missing⟩
def armedLater : History := ⟨some true,some true,some true,.after18⟩

theorem limited_varieties : schedule .childA .firearm = none ∧
    trigger .childC .laterFirearm (some true) armedLater = some false := by decide
theorem gun_prior_distinct : trigger .assault24 .laterFirearm (some true)
    {armedLater with repeatedFirearm := none} = none := by decide
theorem actor_gate_local :
    trigger .assault24B .laterFirearm (some true) {armedLater with actorAge := .before18} = some false ∧
    trigger .assault24B .firearm (some true) {armedLater with actorAge := .before18} = some true := by decide
theorem lower_bounds : schedule .assault24 .laterFirearm = some ⟨20,.life,0⟩ ∧
    schedule .assault24B .laterFirearm = some ⟨15,.life,0⟩ := by decide
theorem local_boundary : localTerm (basic .assault24) 30 = true ∧
    localTerm (basic .assault24) 31 = false ∧ localTerm (basic .ordinary22) 30 = false := by decide
theorem gun_scope :
    (schedule .ordinary22 .firearm).any (fun p => withinText p 21) = true ∧
    (layered .ordinary22 .firearm).any (fun p => withinText p 21) = false ∧
    (schedule .ordinary22 .firearm).bind lifeExplicit = none := by decide
theorem restriction_scope : excludedDisposition .childA = true ∧
    excludedDisposition .childB = true ∧ excludedDisposition .childC = true ∧
    excludedDisposition .assault24B = false := by decide
theorem distinct_locks (b : Benefit) : childRestriction .childB b 15 = false ∧
    childRestriction .childC b 15 = true ∧ childRestriction .childC b 20 = false := by
  constructor <;> first | rfl | exact ⟨rfl,rfl⟩
theorem suspension : forbiddenReductionOrSuspension .childB 15 true = true ∧
    forbiddenReductionOrSuspension .childC 19 false = true := by decide
theorem two_thirds (n served : Nat) :
    barredOutside .ordinary22 (some true) .furlough (.individual n) served = some false ↔
    2*n ≤ 3*served := by
  by_cases h : 3*served < 2*n
  · have h2 : ¬2*n ≤ 3*served := by omega
    simp [barredOutside,minimumTotal,h,h2,andK]
  · have h2 : 2*n ≤ 3*served := by omega
    simp [barredOutside,minimumTotal,h,h2,andK]
theorem no_round_down : barredOutside .assault24 (some true) .outsideEmployment
    (.individual 10) 6 = some true ∧ barredOutside .assault24 (some true) .outsideEmployment
    (.individual 10) 7 = some false := by decide
theorem aggregation : barredOutside .aggravated22 (some true) .temporaryRelease
    (.nonConcurrent 6 9 [3]) 11 = some true ∧ barredOutside .aggravated22 (some true)
    .temporaryRelease (.nonConcurrent 6 9 [3]) 12 = some false := by decide
theorem no_inheritance : barredOutside .assault24B (some true) .furlough
    (.individual 10) 1 = some false := by decide


theorem difference_ordinary_gun (n : Nat) :
    ((schedule .ordinary22 .firearm).any (fun p => withinText p n) = true ∧
    (layered .ordinary22 .firearm).any (fun p => withinText p n) = false) ↔ 20 < n := by
  change ((decide (0 < n ∧ 10 ≤ n) && true) = true ∧
    (decide (0 < n ∧ 10 ≤ n) && decide (n ≤ 20)) = false) ↔ 20 < n
  simp
  omega

theorem difference_24_gun (n : Nat) :
    ((schedule .assault24 .firearm).any (fun p => withinText p n) = true ∧
    (layered .assault24 .firearm).any (fun p => withinText p n) = false) ↔ 20 < n := by
  change ((decide (0 < n ∧ 5 ≤ n) && true) = true ∧
    (decide (0 < n ∧ 5 ≤ n) && decide (n ≤ 20)) = false) ↔ 20 < n
  simp
  omega

theorem mixed_minimum (x y served : Nat) :
    barredOutside .assault24 (some true) .furlough (.nonConcurrent x y []) served =
    barredOutside .assault24 (some true) .furlough (.individual (x+y)) served := by
  simp [barredOutside,minimumTotal]

theorem gun_exception_age_evidence : applyRoute .assault24B .laterFirearm
    (sec24B attemptChild) {armedLater with actorAge := .year18Only} = none := by decide

end MA265C

#print axioms MA265C.limited_varieties
#print axioms MA265C.gun_prior_distinct
#print axioms MA265C.actor_gate_local
#print axioms MA265C.lower_bounds
#print axioms MA265C.local_boundary
#print axioms MA265C.gun_scope
#print axioms MA265C.restriction_scope
#print axioms MA265C.distinct_locks
#print axioms MA265C.suspension
#print axioms MA265C.two_thirds
#print axioms MA265C.no_round_down
#print axioms MA265C.aggregation
#print axioms MA265C.no_inheritance
#print axioms MA265C.difference_ordinary_gun
#print axioms MA265C.difference_24_gun
#print axioms MA265C.mixed_minimum
#print axioms MA265C.gun_exception_age_evidence
