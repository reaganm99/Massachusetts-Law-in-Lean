import InjuryTerms
namespace MAInjury
open T
-- Only these finite fixtures close the world. The production record defaults to u.
def ex (xs : List F) (age : Nat := 13) (accusedAge : Nat := 18) : Case :=
  ⟨fun f => test (xs.contains f), some age, some accusedAge, .other, .other⟩
def state (m : Nat) (f : Nat := 0) : Sentence := ⟨.state,m,f,y⟩
def house (m : Nat) (f : Nat := 0) : Sentence := ⟨.house,m,f,y⟩
def jail (m : Nat) (f : Nat := 0) : Sentence := ⟨.jail,m,f,y⟩
def fine (f : Nat) : Sentence := ⟨.none,0,f,n⟩
def loanFacts : List F := [.battery,.collectingLoan]
def emt : List F := [.battery,.emt,.transporting,.onDuty]
def child : List F := [.battery,.injuryByBattery,.substantialPhysicalImpairment]
def severe : List F := [.functionalLossOrImpairment,.protracted]
def caretaker : List F := [.temporaryEquivalentCare,.intentionalConductOrOmission,
  .reasonableRecognitionOnKnownFacts,.permitsInjury,.listedInjuryJ]
def risk : List F := [.substantialRisk,.unjustifiable,.awareOfRisk,.consciouslyDisregards,
  .grossDeviation,.riskOfSeriousInjuryL]
def maim : List F := [.maliciousMaimIntent,.touching,.dangerousMeans14,.qualifyingResultCaused14]
def deadly : List F := [.assault,.intentKill,.overtProximateAct]
def dangerousFacts : List F := [.assault,.dangerousWeaponAssault]
def prior := ex (.prior15Aa :: dangerousFacts) 60
def release : List F := [.authorizedRecommendation,.commissionerApproves,.officerCustody,
  .unavailableEmergencyCare,.prior18a]
def df : List F := [.intentionalActD,.modeOneWithStatutoryThreshold,.actualInterferenceCaused]
def orderCase (code : OrderCode) : Case :=
  {ex (df ++ [.knowsOrder,.orderActiveAgainstActorForVictim,.qualifyingRelief]) with orderCode := code}
def fe : List F := [.battery,.qualifyingFirearm121,.batteryByDischarge]
def ff : List F := [.qualifyingFirearm121,.intendedBatteryByDischarge,.proximateActF]

theorem positive (a b : T) : a ⋏ b = y ↔ a = y ∧ b = y := by
  cases a <;> cases b <;> decide
theorem negates (a : T) : a ⋏ n = n := by cases a <;> decide
theorem unresolved : applies {} 1357 = u ∧ applies {} 1368 = u ∧ applies {} 1400 = u ∧
    applies {} 1403 = u := by decide
theorem loan_intent : applies (ex [.battery]) 1336 = n ∧ applies (ex loanFacts) 1336 = y ∧
    applies (ex (.repeatLoan :: loanFacts)) 1337 = y := by decide
theorem loan_term : sanction (state 35) 1336 = n ∧ sanction (state 36) 1336 = y ∧
    sanction (jail 30) 1336 = y ∧ sanction (state 59) 1337 = n ∧
    sanction (state 60) 1337 = y ∧ sanction (house 30) 1337 = n := by decide
theorem loan_release :
    let x := ex (.repeatLoan :: loanFacts)
    loanSuspensionBar x = y ∧ loanProbationParoleBar x 59 = y ∧ loanProbationParoleBar x 60 = n := by decide
theorem cross_fire :
    let l := [.injuryToFirefighterCaused,.firefighterOnDuty]
    applies (ex (.fire5 :: l)) 1341 = y ∧ applies (ex (.fire5A :: l)) 1341 = n ∧
    applies (ex [.fire1,.injuryToFirefighterCaused]) 1341 = n := by decide
theorem firefighter_local : sanction (jail 30 1000) 1341 = y ∧ sanction (house 30 1000) 1341 = y ∧
    sanction (jail 30) 1341 = n ∧ sanction (fine 1) 1341 = n := by decide
theorem hire_extra :
    let x := ex [.felonyCompleted,.promisedForIt]
    applies x 1346 = y ∧ additionalHire x (state 60) n = n ∧ additionalHire x (state 60) y = y ∧
    additionalHire x (state 61) y = n := by decide
