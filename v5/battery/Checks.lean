import Battery
namespace MABattery
open T

-- Closed lists are complete hypothetical records only. Production inputs default to u.
def exCase (l : List Fact) (age : Nat := 60) (date : Nat := 20260303)
    (basis : Basis := .c209As3) : Case :=
  ⟨fun f => test (l.contains f), basis, some age, some date⟩
def attempt : List Fact := [.attemptForce, .intendedHarm, .closeEnough]
def hit (xs : List Fact) := exCase (.intentionalTouch :: xs)
def job : List Fact := [.intentionalTouch, .onDuty, .knowsStatus, .contractedOrEmployedTransit]
def shortLoss := hit [.impaired, .injuryCaused, .substantialPhysicalImpairment, .police, .onDuty, .knowsStatus]
def longLoss := hit [.impaired, .injuryCaused, .substantialPhysicalImpairment, .police, .onDuty,
  .knowsStatus, .protracted]
def protection : List Fact := [.knowsOrder, .activeAgainstActorForVictim, .vacateRestrainOrNoContact]
def ct : List Fact := [.reasonableHealthRisk, .careResponsibility, .wantonOrReckless]
def neglect : List Fact := [.commitsOrAllows, .failureNecessaryCare, .substantialLikelihood]
def recordCase := exCase (attempt ++ [.livedTogether, .conviction, .misdemeanor, .attemptedForceElement])
def house (m : Nat) (f : Nat := 0) : Sentence := ⟨.house,m,f,y⟩
def state (m : Nat) (f : Nat := 0) : Sentence := ⟨.state,m,f,y⟩
def fine (f : Nat) : Sentence := ⟨.none,0,f,n⟩

theorem adverse_missing : applies {} 1331 = u ∧ applies {} 1367 = u ∧ program {} = u := by decide
theorem act_attempt : applies (exCase attempt) 1327 = y ∧ applies (exCase attempt) 1328 = n := by decide
theorem threat_needs_perception : assault (exCase [.objectiveImmediateRisk,.intentFear]) = n ∧
    assault (exCase [.objectiveImmediateRisk,.intentFear,.perceivedRisk]) = y := by decide
theorem contact : applies (hit [.consent]) 1328 = n ∧ applies (hit [.consent,.likelyHarm]) 1328 = y ∧
    ab (hit [.justified]) = n ∧ ab (hit [.consent,.injuryCaused]) = y := by decide
theorem reckless_needs_injury : ab (exCase [.voluntaryReckless]) = n ∧
    ab (exCase [.voluntaryReckless,.injuryCaused]) = y := by decide
theorem marinho : applies shortLoss 1330 = y ∧ applies shortLoss 1339 = n ∧
    applies shortLoss 1364 = n ∧ applies shortLoss 1363 = y := by decide
theorem long_loss : applies longLoss 1339 = y ∧ applies longLoss 1364 = y := by decide
theorem reason_only : applies (hit [.pregnant,.reasonPregnancy]) 1331 = y ∧
    applies (exCase (attempt ++ [.pregnant,.reasonPregnancy])) 1329 = u := by decide
theorem order_scope : applies (hit protection) 1332 = y ∧
    applies (exCase (attempt ++ protection)) 1329 = y ∧
    applies (exCase (attempt ++ protection) 60 20260303 .other) 1329 = n := by decide
theorem order_knowledge : applies (hit [.activeAgainstActorForVictim,.vacateRestrainOrNoContact]) 1332 = n := by decide
theorem process_a : summons (exCase [.complaintA]) = n ∧ summons (exCase [.complaintA,.appearanceLikely]) = y := by decide
theorem sentencing_a : within {} (house 30 1) 1327 = n ∧ within {} (house 30) 1328 = y ∧
    within {} (state 60 5000) 1332 = y ∧ within {} (state 61) 1330 = n := by decide
theorem date_change : applies (exCase job 60 20260302) 1338 = n ∧
    applies (exCase job) 1338 = y ∧ applies {exCase job with dateYmd := none} 1338 = u := by decide
theorem arrest_narrower : arrestD (exCase (job ++ [.operatingTransitVehicle,.probableCause])) = n ∧
    arrestD (exCase (job ++ [.operatingTransitVehicle,.probableCause,.publicEmployee])) = y := by decide
theorem status_needed : baseD (hit [.onDuty,.publicEmployee]) = n := by decide
theorem both_change : within (exCase [] 60 20260302) (house 15 500) 1338 = n ∧
    within (exCase []) (house 15 500) 1338 = y := by decide
theorem floor_conflict : within {} (fine 500) 1338 = y ∧ broadD {} (fine 500) 1338 = n ∧
    within {} ⟨.house,3,0,u⟩ 1338 = u := by decide
theorem police_min : officer (house 11) = n ∧ officer (state 12 500) = y ∧
    officer (fine 10000) = n ∧ restrictionD y 11 = y ∧ restrictionD y 12 = n := by decide
theorem disarming : applies (hit [.onDuty,.knowsStatus,.police,.disarmAttempt]) 1340 = y ∧
    disarm (house 12) = n ∧ disarm (house 12 1000) = y ∧ disarm (state 120) = y := by decide
theorem disarm_floor : disarm ⟨.house,1,500,n⟩ = y ∧ disarmDirectoryFloor ⟨.house,1,500,n⟩ = n := by decide
theorem f_exception : applies (hit [.victimID,.knowsID]) 1342 = y ∧
    applies (hit [.victimID,.knowsID,.actorID]) 1342 = n ∧
    applies (exCase [.victimID,.knowsID,.actorID,.indecentAB]) 1344 = n := by decide
