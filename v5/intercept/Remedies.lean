import Communication
namespace MA.Intercept
def issue (sworn compliant designated probable nexus triedFailed unlikely : Bool) :=
 sworn && compliant && designated && probable && nexus && (triedFailed || unlikely)
def term (days allowed : Nat) := decide (allowed ≤ days ∧ days ≤ 30 ∧ allowed ≤ 15)
def renewal (beforeExpiry sameTarget compliant : Bool) (length termination twoAnniv : Nat) :=
 beforeExpiry && sameTarget && compliant && decide (length ≤ 15 ∧ termination ≤ twoAnniv)
def active (insidePeriod duringHours describedEvidenceAcquired : Bool) :=
 insidePeriod && duringHours && !describedEvidenceAcquired
def returnM (days : Nat) := decide (days ≤ 7)
def delayed (alleged exigent permitted specialFacts order : Bool) (days date thirdYear : Nat) :=
 alleged && exigent && permitted && (decide (days ≤ 30) || (specialFacts && order && decide (date ≤ thirdYear)))
def timelyO (arraignment served trial : Nat) :=
 decide (served = arraignment ∨ (arraignment + 30 < trial ∧ arraignment < served ∧ served + 30 ≤ trial))
def admitO (complete handDelivery : Bool) (a s t : Nat) := complete && handDelivery && timelyO a s t
def grounds (unlawful noncompliance insufficient departure illegal defective : Bool) :=
 unlawful || noncompliance || insufficient || departure || illegal || defective
def suppressedDu (unlawfulAV revealsIdentityOrExistence : Bool) :=
 (unlawfulAV,unlawfulAV && revealsIdentityOrExistence)
def civil (aggrieved coveredWrong goodFaithWarrant : Bool) := aggrieved && coveredWrong && !goodFaithWarrant
def compensatory (days actual : Nat) := max actual (max 1000 (100*days))
def recordsPublic (annualReport : Bool) := annualReport
def reportDue (firstFriday : Nat) := firstFriday + 7
theorem need : ¬ issue true true true true true false false := by decide
theorem fifteen : term 30 15 ∧ ¬ term 30 16 ∧ ¬ term 31 15 := by decide
theorem twoClocks : ¬ renewal true true true 15 100 99 ∧ ¬ renewal true true true 16 75 99 := by decide
theorem stop : ¬ active true true true ∧ returnM 7 ∧ ¬ returnM 8 := by decide
theorem serviceBoundary : admitO true true 0 0 27 ∧ ¬ admitO true true 0 1 30 ∧ admitO true true 0 1 31 := by decide
theorem du : suppressedDu true true = (true,true) := by decide
theorem civilDefense : ¬ civil true true true := by decide
theorem floor (d x : Nat) : 1000 ≤ compensatory d x ∧ x ≤ compensatory d x := by unfold compensatory; omega
theorem liquidated : compensatory 10 5 = 1000 ∧ compensatory 11 5 = 1100 := by decide
theorem jan (f : Nat) (h : 1 ≤ f) (g : f ≤ 7) : 8 ≤ reportDue f ∧ reportDue f ≤ 14 := by unfold reportDue; omega

inductive Part where | c1 | c2 | c3 | c4 | c5 deriving DecidableEq
def penalty : Part → Nat × Nat × Nat
 | .c1 => (10000,5,5)
 | .c2 => (10000,4,5)
 | _ => (5000,4,0)
def related (permits actsForOther triesForOther conspiracy conspiracyAttempt accessory : Bool) :=
 permits || actsForOther || triesForOther || conspiracy || conspiracyAttempt || accessory
def c6 (p : Part) (qualifyingRelation : Bool) :=
 if qualifyingRelation then some (penalty p) else none
theorem accessory (p : Part) : c6 p true = some (penalty p) := rfl
theorem differentiated : c6 .c1 true ≠ c6 .c3 true := by decide
theorem fineOmitted : (penalty .c2).1 = 10000 := by decide

-- 272 §§105 to 107
structure Acquisition where
 deliberate : Bool := true
 hiddenIntent : Bool := true
 definedAct : Bool := true
 classOne : Bool := true
 reasonablePrivacy : Bool := true
 classTwo : Bool := false
 statutoryLocation : Bool := true
 viewingOrAttempt : Bool := true
 reasonableNonvisibility : Bool := true
 withoutKnowledgeAndConsent : Bool := true
 age : Nat := 18
 excluded : Bool := false
