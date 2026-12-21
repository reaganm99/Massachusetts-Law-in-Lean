import Depth
/- Explicit, limited readings of c.266 §§30(1), 30A and c.274 §1.
   Facts must refer to the same transaction, goods, actor and relevant statutory version.
   Monetary values are cents. Retail and §30 valuation are separate inputs.
   No assumptions about charges, concurrent punishments or proof of disputed facts. -/
namespace MADepth.Criminal
open Test
-- Each composite fact must be supplied with its full qualifying meaning.
def shop : Test :=
  .either
    (.both (.fact "retail goods displayed, held, stored or offered for sale")
      (.either
        (.both (.fact "intentional possession, carrying, transfer or causing carrying or transfer")
               (.fact "requisite intent to deprive or convert without paying value"))
        (.either
          (.both (.fact "intentional alteration, transfer or removal of value markings")
            (.both (.fact "attempted purchase below retail alone or with another")
                   (.fact "intent to deprive merchant of all or part of retail value")))
          (.both (.fact "intentional transfer out of display container to another")
                 (.fact "intent to deprive merchant of all or part of retail value")))))
    (.either
      (.both (.fact "retail goods offered for sale")
        (.both (.fact "intentional concealment")
               (.fact "intent to deprive of proceeds, use or benefit or convert without paying value")))
      (.either
        (.both (.fact "intentionally records below actual retail")
               (.fact "intent to deprive merchant of full retail value"))
        (.both (.fact "intentionally removes cart from retail premises")
          (.both (.neg (.fact "merchant consent at removal"))
                 (.fact "intent permanently to deprive merchant of possession, use or benefit of cart")))))
-- "steals" and ownership are external legal predicates. Do not infer the mental
-- element of one route from a finding under a different route.
def larceny : Test :=
  .both (.fact "another's property under §30")
    (.either (.fact "steals")
      (.either (.both (.fact "obtained by false pretense") (.fact "intent to defraud"))
        (.both (.both (.fact "unlawful") (.either (.fact "intent to steal") (.fact "intent to embezzle")))
               (.either (.fact "converts") (.fact "secretes with intent to convert")))))
def under250 (retail : Option Nat) := retail.map fun n => decide (n < 25000)
def excludes30 (shopElements : Option Bool) (retail : Option Nat) :=
  and3 shopElements (under250 retail)
def residual30 (base shopElements : Option Bool) (retail : Option Nat) :=
  and3 base ((excludes30 shopElements retail).map Bool.not)
def analyze (f : Facts) (retail : Option Nat) :=
  let a := shop.eval f
  let b := larceny.eval f
  (a,b,excludes30 a retail,residual30 b a retail)
-- This result ONLY tests the explicit exclusion. The remaining candidate needs
-- separate review, including the rest of §30 and other applicable law.
inductive ShopBand where | first | second | later | atLeast250 deriving BEq, DecidableEq, Repr
def band (retail priors : Option Nat) : Option ShopBand :=
  match retail with
  | none => none
  | some cents =>
    if cents ≥ 25000 then some .atLeast250 else
      priors.map fun p => if p = 0 then .first else if p = 1 then .second else .later
-- Abstract statutory options. Bounds are inclusive. A missing lower bound means
-- unspecified here, not that zero is a permissible sentence.
inductive Place where | state | jail | correction deriving Repr, BEq, DecidableEq
inductive Alternative where
  | fine (lowCents : Option Nat) (highCents : Nat)
  | custody (place : Place) (monthsMax : Nat)
  | both (highCents : Nat) (place : Place) (monthsMax : Nat)
  deriving Repr, BEq, DecidableEq
def options : ShopBand → List Alternative
  | .first => [.fine none 25000]
  | .second => [.fine (some 10000) 50000]
  | .later => [.fine none 50000,.custody .jail 24,.both 50000 .jail 24]
  | .atLeast250 => [.fine none 100000,.custody .correction 30,.both 100000 .correction 30]
def activeShopOptions (elements : Option Bool) (retail priors : Option Nat) :=
  if elements == some true then (band retail priors).map options else none
def high30 (firearm : Option Bool) (value : Option Nat) :=
  or3 firearm (value.map fun n => decide (120000 < n))
def options30 (high : Bool) : List Alternative :=
  if high then [.custody .state 60,.both 2500000 .jail 24]
  else [.custody .jail 12,.fine none 150000]
def active30 (base shopElements : Option Bool) (retail : Option Nat)
    (firearm : Option Bool) (value : Option Nat) :=
  if residual30 base shopElements retail == some true then (high30 firearm value).map options30
  else none