theorem medic_knowledge : literalI (ex emt) = y ∧ applies (ex emt) 1357 = n ∧
    applies (ex (.knowsStatusAndService :: emt)) 1357 = y := by decide
theorem treatment_required : applies (ex [.assault,.intern,.knowsStatusAndService,.onDuty]) 1357 = n ∧
    applies (ex [.assault,.publicHospitalOrStaff,.knowsStatusAndService,.onDuty,.treating]) 1357 = y := by decide
theorem day_comparison : sanction ⟨.house,3,0,u⟩ 1357 = u ∧ sanction ⟨.house,3,0,n⟩ 1357 = n ∧
    sanction (house 30 5000) 1357 = y ∧ sanction (fine 499) 1357 = n ∧ sanction (fine 500) 1357 = y := by decide
theorem child_age : applies (ex child 13) 1360 = y ∧ applies (ex child 14) 1360 = n ∧
    applies (ex (.createsRisk :: risk) 17) 1368 = y ∧ applies (ex (.createsRisk :: risk) 18) 1368 = n := by decide
theorem relative_age (a : Nat) : (¬a < 14 ∧ a < 18) ↔ 14 ≤ a ∧ a ≤ 17 := by omega
theorem direct_cause : applies (ex [.battery,.listedInjuryJ]) 1360 = n ∧
    applies (ex [.battery,.injuryByBattery,.substantialHealthPeril]) 1360 = y ∧
    applies (ex (child ++ severe)) 1361 = y := by decide
theorem not_permanent : applies (ex (.functionalLossOrImpairment :: child)) 1361 = n ∧
    applies (ex (.permanentDisfigurement :: child)) 1361 = y := by decide
theorem temporary_care : applies (ex caretaker) 1358 = y ∧
    applies (ex (caretaker.erase .temporaryEquivalentCare)) 1358 = n ∧
    applies (ex (.substantialDeathRisk :: caretaker)) 1359 = y := by decide
theorem another_person : applies (ex [.guardian,.intentionalConductOrOmission,.awareVeryLikelyHarm,
    .permitsOtherBatteryCausingInjury,.injuryFromRepeatedHarm]) 1358 = y := by decide
theorem higher_j_implies_lower (x : Case) (h : applies x 1359 = y) : applies x 1358 = y :=
  ((positive (permitJ x) (seriousResult x true)).mp h).1
theorem no_injury_needed_for_risk :
    let x := ex (.createsRisk :: risk)
    applies x 1368 = y ∧ applies x 1358 = n ∧ applies x 1360 = n := by decide
theorem duty_only_for_omission : applies (ex (.failedReasonableSteps :: risk)) 1368 = n ∧
    applies (ex ([.failedReasonableSteps,.dutyToAct] ++ risk)) 1368 = y ∧
    applies (ex (.createsRisk :: risk)) 1368 = y := by decide
theorem subjective_gap :
    let x := ex (caretaker ++ [.failedReasonableSteps,.dutyToAct] ++ risk.erase .awareOfRisk)
    applies x 1358 = y ∧ applies x 1368 = n := by decide
theorem l_requires_awareness (x : Case) (h : x .awareOfRisk = n) : endanger x = n := by
  have stop : recklessL x = n := by rw [recklessL,h]; exact negates _
  have left : ∀ b : T, n ⋏ b = n := fun _ => rfl
  simp only [endanger,stop,left,negates]
theorem closed_list_l :
    let x := ex (.createsRisk :: risk.erase .riskOfSeriousInjuryL)
    endanger {x with riskCode := .s24B} = y ∧ endanger x = n ∧ endanger {x with riskCode := .unknown} = u := by decide
theorem child_local_terms : sanction (house 30) 1358 = y ∧ sanction (jail 30) 1358 = n ∧
    sanction (jail 30) 1359 = y ∧ sanction (jail 30) 1360 = n ∧ sanction (house 31) 1368 = n := by decide
theorem child_state_terms : sanction (state 1) 1358 = n ∧ sanction (state 60) 1359 = y ∧
    sanction (state 61) 1360 = n ∧ sanction (state 180) 1361 = y := by decide
theorem mayhem_two_routes : applies (ex [.listedMaimingAct,.maliciousMaimIntent]) 1373 = y ∧
    applies (ex maim) 1373 = y ∧ applies (ex (maim.erase .qualifyingResultCaused14)) 1373 = n := by decide
