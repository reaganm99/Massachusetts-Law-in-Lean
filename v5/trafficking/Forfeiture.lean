import Punishment
namespace MA265T

inductive FineSource where
  | d26c | d26d | s50 | s51 | s52 | s53 | other
def transmit54 (f : FineSource) (collected : Nat) : Nat :=
  match f with
  | .d26c | .d26d | .s50 | .s51 => collected
  | _ => 0
def money55 (exchangeOrIntended facilitatesOrIntended : Bool) :=
  exchangeOrIntended || facilitatesOrIntended
def availableForVictim (exchangeOrIntended facilitatesOrIntended restitutionOrder258B : Bool) :=
  money55 exchangeOrIntended facilitatesOrIntended && restitutionOrder258B

inductive Kind where
  | conveyance | records | financialInstrument | realty | otherValue
  deriving DecidableEq
structure Property where
  kind : Kind
  usedRelevant : Bool
  intendedRelevant : Bool
  furnishedOrPlannedExchange : Bool
  traceable : Bool
  perfectedAtFiling : Bool
  ownerKnew : Bool
  ownerShouldKnow : Bool
  commonCarrierInBusiness : Bool
  ownerOrManagerConsentingOrPrivy : Bool
  ownerProvesThirdPartyAndUnlawfulPossession : Bool

-- The use relation is type-specific under §56(a)(i)-(iv), always linked to §50 or §51.
def nexus (x : Property) :=
  x.furnishedOrPlannedExchange || x.traceable ||
    match x.kind with
    | .conveyance | .records | .financialInstrument => x.usedRelevant || x.intendedRelevant
    | .realty => x.usedRelevant
    | .otherValue => false
def protectedInterest (x : Property) := x.perfectedAtFiling &&
  (x.kind == .conveyance || x.kind == .realty)
def ownerGate (x : Property) :=
  match x.kind with
  | .conveyance => (x.ownerKnew || x.ownerShouldKnow) &&
      (!x.commonCarrierInBusiness || x.ownerOrManagerConsentingOrPrivy) &&
      !x.ownerProvesThirdPartyAndUnlawfulPossession
  | .realty => x.ownerKnew || x.ownerShouldKnow
  | _ => true
def eligible56 (x : Property) := nexus x && ownerGate x

structure Petition where
  agOrDA : Bool
  jurisdictionOverProperty : Bool
  finalJurisdictionRelated : Bool
  superior : Bool
  properMailToInterested : Bool
  daysAfterNotice : Nat
  thirdPartyClaim : Bool
  commonwealthShowsPC : Bool
def jurisdiction (p : Petition) := p.agOrDA && (p.jurisdictionOverProperty || p.finalJurisdictionRelated)
def hearingFloor (p : Petition) :=
  jurisdiction p && p.superior && p.properMailToInterested && decide (14 ≤ p.daysAfterNotice)
def shiftedBurden (p : Petition) := p.thirdPartyClaim && p.commonwealthShowsPC
def finalOrderPrerequisites (p : Petition) (x : Property) :=
  hearingFloor p && (!p.thirdPartyClaim || shiftedBurden p) && eligible56 x
def interimSeizureGate (pending request necessary probableCause : Bool) :=
  pending && request && necessary && probableCause
def saleRemainder (price reasonableExpenses : Nat) := price - reasonableExpenses
def recordsDuty (custodian disposed : Bool) := custodian || disposed
def swornReport (disposedUnderOrder : Bool) := disposedUnderOrder
def mayReferManagement (agOrDA realtyOrRelatedPersonal seizureSought : Bool) :=
  agOrDA && realtyOrRelatedPersonal && seizureSought

structure Homestead where
  principalFamilyDomicile : Bool
  secondExemption : Bool
  petition : Bool
  allowed : Bool
  awardUnder188 : Nat
def exemption (h : Homestead) :=
  if h.principalFamilyDomicile && !h.secondExemption && h.petition && h.allowed
  then h.awardUnder188 else 0
