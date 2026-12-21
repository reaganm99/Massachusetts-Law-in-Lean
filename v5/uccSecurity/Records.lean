import Std
namespace MA.UCCSecurity

/-- §9-332. Distinguish an interest in the money from an interest in the
    deposit account. Mere knowledge is not the collusion finding. -/
inductive Transfer where
  | money | depositFunds | other
  deriving DecidableEq
def free332 (kind : Transfer) (correspondingInterest colludesInViolation _knowledge : Bool) :=
  kind != .other && correspondingInterest && !colludesInViolation
theorem knowingTransfer : free332 .money true false true = true ∧
    free332 .depositFunds true true true = false ∧ free332 .other true false false = false := by decide

/-- §§9-338, 9-516(b)(5). Check at filing, not later. A unit of value
    enters the protected extent only if reasonable reliance is established. -/
structure ErrorAtFiling where
  perfectedByStatement : Bool
  wrongMailingAddress : Bool
  wrongPersonType : Bool
  initialOrNewDebtorName : Bool
def defective338 (f : ErrorAtFiling) :=
  f.perfectedByStatement && f.initialOrNewDebtorName &&
    (f.wrongMailingAddress || f.wrongPersonType)
def reliance338 (amount : Nat) (reliedReasonably : Bool) : Nat :=
  if reliedReasonably then amount else 0
def subordinate338 (f : ErrorAtFiling) (conflictingPerfectedSI : Bool)
    (tranches : List (Nat × Bool)) : Nat :=
  if defective338 f && conflictingPerfectedSI then
    (tranches.map (fun p => reliance338 p.1 p.2)).sum else 0
def purchaser338 (f : ErrorAtFiling) (securedParty listedTangible deliveryInReliance : Bool)
    (value : Nat) (reasonableReliance : Bool) : Nat :=
  if defective338 f && !securedParty && (!listedTangible || deliveryInReliance)
  then reliance338 value reasonableReliance else 0

theorem partialReliance :
    subordinate338 ⟨true,true,false,true⟩ true [(300,true),(400,false),(50,true)] = 350 ∧
    subordinate338 ⟨true,false,false,true⟩ true [(300,true)] = 0 := by decide
theorem relianceCap (f : ErrorAtFiling) (a b c d : Bool) (value : Nat) :
    purchaser338 f a b c value d ≤ value := by
  unfold purchaser338 reliance338
  repeat' split
  all_goals omega
theorem deliveryRequired :
    purchaser338 ⟨true,false,true,true⟩ false true false 9 true = 0 ∧
    purchaser338 ⟨true,false,true,true⟩ false false false 9 true = 9 := by decide

/-- §9-339 is permission only, not automatic reordering of other parties. -/
def permitted339 (priorityHolder agreed : Bool) := priorityHolder && agreed
theorem noAutomaticSubordination : permitted339 true false = false ∧ permitted339 true true = true := by decide

/-- §§9-340(c), 9-341. Distinct control paths under §9-104(a)(2),(3). -/
inductive BankEffect where
  | noChangeHere | ineffectiveSetoff | checkAgreement | outside
  deriving DecidableEq
def bank341 (maintained creationAttachmentOrPerfection knowledge instructions
    authenticatedAgreement exercisingSetoff claimAgainstDebtor perfectedViaCustomer104a3 : Bool) : BankEffect :=
  if !maintained then .outside
  else if exercisingSetoff && claimAgainstDebtor && perfectedViaCustomer104a3 then .ineffectiveSetoff
  else if authenticatedAgreement then .checkAgreement
  else if creationAttachmentOrPerfection || knowledge || instructions then .noChangeHere
  else .outside

/-- §9-342. Customer's request removes the nonconfirmation shield, without
    by itself proving an affirmative duty to confirm. -/
def noDutyToEnter342 (_customerDemand : Bool) : Bool := true
def noDutyToConfirm342 (agreement104a2 customerRequestsConfirmation : Bool) :=
  agreement104a2 && !customerRequestsConfirmation
theorem instructionsAlone :
    bank341 true false false true false false false false = .noChangeHere ∧
    bank341 true false false true true false false false = .checkAgreement := by decide
theorem setoffDistinction :
    bank341 true true true true false true true false = .noChangeHere ∧
    bank341 true true true true false true true true = .ineffectiveSetoff := by decide
theorem demandNotSame : noDutyToEnter342 true = true ∧ noDutyToConfirm342 true true = false ∧
    noDutyToConfirm342 true false = true := by decide

/-- §9-402 limits inference from status or authority alone. -/
def insufficient402 (debtorActOrOmission contractOrTort securityInterest agLien useOrDispose otherBasis : Bool) :=
  debtorActOrOmission && contractOrTort && (securityInterest || agLien || useOrDispose) && !otherBasis
theorem independentGround (a b c d e : Bool) : insufficient402 a b c d e true = false := by
  simp [insufficient402]
theorem permissionOnly : insufficient402 true true false false true false = true := by decide

/-- §9-511, per person, in the order filed. Each event concerns a single
    financing statement. For §9-514(a), test the named assignee. -/
inductive Change where
  | initial (namedPartyOrRep : Bool)
  | initial514 (namedAssignee : Bool)
  | amend (namedPartyOrRep namedAssignee514 : Bool)
  | deletePerson
  | unrelated
def change511 (present : Bool) (e : Bool × Change) : Bool :=
  if !e.1 then present else
  match e.2 with
  | .initial b | .initial514 b => b
  | .amend named assigned => present || named || assigned
  | .deletePerson => false
  | .unrelated => present
def ofRecord511 (events : List (Bool × Change)) := events.foldl change511 false
def effective517 (effectiveApartFromIndexing _indexCorrect : Bool) := effectiveApartFromIndexing

theorem unchangedUnfiled (x : Bool) (e : Change) : change511 x (false,e) = x := by rfl
theorem filingHistory :
    ofRecord511 [(true,.initial true),(true,.amend false false),(false,.deletePerson)] = true ∧
    ofRecord511 [(true,.initial514 true),(true,.deletePerson)] = false ∧
    ofRecord511 [(true,.initial false),(true,.amend false true)] = true := by decide
theorem indexInvariance (x : Bool) : effective517 x true = effective517 x false := by rfl
theorem errorNotCure : effective517 false false = false ∧ effective517 true false = true := by decide

end MA.UCCSecurity
#print axioms MA.UCCSecurity.knowingTransfer
#print axioms MA.UCCSecurity.partialReliance
#print axioms MA.UCCSecurity.relianceCap
#print axioms MA.UCCSecurity.deliveryRequired
#print axioms MA.UCCSecurity.noAutomaticSubordination
#print axioms MA.UCCSecurity.instructionsAlone
#print axioms MA.UCCSecurity.setoffDistinction
#print axioms MA.UCCSecurity.demandNotSame
#print axioms MA.UCCSecurity.independentGround
#print axioms MA.UCCSecurity.permissionOnly
#print axioms MA.UCCSecurity.unchangedUnfiled
#print axioms MA.UCCSecurity.filingHistory
#print axioms MA.UCCSecurity.indexInvariance
#print axioms MA.UCCSecurity.errorNotCure
