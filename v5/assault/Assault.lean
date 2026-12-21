import Std
/- M.G.L. c.265 §15A. All predicates relate to the same actor, victim and event.
   "Some true" means the supplied facts match this branch, never a finding of guilt.
   None denotes unresolved facts. Age is in completed years, money in whole dollars,
   terms in whole months. Calendar arithmetic and findings are external. -/
namespace MA15
abbrev Tri := Option Bool
def both : Tri → Tri → Tri
 | some false, _ | _, some false => some false
 | some true, some true => some true
 | _, _ => none
def either : Tri → Tri → Tri
 | some true, _ | _, some true => some true
 | some false, some false => some false
 | _, _ => none
def neg (a : Tri) := a.map Bool.not
infixr:36 " ⋏ " => both
infixr:32 " ⋎ " => either
def atLeast (n : Nat) (x : Option Nat) : Tri := x.map fun i => decide (n ≤ i)
def under (n : Nat) (x : Option Nat) : Tri := x.map fun i => decide (i < n)

-- Superior Court model instructions and District Court 6.300. The same
-- dangerous instrument must be causally connected to the charged act.
structure Battery where
  inherentlyDangerous : Tri := none
  dangerousAsUsed : Tri := none
  touchedAnother : Tri := none
  touchedThroughInstrument : Tri := none
  intendedTouch : Tri := none
  noJustification : Tri := none
  conductReckless : Tri := none
  conductCausedNontrivialInjury : Tri := none
  instrumentCausedThatInjury : Tri := none
def Battery.weapon (b : Battery) := b.inherentlyDangerous ⋎ b.dangerousAsUsed
def Battery.intended (b : Battery) :=
  b.touchedAnother ⋏ b.touchedThroughInstrument ⋏ b.intendedTouch ⋏ b.noJustification
def Battery.reckless (b : Battery) :=
  b.conductReckless ⋏ b.conductCausedNontrivialInjury ⋏ b.instrumentCausedThatInjury
def Battery.abdw (b : Battery) := b.weapon ⋏ (b.intended ⋎ b.reckless)

-- Consequences must result from the injury. §15A(d) has no protraction test.
structure Outcome where
  permanentDisfigurement : Tri := none
  lossOrImpairmentFunction : Tri := none
  lossOrImpairmentLimb : Tri := none
  lossOrImpairmentOrgan : Tri := none
  substantialRiskOfDeath : Tri := none
def Outcome.impairment (o : Outcome) :=
  o.lossOrImpairmentFunction ⋎ o.lossOrImpairmentLimb ⋎ o.lossOrImpairmentOrgan
def Outcome.severe (o : Outcome) (bodilyInjury : Tri) :=
  bodilyInjury ⋏ (o.permanentDisfigurement ⋎ o.impairment ⋎ o.substantialRiskOfDeath)

-- Only listed order sources. A determination of actual issuance and validity
-- remains necessary. These nine IDs are checked against the local source index.
def orderSources : List Nat := [41255,41281,41282,41340,41362,41367,41368,41395,41402]
inductive Relief where | vacate | restraining | noContact | other deriving DecidableEq, Repr
structure Order where
  issuedUnder : Option Nat := none
  relief : Option Relief := none
  temporaryOrPermanentOrderOrJudgment : Tri := none
  inForceForVictimAgainstActorAtEvent : Tri := none
  actorKnowsOutstandingOrder : Tri := none
def Order.matches (o : Order) :=
  (o.issuedUnder.map fun n => orderSources.contains n) ⋏
  (o.relief.map fun t => decide (t ≠ .other)) ⋏
  o.temporaryOrPermanentOrderOrJudgment ⋏ o.inForceForVictimAgainstActorAtEvent ⋏
  o.actorKnowsOutstandingOrder
def anyOrder : List Order → Tri
 | [] => some false
 | o :: rest => o.matches ⋎ anyOrder rest
-- Supply [unknown order] for incomplete search rather than [].
structure Incident where
  conduct : Battery := {}
  victimYears : Option Nat := none
  actorYears : Option Nat := none
  samePriorConvictionBeforeAct : Tri := none
  causedBodilyInjury : Tri := none
  harm : Outcome := {}
  pregnantAtEvent : Tri := none
  knewPregnancy : Tri := none
  reasonToKnowPregnancy : Tri := none
  orders : List Order := [{}]
def Incident.sbi (x : Incident) := x.harm.severe x.causedBodilyInjury
def Incident.pregnancy (x : Incident) :=
  x.pregnantAtEvent ⋏ (x.knewPregnancy ⋎ x.reasonToKnowPregnancy)