theorem f_repeat : candidate (hit [.victimID,.knowsID,.subsequentF]) (state 120) 1343 = y ∧
    candidate (exCase [.victimID,.knowsID,.indecentAB]) (state 60) 1344 = y ∧
    candidate (exCase [.victimID,.knowsID,.indecentAB,.subsequentF]) (state 121) 1345 = y := by decide
theorem f_union (m : Nat) : literalF m := by unfold literalF; omega
theorem f_difference (m : Nat) : (literalF m ∧ ¬intervalF m) ↔ m < 60 ∨ m > 120 := by
  unfold literalF intervalF
  omega
theorem f_uncertain : within {} (state 59) 1344 = u ∧ within {} (state 121) 1344 = u ∧
    restrictionF y 119 = y ∧ restrictionF y 120 = n := by decide
theorem age_boundary : applies (exCase [.intentionalTouch] 59) 1362 = n ∧
    applies (hit []) 1362 = y ∧ protectedK (exCase [.longImpairment,.restrictsCareOrProtection] 59) = y := by decide
theorem caretaker_inference : mayInferCare (exCase [.reasonableHealthRisk,.relativePrimaryCare]) = y ∧
    care (exCase [.reasonableHealthRisk,.relativePrimaryCare,.wantonOrReckless]) = n := by decide
theorem caretaker_exclusions : care (exCase (.minorActor :: ct)) = n ∧
    care (exCase (.adjudgedIncompetent :: ct)) = n := by decide
theorem k_distinct : applies (exCase (ct ++ neglect)) 1366 = y ∧
    applies (exCase (ct ++ neglect)) 1365 = n := by decide
theorem k_injury : applies (exCase (ct ++ [.permitsInjury,.substantialPhysicalImpairment])) 1365 = y ∧
    applies (exCase (ct ++ [.permitsOtherABCausing,.substantialPhysicalImpairment,.deathRisk])) 1367 = y := by decide
theorem k_except : applies (exCase (ct ++ neglect ++ [.competentDirection])) 1366 = n ∧
    applies (hit [.competentDirection]) 1362 = y := by decide
theorem k_proxy : exceptK (exCase [.properProxyPrayerDirection]) = n ∧
    exceptK (exCase [.properProxyPrayerDirection,.solePrayerGround,.establishedPractice]) = y := by decide
theorem k_penalties : within {} (state 36 5000) 1366 = y ∧ within {} (state 36 5000) 1362 = n ∧
    within {} (state 120 10000) 1367 = y ∧ within {} (state 120 10000) 1364 = n := by decide
theorem household_gap : recordN recordCase = y ∧ applies recordCase 1369 = n := by decide
theorem household_subset (x : Case) (h : householdM x = y) : householdN x = y := by
  rw [householdN,h]
  cases (x .livedTogether ⋎ x .kin) <;> rfl
theorem record_needs_element : recordN (exCase [.conviction,.commonChild,.misdemeanor]) = n := by decide
theorem family_paths : applies (exCase (.commonChild :: attempt)) 1369 = y ∧
    applies (hit [.substantiveRelationship]) 1370 = y ∧
    applies (exCase (attempt ++ [.marriedEver,.priorM,.conviction])) 1371 = y ∧
    applies (hit [.commonChild,.priorM,.conviction]) 1372 = y := by decide
theorem program_exceptions : program (exCase [.cwofM,.goodCause]) = y ∧
    program (exCase [.cwofM,.goodCause,.writtenFindings]) = n ∧
    program (exCase [.violationM,.unsuitable]) = n := by decide
theorem family_penalty : within {} (house 30 5000) 1370 = y ∧ within {} (house 30 5000) 1372 = n ∧
    within {} (state 60) 1371 = y := by decide
end MABattery
#print axioms MABattery.adverse_missing
#print axioms MABattery.act_attempt
#print axioms MABattery.threat_needs_perception
#print axioms MABattery.contact
#print axioms MABattery.reckless_needs_injury
#print axioms MABattery.marinho
#print axioms MABattery.long_loss
#print axioms MABattery.reason_only
#print axioms MABattery.order_scope
#print axioms MABattery.order_knowledge
#print axioms MABattery.process_a
#print axioms MABattery.sentencing_a
#print axioms MABattery.date_change
#print axioms MABattery.arrest_narrower
#print axioms MABattery.status_needed
#print axioms MABattery.both_change
#print axioms MABattery.floor_conflict
#print axioms MABattery.police_min
#print axioms MABattery.disarming
#print axioms MABattery.disarm_floor
#print axioms MABattery.f_exception
#print axioms MABattery.f_repeat
#print axioms MABattery.f_union
#print axioms MABattery.f_difference
#print axioms MABattery.f_uncertain
#print axioms MABattery.age_boundary
#print axioms MABattery.caretaker_inference
#print axioms MABattery.caretaker_exclusions
#print axioms MABattery.k_distinct
#print axioms MABattery.k_injury
#print axioms MABattery.k_except
#print axioms MABattery.k_proxy
#print axioms MABattery.k_penalties
#print axioms MABattery.household_gap
#print axioms MABattery.household_subset
#print axioms MABattery.record_needs_element
#print axioms MABattery.family_paths
#print axioms MABattery.program_exceptions
#print axioms MABattery.family_penalty
