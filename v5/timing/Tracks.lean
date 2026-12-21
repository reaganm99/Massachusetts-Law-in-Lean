import Std
namespace MA.Timing
-- Canonical section keys are externally resolved. In particular '265/1'
-- here denotes murder and not a general placeholder for all Chapter 265 cases.
inductive Role where | principal | conspiracy | accessory | attempt | other
 deriving DecidableEq
inductive Track where | murder | corroboration | y6 | y10 | y15
 deriving DecidableEq, Repr
def openList := ["265/13B","265/13B½","265/13B¾","265/13F","265/13L",
 "265/22A","265/22B","265/22C","265/22D","265/23","265/23A","265/23B",
 "265/24B","265/50(b)"]
def fifteenList := ["265/22","265/24","265/50(a)"]
def tenList := ["265/13A(b)(iii)","265/13M","265/17","265/18","265/19","265/21","272/17"]
def lateStartList := ["265/13B","265/13F","265/13H","265/13H½","265/13H¾",
 "265/22","265/22A","265/23","265/24B","265/26A","265/50(a)","265/50(b)",
 "272/1","272/2","272/3","272/4","272/4A","272/4B","272/5","272/6","272/7",
 "272/8","272/12","272/13","272/17","272/26","272/28","272/29A","272/29B",
 "272/33","272/34","272/35","272/35A"]
def newList := ["265/22","265/22A","265/22B","265/22C","265/22D","265/23","265/23A","265/23B"]
def includedRole (role : Role) := [Role.principal,.conspiracy,.accessory].contains role
def track (key : String) (role : Role) :=
 if key == "265/1" && role == .principal then Track.murder
 else if !includedRole role then .y6
 else if openList.contains key then .corroboration
 else if fifteenList.contains key then .y15
 else if tenList.contains key then .y10
 else .y6
-- Residual duration assumes affirmative classification and absence of a special override.
def checkedTrack (canonical : Option String) (role : Role) (residualConfirmed : Bool) :
 Option Track := do
 let k ← canonical
 let t := track k role
 if t == .y6 && !residualConfirmed then none else some t
def years : Track → Option Nat
 | .y6 => some 6 | .y10 => some 10 | .y15 => some 15 | _ => none
def listedForNew (k : String) (r : Role) := r == .principal && newList.contains k
def finiteNew : List String :=
 newList.filter fun k => (years (track k .principal)).isSome
def nonfiniteNew : List String :=
 newList.filter fun k => !(years (track k .principal)).isSome
theorem intersection : finiteNew = ["265/22"] := by decide
theorem noFiniteEndpoint : nonfiniteNew =
 ["265/22A","265/22B","265/22C","265/22D","265/23","265/23A","265/23B"] := by decide
theorem totalPartition (k : String) (h : k ∈ newList) :
 (years (track k .principal)).isSome = true ↔ k = "265/22" := by
 have hf : k ∈ finiteNew ↔ (years (track k .principal)).isSome = true := by
  simp [finiteNew,h]
 rw [← hf,intersection]
 simp
theorem finiteLength (k : String) (h : k ∈ newList)
 (p : (years (track k .principal)).isSome = true) :
 years (track k .principal) = some 15 := by
 rw [(totalPartition k h).mp p]; decide
theorem nonExtension : track "265/22" .accessory = .y15 ∧
 track "265/22" .conspiracy = .y15 ∧ listedForNew "265/22" .accessory = false ∧
 listedForNew "265/22" .conspiracy = false := by decide
theorem separateAttempt :
 checkedTrack (some "265/22") .attempt false = none ∧
 checkedTrack (some "265/24") .principal false = some .y15 := by decide
theorem ownOffense : track "265/50(a)" .principal = .y15 ∧
 track "265/50(b)" .principal = .corroboration := by decide
theorem noPrefix : track "265/13A(b)(iii)" .principal = .y10 ∧
 checkedTrack (some "265/13A(b)(ii)") .principal false = none ∧
 checkedTrack (some "265/23A½") .principal false = none ∧
 listedForNew "265/23A½" .principal = false := by decide
theorem disjoint :
 (openList ++ fifteenList ++ tenList).eraseDups.length = 24 ∧
 newList.eraseDups.length = 8 ∧ lateStartList.eraseDups.length = 33 := by decide
theorem absent : checkedTrack none .principal true = none ∧
 track "265/1" .principal = .murder ∧ track "265/1" .conspiracy ≠ .murder := by decide

#print axioms MA.Timing.intersection
#print axioms MA.Timing.noFiniteEndpoint
#print axioms MA.Timing.totalPartition
#print axioms MA.Timing.finiteLength
#print axioms MA.Timing.nonExtension
#print axioms MA.Timing.separateAttempt
#print axioms MA.Timing.ownOffense
#print axioms MA.Timing.noPrefix
#print axioms MA.Timing.disjoint
#print axioms MA.Timing.absent
end MA.Timing