def remaining (value : Nat) (h : Homestead) := value - exemption h
def effectiveAgainst (party actualNotice adequateMemoRecorded : Bool) :=
  party || actualNotice || adequateMemoRecorded

def van : Property := ⟨.conveyance,true,false,false,false,true,false,true,true,true,false⟩
def land := {van with kind := .realty, usedRelevant := false, intendedRelevant := true}
def filing : Petition := ⟨true,true,false,true,true,14,true,true⟩
def home : Homestead := ⟨true,false,true,true,50000⟩

theorem routing (n : Nat) : transmit54 .d26d n = n ∧ transmit54 .s51 n = n ∧
    transmit54 .s53 n = 0 := by constructor <;> simp [transmit54]
theorem restitution_needs_order : money55 false true = true ∧
    availableForVictim false true false = false := by decide
theorem security_not_immunity : protectedInterest van = true ∧ eligible56 van = true := by decide
theorem carrier_gate : eligible56 {van with ownerOrManagerConsentingOrPrivy := false} = false := by decide
theorem missing_knowledge :
    eligible56 {van with ownerShouldKnow := false, commonCarrierInBusiness := false} = false := by decide
theorem stolen_car : eligible56 {van with ownerProvesThirdPartyAndUnlawfulPossession := true}
    = false := by decide
theorem intended_realty :
    eligible56 land = false ∧ eligible56 {land with traceable := true} = true := by decide
theorem interval (d : Nat) : finalOrderPrerequisites {filing with daysAfterNotice := d} van
    = true ↔ 14 ≤ d := by
  simp [finalOrderPrerequisites,hearingFloor,filing,jurisdiction,shiftedBurden,eligible56,nexus,van,ownerGate]
theorem notice_insufficient :
    finalOrderPrerequisites {filing with commonwealthShowsPC := false} van = false := by decide
theorem pretrial_separate : interimSeizureGate true true true false = false := by decide
theorem second_home (v : Nat) : remaining v {home with secondExemption := true} = v := by
  simp [remaining,exemption]
theorem conservation (v : Nat) (h : Homestead) :
    remaining v h + min v (exemption h) = v := by unfold remaining; omega
theorem notice_limits : effectiveAgainst false true false = true ∧
    effectiveAgainst false false false = false := by decide
theorem fees_before_balance : saleRemainder 1000 250 = 750 := by decide


-- c.10 §66A lists incoming categories. No priority between restitution and trust is inferred.
inductive Receipt where
  | forfeiture55 | forfeiture56 | fine50 | fine51 | fine54 | assessment272_107
  | investmentEarnings | directFine53 | other
def fund66A : Receipt → Bool
  | .directFine53 | .other => false
  | _ => true
def competingDispositions (moneyOf55 restitution258B : Bool) :=
  moneyOf55 && restitution258B && fund66A .forfeiture55
def certificate56j (judgmentOnMerits otherFinalDispositionRecorded : Bool) :=
  judgmentOnMerits || otherFinalDispositionRecorded
theorem restitution_and_fund : competingDispositions true true = true ∧
    competingDispositions true false = false := by decide
theorem distinct_source : fund66A .forfeiture56 = true ∧ fund66A .directFine53 = false := by decide
theorem certificate_on_dismissal : certificate56j false true = true := by decide

end MA265T
#print axioms MA265T.routing
#print axioms MA265T.restitution_needs_order
#print axioms MA265T.security_not_immunity
#print axioms MA265T.carrier_gate
#print axioms MA265T.missing_knowledge
#print axioms MA265T.stolen_car
#print axioms MA265T.intended_realty
#print axioms MA265T.interval
#print axioms MA265T.notice_insufficient
#print axioms MA265T.pretrial_separate
#print axioms MA265T.second_home
#print axioms MA265T.conservation
#print axioms MA265T.notice_limits
#print axioms MA265T.fees_before_balance
#print axioms MA265T.restitution_and_fund
#print axioms MA265T.distinct_source
#print axioms MA265T.certificate_on_dismissal
