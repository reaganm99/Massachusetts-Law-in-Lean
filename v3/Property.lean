import Criminal
/- c.266 §30(2)–(4). One object, incident, participant pair and version per
   evaluation. Qualifications, disputed intent and legal predicates are inputs.
   The outputs test particular statutory paths, not criminal responsibility. -/
namespace MADepth.Property
open MADepth.Criminal
abbrev Tri := Option Bool
def alt (xs : List Tri) : Tri := xs.foldr or3 (some false)
def joint (xs : List Tri) : Tri := xs.foldr and3 (some true)
def deny (x : Tri) : Tri := x.map Bool.not

-- §30(2). A kind is evidence about one possible reading of the object.
-- A failure of that route leaves other kinds and external grounds open.
inductive Kind where
  | cash | chattel | banknote | bond | promissory | exchangeBill | otherBill
  | order | certificate | receipt | release | defeasance | writ | process
  | accountBook (forStatutoryMoneyOrGoods : Tri)
  | conveyance (transfersLand : Tri)
  | contract (valuable inForce : Tri)
  | titleOrDuplicate (issuedUnder185 : Tri)
  | publicRecord | realty | fixture
  | deposit (receivedUnder186s15B : Tri)
  | data (processedElectronically storedElectronically inTransit : Tri)
  | telecommunications
  | animal (domesticated beastOrBird ordinarilyConfined : Tri)
  | unlisted
  deriving Repr
def listed : Kind → Tri
  | .accountBook yes | .conveyance yes | .titleOrDuplicate yes | .deposit yes => yes
  | .contract valuable inForce => and3 valuable inForce
  | .data p s t => alt [p,s,t]
  | .animal d b c => or3 d (and3 b c)
  | .unlisted => some false
  | _ => some true
def property (kinds : List Kind) (otherGround : Tri := none) : Tri :=
  or3 (alt (kinds.map listed)) otherGround
-- Substitute the §30(2) result only for the object component of §30(1).
def ordinary (f : Facts) (kinds : List Kind) (otherGround another : Tri)
    (retail : Option Nat) : Tri :=
  let more := fun k => if k == "another's property under §30" then and3 (property kinds otherGround) another else f.fact k
  let g := {f with fact := more}
  residual30 (larceny.eval g) (shop.eval f) retail

-- §30(3). Victim and actor conditions apply to different people. Test each
-- possible victim separately. The alternative spousal attribution is a
-- possibility for separate review and never imputes theft automatically.
inductive Tenure where | sole | joint | common deriving Repr
inductive Term where | fee | life | years | will | sufferance deriving Repr
inductive Interest where
  | tenant (tenure : Tenure) (term : Term)
  | mortgagor | mortgagee | other
  deriving Repr
def namedInterest : Interest → Bool
  | .other => false
  | _ => true
inductive Successor where | heir | devisee | reversioner | remainderman | other deriving Repr
inductive Claim where
  | holder (role : Option Interest) (possession trespassAction : Tri)
  | spouse (wifeInPossession authorizedToHoldAlone : Tri)
  | successor (role : Successor) (decedentOwned rightAtDeath : Tri)
  | unnamed (nameUnknown wouldQualifyForPersonalty : Tri)
  deriving Repr
def route : Claim → Tri
  | .holder r p t => and3 (r.map namedInterest) (or3 p t)
  | .spouse w a => and3 w a
  | .successor _ d r => and3 d r
  | .unnamed n p => and3 n p
def possibleSpousalAttribution (wifeOccupies authorizedToHoldAlone : Tri) :=
  and3 wifeOccupies (deny authorizedToHoldAlone)
def victimPath (claims : List Claim) (onlyUseOrCustody : Tri) : Tri :=
  and3 (deny onlyUseOrCustody) (alt (claims.map route))
-- A tort remedy for like acts is necessary. Mere custody of the accused
-- is not a bar. No actor qualification by itself establishes conduct.
def actorNotBarred (actionForLikeActs : Tri) := actionForLikeActs
def custodianRoute (onlyUseOrCustody actionForLikeActs : Tri) :=
  and3 onlyUseOrCustody (actorNotBarred actionForLikeActs)
structure Realty where
  claims : List Claim
  victimOnlyUseOrCustody : Tri
  tortAgainstActor : Tri
  stealingRealty : Tri
  deriving Repr