def exclusion (merchantChangingRoom allEntrances interior lawfulOfficer courtAuthority : Bool) :=
 (merchantChangingRoom && allEntrances && interior) || lawfulOfficer || courtAuthority
def common (x : Acquisition) := x.deliberate && x.hiddenIntent && x.definedAct && !x.excluded
def first (x : Acquisition) := common x && x.classOne && x.reasonablePrivacy && x.withoutKnowledgeAndConsent
def covered (x : Acquisition) := common x && x.classTwo && x.statutoryLocation && x.viewingOrAttempt &&
 x.reasonableNonvisibility
def second (x : Acquisition) := covered x && x.withoutKnowledgeAndConsent
def third (x : Acquisition) := covered x && decide (x.age < 18)
def dispersed (thirdParties : Nat) := decide (thirdParties > 0)
def under31 (statutoryDisplay : Bool) := statutoryDisplay
def firstC (conjunctive : Bool) (x : Acquisition) (deliberate knows noConsent : Bool) (others : Nat) :=
 deliberate && knows && noConsent && dispersed others &&
 (if conjunctive then first x && second x else first x || second x)
def secondC (x : Acquisition) (deliberate knows : Bool) (others : Nat) :=
 deliberate && knows && third x && dispersed others
def access (connectedListedRole order : Bool) := connectedListedRole || order
def arrest (specifiedOfficer probableCause : Bool) := specifiedOfficer && probableCause
def restrain (superiorOrDistrict prosecution : Bool) := superiorOrDistrict && prosecution

theorem noticeBoth : ¬ exclusion true true false false false := by decide
theorem noGlobalDisplay :
 ¬ ∃ f : Bool → Nat → Bool, f true 0 = under31 true ∧ f true 0 = dispersed 0 := by
 rintro ⟨f,h,k⟩
 rw [h] at k
 contradiction
theorem goncalves : first {} ∧ ¬ firstC false {} true true true 0 := by decide
theorem wording : firstC false {} true true true 1 ∧ ¬ firstC true {} true true true 1 := by decide
theorem threshold : third {classTwo := true,age := 17} ∧ ¬ third {classTwo := true,age := 18} := by decide
theorem recipient (x : Acquisition) (w k : Bool) : secondC x w k 0 = false := by simp [secondC,dispersed]
theorem orderOnly : access false true ∧ ¬ access false false := by decide

def valor (knowing purpose fraudulent gainedViaRepresentation memberViaSpecifiedMeans listedMedal : Bool) :=
 knowing && purpose && fraudulent && gainedViaRepresentation && (memberViaSpecifiedMeans || listedMedal)
def fine106 (fine : Nat) := fine == 1000
def template106 (fine : Nat) := decide (fine > 0 ∧ fine ≤ 1000)
theorem falsehoodInsufficient : ¬ valor true true true false true true := by decide
theorem valorReading : template106 999 ∧ ¬ fine106 999 := by decide
inductive Source where | eight | a53 | b53 | c53 | other deriving DecidableEq
def remit (s : Source) : Nat → Nat :=
 match s with
 | .eight | .b53 | .c53 => id
 | _ => fun _ => 0
def compliant107 (s : Source) (collected sent deposited : Nat) :=
 sent == remit s collected && deposited == sent
theorem distinct (n : Nat) (h : 0 < n) : remit .a53 n ≠ remit .b53 n := by simp [remit]; omega
theorem entire (n s d : Nat) (h : compliant107 .c53 n s d = true) : d = n := by
 simp [compliant107,remit] at h
 omega

#print axioms MA.Intercept.need
#print axioms MA.Intercept.fifteen
#print axioms MA.Intercept.twoClocks
#print axioms MA.Intercept.stop
#print axioms MA.Intercept.serviceBoundary
#print axioms MA.Intercept.du
#print axioms MA.Intercept.civilDefense
#print axioms MA.Intercept.floor
#print axioms MA.Intercept.liquidated
#print axioms MA.Intercept.jan
#print axioms MA.Intercept.accessory
#print axioms MA.Intercept.differentiated
#print axioms MA.Intercept.fineOmitted
#print axioms MA.Intercept.noticeBoth
#print axioms MA.Intercept.noGlobalDisplay
#print axioms MA.Intercept.goncalves
#print axioms MA.Intercept.wording
#print axioms MA.Intercept.threshold
#print axioms MA.Intercept.recipient
#print axioms MA.Intercept.orderOnly
#print axioms MA.Intercept.falsehoodInsufficient
#print axioms MA.Intercept.valorReading
#print axioms MA.Intercept.distinct
#print axioms MA.Intercept.entire
end MA.Intercept