-- §274:1. Classify only a crime with a complete set of applicable penalty options.
inductive Class where | felony | misdemeanor deriving Repr, BEq, DecidableEq
def classify (death statePrison : Option Bool) : Option Class :=
  (or3 death statePrison).map fun y => if y then .felony else .misdemeanor
def hasState (xs : List Alternative) :=
  xs.any fun a => match a with
  | .custody .state _ | .both _ .state _ => true
  | _ => false
def listedClass (xs : List Alternative) :=
  classify (some false) (some (hasState xs))
theorem exclusionRange (n : Nat) :
    residual30 (some true) (some true) (some n) = some false ↔ n < 25000 := by
  by_cases h : n < 25000 <;> simp [residual30, excludes30, under250, h, and3]
theorem noDouble (n : Nat) (h : n < 25000) (base firearm : Option Bool) (v : Option Nat) :
    active30 base (some true) (some n) firearm v = none := by
  cases base with
  | none => simp [active30, residual30, excludes30, under250, h, and3]
  | some b => cases b <;> simp [active30, residual30, excludes30, under250, h, and3]
theorem valueAloneInsufficient (n : Nat) :
    residual30 (some true) (some false) (some n) = some true := by
  by_cases h : n < 25000 <;> simp [residual30, excludes30, under250, h, and3]
theorem unknownRetail : residual30 (some true) (some true) none = none := by decide
theorem atBoundary : residual30 (some true) (some true) (some 25000) = some true ∧
    residual30 (some false) (some true) (some 25000) = some false := by decide
theorem bandEdge : band (some 24999) none = none ∧
    band (some 25000) none = some .atLeast250 := by decide
theorem repeatOffender : band (some 12000) (some 1) = some .second ∧
    band (some 12000) (some 2) = some .later := by decide
theorem threshold : high30 (some false) (some 120000) = some false ∧
    high30 (some false) (some 120001) = some true := by decide
theorem firearmIndependent (v : Option Nat) : high30 (some true) v = some true := by
  unfold high30
  generalize Option.map _ v = x
  cases x with
  | none => rfl
  | some b => cases b <;> rfl
theorem unknownWeapon : high30 none (some 120000) = none := by decide
theorem punishableSuffices (death : Option Bool) :
    classify death (some true) = some .felony := by
  cases death with
  | none => rfl
  | some b => cases b <;> rfl
theorem absenceIsNotEvidence : classify (some false) none = none := by decide
theorem classes30 : listedClass (options30 true) = some .felony ∧
    listedClass (options30 false) = some .misdemeanor := by decide
theorem listedShop (b : ShopBand) : listedClass (options b) = some .misdemeanor := by cases b <;> decide
def exampleFacts (consent : Option Bool) : Facts :=
  { fact := fun k => if k == "merchant consent at removal" then consent else
      some (["intentionally removes cart from retail premises",
             "intent permanently to deprive merchant of possession, use or benefit of cart"].contains k) }
theorem cartConsent : shop.eval (exampleFacts (some true)) = some false ∧
    shop.eval (exampleFacts (some false)) = some true ∧ shop.eval (exampleFacts none) = none := by decide
def witness : Facts :=
  { fact := fun k => some (["another's property under §30","steals",
     "retail goods displayed, held, stored or offered for sale",
     "intentional possession, carrying, transfer or causing carrying or transfer",
     "requisite intent to deprive or convert without paying value"].contains k) }
theorem witnessPair : analyze witness (some 24999) = (some true,some true,some true,some false) ∧
    analyze witness (some 25000) = (some true,some true,some false,some true) := by decide
end MADepth.Criminal
#print axioms MADepth.Criminal.exclusionRange
#print axioms MADepth.Criminal.noDouble
#print axioms MADepth.Criminal.valueAloneInsufficient
#print axioms MADepth.Criminal.unknownRetail
#print axioms MADepth.Criminal.atBoundary
#print axioms MADepth.Criminal.bandEdge
#print axioms MADepth.Criminal.repeatOffender
#print axioms MADepth.Criminal.threshold
#print axioms MADepth.Criminal.firearmIndependent
#print axioms MADepth.Criminal.unknownWeapon
#print axioms MADepth.Criminal.punishableSuffices
#print axioms MADepth.Criminal.absenceIsNotEvidence
#print axioms MADepth.Criminal.classes30
#print axioms MADepth.Criminal.listedShop
#print axioms MADepth.Criminal.cartConsent
#print axioms MADepth.Criminal.witnessPair
