import Std
namespace MAConst
-- Section II opening is constitutive. The chapter and office titles are metadata.
inductive Name where
  | commonwealthMA | formerProvince | another
  deriving DecidableEq
structure Frame where
  peopleOfFormerTerritory : Bool := true
  mutualCompact : Bool := true
  free : Bool := true
  sovereign : Bool := true
  independent : Bool := true
  state : Name := .commonwealthMA

def frameFits (x : Frame) := x.peopleOfFormerTerritory && x.mutualCompact && x.free &&
  x.sovereign && x.independent && x.state == .commonwealthMA

theorem renamingMatters : frameFits {} = true ∧ frameFits {state := .formerProvince} = false := by decide
theorem compactNecessary (x : Frame) (h : frameFits x = true) : x.mutualCompact = true := by
  simp [frameFits] at h
  exact h.1.1.1.1.2

inductive Branch where
  | legislative | executive | judicial
  deriving DecidableEq
inductive Principal where
  | people | privatePrincipal | officeHolder
  deriving DecidableEq
structure Officer where
  magistrate : Bool := false
  officer : Bool := true
  vested : Bool := true
  branch : Branch := .judicial
  principal : Principal := .people
  currentlyAnswerable : Bool := true
  substituteAndAgent : Bool := true

def authorityFromPeople (claimedSource : Principal) := claimedSource == .people
def publicRole (x : Officer) := (x.magistrate || x.officer) && x.vested
def accountableNow (x : Officer) (_instant : Nat) := publicRole x
def breach5 (x : Officer) := publicRole x &&
  !(authorityFromPeople x.principal && x.currentlyAnswerable && x.substituteAndAgent)

theorem allTimes (x : Officer) (a b : Nat) : accountableNow x a = accountableNow x b := rfl
theorem allBranches (x : Officer) (b : Branch) :
    breach5 {x with branch := b} = breach5 x := rfl
theorem officeNotSource : breach5 {principal := .officeHolder} = true := by decide
theorem accountabilityNecessary (x : Officer) (h : publicRole x = true) :
    breach5 {x with currentlyAnswerable := false} = true := by
  simp [breach5,publicRole] at h ⊢
  exact h

inductive Claimant where
  | person | corporation | association
  deriving DecidableEq
inductive Succession where
  | own | inherited | child | descendant | bloodRelation
  deriving DecidableEq
inductive Office where
  | magistrate | lawgiver | judge
  deriving DecidableEq
structure Advantage where
  claimant : Claimant := .person
  distinctFromCommunity : Bool := true
  advantage : Bool := false
  particular : Bool := true
  exclusive : Bool := true
  basisIsPublicService : Bool := true
  title : Succession := .own

def specialClaim (x : Advantage) :=
  x.distinctFromCommunity && (x.advantage || (x.particular && x.exclusive))
-- Passing a necessary-condition screen never creates an entitlement.
def defeated6 (x : Advantage) :=
  specialClaim x && (!x.basisIsPublicService || x.title != .own)
def rejectedByBirth (_office : Office) (titleByBirth : Bool) := titleByBirth

theorem noSuccession (x : Advantage) (h : specialClaim x = true) (n : x.title ≠ .own) :
    defeated6 x = true := by simp [defeated6,h,n]
theorem allClaimants (x : Advantage) (p : Claimant) :
    defeated6 {x with claimant := p} = defeated6 x := rfl
theorem unrelatedServiceNoBasis : defeated6 {claimant := .corporation,basisIsPublicService := false} = true := by decide
theorem noInheritedOffice (o : Office) : rejectedByBirth o true = true := rfl
theorem ordinaryBenefit : defeated6 {distinctFromCommunity := false,basisIsPublicService := false} = false := by decide

inductive End where
  | protection | safety | prosperity | happiness
  deriving DecidableEq
inductive Purpose where
  | commonGood (e : End) | privateProfit | privateHonor | privateInterest | unresolved
  deriving DecidableEq
