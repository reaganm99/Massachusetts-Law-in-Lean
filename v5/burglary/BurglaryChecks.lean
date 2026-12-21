import BurglaryTerms
namespace MABurglar
open V

-- Fully enumerated test records only. Unspecified production facts default
-- to undetermined, not to no.
def timeAt (t : Nat) : Option Solar := some ⟨1000,1720,t⟩
def ex (facts : List F) (b : Nat := 1100) (e : Nat := 1101) : Event :=
  ⟨fun f => check (facts.contains f), timeAt b, timeAt e, none⟩
def dwelling : List F := [.dwellingOfAnother,.breaking,.entered]
def initial : List F := dwelling ++ [.breakThenEntry,.felonyIntentDuringBreakEntry]
def later : List F := dwelling ++ [.enteredThenBreak,.felonyIntentAtInitialEntry]
def weaponCase : List F := initial ++ [.occupantAtEntry,.dangerousAtBreakOrEntry]
def gun : List F := weaponCase ++ [.armedWithItemDuringOffense,.qualifyingDevice]
def mixed := ex (.prior14Other :: gun)
def previous := ex (.prior14Firearm :: gun)
def term (months : Nat) : Disposition := ⟨.stateMonths months,no,no⟩
def property : List F := [.specifiedProperty,.derivedFromSameCrime,.control,.lawfulOwnerRequest,
  .failedToDeliver,.ableToDeliver]
def principal : List F := .convictionPrincipal :: property
def bird : List F := [.buildingOrEnclosure,.livePoultryKept,.intentLarceny,.entered]
def workflow : List F := [.suitablePlace,.complaintWarrantProcessPending]
def implementFacts : List F := [.knowingPossession,.reasonableSuitability,.knowsSuitability,
  .targetListedOrDepository,.intendedPersonalUse,.intendedOtherCrime]
def multi (n : Nat) : Event :=
  {ex [.masterKey,.knowingPossession,.intendedVehicleTheft] with keyDesignCount := some n}
def site : List F := [.withoutRight,.remains,.anotherListedPremises]
def ban : List F := site ++ [.lawfulController,.directBan]
def signs : List F := site ++ [.lawfulController,.postedBan,.distinctSign,.reasonablePosition]
def holding : List F := [.residentialTenantOrOccupant,.initiallyRightful,.terminatedOrAlleged]

theorem and_yes (a b : V) : a ⋏ b = yes ↔ a = yes ∧ b = yes := by
  cases a <;> cases b <;> decide
theorem and_no (a : V) : a ⋏ no = no := by cases a <;> decide
theorem shared_required (x : Event) (h : aggravated x = yes) : common x = yes := by
  exact ((and_yes _ _).mp h).1
theorem distinction (x : Event) (h : aggravated x = yes) : unarmed x = no := by
  simp only [aggravated,and_yes] at h
  rw [unarmed,h.2.2]
  exact and_no _
theorem not_exhaustive :
    let x := ex (.dangerousAtBreakOrEntry :: initial)
    common x = yes ∧ aggravated x = no ∧ unarmed x = no := by decide
theorem unknown_not_exculpatory :
    aggravated {} = undetermined ∧ unarmed {} = undetermined ∧ offense21 {} = undetermined ∧
    poultry {} = undetermined ∧ offense49 {} = undetermined ∧ trespass {} = undetermined := by decide
theorem solar_start : night (timeAt 1059) = no ∧ night (timeAt 1060) = undetermined ∧
    night (timeAt 1061) = yes := by decide
theorem solar_end : night (timeAt 1659) = yes ∧ night (timeAt 1660) = undetermined ∧
    night (timeAt 1661) = no ∧ night none = undetermined := by decide
theorem sequence : common (ex initial 1059 1100) = no ∧ common (ex later 1100 1059) = yes ∧
    common (ex (.enteredThenBreak :: dwelling) 1100 1059) = no := by decide
theorem second_route :
    let x := ex (.actualAssaultLawfulInside :: later) 1100 1059
    forward x = no ∧ applies x 1525 = yes := by decide
theorem mitchell :
    let x := ex (initial ++ [.lawfulArrivalDuringStay,.actualAssaultLawfulInside])
    instantOnly x = no ∧ aggravated x = yes ∧ weapon x = no ∧ unarmed x = no := by decide
theorem no_overlap :
    let x := ex (initial ++ [.arrivalOnlyAfterDeparture,.becameDangerouslyArmedInside])
    aggravated x = no := by decide
