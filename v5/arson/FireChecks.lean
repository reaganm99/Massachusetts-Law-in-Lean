import FireSanctions
namespace MAFire
open T

-- Unlisted facts are false only in these finite countermodels.
def ex (xs : List Fact) (cents : Option Nat := none) (before : Option Nat := none) : Incident :=
  ⟨fun f => test (xs.contains f),cents,before⟩
def home : List Fact := [.building,.usedAsDwelling,.capableHousing]
def burn : List Fact := [.directOrCaused,.charred]
def intentional : List Fact := [.purpose,.wilful,.maliceEstablished]
def risk : List Fact := [.deliberateUnlawfulOrInjurious,.objectivePlainStrongLikelihood]
def tried : List Fact := [.attemptAct,.wilful,.maliceEstablished]
def motor : List Fact := [.motorVehicle90,.personalty,.ownTarget]
def insured : List Fact := [.fireInsuredThen,.intentInjureInsurer,.wilful]
def omission : List Fact := [.accidentalStart,.ableToExtinguish,.intentionalFailureCausingBurn]
def wood : List Fact := [.increaseFire,.reckless,.harmedStandingWoodOfOther]
def other : List Fact := [.landOther,.otherPropertyHarmed,.setFire]
def own : List Fact := [.ownLand,.allowedSpreadBeyond,.otherPropertyHarmed,.negligent]
def leave : List Fact := [.setFire,.leftWithoutFullExtinguishment]
def hazard : List Fact := [.negligent,.setFire,.propertyEndangered]
def prior : List Fact := [.actualPropertyFire,.wilful,.intentional,.withoutRight,.localAlarmInterference]
def hotel : List Fact := [.hotelOrFamilyHotel,.manager,.awareOfFireThere]
def taken : List Fact := [.conveyed,.affectedOwnersGoods,.deadlineExpired]
def jail (n : Nat) (f : Nat := 0) : Sentence := ⟨.jail,n,f,unknown⟩
def house (n : Nat) (f : Nat := 0) : Sentence := ⟨.house,n,f,unknown⟩
def prison (n : Nat) (f : Nat := 0) : Sentence := ⟨.state,n,f,unknown⟩
def fine (n : Nat) : Sentence := ⟨.none,0,n,unknown⟩

theorem and_yes (a b : T) : a ⋏ b = yes ↔ a = yes ∧ b = yes := by
  cases a <;> cases b <;> decide
theorem object_disjoint (x : Incident) (h : object1 x = yes) : object2 x = no := by
  rw [object2,h]
  rfl
theorem exclusive_on_same_target (x : Incident) (h : arson x = yes) : nonDwelling x = no := by
  have a := (and_yes _ _).mp h
  rw [nonDwelling,object_disjoint x a.1]
  rfl
theorem attempt_needs_purpose (x : Incident) (target : T) (h : attempt x target = yes) :
    x .purpose = yes := by
  simp only [attempt,and_yes] at h
  exact h.2.2.1
theorem no_auto_fallback :
    applies (ex home) 1511 = no ∧ object2 (ex home) = no := by decide
theorem unresolved : applies {} 1511 = unknown ∧ applies {} 1512 = unknown ∧
    applies {} 1519 = unknown ∧ applies {} 1524 = unknown := by decide
theorem dgx_one_target : let x := ex ([.building,.causedCapableDwellingBurn] ++ burn ++ intentional)
    short1 x = no ∧ applies x 1511 = yes ∧ applies x 1512 = no := by decide
theorem dgx_two_target : let x := ex ([.privateBuilding,.building] ++ burn ++ intentional)
    short2 x = no ∧ applies x 1512 = yes := by decide
theorem dgx_one_menu : stateOnly (fine 10000) 240 = no ∧ sanction (fine 10000) 1511 = yes ∧
    sanction (jail 30 10000) 1511 = yes ∧ sanction (house 30) 1511 = yes := by decide
