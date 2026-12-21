import Std
/- Massachusetts c.266 §§37A–C. One legally identified transaction and actor per case.
   Fact keys are abstract legal classifications, not instructions or raw financial data.
   All valuations in integer cents. Unknown and negative evidence remain distinct. -/
namespace MACards
abbrev T := Option Bool
def yes : T := some true
def no : T := some false
def neg (t : T) := t.map Bool.not
def both : T → T → T
 | some false,_ | _,some false => no
 | some true,some true => yes
 | _,_ => none
def either : T → T → T
 | some true,_ | _,some true => yes
 | some false,some false => no
 | _,_ => none
def allOf (xs : List T) := xs.foldr both yes
def oneOf (xs : List T) := xs.foldr either no
def low (n : Option Nat) := n.map fun v => decide (v ≤ 120000)
def high (n : Option Nat) := n.map fun v => decide (v > 120000)
-- Do not aggregate across persons, dates or counts without explicit legal scope.
def total (approved : T) (xs : List (Option Nat)) : Option Nat :=
 if approved == yes && !xs.isEmpty then (xs.mapM id).map List.sum else none
def difference (reported delivered : Option Nat) : Option Nat := do
 let a ← reported
 let b ← delivered
 if a < b then none else some (a-b)
def elapsed (lastValid day : Option Nat) : T := do
 let a ← lastValid
 let b ← day
 return decide (b > a)

-- §37A. Default legal predicates, assuming the context does not displace them.
inductive Fact where
 | fraud | issued | creditOrDebit | instrumentOrDevice | identifyingCode
 | named | forWhom | issuer | issuerAgent | holderAuthority
 | invalidDueToElapsedTerm | suspendedByIssuer | terminatedByIssuer
 | knewExpiration | knewRevocation | forgedAndKnown
 | requiredMatterMissingBesidesSignature | namedIssuerConsent | completedByRequiredMatterBeyondSignature
 | purportsToBeNamedIssuerCard | unauthorizedMakingOrDrawing | alteredValidCard | utteredSuchCard
 | possessionReceived | controlReceived | acceptedAsLoanSecurity
 | materialWrittenFalseFact | madeOrCaused | knowsFalse | relianceIntended
 | identity | financialCondition | issuancePurpose
 | takingFromAnother | holderConsent | larcenousTaking | knowsSuchTaking
 | intendsUse | intendsSale | intendsTransferToNonIssuerNonHolder
 | knowsLost | knowsMislaid | knowsMistakenDelivery | retained
 | sells | buys | sellerIssuerOrAgent | signs
 | uses | valuePurpose | acquiredByUse | obtainedByBthroughE | retainedByBthroughE
 | claimsHolderWithoutConsent | claimsHolderOfUnissuedCard | acquiredByClaim
 | authorizedSupplier | agentOrEmployeeOfSupplier | furnishedOnPresentation
 | knowsObtainedByBthroughE | knowsRetainedByBthroughE
 | writtenRepresentationToIssuer | failedToSupplyAsRepresented | falseLostOrStolenReport
 | debtSecurityControl | knowsTheft | knowsBa | knowsBd | knowsCa
 | possessesIncomplete | intendsCompletionWithoutConsent
 | possessesCoveredEquipment | knowsCharacter | designedForNamedIssuer | lacksIssuerConsent
 deriving Repr,DecidableEq
structure Case where
 fact : Fact → T := fun _ => none
 lastValidDay : Option Nat := none
 actDay : Option Nat := none
 money : Option Nat := none
 goods : Option Nat := none
 services : Option Nat := none
 representedTotal : Option Nat := none
 actualTotal : Option Nat := none
 scopeConfirmed : T := none
def card (x : Case) :=
 allOf [x.fact .issued,x.fact .creditOrDebit,either (x.fact .instrumentOrDevice) (x.fact .identifyingCode)]