theorem arms_inside :
    applies (ex (initial ++ [.occupantAtEntry,.becameDangerouslyArmedInside])) 1525 = yes := by decide
theorem possession_not_assumed : aggravated (ex (.occupantAtEntry :: initial)) = no ∧
    applies (ex (.occupantAtEntry :: initial)) 1529 = yes := by decide
theorem antique_item : applies (ex (.antique :: gun)) 1527 = no ∧
    applies (ex (.permanentlyInoperable :: gun)) 1525 = yes ∧
    firearm (ex [.qualifyingUnfinished,.armedWithItemDuringOffense]) = yes := by decide
theorem enhancement_needs_base : firearm (ex [.qualifyingDevice,.armedWithItemDuringOffense]) = yes ∧
    applies (ex [.qualifyingDevice,.armedWithItemDuringOffense]) 1527 = no := by decide
theorem repeat_weapon : applies (ex (.prior14Other :: weaponCase)) 1526 = yes ∧
    applies (ex gun) 1527 = yes ∧ applies previous 1528 = yes := by decide
theorem prior_asymmetry : applies (ex (.prior15 :: weaponCase)) 1525 = yes ∧
    suspensionProbationBar (ex (.prior15 :: weaponCase)) = no ∧
    applies (ex (.prior14Other :: initial)) 1530 = yes ∧
    applies (ex (.prior15 :: initial)) 1530 = yes := by decide
theorem ordinary_floor : sanction (.stateMonths 119) 1525 = no ∧
    sanction (.stateMonths 120) 1526 = yes ∧ sanction .life 1525 = yes ∧
    sanction (.houseMonths 120 0) 1525 = no := by decide
theorem gun_floor : sanction (.stateMonths 179) 1527 = no ∧
    sanction (.stateMonths 180) 1527 = yes ∧ sanction (.stateMonths 239) 1528 = no ∧
    sanction (.stateMonths 240) 1528 = yes ∧ sanction .life 1528 = yes := by decide
theorem fifteen_floor : sanction (.stateMonths 59) 1529 = yes ∧
    sanction (.stateMonths 59) 1530 = no ∧ sanction (.stateMonths 60) 1530 = yes ∧
    sanction (.stateMonths 240) 1530 = yes ∧ sanction (.stateMonths 241) 1529 = no ∧
    sanction .life 1530 = no := by decide
theorem repeat_restriction :
    rowCandidate previous ⟨.stateMonths 240,no,yes⟩ 1528 = no ∧
    rowCandidate previous ⟨.stateMonths 240,yes,no⟩ 1528 = no ∧
    rowCandidate previous (term 240) 1528 = yes := by decide
theorem split_prior : applies mixed 1527 = undetermined ∧ applies mixed 1528 = undetermined ∧
    suspensionProbationBar mixed = yes ∧ firearmDisposition mixed (term 180) .firearmOnly = yes ∧
    firearmDisposition mixed (term 180) .all14 = no := by decide
theorem shared_answer : robustFirearm mixed (term 179) = no ∧
    robustFirearm mixed (term 180) = undetermined ∧ robustFirearm mixed (term 239) = undetermined ∧
    robustFirearm mixed (term 240) = yes ∧ robustFirearm mixed ⟨.life,no,no⟩ = yes := by decide
theorem floor_difference (m : Nat) :
    (floor14 180 (.stateMonths m) = yes ∧ floor14 240 (.stateMonths m) = no) ↔
    (180 ≤ m ∧ m < 240) := by
  simp [floor14,check]
theorem dykens : let a : Attempt := ⟨yes,yes,yes⟩
    twoAttempts a a yes = yes ∧ twoAttempts a a no = no ∧
    twoAttempts a ⟨yes,no,yes⟩ yes = no ∧ twoAttempts a a undetermined = undetermined := by decide
theorem attempt_cap : capAttempt15 (.stateMonths 61) = no ∧ capAttempt15 (.jailMonths 30 0) = yes ∧
    capAttempt15 (.houseMonths 31 0) = no := by decide
theorem property_routes : applies (ex (.robbery :: principal)) 1553 = yes ∧
    applies (ex ([.convictionAccessory,.c265s20] ++ property)) 1553 = yes ∧
    applies (ex ([.enteringBuilding,.robberyOrLarcenyPurpose] ++ principal)) 1553 = yes := by decide
