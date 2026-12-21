import Std
namespace MA.HousingRegs

-- 103 CMR. Inputs are facts found by the decision-maker.
def access157 (legalRep restriction informedWriting identified : Bool) :=
  legalRep && !restriction && informedWriting && identified
theorem authorizationOnly : access157 true false true false = false ∧
    access157 true true true true = false ∧ access157 true false true true = true := by decide
def restrictive179 (security ordered hospital treatment watch : Bool) (minutes : Nat) :=
  security && decide (1320 ≤ minutes) && !(ordered || hospital || treatment || watch)
theorem medicalExclusion (m : Nat) : restrictive179 true true false false false m = false ∧
    restrictive179 true false false false false 1320 = true ∧
    restrictive179 true false false false false 1319 = false := by simp [restrictive179]
def progress180 (months : Nat) (letterhead stage finished outstanding : Bool) :=
  decide (months ≤ 6) && letterhead && stage && finished && outstanding
theorem timelyIncomplete : progress180 6 true true true false = false ∧
    progress180 6 true true true true = true ∧ progress180 7 true true true true = false := by decide
-- Monetary amounts in cents. Eligibility for the consolidation exception is external.
def savings405 (exceptionApplies : Bool) (earned savings personal : Nat) : Option Bool :=
  if exceptionApplies then none else some (decide (earned = savings + personal ∧ earned ≤ 2*savings))
theorem oddCent (k : Nat) : savings405 false (2*k+1) k (k+1) = some false ∧
    savings405 false (2*k+1) (k+1) k = some true := by
  simp [savings405]; omega
def release410 (today projected : Nat) := decide (today ≤ projected ∧ projected ≤ today + 150)
theorem releaseList (n : Nat) : release410 n (n+150) = true ∧ release410 n (n+151) = false := by
  simp [release410]
-- Upper bounds only. Units are half-days.
def credit411 (approved satisfactory : Bool) (employment other : Nat) :=
  approved && satisfactory && decide (employment ≤ 5 ∧ employment + other ≤ 15)
theorem separateCap : credit411 true true 6 0 = false ∧ credit411 true true 5 11 = false ∧
    credit411 true true 5 10 = true := by decide
def classify420 (unusual language service documented : Bool) (weeks : Nat) :=
  ((!language || (service && documented)), if unusual then none else some (decide (weeks ≤ 4)))
theorem languageBarrier : classify420 true true true false 5 = (false,none) ∧
    classify420 false true true true 5 = (true,some false) := by decide
def treatment425 (awaiting detention ddu teamDiscussed : Bool) (hours : Nat) : Option Bool :=
  if awaiting || detention || ddu then some (teamDiscussed && decide (hours ≤ 72)) else none
theorem periodic : treatment425 false false true true 72 = some true ∧
    treatment425 true false false true 73 = some false ∧ treatment425 false true false false 1 = some false := by decide
def pay455 (generalAppropriation satisfactory : Bool) := generalAppropriation && satisfactory
theorem fundingGate : pay455 false true = false ∧ pay455 true true = true := by decide
def work464 (months : Nat) (mandatoryComplete preRelease otherwise : Bool) :=
  decide (months ≤ 18) && mandatoryComplete && preRelease && otherwise
theorem releaseGates : work464 18 true true true = true ∧ work464 18 false true true = false ∧
    work464 19 true true true = false := by decide
def faith471 (age : Nat) (approved chaplain religious : Bool) :=
  decide (21 ≤ age) && approved && (chaplain || religious)
def permanent485 (age : Nat) (approved programming : Bool) :=
  decide (21 ≤ age) && approved && programming
theorem distinctVolunteer : permanent485 21 true true = true ∧ faith471 21 true false false = false ∧
    faith471 21 true true false = true ∧ permanent485 20 true true = false := by decide
def phone482 (court counsel consular authorized : Bool) :=
  !(court || counsel || consular || authorized)
theorem directAccess : phone482 false false false false = true ∧
    phone482 false true false false = false ∧ phone482 false false true false = false := by decide
def visit483 (special weekdayEvening weekend holidayMet : Bool) (periods : Nat) : Option Bool :=
  if special then none else some (weekdayEvening && weekend && holidayMet && decide (3 ≤ periods))
theorem schedule : visit483 false true false true 5 = some false ∧
    visit483 false true true true 3 = some true ∧ visit483 true false true true 2 = none := by decide
