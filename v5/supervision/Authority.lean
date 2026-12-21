import Office
namespace MA.Reporting
open MA.Contact MA.Office
-- Calendar comparisons are inputs. Never subtract two rounded ages.
-- The (possibly signed) "older by" gap is represented by completed years
-- plus a strict fractional remainder. A younger actor has gap ⟨0,false⟩.
structure Gap where
 completed : Nat
 pastAnniversary : Bool
def exceeds (g : Gap) (n : Nat) :=
 decide (n < g.completed) || (g.completed == n && g.pastAnniversary)
structure Context where
 age : Nat
 gap : Gap
 authorityAsReporterNow : Bool
 priorAuthorityAsReporter : Bool
 allegedDate : Nat
 effectiveLawConfirmed : Bool
def authorityGate (x : Context) :=
 (x.authorityAsReporterNow || x.priorAuthorityAsReporter) && exceeds x.gap 4 &&
 decide (x.age < 18)
inductive Path where | a | b deriving DecidableEq
def underNew (x : Context) (path : Path) (conductSatisfied : Bool) :=
 conductSatisfied && authorityGate x &&
 decide ((if path == .a then 16 else 14) ≤ x.age)
def screen (x : Context) (p : Path) (conductSatisfied : Bool) : Option Bool :=
 if x.allegedDate < 20260701 || !x.effectiveLawConfirmed then none
 else some (underNew x p conductSatisfied)
def incapacity23AHalf (chargedHere : Bool) (age : Nat) :=
 chargedHere && decide (age < 18)
def options : Path → List Band
 | .a => [fixed .state 240]
 | .b => [fixed .state 120,fixed .jail 30,fixed .house 30]
def expressNoCWOF : Path → Bool | .a => true | .b => false
-- Adjacent §§23,23A,23B share the primary findings but not the added criteria.
def primary (age : Nat) (unlawfulCoveredAct abuse : Bool) :=
 decide (age < 16) && unlawfulCoveredAct && abuse
def ageAggravation (age : Nat) (gap : Gap) :=
 (decide (age < 12) && exceeds gap 5) ||
 (decide (12 ≤ age ∧ age < 16) && exceeds gap 10)
def special23A (age : Nat) (gap : Gap) (unlawfulCoveredAct abuse reporterAtTime : Bool) :=
 primary age unlawfulCoveredAct abuse && (ageAggravation age gap || reporterAtTime)
def special23B (age : Nat) (unlawfulCoveredAct abuse : Bool) (ps : List Prior) :=
 primary age unlawfulCoveredAct abuse && ps.any priorQualifies
def primaryOptions (localAllowed : Bool) : List Band :=
 [⟨.state,0,none,true⟩] ++
 (if localAllowed then [⟨.jail,0,none,false⟩,⟨.house,0,none,false⟩] else [])
def options23A := specialBand .duringOrReporter
def options23B := specialBand .prior
def offense22D (x : Clinical) (knowingInducementByMisrepresentation coveredAct : Bool) :=
 roleGate x && x.patientOrClient && x.duringDiagnosisCounselOrTreatment &&
 knowingInducementByMisrepresentation && coveredAct
def penalty22D := fixed .state 240
def forum24A (key : String) (conveyedAcrossInConnection originalOrSource : Bool) :=
 ["265/13B","265/13B½","265/13B¾","265/13F","265/13H","265/22","265/22A",
 "265/22B","265/22C","265/23","265/23A","265/23B","265/24","265/24B","272/5"].contains key &&
 conveyedAcrossInConnection && originalOrSource
def established : Context := ⟨16,⟨4,true⟩,false,true,20260920,true⟩
theorem older (n : Nat) (b : Bool) : exceeds ⟨n,b⟩ n = b := by simp [exceeds]
theorem roundDown (g : Gap) :
 exceeds g 4 ≠ decide (4 < g.completed) ↔ g.completed = 4 ∧ g.pastAnniversary = true := by
 simp [exceeds]; grind
theorem exactAgeDifference (n : Nat) :
 underNew {established with age:=n} .a true ≠ underNew {established with age:=n} .b true ↔
 14 ≤ n ∧ n < 16 := by
 simp [underNew,authorityGate,established,exceeds]; grind
theorem pastAuthority : screen established .a true = some true ∧
 screen {established with priorAuthorityAsReporter:=false} .a true = some false := by decide
theorem unknownLaw : screen {established with allegedDate:=20260630} .b true = none ∧
 screen {established with effectiveLawConfirmed:=false} .b true = none := by decide
theorem exception : screen {established with gap:=⟨4,false⟩} .b true = some false ∧
 screen {established with age:=18} .b true = some false := by decide
theorem capacityOnlyHere : incapacity23AHalf true 17 = true ∧
 incapacity23AHalf false 17 = false ∧ expressNoCWOF .a ≠ expressNoCWOF .b := by decide
theorem newOptions :
 offered (options .b) .jail (.months 30) = true ∧
 offered (options .a) .jail (.months 30) = false ∧
 offered (options .a) .state (.months 240) = true := by decide
theorem olderBoundaries : ageAggravation 11 ⟨5,false⟩ = false ∧
 ageAggravation 11 ⟨5,true⟩ = true ∧ ageAggravation 12 ⟨10,false⟩ = false ∧
 ageAggravation 12 ⟨10,true⟩ = true := by decide
theorem separateBases : primary 16 true true = false ∧
 special23A 15 ⟨3,false⟩ true true true = true ∧
 special23B 15 true true [history] = true := by decide
theorem noLocalCapInText : offered (primaryOptions false) .jail (.months 1) = false ∧
 offered (primaryOptions true) .house (.months 31) = true ∧ allows options23B .state .life = true ∧
 allows options23A .state (.months 119) = false := by decide
theorem separateProvider : offense22D client true true = true ∧
 offense22D client false true = false ∧ allows penalty22D .state (.months 240) = true := by decide
theorem venueToken : forum24A "265/23A" true true = true ∧
 forum24A "265/23A½" true true = false ∧ forum24A "265/22D" true true = false := by decide

#print axioms MA.Reporting.older
#print axioms MA.Reporting.roundDown
#print axioms MA.Reporting.exactAgeDifference
#print axioms MA.Reporting.pastAuthority
#print axioms MA.Reporting.unknownLaw
#print axioms MA.Reporting.exception
#print axioms MA.Reporting.capacityOnlyHere
#print axioms MA.Reporting.newOptions
#print axioms MA.Reporting.olderBoundaries
#print axioms MA.Reporting.separateBases
#print axioms MA.Reporting.noLocalCapInText
#print axioms MA.Reporting.separateProvider
#print axioms MA.Reporting.venueToken
end MA.Reporting
