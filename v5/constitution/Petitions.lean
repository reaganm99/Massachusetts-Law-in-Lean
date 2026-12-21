import Liberty
namespace MAConst

structure Civic where
  orderly : Bool := true
  peaceable : Bool := true
  consultation : Bool := true
  commonGood : Bool := true
  instructsOwnRepresentatives : Bool := false
  legislativeBody : Bool := false
  address : Bool := false
  petition : Bool := false
  remonstrance : Bool := false
  wrongOrGrievance : Bool := false
  caustic : Bool := false

def request19 (x : Civic) := x.legislativeBody && (x.address || x.petition || x.remonstrance) &&
  x.wrongOrGrievance
def protected19 (x : Civic) := x.orderly && x.peaceable &&
  ((x.consultation && x.commonGood) || x.instructsOwnRepresentatives || request19 x)
def civilityConflict (x : Civic) (blockedSolelyForTone : Bool) :=
  protected19 x && x.caustic && blockedSolelyForTone
theorem barron : civilityConflict {caustic := true} true = true := by decide
theorem toneNotOrder (x : Civic) :
    protected19 {x with caustic := true} = protected19 {x with caustic := false} := rfl
theorem alternativeChannels : protected19 {consultation := false,instructsOwnRepresentatives := true} = true ∧
    protected19 {consultation := false,legislativeBody := true,remonstrance := true,wrongOrGrievance := true} = true := by decide
theorem orderRequired (x : Civic) : protected19 {x with orderly := false} = false := by simp [protected19]
theorem assemblyNotAlwaysPetition : protected19 {} = true ∧ request19 {} = false := by decide

inductive Channel where
  | initiativeLaw | initiativeAmendment | referendum
  deriving DecidableEq
inductive Right where
  | compensation | courtAccessProtection | jury | search | bail | martial
  | press | speech | elections | assembly | otherGuarantee
  deriving DecidableEq

structure Measure where
  subjectReligion : Bool := false
  listedJudicialPersonnel : Bool := false
  judicialRecall : Bool := false
  reversesJudgment : Bool := false
  courtsPowersCreationAbolition : Bool := false
  localityRestricted : Bool := false
  specificTreasuryAppropriation : Bool := false
  ordinaryExpenseAppropriation : Bool := false
  attacksProtected18OrShield : Bool := false
  attacksExclusionOrSection : Bool := false
  inconsistentRights : List Right := []

def sharedExclusions (x : Measure) := x.subjectReligion || x.listedJudicialPersonnel ||
  x.courtsPowersCreationAbolition || x.localityRestricted ||
  x.inconsistentRights.any (fun r => r != .otherGuarantee)
def excluded (k : Channel) (x : Measure) := sharedExclusions x ||
  match k with
  | .referendum => x.ordinaryExpenseAppropriation
  | .initiativeLaw => x.judicialRecall || x.reversesJudgment || x.specificTreasuryAppropriation ||
      x.attacksExclusionOrSection
  | .initiativeAmendment => x.judicialRecall || x.reversesJudgment || x.specificTreasuryAppropriation ||
      x.attacksExclusionOrSection || x.attacksProtected18OrShield
def fundingObligation (voterApprovedLaw repealed necessaryFunds : Bool) :=
  voterApprovedLaw && !repealed && necessaryFunds
def popularLegislativeLimit (contraryToConstitutionalLegislativeLimit : Bool) :=
  contraryToConstitutionalLegislativeLimit
theorem martialBar (k : Channel) : excluded k {inconsistentRights := [.martial]} = true := by
  cases k <;> decide
theorem assemblyBar (k : Channel) : excluded k {inconsistentRights := [.assembly]} = true := by
  cases k <;> decide
theorem independentMerits : excluded .initiativeLaw {inconsistentRights := [.otherGuarantee]} = false ∧
    popularLegislativeLimit true = true := by decide
theorem categoryDifference :
    excluded .initiativeLaw {specificTreasuryAppropriation := true} = true ∧
    excluded .referendum {specificTreasuryAppropriation := true} = false ∧
    fundingObligation true false true = true := by decide
theorem notAllInstructionsExcluded : protected19 {instructsOwnRepresentatives := true} = true ∧
    excluded .initiativeAmendment {} = false := by decide

