import Std
namespace MACharter
-- Version-specific partial tests, never a final registration determination.
inductive Era where
  | initial | nineteen | eighteen
  deriving DecidableEq
def ageGate (e : Era) (years : Nat) : Bool :=
  years ≥ match e with | .initial => 21 | .nineteen => 19 | .eighteen => 18
-- @ 18311 18363 18287|Age 19 clears the intermediate gate but not the original, 18 clears only the final gate|Version slices rather than simultaneous restrictions
theorem votingAge : ageGate .initial 19 = false ∧ ageGate .nineteen 19 = true ∧
    ageGate .nineteen 18 = false ∧ ageGate .eighteen 18 = true := by decide
structure Former where
  male : Bool := false
  pauper : Bool := true
  stateYear : Bool := false
  paidAsRequiredOrExempt : Bool := false
def oldTerms (x : Former) := x.male && !x.pauper && x.stateYear && x.paidAsRequiredOrExempt
structure Removed where
  sex68 : Bool := true
  poverty95 : Bool := true
  residence93 : Bool := true
  tax32 : Bool := true
def amendedTerms (x : Former) (r : Removed) :=
  (r.sex68 || x.male) && (r.poverty95 || !x.pauper) &&
  (r.residence93 || x.stateYear) && (r.tax32 || x.paidAsRequiredOrExempt)
-- @ 18311 18333 18365 18362 18400|Each of four removed voting qualifications changes the combined historical screen|Local residence and statutory enrollment not modeled
theorem deletingTerms : oldTerms {} = false ∧ amendedTerms {} {} = true ∧
    amendedTerms {} {sex68 := false} = false ∧ amendedTerms {} {poverty95 := false} = false ∧
    amendedTerms {} {residence93 := false} = false ∧ amendedTerms {} {tax32 := false} = false := by decide
def disqualified (corruptPracticesDisqualification inFacility becauseOfFelony : Bool) :=
  corruptPracticesDisqualification || (inFacility && becauseOfFelony)
-- @ 18307 18374|Felony incarceration requires both custody and cause, corruption is a separate legal bar|No continuing bar inferred from a past conviction
theorem custody : disqualified false true false = false ∧ disqualified false false true = false ∧
    disqualified false true true = true ∧ disqualified true false false = true := by decide
def moved30 (otherwiseEligible listedOffice moveWithin : Bool) (elapsedCalendarMonths : Nat) :=
  otherwiseEligible && listedOffice && moveWithin && elapsedCalendarMonths < 6
-- @ 18398|Protection in the former municipality ends on expiration of six calendar months|Covered offices only
theorem formerTown : moved30 true true true 5 = true ∧ moved30 true true true 6 = false := by decide
def naturalizationBar (afterRepeal foreignBirth priorRight childOfCitizenTemporarilyAbroad : Bool)
    (postNaturalizationYears : Nat) :=
  !afterRepeal && foreignBirth && !priorRight && !childOfCitizenTemporarilyAbroad && postNaturalizationYears < 2
-- @ 18391 18395|Repeal removes the entire former naturalization waiting rule including its qualification test|Historical restriction only
theorem repeal : naturalizationBar false true false false 1 = true ∧
    naturalizationBar false true true false 1 = false ∧ naturalizationBar true true false false 1 = false := by decide
def serviceException (later servedWar honorable otherwiseQualified poverty townAid pollTaxUnpaid : Bool) :=
  servedWar && honorable && otherwiseQualified &&
  (if later then townAid || pollTaxUnpaid else poverty || (poverty && pollTaxUnpaid))
-- @ 18397 18399|Revised historical veteran exception reaches unpaid poll tax without poverty|Not a present tax requirement
theorem veteran : serviceException true true true true false false true = true ∧
    serviceException false true true true false false true = false := by decide

inductive Absentee where
  | original | disabilityAdded | religionAdded
  deriving DecidableEq
