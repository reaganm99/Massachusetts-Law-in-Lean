import Std
namespace MA.Receive
abbrev T := Option Bool
abbrev Y : T := some true
abbrev N : T := some false
def joint (a b : T) : T :=
  if a == N || b == N then N else if a == Y && b == Y then Y else none
def alt (a b : T) : T :=
  if a == Y || b == Y then Y else if a == N && b == N then N else none
def all (ts : List T) := ts.foldr joint Y
def anyOf (ts : List T) := ts.foldr alt N
def deny (t : T) : T := t.map Bool.not
-- One event and object. No inference about what the actor knew from possession alone.
structure Evidence where
  knowinglyBuys : T := none
  knowinglyReceives : T := none
  knowinglyAidsConcealment : T := none
  stolenOrEmbezzled : T := none
  awareOfOrigin : T := none
  ordinaryTradePretense : T := none
  awareOfPretense : T := none
  fraudulentIntent : T := none
  custodyAgencyOrDelegate : T := none
  obtainsOrExertsControl : T := none
  expressRepresentationByOfficerOrDelegate : T := none
  permanentDeprivationIntent : T := none
def act (e : Evidence) := anyOf [e.knowinglyBuys,e.knowinglyReceives,e.knowinglyAidsConcealment]
def direct (e : Evidence) := all [act e,e.stolenOrEmbezzled,e.awareOfOrigin]
def pretense (e : Evidence) := all [act e,e.ordinaryTradePretense,e.awareOfPretense,e.fraudulentIntent]
def represented (e : Evidence) :=
  all [e.custodyAgencyOrDelegate,e.obtainsOrExertsControl,
       e.expressRepresentationByOfficerOrDelegate,e.permanentDeprivationIntent]
def covered (e : Evidence) := anyOf [direct e,pretense e,represented e]
def nonTheftDefenseUnavailable (explicitlyRepresentedAsTheft : T) := explicitlyRepresentedAsTheft

inductive Venue where | state | correction | jail | unspecified deriving Repr,DecidableEq
structure Limits where
  custodyMaxMonths : List (Venue × Nat)
  fineMinCents : Option Nat
  fineMaxCents : Nat
  simultaneous : Bool
  deriving Repr,DecidableEq
def lesser : Limits := ⟨[(.correction,30)],none,300000,false⟩
def greater : Limits := ⟨[(.correction,30),(.state,60)],none,500000,true⟩
-- Only the schedule is being inferred. A repeat offense selects the same
-- options in either value band. A missing dollar amount need not block that result.
def heightened (cents : Option Nat) (repeatOffense : T) :=
  alt (cents.map fun n => decide (120000 < n)) repeatOffense
def schedule (applies : T) (cents : Option Nat) (prior : T) : Option Limits :=
  if applies == Y then (heightened cents prior).map fun b => if b then greater else lesser else none
-- Do not infer property value for a represented-only case, or general arrest authority.
def specialAuthority (officer pcThisOffense : T) (stolenValue : Option Nat) :=
  all [officer,pcThisOffense,stolenValue.map (fun n => decide (25000 < n))]

-- §60A. The external definition comes from §30(4).
inductive Handling where
 | buys | receives | conceals | stores | barters | sells | disposes
 | pledgesForLoan | acceptsForLoan | other deriving Repr, DecidableEq
def secret (h : Option Handling) (coveredBy30 knownStolenConvertedOrTaken : T) :=
  all [h.map (fun t => decide (t ≠ .other)),coveredBy30,knownStolenConvertedOrTaken]
inductive Choice where
 | custody (whereHeld : Venue) (months : Nat)
 | combined (maxFineCents : Nat) (whereHeld : Venue) (months : Nat)
 deriving Repr, DecidableEq
