import Std
namespace MA.Habitual

-- §25(b)(i). Use normalized keys; external legal classification, never prefix matching.
def unrestricted : List String :=
 ["265/1","265/13","265/13½","265/13A(b)(i)","265/13B","265/13B½(a)","265/13B¾",
  "265/13F","265/14","265/15","265/15A(c)(i)","265/16","265/18A","265/18B",
  "265/18C","265/21","265/22","265/22A","265/22B","265/22C","265/23A","265/23B",
  "265/24","265/24B","265/26","265/26B","265/26C","265/28","265/39(b)",
  "266/14","266/102C","272/4A","272/17","272/29A(b)","272/29B(b)","272/29C",
  "272/35A","272/53A(b)"]
structure Count where
 key : String
 firearmUnder140s121 : Bool := false
 batteryCausedChildBodilyOrSubstantialInjury : Bool := false
 youthfulOrDelinquentOrForeignJuvenile : Bool := false
def listed (x : Count) :=
 unrestricted.contains x.key ||
 ((x.key == "265/17" || x.key == "265/18") && x.firearmUnder140s121) ||
 (x.key == "265/13J(b)" && x.batteryCausedChildBodilyOrSubstantialInjury)
inductive Authority where
 | commonwealth | otherState | federal | military | territorial | tribal | other
 deriving DecidableEq
structure Prior where
 count : Count
 jurisdiction : Authority
 comparableForeign : Bool
 stateOrFederalFacility : Bool
 termMonths : Nat
 toServeMonths : Nat
 innocencePardonShown : Bool
 offenseTime : Nat
 convictionTime : Nat
def consistent (p : Prior) :=
 decide (p.offenseTime < p.convictionTime ∧ p.toServeMonths ≤ p.termMonths)
def priorA (p : Prior) :=
 [Authority.commonwealth,.otherState,.federal].contains p.jurisdiction &&
 p.stateOrFederalFacility && decide (36 ≤ p.termMonths) && !p.innocencePardonShown
def priorB (p : Prior) :=
 (match p.jurisdiction with
  | .commonwealth => listed p.count
  | .other => false
  | _ => p.comparableForeign) &&
 !p.count.youthfulOrDelinquentOrForeignJuvenile &&
 p.stateOrFederalFacility && decide (36 ≤ p.toServeMonths) && !p.innocencePardonShown
structure Pair where
 p : Prior
 q : Prior
 distinctEpisodes : Bool
 separatelyBrought : Bool
 separatelyTried : Bool
 current : Count
 currentFelony : Bool
 currentOffense : Nat
 currentConviction : Nat
-- Evaluate one nominated pair. Two similar records do not establish distinct episodes.
def soundInput (r : Pair) := consistent r.p && consistent r.q &&
 decide (r.currentOffense < r.currentConviction ∧
         r.p.convictionTime < r.currentConviction ∧ r.q.convictionTime < r.currentConviction)
def literalA (r : Pair) := r.currentFelony && priorA r.p && priorA r.q
def criminalA (r : Pair) := literalA r && r.distinctEpisodes
def qualifiesB (r : Pair) := priorB r.p && priorB r.q &&
 r.distinctEpisodes && r.separatelyBrought && r.separatelyTried &&
 decide (r.p.convictionTime < r.q.offenseTime ∧ r.q.convictionTime < r.currentOffense) &&
 listed r.current && !r.current.youthfulOrDelinquentOrForeignJuvenile
-- Mixed domestic/foreign pairs have a distinct interpretive question under (b)(i).
def mixed (r : Pair) :=
 (r.p.jurisdiction == .commonwealth) != (r.q.jurisdiction == .commonwealth)
def evaluate (r : Pair) : Option (Bool × Option Bool) :=
 if !soundInput r then none
 else some (criminalA r, if mixed r && qualifiesB r then none else some (qualifiesB r))
inductive Term where | months (m : Nat) | life deriving DecidableEq
structure Constraints where
 required : Term
 reductionBarB : Bool
 suspendedBar : Bool
 probationBarB : Bool
 paroleBarB : Bool
 workReleaseBarB : Bool
 furloughBarB : Bool
 goodConductDeductionBarB : Bool
 consecutiveB : Bool
 deriving DecidableEq
-- Each flag ending B reports this subsection's restriction only.
def impose (underB inStateFacility : Bool) (cap : Term) : Constraints :=
 ⟨cap,underB,true,underB,underB,underB,underB,underB,underB && inStateFacility⟩
def satisfiedTerm (c : Constraints) (proposed : Term) (suspend : Bool) :=
 c.required == proposed && !(c.suspendedBar && suspend)
-- c.127 §133B review duty, conditional on already sentenced under §25.
def consideration (underB guidelineSentence : Bool) := !underB && !guidelineSentence
def reviewWindow (daysBeforeTwoThirds : Nat) :=
 decide (1 ≤ daysBeforeTwoThirds ∧ daysBeforeTwoThirds ≤ 60)
def renew (yearsSince : Nat) := decide (yearsSince ≤ 2)
def warningDue (onQualifyingSentence beforePleaForListed : Bool) :=
 onQualifyingSentence || beforePleaForListed
def warningFailureAloneSuffices (otherwiseValid failure : Bool) : Option Bool :=
 if otherwiseValid && failure then some false else none