theorem dgx_two_menu : stateOnly (house 30) 120 = no ∧ sanction (house 30) 1512 = yes ∧
    sanction (jail 30) 1512 = yes ∧ sanction (house 30 1) 1512 = no := by decide
theorem pfeiffer_qasim :
    applies (ex (home ++ burn ++ risk ++ tried)) 1511 = yes ∧
    applies (ex (home ++ burn ++ risk ++ tried)) 1514 = no ∧
    applies (ex ([.building,.publicBuilding] ++ risk ++ tried)) 1515 = no := by decide
theorem unoccupied_owner : applies (ex (home ++ burn ++ intentional ++ [.ownTarget])) 1511 = yes ∧
    applies (ex ([.building,.usedAsDwelling] ++ burn ++ intentional)) 1511 = no := by decide
theorem aid_adjacent : applies (ex ([.building,.adjoiningCapableDwelling,.aidCounselProcure,
    .actuallyBurned] ++ intentional)) 1511 = yes := by decide
theorem not_consumed : applies (ex (home ++ burn ++ intentional)) 1511 = yes ∧
    applies (ex (home ++ intentional ++ [.directOrCaused])) 1511 = no := by decide
theorem insufficient : applies (ex (home ++ burn ++ [.negligent])) 1511 = no ∧
    applies (ex (home ++ burn ++ risk ++ [.justified])) 1511 = no := by decide
theorem contents_two : applies (ex ([.structureOrContents] ++ burn ++ intentional)) 1512 = yes ∧
    applies (ex ([.listedOtherObject] ++ burn ++ intentional)) 1512 = yes := by decide
theorem state_caps : sanction (prison 240 10000) 1511 = yes ∧ sanction (prison 241) 1511 = no ∧
    sanction (prison 120) 1512 = yes ∧ sanction (prison 121) 1512 = no := by decide
theorem residual_value :
    let xs := [.personalty,.anotherOwns] ++ intentional ++ burn
    applies (ex xs (some 2500)) 1513 = no ∧ applies (ex xs (some 2501)) 1513 = yes ∧
    applies (ex xs) 1513 = unknown := by decide
theorem cents (n : Nat) : n > 2500 ↔ 2501 ≤ n := by omega
theorem value_irrelevant : applies (ex (motor ++ intentional ++ burn)) 1513 = yes ∧
    object5 (ex [.personalty,.ownTarget] (some 2501)) = no ∧
    object5 (ex [.enumeratedNaturalOrFence,.anotherOwns]) = yes := by decide
theorem conjunction_five : sanction (fine 500) 1513 = no ∧ sanction (house 12) 1513 = no ∧
    sanction (house 12 500) 1513 = yes ∧ sanction (prison 36) 1513 = yes ∧
    sanction (prison 36 500) 1513 = no := by decide
theorem attempts : applies (ex (home ++ intentional ++ [.statutoryPreparation])) 1514 = yes ∧
    applies (ex ([.building,.assistsAttempt] ++ intentional)) 1515 = yes ∧
    applies (ex (motor ++ intentional ++ [.furtherance])) 1516 = yes := by decide
theorem attempted_fine : sanction (fine 1000) 1514 = yes ∧ sanction (house 30 1000) 1515 = no ∧
    sanction (prison 121) 1516 = no := by decide
theorem woods : applies (ex wood) 1517 = yes ∧
    applies (ex [.increaseFire,.negligent,.harmedStandingWoodOfOther]) 1517 = no := by decide
theorem tenant : applies (ex other) 1518 = yes ∧ applies (ex (.tenant :: other)) 1518 = no ∧
    applies (ex (.tenant :: own)) 1518 = yes := by decide
theorem tort_separate : applies (ex own) 1518 = yes ∧ townRecovery (ex own) = no ∧
    townRecovery (ex (own ++ [.fireTownPlaintiff,.extinguishingCost,.filedWithinTwoYears])) = yes := by decide
