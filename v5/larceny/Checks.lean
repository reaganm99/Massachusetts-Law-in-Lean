import Larceny
namespace MALarceny.Tests
open MALarceny
def item : Act := ⟨some .check,yes,yes,yes,no,no,no⟩
def independent : Merits := ⟨no,no,no,yes,yes,yes,no,no⟩
def disputed : Merits := {independent with knewOfInsufficiency := none, intentToDefraud := none}
def attempt : Merits := {independent with gotMoneyByAct := no}
def dishonor : Evidence := ⟨yes,yes,yes,yes,.notSettledThroughEndOfDay 2⟩
def demand : Demand := ⟨yes,yes,yes,yes,yes,yes,yes,some 10⟩
def civil : Civil := ⟨no,yes,demand,yes,.notSettledThroughEndOfDay 30⟩
def normal (n : Nat) : Referral := ⟨yes,yes,yes,some n,no⟩
def pretense : Deception := ⟨yes,yes,yes,yes,yes,yes,yes,[]⟩
def trick : Trick := ⟨no,no,no,no,yes,yes,yes,yes⟩

theorem thirtyFourReliance (d : Deception) (h : d.actualReliance = no) : section34 d = no := by
 have absorb (a : T) : both a no = no := by
   cases a with
   | none => rfl
   | some b => cases b <;> rfl
 have left (a : T) : both no a = no := by
   cases a with
   | none => rfl
   | some b => cases b <;> rfl
 simp only [section34,induced,every,List.foldr,h,left,absorb]
theorem partingCanBeBenefit :
    section34 {pretense with propertyAnyKind := no,benefits := [.extension yes]} = yes := by decide
theorem written33NotAutomatic :
    section34 {pretense with propertyAnyKind := no,benefits := [.credit .bank]} = yes ∧
    credit33 .bank yes no yes yes = no := by decide
theorem creditProviderLimit : eligibleBenefit (.credit .other) = no ∧
    eligibleBenefit (.credit .mortgageLender255E) = yes := by decide
theorem benefits33 :
    eligibleBenefit (.instrument yes yes) = yes ∧ eligibleBenefit (.contract no yes) = no ∧
    eligibleBenefit (.security yes yes) = yes := by decide
theorem computingContrast :
    computing33A (.computing no yes yes yes) yes no yes no yes = yes ∧
    section34 {pretense with propertyAnyKind := no,causalParting := no,benefits := [.computing no yes yes yes]} = no := by decide
theorem subscriptionLimit : eligibleBenefit (.computing yes no yes no) = no ∧
    eligibleBenefit (.computing yes no yes none) = none := by decide
theorem meansAttachment :
    let t := {trick with game := yes,trickOrOther := no,cardsOrImplementsOrInstruments := no}
    section75 t .residualOnly = yes ∧ section75 t .allMeans = no ∧ agreed75 t = none := by decide
theorem meansBoth : agreed75 trick = yes ∧ agreed75 {trick with fraud := no} = no := by decide

theorem missedIff (d n : Nat) : missed d (.settled n) = yes ↔ d < n := by simp [missed,yes]
theorem twoDayBoundary : missed 2 (.settled 2) = no ∧ missed 2 (.settled 3) = yes ∧
    missed 2 (.notSettledThroughEndOfDay 1) = none := by decide
theorem feesRequired :
    documentedPayment 20000 150 25 ⟨2,yes,20000,150,24⟩ = .unknown ∧
    documentedPayment 20000 150 25 ⟨2,yes,20000,150,25⟩ = .settled 2 := by exact ⟨rfl,rfl⟩
theorem noticeAndParty : asPrinted item {dishonor with noticeOfDishonorReceived := none} = none ∧
    asPrinted item {dishonor with againstMakerOrDrawer := no} = no ∧
    asPrinted item {dishonor with refusedByDrawee := no} = no := by decide
theorem cureBlocksTextOnly :
    let e := {dishonor with totalToHolderIncludingCostsAndProtest := .settled 2}
    asPrinted item e = no ∧ (assess37 item independent e no).1 = yes := by decide
theorem printedCounterexample :
    statutoryShortcut .printedOnly item dishonor = yes ∧
    statutoryShortcut .littlesApplies item dishonor = no ∧
    (assess37 item disputed dishonor no).1 = none := by decide
theorem printedContestation :
    contest .printedOnly item dishonor no = .textOnlyUncontested ∧
    contest .printedOnly item dishonor yes = .textOnlyContested := by decide
theorem littlesExclusion (a : Act) (e : Evidence) :
    statutoryShortcut .littlesApplies a e = no := by rfl
theorem silentDefenseNeverEstablishes (a : Act) (e : Evidence) (c : T) :
    contest .littlesApplies a e c = .unavailable := by rfl
