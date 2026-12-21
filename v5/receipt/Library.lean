import Receiving
namespace MA.Library
open MA.Receive
-- §99. Classification of an object is distinct from the definition of premises.
structure Item where
  listedOrDocumentary : T := none
  partOfCollection : T := none
  owns : T := none
  onLoanToLibrary : T := none
  inLibraryCustody : T := none
  libraryStructureOrFurnishing : T := none
def qualifies (i : Item) :=
  alt (all [i.listedOrDocumentary, i.partOfCollection,
        anyOf [i.owns,i.onLoanToLibrary,i.inLibraryCustody]]) i.libraryStructureOrFurnishing
def premises (interior mobileLibrary kiosk exteriorAppurtenance : T) :=
  anyOf [interior,mobileLibrary,kiosk,exteriorAppurtenance]
-- §99A first paragraph. Model the governing board's assessed replacement amount
-- as a separate input, with reasonable processing included exactly once.
def removal (item willful onPerson inPossessions removed : T) :=
  all [item,willful,alt onPerson inPossessions,removed]
def low : Limits := ⟨[(.jail,12)],some 10000,100000,true⟩
def high : Limits := ⟨[(.state,60)],some 100000,2500000,true⟩
def removalOptions (applies : T) (value : Option Nat) :=
  if applies == Y then value.map fun n => if 25000 < n then high else low else none
inductive Attachment where | common | onlyLow deriving DecidableEq
def replacementClause (reading : Attachment) (applies : T) (value : Option Nat) : T :=
  match reading with
  | .common => applies
  | .onlyLow => joint applies (value.map fun n => decide (n ≤ 25000))
def amount (boardReplacement reasonableFees : Option Nat) :=
  boardReplacement.bind fun b => reasonableFees.map fun f => b+f
-- §99A second paragraph. Day 30 is inside the return window. A cutoff
-- assertion must include the complete last day; no assumption about date arithmetic.
inductive History where
  | unknown | returned (day : Nat) | stillAbsentThroughClose (day : Nat)
  deriving Repr
def missed : History → T
  | .unknown => none
  | .returned n => some (decide (30 < n))
  | .stillAbsentThroughClose n => if 30 ≤ n then Y else none
def overdue (covered properlyCharged missedLibraryDeadline receivedProperNotice willful : T)
   (history : History) :=
  all [covered,properlyCharged,missedLibraryDeadline,receivedProperNotice,willful,missed history]
-- One unit per separately established item. No automatic aggregation of
-- charges, concurrent penalties, or assumptions that notice covered every item.
def dueBounds (count : Nat) := (count * 10000,count * 50000)
def singleItemFine (cents : Nat) := 10000 ≤ cents ∧ cents ≤ 50000
def formFine (cents : Nat) := 10000 ≤ cents ∧ cents ≤ 100000
def permittedBySchedule (n : Nat) := n ≤ 25000
def strictHeading (n : Nat) := n < 25000

-- §99A third paragraph. Consent only controls the other-patron route.
structure IDUse where
  falseIDOrFictitiousDetails : T := none
  intentToDeceive : T := none
  borrowingOrAttempt : T := none
  useOtherPatronsCard : T := none
  otherPatronConsent : T := none
  knowinglyUsesRevokedCancelledExpired : T := none
  knowinglyUsesFalseCounterfeitAltered : T := none
def deception (i : IDUse) :=
  alt (joint i.falseIDOrFictitiousDetails i.intentToDeceive)
    (joint i.borrowingOrAttempt (anyOf [joint i.useOtherPatronsCard (deny i.otherPatronConsent),
       i.knowinglyUsesRevokedCancelledExpired,i.knowinglyUsesFalseCounterfeitAltered]))
def idFine (cents : Nat) := 10000 ≤ cents ∧ cents ≤ 100000
-- Last paragraph: no monetary threshold for destruction of library records.
def records (willful coveredRecord altered destroyed : T) :=
  all [willful,coveredRecord,alt altered destroyed]
def recordSanction (t : T) (boardAmount : Option Nat) :=
  if t == Y then some (high,boardAmount) else none

-- §100 first and last paragraphs. The §99A processing component is not imported.
def damage (item writesOnInjuresDefacesTearsCutsMutilatesDestroys willful malicious wanton : T) :=
  all [item,writesOnInjuresDefacesTearsCutsMutilatesDestroys,anyOf [willful,malicious,wanton]]
def damageSanction (applies : T) (fullReplacement : Option Nat) :=
  if applies == Y then some (Limits.mk [(.correction,24)] (some 10000) 100000 true,fullReplacement) else none
def poster (prepared conspicuous summary99A explanation99A summary100 explanation100 : T) :=
  all [prepared,conspicuous,summary99A,explanation99A,summary100,explanation100]

