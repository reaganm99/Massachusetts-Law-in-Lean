import Std
namespace MASale
inductive Heading where
  | sectionCaption | subsection | other
  deriving DecidableEq
def part107 (h : Heading) (article : Nat) : Option Bool :=
  match h with
  | .sectionCaption => some true
  | .subsection => if article == 9 then some false else none
  | .other => none
theorem captions : part107 .sectionCaption 9 = some true ∧ part107 .subsection 9 = some false ∧
    part107 .subsection 2 = none := by decide

structure Value where
  acquired : Bool := true
  bindingCredit : Bool := false
  immediatelyAvailable : Bool := true
  drawn : Bool := false
  chargeback : Bool := true
  securityForOldClaim : Bool := false
  fullOrPartialSatisfaction : Bool := false
  acceptsDeliveryOnPreexistingPurchase : Bool := false
  simpleConsideration : Bool := false
def generalValue (v : Value) := v.acquired && (v.bindingCredit || v.immediatelyAvailable ||
  v.securityForOldClaim || v.fullOrPartialSatisfaction ||
  v.acceptsDeliveryOnPreexistingPurchase || v.simpleConsideration)
def gives204 (v : Value) (article : Nat) (differentRule : Option Bool) : Option Bool :=
  if article == 3 || article == 4 || article == 5 then
    match differentRule with
    | none => none
    | some true => none
    | some false => some (generalValue v)
  else some (generalValue v)
theorem creditIndependent (v : Value) (a b : Bool) :
    generalValue {v with drawn := a,chargeback := b} = generalValue v := rfl
theorem partialValue : generalValue {immediatelyAvailable := false,fullOrPartialSatisfaction := true} = true := by decide
theorem exceptions204 : gives204 {} 3 none = none ∧ gives204 {} 3 (some false) = some true ∧
    gives204 {} 2 none = some true := by decide

-- Inputs are assessed using the nature, purpose and circumstances of the particular action.
structure Timing where
  happened : Nat := 5
  agreed : Option Nat := none
  fixesRequiredReasonableTime : Bool := false
  manifestlyUnreasonable : Bool := false
  reasonableDeadline : Option Nat := some 5
def deadline (t : Timing) :=
  if t.fixesRequiredReasonableTime && t.manifestlyUnreasonable then t.reasonableDeadline
  else t.agreed.orElse (fun _ => t.reasonableDeadline)
def seasonable (t : Timing) := (deadline t).map fun d => decide (t.happened ≤ d)
theorem agreedFirst : seasonable {agreed := some 4} = some false ∧ seasonable {} = some true := by decide
theorem invalidStandard :
    seasonable {agreed := some 4,fixesRequiredReasonableTime := true,manifestlyUnreasonable := true} =
    some true := by decide
theorem noDefaultDays : seasonable {reasonableDeadline := none} = none := by decide

def goodFaith (honest fairDealing : Bool) := honest && fairDealing
def owes304 (withinCode contractOrDuty performance enforcement _disclaimed : Bool) :=
  withinCode && contractOrDuty && (performance || enforcement)
def breach304 (owed honest fair : Bool) := owed && !goodFaith honest fair
theorem disclaimerIneffective (a b c d : Bool) : owes304 a b c d true = owes304 a b c d false := rfl
theorem objectiveProng : breach304 true true false = true := by decide

structure Document where
  dueForm : Bool := true
  namedClass : Bool := true
  otherAuthorizedOrRequired : Bool := false
  thirdPartyIssuance : Bool := false
  statementByThirdParty : Bool := false
def primaFacie (d : Document) := d.dueForm && (d.namedClass ||
  (d.otherAuthorizedOrRequired && d.thirdPartyIssuance))
def statedFacts (d : Document) := primaFacie d && d.statementByThirdParty
theorem differentSubject : primaFacie {} = true ∧ statedFacts {} = false := by decide
theorem dueFormRequired (d : Document) : primaFacie {d with dueForm := false} = false := by simp [primaFacie]

structure Trade where
  dealsKind : Bool := false
  occupationalSkill : Bool := false
  attributedSkill : Bool := false
def merchant (t : Trade) := t.dealsKind || t.occupationalSkill || t.attributedSkill
def merchants (a b : Trade) := merchant a && merchant b
theorem byIntermediary : merchants {dealsKind := true} {attributedSkill := true} = true := by decide

structure Forms where
  definite : Bool := true
  timing : Timing := {}
  writtenConfirmation : Bool := false
  sentReasonably : Bool := false
  expresslyConditional : Bool := false
  buyerRecognizes : Bool := false
  sellerRecognizes : Bool := false
def accepts207 (x : Forms) : Option Bool :=
  if x.expresslyConditional then some false
  else if x.writtenConfirmation && x.sentReasonably then some true
  else if x.definite then seasonable x.timing else some false
inductive Route where
  | writings | conduct | neither
  deriving DecidableEq
def route207 (x : Forms) := (accepts207 x).map fun ok =>
  if ok then Route.writings
  else if x.buyerRecognizes && x.sellerRecognizes then .conduct else .neither

structure Proposed where
  betweenMerchants : Bool := true
  expressLimit : Bool := false
  material : Bool := false
  priorObjection : Bool := false
  timelyAfterNotice : Bool := false
  commonWriting : Bool := false
  supplementaryCodeTerm : Bool := false
def incorporated (r : Route) (x : Proposed) : Option Bool :=
  match r with
  | .writings => some (x.betweenMerchants && !(x.expressLimit || x.material || x.priorObjection || x.timelyAfterNotice))
  | .conduct => some (x.commonWriting || x.supplementaryCodeTerm)
  | .neither => none
def openTermsNotFatal (intent sufficientRemedyBasis : Bool) := intent && sufficientRemedyBasis
def performance : Forms := {expresslyConditional := true,buyerRecognizes := true,sellerRecognizes := true}
theorem expressCondition : accepts207 performance = some false ∧ route207 performance = some .conduct := by decide
theorem needBoth : route207 {performance with buyerRecognizes := false} = some .neither := by decide
theorem confirmationIndependent :
    accepts207 {definite := false,writtenConfirmation := true,sentReasonably := true} = some true := by decide
theorem bayer : incorporated .writings {} = some true ∧ incorporated .conduct {} = some false ∧
    incorporated .conduct {supplementaryCodeTerm := true} = some true := by decide
theorem objection (p : Proposed) :
    incorporated .writings {p with timelyAfterNotice := true} = some false := by simp [incorporated]
theorem materialAlone : incorporated .writings {material := true} = some false ∧
    accepts207 {} = some true := by decide
end MASale
#print axioms MASale.captions
#print axioms MASale.creditIndependent
#print axioms MASale.partialValue
#print axioms MASale.exceptions204
#print axioms MASale.agreedFirst
#print axioms MASale.invalidStandard
#print axioms MASale.noDefaultDays
#print axioms MASale.disclaimerIneffective
#print axioms MASale.objectiveProng
#print axioms MASale.differentSubject
#print axioms MASale.dueFormRequired
#print axioms MASale.byIntermediary
#print axioms MASale.expressCondition
#print axioms MASale.needBoth
#print axioms MASale.confirmationIndependent
#print axioms MASale.bayer
#print axioms MASale.objection
#print axioms MASale.materialAlone