theorem city_excluded : applies (ex ([.city,.acceptingTown] ++ hazard ++ leave)) 1519 = no ∧
    applies (ex (.earlierAcceptance :: leave)) 1519 = yes ∧
    applies (ex ([.controlled,.acceptingTown] ++ leave)) 1519 = no := by decide
theorem qualified_town : nine (ex hazard) .firstOnly = yes ∧ nine (ex hazard) .allClauses = no ∧
    applies (ex hazard) 1519 = unknown ∧ applies (ex (.acceptingTown :: hazard)) 1519 = yes := by decide
theorem damage_paths : damage9 (ex (.acceptingTown :: own)) yes = yes ∧
    damage9 (ex (.acceptingTown :: hazard)) no = no := by decide
theorem equal_split (d : Nat) : split9 (d*100) (d*50) (d*50) := by unfold split9; omega
theorem split_unique (n a b : Nat) (h : split9 n a b) : 2*a = n ∧ 2*b = n := by
  unfold split9 at h
  omega
theorem sanction_town : sanction (jail 1 100) 1519 = yes ∧ sanction (jail 2) 1519 = no ∧
    sanction (house 1) 1519 = no ∧ sanction (fine 1001) 1518 = no ∧
    sanction ⟨.unspecified,24,0,unknown⟩ 1517 = yes := by decide
theorem pfeiffer_cali : let x := ex (home ++ insured ++ omission)
    applies x 1511 = no ∧ applies x 1520 = yes := by decide
theorem insurance : applies (ex (insured ++ [.attemptSet,.personalty])) 1520 = yes ∧
    applies (ex (home ++ burn ++ intentional)) 1520 = no ∧
    applies (ex (home ++ insured ++ [.accidentalStart,.negligent])) 1520 = no ∧
    sanction (prison 60) 1520 = yes ∧ sanction (fine 1) 1520 = no := by decide
theorem temporal : applies (ex prior none (some 0)) 1521 = no ∧
    applies (ex prior none (some 86400)) 1521 = yes ∧
    applies (ex prior none (some 86401)) 1521 = no ∧ applies (ex prior) 1521 = unknown := by decide
theorem during : applies (ex ([.during,.actualPropertyFire,.preventedAlarm] ++ intentional)) 1522 = yes ∧
    applies (ex ([.actualPropertyFire,.preventedAlarm] ++ intentional)) 1522 = no := by decide
theorem surety : applies (ex [.wanton,.apparatusInjured]) 1523 = yes ∧
    sanction ⟨.none,0,500,no⟩ 1523 = no ∧ sanction ⟨.none,0,500,yes⟩ 1523 = yes ∧
    sanction (fine 500) 1523 = unknown := by decide
theorem hotel_duties : applies (ex hotel) 1524 = yes ∧
    applies (ex (.timelyDepartmentNotice :: hotel)) 1524 = no ∧
    applies (ex ([.timelyDepartmentNotice,.occupiedRoomThreatened] ++ hotel)) 1524 = yes := by decide
theorem alternate_manager :
    notifyDuty (ex [.hotelOrFamilyHotel,.awareOfFireThere,.personInCharge]) = no ∧
    notifyDuty (ex [.hotelOrFamilyHotel,.awareOfFireThere,.personInCharge,.managerAbsent]) = yes := by decide
theorem apparatus_penalties : sanction (fine 501) 1521 = no ∧ sanction (jail 30) 1522 = yes ∧
    sanction (house 30) 1522 = no ∧ sanction (house 30) 1524 = yes := by decide
theorem no_premature_larceny : larceny23 (ex [.affectedOwnersGoods,.conveyed]) = unknown ∧
    larceny23 (ex (.returnedInTime :: taken)) = no := by decide
theorem notice : larceny23 (ex (.notifiedLocalOfficialInTime :: taken)) = no ∧
    larceny23 (ex ([.ownerKnown,.notifiedLocalOfficialInTime] ++ taken)) = yes ∧
    larceny23 (ex ([.ownerKnown,.notifiedOwnerInTime] ++ taken)) = no := by decide
