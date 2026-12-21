import Marks
namespace MA266R

structure Damage where
  stateInmate : Bool
  jailOrHousePrisoner : Bool
  willful : Bool
  malicious : Bool
  damagesOrDestroys : Bool
  statePropertyAtInstitution : Bool
  supplierProperty : Bool
  publicProperty : Bool
  materialsForPrisonWork : Bool
def prison129 (x : Damage) := x.stateInmate && x.willful && x.malicious && x.damagesOrDestroys &&
  (x.statePropertyAtInstitution || x.supplierProperty)
def jail130 (x : Damage) := x.jailOrHousePrisoner && x.willful && x.malicious && x.damagesOrDestroys &&
  (x.publicProperty || x.materialsForPrisonWork)
def discovered131 (inAct sunday willfulTreeInjury maliciousMischief : Bool) :=
  inAct && sunday && (willfulTreeInjury || maliciousMischief)
def detention131 (authority unresolvedComplaintAndWarrant : Bool) (calendarDaysLater : Nat) :=
  authority && unresolvedComplaintAndWarrant && decide (calendarDaysLater ≤ 1)

def pigeon132 (willful killsUponOrFrightensFrom netBeds lawfullyOccupied : Bool)
    (rods : Nat) : Option Bool :=
  if !willful || !killsUponOrFrightensFrom || !netBeds || lawfullyOccupied then some false
  else if rods == 100 then none else some (decide (rods < 100))
def actualDamages132 (liable : Option Bool) (proven : Nat) := liable.map (fun b => if b then proven else 0)

structure HumaneSociety where
  unauthorizedEntryInListedStructure : Bool
  willfulInjuryRemovalTakingOfSocietyProperty : Bool
  lifesavingSocietyProperty : Bool
  willfulInjuryOrUnauthorizedUseOrTrespass : Bool
  structureTrespass : Bool
  intendedUser : Bool
def conduct133 (x : HumaneSociety) :=
  (x.unauthorizedEntryInListedStructure && x.willfulInjuryRemovalTakingOfSocietyProperty) ||
  (x.lifesavingSocietyProperty && x.willfulInjuryOrUnauthorizedUseOrTrespass) || x.structureTrespass
def penalties133 (x : HumaneSociety) := conduct133 x && !x.intendedUser
def complaint133 (pilotSheriffDeputyOrConstable violation : Bool) :=
  pilotSheriffDeputyOrConstable && violation
def mooring135 (federal navigableMA buoyBeaconGuide makesFast : Bool) :=
  federal && navigableMA && buoyBeaconGuide && makesFast
def damage135 (federal navigableMA beaconOrGuide willfulDamageOrRemoval : Bool) :=
  federal && navigableMA && beaconOrGuide && willfulDamageOrRemoval
def properShare (paid part denominator : Nat) := decide (part * denominator = paid)

structure Mill where
  erectOrMaintainDam : Bool
  knowinglyRaisesRiverOrStream : Bool
  flowsOnOrInjures : Bool
  lawfulMillInMA : Bool
  citizenOwner : Bool
  withoutRight : Bool
  maCourtCanAbate : Bool
def mill137 (x : Mill) := x.erectOrMaintainDam && x.knowinglyRaisesRiverOrStream &&
  x.flowsOnOrInjures && x.lawfulMillInMA && x.citizenOwner && x.withoutRight && !x.maCourtCanAbate

structure Works where
  willful : Bool
  intentional : Bool
  noRight : Bool
  wanton : Bool
  noColorOfRight : Bool
  listedWorksDamageRemovalOrDestruction : Bool
  listedWaterDrawOrBlock : Bool
  agriculturalTransmissionEquipmentDamageOrDisable : Bool
def works138 (x : Works) :=
  (x.willful && x.intentional && x.noRight && x.listedWorksDamageRemovalOrDestruction) ||
  ((x.willful || x.wanton) && x.noColorOfRight && x.listedWaterDrawOrBlock)
def irrigation (x : Works) :=
  x.willful && x.intentional && x.noRight && x.agriculturalTransmissionEquipmentDamageOrDisable

def dairy144 (unauthorized conversionOrTaking wireOrPlasticDairyContainer stampedDealer : Bool) :=
  unauthorized && conversionOrTaking && wireOrPlasticDairyContainer && stampedDealer
def record145 (publicRecord66 intentionalConcealment permanentDeprivationPurpose : Bool) :=
  publicRecord66 && intentionalConcealment && permanentDeprivationPurpose
def detain145 (custodianOrAgent pc reasonableManner reasonableTime : Bool) :=
  custodianOrAgent && pc && reasonableManner && reasonableTime
def arrest145 (authorizedOfficer pc custodianOrAgentStatement : Bool) :=
  authorizedOfficer && (pc || custodianOrAgentStatement)
def waste146 (willful noRight depositsDiscarded domesticSewage othersCommercialContainer consent : Bool) :=
  willful && noRight && depositsDiscarded && !domesticSewage && othersCommercialContainer && !consent

def prison : Damage := ⟨true,false,true,true,true,false,true,false,false⟩
def jail : Damage := ⟨false,true,true,true,true,false,false,true,false⟩
def hut : HumaneSociety := ⟨false,false,false,false,true,false⟩
def mill : Mill := ⟨true,true,true,true,true,true,false⟩
def works : Works := ⟨true,true,true,false,false,true,false,true⟩

theorem no_malice : prison129 {prison with malicious := false} = false ∧
    jail130 {jail with malicious := false} = false := by decide
theorem following_day : detention131 true true 1 = true ∧ detention131 true true 2 = false := by decide
theorem occupied : pigeon132 true true true true 1 = some false ∧
    pigeon132 true true true false 100 = none := by decide
theorem society_exception : conduct133 hut = true ∧ penalties133 {hut with intendedUser := true} = false := by decide
theorem shares : properShare 60 30 2 = true ∧ properShare 60 20 3 = true := by decide
theorem no_damage_needed_mooring : mooring135 true true true true = true ∧
    damage135 true true true false = false := by decide
theorem jurisdiction_exception : mill137 {mill with maCourtCanAbate := true} = false := by decide
theorem wanton_alternative : works138 ⟨false,false,false,true,true,false,true,false⟩ = true ∧
    irrigation ⟨false,false,false,true,true,false,true,true⟩ = false := by decide
theorem statement_not_conviction : arrest145 true false true = true ∧
    record145 true true false = false := by decide
theorem domestic_exclusion : waste146 true true true true true false = false := by decide

end MA266R

#print axioms MA266R.no_malice
#print axioms MA266R.following_day
#print axioms MA266R.occupied
#print axioms MA266R.society_exception
#print axioms MA266R.shares
#print axioms MA266R.no_damage_needed_mooring
#print axioms MA266R.jurisdiction_exception
#print axioms MA266R.wanton_alternative
#print axioms MA266R.statement_not_conviction
#print axioms MA266R.domestic_exclusion
