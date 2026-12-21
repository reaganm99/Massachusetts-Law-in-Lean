import Std

/- Massachusetts c.266 §§25–28. The two statutory restitution routes are
   deliberately separate. Facts are event-specific adjudicated predicates. -/
namespace Theft
abbrev T := Option Bool
def y : T := some true
def n : T := some false
def both : T → T → T
  | some false, _ | _, some false => n
  | some true, some true => y
  | _, _ => none
def alt : T → T → T
  | some true, _ | _, some true => y
  | some false, some false => n
  | _, _ => none
def every (xs : List T) := xs.foldr both y
def anyOf (xs : List T) := xs.foldr alt n
def neg (v : T) := v.map Bool.not
def atLeast (a : Option Nat) (k : Nat) := a.map fun x => decide (k ≤ x)
def byRepeat (repeatFlag : T) (later first : Bool) : T :=
  if later = first then some first else repeatFlag.map fun r => if r then later else first

structure FromPerson where
  unlawfulTaking : T
  carriedAway : T
  ownedOrPossessedByOther : T
  onPerson : T
  legalControl : T
  permanentDeprivationIntent : T
  deriving Repr
def base25 (f : FromPerson) :=
  every [f.unlawfulTaking,f.carriedAway,f.ownedOrPossessedByOther,
    alt f.onPerson f.legalControl,f.permanentDeprivationIntent]
def elder25 (f : FromPerson) (victimAge : Option Nat) :=
  both (base25 f) (atLeast victimAge 65)
def repeat25 (f : FromPerson) (victimAge : Option Nat) (earlier25aConviction : T) :=
  both (elder25 f victimAge) earlier25aConviction
def no87 (charged25a : T) (accusedAge : Option Nat) := both charged25a (atLeast accusedAge 17)
def firstYearBar (repeatConviction : T) (servedMonths : Option Nat) :=
  both repeatConviction (neg (atLeast servedMonths 12))

-- §26 repealed. No executable charge.
structure Tool where
  theft : T
  isTool : T
  belongsToContractor : T
  belongsToBuilder : T
  belongsToMechanic : T
  fromBuilding : T
  construction : T
  completion : T
  alteration : T
  repair : T
  deriving Repr
def theft27 (a : Tool) :=
  every [a.theft,a.isTool,anyOf [a.belongsToContractor,a.belongsToBuilder,a.belongsToMechanic],
    a.fromBuilding,anyOf [a.construction,a.completion,a.alteration,a.repair]]
-- Monetary amounts in cents. Zero designates a component not imposed.
def toolSanction (prior : T) (months cents : Nat) :=
  byRepeat prior
    (decide ((months > 0 ∨ cents > 0) ∧ (months = 0 ∨ months = 6) ∧ (cents = 0 ∨ cents = 10000)))
    (decide ((months > 0 ∨ cents > 0) ∧ months ≤ 6 ∧ cents ≤ 10000))

inductive Vehicle where | motor | trailer | other deriving Repr, DecidableEq
def covered (v : Option Vehicle) := v.map fun k => decide (k ≠ .other)
structure Fraud where
  item : Option Vehicle
  theftInsuranceThen : T
  intentDefraudInsurer : T
  removes : T
  hides : T
  aidsCoveredAct : T
  abetsCoveredAct : T
  deriving Repr
-- Both own and another's insured vehicles qualify.
def fraud27A (f : Fraud) :=
  every [covered f.item,f.theftInsuranceThen,f.intentDefraudInsurer,
    anyOf [f.removes,f.hides,f.aidsCoveredAct,f.abetsCoveredAct]]

structure Handling where
  buys : T
  receives : T
  possesses : T
  concealsVehicle : T
  controls : T
  stolen : T
  knows : T
  reasonToKnow : T
  deriving Repr
def receiving28 (v : Option Vehicle) (h : Handling) :=
  every [covered v,h.stolen,anyOf [h.buys,h.receives,h.possesses,h.concealsVehicle,h.controls],
    alt h.knows h.reasonToKnow]
-- Evidence of tampering is not an assignment of the mental element.
def tamperEvidence (idOnVehicleTrailerOrPart tampering intentional malicious : T) :=
  every [idOnVehicleTrailerOrPart,tampering,intentional,malicious]
