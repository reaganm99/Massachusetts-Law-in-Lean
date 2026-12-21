import Servitude
namespace MA265T

inductive Offense where
  | sexual | labor | organ | other
  deriving DecidableEq
def covered : Offense → Bool
  | .sexual | .labor => true
  | _ => false
inductive Result where
  | conviction | delinquency | sufficientFacts | other
  deriving DecidableEq
structure History where
  offense : Offense
  result : Result
  beforeConduct : Bool

def qualifies (x : History) := covered x.offense && x.beforeConduct &&
  (x.result == .conviction || x.result == .delinquency)
def repeat52 (current : Offense) (prior : List History) := covered current && prior.any qualifies

inductive Records where
  | court | probation | jail | house | corrections | other
  deriving DecidableEq
structure Evidence where
  primaryGuiltEstablished : Bool
  attestedCertified : Bool
  source : Records
  result : Result
def primaFacie52 (x : Evidence) := x.primaryGuiltEstablished && x.attestedCertified &&
  x.source != .other && x.result != .other

inductive Tier where
  | ordinary | minor | subsequent | company | organAdult | organMinor
  deriving DecidableEq
-- Return all independently triggered sentencing paragraphs, not a sentence sum.
def triggered (s : Offense) (age : Nat) (business : Bool) (history : List History) : List Tier :=
  if covered s then
    (if age < 18 then [.minor] else [.ordinary]) ++
    (if business then [.company] else []) ++
    (if repeat52 s history then [.subsequent] else [])
  else if s == .organ then [if age < 18 then .organMinor else .organAdult] else []

def candidates (s : Offense) (guilt : Option Bool) (age : Option Nat)
    (business : Bool) (past : Option (List History)) : Option (List Tier) :=
  match guilt, age, past with
  | some false, _, _ => some []
  | some true, some n, some h => some (triggered s n business h)
  | some true, some n, none => if s == .organ then some (triggered s n business []) else none
  | _, _, _ => none

inductive Prison where
  | absent | years (n : Nat) | life
  deriving DecidableEq
def capped (fine : Option Nat) (max : Nat) := fine.any (fun n => decide (0 < n ∧ n ≤ max))
def bounded (p : Prison) (lo hi : Nat) :=
  match p with
  | .years n => decide (lo ≤ n ∧ n ≤ hi)
  | _ => false
def atLeast (p : Prison) (lo : Nat) :=
  match p with
  | .life => true
  | .years n => decide (lo ≤ n)
  | _ => false
def expresslyListed (r : Tier) (p : Prison) (fine : Option Nat) :=
  match r with
  | .ordinary => bounded p 5 20 && capped fine 25000
  | .minor => atLeast p 5 && fine.isNone
  | .subsequent => atLeast p 10 && fine.isNone
  | .company => p == Prison.absent && capped fine 1000000
  | .organAdult =>
    (bounded p 1 15 && (fine.isNone || capped fine 50000)) ||
    (p == Prison.absent && capped fine 50000)
  | .organMinor => p == Prison.years 5 && fine.isNone

inductive Benefit where
  | probation | parole | workRelease | furlough | goodConduct
def serviceMinimum : Tier → Nat
  | .ordinary | .minor | .organMinor => 5
  | .subsequent => 10
  | _ => 0
def restricted (t : Tier) (_ : Benefit) (servedYears : Nat) :=
  decide (servedYears < serviceMinimum t)
-- Only express suspension and reduction bars of individual paragraphs.
def expressBar (t : Tier) (suspended : Bool) (reducedTo : Nat) :=
  (t == .ordinary || t == .subsequent || t == .organMinor) &&
    (suspended || decide (reducedTo < serviceMinimum t))
def noCWOFOrFile (s : Offense) (under52 : Bool) := covered s || under52

structure Civil where
  offense : Offense
  underlyingViolation : Bool
  business : Bool
  knowinglyAids : Bool
  jointVenturer : Bool
  victimOfA : Bool
  countyOfOffense : Bool
  plaintiffLives : Bool
  defendantLives : Bool
  defendantBusiness : Bool
def civilCompany (x : Civil) := covered x.offense && x.underlyingViolation && x.business &&
  (x.knowinglyAids || x.jointVenturer)
def superiorVenue (x : Civil) := covered x.offense && x.victimOfA &&
  (x.countyOfOffense || x.plaintiffLives || x.defendantLives || x.defendantBusiness)

def juvenile : History := ⟨.labor,.delinquency,true⟩
def records : Evidence := ⟨true,true,.probation,.sufficientFacts⟩
def firm : Civil := ⟨.sexual,true,true,true,false,true,false,false,false,true⟩
theorem mixed_counts : repeat52 .sexual [juvenile] = true ∧ repeat52 .organ [juvenile] = false := by decide
theorem chronology : repeat52 .labor [{juvenile with beforeConduct := false}] = false := by decide
theorem evidence_not_predicate : primaFacie52 records = true ∧
    repeat52 .sexual [{juvenile with result := .sufficientFacts}] = false := by decide
theorem proof_after_guilt : primaFacie52 {records with primaryGuiltEstablished := false} = false := by decide
theorem dual_routes : triggered .sexual 17 false [juvenile] = [.minor,.subsequent] := by decide
theorem age_and_past_open : candidates .labor (some true) none false (some []) = none ∧
    candidates .sexual (some true) (some 18) false none = none := by decide
theorem crossing18 : triggered .organ 17 false [] = [.organMinor] ∧
    triggered .organ 18 false [] = [.organAdult] := by decide
theorem five_exact (n : Nat) : expresslyListed .organMinor (.years n) none = true ↔ n = 5 := by
  simp [expresslyListed]
theorem organ_difference : expresslyListed .organAdult (.years 15) none = true ∧
    expresslyListed .organMinor (.years 15) none = false := by decide
theorem mandatory_fine : expresslyListed .ordinary (.years 20) none = false ∧
    expresslyListed .ordinary (.years 20) (some 25000) = true := by decide
theorem fine_bound : expresslyListed .company .absent (some 1000000) = true ∧
    expresslyListed .company .absent (some 1000001) = false := by decide
theorem adult_organ_options : expresslyListed .organAdult .absent (some 50000) = true ∧
    expresslyListed .organAdult (.years 15) (some 50000) = true := by decide
theorem delay (b : Benefit) : restricted .subsequent b 9 = true ∧ restricted .subsequent b 10 = false := by
  constructor <;> rfl
theorem nonreduction : expressBar .subsequent false 9 = true ∧ expressBar .ordinary true 5 = true := by decide
theorem no_file : noCWOFOrFile .labor false = true ∧ noCWOFOrFile .organ false = false := by decide
theorem venue_business : superiorVenue firm = true ∧ civilCompany firm = true ∧
    superiorVenue {firm with defendantBusiness := false} = false := by decide

end MA265T

#print axioms MA265T.mixed_counts
#print axioms MA265T.chronology
#print axioms MA265T.evidence_not_predicate
#print axioms MA265T.proof_after_guilt
#print axioms MA265T.dual_routes
#print axioms MA265T.age_and_past_open
#print axioms MA265T.crossing18
#print axioms MA265T.five_exact
#print axioms MA265T.organ_difference
#print axioms MA265T.mandatory_fine
#print axioms MA265T.fine_bound
#print axioms MA265T.adult_organ_options
#print axioms MA265T.delay
#print axioms MA265T.nonreduction
#print axioms MA265T.no_file
#print axioms MA265T.venue_business
