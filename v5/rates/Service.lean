import Std
namespace MA.Service
def bulletin (eohhs clarification implementationDocs : Bool) := eohhs && (clarification || implementationDocs)
def severance (sameProvision sameApplication : Bool) := !(sameProvision && sameApplication)
def special446 (gov eligible authorized listed exceptional : Bool) :=
 gov && eligible && authorized && (!listed || exceptional)
theorem explanation : bulletin true false true ∧ ¬ bulletin false true true := by decide
theorem narrow : severance true false ∧ ¬ severance true true := by decide
theorem contract (l e : Bool) : special446 true true true l e ↔ (l = false ∨ e = true) := by cases l <;> cases e <;> decide

inductive TimeUnit where | hour | day | visit | quarter | halfHour | admission deriving DecidableEq
def psych307 : String → Option (Nat × TimeUnit)
 | "H2012" => some (2957,.hour)
 | "H2012-U1" => some (8235,.hour)
 | _ => none
def referral (code : String) := if code == "90887" then some (306,TimeUnit.halfHour) else none
def respite (eligible aided industrial : Bool) (code : String) :=
 if eligible && (aided || industrial) && ["UA","UB","UC","UD","U1"].contains code then
 some (25544,TimeUnit.day) else none
def foster : String → Option (Nat × TimeUnit)
 | "S5140" | "S5140-TF" | "S5140-U6" | "S5140-U7" => some (5437,.day)
 | "S5140-TG" | "S5140-U5" | "S5140-TG-U6" | "S5140-TG-U7" => some (9131,.day)
 | "T1028" => some (26662,.admission)
 | "H0043" => some (5000,.day)
 | _ => none
def fullCompensation (covered admin supervision : Bool) :=
 covered && (admin || supervision)
theorem preadmission : psych307 "H2012-U1" = some (8235,.hour) ∧ psych307 "H2012" = some (2957,.hour) := by decide
theorem outside : psych307 "90887" = none ∧ referral "90887" = some (306,.halfHour) := by decide
theorem leaves : respite true true false "U1" = respite true false true "UC" ∧
 respite true false false "UB" = none := by decide
theorem daily : foster "S5140-TG-U7" = foster "S5140-U5" ∧ foster "S5140-U7" ≠ foster "S5140-TG-U7" := by decide
theorem intake : foster "T1028" = some (26662,.admission) ∧ fullCompensation true false true := by decide

-- first, increment (minutes), add-on fee in cents, required parent
def addOn : Nat → Option (Nat × Nat × Nat × Nat)
 | 96113 => some (18072,30,9036,96112)
 | 96121 => some (12046,60,12046,96116)
 | 96131 => some (10773,60,9139,96130)
 | 96133 => some (12211,60,10053,96132)
 | 96137 => some (5027,30,4570,96136)
 | 96139 => some (3783,30,3783,96138)
 | _ => none
def assessment (parent extra count : Nat) : Option Nat := do
 let (base,_,price,key) ← addOn extra
 if key == parent then some (base+count*price) else none
def group329 (psychologist : Bool) (clients minutes : Nat) : Option Nat :=
 if 0 < clients ∧ clients ≤ 12 ∧ minutes = 90 then some (clients*(if psychologist then 3586 else 3312)) else none
def diagnostic (ah cans : Bool) := (if ah then 14348 else 13048) + (if cans then 1500 else 0)
theorem wrongParent (n : Nat) : assessment 96116 96113 n = none := by rfl
theorem units (n : Nat) : assessment 96112 96113 n = some ((n+2)*9036) := by
 change some (18072+n*9036) = _
 congr 1; omega
theorem groupCap : group329 true 12 90 = some 43032 ∧ group329 true 13 90 = none ∧ group329 false 12 89 = none := by decide
theorem premium (a : Bool) : diagnostic a true = diagnostic a false + 1500 := by cases a <;> decide

inductive Team where | home | psychMeeting | otherMeeting | education | diagnostic | neuro
-- prices returned as schedule unit fees, valid for eligible providers only
def team (kind : Team) (mins : Nat) (written requested : Bool) : Option (Nat × TimeUnit) :=
 match kind with
 | .home => if written && mins ≤ 150 then some (13881,.visit) else none
 | .psychMeeting => if requested then some (10324,.hour) else none
 | .otherMeeting => some (5552,.hour)
 | .education => if written && mins ≤ 450 then some (10676,.hour) else none
 | .diagnostic => some (10531,.hour)
 | .neuro => if 540 ≤ mins ∧ mins ≤ 1440 then some (12183,.hour) else none
theorem ceiling : team .home 150 true false = some (13881,.visit) ∧ team .home 151 true false = none := by decide
theorem band (t : Nat) : team .neuro t false false ≠ none ↔ 540 ≤ t ∧ t ≤ 1440 := by
 simp [team]
theorem request : team .psychMeeting 60 true false = none ∧ team .otherMeeting 60 true false ≠ none := by decide

def homeFee (day : Nat) (medicationOnly : Bool) : String → Option (Nat × TimeUnit)
 | "G0299" | "G0300" => if 1 ≤ day ∧ day ≤ 30 then some (10788,.visit) else none
 | "G0299 UD" | "G0300 UD" => if day ≥ 31 then some (8743,.visit) else none
 | "T1502" | "T1503" => if medicationOnly then some (7152,.visit) else none
 | "99058" => some (2899,.visit)
 | "G0151" => some (9405,.visit)
 | "G0152" => some (9706,.visit)
 | "G0153" => some (9955,.visit)
 | "G0156" | "G0156 UD" => some (1018,.quarter)
 | "G0493" => some (10788,.visit)
 | _ => none
def home (date day usual : Nat) (medOnly : Bool) (code : String) : Option (Nat × TimeUnit) := do
 if date < 20230701 then none else
 let (fee,unit) ← homeFee day medOnly code
 return (min fee usual,unit)
theorem crossover (u : Nat) :
 home 20230701 30 u false "G0299" ≠ home 20230701 31 u false "G0299 UD" ↔ 8743 < u := by
 change some (min 10788 u,TimeUnit.visit) ≠ some (min 8743 u,TimeUnit.visit) ↔ _
 simp; omega
theorem date : home 20230630 1 500 false "G0300" = none ∧ home 20230701 1 500 false "G0300" = some (500,.visit) := by decide
theorem route : homeFee 10 false "T1502" = none ∧ homeFee 10 true "T1502" = some (7152,.visit) := by decide
theorem quarter : homeFee 1 false "G0156 UD" = some (1018,.quarter) := by decide


#print axioms MA.Service.explanation
#print axioms MA.Service.narrow
#print axioms MA.Service.contract
#print axioms MA.Service.preadmission
#print axioms MA.Service.outside
#print axioms MA.Service.leaves
#print axioms MA.Service.daily
#print axioms MA.Service.intake
#print axioms MA.Service.wrongParent
#print axioms MA.Service.units
#print axioms MA.Service.groupCap
#print axioms MA.Service.premium
#print axioms MA.Service.ceiling
#print axioms MA.Service.band
#print axioms MA.Service.request
#print axioms MA.Service.crossover
#print axioms MA.Service.date
#print axioms MA.Service.route
#print axioms MA.Service.quarter
end MA.Service
