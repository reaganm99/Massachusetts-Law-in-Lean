import Std
namespace MAPartner
-- c.108A §6 uses a local conflict gate per rule when applying it to limited partnerships.
def applicable6 (people : Nat) (coOwners profit registered otherStatute pre1923 limited conflict : Bool) :=
  if limited then !conflict
  else registered || (people ≥ 2 && coOwners && profit && (!otherStatute || pre1923))
inductive Purpose where
  | ordinaryShare | debt | wagesRent | widowOrRepresentativeAnnuity | loanInterest | salePrice
  deriving DecidableEq
def prima7 (receivedProfit : Bool) (purpose : Purpose) := receivedProfit && purpose == .ordinaryShare
theorem loanNotEnough : prima7 true .loanInterest = false ∧ prima7 true .ordinaryShare = true := by decide
inductive Special where
  | routine | creditorAssignment | goodwill | makesBusinessImpossible | confessJudgment | arbitrationOrReference
  deriving DecidableEq
structure Act where
  member : Bool := true
  apparentlyUsual : Bool := true
  actual : Bool := false
  approvedByOthers : Bool := false
  knowsLack : Bool := false
  knownRestrictionViolated : Bool := false
  fewerThanAll : Bool := true
  abandoned : Bool := false
  action : Special := .routine
def blocked9 (x : Act) := x.fewerThanAll && x.action != .routine &&
  !x.approvedByOthers && !x.abandoned
def binds9 (x : Act) := x.member && !x.knownRestrictionViolated && !blocked9 x &&
  (if x.apparentlyUsual then x.actual || x.approvedByOthers || !x.knowsLack else x.approvedByOthers)
-- Scope of an evidentiary admission must be found independently from external binding effect.
def evidence11 (member admission representation affairs inChapterScope : Bool) :=
  member && (admission || representation) && affairs && inChapterScope
theorem scopeNotAssumed : binds9 {} = true ∧ evidence11 true true false true false = false ∧
    evidence11 true false true true true = true ∧ binds9 {action := .goodwill} = false := by decide
theorem restrictions (x : Act) : binds9 {x with knownRestrictionViolated := true} = false := by
  simp [binds9]
structure Wrong where
  partner : Bool := true
  wrongfulAction : Bool := false
  wrongfulOmission : Bool := true
  ordinaryCourse : Bool := true
  authorized : Bool := false
  causedLossOrInjury : Bool := true
  victimPartner : Bool := false
  incurredPenalty : Bool := false
def charge13 (x : Wrong) := x.partner && (x.wrongfulAction || x.wrongfulOmission) &&
  (x.ordinaryCourse || x.authorized) && ((x.causedLossOrInjury && !x.victimPartner) || x.incurredPenalty)
def extent13 (x : Wrong) (actingPartnerLiability : Nat) := if charge13 x then actingPartnerLiability else 0
theorem coPartner : charge13 {victimPartner := true} = false ∧
    charge13 {victimPartner := true,incurredPenalty := true} = true := by decide
theorem unauthorizedOrdinary (n : Nat) : extent13 {} n = n := rfl
structure Custody where
  outsiderMoneyOrProperty : Bool := true
  receivedByPartner : Bool := true
  apparentAuthority : Bool := true
  samePartnerMisapplied : Bool := true
  firmReceivedInBusiness : Bool := false
  misappliedByPartnerInCustody : Bool := false
def individual14 (x : Custody) := x.receivedByPartner && x.apparentAuthority && x.samePartnerMisapplied
def firm14 (x : Custody) := x.firmReceivedInBusiness && x.misappliedByPartnerInCustody
def charge14 (x : Custody) := x.outsiderMoneyOrProperty && (individual14 x || firm14 x)
def makeGood14 (x : Custody) (loss : Nat) := if charge14 x then loss else 0
def secondOnly : Custody := {apparentAuthority := false,firmReceivedInBusiness := true,misappliedByPartnerInCustody := true}
theorem separateReceipts : charge14 {} = true ∧ firm14 {} = false ∧
    individual14 secondOnly = false ∧ makeGood14 secondOnly 90 = 90 := by decide
theorem thirdRequired (x : Custody) : charge14 {x with outsiderMoneyOrProperty := false} = false := by
  simp [charge14]
inductive Personal where
  | outside | joint | jointAndSeveral | shielded | ownFaultUnaffected
  deriving DecidableEq
structure PartnerExposure where
  otherwiseAnswerable : Bool := true
  registeredWhenArose : Bool := false
  ownFaultInWholeOrPart : Bool := false
  professionalLLP : Bool := false
  separateContract : Bool := false