def realtyPath (r : Realty) (shopSameEvent : Tri) (retail : Option Nat) :=
  residual30 (joint [r.stealingRealty, victimPath r.claims r.victimOnlyUseOrCustody,
    actorNotBarred r.tortAgainstActor]) shopSameEvent retail

-- §30(4). Representation, category, medium and secrecy are separate.
inductive Medium where | tangible | intangible | electronic deriving Repr
inductive Link where | constitutes | represents | evidences | records deriving Repr
inductive Domain where
  | scientific | technical | merchandising | production | management
  deriving Repr
inductive Subject where
  | information | design | process | procedure | formula | invention | improvement
  deriving Repr
structure Secret where
  medium : Option Medium
  link : Option Link
  domain : Option Domain
  subject : Option Subject
  secret : Tri
  another : Tri
  deriving Repr
def established {α : Type} (x : Option α) : Tri := x.map (fun _ => true)
def object4 (s : Secret) : Tri :=
  joint [s.secret,s.another,established s.medium,established s.link,
    established s.domain,established s.subject]
structure Acts where
  steals : Tri
  falsePretense : Tri
  intentDefraud : Tri
  unlawful : Tri
  intentSteal : Tri
  intentEmbezzle : Tri
  converts : Tri
  secretes : Tri
  takesUnlawfully : Tri
  carriesAway : Tri
  conceals : Tri
  copies : Tri
  intentConvert : Tri
  deriving Repr
-- Expose the scope of the final intent modifier. On either reading copying
-- requires intent to convert. No automatic choice for disputed cases.
inductive Scope where | copiesOnly | afterConverts deriving Repr
def conduct4 (a : Acts) (scope : Scope) : Tri :=
  let middle := alt [a.secretes,a.takesUnlawfully,a.carriesAway,a.conceals]
  let qualified := match scope with
    | .copiesOnly => or3 middle (and3 a.copies a.intentConvert)
    | .afterConverts => and3 (or3 middle a.copies) a.intentConvert
  alt [a.steals,and3 a.falsePretense a.intentDefraud,
    joint [a.unlawful, or3 a.intentSteal a.intentEmbezzle, or3 a.converts qualified]]
def tradePath (s : Secret) (a : Acts) (scope : Scope) (shopSameEvent : Tri)
    (retail : Option Nat) : Tri :=
  residual30 (and3 (object4 s) (conduct4 a scope)) shopSameEvent retail
def tradeConsensus (s : Secret) (a : Acts) (shopSameEvent : Tri) (retail : Option Nat) : Tri :=
  let x := tradePath s a .copiesOnly shopSameEvent retail
  let y := tradePath s a .afterConverts shopSameEvent retail
  if x == y then x else none
-- Neither value of secret nor possession at conversion is a branching input.
-- Retail is used only for the exclusion under §30A. Amounts in cents/months.
def tradeOptions : List Alternative := [.custody .state 60,.both 2500000 .jail 24]
def sanctions : Tri → Option (List Alternative)
  | some true => some tradeOptions
  | some false => some []
  | none => none

theorem openList : property [.unlisted] = none ∧ property [.unlisted] (some true) = some true := by decide
theorem transferData : property [.data none none (some true)] = some true := by decide
theorem expiration : listed (.contract (some true) (some false)) = some false ∧
    property [.contract (some true) (some false)] = none := by decide
theorem depositUncertainty : property [.deposit none] = none ∧
    property [.deposit (some true)] = some true := by decide
theorem alternativeGround : property [.animal (some false) (some true) (some true)] = some true ∧
    property [.animal (some true) none none] = some true := by decide
theorem ordinaryBridge :
    ordinary witness [.data none none (some true)] none (some true) (some 24999) = some false ∧
    ordinary witness [.data none none (some true)] none (some true) (some 25000) = some true ∧
    ordinary witness [.unlisted] none (some true) (some 25000) = none := by decide
theorem custodyBar (cs : List Claim) : victimPath cs (some true) = some false := by
  unfold victimPath
  generalize alt _ = x
  cases x with
  | none => rfl
  | some b => cases b <;> rfl
theorem custodyAsymmetry :
    custodianRoute (some true) (some true) = some true ∧
    custodianRoute (some true) (some false) = some false ∧
    custodianRoute (some true) none = none := by decide
theorem actionRoute :
    route (.holder (some (.tenant .joint .years)) (some false) (some true)) = some true ∧
    route (.holder (some .mortgagee) (some false) none) = none := by decide
