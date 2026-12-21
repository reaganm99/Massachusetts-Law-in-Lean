import Accounts
namespace MA.Corporate

structure Bid where
  withinStateOrLocalJurisdiction : Bool
  acquiringOrDisposing : Bool
  propertyIncludingInsurance : Bool
  contractorLaborTimeEffort : Bool
  constructionIncludingPlanning : Bool
  intentional : Bool
  material : Bool
  falseStatement : Bool
  omissionOrConcealmentInWriting : Bool
  submitsOrInvitesReliance : Bool
  falseOrUnauthenticWritingRecording : Bool
  misleadingSampleOrObject : Bool
  misleadingDevice : Bool

def public67A (b : Bid) :=
  b.withinStateOrLocalJurisdiction && b.acquiringOrDisposing &&
  (b.propertyIncludingInsurance || b.contractorLaborTimeEffort || b.constructionIncludingPlanning) &&
  b.intentional && b.material && (b.falseStatement || b.omissionOrConcealmentInWriting ||
  (b.submitsOrInvitesReliance && (b.falseOrUnauthenticWritingRecording || b.misleadingSampleOrObject)) ||
  b.misleadingDevice)

structure Claim where
  makesOrPresents : Bool
  governmentRecipientIncludingEmployee : Bool
  againstCoveredBody : Bool
  falseClaim : Bool
  fictitious : Bool
  fraudulent : Bool
  knowsDefectWhenMadeOrPresented : Bool
def public67B (c : Claim) := c.makesOrPresents && c.governmentRecipientIncludingEmployee &&
  c.againstCoveredBody && (c.falseClaim || c.fictitious || c.fraudulent) && c.knowsDefectWhenMadeOrPresented

structure Account where
  knowingly : Bool
  willfully : Bool
  directlyOrIndirectlyMakes : Bool
  causes : Bool
  falseEntry : Bool
  omitsTrueEntry : Bool
  subjectTo39R : Option Bool
def public67C (a : Account) :=
  if a.knowingly && a.willfully && (a.directlyOrIndirectlyMakes || a.causes) &&
     (a.falseEntry || a.omitsTrueEntry) then a.subjectTo39R else some false

-- Restricted example: recognized award under chapter 30 §39M,
-- contractor transaction book, no unrelated basis for coverage.
def amountGate (cents : Nat) := decide (10000000 < cents)
def link39R (cents : Nat) (applyBDespiteContractDefinition : Bool) :=
  applyBDespiteContractDefinition || amountGate cents
def disputedLink (cents : Nat) :=
  compareReadings (link39R cents true) (link39R cents false)

-- Dates supplied as civil-day ordinals; last is the precomputed sixth anniversary.
def audit39R (requiredRecord namedExaminer directlyRelated : Bool) (today last : Nat) :=
  requiredRecord && namedExaminer && directlyRelated && decide (today < last)
def nonpublic39R (requiredRecord : Bool) := requiredRecord

-- Only the §68 path to admissibility. The two competing lists are inputs
-- to an interpretation test, not a claim that historical incorporation governs.
inductive Reference where | unlettered | immediate deriving BEq
def preceding (v : Reference) : List String :=
  match v with
  | .unlettered => ["65","66","67"]
  | .immediate => ["67A","67B","67C"]
def evidence68 (v : Reference) (s : String) (trial relevantBooks access rightOfAccess : Bool) :=
  trial && relevantBooks && (access || rightOfAccess) && (preceding v).contains s

def bid : Bid := ⟨true,true,true,false,false,true,true,false,false,false,false,false,true⟩
def claim : Claim := ⟨true,true,true,true,false,false,true⟩
def acct : Account := ⟨true,true,false,true,false,true,some true⟩

-- Biagiotti: holding about a covered corporation, not an adjudication of the facts.
def massportHyp (includePublicCorporation : Bool) : Book :=
  ⟨includePublicCorporation,true,true,false,true,false,false,false⟩
theorem biagiotti : books67 (massportHyp true) = true ∧
    books67 (massportHyp false) = false := by decide
theorem differentWrong :
    books67 (massportHyp true) = true ∧
    public67A {bid with acquiringOrDisposing := false} = false ∧
    books67 {book with fraudIntent := false} = false ∧ public67A bid = true := by decide
theorem materiality (b : Bid) (h : b.material = false) : public67A b = false := by simp [public67A,h]
theorem writtenOmission :
    let omission := {bid with misleadingDevice := false, omissionOrConcealmentInWriting := true}
    public67A omission = true ∧
    public67A {omission with omissionOrConcealmentInWriting := false} = false := by decide
theorem reliance :
    let object := {bid with misleadingDevice := false, misleadingSampleOrObject := true}
    public67A object = false ∧ public67A {object with submitsOrInvitesReliance := true} = true ∧
    public67A {object with misleadingSampleOrObject := false, submitsOrInvitesReliance := true, falseOrUnauthenticWritingRecording := true} = true := by decide
theorem oralStatement : public67A {bid with misleadingDevice := false,falseStatement := true} = true := by decide
theorem claimKnowledge : public67B claim = true ∧
    public67B {claim with knowsDefectWhenMadeOrPresented := false} = false ∧
    public67B {claim with againstCoveredBody := false} = false := by decide
theorem claimNoPooling :
    let x := {claim with knowsDefectWhenMadeOrPresented := false}
    let y := {claim with falseClaim := false}
    public67B x = false ∧ public67B y = false ∧
    public67B {x with knowsDefectWhenMadeOrPresented := y.knowsDefectWhenMadeOrPresented} = true := by decide
theorem causesWithoutMaking :
    public67C acct = some true ∧ public67C {acct with causes := false} = some false ∧
    public67C {acct with willfully := false} = some false ∧
    public67C {acct with knowingly := false} = some false := by decide
theorem amountBoundary :
    public67C {acct with subjectTo39R := disputedLink 10000000} = none ∧
    public67C {acct with subjectTo39R := disputedLink 10000001} = some true := by decide
theorem exactAmount (c : Nat) : disputedLink c = none ↔ c ≤ 10000000 := by
  unfold disputedLink compareReadings link39R amountGate
  by_cases h : 10000000 < c <;> simp [h] <;> omega
theorem confidentialityCompatible :
    nonpublic39R true = true ∧ audit39R true true true 5 6 = true ∧
    audit39R true false true 5 6 = false ∧ audit39R true true true 6 6 = false := by decide
theorem reversal :
    evidence68 .unlettered "67" true true false true = true ∧
    evidence68 .immediate "67" true true false true = false ∧
    evidence68 .unlettered "67B" true true false true = false ∧
    evidence68 .immediate "67B" true true false true = true := by decide
theorem accessRequired (v : Reference) (s : String) :
    evidence68 v s true true false false = false := by rfl
theorem listsDisjoint : (preceding .unlettered).any (preceding .immediate).contains = false := by decide

#print axioms MA.Corporate.biagiotti
#print axioms MA.Corporate.differentWrong
#print axioms MA.Corporate.materiality
#print axioms MA.Corporate.writtenOmission
#print axioms MA.Corporate.reliance
#print axioms MA.Corporate.oralStatement
#print axioms MA.Corporate.claimKnowledge
#print axioms MA.Corporate.claimNoPooling
#print axioms MA.Corporate.causesWithoutMaking
#print axioms MA.Corporate.amountBoundary
#print axioms MA.Corporate.exactAmount
#print axioms MA.Corporate.confidentialityCompatible
#print axioms MA.Corporate.reversal
#print axioms MA.Corporate.accessRequired
#print axioms MA.Corporate.listsDisjoint
end MA.Corporate
