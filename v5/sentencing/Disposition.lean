import Life
import Habitual
namespace MA.Disposition
open MA.Life MA.Habitual
-- The current offense maximum and any enhancement finding are separate inputs.
-- Only the finite state-prison terms under the identified rules are compared here.
inductive Route where
 | ordinary | subsectionA | subsectionB deriving DecidableEq
structure StatePacket where
 route : Route
 cap : Nat
 houseAlternative : Bool
 minimum : Option Nat
 maximum : Nat
 suspend : Bool
 prior : Option Pair
def enhancement (r : Route) (facts : Option Pair) : Option Bool :=
 match r with
 | .ordinary => none
 | .subsectionA => facts.bind fun f => (evaluate f).map Prod.fst
 | .subsectionB => facts.bind fun f => (evaluate f).bind Prod.snd
def passes (s : StatePacket) : Option Bool :=
 if s.cap == 0 then none else
 match s.route with
 | .ordinary =>
   if s.suspend then none else
   some (s.minimum.any fun n => ordinaryTerms s.houseAlternative s.cap n s.maximum)
 | r =>
   (enhancement r s.prior).map fun valid =>
    valid && s.minimum.isNone &&
    satisfiedTerm (impose (r == .subsectionB) false (.months s.cap)) (.months s.maximum) s.suspend
def proposed (r : Route) : StatePacket := ⟨r,60,true,none,60,false,some examplePair⟩
theorem format :
 passes (proposed .ordinary) = some false ∧
 passes (proposed .subsectionA) = some true ∧
 passes (proposed .subsectionB) = some true := by decide
theorem inverse :
 passes {(proposed .ordinary) with minimum:=some 12} = some true ∧
 passes {(proposed .subsectionA) with minimum:=some 12} = some false := by decide
theorem missingPair :
 passes {(proposed .subsectionB) with prior:=none} = none := by decide
theorem noDiscretion :
 passes {(proposed .subsectionA) with maximum:=59} = some false ∧
 passes {(proposed .subsectionB) with suspend:=true} = some false := by decide
theorem enhancementCannotCreatePredicate (p : Pair) (h : evaluate p = some (false,some false)) :
 passes {(proposed .subsectionA) with prior:=some p} = some false ∧
 passes {(proposed .subsectionB) with prior:=some p} = some false := by
 simp [passes,proposed,enhancement,h]
-- Detect clashes without choosing between the distinct legal authorities.
def demandsReview (result : Result) (underB : Bool) :=
 match result with
 | .range _ _ => underB
 | _ => false
theorem crossScreen : demandsReview (firstScreen true (sample 19 20250101) planned) true = true ∧
 demandsReview (firstScreen false (sample 19 20250101) planned) true = false := by decide
theorem fixedTerm (c u : Nat) (hc : 0 < c) :
 passes {(proposed .subsectionB) with cap:=c,maximum:=u} = some true ↔ u = c := by
 have ne : c ≠ 0 := by omega
 have hb : enhancement .subsectionB (some examplePair) = some true := by decide
 simp [passes,proposed,hb,ne,satisfiedTerm,impose]
 exact eq_comm

#print axioms MA.Disposition.format
#print axioms MA.Disposition.inverse
#print axioms MA.Disposition.missingPair
#print axioms MA.Disposition.noDiscretion
#print axioms MA.Disposition.enhancementCannotCreatePredicate
#print axioms MA.Disposition.crossScreen
#print axioms MA.Disposition.fixedTerm
end MA.Disposition