def theft28 (v : Option Vehicle) (steals : T) := both (covered v) steals
def damage28 (v : Option Vehicle) (damage malicious : T) := every [covered v,damage,malicious]
def parts28 (v : Option Vehicle) (takesWithoutAuthority stealsPart stealsAccessory : T) :=
  every [v.map (fun k => decide (k = .motor)),takesWithoutAuthority,alt stealsPart stealsAccessory]
def hideThief28b (thiefOfMotorOrTrailer hidesPerson knowsThief : T) :=
  every [thiefOfMotorOrTrailer,hidesPerson,knowsThief]
def incompatibleConvictions (sameVehicle convictionTheft convictionReceiving : T) :=
  every [sameVehicle,convictionTheft,convictionReceiving]

inductive Count where | elder | ordinary | insured | motor | hideThief deriving Repr, DecidableEq
inductive Custody where | state | jail | house | absent deriving Repr, DecidableEq
-- Specific sanction components in whole months. See README re §28(b).
def maxMonths : Count → Custody → Nat
  | _,.absent => 0
  | .elder,.house | .ordinary,.house => 0
  | .motor,.state => 180
  | .hideThief,.state => 120
  | _,.state => 60
  | _,_ => 30
def minMonths (c : Count) (p : Custody) (subsequent : Bool) : Nat :=
  match c,p with
  | _,.absent => 0
  | .elder,_ => if subsequent then 24 else 1
  | .insured,.jail | .insured,.house => 12
  | .insured,.state | .motor,_ => if subsequent then 12 else 1
  | _,_ => 1
def fineOK (c : Count) (cents : Nat) : Bool :=
  match c with
  | .elder | .ordinary => cents == 0
  | .insured => decide (50000 ≤ cents ∧ cents ≤ 500000)
  | .motor => decide (cents ≤ 1500000)
  | .hideThief => decide (cents ≤ 500000)
def choice (c : Count) (p : Custody) (m f : Nat) (subsequent : Bool) : Bool :=
  fineOK c f && decide (minMonths c p subsequent ≤ m ∧ m ≤ maxMonths c p) &&
    (p != .absent || (f > 0 && (c == .hideThief || (c == .motor && !subsequent))))
def sanction (c : Count) (p : Custody) (m f : Nat) (prior : T) :=
  byRepeat prior (choice c p m f true) (choice c p m f false)
-- Temporal and procedural effects are separate from sentence selection.
def noFileOrContinue (q : Count) (prosecuted : T) :=
  both prosecuted (some (q == .insured || q == .motor))
def repeatBenefitsBar (q : Count) (repeatConviction : T) := noFileOrContinue q repeatConviction
def suspensionOrReductionBar (q : Count) (repeatConviction : T) (months : Option Nat) :=
  firstYearBar (repeatBenefitsBar q repeatConviction) months
inductive Recommender where | warden | superintendent | inCharge | countyAdministrator | other
  deriving DecidableEq
inductive Purpose where
  | funeral (spouse nextKin : T)
  | visit (spouse closeRelative criticallyIll : T)
  | emergencyMedical (unavailable : T)
  | other
def temporary (q : Count) (eligibleOffender commissioner officerCustody : T)
    (source : Option Recommender) (reason : Purpose) : T :=
  let recommendation := source.map fun r => decide (r ≠ .other ∧ (q ≠ .insured ∨ r ≠ .countyAdministrator))
  let purpose := match reason with
    | .funeral s k => alt s k
    | .visit s c ill => both (alt s c) ill
    | .emergencyMedical unavailable => unavailable
    | .other => n
  every [some (q == .elder || q == .insured || q == .motor),eligibleOffender,
    commissioner,recommendation,officerCustody,purpose]

-- §28(c), post-2018. Assess each conviction separately.
def reportAndRevoke (conviction delinquencyFor28 maliciousDamageCount : T) :=
  both (alt conviction delinquencyFor28) (neg maliciousDamageCount)
inductive Pending where | appeal | newTrial | exceptions | neither deriving Repr
inductive Licence where | outside | reinstate | waitPeriod | barExpired deriving Repr, DecidableEq
def licence (coveredRevocation favorable repeatOffense : T) (yearsFromRevocation : Option Nat)
    (_ : Pending) : Option Licence := do
  let applies ← coveredRevocation
  if !applies then return .outside
  let success ← favorable
  if success then return .reinstate
  let yrs ← yearsFromRevocation
  let expired ← byRepeat repeatOffense (decide (5 ≤ yrs)) (decide (1 ≤ yrs))
  return if expired then .barExpired else .waitPeriod

