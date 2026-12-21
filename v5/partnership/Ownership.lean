import Std
namespace MAPartner
inductive Subject where
  | specific | share | management | outsiderProperty
  deriving DecidableEq
def recognized24 (member : Bool) (s : Subject) := member && s != .outsiderProperty
def personal26 (s : Subject) := s == .share
def share26 (profits surplus : Nat) := (profits,surplus)
def default18 (amount persons : Nat) : Option (Nat × Nat) :=
  if persons < 2 then none else some (amount,persons)
def ordinaryVote18 (count yes : Nat) (violatesAgreement : Bool) :=
  count ≥ 2 && yes ≤ count && (if violatesAgreement then yes == count else 2 * yes > count)
def possession25 (partnershipUse defaultEntitlement allConsent : Bool) :=
  if partnershipUse then defaultEntitlement else allConsent
def specificAssignment25 (allSameRights : Bool) := allSameRights
def attachment25 (firmClaim : Bool) := firmClaim
def specialExemptionBar25 (attachment firmDebt : Bool) := attachment && firmDebt
inductive Vests where
  | representative | survivors
  deriving DecidableEq
def death25 (last : Bool) := if last then Vests.representative else .survivors
def inheritedUse25 (partnershipPurpose : Bool) := partnershipPurpose
def individualCharge28 (applicationToSuperiorCourt judgmentCreditor : Bool) (outstanding interest : Nat) :=
  if applicationToSuperiorCourt && judgmentCreditor then outstanding + interest else 0
theorem distinctRights : recognized24 true .management = true ∧ personal26 .management = false ∧
    personal26 .share = true ∧ specificAssignment25 false = false ∧
    attachment25 false = false ∧ individualCharge28 true true 12 2 = 14 := by decide
theorem residualShares : default18 101 2 = some (101,2) ∧ ordinaryVote18 3 2 false = true ∧
    ordinaryVote18 3 2 true = false := by decide
theorem deathUse : death25 true = .representative ∧ inheritedUse25 false = false ∧
    possession25 false true true = true := by decide

structure Change where
  relationshipChanged : Bool := true
  becauseSomeoneStoppedCarryingOn : Bool := false
  stoppedWindingOnly : Bool := false
  conveyedInterest : Bool := false
  termEnded : Bool := false
  noDefinedTermOrProject : Bool := false
  expressWillOfOne : Bool := false
  allEligibleExpressWill : Bool := false
  goodFaithExpulsionUnderAgreement : Bool := false
  unlawful : Bool := false
  death : Bool := false
  bankruptcy : Bool := false
  decree32 : Bool := false
def dissolves29 (x : Change) := x.relationshipChanged && x.becauseSomeoneStoppedCarryingOn
def permitted31 (x : Change) := x.termEnded || (x.noDefinedTermOrProject && x.expressWillOfOne) ||
    x.allEligibleExpressWill || x.goodFaithExpulsionUnderAgreement
def other31 (x : Change) := x.unlawful || x.death || x.bankruptcy || x.decree32
def contrary31 (x : Change) := !permitted31 x && !other31 x && x.expressWillOfOne
def dissolution (x : Change) := dissolves29 x || permitted31 x || other31 x || contrary31 x
inductive Stage where
  | operating | winding | terminated
  deriving DecidableEq
def phase30 (x : Change) (completed : Bool) :=
  if !dissolution x then Stage.operating else if completed then .terminated else .winding
def continues30 (x : Change) (completed : Bool) := phase30 x completed != .terminated
def assigneeProfit27 (assigned : Bool) (contractAmount assignorEntitled : Nat) :=
  if assigned then min contractAmount assignorEntitled else 0
def assigneeInterferenceBar (x : Change) (agreement : Bool) :=
  x.conveyedInterest && !dissolution x && !agreement
def assigneeMayDemand27 (x : Change) (fromDate : Nat) (lastAgreed : Option Nat) : Option Bool :=
  if !(x.conveyedInterest && dissolution x) then some false else lastAgreed.map (fun d => decide (d ≤ fromDate))
def terminatedAuthority33 (x : Change) (necessaryWinding completePrior amongPartners
    byPartnerAct rule34 rule35 : Bool) :=
  dissolution x && !necessaryWinding && !completePrior &&
    (if amongPartners then !(byPartnerAct || x.death || x.bankruptcy) || rule34 else rule35)