def holder (x : Case) := both (x.fact .named) (x.fact .forWhom)
def issuerSide (x : Case) := either (x.fact .issuer) (x.fact .issuerAgent)
def expired (x : Case) := both (elapsed x.lastValidDay x.actDay) (x.fact .invalidDueToElapsedTerm)
def revoked (x : Case) := either (x.fact .suspendedByIssuer) (x.fact .terminatedByIssuer)
def receipt (x : Case) := oneOf [x.fact .possessionReceived,x.fact .controlReceived,x.fact .acceptedAsLoanSecurity]
def falseMaking (x : Case) :=
 either (both (x.fact .purportsToBeNamedIssuerCard) (x.fact .unauthorizedMakingOrDrawing)) (x.fact .alteredValidCard)
def falseEmbossing (x : Case) :=
 both (neg (x.fact .namedIssuerConsent)) (x.fact .completedByRequiredMatterBeyondSignature)
def knownInvalid (x : Case) :=
 oneOf [x.fact .forgedAndKnown,both (expired x) (x.fact .knewExpiration),both (revoked x) (x.fact .knewRevocation)]
def intendedDisposition (x : Case) :=
 oneOf [x.fact .intendsUse,x.fact .intendsSale,x.fact .intendsTransferToNonIssuerNonHolder]
def disputedOrigin (x : Case) :=
 oneOf [x.fact .obtainedByBthroughE,x.fact .retainedByBthroughE,knownInvalid x]
def claim (x : Case) :=
 both (either (x.fact .claimsHolderWithoutConsent) (x.fact .claimsHolderOfUnissuedCard)) (x.fact .acquiredByClaim)
def supplier (x : Case) := either (x.fact .authorizedSupplier) (x.fact .agentOrEmployeeOfSupplier)
def mgs (x : Case) := total x.scopeConfirmed [x.money,x.goods,x.services]
def gs (x : Case) := total x.scopeConfirmed [x.goods,x.services]
def delta (x : Case) :=
 if x.scopeConfirmed == yes then difference x.representedTotal x.actualTotal else none
def shortDelivery (x : Case) :=
 allOf [supplier x,x.fact .writtenRepresentationToIssuer,x.fact .failedToSupplyAsRepresented]

-- Predecessor facts are evaluated on the upstream transaction. The target actor's
-- receipt, link to the particular proceeds and fraudulent intent are separate.
structure Origin where
 f : T := none
 g : T := none
 h : T := none
 i : T := none
 deriving Repr
structure Transfer where
 upstream : Origin := {}
 linked : T := none
 received : T := none
 value : Option Nat := none
 deriving Repr
def fromFG (t : Transfer) := either t.upstream.f t.upstream.g
def fromFI (t : Transfer) := either (fromFG t) (either t.upstream.h t.upstream.i)
def qualifyingReceipt (x : Case) (t : Transfer) := allOf [x.fact .fraud,t.received,t.linked]
def bReceipt (x : Case) (t : Transfer) := both (qualifyingReceipt x t) (fromFI t)
def cReceipt (x : Case) (t : Transfer) := both (qualifyingReceipt x t) (fromFG t)
-- Complaint Language (revision through 2023-03-02), 266/37B/I and 266/37C/G,
-- entries labelled effective 2018-04-13. This is NOT an amendment to the statutes.
def formB (x : Case) (t : Transfer) := both (bReceipt x t) (low t.value)
def formC (x : Case) (t : Transfer) := both (cReceipt x t) (high t.value)

inductive Clause where
 | ba | bb | bc | bd | be | bf | bg | bh | bi | bj | bk
 | ca | cb | cc | cd | ce | cf | cg | ch | ci | cj
 deriving Repr,DecidableEq