def mode15 (x : PartnerExposure) (special ordinary : Bool) :=
  if !x.otherwiseAnswerable || !(special || ordinary) then Personal.outside
  else if x.registeredWhenArose then
    if x.ownFaultInWholeOrPart then .ownFaultUnaffected else .shielded
  else if special then .jointAndSeveral else .joint
def personal15 (x : PartnerExposure) (w : Wrong) (c : Custody) (ordinaryDebt : Bool) :=
  mode15 x (charge13 w || charge14 c) ordinaryDebt
-- Amounts under separate duties and §156A comparison are external findings for this same claim.
def exposureFloor (x : PartnerExposure) (base contract sameProfession156A : Nat) :=
  max (max base (if x.separateContract then contract else 0))
    (if x.professionalLLP then sameProfession156A else 0)
def preserved15 (firmProperty processAvailable : Bool) (_registered : Bool) :=
  (firmProperty,processAvailable)
theorem shieldTiming : personal15 {} {} {} false = .jointAndSeveral ∧
    personal15 {registeredWhenArose := true} {} {} false = .shielded ∧
    mode15 {} false true = .joint ∧
    mode15 {registeredWhenArose := true,ownFaultInWholeOrPart := true} true false = .ownFaultUnaffected := by decide
theorem professionalFloor (x : PartnerExposure) (a b c : Nat) :
    c ≤ exposureFloor {x with professionalLLP := true} a b c := by
  simp [exposureFloor]
  omega
theorem shieldLimits (p q : Bool) : preserved15 p q true = preserved15 p q false := rfl
structure HoldingOut where
  self : Bool := false
  consents : Bool := true
  existing : Bool := true
  apparentGroup : Bool := false
  publicManner : Bool := true
  madeToCreditor : Bool := false
  creditorKnows : Bool := true
  relies : Bool := true
  creditGiven : Bool := true
  prejudice : Bool := true
  allMembersConsent : Bool := false
  otherLiableConsenter : Bool := false
def represented16 (x : HoldingOut) := (x.self || x.consents) && (x.existing || x.apparentGroup)
def apparentAgent (x : HoldingOut) := represented16 x && x.creditorKnows && x.relies
def credit16 (x : HoldingOut) := apparentAgent x && x.creditGiven && (x.publicManner || x.madeToCreditor)
def brown (x : HoldingOut) := apparentAgent x && x.prejudice
inductive Effect where
  | none | firm | jointAct
  deriving DecidableEq
def obligation16 (x : HoldingOut) (wouldBindIfPartner : Bool) :=
  if !(apparentAgent x && wouldBindIfPartner) then Effect.none
  else if x.existing && x.allMembersConsent then .firm else .jointAct
inductive CreditResult where
  | outside | asMember | jointly | separately
  deriving DecidableEq
def liability16 (x : HoldingOut) (firmLiability : Bool) :=
  if !credit16 x then CreditResult.outside
  else if firmLiability then .asMember
  else if x.otherLiableConsenter then .jointly else .separately
theorem publicity : credit16 {} = true ∧ credit16 {publicManner := false} = false ∧
    credit16 {creditorKnows := false} = false ∧ brown {relies := false} = false := by decide
theorem noCreditAgency : apparentAgent {creditGiven := false} = true ∧ credit16 {creditGiven := false} = false := by decide
theorem liabilityChoices : liability16 {} false = .separately ∧
    liability16 {otherLiableConsenter := true} false = .jointly ∧ liability16 {} true = .asMember := by decide
theorem allMustConsent : obligation16 {} true = .jointAct ∧
    obligation16 {allMembersConsent := true} true = .firm ∧
    obligation16 {allMembersConsent := true,existing := false,apparentGroup := true} true = .jointAct := by decide
end MAPartner
#print axioms MAPartner.loanNotEnough
#print axioms MAPartner.scopeNotAssumed
#print axioms MAPartner.restrictions
#print axioms MAPartner.coPartner
#print axioms MAPartner.unauthorizedOrdinary
#print axioms MAPartner.separateReceipts
#print axioms MAPartner.thirdRequired
#print axioms MAPartner.shieldTiming
#print axioms MAPartner.professionalFloor
#print axioms MAPartner.shieldLimits
#print axioms MAPartner.publicity
#print axioms MAPartner.noCreditAgency
#print axioms MAPartner.liabilityChoices
#print axioms MAPartner.allMustConsent
