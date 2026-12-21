import Tracks
namespace MA.Clock
open MA.Timing
-- Inputs are comparable civil day indices, not encoded YYYYMMDD.
-- The anniversaries are externally computed calendar dates. No year=365 assumption.
structure Start where
 offense : Nat
 under16 : Bool
 turns16 : Nat
 firstPoliceReport : Option Nat
def delayed (key : String) (role : Role) (f : Start) :=
 role == .principal && lateStartList.contains key && f.under16
def trigger (k : String) (r : Role) (f : Start) : Option Nat :=
 if !delayed k r f then some f.offense
 else if f.turns16 ≤ f.offense || f.firstPoliceReport.any (fun t => decide (t < f.offense)) then none
 else some (min f.turns16 (f.firstPoliceReport.getD f.turns16))

-- A classified period of nonresidence is half-open [beginDay,endDay).
-- Reject overlap so no legal day can be added twice.
structure Span where
 beginDay : Nat
 endDay : Nat
def canonical (lower : Nat) : List Span → Bool
 | [] => true
 | p :: rest => decide (lower ≤ p.beginDay ∧ p.beginDay < p.endDay) &&
    canonical p.endDay rest
def clip (a t : Nat) (p : Span) := min p.endDay t - max a p.beginDay
def excluded (a t : Nat) : List Span → Nat
 | [] => 0
 | p :: rest => clip a t p + excluded a t rest
def elapsed (a t : Nat) (xs : List Span) := t - a - excluded a t xs
def deadlineMet (triggerDay anniversary filed : Nat) (xs : List Span) : Option Bool :=
 if !canonical 0 xs || anniversary < triggerDay || filed < triggerDay then none
 else some (decide (elapsed triggerDay filed xs ≤ anniversary - triggerDay))
theorem noDoubleCount (a t lo : Nat) (xs : List Span) (h : canonical lo xs = true) :
 excluded a t xs ≤ t - max a lo := by
 induction xs generalizing lo with
 | nil => simp [excluded]
 | cons p ps ih =>
    simp [canonical] at h
    have e := ih p.endDay h.2
    simp only [excluded,clip]
    omega
theorem safeSubtract (a t : Nat) (xs : List Span) (h : canonical 0 xs = true) :
 elapsed a t xs + excluded a t xs = t - a := by
 have k := noDoubleCount a t 0 xs h
 unfold elapsed
 omega
theorem oneBoundary (a t d : Nat) (xs : List Span) (v : canonical 0 xs = true)
 (h : a ≤ t) (j : a ≤ d) : deadlineMet a d t xs = some true ↔ t ≤ d + excluded a t xs := by
 have k : ¬ t < a := by omega
 have l : ¬ d < a := by omega
 simp [deadlineMet,elapsed,v,k,l]
 omega
theorem excludedChanges (a t d : Nat) (xs : List Span) (v : canonical 0 xs = true)
 (h : a ≤ t) (j : a ≤ d) :
 (deadlineMet a d t [] ≠ deadlineMet a d t xs) ↔ d < t ∧ t ≤ d + excluded a t xs := by
 have k : ¬ t < a := by omega
 have l : ¬ d < a := by omega
 simp [deadlineMet,elapsed,v,k,l,canonical,excluded]
 grind
def early : Start := ⟨100,true,800,some 600⟩
theorem earlier : trigger "265/22" .principal early = some 600 ∧
 trigger "265/22" .principal {early with firstPoliceReport:=some 900} = some 800 ∧
 trigger "265/22" .principal {early with firstPoliceReport:=none} = some 800 := by decide
theorem ruleScope : trigger "265/24" .principal early = some 100 ∧
 trigger "265/22" .accessory early = some 100 ∧
 trigger "265/22" .principal {early with under16:=false} = some 100 := by decide
theorem invalid : trigger "265/22" .principal {early with firstPoliceReport:=some 90} = none ∧
 deadlineMet 6 10 11 [⟨1,8⟩,⟨7,10⟩] = none ∧
 deadlineMet 6 10 11 [⟨1,1⟩] = none := by decide
theorem endpoint : deadlineMet 1 10 10 [] = some true ∧ deadlineMet 1 10 11 [] = some false ∧
 deadlineMet 1 10 11 [⟨1,2⟩] = some true := by decide
theorem clipBothEnds : excluded 100 120 [⟨10,103⟩,⟨116,122⟩] = 7 ∧
 excluded 100 120 [⟨0,100⟩,⟨120,150⟩] = 0 := by decide

-- Buono's corroboration threshold does not use the limitations clock.
structure ProofPacket where
 independent : Bool
 corroboratesAllegation : Bool
 trialAdmissible : Bool
 mentalHealthOpinionsOnly : Bool
 presentedToGrandJury : Bool
def qualifying (p : ProofPacket) :=
 p.independent && p.corroboratesAllegation && p.trialAdmissible &&
 !p.mentalHealthOpinionsOnly && p.presentedToGrandJury
def evidenceGate (offense27 filed : Nat) (packet : Option ProofPacket) : Option Bool :=
 if filed ≤ offense27 then some true else packet.map qualifying
def incorrectGate (offense27 filed excludedDays : Nat) (packet : Option ProofPacket) :=
 evidenceGate (offense27+excludedDays) filed packet
def sufficient : ProofPacket := ⟨true,true,true,false,true⟩
def deficient : ProofPacket := {sufficient with presentedToGrandJury:=false}
theorem preciseMistake (d t x : Nat) :
 evidenceGate d t (some deficient) ≠ incorrectGate d t x (some deficient) ↔
 d < t ∧ t ≤ d + x := by
 simp [incorrectGate,evidenceGate,qualifying,deficient]
 grind
theorem missing : evidenceGate 100 101 none = none ∧ evidenceGate 100 100 none = some true ∧
 evidenceGate 100 101 (some deficient) = some false := by decide
theorem independence : evidenceGate 5 6 (some {sufficient with mentalHealthOpinionsOnly:=true}) =
 some false ∧ evidenceGate 5 6 (some {sufficient with trialAdmissible:=false}) = some false ∧
 evidenceGate 5 6 (some sufficient) = some true := by decide

#print axioms MA.Clock.noDoubleCount
#print axioms MA.Clock.safeSubtract
#print axioms MA.Clock.oneBoundary
#print axioms MA.Clock.excludedChanges
#print axioms MA.Clock.earlier
#print axioms MA.Clock.ruleScope
#print axioms MA.Clock.invalid
#print axioms MA.Clock.endpoint
#print axioms MA.Clock.clipBothEnds
#print axioms MA.Clock.preciseMistake
#print axioms MA.Clock.missing
#print axioms MA.Clock.independence
end MA.Clock
