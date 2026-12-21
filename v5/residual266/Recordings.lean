import Std
namespace MA266R

-- §§143–143H. Abstract legal findings only, no media content.
structure Exempt where
  entitledProfitPerformance : Bool
  broadcastTransfer : Bool
  archivalTransfer : Bool
  officerLawfulAudiovisualDuty : Bool
def secD (x : Exempt) := x.entitledProfitPerformance || x.broadcastTransfer ||
  x.archivalTransfer || x.officerLawfulAudiovisualDuty

structure Article where
  tangibleMedium : Bool
  withoutMasterOwnerConsent : Bool
  knowsNoConsent : Bool
  knowingSoundTransfer : Bool
  withPurposeSaleRentalTransport : Bool
  profitPublicPerformance : Bool
  saleOfSuchTransfer : Bool
  commercialOrPrivateGain : Bool
  recordsLivePerformance : Bool
  distributesLiveOrPossessesForListedPurpose : Bool
  knowingManufactureRentSaleTransportOrPossessionForPurpose : Bool
  conspicuousTrueTransferorName : Bool
  conspicuousTrueTransferorAddress : Bool
  exemptions : Exempt

def a (x : Article) := x.tangibleMedium && !secD x.exemptions && x.withoutMasterOwnerConsent &&
  ((x.knowingSoundTransfer && (x.withPurposeSaleRentalTransport || x.profitPublicPerformance)) ||
   (x.saleOfSuchTransfer && x.knowsNoConsent))
def b (x : Article) := x.tangibleMedium && !secD x.exemptions &&
  x.withoutMasterOwnerConsent && x.knowsNoConsent &&
  ((x.commercialOrPrivateGain && x.recordsLivePerformance) || x.distributesLiveOrPossessesForListedPurpose)
def c (x : Article) := x.tangibleMedium && !secD x.exemptions && x.commercialOrPrivateGain &&
  x.knowingManufactureRentSaleTransportOrPossessionForPurpose &&
  !(x.conspicuousTrueTransferorName && x.conspicuousTrueTransferorAddress)

inductive Clause where
  | i | ii | iii
  deriving DecidableEq, Repr
def medium (s v : Nat) := decide ((100 ≤ s ∧ s < 1000) ∨ (7 ≤ v ∧ v < 65))
def large (s v : Nat) := decide (1000 ≤ s ∨ 65 ≤ v)
-- Clause (i) supplies no express upper bound. Keep specific overlaps unresolved.
def specific (s v : Nat) : List Clause :=
  (if medium s v then [.ii] else []) ++ (if large s v then [.iii] else [])
def projected (s v : Nat) : List Clause :=
  if (specific s v).isEmpty then [.i] else specific s v
def quantity (violation : Bool) (s v : Nat) :=
  if violation then projected s v else []
def printed : Clause → Clause
  | .i => .iii
  | .ii => .ii
  | .iii => .i
structure Maxima where
  houseMonths : Nat
  stateMonths : Nat
  fine : Nat
  deriving DecidableEq
def statute : Clause → Maxima
  | .i => ⟨12,0,25000⟩
  | .ii => ⟨24,0,100000⟩
  | .iii => ⟨0,60,250000⟩

structure Theater where
  primaryMotionPictureVenue : Bool
  showing : Bool
  knowinglyOperatesFunction : Bool
  intentUnlawfulRecording : Bool
  ownerOrLesseeConsent : Bool
  lawfulOfficerDuty : Bool
def secF (x : Theater) := x.primaryMotionPictureVenue && x.showing && x.knowinglyOperatesFunction &&
  x.intentUnlawfulRecording && !x.ownerOrLesseeConsent && !x.lawfulOfficerDuty
def sanctionsF (x : Theater) (subsequentConviction : Option Bool) :=
  if secF x then subsequentConviction.map (fun p => some (statute (if p then .iii else .ii)))
  else some none
def defenseG (falseArrestOrImprisonment theaterOrImmediateVicinity questioningOrAwaitingPolice
    reasonableManner reasonableTime authorizedPerson reasonableGroundsViolationOrAttempt : Bool) :=
  falseArrestOrImprisonment && theaterOrImmediateVicinity && questioningOrAwaitingPolice &&
  reasonableManner && reasonableTime && authorizedPerson && reasonableGroundsViolationOrAttempt
def dispositionH (convictionABCF qualifyingProperty ordered appealPending : Bool) :=
  if convictionABCF && qualifyingProperty && ordered then some appealPending else none

def noExemption : Exempt := ⟨false,false,false,false⟩
def exampleA : Article := ⟨true,true,false,true,true,false,false,false,false,false,false,true,true,noExemption⟩
def exampleB := {exampleA with
  knowingSoundTransfer := false
  knowsNoConsent := true
  commercialOrPrivateGain := true
  recordsLivePerformance := true}
def exampleC := {exampleB with
  withoutMasterOwnerConsent := false
  recordsLivePerformance := false
  knowingManufactureRentSaleTransportOrPossessionForPurpose := true
  conspicuousTrueTransferorAddress := false}
def screening : Theater := ⟨true,true,true,true,false,false⟩

theorem archival : a {exampleA with exemptions := {noExemption with archivalTransfer := true}} = false := by decide
theorem sale_no_knowledge : a {exampleA with knowingSoundTransfer := false, saleOfSuchTransfer := true} = false := by decide
theorem label_independent : c exampleC = true ∧ a exampleC = false ∧ b exampleC = false := by decide
theorem theater_exemption : secF {screening with lawfulOfficerDuty := true} = false := by decide
theorem missing_prior : sanctionsF screening none = none := by decide
theorem detention_limits : defenseG true true true true false true true = false := by decide
theorem appeal_stay : dispositionH true true true true = some true ∧
    dispositionH true true false true = none := by decide
theorem exact_overlap (s v : Nat) :
    (medium s v = true ∧ large s v = true) ↔
      (100 ≤ s ∧ s < 1000 ∧ 65 ≤ v) ∨ (1000 ≤ s ∧ 7 ≤ v ∧ v < 65) := by
  simp [medium,large]
  omega
theorem mixed_counts : projected 100 65 = [.ii,.iii] ∧ projected 1000 7 = [.ii,.iii] := by decide
theorem audiovisual : projected 0 6 = [.i] ∧ projected 0 7 = [.ii] ∧
    projected 0 64 = [.ii] ∧ projected 0 65 = [.iii] := by decide
theorem printed_match_iff (q : Clause) : statute (printed q) = statute q ↔ q = .ii := by
  cases q <;> decide
theorem repair_involution (q : Clause) : printed (printed q) = q := by cases q <;> rfl
theorem no_quantity_alone (s v : Nat) : quantity false s v = [] := by rfl

end MA266R

#print axioms MA266R.archival
#print axioms MA266R.sale_no_knowledge
#print axioms MA266R.label_independent
#print axioms MA266R.theater_exemption
#print axioms MA266R.missing_prior
#print axioms MA266R.detention_limits
#print axioms MA266R.appeal_stay
#print axioms MA266R.exact_overlap
#print axioms MA266R.mixed_counts
#print axioms MA266R.audiovisual
#print axioms MA266R.printed_match_iff
#print axioms MA266R.repair_involution
#print axioms MA266R.no_quantity_alone