theorem participation_limits :
    applies (ex [.underlyingMayhemByOther,.present]) 1373 = n ∧
    applies (ex [.underlyingMayhemByOther,.present,.aidsCommission,.sharesRequiredIntent]) 1373 = y := by decide
theorem intent_without_result : applies (ex [.assault,.intentMaimAs14]) 1374 = y ∧
    applies (ex [.assault,.intentMaimAs14]) 1373 = n := by decide
theorem nardone : applies (ex deadly) 1374 = y ∧ applies (ex (.mitigated :: deadly)) 1374 = n ∧
    applies (ex (.justifiedOrExcused :: deadly)) 1374 = n := by decide
theorem branch_sixteen : applies (ex deadly) 1403 = n ∧
    applies (ex (.expresslyEnumeratedMeans16 :: deadly)) 1403 = y ∧
    applies (ex [.intentKill,.overtProximateAct]) 1403 = y ∧ applies (ex [.intentKill]) 1403 = n := by decide
theorem labrie :
    let x := ex [.intentKill,.overtProximateAct]
    attempted16 {x with facts := fun f => if f = .nonachievement then u else x f} = y ∧
    extraFailure16 {x with facts := fun f => if f = .nonachievement then u else x f} = u := by decide
theorem attempt_delta (intent act failed : T) :
    (attemptElements intent act = y ∧ restrictedScenario intent act failed ≠ y) ↔
    (intent = y ∧ act = y ∧ failed ≠ y) := by
  cases intent <;> cases act <;> cases failed <;> decide
theorem jail_conjunction : sanction (jail 30 1000) 1373 = y ∧ sanction (jail 30) 1374 = n ∧
    sanction (fine 1000) 1403 = n ∧ sanction (state 121) 1374 = n ∧ sanction (state 240) 1403 = y := by decide
theorem threshold_b : applies (ex dangerousFacts 59) 1391 = n ∧
    applies (ex dangerousFacts 60) 1391 = y ∧ applies (ex dangerousFacts 60) 1393 = y := by decide
theorem cross_priors_b : applies prior 1392 = y ∧ applies (ex (.prior18a :: dangerousFacts) 60) 1392 = y ∧
    applies (ex (.prior15Ba :: dangerousFacts) 60) 1392 = y ∧ applies prior 1391 = n := by decide
theorem defendant_age : excluded87 (ex [.charged15Ba] 60 17) = n ∧
    excluded87 (ex [.charged15Ba] 60 18) = y := by decide
theorem b_term_vs_bar : sanction (state 23) 1392 = n ∧ sanction (state 24) 1392 = y ∧
    barB prior 11 = y ∧ barB prior 12 = n ∧ sanction (fine 1000) 1392 = n := by decide
theorem local_b : sanction (jail 30 0) 1391 = y ∧ sanction (fine 1000) 1393 = y ∧
    sanction (jail 30 1000) 1393 = n ∧ sanction (state 61) 1392 = u := by decide
theorem special_permission :
    temporaryPermission (ex (release ++ dangerousFacts) 60) = y ∧
    temporaryPermission (ex (release.erase .officerCustody ++ dangerousFacts) 60) = n := by decide
theorem c_branches : applies (ex [.otherCoveredInstrument,.assault]) 1394 = y ∧
    applies (ex [.otherCoveredInstrument,.assault]) 1395 = n ∧
    applies (ex [.syringeOrNeedle,.battery]) 1395 = y := by decide
theorem c_terms : sanction (state 120 1000) 1394 = y ∧ sanction (state 121) 1394 = n ∧
    sanction (state 180 5000) 1395 = y ∧ sanction (fine 1001) 1394 = n := by decide
theorem lahens : applies (ex df) 1396 = y ∧ specificD (ex df) = n ∧
    applies (ex (df.erase .actualInterferenceCaused)) 1396 = n ∧
    applies (ex [.modeTwo,.intentionalActD,.actualInterferenceCaused]) 1396 = y := by decide
theorem differing_duration :
    let x := ex (df ++ child ++ [.bodilyInjuryCausedD,.functionalLossOrImpairment])
    applies x 1397 = y ∧ applies x 1361 = n := by decide
theorem pregnancy_d : applies (ex (.pregnantAtTime :: df)) 1398 = n ∧
    applies (ex ([.pregnantAtTime,.reasonToKnow] ++ df)) 1398 = y := by decide