theorem spouseBranches :
    route (.spouse (some true) (some false)) = some false ∧
    possibleSpousalAttribution (some true) (some false) = some true := by decide
theorem genericSuccession (k : Successor) :
    route (.successor k (some true) (some true)) = some true := by rfl
theorem unnamedConditional :
    route (.unnamed (some true) (some false)) = some false ∧
    route (.unnamed (some true) none) = none := by decide
theorem tortBar (cs : List Claim) (c t shopE : Tri) (v : Option Nat) :
    realtyPath ⟨cs,c,some false,t⟩ shopE v = some false := by
  simp only [realtyPath, joint, actorNotBarred, List.foldr, residual30]
  generalize victimPath cs c = x
  generalize (excludes30 shopE v).map Bool.not = y
  have right (z : Tri) : and3 z (some false) = some false := by
    cases z with
    | none => rfl
    | some b => cases b <;> rfl
  change and3 (and3 t (and3 x (some false))) y = some false
  rw [right, right]
  cases y with
  | none => rfl
  | some b => cases b <;> rfl
def exampleSecret : Secret :=
  ⟨some .electronic,some .records,some .technical,some .formula,some true,some true⟩
def copying : Acts :=
  ⟨some false,some false,some false,some true,some true,some false,some false,
   some false,some false,some false,some false,some true,some true⟩
theorem copyIntent :
    tradeConsensus exampleSecret copying (some false) none = some true ∧
    tradeConsensus exampleSecret {copying with intentConvert := some false} (some false) none = some false ∧
    tradeConsensus exampleSecret {copying with intentConvert := none} (some false) none = none := by decide
theorem falsePretenseRoute :
    conduct4 {copying with copies := some false, falsePretense := some true, intentDefraud := some true} .afterConverts = some true := by decide
theorem scopeCounterexample :
    let a := {copying with copies := some false, conceals := some true, intentConvert := some false}
    tradePath exampleSecret a .copiesOnly (some false) none = some true ∧
    tradePath exampleSecret a .afterConverts (some false) none = some false ∧
    tradeConsensus exampleSecret a (some false) none = none := by decide
theorem nonSecret :
    tradeConsensus {exampleSecret with secret := some false} copying (some false) none = some false := by decide
theorem exclusion (s : Secret) (a : Acts) (m : Scope) (n : Nat) (h : n < 25000) :
    tradePath s a m (some true) (some n) = some false := by
  simp [tradePath, residual30, excludes30, under250,h]
  generalize and3 (object4 s) (conduct4 a m) = b
  cases b with
  | none => rfl
  | some x => cases x <;> rfl
theorem noExclusionWithoutShop (s : Secret) (a : Acts) (m : Scope) (retail : Option Nat) :
    tradePath s a m (some false) retail = and3 (object4 s) (conduct4 a m) := by
  unfold tradePath residual30 excludes30
  generalize and3 (object4 s) (conduct4 a m) = x
  generalize under250 retail = y
  have no (v : Tri) : and3 (some false) v = some false := by
    cases v with
    | none => rfl
    | some b => cases b <;> rfl
  rw [no]
  cases x with
  | none => rfl
  | some b => cases b <;> rfl
theorem sanctionForm :
    tradeOptions = options30 true ∧ listedClass tradeOptions = some .felony ∧
    sanctions none = none ∧ sanctions (some false) = some [] := by decide
end MADepth.Property
#print axioms MADepth.Property.openList
#print axioms MADepth.Property.transferData
#print axioms MADepth.Property.expiration
#print axioms MADepth.Property.depositUncertainty
#print axioms MADepth.Property.alternativeGround
#print axioms MADepth.Property.ordinaryBridge
#print axioms MADepth.Property.custodyBar
#print axioms MADepth.Property.custodyAsymmetry
#print axioms MADepth.Property.actionRoute
#print axioms MADepth.Property.spouseBranches
#print axioms MADepth.Property.genericSuccession
#print axioms MADepth.Property.unnamedConditional
#print axioms MADepth.Property.tortBar
#print axioms MADepth.Property.copyIntent
#print axioms MADepth.Property.falsePretenseRoute
#print axioms MADepth.Property.scopeCounterexample
#print axioms MADepth.Property.nonSecret
#print axioms MADepth.Property.exclusion
#print axioms MADepth.Property.noExclusionWithoutShop
#print axioms MADepth.Property.sanctionForm