structure Origin where
  fullText : Bool := true
  initialQualified : Nat := 10
  byAugustFirstWed : Bool := true
  formAndTitle : Bool := true
  substantiallySameInPreviousTwoElections : Bool := false
  related : Bool := false
  mutuallyDependent : Bool := true
  agCertified : Bool := true
  noEarlierThanSeptemberFirstWed : Bool := true
  initialAttached : Bool := true
  byDecemberFirstWed : Bool := true
def origin74 (x : Origin) := x.fullText && decide (10 ≤ x.initialQualified) &&
  x.byAugustFirstWed && x.formAndTitle && !x.substantiallySameInPreviousTwoElections &&
  (x.related || x.mutuallyDependent) && x.agCertified &&
  x.noEarlierThanSeptemberFirstWed && x.initialAttached && x.byDecemberFirstWed
def initial81 (gov votes largestCounty : Nat) :=
  decide (0 < gov ∧ 100 * votes ≥ 3 * gov ∧ 4 * largestCounty ≤ votes ∧ 0 < largestCounty)
def initialAmendment (x : Origin) (m : Measure) (g v top : Nat) :=
  origin74 x && !excluded .initiativeAmendment m && initial81 g v top
theorem certificationCannotCure (o : Origin) (g v top : Nat) :
    initialAmendment o {inconsistentRights := [.assembly]} g v top = false := by
  simp [initialAmendment,excluded,sharedExclusions]
theorem threePercent : initial81 10001 300 75 = false ∧ initial81 10001 301 75 = true := by decide
theorem countyCap : initial81 10000 300 75 = true ∧ initial81 10000 300 76 = false := by decide
theorem priorTwo : origin74 {} = true ∧ origin74 {substantiallySameInPreviousTwoElections := true} = false := by decide

inductive Path where
  | legislative | popular
  deriving DecidableEq
structure Vote where
  yes : Nat
  total : Nat
  rollAndJournal : Bool := true
def houseApproval (path : Path) (v : Vote) := v.rollAndJournal &&
  decide (0 < v.total ∧ v.yes ≤ v.total) &&
  match path with
  | .legislative => decide (v.total < 2 * v.yes)
  | .popular => decide (v.total ≤ 4 * v.yes)
def electorate (path : Path) (yes votesOnQuestion ballots : Nat) :=
  decide (yes ≤ votesOnQuestion ∧ votesOnQuestion ≤ ballots ∧ votesOnQuestion < 2*yes) &&
  (path == .legislative || decide (3 * ballots ≤ 10 * yes))
def adoption (path : Path) (first next : Vote) (clerkCertified : Bool) (yes votes ballots : Nat) :=
  houseApproval path first && houseApproval path next && clerkCertified &&
    electorate path yes votes ballots
def quarter : Vote := {yes := 50,total := 200}
def majority : Vote := {yes := 101,total := 200}
theorem differentSponsor :
    houseApproval .popular quarter = true ∧ houseApproval .legislative quarter = false := by decide
theorem separateDenominators :
    electorate .popular 29 50 100 = false ∧ electorate .popular 30 50 100 = true ∧
    electorate .legislative 29 50 100 = true := by decide
theorem tieFails (p : Path) (n b : Nat) : electorate p n (2*n) b = false := by
  simp [electorate]
theorem consecutiveVotes :
    adoption .legislative majority quarter true 60 100 100 = false ∧
    adoption .popular majority quarter true 60 100 100 = true := by decide
theorem failedRatification (p : Path) (x y : Vote) (cert : Bool) (yes votes ballots : Nat)
    (h : electorate p yes votes ballots = false) :
    adoption p x y cert yes votes ballots = false := by simp [adoption,h]
end MAConst
#print axioms MAConst.barron
#print axioms MAConst.toneNotOrder
#print axioms MAConst.alternativeChannels
#print axioms MAConst.orderRequired
#print axioms MAConst.assemblyNotAlwaysPetition
#print axioms MAConst.martialBar
#print axioms MAConst.assemblyBar
#print axioms MAConst.independentMerits
#print axioms MAConst.categoryDifference
#print axioms MAConst.notAllInstructionsExcluded
#print axioms MAConst.certificationCannotCure
#print axioms MAConst.threePercent
#print axioms MAConst.countyCap
#print axioms MAConst.priorTwo
#print axioms MAConst.differentSponsor
#print axioms MAConst.separateDenominators
#print axioms MAConst.tieFails
#print axioms MAConst.consecutiveVotes
#print axioms MAConst.failedRatification
