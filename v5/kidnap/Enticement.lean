import Abduction
namespace MAKid

inductive Verb where
  | lure | induce | persuade | tempt | incite | solicit | coax | invite
  deriving DecidableEq
inductive Move where
  | enter | exit | remain
inductive Place where
  | vehicle | dwelling | building | outdoorSpace

def offenses272 : List String :=
  ["4A","16","28","29","29A","29B","29C","35A","53","53A"]
structure Goal where
  chapter : Nat
  sectionNo : String
  forceOrAttemptElement : Bool
def eligible (g : Goal) :=
  (g.chapter == 265 && sexual265.contains g.sectionNo) ||
  (g.chapter == 272 && offenses272.contains g.sectionNo) || g.forceOrAttemptElement

structure Lure where
  age : Option Nat
  believesUnder16 : Fact
  act : Option Verb
  destination : Option (Move × Place)
  intendedBySelf : List Goal
  intendedByAnother : List Goal
def sectionC (x : Lure) :=
  both (either (under x.age 16) x.believesUnder16)
    (some (x.act.isSome && x.destination.isSome &&
       (x.intendedBySelf ++ x.intendedByAnother).any eligible))

def decoy : Lure := ⟨some 30,some true,some .invite,some (.remain,.outdoorSpace),[],
  [⟨272,"4A",false⟩]⟩
theorem belief_sufficient : sectionC decoy = some true := by decide
theorem actual_boundary : sectionC {decoy with age := some 16, believesUnder16 := some false}
    = some false ∧ sectionC {decoy with age := some 15, believesUnder16 := none} = some true := by decide
theorem age_missing : sectionC {decoy with age := none, believesUnder16 := some false} = none := by decide
theorem force_element (c : Nat) (s : String) :
    eligible ⟨c,s,true⟩ = true := by simp [eligible]
theorem no_cross_chapter : eligible ⟨265,"4A",false⟩ = false := by decide
theorem destination_required :
    sectionC {decoy with destination := none} = some false := by decide

structure Commercial where
  sexualAct : Bool
  valueGiven : Bool
  valuePromised : Bool
  valueReceived : Bool
def defined49 (x : Commercial) := x.sexualAct && (x.valueGiven || x.valuePromised || x.valueReceived)
structure Message where
  listedTransferInWholeOrPart : Bool
  otherwiseElectronic : Fact
  knowing : Fact
  age : Option Nat
  act : Option Verb
  prostitution50 : Fact
  prostitution272_53A : Fact
  traffickingSections : List Nat
  commercial : Commercial
  attemptToCommit26Dc : Fact
  priorConviction26D : Fact
  priorDelinquency26D : Fact

def electronic (x : Message) := either (some x.listedTransferInWholeOrPart) x.otherwiseElectronic
def target (x : Message) :=
  either (either x.prostitution50 x.prostitution272_53A)
    (some (x.traffickingSections.any (fun s => [50,51,52,53].contains s) || defined49 x.commercial))
def completedD (x : Message) := both (both (electronic x) x.knowing)
  (both (under x.age 18) (both (some x.act.isSome) (target x)))
-- The attempt finding includes its own mens rea and conduct directed to this offense.
def sectionD (x : Message) := either (completedD x) x.attemptToCommit26Dc
def subsequent (x : Message) := both (sectionD x) (either x.priorConviction26D x.priorDelinquency26D)

def msg : Message := ⟨true,none,some true,some 17,some .invite,some false,some false,[],
  ⟨true,false,true,false⟩,some false,some false,some true⟩
theorem promise_is_value : defined49 msg.commercial = true := by decide
theorem prior_juvenile : subsequent msg = some true := by decide
theorem adult_decoy_open : completedD {msg with age := some 30} = some false ∧
    sectionD {msg with age := some 30, attemptToCommit26Dc := none} = none := by decide
theorem attempt_independent : sectionD {msg with act := none, attemptToCommit26Dc := some true}
    = some true := by decide
theorem list_not_exclusive :
    completedD {msg with listedTransferInWholeOrPart := false} = none := by decide
theorem prior_missing : subsequent {msg with priorDelinquency26D := none} = none := by decide
theorem prior_alone_insufficient : subsequent {msg with knowing := some false} = some false := by decide
theorem repeat_requires_present (x : Message) (h : subsequent x = some true) :
    sectionD x = some true := ((both_true _ _).mp h).1

end MAKid

#print axioms MAKid.belief_sufficient
#print axioms MAKid.actual_boundary
#print axioms MAKid.age_missing
#print axioms MAKid.force_element
#print axioms MAKid.no_cross_chapter
#print axioms MAKid.destination_required
#print axioms MAKid.promise_is_value
#print axioms MAKid.prior_juvenile
#print axioms MAKid.adult_decoy_open
#print axioms MAKid.attempt_independent
#print axioms MAKid.list_not_exclusive
#print axioms MAKid.prior_missing
#print axioms MAKid.prior_alone_insufficient
#print axioms MAKid.repeat_requires_present