def armed : Count := { key := "265/17", firearmUnder140s121 := true }
def p1 : Prior := ⟨armed,.commonwealth,false,true,48,36,false,1,2⟩
def p2 : Prior := {p1 with offenseTime:=3, convictionTime:=4}
def examplePair : Pair := ⟨p1,p2,true,true,true,armed,true,5,6⟩
theorem garvey (r : Pair) :
 literalA r ≠ criminalA r ↔ literalA r = true ∧ r.distinctEpisodes = false := by
 unfold criminalA
 cases literalA r <;> cases r.distinctEpisodes <;> decide
theorem separateB (r : Pair) (h : qualifiesB r = true) :
 r.separatelyBrought = true ∧ r.separatelyTried = true ∧
 r.p.convictionTime < r.q.offenseTime ∧ r.q.convictionTime < r.currentOffense := by
 simp [qualifiesB] at h
 grind
theorem threshold (n s : Nat) (h : s ≤ n) :
 priorA {p1 with termMonths:=n,toServeMonths:=s} ≠
 priorB {p1 with termMonths:=n,toServeMonths:=s} ↔ 36 ≤ n ∧ s < 36 := by
 simp [priorA,priorB,p1,armed,listed]
 by_cases hn : 36 ≤ n <;> by_cases hs : 36 ≤ s <;> simp [hn,hs] <;> omega
theorem simultaneous : evaluate examplePair = some (true,some true) := by decide
theorem noEpisode : evaluate {examplePair with distinctEpisodes:=false} =
 some (false,some false) := by decide
theorem ruiz : evaluate {examplePair with separatelyBrought:=false,separatelyTried:=false, p:={p1 with convictionTime:=4}} = some (true,some false) := by decide
theorem luckern : evaluate {examplePair with p:={p1 with toServeMonths:=23}} =
 some (true,some false) := by decide
theorem sameInstant : evaluate {examplePair with currentOffense:=4} =
 some (true,some false) := by decide
theorem pardon : evaluate {examplePair with q:={p2 with innocencePardonShown:=true}} =
 some (false,some false) := by decide
theorem inconsistent : evaluate {examplePair with p:={p1 with toServeMonths:=49}} =
 none := by decide
theorem foreign :
 evaluate {examplePair with p:={p1 with jurisdiction:=.otherState,comparableForeign:=true}} =
 some (true,none) ∧
 evaluate {examplePair with p:={p1 with jurisdiction:=.tribal,comparableForeign:=true}, q:={p2 with jurisdiction:=.federal,comparableForeign:=true}} = some (false,some true) := by decide
theorem child :
 listed {key:="265/13J(b)"} = false ∧
 listed {key:="265/13J(b)",batteryCausedChildBodilyOrSubstantialInjury:=true} = true := by decide
theorem juvenile : priorB {p1 with count:={armed with youthfulOrDelinquentOrForeignJuvenile:=true}} =
 false := by decide
theorem exactClause :
 listed {key:="265/15A(c)(i)"} = true ∧ listed {key:="265/15A(c)(iv)"} = false ∧
 listed {key:="265/13A(b)(ii)"} = false ∧ listed {key:="265/13A(b)(i)"} = true := by decide
theorem firearm : listed {key:="265/18"} = false ∧ listed {key:="265/18A"} = true ∧
 listed armed = true := by decide
theorem conditionalReview : consideration false false = true ∧
 consideration true false = false ∧ consideration false true = false := by decide
theorem time : reviewWindow 60 = true ∧ reviewWindow 61 = false ∧
 reviewWindow 0 = false ∧ renew 2 = true ∧ renew 3 = false := by decide
theorem mandatory (b inState : Bool) (m : Term) :
 satisfiedTerm (impose b inState m) m true = false := by simp [satisfiedTerm,impose]
theorem cap : satisfiedTerm (impose false false (.months 60)) (.months 59) false = false ∧
 satisfiedTerm (impose false false .life) .life false = true := by decide
theorem sequenceB (b s : Bool) :
 (impose b s .life).consecutiveB = true ↔ b = true ∧ s = true := by simp [impose]
theorem warning : warningDue false true = true ∧ warningDue true false = true ∧
 warningFailureAloneSuffices true true = some false := by decide

#print axioms MA.Habitual.garvey
#print axioms MA.Habitual.separateB
#print axioms MA.Habitual.threshold
#print axioms MA.Habitual.simultaneous
#print axioms MA.Habitual.noEpisode
#print axioms MA.Habitual.ruiz
#print axioms MA.Habitual.luckern
#print axioms MA.Habitual.sameInstant
#print axioms MA.Habitual.pardon
#print axioms MA.Habitual.inconsistent
#print axioms MA.Habitual.foreign
#print axioms MA.Habitual.child
#print axioms MA.Habitual.juvenile
#print axioms MA.Habitual.exactClause
#print axioms MA.Habitual.firearm
#print axioms MA.Habitual.conditionalReview
#print axioms MA.Habitual.time
#print axioms MA.Habitual.mandatory
#print axioms MA.Habitual.cap
#print axioms MA.Habitual.sequenceB
#print axioms MA.Habitual.warning
end MA.Habitual