theorem property_conditions :
    applies (ex (.burglary :: property)) 1553 = no ∧
    applies (ex (.burglary :: principal.erase .ableToDeliver)) 1553 = no ∧
    applies (ex (.burglary :: principal.erase .lawfulOwnerRequest)) 1553 = no ∧
    applies (ex (.burglary :: principal.erase .derivedFromSameCrime)) 1553 = no := by decide
theorem reference_ambiguity : applies (ex (.c265s18A :: principal)) 1553 = undetermined ∧
    applies (ex (.breakingAndEntering :: principal)) 1553 = undetermined ∧
    applies (ex ([.c265s18C,.burglary] ++ principal)) 1553 = yes := by decide
theorem property_sentence : sanction (.stateMonths 60) 1553 = yes ∧
    sanction (.jailMonths 24 0) 1553 = yes ∧ sanction (.houseMonths 24 5) 1553 = no := by decide
theorem poultry_routes : applies (ex bird) 1554 = yes ∧
    applies (ex bird 1020 1030) 1554 = undetermined ∧
    applies (ex (.breaking :: bird) 1020 1030) 1554 = yes ∧
    applies (ex (bird.erase .intentLarceny)) 1554 = no := by decide
theorem periods : duration (some ⟨1440,0⟩) = yes ∧ duration (some ⟨1441,0⟩) = no ∧
    duration (some ⟨1441,1⟩) = yes ∧ duration (some ⟨10,11⟩) = undetermined := by decide
theorem minutes (total sunday : Nat) (h : sunday ≤ total) :
    total - sunday ≤ 1440 ↔ total ≤ sunday + 1440 := by omega
theorem end_of_process :
    condition22 (ex (bird ++ [.poultryOwner,.suitablePlace])) (some ⟨1,0⟩) = no ∧
    condition22 (ex (bird ++ workflow ++ [.employee])) (some ⟨120,0⟩) = yes := by decide
theorem distinct_authority :
    condition22 (ex (bird ++ workflow ++ [.authorizedOfficer])) (some ⟨60,0⟩) = no ∧
    condition120 (ex (ban ++ workflow ++ [.poultryOwner,.foundCommitting])) (some ⟨60,0⟩) = no ∧
    condition120 (ex (ban ++ workflow ++ [.authorizedOfficer,.foundCommitting])) (some ⟨60,0⟩) = yes := by decide
theorem conjunction_22 : sanction (.houseMonths 24 500) 1554 = yes ∧
    sanction (.houseMonths 24 0) 1554 = no ∧ sanction (.jailMonths 24 500) 1554 = no ∧
    sanction (.fineOnly 500) 1554 = no ∧ sanction (.stateMonths 36) 1554 = yes := by decide
theorem lawful_uses : applies (ex (.lawfulUsesAlso :: implementFacts)) 1661 = yes ∧
    applies (ex (implementFacts.erase .knowsSuitability)) 1661 = no ∧
    applies (ex (implementFacts.erase .intendedPersonalUse)) 1661 = no := by decide
theorem distinct_conduct :
    implements (ex (.beginsMakingOrRepair :: implementFacts.erase .knowingPossession)) = yes ∧
    implements (ex (.intendedAllowUse :: implementFacts.erase .intendedPersonalUse)) = yes := by decide
theorem key_threshold : applies (multi 1) 1661 = no ∧ applies (multi 2) 1661 = yes ∧
    keyBranch {multi 2 with keyDesignCount := none} = undetermined := by decide
theorem conjunction_49 : sanction (.jailMonths 30 1000) 1661 = yes ∧
    sanction (.houseMonths 30 1000) 1661 = no ∧ sanction (.jailMonths 30 0) 1661 = no ∧
    sanction (.stateMonths 120) 1661 = yes := by decide
theorem actual_sight : applies (ex signs) 1769 = yes ∧
    applies (ex (signs.erase .distinctSign)) 1769 = no ∧
    applies (ex (signs.erase .reasonablePosition)) 1769 = no := by decide
theorem civil_holdover : applies (ex (holding ++ ban)) 1769 = no ∧ applies (ex ban) 1769 = yes := by decide
theorem public_speech : applies (ex (.governmentControl :: ban)) 1769 = no ∧
    applies (ex ([.governmentControl,.notMerelyProtectedExpression] ++ ban)) 1769 = yes := by decide
