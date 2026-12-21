import Civil
namespace MA.Programs
open MA.Rights
-- §§36,40,41,42,44
def sporting (willful releaseAnyObject sportingEvent intentToInjurePersonThere : Bool) :=
 willful && releaseAnyObject && sportingEvent && intentToInjurePersonThere
def sport : Limits := ⟨[(.house,0,12)],some (0,500),true⟩
structure Serious where
 bodily : Bool
 substantialRiskDeath : Bool
 totalDisability : Bool
 functionalLoss : Bool
 substantialFunctionalImpairment : Bool
 substantialPeriod : Bool
def serious40 (s : Serious) :=
 s.bodily && (s.substantialRiskDeath || s.totalDisability ||
 ((s.functionalLoss || s.substantialFunctionalImpairment) && s.substantialPeriod))
def alternate40 (s : Serious) :=
 s.bodily && (s.substantialRiskDeath || s.totalDisability || s.functionalLoss ||
 (s.substantialFunctionalImpairment && s.substantialPeriod))
structure Training where
 directManagement : Bool
 directControl : Bool
 coveredProgram : Bool
 participant : Bool
 caused : Serious
 willful : Bool
 wanton : Bool
 reckless : Bool
def liability (t : Training) : Bool :=
 (t.directManagement || t.directControl) && t.coveredProgram && t.participant &&
 serious40 t.caused && t.willful && t.wanton && t.reckless
def exercise : Limits := ⟨[(.jail,0,30),(.house,0,30)],some (0,5000),true⟩
inductive Court where | superior | sixJurorSession | different deriving DecidableEq
def reasons (withinChapter imprisonmentIncluded actuallyImprisoned : Bool) (court : Court) :=
 withinChapter && imprisonmentIncluded && !actuallyImprisoned && court != .different
def compliant (duty specificReasonsRecorded madePublic : Bool) :=
 !duty || (specificReasonsRecorded && madePublic)
def radio (coveredBroadcastDeviceUsed privateApparatus publicConveyance commonCarriage : Bool) :=
 coveredBroadcastDeviceUsed && !privateApparatus && publicConveyance && commonCarriage
def sound : Limits := ⟨[(.unstated,0,1)],some (100,500),false⟩
def auctionRequired (evidenceSeizedPursuantTo42 : Bool) := evidenceSeizedPursuantTo42
def applicationCap (proceeds outstandingFines courtCosts : Nat) :=
 min proceeds (outstandingFines+courtCosts)
structure Recruitment where
 assaultAndBattery : Bool
 age : Nat
 purposeToCauseOrCoerce : Bool
 joinOrParticipate : Bool
 targetQualifiesUnder274s7 : Bool
def qualifies (x : Recruitment) :=
 x.assaultAndBattery && decide (x.age < 18) && x.purposeToCauseOrCoerce &&
 x.joinOrParticipate && x.targetQualifiesUnder274s7
def organizationExample (people : Nat) (commonNameSignOrSymbol memberCriminalActivity : Bool) :=
 decide (3 ≤ people) && commonNameSignOrSymbol && memberCriminalActivity
def recruitOptions (x : Recruitment) (subsequent : Option Bool) : Option Limits :=
 if qualifies x then subsequent.map fun later =>
   if later then ⟨[(.state,60,120)],none,false⟩
   else ⟨[(.state,36,60),(.house,0,30)],none,false⟩
 else none

theorem sportGate : sporting true true true true = true ∧
 sporting true true true false = false ∧ check sport (.both .house 12 500) = true := by decide
theorem attachment (s : Serious) :
 serious40 s ≠ alternate40 s ↔ s.bodily = true ∧ s.substantialRiskDeath = false ∧
 s.totalDisability = false ∧ s.functionalLoss = true ∧ s.substantialPeriod = false := by
 simp [serious40,alternate40]
 grind
def trainee : Training := ⟨false,true,true,true,⟨true,true,false,false,false,false⟩,true,true,true⟩
theorem cumulative : liability trainee = true ∧ liability {trainee with willful:=false} = false ∧
 liability {trainee with directControl:=false} = false ∧
 check exercise (.both .jail 30 5000) = true := by decide
theorem duty : reasons true true false .superior = true ∧
 reasons true true false .sixJurorSession = true ∧ reasons true true true .superior = false ∧
 reasons true true false .different = false := by decide
theorem reasonsPublic : compliant true true false = false ∧ compliant true false true = false ∧
 compliant true true true = true := by decide
theorem earphones : radio true false true true = true ∧ radio true true true true = false ∧
 radio true false true false = false := by decide
theorem exclusive : check sound (.fine 99) = false ∧ check sound (.fine 100) = true ∧
 check sound (.both .unstated 1 100) = false ∧ check sound (.custody .unstated 1) = true := by decide
theorem auction : auctionRequired true = true ∧ applicationCap 250 100 50 = 150 ∧
 applicationCap 40 100 50 = 40 := by decide
def minorCase : Recruitment := ⟨true,17,true,true,true⟩
theorem boundary (n : Nat) : qualifies {minorCase with age:=n} = true ↔ n < 18 := by
 simp [qualifies,minorCase]
theorem organizationNotEnough :
 organizationExample 3 true true = true ∧
 qualifies {minorCase with targetQualifiesUnder274s7:=false} = false := by decide
theorem missingPrior : recruitOptions minorCase none = none ∧
 recruitOptions {minorCase with age:=18} (some true) = none := by decide
theorem firstOptions :
 (recruitOptions minorCase (some false)).any (fun l => check l (.custody .house 30)) = true ∧
 (recruitOptions minorCase (some false)).any (fun l => check l (.custody .state 35)) = false ∧
 (recruitOptions minorCase (some false)).any (fun l => check l (.custody .state 36)) = true := by decide
theorem repeatOptions :
 (recruitOptions minorCase (some true)).any (fun l => check l (.custody .house 30)) = false ∧
 (recruitOptions minorCase (some true)).any (fun l => check l (.custody .state 59)) = false ∧
 (recruitOptions minorCase (some true)).any (fun l => check l (.custody .state 120)) = true := by decide
theorem commonEndpoint (n : Nat) :
 (custodyOk ⟨[(.state,36,60),(.house,0,30)],none,false⟩ .state n = true ∧
  custodyOk ⟨[(.state,60,120)],none,false⟩ .state n = true) ↔ n = 60 := by
 simp [custodyOk]
 omega

#print axioms MA.Programs.sportGate
#print axioms MA.Programs.attachment
#print axioms MA.Programs.cumulative
#print axioms MA.Programs.duty
#print axioms MA.Programs.reasonsPublic
#print axioms MA.Programs.earphones
#print axioms MA.Programs.exclusive
#print axioms MA.Programs.auction
#print axioms MA.Programs.boundary
#print axioms MA.Programs.organizationNotEnough
#print axioms MA.Programs.missingPrior
#print axioms MA.Programs.firstOptions
#print axioms MA.Programs.repeatOptions
#print axioms MA.Programs.commonEndpoint
end MA.Programs