def mayWind37 (nonWrongfulPartner repOfSolventLast : Bool) (agreement : Option Bool) :=
  agreement.getD (nonWrongfulPartner || repOfSolventLast)
def courtWind37 (partner rep assignee causeShown : Bool) := (partner || rep || assignee) && causeShown
def discharge36 (dissolved agreement creditorKnows agreementInferred assumption
    creditorKnowsAssumption agreedMaterialChange : Bool) :=
  (dissolved && (agreement || (creditorKnows && agreementInferred))) ||
  (assumption && creditorKnowsAssumption && agreedMaterialChange)
theorem changeVsWinding : dissolves29 {stoppedWindingOnly := true} = false ∧
    phase30 {becauseSomeoneStoppedCarryingOn := true} false = .winding ∧
    continues30 {death := true} false = true ∧ continues30 {death := true} true = false := by decide
theorem noPrematureTermination (x : Change) : continues30 x false = true := by
  unfold continues30 phase30
  split <;> decide
theorem prematureDeparture : contrary31 {expressWillOfOne := true} = true ∧
    dissolution {expressWillOfOne := true} = true ∧
    contrary31 {expressWillOfOne := true,noDefinedTermOrProject := true} = false := by decide
theorem assignmentOnly : dissolution {conveyedInterest := true} = false ∧
    assigneeInterferenceBar {conveyedInterest := true} false = true ∧
    assigneeProfit27 true 100 70 = 70 := by decide
theorem accountingLimit : assigneeMayDemand27 {death := true,conveyedInterest := true} 7 (some 8) = some false ∧
    assigneeMayDemand27 {death := true,conveyedInterest := true} 8 none = none := by decide
theorem windingExceptions : terminatedAuthority33 {death := true} true false true false true true = false ∧
    mayWind37 false false none = false ∧ courtWind37 false false true true = true := by decide
theorem debtRemains : discharge36 true false true false false false false = false ∧
    discharge36 true false true true false false false = true := by decide
structure Rescission where
  rescinded : Bool := true
  entitled : Bool := true
  partyFraud : Bool := false
  partyMisrepresentation : Bool := true
  purchase : Nat := 50
  capital : Nat := 30
  advances : Nat := 20
  property : Nat := 130
  thirdOutstanding : Nat := 80
  paidFirmLiabilities : Nat := 40
  firmObligations : Nat := 180
def qualifies39 (x : Rescission) := x.rescinded && x.entitled && (x.partyFraud || x.partyMisrepresentation)
def secured39 (x : Rescission) :=
  if qualifies39 x then min (x.purchase+x.capital+x.advances) (x.property-x.thirdOutstanding) else 0
def subrogation39 (x : Rescission) :=
  if qualifies39 x && x.thirdOutstanding == 0 then x.paidFirmLiabilities else 0
def indemnity39 (x : Rescission) (guiltyParty : Bool) :=
  if qualifies39 x && guiltyParty then x.firmObligations else 0
-- Default §40(b) settlement order only. Secured rights and §39 are tracked separately.
def waterfall40 (available third partnerOther capital profits : Nat) :=
  (min available third, min (available-third) partnerOther,
    min (available-third-partnerOther) capital,min (available-third-partnerOther-capital) profits)
theorem outsidersFirst : secured39 {} = 50 ∧ subrogation39 {} = 0 ∧ indemnity39 {} true = 180 ∧
    subrogation39 {thirdOutstanding := 0} = 40 ∧ waterfall40 130 80 40 60 70 = (80,40,10,0) := by decide
theorem noLienIfShort (x : Rescission) (h : x.property ≤ x.thirdOutstanding) :
    secured39 x = 0 := by unfold secured39; split <;> omega
theorem rescissionNecessary : secured39 {rescinded := false} = 0 ∧
    indemnity39 {} false = 0 ∧ subrogation39 {entitled := false,thirdOutstanding := 0} = 0 := by decide
end MAPartner
#print axioms MAPartner.distinctRights
#print axioms MAPartner.residualShares
#print axioms MAPartner.deathUse
#print axioms MAPartner.changeVsWinding
#print axioms MAPartner.noPrematureTermination
#print axioms MAPartner.prematureDeparture
#print axioms MAPartner.assignmentOnly
#print axioms MAPartner.accountingLimit
#print axioms MAPartner.windingExceptions
#print axioms MAPartner.debtRemains
#print axioms MAPartner.outsidersFirst
#print axioms MAPartner.noLienIfShort
#print axioms MAPartner.rescissionNecessary