theorem order_evidence :
    let x := ex (site ++ [.specifiedOrderViolated,.courtGaveNoticeProved])
    noticeEvidence x = yes ∧ applies x 1769 = no ∧
    applies (ex (site ++ [.specifiedOrderViolated,.orderNoticeEstablished])) 1769 = yes := by decide
theorem days_not_month : sanction (.unspecifiedDays 30 100) 1769 = yes ∧
    sanction (.unspecifiedDays 31 0) 1769 = no ∧ sanction (.fineOnly 100) 1769 = yes ∧
    sanction (.houseMonths 1 0) 1769 = no := by decide
theorem two_floors (m : Nat) :
    agree (floor14 180 (.stateMonths m)) (floor14 240 (.stateMonths m)) =
    (if m < 180 then no else if m < 240 then undetermined else yes) := by
  by_cases h : m < 180
  · have h1 : ¬m ≥ 180 := by omega
    have h2 : ¬m ≥ 240 := by omega
    simp [floor14,check,agree,h,h1,h2]
  · have h1 : m ≥ 180 := by omega
    by_cases k : m < 240
    · have h2 : ¬m ≥ 240 := by omega
      simp [floor14,check,agree,h,k,h1,h2]
    · have h2 : m ≥ 240 := by omega
      simp [floor14,check,agree,h,k,h1,h2]
theorem impairment_unknown (x : Event) (h : weapon x = undetermined)
    (ha : x .actualAssaultLawfulInside = no) (hb : x .otherAssaultLawfulInside = no)
    (hc : common x = yes) : unarmed x = undetermined := by
  rw [unarmed,hc,aggravating,h,ha,hb]
  rfl
theorem holdover_blocks (x : Event) (h : holdover x = yes) : trespass x = no := by
  rw [trespass,h]
  have drop : ∀ v : V, opposite yes ⋏ v = no := fun _ => rfl
  simp only [drop,and_no]
theorem necessary_return (x : Event) (h : offense21 x = yes) : x .ableToDeliver = yes := by
  simp only [offense21,withholding,and_yes] at h
  exact h.2.2.2.2.2.2
theorem duration_needs_consistency (elapsed excluded : Nat) (h : excluded > elapsed) :
    duration (some ⟨elapsed,excluded⟩) = undetermined := by
  simp [duration,h]
end MABurglar
#print axioms MABurglar.and_yes
#print axioms MABurglar.and_no
#print axioms MABurglar.shared_required
#print axioms MABurglar.distinction
#print axioms MABurglar.not_exhaustive
#print axioms MABurglar.unknown_not_exculpatory
#print axioms MABurglar.solar_start
#print axioms MABurglar.solar_end
#print axioms MABurglar.sequence
#print axioms MABurglar.second_route
#print axioms MABurglar.mitchell
#print axioms MABurglar.no_overlap
#print axioms MABurglar.arms_inside
#print axioms MABurglar.possession_not_assumed
#print axioms MABurglar.antique_item
#print axioms MABurglar.enhancement_needs_base
#print axioms MABurglar.repeat_weapon
#print axioms MABurglar.prior_asymmetry
#print axioms MABurglar.ordinary_floor
#print axioms MABurglar.gun_floor
#print axioms MABurglar.fifteen_floor
#print axioms MABurglar.repeat_restriction
#print axioms MABurglar.split_prior
#print axioms MABurglar.shared_answer
#print axioms MABurglar.floor_difference
#print axioms MABurglar.dykens
#print axioms MABurglar.attempt_cap
#print axioms MABurglar.property_routes
#print axioms MABurglar.property_conditions
#print axioms MABurglar.reference_ambiguity
#print axioms MABurglar.property_sentence
#print axioms MABurglar.poultry_routes
#print axioms MABurglar.periods
#print axioms MABurglar.minutes
#print axioms MABurglar.end_of_process
#print axioms MABurglar.distinct_authority
#print axioms MABurglar.conjunction_22
#print axioms MABurglar.lawful_uses
#print axioms MABurglar.distinct_conduct
#print axioms MABurglar.key_threshold
#print axioms MABurglar.conjunction_49
#print axioms MABurglar.actual_sight
#print axioms MABurglar.civil_holdover
#print axioms MABurglar.public_speech
#print axioms MABurglar.order_evidence
#print axioms MABurglar.days_not_month
#print axioms MABurglar.two_floors
#print axioms MABurglar.impairment_unknown
#print axioms MABurglar.holdover_blocks
#print axioms MABurglar.necessary_return
#print axioms MABurglar.duration_needs_consistency