-- §27A and §29 (as applied to §28(a)): if a fine is imposed, target double
-- adjudicated loss whenever feasible and compatible with the stated limits.
def doubleInRange (c : Count) (loss : Nat) :=
  (c == .insured || c == .motor) && decide (0 < loss) && fineOK c (2*loss)
def doubleTarget (c : Count) (fineSelected otherwiseFeasible : T) (loss : Option Nat) : T :=
  every [fineSelected,otherwiseFeasible,loss.map (doubleInRange c)]

-- §276:92A and c.266 §§27A,29, distinct statutory coverage.
inductive Case where | tools27 | fraud27A | vehicle28a | thief28b | person25 deriving Repr, DecidableEq
def general (c : Case) := c == .tools27 || c == .vehicle28a || c == .thief28b
def specificRule (c : Case) := c == .vehicle28a || c == .fraud27A
def needsHearing (c : Case) (convicted : T) :=
  both (some (general c || specificRule c)) convicted
def recipientCleared (aggrieved consent : T) := alt (neg aggrieved) consent
def exception92 (extraordinary contraryToVictimAndJustice findingRecorded : T) :=
  every [extraordinary,contraryToVictimAndJustice,findingRecorded]
def order92 (c : Case) (convicted appropriateRecipient causalFinancialLoss aggrieved consent exception : T) :=
  every [some (general c),convicted,appropriateRecipient,causalFinancialLoss,
    recipientCleared aggrieved consent,neg exception]
def orderSpecific (c : Case) (convicted causalInsurerLoss aggrieved consent : T) :=
  every [some (specificRule c),convicted,causalInsurerLoss,recipientCleared aggrieved consent]
def petitionSpecific (ordered realOrImpendingChange : T) := both ordered realOrImpendingChange
def reliefSpecific (ordered realOrImpendingChange substantialHardshipFromChange : T) :=
  every [ordered,realOrImpendingChange,substantialHardshipFromChange]

-- Default procedure. No contention that statutory predicates suffice to
-- enter contempt without required judicial process.
structure Default where
  c : Case
  validOrder : T
  defaulted : T
  goodFaith : T
  defendantMotion : T
  deriving Repr
def Default.trigger (d : Default) := both d.validOrder d.defaulted
def Default.mayContempt92 (d : Default) :=
  every [some (general d.c),d.trigger,neg d.goodFaith]
def Default.mustContemptSpecific (d : Default) :=
  every [some (specificRule d.c),d.trigger,neg d.goodFaith]
def Default.mayModify92 (d : Default) :=
  every [some (general d.c),d.trigger,d.goodFaith,d.defendantMotion]
def Default.noCompleteWaiver (d : Default) :=
  every [some (specificRule d.c),d.trigger,d.goodFaith]
-- Conditional sensitivity only. Assume no prior payment, one or more
-- installments, and a proposed waiver of one specified installment in full.
def reading92 (d : Default) (target total : Nat) :=
  both d.mayModify92 (some (decide (0 < target ∧ target ≤ total)))
def prohibition (d : Default) (target total : Nat) :=
  both d.noCompleteWaiver (some (decide (0 < total ∧ total - target = 0)))
def waiverTension (d : Default) (target total : Nat) :=
  both (reading92 d target total) (prohibition d target total)
def harmonized (d : Default) (target total : Nat) :=
  both (reading92 d target total) (neg (prohibition d target total))
def oneDefault : Default := ⟨.vehicle28a,y,y,y,y⟩
def elderExample : FromPerson := ⟨y,y,y,n,y,y⟩
def repair : Tool := ⟨y,y,n,n,y,y,n,n,n,y⟩
def hiddenCar : Handling := ⟨n,n,n,y,n,y,n,y⟩

-- Independent procedural checks for Rule 49 post-trial requests, only
-- where that rule applies. Never infer permission for contempt from default.
def requestAfterTrial (beforeCompletion judicialPermission goodCause : T) (daysAfterDisposition : Option Nat) :=
  alt beforeCompletion (every [judicialPermission,goodCause,daysAfterDisposition.map fun d => decide (d ≤ 60)])
def capAndSchedule (loss award capacity installment : Nat) :=
  decide (award ≤ loss ∧ installment ≤ capacity ∧ installment ≤ award)
