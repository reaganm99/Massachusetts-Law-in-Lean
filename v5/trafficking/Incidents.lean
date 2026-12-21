import Punishment
namespace MA265T

inductive Killing where
  | first | second | manslaughter | vehicular | negligentManslaughter | other
inductive Phase where
  | charged | convictedOpenCourt | acquittedOpenCourt
inductive Succession where
  | outside | freeze | deemedPredeceased | mayTakeUnderLaw
  deriving DecidableEq
def succession (k : Killing) (p : Phase) : Succession :=
  match k with
  | .first | .second | .manslaughter =>
    match p with
    | .charged => .freeze
    | .convictedOpenCourt => .deemedPredeceased
    | .acquittedOpenCourt => .mayTakeUnderLaw
  | _ => .outside
def canDivest46 (coveredOrder accusedHeirOrDevisee recorded priorFairConsideration : Bool) :=
  coveredOrder && (accusedHeirOrDevisee || recorded) && !priorFairConsideration

-- §47, probation only. Commonwealth v. Feliz requires individualized reasonableness.
structure GPS where
  probation : Bool
  offense178C : Bool
  individualizedReasonableness : Option Bool
  imposed : Bool
  enteredDefinedZone : Bool
  commissionerOrOfficerPC : Bool
  substantialFamilyHardshipFound : Bool
def text47 (x : GPS) := x.probation && x.offense178C
def individualized (x : GPS) : Option Bool :=
  if text47 x then x.individualizedReasonableness else some false
def active (x : GPS) := individualized x == some true && x.imposed
def sendToPoliceAndCommissioner (x : GPS) := active x && x.enteredDefinedZone
inductive Response where
  | noEntry | arrest | notice
  deriving DecidableEq
def response (x : GPS) : Response :=
  if !sendToPoliceAndCommissioner x then .noEntry
  else if x.commissionerOrOfficerPC then .arrest else .notice
def waiverAvailable (x : GPS) := active x && x.substantialFamilyHardshipFound

structure Vendor where
  sexOffender178C : Bool
  motorVehicleUsedToSellDisplayOrOfferIceCream : Bool
  sellDisplayOrOfferFromTruck : Bool
  frozenDairyOrWaterBased : Bool
  otherPrepackedFood : Bool
def vending (x : Vendor) := x.sexOffender178C && x.motorVehicleUsedToSellDisplayOrOfferIceCream &&
  x.sellDisplayOrOfferFromTruck && (x.frozenDairyOrWaterBased || x.otherPrepackedFood)
def punish48 (houseMonths : Option Nat) (fine : Option Nat) :=
  (houseMonths.isSome || fine.isSome) &&
  (houseMonths.isNone || capped houseMonths 30) && (fine.isNone || fine == some 1000)
def warrantless48 (police authorizedProcessOfficer probableCause : Bool) :=
  (police || authorizedProcessOfficer) && probableCause

-- §58. Retain the residual-only case for review after Beal.
structure Device where
  possessionDuringOffense : Bool
  intendedAppearance : Bool
  usedInCommission : Bool
  objectiveImmediateDeathOrSeriousInjuryThreat : Bool
  maxMonthsIfAdult : Nat
  juvenileDelinquency : Bool
  usesOrPossessesDeadlyWeapon : Bool
  forceOrDeadlyWeaponElement : Bool
  burglaryExtortionArsonOrKidnapping : Bool
  explosives : Bool
  residualSeriousRisk : Bool
def deemedArmed (x : Device) : Option Bool :=
  if x.possessionDuringOffense && x.intendedAppearance && x.usedInCommission &&
     x.objectiveImmediateDeathOrSeriousInjuryThreat && decide (12 < x.maxMonthsIfAdult) &&
     (!x.juvenileDelinquency || x.usesOrPossessesDeadlyWeapon) then
    if x.forceOrDeadlyWeaponElement || x.burglaryExtortionArsonOrKidnapping || x.explosives then some true
    else if x.residualSeriousRisk then none else some false
  else some false

def monitored : GPS := ⟨true,true,some true,true,true,false,true⟩
def snacks : Vendor := ⟨true,true,true,false,true⟩
def imitation : Device := ⟨true,true,true,true,120,false,false,false,true,false,false⟩

theorem freeze_not_final : succession .second .charged = .freeze ∧
    succession .second .acquittedOpenCourt = .mayTakeUnderLaw ∧
    succession .second .convictedOpenCourt = .deemedPredeceased := by decide
theorem exclusions46 : succession .negligentManslaughter .convictedOpenCourt = .outside ∧
    succession .vehicular .convictedOpenCourt = .outside := by decide
theorem earlier_transfer (a r : Bool) : canDivest46 true a r true = false := by
  simp [canDivest46]
theorem feliz_limit :
    text47 {monitored with individualizedReasonableness := some false} = true ∧
    individualized {monitored with individualizedReasonableness := some false} = some false ∧
    individualized {monitored with individualizedReasonableness := none} = none := by decide
theorem separate_trigger : response monitored = .notice ∧
    response {monitored with commissionerOrOfficerPC := true} = .arrest := by decide
theorem fees_discretion : waiverAvailable monitored = true ∧
    waiverAvailable {monitored with substantialFamilyHardshipFound := false} = false := by decide
theorem other_food : vending snacks = true ∧
    vending {snacks with motorVehicleUsedToSellDisplayOrOfferIceCream := false} = false := by decide
theorem fine_exact (n : Nat) : punish48 none (some n) = true ↔ n = 1000 := by
  simp [punish48]
theorem arrest_pc : warrantless48 false true true = true ∧ warrantless48 true false false = false := by decide
theorem deceptive : deemedArmed imitation = some true ∧
    deemedArmed {imitation with maxMonthsIfAdult := 12} = some false := by decide
theorem risk_only : deemedArmed {imitation with
      burglaryExtortionArsonOrKidnapping := false
      residualSeriousRisk := true} = none := by decide
theorem juvenile_device : deemedArmed {imitation with juvenileDelinquency := true} = some false := by decide

end MA265T

#print axioms MA265T.freeze_not_final
#print axioms MA265T.exclusions46
#print axioms MA265T.earlier_transfer
#print axioms MA265T.feliz_limit
#print axioms MA265T.separate_trigger
#print axioms MA265T.fees_discretion
#print axioms MA265T.other_food
#print axioms MA265T.fine_exact
#print axioms MA265T.arrest_pc
#print axioms MA265T.deceptive
#print axioms MA265T.risk_only
#print axioms MA265T.juvenile_device
