import Std
namespace MASale
inductive OtherLaw where
  | localCertificate | otherCertificate (issuerControls : Bool)
  | consumerStatute | consumerDecision (finalAtEffectiveDate : Bool)
def applicable104 (law : OtherLaw) (otherwiseApplies : Bool) :=
  otherwiseApplies && match law with
    | .otherCertificate x | .consumerDecision x => x
    | _ => true
inductive Issue where
  | ordinary | issuer105 | later304 | later305
  deriving DecidableEq
def override104 (applies conflict : Bool) (issue : Issue) :=
  applies && conflict && issue == .ordinary
def effect104 (applies failed specifiedEffect : Bool) := applies && failed && specifiedEffect
def issuer105 (surrendered fourMonthsElapsed replacement : Bool) : Option Bool :=
  if surrendered then some false else if !replacement then some true
  else if fourMonthsElapsed then some false else none
def withinBothCaps (articleRight certificateRight : Bool) := articleRight && certificateRight
theorem conflictLimits : override104 true true .ordinary = true ∧
    override104 true true .issuer105 = false ∧ override104 true true .later304 = false ∧
    override104 true true .later305 = false ∧ effect104 true true false = false := by decide
theorem replacement : issuer105 false true false = some true ∧
    issuer105 false false true = none ∧ withinBothCaps true false = false := by decide
structure Lease where
  regular : Bool := true
  individual : Bool := true
  household : Bool := true
  netCents : Nat := 2500000
  selectsMakesSupplies : Bool := false
  acquiresInConnection : Bool := true
  contractCopyBefore : Bool := false
  conditionedOnApproval : Bool := false
  completeAccurateStatementBefore : Bool := false
  priorWriting : Bool := true
  supplierNamed : Bool := true
  selectedAndDirected : Bool := false
  rightsExplained : Bool := true
  contactAndStatementExplained : Bool := true
def consumer (x : Lease) := x.regular && x.individual && x.household && x.netCents <= 2500000
def finance (x : Lease) := !x.selectsMakesSupplies && x.acquiresInConnection &&
  (x.contractCopyBefore || x.conditionedOnApproval || x.completeAccurateStatementBefore ||
   (!consumer x && x.priorWriting && (x.supplierNamed || x.selectedAndDirected) &&
     x.rightsExplained && x.contactAndStatementExplained))
theorem consumerEdge : finance {} = false ∧ finance {netCents := 2500001} = true ∧
    finance {contractCopyBefore := true} = true := by decide
inductive Dispatch where
  | shipment (dulyGiven : Bool)
  | destination (tenderThere carrierHolds enabled : Bool)
  | stationaryBailee (acknowledged : Bool)
  | other (merchantLessor merchantSupplier received tendered : Bool)
def event219 (fin : Bool) : Dispatch → Bool
  | .shipment d | .stationaryBailee d => d
  | .destination d c e => d && c && e
  | .other l s r t => if (if fin then s else l) then r else t
inductive Bearer where
  | lessor | supplier | lessee
  deriving DecidableEq
structure Risk where
  lease : Lease := {contractCopyBefore := true}
  transferAgreement : Option Bool := none
  agreedTimeReached : Option Bool := none
  event : Dispatch := .shipment true
  rejectable : Bool := false
  cured : Bool := false
  accepted : Bool := false
def passes (x : Risk) := x.transferAgreement.getD (finance x.lease)
def allocation (x : Risk) : Bearer :=
  if !passes x then .lessor
  else if x.agreedTimeReached.isNone && x.rejectable && !x.cured && !x.accepted then
    if finance x.lease then .supplier else .lessor
  else if x.agreedTimeReached.getD (event219 (finance x.lease) x.event) then .lessee else .lessor
-- Amount that may be reallocated to lessor retroactively, or to lessee temporarily.
def revoke220 (x : Risk) (rightful : Bool) (loss insurance : Nat) :=
  if passes x && x.agreedTimeReached.isNone && rightful then loss - insurance else 0
def default220 (conform identified repudiates defaulted reasonableTime : Bool)
    (loss coverage : Nat) :=
  if conform && identified && (repudiates || defaulted) && reasonableTime then loss - coverage else 0
theorem shipmentVsDestination : allocation {} = .lessee ∧
    allocation {event := .destination true false true} = .lessor ∧
    allocation {event := .other false true false true} = .lessor ∧
    allocation {event := .stationaryBailee true} = .lessee := by decide
theorem supplierCure : allocation {rejectable := true} = .supplier ∧
    allocation {rejectable := true,cured := true} = .lessee ∧
    allocation {rejectable := true,lease := {}} = .lessor := by decide
theorem insurance : revoke220 {} true 100 60 = 40 ∧
    revoke220 {agreedTimeReached := some true} true 100 60 = 0 ∧
    default220 true true false true true 100 120 = 0 := by decide
end MASale
#print axioms MASale.conflictLimits
#print axioms MASale.replacement
#print axioms MASale.consumerEdge
#print axioms MASale.shipmentVsDestination
#print axioms MASale.supplierCure
#print axioms MASale.insurance