def enumerated (v : Absentee) (qualified away unablePhysical religiousConflict : Bool) :=
  qualified && (away || (v != .original && unablePhysical) || (v == .religionAdded && religiousConflict))
-- @ 18380 18341 18293|Disability and religious conflict enter the express voting authorization in separate amendments|Does not exhaust statutory voting options
theorem absenteeStages : enumerated .original true false true false = false ∧
    enumerated .disabilityAdded true false true false = true ∧
    enumerated .disabilityAdded true false false true = false ∧
    enumerated .religionAdded true false false true = true := by decide
def protected9 (inhabitant qualified freeElection equalParticipation : Bool) :=
  !inhabitant || !qualified || (freeElection && equalParticipation)
def secrecy (machine compulsory secret : Bool) := !(machine || compulsory) || secret
-- @ 18407 18325 18409|Equal participation alone cannot replace secrecy under machine and compulsory voting clauses|No existing compulsory regime inferred
theorem secretBallot : protected9 true true true true = true ∧ secrecy true false false = false ∧
    secrecy false true false = false := by decide
def winner14 (candidate : Nat) (others : List Nat) : Option Bool :=
  if others.any (fun n => n > candidate) then some false
  else if others.contains candidate then none else some true
def ticket86 (partyTicket singleCandidate : Bool) : Option (Nat × Nat) :=
  if partyTicket && !singleCandidate then some (1,1) else none
-- @ 18372 18351|Plurality can suffice without absolute majority, party ticket counts for both candidates|Tie and nonparty treatment unresolved
theorem ticket : winner14 40 [35,25] = some true ∧ winner14 40 [40] = none ∧
    ticket86 true false = some (1,1) ∧ ticket86 true true = none := by decide
def senateVacancy (ordered elected : Nat) (districtVote : Bool) :=
  districtVote && ordered ≤ elected && 2 * ordered > elected
-- @ 18392|Exactly half the elected senators cannot order the vacancy election|Elected membership supplied
theorem vacancy : senateVacancy 19 38 true = false ∧ senateVacancy 20 38 true = true := by decide
inductive Office where
  | sheriff | probateRegister | clerk | insolvency | districtAttorney
  deriving DecidableEq
def electorate19 (later : Bool) (o : Office) :=
  if o == .districtAttorney then some true
  else if later && o == .insolvency then none else some false
-- @ 18373 18405|Deleting insolvency commissioners preserves the county sheriff and district attorney distinction|True encodes district, false county
theorem officeElectorate : electorate19 false .insolvency = some false ∧ electorate19 true .insolvency = none ∧
    electorate19 true .sheriff = some false ∧ electorate19 true .districtAttorney = some true := by decide
def districtStart (censusYear : Nat) (thirdJanuary : Bool) := censusYear + if thirdJanuary then 3 else 5
def districtInterval (censusYear year : Nat) (modern : Bool) :=
  let first := districtStart censusYear modern
  first ≤ year && year < first + 10
-- @ 18302 18305|Federal-census district period starts two Januaries earlier after replacement|Compare first Wednesdays only
theorem twoYears (y : Nat) : districtStart y true + 2 = districtStart y false := by
  simp [districtStart]
-- @ 18302|Ten-year federal census interval excludes the tenth following anniversary|Senate, House, Council use same interval
theorem decade : districtInterval 2020 2023 true = true ∧ districtInterval 2020 2033 true = false := by decide
end MACharter
#print axioms MACharter.votingAge
#print axioms MACharter.deletingTerms
#print axioms MACharter.custody
#print axioms MACharter.formerTown
#print axioms MACharter.repeal
#print axioms MACharter.veteran
#print axioms MACharter.absenteeStages
#print axioms MACharter.secretBallot
#print axioms MACharter.ticket
#print axioms MACharter.vacancy
#print axioms MACharter.officeElectorate
#print axioms MACharter.twoYears
#print axioms MACharter.decade
