import Court
namespace MACharter
def eligibleGovernor (years : Nat) (modern freehold : Bool) := years ≥ 7 && (modern || freehold)
def qualificationOath (prescribed office : Bool) := prescribed || office
-- @ 18477 18402 18356|Freehold deletion leaves seven-year residence, additional declarations fail the oath screen|Selected qualifications only
theorem qualifications : eligibleGovernor 7 true false = true ∧ eligibleGovernor 7 false false = false ∧
    eligibleGovernor 6 true true = false ∧ qualificationOath false false = false := by decide
def council (governor : Bool) (councillors : Nat) := governor && councillors ≥ 5
def lieutenantMember (vacancy : Bool) := !vacancy
def lieutenantVote (vacancy presiding : Bool) := lieutenantMember vacancy && !presiding
def councilRecord (registered allSigned dissentAllowed : Bool) := registered && allSigned && dissentAllowed
-- @ 18479 18495 18492|Five councillors meet the executive council threshold, presiding lieutenant cannot vote|Assume otherwise valid attendance
theorem councilThreshold : council true 4 = false ∧ council true 5 = true ∧
    lieutenantVote false true = false ∧ lieutenantMember true = false := by decide
def recordDemand (eitherChamber : Bool) (_days : Nat) := eitherChamber
def attendance (requested personal deputy : Bool) := !requested || personal || deputy
-- @ 18500 18505|Delay does not extinguish a chamber's record demand, secretary may attend through deputy|Duty to keep records not exhausted
theorem records (n : Nat) : recordDemand true n = true ∧ attendance true false true = true ∧
    councilRecord true true false = false := by exact ⟨rfl,rfl,rfl⟩
inductive Successor where
  | governor | lieutenant | council | secretary | attorneyGeneral | treasurer | auditor | unknown
  deriving DecidableEq
structure Vacant where
  gov : Bool := true
  lieutenant : Bool := true
  secretary : Bool := false
  attorneyGeneral : Bool := false
  treasurer : Bool := false
  auditor : Bool := false
def acting (modern : Bool) (x : Vacant) :=
  if !x.gov then Successor.governor
  else if !x.lieutenant then .lieutenant
  else if !modern then .council
  else if !x.secretary then .secretary
  else if !x.attorneyGeneral then .attorneyGeneral
  else if !x.treasurer then .treasurer
  else if !x.auditor then .auditor else .unknown
-- @ 18493 18501 18320|Dual vacancy now passes first to secretary rather than the former council, lieutenant still takes single vacancy|Availability and vacancy supplied
theorem precedence : acting false {} = .council ∧ acting true {} = .secretary ∧
    acting true {lieutenant := false} = .lieutenant ∧
    acting true {secretary := true} = .attorneyGeneral := by decide
def vacancy91 (writtenToBoth governor chief : Bool) (associates : Division) (otherLegalBody : Bool) :=
  writtenToBoth && (governor || (chief && majority associates) || otherLegalBody)
def contested (responseDays legislativeDays : Nat) (s h : Division) :=
  responseDays ≤ 4 && legislativeDays ≤ 21 && both s h
def specialElection (monthsElapsed monthsRemaining : Nat) (otherBiennial : Bool) :=
  monthsElapsed ≥ 6 && monthsRemaining > 5 && otherBiennial
-- @ 18360|Four and twenty-one day maxima differ from strict five-month election lead|Legislative clock starts at receipt or required assembly date
theorem inability : contested 4 21 ⟨2,3,true⟩ ⟨2,3,true⟩ = true ∧
    contested 5 21 ⟨2,3,true⟩ ⟨2,3,true⟩ = false ∧ specialElection 6 5 true = false ∧
    specialElection 6 6 true = true := by decide
def pardon (modern governor advice convicted impeachmentConviction felony compliesPrescribed : Bool) :=
  governor && advice && convicted && !impeachmentConviction && (!modern || !felony || compliesPrescribed)
-- @ 18483 18337 18459|Replacement permits felony conditions but keeps the impeachment exception and conviction prerequisite|Applicable terms supplied
theorem pardonChange : pardon false true true true false true false = true ∧
    pardon true true true true false true false = false ∧ pardon true true true true true false true = false ∧
    pardon true true true false false false true = false := by decide
def commissioned (stateName governor secretary deputy greatSeal tenure : Bool) :=
  stateName && governor && (secretary || deputy) && greatSeal && tenure
