import Std
namespace MA.Payment
inductive Drug where | ordinary | commercialMix | topicalMix | unitForm | sterile | clot340B | unresolved
def dispensing : Drug → Option Nat
 | .ordinary => some 1002
 | .commercialMix => some (1002+750)
 | .topicalMix => some (1002+1000)
 | .unitForm => some (1002+1500)
 | .sterile => some (1002+3000)
 | _ => none
def otc (d : Drug) (aac usual : Nat) (maximum : Option Nat) : Option Nat := do
 let fee ← dispensing d
 let base := min (aac+fee) usual
 return match maximum with
 | none => base
 | some n => min base (n+fee)
-- hundredths of a cent, ceiling is for the entire dispensed quantity in the same unit
def clotCost (ceiling units : Nat) (bulletin : Option Nat) :=
 ceiling + units * bulletin.getD 275
theorem maximumBinds (a u m : Nat) :
 otc .ordinary a u (some m) ≠ otc .ordinary a u none ↔ m < a ∧ m + 1002 < u := by
 change some (min (min (a+1002) u) (m+1002)) ≠ some (min (a+1002) u) ↔ _
 simp only [ne_eq,Option.some.injEq]; omega
theorem cap (a u m : Nat) :
 otc .sterile a u (some m) = some u ↔ u ≤ a+4002 ∧ u ≤ m+4002 := by
 change some (min (min (a+4002) u) (m+4002)) = some u ↔ _
 simp only [Option.some.injEq]; omega
theorem missingNotZero : otc .ordinary 5000 8000 none = some 6002 ∧ otc .ordinary 5000 8000 (some 0) = some 1002 := by decide
theorem noStacking : dispensing .unresolved = none ∧ dispensing .sterile = some 4002 := by decide
theorem clot : dispensing .clot340B = none ∧ clotCost 10000 4 none = 11100 := by decide
inductive Dialysis where | home | laboratory | calcimimetic | otherAllowed
inductive Route where | equipment322 | lab320 | bundled | separate | unresolved deriving DecidableEq
def route (gov ch152 buySeparately : Bool) : Dialysis → Route
 | .home => if gov && buySeparately then .equipment322 else .unresolved
 | .laboratory => if (gov || ch152) && buySeparately then .lab320 else .unresolved
 | .calcimimetic => .separate
 | .otherAllowed => .bundled
def j0604 (mg : Nat) := mg * 1
theorem asymmetric : route false true true .laboratory = .lab320 ∧ route false true true .home = .unresolved := by decide
theorem drugException (g c s : Bool) :
 route g c s .calcimimetic ≠ route g c s .otherAllowed := by intro h; contradiction
theorem perMg : j0604 75 = 75 := by decide

inductive Event where | wrongPart | wrongPatient | wrongProcedure | clear deriving DecidableEq
def modifier : Event → Option String
 | .wrongPart => some "PA"
 | .wrongPatient => some "PB"
 | .wrongProcedure => some "PC"
 | .clear => none
def alternative304 (masshealth communityCenter chapter304 : Bool) :=
 masshealth && communityCenter && chapter304
inductive Birth where | global | newborn | interim | nonlisted
inductive Outcome where | fee (cents : Nat) | nonpayment | individual | outside deriving DecidableEq
def facility (authorized unusual terminated : Bool) (event : Event) (service : Birth) (usual actual : Nat) :=
 if !authorized then Outcome.outside
 else if (modifier event).isSome then .nonpayment
 else if unusual || terminated then .individual
 else match service with
 | .global => .fee (min (min usual actual) 458924)
 | .newborn => .fee (min (min usual actual) 142231)
 | _ => .individual
def forcepsReview (forceps : Bool) := (true,!forceps)
theorem distinct : modifier .wrongPart ≠ modifier .wrongPatient ∧ modifier .wrongProcedure = some "PC" := by decide
theorem methodology : alternative304 true true true ∧ ¬ alternative304 false true true := by decide
theorem eventFirst (u a : Nat) (s : Birth) : facility true true true .wrongPart s u a = .nonpayment := by rfl
theorem noAutomaticPrice (a u : Nat) : facility true false false .clear .interim a u = .individual := by rfl
theorem facilityMax (u a : Nat) :
 facility true false false .clear .global u a = .fee 458924 ↔ 458924 ≤ u ∧ 458924 ≤ a := by
 change Outcome.fee (min (min u a) 458924) = .fee 458924 ↔ _
 simp only [Outcome.fee.injEq]; omega
theorem forcepsDivergence (b : Bool) : (forcepsReview b).1 ≠ (forcepsReview b).2 ↔ b = true := by cases b <;> decide
def support (usual : Nat) (modifier : String) : Option Nat :=
 match modifier with
 | "H2015" => some (min usual 1754)
 | "H2016-HE" => some (min usual 2333)
 | "H2016-HH" => some (min usual 2193)
 | "H2016-HK" => some (min usual 2835)
 | _ => none
theorem differentFees (u : Nat) : support u "H2016-HK" ≠ support u "H2016-HH" ↔ u > 2193 := by
 change some (min u 2835) ≠ some (min u 2193) ↔ _
 simp only [ne_eq,Option.some.injEq]; omega

#print axioms MA.Payment.maximumBinds
#print axioms MA.Payment.cap
#print axioms MA.Payment.missingNotZero
#print axioms MA.Payment.noStacking
#print axioms MA.Payment.clot
#print axioms MA.Payment.asymmetric
#print axioms MA.Payment.drugException
#print axioms MA.Payment.perMg
#print axioms MA.Payment.distinct
#print axioms MA.Payment.methodology
#print axioms MA.Payment.eventFirst
#print axioms MA.Payment.noAutomaticPrice
#print axioms MA.Payment.facilityMax
#print axioms MA.Payment.forcepsDivergence
#print axioms MA.Payment.differentFees
end MA.Payment
