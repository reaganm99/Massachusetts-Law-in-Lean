import Std
namespace MA.UCCSecurity

/- All Booleans are findings for the same asset and transaction. A failed
   sufficient-condition test does not award victory to the other side. -/

/-- §9-107. One unit of the right against the consenting issuer or nominee.
    Do not transfer consent across different obligors or beyond its scope. -/
def controlled107 (paymentOrPerformance issuerOrNominee consent514c otherValidConsent : Bool) : Bool :=
  paymentOrPerformance && issuerOrNominee && (consent514c || otherValidConsent)
theorem controlScope : controlled107 true true false true = true ∧
    controlled107 false true true false = false ∧ controlled107 true true false false = false := by decide

inductive Transaction where
  | consignment | accountSale | chattelPaperSale | paymentIntangibleSale | noteSale | ordinary
  deriving DecidableEq
/-- §9-202. Only an actual special provision in a listed category defeats
    title neutrality. -/
def neutral202 (tx : Transaction) (specialProvision _securedPartyHasTitle : Bool) : Bool :=
  tx == .ordinary || !specialProvision
theorem invariantTitle (tx : Transaction) (s : Bool) :
    neutral202 tx s true = neutral202 tx s false := by rfl
theorem saleAlone : neutral202 .noteSale false true = true ∧ neutral202 .noteSale true true = false := by decide

/-- §9-308(a,b). Times on a common ordered scale. none means the required
    event has not occurred. Ordinary route, absent a different special rule. -/
def later (a b : Option Nat) : Option Nat := do
  let u ← a
  let v ← b
  return max u v
def perfected308 (attachment requirements310to316 : Option Nat) (auto309 : Bool) : Option Nat :=
  if auto309 then attachment else later attachment requirements310to316
def ag308 (effective requirements310 : Option Nat) := later effective requirements310
def continuous308 (oldEnd newStart : Nat) (bothMethods : Bool) : Bool :=
  bothMethods && decide (newStart ≤ oldEnd)
inductive Link where
  | support | lienOnPaymentRight | securityEntitlement | commodityContract | outside
  deriving DecidableEq
def derivative308 (route : Link) (sourcePerfected linkedToSource : Bool) : Bool :=
  route != .outside && sourcePerfected && linkedToSource

theorem prereqFirst (a p : Nat) (h : p ≤ a) :
    perfected308 (some a) (some p) false = some a ∧ ag308 (some a) (some p) = some a := by
  simp [perfected308, ag308, later, Nat.max_eq_left h]
theorem automaticNeedsAttachment : perfected308 none (some 7) true = none ∧
    perfected308 (some 3) none true = some 3 ∧ ag308 (some 3) none = none := by decide
theorem gapBreaks (a b : Nat) (h : a < b) : continuous308 a b true = false := by
  simp [continuous308, Nat.not_le.mpr h]
theorem carriedOnly : derivative308 .securityEntitlement true false = false ∧
    derivative308 .commodityContract true true = true := by decide

/-- §9-317(a). Condition times below assume the conditions still hold.
    Before either of two events means strictly before both, including when
    one event has not occurred. -/
def earlierThan (atTime : Nat) (event : Option Nat) : Bool :=
  match event with
  | none => true
  | some t => decide (atTime < t)
def condition203 (agreement possession delivery control : Option Nat) : Option Nat :=
  [agreement, possession, delivery, control].filterMap id |>.min?
def lienWins317 (lien : Nat) (perfected condition203b3 filed : Option Nat)
    (overriddenByE : Bool) : Bool :=
  !overriddenByE && earlierThan lien perfected && earlierThan lien (later condition203b3 filed)
def subordinate317 (priority322 lienWins : Bool) := priority322 || lienWins

/-- §9-317(b–d). Use delivery time for (b,c) and value time for (d).
    Qualified categories below implement the exclusions of secured buyers.
    tangibleList includes certificated securities. -/