def consistent7 : Purpose → Option Bool
  | .commonGood _ => some true
  | .unresolved => none
  | _ => some false

inductive Action where
  | institute | reform | alter | replace
  deriving DecidableEq
def peopleRight (principal : Principal) (a : Action) (welfareRequires : Option Bool)
    (_purportedAlienation : Bool) : Option Bool :=
  if principal != .people then some false
  else if a == .institute then some true else welfareRequires

theorem exclusiveRight (p : Principal) (n : p ≠ .people) (a : Action) (w : Option Bool) (v : Bool) :
    peopleRight p a w v = some false := by simp [peopleRight,n]
theorem inalienability (a : Action) (w : Option Bool) :
    peopleRight .people a w true = peopleRight .people a w false := rfl
theorem changeRequiresFinding : peopleRight .people .institute none false = some true ∧
    peopleRight .people .replace none false = none ∧
    peopleRight .people .replace (some true) true = some true := by decide
theorem privatePurpose : consistent7 .privateHonor = some false ∧
    consistent7 (.commonGood .safety) = some true := by decide

inductive Transfer where
  | gift | grant | devise | legacy | conveyance | outside
  deriving DecidableEq
inductive Beneficiary where
  | college | presidentAndFellows | aliasEstablished | unresolved | other
  deriving DecidableEq
inductive Holder where
  | presidentAndFellows | successorSameCapacity | individual | successorDifferentCapacity
  deriving DecidableEq
structure Harvard where
  kind : Transfer := .gift
  recipient : Beneficiary := .college
  beforeConstitution : Bool := true
  claimsAs : Holder := .presidentAndFellows
  conformsToTrueIntent : Option Bool := some true
  charterIndex : Nat := 0
  elapsedYears : Nat := 0

def confirmedTitle (g : Harvard) : Option Bool :=
  if g.kind == .outside || !g.beforeConstitution || g.recipient == .other ||
     !(g.claimsAs == .presidentAndFellows || g.claimsAs == .successorSameCapacity)
  then some false
  else if g.recipient == .unresolved then none else some true

def authorizedUnderGift (g : Harvard) : Option Bool :=
  match confirmedTitle g with
  | some true => g.conformsToTrueIntent
  | x => x

theorem noSunset (g : Harvard) (n m : Nat) :
    confirmedTitle {g with elapsedYears := n, charterIndex := m} = confirmedTitle g := rfl
theorem aliasesPreserved :
    confirmedTitle {recipient := .aliasEstablished,claimsAs := .successorSameCapacity} = some true ∧
    confirmedTitle {recipient := .unresolved} = none := by decide
theorem onwardCapacity : confirmedTitle {claimsAs := .successorDifferentCapacity} = some false := by decide
theorem futureGiftsOutside : confirmedTitle {beforeConstitution := false} = some false := by decide
theorem titleNotUnrestricted :
    confirmedTitle {conformsToTrueIntent := some false} = some true ∧
    authorizedUnderGift {conformsToTrueIntent := some false} = some false ∧
    authorizedUnderGift {conformsToTrueIntent := none} = none := by decide
end MAConst
#print axioms MAConst.renamingMatters
#print axioms MAConst.compactNecessary
#print axioms MAConst.allTimes
#print axioms MAConst.allBranches
#print axioms MAConst.officeNotSource
#print axioms MAConst.accountabilityNecessary
#print axioms MAConst.noSuccession
#print axioms MAConst.allClaimants
#print axioms MAConst.unrelatedServiceNoBasis
#print axioms MAConst.noInheritedOffice
#print axioms MAConst.ordinaryBenefit
#print axioms MAConst.exclusiveRight
#print axioms MAConst.inalienability
#print axioms MAConst.changeRequiresFinding
#print axioms MAConst.privatePurpose
#print axioms MAConst.noSunset
#print axioms MAConst.aliasesPreserved
#print axioms MAConst.onwardCapacity
#print axioms MAConst.futureGiftsOutside
#print axioms MAConst.titleNotUnrestricted
