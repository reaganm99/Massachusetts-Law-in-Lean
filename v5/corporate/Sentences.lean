import Insignia
import Procurement
namespace MA.Corporate

inductive Venue where | absent | unstated | jail | house | state deriving BEq,DecidableEq
structure Proposal where
  venue : Venue
  months : Nat
  dollars : Nat
def term (p : Proposal) (v : Venue) (cap : Nat) :=
  p.venue == v && 0 < p.months && p.months ≤ cap
def fine (p : Proposal) (cap : Nat) := 0 < p.dollars && p.dollars ≤ cap
def fineOnly (p : Proposal) (cap : Nat) :=
  p.venue == .absent && p.months == 0 && fine p cap
def options (p : Proposal) (localCap stateCap fineCap : Nat) (joint : Bool) :=
  fineOnly p fineCap ||
  ((term p .unstated localCap || term p .state stateCap) &&
    (p.dollars == 0 || (joint && fine p fineCap)))
def explicitVenues (p : Proposal) (houseCap stateCap fineCap : Nat) :=
  fineOnly p fineCap || ((term p .house houseCap || term p .state stateCap) &&
    p.dollars ≤ fineCap)

-- §73: joint local alternative. Eligibility to depart has three independent gates.
structure Relief where
  mixedStatuteCovered : Bool
  noSimilarConvictionShownToCourt : Bool
  courtExercisesDiscretion : Bool
def relief11 (r : Relief) :=
  r.mixedStatuteCovered && r.noSimilarConvictionShownToCourt && r.courtExercisesDiscretion
def sanction73 (r : Relief) (p : Proposal) :=
  (term p .state 60 && p.dollars == 0) ||
  (term p .jail 24 && fine p 500) ||
  (relief11 r && (fineOnly p 500 || (term p .jail 24 && p.dollars == 0)))
def deny : Relief := ⟨false,false,false⟩
def allow : Relief := ⟨true,true,true⟩
def penalty (s : String) (p : Proposal) : Bool :=
  match s with
  | "63" => options p 6 0 300 false
  | "64" => options p 2 0 20 true
  | "65" | "66" | "67" => explicitVenues p 12 120 0
  | "67A" | "67B" => explicitVenues p 30 60 10000
  | "67C" => explicitVenues p 24 60 5000
  | "69" | "70" => options p 1 0 20 true
  | "69A" => fineOnly p 1000
  | "71" | "72" => options p 12 0 500 true
  | "71A" => options p 12 0 200 true
  | "73" => sanction73 deny p
  | "74" => term p .state 120 && p.dollars == 0
  | _ => false

structure DoubleClaim where
  theoryCharged : Bool
  sameService : Bool
  samePeriod : Bool
  twoPresentations : Bool
  falseDoubleClaimKnown : Bool
  publicAgencies : Bool
  firstAgencyBilledFirst : Bool
def rocheteau (c : DoubleClaim) :=
  c.theoryCharged && c.sameService && c.samePeriod && c.twoPresentations &&
    c.falseDoubleClaimKnown && c.publicAgencies

def casesByRow : List (Nat × String × Bool × Proposal) :=
  [(1695,"63",use63 boat,⟨.unstated,6,0⟩),
   (1696,"64",hire64 fare,⟨.unstated,2,20⟩),
   (1697,"65",excess65 share,⟨.state,120,0⟩),
   (1698,"66",ineligible66 share,⟨.house,12,0⟩),
   (1699,"67",books67 book,⟨.state,120,0⟩),
   (1700,"67A",public67A bid,⟨.house,30,10000⟩),
   (1701,"67B",public67B claim,⟨.state,60,10000⟩),
   (1702,"67C",public67C acct == some true,⟨.house,24,5000⟩),
   (1703,"69",badge69 badge,⟨.unstated,1,20⟩),
   (1704,"70",badge70 true badge,⟨.unstated,1,20⟩),
   (1705,"71",solicitation71 application,⟨.unstated,12,500⟩),
   (1706,"71A",name71A nameExample,⟨.unstated,12,200⟩),
   (1707,"72",name72 nameExample,⟨.unstated,12,500⟩),
   (1708,"73",trade73 trade,⟨.jail,24,500⟩),
   (1709,"74",misuse74 company,⟨.state,120,0⟩)]

theorem fifteen : casesByRow.map Prod.fst = (List.range 15).map (1695 + ·) := by decide
theorem positiveCases : casesByRow.all (fun (_,s,x,p) => x && penalty s p) = true := by decide
theorem aboveMax : casesByRow.all (fun (_,s,_,p) =>
    !penalty s {p with months := p.months + 1}) = true := by decide
theorem roles63and64 : penalty "63" ⟨.unstated,1,1⟩ = false ∧
    penalty "64" ⟨.unstated,1,1⟩ = true := by decide
theorem prisonOnly74 : penalty "74" ⟨.state,120,1⟩ = false ∧
    penalty "74" ⟨.house,12,0⟩ = false ∧ penalty "74" ⟨.absent,0,1⟩ = false := by decide
theorem exactReliefFine (r : Relief) (f : Nat) :
    sanction73 r ⟨.absent,0,f⟩ = true ↔
      relief11 r = true ∧ 0 < f ∧ f ≤ 500 := by
  change (relief11 r && ((decide (0 < f) && decide (f ≤ 500)) || false)) = true ↔ _
  simp
theorem reliefBoundary :
    let p : Proposal := ⟨.jail,24,0⟩
    sanction73 deny p = false ∧ sanction73 allow p = true ∧
    sanction73 {allow with noSimilarConvictionShownToCourt := false} p = false ∧
    sanction73 {allow with courtExercisesDiscretion := false} p = false ∧
    sanction73 {allow with mixedStatuteCovered := false} p = false := by decide
theorem stateUnaffected (r : Relief) (m f : Nat) :
    sanction73 r ⟨.state,m,f⟩ = sanction73 deny ⟨.state,m,f⟩ := by
  change (_ || (relief11 r && false)) = (_ || (relief11 deny && false))
  simp
theorem laborOnly : badge69A laborSeal = true ∧ penalty "69A" ⟨.absent,0,1000⟩ = true ∧
    penalty "69A" ⟨.unstated,1,0⟩ = false := by decide
theorem differentMaximum :
    penalty "67A" ⟨.house,30,10000⟩ = true ∧ penalty "67C" ⟨.house,30,10000⟩ = false ∧
    penalty "67C" ⟨.house,25,0⟩ = false ∧ penalty "67C" ⟨.house,24,5001⟩ = false := by decide
theorem chronology (c : DoubleClaim) :
    rocheteau {c with firstAgencyBilledFirst := false} =
    rocheteau {c with firstAgencyBilledFirst := true} := rfl
theorem independentSamePeriod :
    let c : DoubleClaim := ⟨true,true,true,true,true,true,true⟩
    rocheteau c = true ∧ rocheteau {c with samePeriod := false} = false ∧
    rocheteau {c with falseDoubleClaimKnown := false} = false := by decide

#print axioms MA.Corporate.fifteen
#print axioms MA.Corporate.positiveCases
#print axioms MA.Corporate.aboveMax
#print axioms MA.Corporate.roles63and64
#print axioms MA.Corporate.prisonOnly74
#print axioms MA.Corporate.exactReliefFine
#print axioms MA.Corporate.reliefBoundary
#print axioms MA.Corporate.stateUnaffected
#print axioms MA.Corporate.laborOnly
#print axioms MA.Corporate.differentMaximum
#print axioms MA.Corporate.chronology
#print axioms MA.Corporate.independentSamePeriod
end MA.Corporate