theorem noAutomaticImputation (a : Act) (m : Merits) (e f : Evidence) (p q : T) :
    assess37 a m e p = assess37 a m f q := by rfl
theorem mutuallyExclusive (a : Act) (m : Merits) :
    ¬ (completed37 a m = yes ∧ attemptOnly37 a m = yes) := by
 unfold completed37 attemptOnly37
 generalize conduct37 a m = c
 generalize obtained m = b
 have values (t : T) : t = none ∨ t = yes ∨ t = no := by
   cases t with
   | none => exact .inl rfl
   | some v => cases v <;> simp [yes,no]
 rcases values c with rfl|rfl|rfl <;> rcases values b with rfl|rfl|rfl <;> decide
theorem missingReceipt : completed37 item {attempt with gotServicesByAct := none} = none ∧
    attemptOnly37 item {attempt with gotServicesByAct := none} = none := by decide
theorem serviceCompletes : completed37 item {attempt with gotServicesByAct := yes} = yes := by decide
theorem alternativeActs :
   completed37 {item with kind := some .draft,made := no,uttered := yes} independent = yes ∧
   completed37 {item with kind := some .order,made := no,delivered := yes} independent = yes ∧
   completed37 {item with kind := some .other} independent = no := by decide
theorem adequateCredit :
    completed37 item {independent with paymentArrangementOrUnderstanding := yes,creditCoversShortfall := yes} = no ∧
    completed37 item {independent with paymentArrangementOrUnderstanding := yes,creditCoversShortfall := none} = none := by decide
theorem noRefusalElement :
    asPrinted item {dishonor with refusedByDrawee := no} = no ∧ completed37 item independent = yes := by decide
theorem attemptsSeparated :
    attemptOptions item attempt yes = some ⟨30,true,true⟩ ∧ attemptOptions item attempt none = none ∧
    route37 item attempt (normal 120001) = none := by decide

theorem civilForm :
    validDemand demand = yes ∧ validDemand {demand with returnReceiptRequested := no} = no ∧
    validDemand {demand with deliveredByRegularMail := no} = no ∧
    validDemand {demand with deliveredByCertifiedMail := no} = no ∧
    validDemand {demand with spanish := no} = no ∧
    validDemand {demand with smallestTypePoints := some 9} = no := by decide
theorem thirtyDayBoundary :
    liable40A item {civil with faceAmountPaidAfterDemand := .settled 30} = no ∧
    liable40A item {civil with faceAmountPaidAfterDemand := .settled 31} = yes ∧
    liable40A item {civil with faceAmountPaidAfterDemand := .notSettledThroughEndOfDay 29} = none := by decide
theorem noCancellationInference :
    liable40A item {civil with refusedBecauseInsufficientDeposit := no} = no ∧
    asPrinted item dishonor = yes := by decide
theorem civilWithoutCriminal :
    liable40A item civil = yes ∧ completed37 item {independent with intentToDefraud := no} = no := by decide
theorem criminalWithoutCivil :
    completed37 item independent = yes ∧
    liable40A item {civil with demand := {demand with english := no}} = no := by decide
theorem distinctClocks : missed 2 (.settled 3) = yes ∧ missed 30 (.settled 3) = no := by decide
theorem civilBound (f x n : Nat) (h : award40A item civil f x = some n) :
    f + 10000 ≤ n ∧ n ≤ f + 50000 := by
 unfold award40A at h
 split at h
 · rename_i test
   simp only [Bool.and_eq_true, decide_eq_true_eq] at test
   have eq : f + x = n := Option.some.inj h
   omega
 · contradiction
theorem civilEdges :
    award40A item civil 30000 9999 = none ∧ award40A item civil 30000 10000 = some 40000 ∧
    award40A item civil 30000 50000 = some 80000 ∧ award40A item civil 30000 50001 = none := by decide

theorem equalityBoundary :
   route34 pretense (normal 120000) = some .lower ∧ route37 item independent (normal 120000) = some .lower ∧
   route75 trick (normal 120000) = some .lower := by decide
theorem upperBoundary :
   route34 pretense (normal 120001) = some .upper ∧ route37 item independent (normal 120001) = some .upper ∧
   route75 trick (normal 120001) = some .upper := by decide
theorem independentGate :
   route37 item independent {(normal 120001) with legalLink := none} = none ∧
   route34 pretense {(normal 120001) with noApplicableExclusion := no} = none := by decide
theorem firearmScope :
   tier30 {(normal 1) with statutoryFirearm := yes} = some .upper ∧
   route75 trick {(normal 1) with statutoryFirearm := yes} = none := by decide
theorem penaltyJoin :
   penalty30 .upper = [.state 60,.fineAndJail 2500000 24] ∧
   penalty30 .lower = [.jail 12,.fine 150000] := by decide
