import Std
namespace MA.PublicOrder

-- Classification of covered goods is a legal input. No physical procedures.
def section1 (beverage namedOrHarmful addsForSale knowinglySellsSuch : Bool) :=
  beverage && namedOrHarmful && (addsForSale || knowinglySellsSuch)
def forfeiture1 (articleSoAdulterated : Bool) := articleSoAdulterated
def section3 (publicRouteOrDoorToDoor distributesCoveredPackage potentiallyHarmful : Bool) :=
  publicRouteOrDoorToDoor && distributesCoveredPackage && potentiallyHarmful
def section3A (negligent malicious coveredPlacement potentialInjury : Bool) :=
  (negligent || malicious) && coveredPlacement && potentialInjury

structure Goods where
  foodOrDrink : Bool
  drug : Bool
  internalUse : Bool
  prohibitedContent : Bool
  directOrAgency : Bool
  saleOrExchange : Bool
  possession : Bool
  intentSaleOrExchange : Bool
  knowingDelivery : Bool
  intentDelivery : Bool
def section4 (x : Goods) :=
  (x.foodOrDrink || (x.drug && x.internalUse)) && x.prohibitedContent &&
  x.directOrAgency && (x.saleOrExchange || x.knowingDelivery ||
  (x.possession && (x.intentSaleOrExchange || x.intentDelivery)))

-- Basis points measured in the manner required by c.138 §1.
def alcoholic138 (beverage : Bool) (bp : Nat) :=
  beverage && 50 ≤ bp && bp ≤ 10000
structure Patient where
  alcoholic : Bool
  narcotic : Bool
  patientInHospital : Bool
  listedConditionOrEffect : Bool
  physicianDirection : Bool
  givesSellsDelivers : Bool
  possessionWithinPrecincts : Bool
  intentConveyToThatPatient : Bool
def section5 (p : Patient) :=
  (p.alcoholic || p.narcotic) && p.patientInHospital && p.listedConditionOrEffect &&
  !p.physicianDirection && (p.givesSellsDelivers ||
    (p.possessionWithinPrecincts && p.intentConveyToThatPatient))
def section8 (sellsCandy coveredLiquidOrSyrup : Bool) (bp : Nat) :=
  sellsCandy && coveredLiquidOrSyrup && 100 < bp && bp ≤ 10000
def section8A (transfers food foreignMaterial intentionalInjury reasonablyExpected : Bool) :=
  transfers && food && foreignMaterial && (intentionalInjury || reasonablyExpected)

inductive Collection where | town | city | townAgent | cityAgent | other deriving BEq, DecidableEq
structure Feed where
  source : Collection
  population : Nat
  definedRefuse : Bool
  milkCow : Bool
  foodAnimal : Bool
  swine : Bool
  knowinglyFeeds : Bool
  possessesToFeed : Bool
def basic9 (f : Feed) := f.definedRefuse && (f.knowinglyFeeds || f.possessesToFeed)
def town9 (includeCity : Bool) (f : Feed) :=
  basic9 f && f.milkCow &&
    (decide (f.source = .town) || decide (f.source = .townAgent) ||
    (includeCity && (decide (f.source = .city) || decide (f.source = .cityAgent))))
def city9 (f : Feed) := basic9 f && f.foodAnimal && !f.swine &&
  decide (f.source = .city) && f.population > 30000
def overlap9 (f : Feed) := town9 true f && city9 f

structure Conduct where
  definedSubstance : Bool
  intentionalInhalation : Bool
  specifiedPurpose : Bool
  medicalOrDentalAnesthesia : Bool
  possessionPurchaseOrSale : Bool
  purposeViolateOrAid : Bool
def section18 (x : Conduct) := x.definedSubstance &&
  ((x.intentionalInhalation && x.specifiedPurpose && !x.medicalOrDentalAnesthesia) ||
   (x.possessionPurchaseOrSale && x.purposeViolateOrAid))
def arrestRoute (x : Conduct) (policeOrSpecial observedInAct : Bool) :=
  section18 x && policeOrSpecial && observedInAct

-- Segments split at relevant local day boundaries. Use exact elapsed minutes.
structure Segment where
  minutes : Nat
  sunday : Bool
  legalHoliday : Bool
def counted (xs : List Segment) := (xs.map fun x =>
  if x.sunday || x.legalHoliday then 0 else x.minutes).sum
def complaintTimely (xs : List Segment) (asSoonAsPracticable : Bool) :=
  asSoonAsPracticable && counted xs ≤ 1440

structure Register where
  sale : Bool
  coveredGlueOrCement : Bool
  age : Nat
  requiresIdentification : Bool
  requiresLegibleNameAndAddress : Bool
  permanentlyBound : Bool
  safeEffectiveDeterrent : Bool