inductive Role where
  | buyer | securedBuyer | lessee | licensee | lienCreditor
  deriving DecidableEq
inductive Asset where
  | goods | otherDeliveryList | generalIntangible | residual
  deriving DecidableEq
def deliveryList (a : Asset) : Bool := a == .goods || a == .otherDeliveryList
def takesFree317 (who : Role) (a : Asset)
    (value noKnowledge delivered isAgriculturalLien byE : Bool)
    (relevantTime : Nat) (perfected : Option Nat) : Bool :=
  value && noKnowledge && earlierThan relevantTime perfected &&
    match who with
    | .buyer => if deliveryList a then delivered && !byE else !isAgriculturalLien
    | .lessee => a == .goods && delivered && !byE
    | .licensee => a == .generalIntangible && !isAgriculturalLien
    | _ => false

/-- §§9-320(a,b,e), 9-321(b,c) as selected independent carve-outs. -/
def buyer320 (possessory ordinary farmException createdBySeller personalSeller
    personalBuyer noKnowledge value beforeFiling : Bool) : Bool :=
  !possessory && ((ordinary && !farmException && createdBySeller) ||
    (personalSeller && personalBuyer && noKnowledge && value && beforeFiling))
def ordinarilyFree321 (who : Role) (ordinary nonexclusive creatorMatches : Bool) : Bool :=
  ordinary && creatorMatches && (who == .lessee || (who == .licensee && nonexclusive))

/-- §9-317(e). The filing deadline uses a day index, separate from the
    sequence of events. Equality to either endpoint of "between" is flagged. -/
inductive Override where
  | applies | no | endpoint
  deriving DecidableEq
def pmsi317 (who : Role) (coveredPmsi otherwise320or321 : Bool)
    (deliveryDay filingDay attachment right filing : Nat) : Override :=
  if !coveredPmsi || otherwise320or321 || who == .licensee || filingDay > deliveryDay + 20
    || filing < attachment || right < attachment || right > filing then .no
  else if right == attachment || right == filing then .endpoint else .applies

theorem twoEvents : condition203 none (some 5) (some 8) none = some 5 ∧
    lienWins317 6 (some 9) (some 5) (some 7) false = true ∧
    lienWins317 7 (some 9) (some 5) (some 7) false = false ∧
    lienWins317 7 (some 9) none (some 1) false = true := by decide
theorem simultaneousNotBefore (n : Nat) (a b : Option Nat) :
    lienWins317 n (some n) a b false = false := by simp [lienWins317, earlierThan]
theorem deliveryExceptions :
    takesFree317 .buyer .goods true true false false false 2 none = false ∧
    takesFree317 .buyer .residual true true false false false 2 none = true ∧
    takesFree317 .licensee .generalIntangible true true false true false 2 none = false ∧
    takesFree317 .securedBuyer .goods true true true false false 2 none = false := by decide
theorem pmsiWindow :
    pmsi317 .buyer true false 5 25 1 2 3 = .applies ∧
    pmsi317 .buyer true false 5 26 1 2 3 = .no ∧
    pmsi317 .buyer true false 5 25 1 3 3 = .endpoint ∧
    pmsi317 .lessee true (ordinarilyFree321 .lessee true false true) 5 25 1 2 3 = .no := by decide
theorem possessoryLimit :
    buyer320 false true false true false false false true false = true ∧
    buyer320 true true false true false false false true false = false := by decide

/-- §9-325(b). The competing interests must concern the same collateral. -/
inductive SoleBasis where
  | under322a | under324 | under2711 | under2A508 | mixedOrOther
  deriving DecidableEq
def subordinated325 (acquiredSubject perfectedAtAcquisition continuous : Bool)
    (basis : SoleBasis) : Bool :=
  acquiredSubject && perfectedAtAcquisition && continuous && basis != .mixedOrOther
theorem noMixedBasis (x y z : Bool) : subordinated325 x y z .mixedOrOther = false := by
  simp [subordinated325]