def secretOptions : List Choice := [.custody .unspecified 60,.combined 50000 .jail 24]
-- §60B. Eligibility to join but for venue / jurisdiction is a legal input.
def forum (chapter266Crimes differentCounties differentCourtTerritories otherwiseJoinable
    jurisdictionOverOne : T) :=
  all [chapter266Crimes,alt differentCounties differentCourtTerritories,otherwiseJoinable,jurisdictionOverOne]

def simulated : Evidence :=
  {knowinglyReceives := Y, stolenOrEmbezzled := N, ordinaryTradePretense := N,
   custodyAgencyOrDelegate := Y, obtainsOrExertsControl := Y,
   expressRepresentationByOfficerOrDelegate := Y, permanentDeprivationIntent := Y}
theorem noActualTheftNeededHere : direct simulated = N ∧ represented simulated = Y ∧
    covered simulated = Y := by decide
theorem representationInsufficient : nonTheftDefenseUnavailable Y = Y ∧
    covered { simulated with permanentDeprivationIntent := N } = N := by decide
theorem knowledgeNotGuessed : direct { knowinglyBuys := Y, stolenOrEmbezzled := Y } = none := by decide
theorem intentSpecific :
    let f : Evidence := {knowinglyBuys := Y, ordinaryTradePretense := Y, awareOfPretense := Y, stolenOrEmbezzled := Y, awareOfOrigin := Y, fraudulentIntent := N}
    pretense f = N ∧ direct f = Y := by decide
theorem chargeRegion (n : Nat) (prior : Bool) :
    heightened (some n) (some prior) = Y ↔ 120000 < n ∨ prior = true := by
  by_cases h : 120000 < n <;> cases prior <;> simp [heightened,alt,h,Y,N]
theorem changedByPrior (n : Nat) :
    schedule Y (some n) N ≠ schedule Y (some n) Y ↔ n ≤ 120000 := by
  by_cases h : 120000 < n
  · simp [schedule,heightened,alt,h,Y,N,Nat.not_le.mpr h]
  · simp [schedule,heightened,alt,h,Y,N,Nat.le_of_not_lt h,lesser,greater]
theorem unknownCost : schedule Y none Y = some greater ∧ schedule Y none N = none := by decide
theorem uncertainty : schedule Y (some 120000) none = none ∧
    schedule Y (some 120001) none = some greater := by decide
theorem twoThresholds (n : Nat) :
    (specialAuthority Y Y (some n) = Y ∧ heightened (some n) N = N) ↔
    25000 < n ∧ n ≤ 120000 := by
  by_cases a : 25000 < n <;> by_cases b : 120000 < n <;>
    simp [specialAuthority,all,alt,joint,heightened,Y,N,a,b] <;> omega
theorem nothingAutomatic (v : Option Nat) (r : T) : schedule none v r = none := by rfl
theorem tradePledge : secret (some .pledgesForLoan) Y Y = Y ∧ secret (some .other) Y Y = N := by decide
theorem incompleteDefinition : secret (some .stores) none Y = none := by decide
theorem noFineAlone : secretOptions = [.custody .unspecified 60,.combined 50000 .jail 24] := rfl
theorem jurisdictionInsufficient : forum Y Y N N Y = N ∧ forum Y N Y Y Y = Y := by decide
theorem sameDistrict : forum Y N N Y Y = N := by decide
end MA.Receive
#print axioms MA.Receive.noActualTheftNeededHere
#print axioms MA.Receive.representationInsufficient
#print axioms MA.Receive.knowledgeNotGuessed
#print axioms MA.Receive.intentSpecific
#print axioms MA.Receive.chargeRegion
#print axioms MA.Receive.changedByPrior
#print axioms MA.Receive.unknownCost
#print axioms MA.Receive.uncertainty
#print axioms MA.Receive.twoThresholds
#print axioms MA.Receive.nothingAutomatic
#print axioms MA.Receive.tradePledge
#print axioms MA.Receive.incompleteDefinition
#print axioms MA.Receive.noFineAlone
#print axioms MA.Receive.jurisdictionInsufficient
#print axioms MA.Receive.sameDistrict