theorem catalogueGap (s : Source) (b : Bool) :
   matchedRows s 120000 b = [] ∧ tier30 (normal 120000) = some .lower := by cases s <;> cases b <;> decide
theorem staircaseDifference :
   matchedRows .falsePretence 5000000 true = [1611,1612] ∧
   matchedRows .byCheck 5000000 true = [1617,1618] ∧
   matchedRows .byTrick 5000000 true = [1712] ∧
   matchedRows .byTrick 5000000 false = [] := by decide
theorem noUniformTo (b : Bool) :
   ¬ ((matchedRows .falsePretence 5000000 b).length = 1 ∧
      (matchedRows .byTrick 5000000 b).length = 1) := by cases b <;> decide
theorem ordinaryEvidenceNotShortcut :
    ordinaryEvidence dishonor yes yes = yes ∧
    statutoryShortcut .littlesApplies item dishonor = no ∧
    completed37 item disputed = none := by decide
theorem witnessesSameDishonor :
    let mistaken := {independent with intentToDefraud := no,knewOfInsufficiency := no}
    asPrinted item dishonor = yes ∧
    (assess37 item independent dishonor no).1 = yes ∧
    (assess37 item mistaken dishonor no).1 = no := by decide
theorem unknownLawDoesNotPromote :
    statutoryShortcut .undetermined item dishonor = none := by decide
theorem civilTimingGap (n : Nat) :
    (missed 2 (.settled n) = yes ∧ missed 30 (.settled n) = no) ↔ 3 ≤ n ∧ n ≤ 30 := by
  simp [missed,yes,no]
  omega
theorem ordinaryHighIff (n : Nat) :
    route37 item independent (normal n) = some .upper ↔ 120000 < n := by
  have h : completed37 item independent = yes := by decide
  unfold route37 route
  rw [h]
  by_cases k : 120000 < n <;> simp [k,normal,tier30,either,every,both,yes,no]
end MALarceny.Tests
#print axioms MALarceny.Tests.thirtyFourReliance
#print axioms MALarceny.Tests.partingCanBeBenefit
#print axioms MALarceny.Tests.written33NotAutomatic
#print axioms MALarceny.Tests.creditProviderLimit
#print axioms MALarceny.Tests.benefits33
#print axioms MALarceny.Tests.computingContrast
#print axioms MALarceny.Tests.subscriptionLimit
#print axioms MALarceny.Tests.meansAttachment
#print axioms MALarceny.Tests.meansBoth
#print axioms MALarceny.Tests.missedIff
#print axioms MALarceny.Tests.twoDayBoundary
#print axioms MALarceny.Tests.feesRequired
#print axioms MALarceny.Tests.noticeAndParty
#print axioms MALarceny.Tests.cureBlocksTextOnly
#print axioms MALarceny.Tests.printedCounterexample
#print axioms MALarceny.Tests.printedContestation
#print axioms MALarceny.Tests.littlesExclusion
#print axioms MALarceny.Tests.silentDefenseNeverEstablishes
#print axioms MALarceny.Tests.noAutomaticImputation
#print axioms MALarceny.Tests.mutuallyExclusive
#print axioms MALarceny.Tests.missingReceipt
#print axioms MALarceny.Tests.serviceCompletes
#print axioms MALarceny.Tests.alternativeActs
#print axioms MALarceny.Tests.adequateCredit
#print axioms MALarceny.Tests.noRefusalElement
#print axioms MALarceny.Tests.attemptsSeparated
#print axioms MALarceny.Tests.civilForm
#print axioms MALarceny.Tests.thirtyDayBoundary
#print axioms MALarceny.Tests.noCancellationInference
#print axioms MALarceny.Tests.civilWithoutCriminal
#print axioms MALarceny.Tests.criminalWithoutCivil
#print axioms MALarceny.Tests.distinctClocks
#print axioms MALarceny.Tests.civilBound
#print axioms MALarceny.Tests.civilEdges
#print axioms MALarceny.Tests.equalityBoundary
#print axioms MALarceny.Tests.upperBoundary
#print axioms MALarceny.Tests.independentGate
#print axioms MALarceny.Tests.firearmScope
#print axioms MALarceny.Tests.penaltyJoin
#print axioms MALarceny.Tests.catalogueGap
#print axioms MALarceny.Tests.staircaseDifference
#print axioms MALarceny.Tests.noUniformTo
#print axioms MALarceny.Tests.ordinaryEvidenceNotShortcut
#print axioms MALarceny.Tests.witnessesSameDishonor
#print axioms MALarceny.Tests.unknownLawDoesNotPromote
#print axioms MALarceny.Tests.civilTimingGap
#print axioms MALarceny.Tests.ordinaryHighIff