-- §100 second paragraph, text-only. Compare distributive and conjunctive readings.
-- Unknown external cause is distinct from a finding that it is absent.
def statement (employeeOrAgent : T) (age : Option Nat) (claimsViolation : T) :=
  all [employeeOrAgent,age.map (fun n => decide (18 ≤ n)),claimsViolation]
def textAuthority (bothNeeded : Bool) (qualifiedOfficer pc99A pc100 alarm : T) :=
  let pcCurrent := alt pc100 alarm
  joint qualifiedOfficer (if bothNeeded then joint pc99A pcCurrent else alt pc99A pcCurrent)

theorem libraryLoan : qualifies {listedOrDocumentary:=Y,partOfCollection:=Y,onLoanToLibrary:=Y} = Y := by decide
theorem furniture : qualifies {libraryStructureOrFurnishing:=Y} = Y := by decide
theorem locationNotObject : premises N Y N N = Y ∧ qualifies {} = none := by decide
theorem noRemoval : removal Y Y Y Y N = N := by decide
theorem exactEdge : removalOptions Y (some 25000) = some low ∧
    removalOptions Y (some 25001) = some high := by decide
theorem titleMismatch (v : Nat) :
    (permittedBySchedule v ∧ ¬strictHeading v) ↔ v = 25000 := by
  unfold permittedBySchedule strictHeading
  omega
theorem restitutionReadings : replacementClause .common Y (some 25001) = Y ∧
    replacementClause .onlyLow Y (some 25001) = N := by decide
theorem knownTotal : amount (some 24000) (some 2000) = some 26000 ∧
    removalOptions Y (some 24000) = some low := by decide
theorem opportunity : missed (.returned 30) = N ∧ missed (.stillAbsentThroughClose 29) = none ∧
    missed (.stillAbsentThroughClose 30) = Y := by decide
theorem unprovenWillfulness : overdue Y Y Y Y none (.returned 31) = none := by decide
theorem noticeNecessary : overdue Y Y Y N Y (.returned 60) = N := by decide
theorem twoPieces : dueBounds 2 = (20000,100000) := by decide
theorem dollarRange (c : Nat) : (formFine c ∧ ¬singleItemFine c) ↔ (50000 < c ∧ c ≤ 100000) := by
  unfold formFine singleItemFine
  omega
theorem concreteFine : formFine 75000 ∧ ¬singleItemFine 75000 ∧ idFine 75000 := by
  unfold formFine singleItemFine idFine
  omega
theorem oneDirection (n : Nat) (h : singleItemFine n) : formFine n := by
  unfold singleItemFine at h
  unfold formFine
  omega
theorem deceptionAlone : deception {falseIDOrFictitiousDetails:=Y,intentToDeceive:=Y,borrowingOrAttempt:=N} = Y := by decide
theorem distinctRoutes : deception {borrowingOrAttempt:=Y,otherPatronConsent:=Y,knowinglyUsesRevokedCancelledExpired:=Y} = Y := by decide
theorem requiresAttempt : deception {falseIDOrFictitiousDetails:=N,borrowingOrAttempt:=N,knowinglyUsesRevokedCancelledExpired:=Y} = N := by decide
theorem noValueTest : recordSanction (records Y Y N Y) none = some (high,none) := by decide
theorem stateNotCorrection : (damageSanction (damage Y Y N N Y) none).map Prod.fst ≠ some high := by decide
theorem posterNeedsBoth : poster Y Y Y Y N N = N := by decide
theorem adultSpeaker : statement Y (some 17) Y = N ∧ statement Y (some 18) Y = Y := by decide
theorem splitReadings : textAuthority true Y N N Y = N ∧ textAuthority false Y N N Y = Y := by decide
end MA.Library
#print axioms MA.Library.libraryLoan
#print axioms MA.Library.furniture
#print axioms MA.Library.locationNotObject
#print axioms MA.Library.noRemoval
#print axioms MA.Library.exactEdge
#print axioms MA.Library.titleMismatch
#print axioms MA.Library.restitutionReadings
#print axioms MA.Library.knownTotal
#print axioms MA.Library.opportunity
#print axioms MA.Library.unprovenWillfulness
#print axioms MA.Library.noticeNecessary
#print axioms MA.Library.twoPieces
#print axioms MA.Library.dollarRange
#print axioms MA.Library.concreteFine
#print axioms MA.Library.oneDirection
#print axioms MA.Library.deceptionAlone
#print axioms MA.Library.distinctRoutes
#print axioms MA.Library.requiresAttempt
#print axioms MA.Library.noValueTest
#print axioms MA.Library.stateNotCorrection
#print axioms MA.Library.posterNeedsBoth
#print axioms MA.Library.adultSpeaker
#print axioms MA.Library.splitReadings