theorem prior_d : applies (ex (.priorD :: df)) 1399 = n ∧
    applies (ex ([.likeTribal,.convictionD] ++ df)) 1399 = y ∧
    applies (ex ([.likeFederal,.convictionD] ++ df)) 1399 = y := by decide
theorem order_delta : listedOrderA .c208s34C = y ∧ applies (orderCase .c208s34C) 1400 = n ∧
    applies (orderCase .c208s34B) 1400 = y ∧ applies (orderCase .unknown) 1400 = u := by decide
theorem order_exact (code : OrderCode) :
    listedOrderA code ≠ listedOrderD code ↔ code = .c208s34C := by cases code <;> decide
theorem program_limits : programD (ex [.cwofD,.goodCause]) = y ∧
    programD (ex [.violationD,.goodCause,.specificWrittenReasons]) = n ∧
    programD (ex [.violationD,.unsuitableByProgram]) = n := by decide
theorem conjunction_d : sanction (house 30 0) 1396 = y ∧ sanction (house 30 0) 1397 = n ∧
    sanction (house 30 10000) 1398 = y ∧ sanction (fine 500) 1399 = n ∧
    sanction (state 120 0) 1400 = u := by decide
theorem opposite_readings : globalFineD (state 120) = n ∧ localFineD (state 120) = y ∧
    globalFineD (state 120 10000) = y ∧ localFineD (state 120 10000) = n := by decide
theorem ef_branches : applies (ex fe) 1401 = y ∧ applies (ex ff) 1402 = y ∧
    applies (ex ff) 1401 = n ∧ applies (ex (.antique :: ff)) 1402 = n ∧
    applies (ex (.permanentlyInoperable :: fe)) 1401 = n := by decide
theorem ef_caps : sanction (state 240 10000) 1401 = y ∧ sanction (state 181) 1402 = n ∧
    sanction (state 180 10000) 1402 = y ∧ sanction (fine 10001) 1401 = n := by decide

end MAInjury
#print axioms MAInjury.positive
#print axioms MAInjury.negates
#print axioms MAInjury.unresolved
#print axioms MAInjury.loan_intent
#print axioms MAInjury.loan_term
#print axioms MAInjury.loan_release
#print axioms MAInjury.cross_fire
#print axioms MAInjury.firefighter_local
#print axioms MAInjury.hire_extra
#print axioms MAInjury.medic_knowledge
#print axioms MAInjury.treatment_required
#print axioms MAInjury.day_comparison
#print axioms MAInjury.child_age
#print axioms MAInjury.relative_age
#print axioms MAInjury.direct_cause
#print axioms MAInjury.not_permanent
#print axioms MAInjury.temporary_care
#print axioms MAInjury.another_person
#print axioms MAInjury.higher_j_implies_lower
#print axioms MAInjury.no_injury_needed_for_risk
#print axioms MAInjury.duty_only_for_omission
#print axioms MAInjury.subjective_gap
#print axioms MAInjury.l_requires_awareness
#print axioms MAInjury.closed_list_l
#print axioms MAInjury.child_local_terms
#print axioms MAInjury.child_state_terms
#print axioms MAInjury.mayhem_two_routes
#print axioms MAInjury.participation_limits
#print axioms MAInjury.intent_without_result
#print axioms MAInjury.nardone
#print axioms MAInjury.branch_sixteen
#print axioms MAInjury.labrie
#print axioms MAInjury.attempt_delta
#print axioms MAInjury.jail_conjunction
#print axioms MAInjury.threshold_b
#print axioms MAInjury.cross_priors_b
#print axioms MAInjury.defendant_age
#print axioms MAInjury.b_term_vs_bar
#print axioms MAInjury.local_b
#print axioms MAInjury.special_permission
#print axioms MAInjury.c_branches
#print axioms MAInjury.c_terms
#print axioms MAInjury.lahens
#print axioms MAInjury.differing_duration
#print axioms MAInjury.pregnancy_d
#print axioms MAInjury.prior_d
#print axioms MAInjury.order_delta
#print axioms MAInjury.order_exact
#print axioms MAInjury.program_limits
#print axioms MAInjury.conjunction_d
#print axioms MAInjury.opposite_readings
#print axioms MAInjury.ef_branches
#print axioms MAInjury.ef_caps