def attorney486 (consent relation witness party : Bool) := consent && (relation || (witness && party))
theorem witnessVisit : attorney486 true false true false = false ∧ attorney486 true false true true = true ∧
    attorney486 false true false true = false := by decide
def grievance491 (allegedAbuse : Bool) (late informalPending : Bool) :=
  (!allegedAbuse && late, !allegedAbuse && informalPending)
theorem noExhaustion (x y : Bool) : grievance491 true x y = (false,false) := by rfl

def suspend901 (emergency affected necessary immediate writing reviewed limitSet : Bool) (days : Nat) :=
  emergency && affected && necessary && immediate && writing &&
    (decide (days ≤ 5) || (reviewed && limitSet))
theorem sixthDay : suspend901 true true true true true false false 5 = true ∧
    suspend901 true true true true true false false 6 = false ∧
    suspend901 true true true true true true true 6 = true := by decide
def detention902 (longest aggregate : Nat) := decide (longest ≤ 10 ∧ aggregate ≤ 30)
theorem incident : detention902 10 30 = true ∧ detention902 8 32 = false ∧ detention902 11 11 = false := by decide
def inspect903 (months : Nat) (need : Bool) := need || decide (6 ≤ months)
theorem earlierInspection : inspect903 1 true = true ∧ inspect903 5 false = false ∧
    inspect903 6 false = true := by decide
def hearing904 (receipt responseDay : Nat) :=
  (decide (receipt ≤ responseDay ∧ responseDay ≤ receipt + 60),
   decide (receipt ≤ responseDay ∧ responseDay ≤ receipt + 30))
theorem combinedResponse (r d : Nat) : hearing904 r d = (true,false) ↔ r+30 < d ∧ d ≤ r+60 := by
  simp [hearing904]; omega
def intent907 (formal : Bool) (dollars days : Nat) : Option Bool :=
  if formal && decide (200000 ≤ dollars) then some (decide (days ≤ 30)) else none
theorem aggregateCost : intent907 true (120000 + 80000) 31 = some false ∧
    intent907 false 200000 31 = none ∧ intent907 true 199999 31 = none := by decide
def objectives910 (written measurable : Bool) (years : Nat) :=
  written && measurable && decide (years ≤ 1)
def audit911 (independent : Bool) (years : Nat) := independent && decide (years ≤ 2)
theorem auditCycles : objectives910 true true 2 = false ∧ audit911 true 2 = true ∧
    objectives910 true false 1 = false ∧ audit911 false 1 = false := by decide
def security914 (age : Nat) (diploma equivalent fit : Bool) :=
  decide (19 ≤ age) && (diploma || equivalent) && fit
theorem appointment : security914 19 false true true = true ∧ security914 18 true true true = false ∧
    security914 19 true false false = false := by decide
def training915 (yearHours beforeSolo : Nat) := decide (160 ≤ yearHours ∧ 40 ≤ beforeSolo)
theorem cannotBackfill : training915 160 39 = false ∧ training915 159 40 = false ∧
    training915 160 40 = true := by decide
end MA.HousingRegs
#print axioms MA.HousingRegs.authorizationOnly
#print axioms MA.HousingRegs.medicalExclusion
#print axioms MA.HousingRegs.timelyIncomplete
#print axioms MA.HousingRegs.oddCent
#print axioms MA.HousingRegs.releaseList
#print axioms MA.HousingRegs.separateCap
#print axioms MA.HousingRegs.languageBarrier
#print axioms MA.HousingRegs.periodic
#print axioms MA.HousingRegs.fundingGate
#print axioms MA.HousingRegs.releaseGates
#print axioms MA.HousingRegs.distinctVolunteer
#print axioms MA.HousingRegs.directAccess
#print axioms MA.HousingRegs.schedule
#print axioms MA.HousingRegs.witnessVisit
#print axioms MA.HousingRegs.noExhaustion
#print axioms MA.HousingRegs.sixthDay
#print axioms MA.HousingRegs.incident
#print axioms MA.HousingRegs.earlierInspection
#print axioms MA.HousingRegs.combinedResponse
#print axioms MA.HousingRegs.aggregateCost
#print axioms MA.HousingRegs.auditCycles
#print axioms MA.HousingRegs.appointment
#print axioms MA.HousingRegs.cannotBackfill