def Incident.child (x : Incident) := atLeast 18 x.actorYears ⋏ under 14 x.victimYears
inductive Branch where | a | aRepeat | b | ci | cii | ciii | civ deriving DecidableEq, Repr
def condition (x : Incident) : Branch → Tri
 | .a => atLeast 60 x.victimYears
 | .aRepeat => atLeast 60 x.victimYears ⋏ x.samePriorConvictionBeforeAct
 | .b => some true
 | .ci => x.sbi
 | .cii => x.pregnancy
 | .ciii => anyOrder x.orders
 | .civ => x.child
def matchesBranch (x : Incident) (k : Branch) := x.conduct.abdw ⋏ condition x k
def aggravated (x : Incident) :=
  x.conduct.abdw ⋏ (x.sbi ⋎ x.pregnancy ⋎ anyOrder x.orders ⋎ x.child)

-- The second paragraph of (a) states a floor; do not infer its ceiling here.
inductive Venue where | state | jail | correction deriving DecidableEq, Repr
inductive Choice where
 | term (venue : Venue) (maxMonths : Nat)
 | fine (maxUSD : Nat)
 | bothTermFine (venue : Venue) (maxMonths maxUSD : Nat)
 | prisonFloor (minMonths : Nat)
 deriving DecidableEq, Repr
def alternatives (stateMonths fineUSD : Nat) : List Choice :=
  [.term .state stateMonths,.term .correction 30,.fine fineUSD,
   .bothTermFine .state stateMonths fineUSD,.bothTermFine .correction 30 fineUSD]
def sanctions : Branch → List Choice
 | .a => [.term .state 120,.fine 1000,.term .jail 30]
 | .aRepeat => [.prisonFloor 24]
 | .b => alternatives 120 5000
 | .ci | .cii | .ciii | .civ => alternatives 180 10000
-- Ordinary (a) sanction menu is withheld until repeat status is settled.
def penaltyGate (x : Incident) (k : Branch) : Tri :=
  match k with
  | .a => matchesBranch x .a ⋏ neg x.samePriorConvictionBeforeAct
  | _ => matchesBranch x k
def penalty (x : Incident) (k : Branch) : Option (List Choice) :=
  match penaltyGate x k with
  | some true => some (sanctions k)
  | some false => some []
  | none => none
inductive Restricted where
 | reduction | probation | parole | furlough | workRelease | goodConductDeduction
 deriving DecidableEq, Repr
def serviceBar (sentencedAsRepeat : Tri) (servedMonths : Option Nat) (_ : Restricted) :=
  sentencedAsRepeat ⋏ under 24 servedMonths
-- Separate discretionary temporary release, not ordinary parole or furlough.
inductive Purpose where
 | funeralKinOrSpouse | criticalVisitCloseRelativeOrSpouse
 | emergencyMedical (unavailableInside : Tri) | other
 deriving Repr
def purposeOK : Purpose → Tri
 | .funeralKinOrSpouse | .criticalVisitCloseRelativeOrSpouse => some true
 | .emergencyMedical u => u
 | .other => some false
def canGrant (sentencedAsRepeat qualifiedOfficialRecommendation officerCustody : Tri)
    (p : Purpose) :=
  sentencedAsRepeat ⋏ qualifiedOfficialRecommendation ⋏ officerCustody ⋏ purposeOK p
-- This exclusion concerns the court power in c.276 §87. It is keyed to the
-- charge under subsection (a), independent of an adjudicated repeat sentence.
def excluded87 (chargedUnderA : Tri) (ageForCharge : Option Nat) :=
  chargedUnderA ⋏ atLeast 18 ageForCharge

def intentional : Battery :=
  { inherentlyDangerous := some false, dangerousAsUsed := some true, touchedAnother := some true,
    touchedThroughInstrument := some true, intendedTouch := some true, noJustification := some true,
    conductReckless := some false }
def adult : Incident :=
  { conduct := intentional, victimYears := some 60, actorYears := some 34,
    samePriorConvictionBeforeAct := some false, causedBodilyInjury := some false,
    pregnantAtEvent := some false, orders := [] }
def validOrder : Order :=
  ⟨some 41362, some .restraining, some true, some true, some true⟩
def overlap : Incident :=
  { adult with
    victimYears := some 27, pregnantAtEvent := some true,
    knewPregnancy := some false, reasonToKnowPregnancy := some true,
    orders := [validOrder], causedBodilyInjury := some true,
    harm := { lossOrImpairmentLimb := some true } }
theorem noWeapon (b : Battery) (h : b.weapon = some false) : b.abdw = some false := by
  unfold Battery.abdw
  rw [h]
  generalize (b.intended ⋎ b.reckless) = t
  cases t with
  | none => rfl
  | some z => cases z <;> rfl
theorem notMerePossession :
    ({ intentional with touchedThroughInstrument := some false } : Battery).abdw = some false := by decide
theorem intentNeedsNoInjury : matchesBranch adult .b = some true ∧
    matchesBranch adult .ci = some false := by decide