theorem separate_sections : larceny23 (ex taken) = yes ∧ stealing24 (ex taken) = no ∧
    stealing24 (ex [.theftInsideBurningBuilding]) = yes ∧
    larceny23 (ex [.theftInsideBurningBuilding]) = no := by decide
theorem penalty_link : candidate (ex taken (some 100)) (prison 60) 1555 = unknown ∧
    candidate (ex (.theftOfRemovedAfterFireAlarm :: taken) (some 100)) (prison 60) 1555 = yes ∧
    penalty24 (jail 24 500) = yes ∧ penalty24 (jail 24) = no := by decide
theorem table_ranges : applies (ex taken (some 999999)) 1555 = yes ∧
    applies (ex taken (some 1000000)) 1556 = yes ∧ applies (ex taken (some 5000000)) 1556 = unknown ∧
    applies (ex taken (some 5000000)) 1557 = yes := by decide
theorem report : report29B (ex [.burnedMotorVehicle,.registeredOwner]) = yes ∧
    complete29B (ex [.appropriateDepartment,.requiredDetails]) = no ∧
    complete29B (ex [.appropriateDepartment,.requiredDetails,.signedUnderPerjury]) = yes := by decide
theorem all_city_cases_excluded (x : Incident) (h : x .city = yes) : town9 x = no := by
  simp [town9,nine,h,neg,both,consensus]
theorem town_must_have_injury8 (x : Incident) (h : townRecovery x = yes) : injury8 x = yes :=
  ((and_yes _ _).mp h).1
theorem alarm_subordinate (x : Incident) (h : alarmDuty x = yes) : notifyDuty x = yes :=
  ((and_yes _ _).mp h).1
end MAFire
#print axioms MAFire.and_yes
#print axioms MAFire.object_disjoint
#print axioms MAFire.exclusive_on_same_target
#print axioms MAFire.attempt_needs_purpose
#print axioms MAFire.no_auto_fallback
#print axioms MAFire.unresolved
#print axioms MAFire.dgx_one_target
#print axioms MAFire.dgx_two_target
#print axioms MAFire.dgx_one_menu
#print axioms MAFire.dgx_two_menu
#print axioms MAFire.pfeiffer_qasim
#print axioms MAFire.unoccupied_owner
#print axioms MAFire.aid_adjacent
#print axioms MAFire.not_consumed
#print axioms MAFire.insufficient
#print axioms MAFire.contents_two
#print axioms MAFire.state_caps
#print axioms MAFire.residual_value
#print axioms MAFire.cents
#print axioms MAFire.value_irrelevant
#print axioms MAFire.conjunction_five
#print axioms MAFire.attempts
#print axioms MAFire.attempted_fine
#print axioms MAFire.woods
#print axioms MAFire.tenant
#print axioms MAFire.tort_separate
#print axioms MAFire.city_excluded
#print axioms MAFire.qualified_town
#print axioms MAFire.damage_paths
#print axioms MAFire.equal_split
#print axioms MAFire.split_unique
#print axioms MAFire.sanction_town
#print axioms MAFire.pfeiffer_cali
#print axioms MAFire.insurance
#print axioms MAFire.temporal
#print axioms MAFire.during
#print axioms MAFire.surety
#print axioms MAFire.hotel_duties
#print axioms MAFire.alternate_manager
#print axioms MAFire.apparatus_penalties
#print axioms MAFire.no_premature_larceny
#print axioms MAFire.notice
#print axioms MAFire.separate_sections
#print axioms MAFire.penalty_link
#print axioms MAFire.table_ranges
#print axioms MAFire.report
#print axioms MAFire.all_city_cases_excluded
#print axioms MAFire.town_must_have_injury8
#print axioms MAFire.alarm_subordinate
