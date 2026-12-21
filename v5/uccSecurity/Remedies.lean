import Std
namespace MA.UCCSecurity

/-- §9-605: two distinct negative rules. Knowledge defeats only this bar. -/
def barDebtor605 (debtorOrObligor knownStatus knownIdentity knownContact : Bool) :=
  debtorOrObligor && !(knownStatus && knownIdentity && knownContact)
def barFiler605 (securedOrLienholder filedAgainstPerson knownDebtor knownIdentity : Bool) :=
  securedOrLienholder && filedAgainstPerson && !(knownDebtor && knownIdentity)
theorem contactOnlyFirst :
    barDebtor605 true true true false = true ∧ barFiler605 true true true true = false ∧
    barFiler605 true false false false = false := by decide

/-- §9-606: entitlement under the creating statute, not filing or demand. -/
def default606 (agLien : Bool) (firstEnforceable : Option Nat) : Option Nat :=
  if agLien then firstEnforceable else none
/-- §9-612. Sequence and calendar day are different inputs. -/
inductive Notice where
  | sufficient | factQuestion
  deriving DecidableEq
def timing612 (consumer : Bool) (defaultEvent : Option Nat)
    (sentEvent sentDay earliestDay : Nat) : Notice :=
  match defaultEvent with
  | some d => if !consumer && d < sentEvent && sentDay + 10 ≤ earliestDay then .sufficient else .factQuestion
  | none => .factQuestion
theorem entitlementControls : default606 true (some 12) = some 12 ∧
    default606 true none = none ∧ default606 false (some 12) = none := by decide
theorem tenDay :
    timing612 false (default606 true (some 3)) 4 1 11 = .sufficient ∧
    timing612 false (some 3) 4 1 10 = .factQuestion ∧
    timing612 false (some 4) 4 1 11 = .factQuestion := by decide
theorem consumerFact (d : Option Nat) (s x y : Nat) :
    timing612 true d s x y = .factQuestion := by cases d <;> simp [timing612]

/-- §9-617(a,b). Noncompliance cannot alone defeat the good faith rule.
    Non-good-faith without compliance is not automatically a §9-617(c) finding.
    freeElsewhere is only for unresolved cases. -/
inductive SaleEffect where
  | outside | freeListed | subjectAll | review
  deriving DecidableEq
def disposition617 (securedDisposition afterDefault value goodFaith articleOK judicialOK : Bool)
    (freeElsewhere : Option Bool) : SaleEffect :=
  if !(securedDisposition && afterDefault) then .outside
  else if value && (goodFaith || (articleOK && judicialOK)) then .freeListed
  else match freeElsewhere with
  | none => .review
  | some true => .freeListed
  | some false => .subjectAll
inductive Interest where
  | debtorRights | disposingSI | disposingAgLien | subordinateLienOrSI | senior | subordinateOther
  deriving DecidableEq
inductive Result where
  | transfer | discharge | terminate | subjectTo | undecided
  deriving DecidableEq
def effects617 (outcome : SaleEffect) (interest : Interest) : Result :=
  match outcome, interest with
  | .freeListed, .debtorRights => .transfer
  | .freeListed, .disposingSI | .freeListed, .subordinateLienOrSI => .discharge
  | .subjectAll, .subordinateOther => .undecided
  | .subjectAll, _ => .subjectTo
  | _, _ => .undecided

theorem goodFaithProtection (a j : Bool) :
    disposition617 true true true true a j none = .freeListed := by simp [disposition617]
theorem saleLimits :
    effects617 .freeListed .senior = .undecided ∧ effects617 .freeListed .subordinateLienOrSI = .discharge ∧
    disposition617 true true true false false true none = .review ∧
    effects617 (disposition617 true true true false false true (some false)) .disposingAgLien = .subjectTo := by decide

/-- §9-620 as a gate to §9-622. All dates have already been classified
    for applicable objection windows. The 60% denominator is cash price
    for PMSI and secured principal for non-PMSI. -/
def mustDispose620 (possessed consumerGoods : Bool) (paid basis : Nat) : Bool :=
  possessed && consumerGoods && decide (0 < basis ∧ 3 * basis ≤ 5 * paid)
structure Acceptance where
  consumerTransaction : Bool
  consumerGoods : Bool
  debtorInPossessionWhenConsenting : Bool
  partialSatisfaction : Bool
  authenticatedAgreementAfterDefault : Bool
  eligibleFullProposalAfterDefault : Bool
  debtorObjectionWithin20 : Bool
  securedPartyAuthOrProposal : Bool
  timelyThirdPartyObjection : Bool
  mustDispose : Bool
  waiver624 : Bool
def debtorConsent620 (a : Acceptance) :=
  a.authenticatedAgreementAfterDefault ||
    (!a.partialSatisfaction && a.eligibleFullProposalAfterDefault && !a.debtorObjectionWithin20)