-- A weak permission does not require non-exercise to remain available.
def weakContempt (action : Bool) := action = true
def discretionaryContempt (canAct canDecline : Bool) := canAct = true ∧ canDecline = true
def compulsoryContempt (canAct canDecline : Bool) := canAct = true ∧ canDecline = false
-- Parameterized alternative to requiring imprisonment on repeat §28(a)
-- when the explicit fine-only option is read to survive the reduction bar.
def repeatFineAlternative (f : Nat) := decide (0 < f ∧ f ≤ 1500000)

theorem ages :
    elder25 elderExample (some 64) = n ∧ elder25 elderExample (some 65) = y ∧
    elder25 elderExample none = none ∧ base25 elderExample = y := by decide
theorem seventeen :
    no87 y (some 16) = n ∧ no87 y (some 17) = y ∧ no87 n (some 18) = n := by decide
theorem differentClocks :
    sanction .elder .jail 12 0 y = n ∧ sanction .elder .jail 24 0 y = y ∧
    firstYearBar y (some 11) = y ∧ firstYearBar y (some 12) = n := by decide
theorem priorGate :
    repeat25 elderExample (some 65) none = none ∧ repeat25 elderExample (some 64) none = n := by decide
theorem control :
    base25 {elderExample with legalControl := n} = n ∧ base25 {elderExample with legalControl := none} = none := by decide
theorem contractorAlternative :
    theft27 repair = y ∧ theft27 {repair with belongsToMechanic := n} = n ∧
    theft27 {repair with repair := n} = n := by decide
theorem repeatTool :
    toolSanction n 5 0 = y ∧ toolSanction y 5 0 = n ∧ toolSanction y 6 0 = y ∧
    toolSanction y 0 9999 = n ∧ toolSanction y 0 10000 = y := by decide
theorem amountDoesNotCure :
    toolSanction y 5 10000 = n ∧ toolSanction y 6 9999 = n ∧ toolSanction y 6 10000 = y := by decide
theorem missingPrior : toolSanction none 6 10000 = y ∧ toolSanction none 5 0 = none := by decide
theorem differenceTools (m : Nat) :
    (toolSanction n m 0 = y ∧ toolSanction y m 0 = n) ↔ 0 < m ∧ m < 6 := by
  by_cases h : m = 0
  · subst m; decide
  by_cases k : m = 6
  · subst m; decide
  by_cases l : m < 6
  · have z : 0 < m := by omega
    have u : m ≤ 6 := by omega
    simp [toolSanction,byRepeat,y,n,k,h,z,l,u]
  · have u : ¬ m ≤ 6 := by omega
    simp [toolSanction,byRepeat,y,n,k,h,l,u]
theorem fraudAid :
    fraud27A ⟨some .trailer,y,y,n,n,y,n⟩ = y ∧
    fraud27A ⟨some .trailer,n,y,n,n,y,n⟩ = n ∧
    fraud27A ⟨some .motor,y,none,y,n,n,n⟩ = none := by decide
theorem insuredChoice :
    sanction .insured .house 11 50000 n = n ∧ sanction .insured .house 12 50000 n = y ∧
    sanction .insured .state 12 49999 n = n ∧ sanction .insured .state 61 500000 n = n := by decide
theorem evidenceOnly :
    tamperEvidence y y y y = y ∧ tamperEvidence y y y n = n ∧
    receiving28 (some .motor) {hiddenCar with knows := none, reasonToKnow := none} = none := by decide
theorem distinguishThief :
    receiving28 (some .trailer) hiddenCar = y ∧ hideThief28b y y n = n ∧
    hideThief28b y y y = y := by decide
theorem noDualConviction :
    incompatibleConvictions y y y = y ∧ incompatibleConvictions n y y = n := by decide
theorem stolenRequired :
    receiving28 (some .motor) {hiddenCar with stolen := n} = n := by decide
theorem trailerLimit :
    parts28 (some .trailer) y y n = n ∧ parts28 (some .motor) y y n = y ∧
    theft28 (some .trailer) y = y ∧ damage28 (some .trailer) y y = y := by decide
theorem takingAlone : parts28 (some .motor) y n n = n := by decide
theorem fines :
    sanction .motor .absent 0 1500000 n = y ∧ sanction .motor .absent 0 1500001 n = n ∧
    sanction .hideThief .absent 0 500000 none = y ∧ sanction .hideThief .absent 0 500001 none = n := by decide
theorem repeatVehicle :
    sanction .motor .state 11 0 y = n ∧ sanction .motor .state 12 0 y = y ∧
    sanction .motor .jail 11 0 none = none := by decide