def writ (stateName courtSeal firstNonpartyJustice clerk : Bool) :=
  stateName && courtSeal && firstNonpartyJustice && clerk
-- @ 18413 18414 18368|Deputy attestation suffices for executive commission but a writ still needs the clerk and nonparty test|Form checks only
theorem instruments : commissioned true true false true true true = true ∧
    writ true true true false = false ∧ writ true true false true = false := by decide
def appointment (governor adviceConsent : Bool) (lead : Nat) := governor && adviceConsent && lead ≥ 7
def aliveTerm (years : Nat) (removed : Bool) := years < 7 && !removed
def remove37 (governor councilConsent : Bool) := governor && councilConsent
-- @ 18484 18312 18406 18509|Notarial appointment follows nomination lead time, early removal can truncate the seven-year notary and peace-justice commissions|Renewal separate
theorem yearsVsDays : appointment true true 6 = false ∧ appointment true true 7 = true ∧
    aliveTerm 6 (remove37 true true) = false ∧ aliveTerm 7 false = false := by decide
def changeName (current reregister fee : Bool) := current && reregister && fee
def voidUnderOld (current changed : Bool) := !current && changed
-- @ 18322 18329|The former automatic invalidation clause was replaced by re-registration and fee obligations|Covered notary and actual change assumed
theorem notary : voidUnderOld false true = true ∧ voidUnderOld true true = false ∧
    changeName true true false = false := by decide
inductive EndOffice where
  | ageRetirement | permittedRetirement | removalPower | goodBehavior | review
  deriving DecidableEq
structure Judge where
  covered : Bool := true
  goodBehavior : Bool := true
  age : Nat := 70
  governorCouncil : Bool := false
  addressBoth : Bool := false
  noticeHearing : Bool := false
  advancedAgeOrDisability : Bool := false
def tenure (modern : Bool) (x : Judge) :=
  if !x.covered then EndOffice.review
  else if modern && x.age ≥ 70 then .ageRetirement
  else if x.governorCouncil && x.addressBoth then .removalPower
  else if x.governorCouncil && x.noticeHearing && x.advancedAgeOrDisability then .permittedRetirement
  else if x.goodBehavior then .goodBehavior else .review
-- @ 18442 18506 18323 18368|Good behavior yields to mandatory retirement at seventy independently of prior discretionary safeguards|Ordinary covered judges, no pension calculation
theorem ageLimit : tenure false {} = .goodBehavior ∧ tenure true {} = .ageRetirement ∧
    tenure true {age := 69,governorCouncil := true,advancedAgeOrDisability := true} = .goodBehavior ∧
    tenure true {age := 69,governorCouncil := true,advancedAgeOrDisability := true,noticeHearing := true} =
      .permittedRetirement := by decide
def advisory (modern senateOrHouse governor councilRequest importantLaw solemn : Bool) :=
  importantLaw && solemn && (senateOrHouse || (if modern then governor || councilRequest else governor && councilRequest))
-- @ 18508 18350|Change from joint to disjunctive executive request leaves solemn occasion necessary|Literal historical conjunction, no conclusion on past practice
theorem request : advisory false false true false true true = false ∧ advisory true false true false true true = true ∧
    advisory true true false false true false = false := by decide
def probateSchedule (legislativeAppointment : Bool) (legislative judge : Nat) :=
  if legislativeAppointment then legislative else judge
def originalJurisdiction (coveredFamilyOrProbateAppeal statuteReplaces : Bool) :=
  coveredFamilyOrProbateAppeal && !statuteReplaces
-- @ 18510 18511|Legislative scheduling displaces the judge's interim schedule and legislation can end historical family jurisdiction|Conditional historical fallback only
theorem fallback : probateSchedule false 2 4 = 4 ∧ probateSchedule true 2 4 = 2 ∧
    originalJurisdiction true true = false ∧ originalJurisdiction true false = true := by decide
end MACharter
#print axioms MACharter.qualifications
#print axioms MACharter.councilThreshold
#print axioms MACharter.records
#print axioms MACharter.precedence
#print axioms MACharter.inability
#print axioms MACharter.pardonChange
#print axioms MACharter.instruments
#print axioms MACharter.yearsVsDays
#print axioms MACharter.notary
#print axioms MACharter.ageLimit
#print axioms MACharter.request
#print axioms MACharter.fallback