def acceptanceGate620 (a : Acceptance) :=
  a.securedPartyAuthOrProposal && debtorConsent620 a && !a.timelyThirdPartyObjection &&
  !(a.consumerTransaction && a.partialSatisfaction) &&
  !(a.consumerGoods && a.debtorInPossessionWhenConsenting) && (!a.mustDispose || a.waiver624)

/-- §9-622. Acceptance must already be effective. A failure unrelated to
    effectiveness is not an exception to (b). -/
def effects622 (effectiveAcceptance _otherCompliance : Bool) (interest : Interest) : Result :=
  if !effectiveAcceptance then .undecided else
  match interest with
  | .debtorRights => .transfer
  | .disposingSI | .disposingAgLien | .subordinateLienOrSI => .discharge
  | .subordinateOther => .terminate
  | .senior => .undecided
def remaining622 (effective : Bool) (obligation consented : Nat) : Option Nat :=
  if effective && consented ≤ obligation then some (obligation - consented) else none

theorem partialConsumerBlocked (a : Acceptance) (h : a.consumerTransaction = true)
    (p : a.partialSatisfaction = true) : acceptanceGate620 a = false := by simp [acceptanceGate620,h,p]
theorem sixtyPercent : mustDispose620 true true 59 100 = false ∧
    mustDispose620 true true 60 100 = true := by decide
theorem fullOnlySilence : debtorConsent620 ⟨false,false,false,false,false,true,false,true,false,false,false⟩ = true ∧
    debtorConsent620 ⟨false,false,false,true,false,true,false,true,false,false,false⟩ = false := by decide
theorem consentExtent (obligation amount : Nat) (h : amount ≤ obligation) :
    remaining622 true obligation amount = some (obligation - amount) := by simp [remaining622,h]
theorem dischargeSurvives (c : Bool) : effects622 true c .subordinateOther = .terminate ∧
    effects622 true c .subordinateLienOrSI = .discharge := by simp [effects622]
theorem noAcceptance :
    remaining622 false 100 40 = none ∧ remaining622 true 100 40 = some 60 ∧
    effects622 false false .subordinateLienOrSI = .undecided := by decide

/-- §§9-801, 803–805. Effective date 2013-07-01. Dates are validated
    chronological ordinals. Supply one-year endpoint externally. -/
inductive Continuity where
  | outside | immediate | special805 | conditionMet | conditionFailed | openWindow | review
  deriving DecidableEq
def continued803 (previouslyPerfected attachmentAtEffective perfectionAtEffective
    exception805 windowClosed : Bool) (effective lastDay : Nat) (cure : Option Nat) : Continuity :=
  if !previouslyPerfected then .outside
  else if perfectionAtEffective then if attachmentAtEffective then .immediate else .review
  else if exception805 then .special805
  else match cure with
    | some t => if t ≤ effective then .review
                else if t ≤ lastDay then .conditionMet else .conditionFailed
    | none => if windowClosed then .conditionFailed else .openWindow
def newly804 (previouslyUnperfected : Bool) (effective : Nat) (requirements : Option Nat) : Option Nat :=
  if !previouslyUnperfected then none else requirements.map (max effective)
def ordinaryExpiry805 (filedInMA : Bool) (oldExpiry june30_2018 : Nat) : Nat :=
  if filedInMA then oldExpiry else min oldExpiry june30_2018

theorem anniversary : continued803 true true false false true 10 375 (some 375) = .conditionMet ∧
    continued803 true true false false true 10 375 (some 376) = .conditionFailed ∧
    continued803 true true false true true 10 375 (some 376) = .special805 := by decide
theorem noRetroactive804 (e t : Nat) (h : t ≤ e) :
    newly804 true e (some t) = some e := by simp [newly804,Nat.max_eq_left h]
theorem delayed804 (e t : Nat) (h : e ≤ t) :
    newly804 true e (some t) = some t := by simp [newly804,Nat.max_eq_right h]
theorem separatePaths :
    continued803 false true true false true 10 375 none = .outside ∧
    newly804 false 10 (some 9) = none ∧
    ordinaryExpiry805 false 58 41 = 41 ∧ ordinaryExpiry805 true 58 41 = 58 := by decide

end MA.UCCSecurity
#print axioms MA.UCCSecurity.contactOnlyFirst
#print axioms MA.UCCSecurity.entitlementControls
#print axioms MA.UCCSecurity.tenDay
#print axioms MA.UCCSecurity.consumerFact
#print axioms MA.UCCSecurity.goodFaithProtection
#print axioms MA.UCCSecurity.saleLimits
#print axioms MA.UCCSecurity.partialConsumerBlocked
#print axioms MA.UCCSecurity.sixtyPercent
#print axioms MA.UCCSecurity.fullOnlySilence
#print axioms MA.UCCSecurity.consentExtent
#print axioms MA.UCCSecurity.dischargeSurvives
#print axioms MA.UCCSecurity.noAcceptance
#print axioms MA.UCCSecurity.anniversary
#print axioms MA.UCCSecurity.noRetroactive804
#print axioms MA.UCCSecurity.delayed804
#print axioms MA.UCCSecurity.separatePaths