theorem noAutomaticProcess :
    noFileOrContinue .motor y = y ∧ noFileOrContinue .hideThief y = n ∧
    repeatBenefitsBar .insured y = y ∧ suspensionOrReductionBar .insured y (some 12) = n := by decide
theorem releaseAuthority :
    temporary .elder y y y (some .countyAdministrator) (.funeral y n) = y ∧
    temporary .insured y y y (some .countyAdministrator) (.funeral y n) = n ∧
    temporary .motor y y y (some .countyAdministrator) (.funeral y n) = y := by decide
theorem releaseScope :
    temporary .insured y y y (some .warden) (.emergencyMedical n) = n ∧
    temporary .elder y y n (some .warden) (.visit y n y) = n ∧
    temporary .motor y y y none (.visit y n y) = none := by decide
theorem damageExemption :
    damage28 (some .motor) y y = y ∧ reportAndRevoke y n y = n ∧
    reportAndRevoke n y y = n ∧ reportAndRevoke n y n = y := by decide
theorem noStay (v f r : T) (k : Option Nat) (p : Pending) :
    licence v f r k p = licence v f r k .neither := by rfl
theorem favorable :
    licence y y none none .newTrial = some .reinstate ∧
    licence n y none none .newTrial = some .outside := by decide
theorem anniversaries :
    licence y n n (some 0) .appeal = some .waitPeriod ∧
    licence y n n (some 1) .appeal = some .barExpired ∧
    licence y n y (some 4) .exceptions = some .waitPeriod ∧
    licence y n y (some 5) .exceptions = some .barExpired := by decide
theorem unknownRecord :
    licence y n none (some 0) .neither = some .waitPeriod ∧
    licence y n none (some 1) .neither = none ∧
    licence y n none (some 5) .neither = some .barExpired := by decide
theorem doubledFraud (loss : Nat) :
    doubleInRange .insured loss = true ↔ 25000 ≤ loss ∧ loss ≤ 250000 := by
  simp [doubleInRange,fineOK]
  omega
theorem doubledMotor (loss : Nat) :
    doubleInRange .motor loss = true ↔ 0 < loss ∧ loss ≤ 750000 := by
  simp [doubleInRange,fineOK]
  omega
theorem doubleNotAutomatic :
    doubleTarget .motor n y (some 50000) = n ∧
    doubleTarget .insured y none (some 25000) = none ∧
    doubleTarget .insured y y (some 24999) = n := by decide
theorem overlapping (c : Case) :
    (general c = true ∧ specificRule c = true) ↔ c = .vehicle28a := by cases c <;> decide
theorem noConsent :
    order92 .vehicle28a y y y y n n = n ∧ orderSpecific .vehicle28a y y y n = n ∧
    needsHearing .vehicle28a y = y := by decide
theorem exceptional :
    order92 .tools27 y y y y y (exception92 y y y) = n ∧
    order92 .tools27 y y y y y (exception92 y y none) = none := by decide
theorem changeRequired :
    petitionSpecific y y = y ∧ reliefSpecific y n y = n ∧ reliefSpecific y y none = none := by decide
theorem modalDifference :
    let bad := {oneDefault with goodFaith := n}
    bad.mayContempt92 = y ∧ bad.mustContemptSpecific = y ∧
    oneDefault.mayContempt92 = n ∧ oneDefault.mustContemptSpecific = n := by decide
theorem goodFaithUnknown :
    waiverTension {oneDefault with goodFaith := none} 100 100 = none ∧
    waiverTension {oneDefault with defendantMotion := n} 100 100 = n := by decide
theorem onlyOne :
    waiverTension oneDefault 10000 10000 = y ∧ waiverTension oneDefault 10000 20000 = n := by decide
theorem andTwo (a b : Bool) : both (some a) (some b) = some (a && b) := by
  cases a <;> cases b <;> rfl
theorem fullOnly (target total : Nat) :
    waiverTension oneDefault target total = y ↔ 0 < target ∧ target = total := by
  have h : oneDefault.mayModify92 = some true := by decide
  have k : oneDefault.noCompleteWaiver = some true := by decide
  simp [waiverTension,reading92,prohibition,h,k,andTwo,y]
  omega
theorem narrowed (target total : Nat) :
    harmonized oneDefault target total = y ↔ 0 < target ∧ target < total := by
  have h : oneDefault.mayModify92 = some true := by decide
  have k : oneDefault.noCompleteWaiver = some true := by decide
  simp [harmonized,reading92,prohibition,h,k,andTwo,y,neg]
  omega