theorem subsequentLapse : subordinated325 true true true .under324 = true ∧
    subordinated325 true true false .under324 = false := by decide

/-- §9-326. Only a statement effective solely through §9-316(i)(1) or
    §9-508 falls into the special class. -/
def dependent326 (newDebtor rights solelyFiling needs316i1 needs508 : Bool) : Bool :=
  newDebtor && rights && solelyFiling && (needs316i1 || needs508)
inductive Rank where
  | first | second | otherRules | simultaneous | outside
  deriving DecidableEq
def rank326 (firstSpecial secondSpecial firstPerfected secondPerfected sameOriginal : Bool)
    (bound1 bound2 : Nat) : Rank :=
  if !firstPerfected || !secondPerfected then .outside
  else if firstSpecial && secondSpecial then
    if sameOriginal then .otherRules else if bound1 < bound2 then .first
    else if bound2 < bound1 then .second else .simultaneous
  else if firstSpecial then .second else if secondSpecial then .first else .otherRules

theorem ordinaryBeats (t u : Nat) :
    rank326 true false true true false t u = .second := by rfl
theorem boundOrder :
    rank326 true true true true false 4 7 = .first ∧
    rank326 true true true true true 4 7 = .otherRules ∧
    rank326 true true true true false 7 7 = .simultaneous ∧
    dependent326 true true false true true = false := by decide


/-- Resolve a lien creditor's §9-317(a)(2) claim using the actual filing
    event, the first time a qualifying §9-203(b)(3) condition is met,
    and the separately measured filing-day deadline. Ordinary inputs
    assume no other source of priority for either party. -/
inductive LienResult where
  | lienPriority | purchasePriority | notResolvedHere | reviewEndpoint
  deriving DecidableEq
def compare317 (lien : Nat) (perfected condition : Option Nat)
    (attachment filing deliveryDay filingDay : Nat) (qualifyingPmsi : Bool) : LienResult :=
  match pmsi317 .lienCreditor qualifyingPmsi false deliveryDay filingDay attachment lien filing with
  | .endpoint => .reviewEndpoint
  | .applies => .purchasePriority
  | .no => if lienWins317 lien perfected condition (some filing) false
           then .lienPriority else .notResolvedHere
theorem dayChangesWinner :
    compare317 3 (some 4) (some 1) 2 4 7 27 true = .purchasePriority ∧
    compare317 3 (some 4) (some 1) 2 4 7 28 true = .lienPriority ∧
    compare317 4 (some 4) (some 1) 2 4 7 27 true = .reviewEndpoint := by decide
theorem priorityWithoutPmsi (lien filed attachment dd fd : Nat) (p c : Option Nat) :
    compare317 lien p c attachment filed dd fd false = .lienPriority ↔
      lienWins317 lien p c (some filed) false = true := by
  simp [compare317, pmsi317]


end MA.UCCSecurity
#print axioms MA.UCCSecurity.controlScope
#print axioms MA.UCCSecurity.invariantTitle
#print axioms MA.UCCSecurity.saleAlone
#print axioms MA.UCCSecurity.prereqFirst
#print axioms MA.UCCSecurity.automaticNeedsAttachment
#print axioms MA.UCCSecurity.gapBreaks
#print axioms MA.UCCSecurity.carriedOnly
#print axioms MA.UCCSecurity.twoEvents
#print axioms MA.UCCSecurity.simultaneousNotBefore
#print axioms MA.UCCSecurity.deliveryExceptions
#print axioms MA.UCCSecurity.pmsiWindow
#print axioms MA.UCCSecurity.possessoryLimit
#print axioms MA.UCCSecurity.noMixedBasis
#print axioms MA.UCCSecurity.subsequentLapse
#print axioms MA.UCCSecurity.ordinaryBeats
#print axioms MA.UCCSecurity.boundOrder

#print axioms MA.UCCSecurity.dayChangesWinner
#print axioms MA.UCCSecurity.priorityWithoutPmsi