def bClauses := [Clause.ba,.bb,.bc,.bd,.be,.bf,.bg,.bh,.bi,.bj,.bk]
def cClauses := [Clause.ca,.cb,.cc,.cd,.ce,.cf,.cg,.ch,.ci,.cj]
def test (x : Case) (t : Transfer) (c : Clause) : T :=
 let f := x.fact
 let require := fun xs : List T => both (f .fraud) (allOf xs)
 match c with
 | .ba => require [f .materialWrittenFalseFact,f .madeOrCaused,f .knowsFalse,
                   f .relianceIntended,either (f .identity) (f .financialCondition),f .issuancePurpose]
 | .bb => require [card x,either (allOf [f .takingFromAnother,neg (f .holderConsent),f .larcenousTaking])
                       (allOf [receipt x,f .knowsSuchTaking,intendedDisposition x])]
 | .bc => require [card x,receipt x,oneOf [f .knowsLost,f .knowsMislaid,f .knowsMistakenDelivery],
                    f .retained,intendedDisposition x]
 | .bd => require [card x,either (both (neg (issuerSide x)) (f .sells))
                    (both (f .buys) (neg (f .sellerIssuerOrAgent)))]
 | .be => require [card x,neg (holder x),neg (f .holderAuthority),f .signs]
 | .bf => require [f .uses,f .valuePurpose,disputedOrigin x,low (mgs x)]
 | .bg => require [claim x,low (mgs x)]
 | .bh => require [supplier x,f .furnishedOnPresentation,
                    oneOf [f .knowsObtainedByBthroughE,f .knowsRetainedByBthroughE,knownInvalid x],low (gs x)]
 | .bi => require [shortDelivery x,low (delta x)]
 | .bj => bReceipt x t
 | .bk => require [f .falseLostOrStolenReport]
 | .ca => require [card x,f .debtSecurityControl]
 | .cb => require [card x,receipt x,oneOf [f .knowsTheft,f .knowsBa,f .knowsBd,f .knowsCa]]
 | .cc => require [oneOf [falseMaking x,falseEmbossing x,f .utteredSuchCard]]
 | .cd => require [f .acquiredByUse,disputedOrigin x,high (mgs x)]
 | .ce => require [claim x,high (mgs x)]
 | .cf => require [f .authorizedSupplier,f .furnishedOnPresentation,
                    either (f .knowsObtainedByBthroughE) (knownInvalid x),high (mgs x)]
 | .cg => require [shortDelivery x,high (delta x)]
 | .ch => cReceipt x t
 | .ci => require [f .possessesIncomplete,f .requiredMatterMissingBesidesSignature,f .intendsCompletionWithoutConsent]
 | .cj => require [f .possessesCoveredEquipment,f .knowsCharacter,f .designedForNamedIssuer,f .lacksIssuerConsent]
def origin (x : Case) : Origin := ⟨test x {} .bf,test x {} .bg,test x {} .bh,test x {} .bi⟩
def appliesB (x : Case) (t : Transfer) := oneOf (bClauses.map (test x t))
def appliesC (x : Case) (t : Transfer) := oneOf (cClauses.map (test x t))

-- Separate, textual evidence triggers only. Lists hold abstract identifiers for
-- legally established qualifying items in possession/control at the relevant time.
def fourDistinct (known : List Nat) (complete : T) : T :=
 if 4 ≤ known.eraseDups.length then yes else if complete == yes then no else none
def bEvidence (otherPersonsNamedOnStolenCards : List Nat) (complete : T) :=
 fourDistinct otherPersonsNamedOnStolenCards complete
def cEvidence (falselyEmbossedCardIDs : List Nat) (complete : T) :=
 fourDistinct falselyEmbossedCardIDs complete
def arrestPermission (active observedInAct lawfullyAtPlace : T) :=
 allOf [active,observedInAct,lawfullyAtPlace]

inductive CourtTerm where | local (months : Nat) | state (months : Nat) deriving Repr,DecidableEq
inductive Law where | b | c deriving Repr,DecidableEq
def limits (l : Law) : Nat × Nat × Option Nat :=
 match l with
 | .b => (250000,12,none)
 | .c => (1000000,30,some 60)
-- Local abbreviates jail OR house of correction. One custody alternative at most.
def within (l : Law) (fine : Option Nat) (custody : Option CourtTerm) : Bool :=
 let (maxFine,maxLocal,maxState) := limits l
 let f := fine.all (fun n => decide (0 < n ∧ n ≤ maxFine))
 let p := custody.all fun t => match t with
  | .local n => decide (0 < n ∧ n ≤ maxLocal)
  | .state n => maxState.any fun h => decide (0 < n ∧ n ≤ h)
 (fine.isSome || custody.isSome) && f && p
def sanctionTest (l : Law) (x : Case) (t : Transfer) (fine : Option Nat) (custody : Option CourtTerm) :=
 let a := match l with | .b => appliesB x t | .c => appliesC x t
 if a == yes then some (within l fine custody) else none
end MACards