theorem hearingTiming :
    requestAfterTrial n y y (some 60) = y ∧ requestAfterTrial n y y (some 61) = n ∧
    requestAfterTrial n y n (some 1) = n ∧ requestAfterTrial y none none none = y := by decide
theorem capacityDistinct : capAndSchedule 10000 10000 1000 1000 = true ∧
    capAndSchedule 10000 10000 1000 1001 = false := by decide
theorem weakCompatible : ∃ a d, weakContempt a ∧ compulsoryContempt a d :=
  ⟨true,false,rfl,rfl,rfl⟩
theorem strongIncompatible (a d : Bool) :
    ¬ (discretionaryContempt a d ∧ compulsoryContempt a d) := by
  simp [discretionaryContempt,compulsoryContempt]
  intro _ h
  simp [h]
theorem fineChoiceSensitivity :
    repeatFineAlternative 10000 = true ∧ sanction .motor .absent 0 10000 y = n := by decide
-- Positive examples tied to the directory. A component match is not an
-- assertion that the example satisfies other provisions of Massachusetts law.
def insuredExample : Fraud := ⟨some .motor,y,y,y,n,n,n⟩
def rows : List (Nat × T × T) :=
  [(1558,base25 elderExample,sanction .ordinary .jail 30 0 none),
   (1559,elder25 elderExample (some 65),sanction .elder .state 60 0 n),
   (1560,repeat25 elderExample (some 65) y,sanction .elder .state 24 0 y),
   (1561,theft27 repair,toolSanction n 5 5000),
   (1562,theft27 repair,toolSanction y 6 10000),
   (1563,fraud27A insuredExample,sanction .insured .house 12 50000 n),
   (1564,fraud27A insuredExample,sanction .insured .state 12 50000 y),
   (1565,receiving28 (some .motor) hiddenCar,sanction .motor .state 180 0 n),
   (1566,theft28 (some .motor) y,sanction .motor .jail 12 0 y),
   (1567,hideThief28b y y y,sanction .hideThief .state 120 0 none)]
def check : IO Unit := do
  for (i,a,b) in rows do
    unless a == y && b == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut checked := 0
  for total in [0:21] do
    for target in [0:21] do
      unless waiverTension oneDefault target total == some (decide (0 < target ∧ target = total)) &&
        harmonized oneDefault target total == some (decide (0 < target ∧ target < total)) do
          throw (IO.userError "remission test")
      checked := checked + 1
  IO.println s!"PASS {checked} ordered amount pairs"
#eval check
end Theft
#print axioms Theft.ages
#print axioms Theft.seventeen
#print axioms Theft.differentClocks
#print axioms Theft.priorGate
#print axioms Theft.control
#print axioms Theft.contractorAlternative
#print axioms Theft.repeatTool
#print axioms Theft.amountDoesNotCure
#print axioms Theft.missingPrior
#print axioms Theft.differenceTools
#print axioms Theft.fraudAid
#print axioms Theft.insuredChoice
#print axioms Theft.evidenceOnly
#print axioms Theft.distinguishThief
#print axioms Theft.noDualConviction
#print axioms Theft.stolenRequired
#print axioms Theft.trailerLimit
#print axioms Theft.takingAlone
#print axioms Theft.fines
#print axioms Theft.repeatVehicle
#print axioms Theft.noAutomaticProcess
#print axioms Theft.releaseAuthority
#print axioms Theft.releaseScope
#print axioms Theft.damageExemption
#print axioms Theft.noStay
#print axioms Theft.favorable
#print axioms Theft.anniversaries
#print axioms Theft.unknownRecord
#print axioms Theft.doubledFraud
#print axioms Theft.doubledMotor
#print axioms Theft.doubleNotAutomatic
#print axioms Theft.overlapping
#print axioms Theft.noConsent
#print axioms Theft.exceptional
#print axioms Theft.changeRequired
#print axioms Theft.modalDifference
#print axioms Theft.goodFaithUnknown
#print axioms Theft.onlyOne
#print axioms Theft.andTwo
#print axioms Theft.fullOnly
#print axioms Theft.narrowed
#print axioms Theft.hearingTiming
#print axioms Theft.capacityDistinct
#print axioms Theft.weakCompatible
#print axioms Theft.strongIncompatible
#print axioms Theft.fineChoiceSensitivity