theorem recklessNotEnoughAlone :
    let b : Battery := { inherentlyDangerous := some true, touchedAnother := some false,
                         conductReckless := some true, instrumentCausedThatInjury := some true }
    ({ b with conductCausedNontrivialInjury := some false } : Battery).abdw = some false ∧
    ({ b with conductCausedNontrivialInjury := some true } : Battery).abdw = some true := by decide
theorem age60 : matchesBranch adult .a = some true ∧
    matchesBranch { adult with victimYears := some 59 } .a = some false := by decide
theorem noPriorGuess :
    let x := { adult with samePriorConvictionBeforeAct := none }
    matchesBranch x .a = some true ∧ penalty x .a = none ∧ penalty x .aRepeat = none := by decide
theorem noDualMenu (x : Incident) :
    ¬ (penaltyGate x .a = some true ∧ penaltyGate x .aRepeat = some true) := by
  unfold penaltyGate matchesBranch
  simp only [condition]
  generalize x.conduct.abdw = p
  generalize atLeast 60 x.victimYears = q
  generalize x.samePriorConvictionBeforeAct = r
  have cases3 (z : Tri) : z = none ∨ z = some true ∨ z = some false := by
    cases z with
    | none => exact .inl rfl
    | some b => cases b <;> decide
  rcases cases3 p with rfl|rfl|rfl <;> rcases cases3 q with rfl|rfl|rfl <;>
    rcases cases3 r with rfl|rfl|rfl <;> decide
theorem simultaneous :
    matchesBranch overlap .ci = some true ∧ matchesBranch overlap .cii = some true ∧
    matchesBranch overlap .ciii = some true := by decide
theorem pregnancyNotAutomatic :
    matchesBranch { overlap with reasonToKnowPregnancy := some false } .cii = some false ∧
    matchesBranch { overlap with reasonToKnowPregnancy := none } .cii = none := by decide
theorem noKnownOrder :
    anyOrder [{ validOrder with actorKnowsOutstandingOrder := some false }] = some false ∧
    anyOrder [{ validOrder with issuedUnder := some 1 }] = some false ∧
    anyOrder [{ validOrder with inForceForVictimAgainstActorAtEvent := some false }] = some false := by decide
theorem singleOrderWitness :
    anyOrder [{ validOrder with actorKnowsOutstandingOrder := some false },
              { validOrder with inForceForVictimAgainstActorAtEvent := some false }] = some false := by decide
theorem incompleteOrder : anyOrder [{}] = none ∧ anyOrder [{},validOrder] = some true := by decide
theorem childEdges :
    matchesBranch { adult with victimYears := some 13, actorYears := some 18 } .civ = some true ∧
    matchesBranch { adult with victimYears := some 14, actorYears := some 18 } .civ = some false ∧
    matchesBranch { adult with victimYears := some 13, actorYears := some 17 } .civ = some false := by decide
theorem service (n : Nat) :
    serviceBar (some true) (some n) .parole = some true ↔ n < 24 := by
  by_cases h : n < 24 <;> simp [serviceBar,under,h,both]
theorem serviceVsPermission :
    serviceBar (some true) (some 23) .parole = some true ∧
    canGrant (some true) (some true) (some true) (.emergencyMedical (some true)) = some true ∧
    canGrant (some true) (some true) (some true) (.emergencyMedical (some false)) = some false := by decide
theorem noGeneralLeave :
    canGrant (some true) (some true) (some true) .other = some false ∧
    canGrant (some true) (some true) (some false) .funeralKinOrSpouse = some false ∧
    canGrant (some true) (some false) (some true) .criticalVisitCloseRelativeOrSpouse = some false := by decide
theorem probationSeparate :
    excluded87 (some true) (some 18) = some true ∧ excluded87 (some true) (some 17) = some false ∧
    serviceBar (some true) (some 24) .probation = some false := by decide
theorem distinctSanctions :
    sanctions .a ≠ sanctions .b ∧ sanctions .aRepeat = [.prisonFloor 24] ∧
    sanctions .ci = sanctions .civ := by decide
end MA15
#print axioms MA15.noWeapon
#print axioms MA15.notMerePossession
#print axioms MA15.intentNeedsNoInjury
#print axioms MA15.recklessNotEnoughAlone
#print axioms MA15.age60
#print axioms MA15.noPriorGuess
#print axioms MA15.noDualMenu
#print axioms MA15.simultaneous
#print axioms MA15.pregnancyNotAutomatic
#print axioms MA15.noKnownOrder
#print axioms MA15.singleOrderWitness
#print axioms MA15.incompleteOrder
#print axioms MA15.childEdges
#print axioms MA15.service
#print axioms MA15.serviceVsPermission
#print axioms MA15.noGeneralLeave
#print axioms MA15.probationSeparate
#print axioms MA15.distinctSanctions