def covered19 (r : Register) := r.sale && r.coveredGlueOrCement && r.age < 18
def defects19 (r : Register) :=
  covered19 r && !(r.requiresIdentification && r.requiresLegibleNameAndAddress &&
   r.permanentlyBound && r.safeEffectiveDeterrent)
-- Sixth calendar-month anniversary of the last recorded sale is supplied separately.
def missingRegister (last today anniversary : Nat) (available : Bool) : Option Bool :=
  if today < last || anniversary ≤ last then none else some (today < anniversary && !available)

def goods : Goods := ⟨false,true,true,true,true,false,true,false,false,true⟩
def patient : Patient := ⟨true,false,true,true,false,false,true,true⟩
def exampleFeed : Feed := ⟨.city,30001,true,true,true,false,true,false⟩
def conduct : Conduct := ⟨true,false,false,false,true,true⟩
def registry : Register := ⟨true,true,17,true,true,true,false⟩

theorem twoPaths : section1 true true true false = true ∧ section1 true true false true = true ∧
    section1 false true true true = false ∧ forfeiture1 true = true := by decide
theorem hazard : section3 true true true = true ∧ section3A true false true true = true ∧
    section3A false false true true = false := by decide
theorem intentRequiredForPossession : section4 goods = true ∧
    section4 {goods with intentDelivery := false} = false ∧
    section4 {goods with internalUse := false} = false := by decide
theorem clinicalException : section5 patient = true ∧
    section5 {patient with physicianDirection := true} = false ∧
    section5 {patient with possessionWithinPrecincts := false} = false ∧
    section5 {patient with physicianDirection := true,givesSellsDelivers := true} = false := by decide
theorem separateThresholds :
    alcoholic138 true 49 = false ∧ alcoholic138 true 50 = true ∧
    section8 true true 100 = false ∧ section8 true true 101 = true := by decide
theorem alternativeRisk : section8A true true true true false = true ∧
    section8A true true true false true = true ∧ section8A true true false true true = false := by decide
theorem exactOverlap (f : Feed) :
    overlap9 f = true ↔ city9 f = true ∧ f.milkCow = true := by
  cases f with
  | mk s p d m a w k i =>
    cases s <;> simp [overlap9,town9,city9,basic9] <;> grind
theorem contextDisjoint (f : Feed) : (town9 false f && city9 f) = false := by
  cases f with
  | mk s p d m a w k i =>
    cases s <;> simp [town9,city9]
theorem atThreshold : city9 {exampleFeed with population := 30000} = false ∧
    city9 exampleFeed = true ∧ town9 true exampleFeed = true ∧ town9 false exampleFeed = false ∧
    city9 {exampleFeed with swine := true,milkCow := false} = false := by decide
theorem municipalContract :
    let x := {exampleFeed with source := .cityAgent}
    city9 x = false ∧ town9 true x = true := by decide
theorem independentRoutes : section18 conduct = true ∧
    section18 {conduct with purposeViolateOrAid := false} = false ∧
    section18 ⟨true,true,true,true,false,false⟩ = false ∧
    arrestRoute conduct true false = false := by decide
theorem doubleExclusionCountedOnce :
    counted [⟨600,false,false⟩,⟨1440,true,true⟩,⟨840,false,false⟩] = 1440 ∧
    complaintTimely [⟨1440,false,false⟩] false = false ∧
    complaintTimely [⟨1441,false,false⟩] true = false := by decide
theorem registryAge : defects19 registry = true ∧ defects19 {registry with age := 18} = false ∧
    defects19 {registry with safeEffectiveDeterrent := true} = false := by decide
theorem lastSaleControls :
    missingRegister 100 279 281 false = some true ∧ missingRegister 100 281 281 false = some false ∧
    missingRegister 100 99 281 false = none := by decide

#print axioms MA.PublicOrder.twoPaths
#print axioms MA.PublicOrder.hazard
#print axioms MA.PublicOrder.intentRequiredForPossession
#print axioms MA.PublicOrder.clinicalException
#print axioms MA.PublicOrder.separateThresholds
#print axioms MA.PublicOrder.alternativeRisk
#print axioms MA.PublicOrder.exactOverlap
#print axioms MA.PublicOrder.contextDisjoint
#print axioms MA.PublicOrder.atThreshold
#print axioms MA.PublicOrder.municipalContract
#print axioms MA.PublicOrder.independentRoutes
#print axioms MA.PublicOrder.doubleExclusionCountedOnce
#print axioms MA.PublicOrder.registryAge
#print axioms MA.PublicOrder.lastSaleControls
end MA.PublicOrder
