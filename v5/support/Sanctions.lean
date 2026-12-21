import Duty
namespace MA.Support

structure Asset where
 basis : Basis
 otherOwner : Bool
 receive : Bool
 conceal : Bool
 transfer : Bool
 knowledgeOfTransferPurpose : Bool
 personalPurpose : Bool

def thirdParty (a : Asset) := list15B a.basis && a.otherOwner && (a.receive || a.conceal) && a.knowledgeOfTransferPurpose
def sender (a : Asset) := list15B a.basis && a.transfer && a.personalPurpose
def diversion (a : Asset) (program276A : Bool) := (thirdParty a || sender a) && program276A
def exampleAsset : Asset := ⟨.ch209A,true,false,true,false,true,false⟩

structure Limit where
 fine : Nat
 localHalfYears : Nat
 prisonYears : Nat
 deriving DecidableEq, Repr
def low : Limit := ⟨5000,5,5⟩
def high : Limit := ⟨10000,5,10⟩
def assets : Limit := ⟨5000,5,0⟩
def elder : Limit := ⟨200,2,0⟩
def disability : Limit := ⟨500,4,0⟩
-- Published labels, independent of the open question about route 2163.
def listing : Nat → Option Limit
 | 2159 | 2162 | 2163 | 2166 => some low
 | 2160 | 2161 | 2164 | 2165 => some high
 | 2167 | 2168 => some assets
 | 2169 => some elder
 | 2170 => some disability
 | _ => none

def underCaps (c : Limit) (fine localHalfYears prisonYears : Nat) : Bool :=
 decide (fine ≤ c.fine ∧ localHalfYears ≤ c.localHalfYears ∧ prisonYears ≤ c.prisonYears ∧
    (prisonYears = 0 ∨ localHalfYears = 0) ∧ fine + localHalfYears + prisonYears > 0)
def noDecrease (hasCurrent : Bool) (paid directAfter netAfter : Nat) :=
 !hasCurrent || (decide (paid ≤ directAfter) && decide (paid ≤ netAfter))
def suspend (convicted compliant : Bool) := convicted && compliant
def intermittent (convicted compliant employed : Bool) := suspend convicted compliant && employed
def ceiling (expense : Nat) (provenLesser : Option Nat) :=
 match provenLesser with
 | none => expense
 | some v => min expense v

inductive Facility where | jail | house | state deriving DecidableEq
def authorized6 (jail house state override6 : Bool) : Facility → Bool
 | .jail => jail || (house && !override6)
 | .house => house || (jail && !override6)
 | .state => state

theorem receiver : thirdParty exampleAsset ∧ ¬ sender exampleAsset := by decide
theorem noKnowledge : ¬ thirdParty {exampleAsset with knowledgeOfTransferPurpose := false} := by decide
theorem assetOwner : sender {exampleAsset with transfer := true,personalPurpose := true,otherOwner := false} := by decide
theorem diversionGate : diversion exampleAsset true ∧ ¬ diversion exampleAsset false := by decide
theorem listQuestion : listing 2163 = some low ∧ uncovered isolated := by decide
theorem upper : underCaps low 5000 5 0 ∧ underCaps low 5000 0 5 := by decide
theorem double (c : Limit) (f l p : Nat) (hl : 0 < l) (hp : 0 < p) :
 underCaps c f l p = false := by simp [underCaps,Nat.ne_of_gt hl,Nat.ne_of_gt hp]
theorem travelOnly : underCaps high 10000 0 10 ∧ ¬ underCaps low 10000 0 10 := by decide
theorem noAssetPrison : ¬ underCaps assets 0 0 1 := by decide
theorem fineBound : underCaps elder 200 2 0 ∧ ¬ underCaps elder 201 0 0 ∧ underCaps disability 500 4 0 := by decide
theorem indirect : ¬ noDecrease true 500 510 499 := by decide
theorem employment : suspend true true ∧ ¬ intermittent true true false := by decide
theorem restitution (v e : Nat) : ceiling e (some v) ≤ v := Nat.min_le_right _ _
theorem generalJail : authorized6 false true true false .jail := by decide
theorem generalHouse : authorized6 true false false false .house := by decide
theorem identical13B (f : Facility) :
 authorized6 false true true false f = authorized6 true true true false f := by cases f <;> rfl
theorem notInterchangeableState : ¬ authorized6 true true false false .state := by decide

#print axioms MA.Support.receiver
#print axioms MA.Support.noKnowledge
#print axioms MA.Support.assetOwner
#print axioms MA.Support.diversionGate
#print axioms MA.Support.listQuestion
#print axioms MA.Support.upper
#print axioms MA.Support.double
#print axioms MA.Support.travelOnly
#print axioms MA.Support.noAssetPrison
#print axioms MA.Support.fineBound
#print axioms MA.Support.indirect
#print axioms MA.Support.employment
#print axioms MA.Support.restitution
#print axioms MA.Support.generalJail
#print axioms MA.Support.generalHouse
#print axioms MA.Support.identical13B
#print axioms MA.Support.notInterchangeableState
end MA.Support
