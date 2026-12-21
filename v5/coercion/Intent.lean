import Prior
namespace MA265C

-- §§24, 24B and c.277 §39. Do not infer attempt from bare intent.
structure IntentFacts where
  attemptedBatteryAssault : Known
  threatenedBatteryAssault : Known
  qualifyingAttemptActUnderBurke : Known
  intendsIntercourse : Known
  intendsUnnatural : Known
  intendsCompulsionAgainstWill : Known
  ageVictim : Option Nat
  knowsAge : Known

def targetContact (x : IntentFacts) := orK x.intendsIntercourse x.intendsUnnatural
def assault (x : IntentFacts) := orK x.attemptedBatteryAssault x.threatenedBatteryAssault
def forciblePurpose (x : IntentFacts) := andK (targetContact x) x.intendsCompulsionAgainstWill
def sec24Force (x : IntentFacts) := andK (assault x) (forciblePurpose x)
def rape39 (x : IntentFacts) := andK (targetContact x)
  (orK x.intendsCompulsionAgainstWill (below x.ageVictim 16))
def sec24B (x : IntentFacts) := andK (below x.ageVictim 16)
  (andK (rape39 x) (orK (assault x) x.qualifyingAttemptActUnderBurke))

-- Do not manufacture a 19th-birthday rule from a threshold of "over the age of 18".
inductive AtOffense where
  | before18 | exactly18 | after18 | year18Only | missing
  deriving DecidableEq
def over18 : AtOffense → Known
  | .before18 | .exactly18 => some false
  | .after18 => some true
  | .year18Only | .missing => none
def subsequent24B (x : IntentFacts) (actor : AtOffense) (priorSuchOffense : Known) :=
  andK (sec24B x) (andK (over18 actor) priorSuchOffense)

def attemptChild : IntentFacts :=
  ⟨some false,some false,some true,some true,some false,some false,some 15,some false⟩
def attemptGeneral := {attemptChild with
  attemptedBatteryAssault := some true
  intendsCompulsionAgainstWill := some true
  ageVictim := some 25}

theorem dunne_age (x : IntentFacts) (k : Known) : sec24B {x with knowsAge := k} = sec24B x := by rfl
theorem statutory_attempt : sec24B attemptChild = some true ∧ sec24Force attemptChild = some false := by decide
theorem intent_alone : sec24B {attemptChild with qualifyingAttemptActUnderBurke := some false} = some false ∧
    sec24Force {attemptGeneral with attemptedBatteryAssault := some false} = some false := by decide
theorem no_intent : sec24B {attemptChild with intendsIntercourse := some false} = some false := by decide
theorem exact16 : sec24B {attemptGeneral with ageVictim := some 16} = some false ∧
    sec24Force {attemptGeneral with ageVictim := some 16} = some true := by decide
theorem age_gate : subsequent24B attemptChild .exactly18 (some true) = some false ∧
    subsequent24B attemptChild .year18Only (some true) = none ∧
    subsequent24B attemptChild .after18 (some true) = some true := by decide
theorem prior_unresolved : subsequent24B attemptChild .after18 none = none := by decide

-- Commonwealth v. Carvajal. Limit review to sufficiency of theories actually submitted.
inductive Theory where
  | injury | concert | underlying
  deriving DecidableEq
structure Review where
  submitted : List Theory
  sufficient : List Theory
  necessarilyReliedOn : Option Theory
def anySupport (x : Review) := x.submitted.any (x.sufficient.contains ·)
def survivesGeneralVerdictIssue (x : Review) :=
  !x.submitted.isEmpty &&
    (x.submitted.all (x.sufficient.contains ·) ||
     x.necessarilyReliedOn.any (fun t => x.submitted.contains t && x.sufficient.contains t))
def three : Review := ⟨[.injury,.concert,.underlying],[.underlying],none⟩
theorem carvajal_problem :
    anySupport three = true ∧ survivesGeneralVerdictIssue three = false := by decide
theorem record_exception :
    survivesGeneralVerdictIssue {three with necessarilyReliedOn := some .underlying} = true ∧
    survivesGeneralVerdictIssue {three with necessarilyReliedOn := some .injury} = false := by decide
theorem submit_only_supported : survivesGeneralVerdictIssue {three with submitted := [.underlying]}
    = true := by decide
theorem no_unsupported_shortcut (t : Theory) :
    survivesGeneralVerdictIssue ⟨[t],[],some t⟩ = false := by cases t <;> decide

end MA265C

#print axioms MA265C.dunne_age
#print axioms MA265C.statutory_attempt
#print axioms MA265C.intent_alone
#print axioms MA265C.no_intent
#print axioms MA265C.exact16
#print axioms MA265C.age_gate
#print axioms MA265C.prior_unresolved
#print axioms MA265C.carvajal_problem
#print axioms MA265C.record_exception
#print axioms MA265C.submit_only_supported
#print axioms MA265C.no_unsupported_shortcut
