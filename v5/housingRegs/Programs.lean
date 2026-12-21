import Std
namespace MA.HousingRegs

def cbh60 (eligiblePortion loan : Nat) (additional : Bool) := additional && decide (2*loan ≤ eligiblePortion)
theorem partialProject : cbh60 100 45 true = true ∧ cbh60 80 45 true = false ∧ cbh60 100 40 false = false := by decide
def elderly61 (persons : Nat) (elder : Bool) := elder && decide (persons = 1 ∨ persons = 2)
theorem countPeople : elderly61 3 true = false ∧ elderly61 2 true = true ∧ elderly61 1 false = false := by decide
structure Mix where
  units : Nat
  low : Nat
  veryLow : Nat
  extremelyLow : Nat
deriving DecidableEq
def preservation64 (sale later : Mix) (years : Nat) := decide (30 ≤ years ∧ sale = later)
theorem sameTotals : preservation64 ⟨10,5,3,2⟩ ⟨10,4,4,2⟩ 35 = false ∧
    preservation64 ⟨10,5,3,2⟩ ⟨10,5,3,2⟩ 30 = true := by decide
def hearing66 (successiveWeeks localPaper : Bool) (lastPublished hearing : Nat) :=
  successiveWeeks && localPaper && decide (lastPublished + 3 ≤ hearing)
theorem newspaper : hearing66 true true 4 7 = true ∧ hearing66 true true 4 6 = false ∧
    hearing66 false true 1 7 = false := by decide
def gateway67 (needyChild : Option Nat) (pregnant : Bool) :=
  match needyChild with
  | some age => decide (age < 21)
  | none => pregnant
theorem alternatives : gateway67 (some 20) false = true ∧ gateway67 (some 21) false = false ∧
    gateway67 none true = true := by decide
def rural68 (population : Nat) := decide (population < 7500)
def group68 (populations : List Nat) :=
  !populations.isEmpty && decide (3*populations.length ≤ 4*(populations.filter rural68).length)
theorem municipalities : group68 [7499,6000,4500,9000] = true ∧ group68 [7500,6000,4500,9000] = false := by decide
def starter69 (area units netAcres : Nat) := decide (area ≤ 1850 ∧ 4*netAcres ≤ units)
def effective77 (units acres : Nat) := decide (4*acres ≤ units)
theorem densities : starter69 1850 8 2 = true ∧ starter69 1851 8 2 = false ∧
    effective77 7 2 = false ∧ effective77 8 2 = true := by decide
def veteran70 (qualified contracted : Bool) (eligible perPerson amount : Nat) :=
  qualified && contracted && decide (amount ≤ eligible*perPerson)
theorem annualAward : veteran70 true true 3 100 301 = false ∧ veteran70 true false 3 100 299 = false ∧
    veteran70 true true 3 100 300 = true := by decide
def small72 (acres density population : Nat) :=
  decide (acres < 100 ∧ (density < 500 ∨ population ≤ 7000))
def adjacent72 (acres density population : Nat) :=
  decide (acres < 100) && !small72 acres density population
theorem adjacentBoundary (a d p : Nat) :
    adjacent72 a d p = true ↔ a < 100 ∧ 500 ≤ d ∧ 7000 < p := by
  simp [adjacent72,small72]; omega
def petition73 (days : Nat) (advised : Bool) (act : Bool) := (decide (days ≤ 90) && advised,act)
theorem noAction : petition73 90 true false = (true,false) ∧ petition73 91 true true = (false,true) := by decide
def warranty74 (newBuild written adequate : Bool) (contract completion months : Nat) :=
  newBuild && written && adequate && decide (contract < completion ∧ 12 ≤ months)
theorem constructionException : warranty74 true true true 1 1 12 = false ∧
    warranty74 true true true 1 2 11 = false ∧ warranty74 true true true 1 2 12 = true := by decide
def waiver75 (statute consistent publicInterest writtenRequest showing writtenGrant : Bool) :=
  !statute && consistent && publicInterest && writtenRequest && showing && writtenGrant
theorem nonWaivable (a b c d e : Bool) : waiver75 true a b c d e = false := by simp [waiver75]
def seasonal76 (majority certified alternative : Bool) (days : Nat) :=
  majority && (certified || alternative) && decide (days ≤ 10)
theorem municipalVote : seasonal76 true false true 10 = true ∧ seasonal76 true true false 11 = false ∧
    seasonal76 false true true 5 = false := by decide
def data8 (days : Nat) (merit remedy statementOpportunity : Bool) :=
  decide (days ≤ 30) && (if merit then remedy else statementOpportunity)
theorem objections : data8 30 false false true = true ∧ data8 31 true true true = false ∧
    data8 29 true false true = false := by decide
end MA.HousingRegs
#print axioms MA.HousingRegs.partialProject
#print axioms MA.HousingRegs.countPeople
#print axioms MA.HousingRegs.sameTotals
#print axioms MA.HousingRegs.newspaper
#print axioms MA.HousingRegs.alternatives
#print axioms MA.HousingRegs.municipalities
#print axioms MA.HousingRegs.densities
#print axioms MA.HousingRegs.annualAward
#print axioms MA.HousingRegs.adjacentBoundary
#print axioms MA.HousingRegs.noAction
#print axioms MA.HousingRegs.constructionException
#print axioms MA.HousingRegs.nonWaivable
#print axioms MA.HousingRegs.municipalVote
#print axioms MA.HousingRegs.objections
