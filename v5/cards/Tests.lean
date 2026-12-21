import Proofs
namespace MACards
def present (facts : List Fact) (n : Nat := 120000) : Case :=
 { fact := fun k => some ((Fact.fraud :: facts).contains k)
   money := some n,goods := some 0, services := some 0
   actualTotal := some 0,representedTotal := some n,scopeConfirmed := yes }
def cardFacts := [Fact.issued,.creditOrDebit,.instrumentOrDevice]
def positive : Clause → Case
 | .ba => present [.materialWrittenFalseFact,.madeOrCaused,.knowsFalse,.relianceIntended,.identity,.issuancePurpose]
 | .bb => present (cardFacts ++ [.takingFromAnother,.larcenousTaking])
 | .bc => present (cardFacts ++ [.controlReceived,.knowsLost,.retained,.intendsUse])
 | .bd => present (cardFacts ++ [.sells])
 | .be => present (cardFacts ++ [.signs])
 | .bf => present [.uses,.valuePurpose,.obtainedByBthroughE]
 | .bg => present [.claimsHolderWithoutConsent,.acquiredByClaim]
 | .bh => present [.authorizedSupplier,.furnishedOnPresentation,.knowsObtainedByBthroughE]
 | .bi => present [.agentOrEmployeeOfSupplier,.writtenRepresentationToIssuer,.failedToSupplyAsRepresented]
 | .bj | .ch => present []
 | .bk => present [.falseLostOrStolenReport]
 | .ca => present (cardFacts ++ [.debtSecurityControl])
 | .cb => present (cardFacts ++ [.acceptedAsLoanSecurity,.knowsTheft])
 | .cc => present [.utteredSuchCard]
 | .cd => present [.acquiredByUse,.obtainedByBthroughE] 120001
 | .ce => present [.claimsHolderWithoutConsent,.acquiredByClaim] 120001
 | .cf => present [.authorizedSupplier,.furnishedOnPresentation,.knowsObtainedByBthroughE] 120001
 | .cg => present [.authorizedSupplier,.writtenRepresentationToIssuer,.failedToSupplyAsRepresented] 120001
 | .ci => present [.possessesIncomplete,.requiredMatterMissingBesidesSignature,.intendsCompletionWithoutConsent]
 | .cj => present [.possessesCoveredEquipment,.knowsCharacter,.designedForNamedIssuer,.lacksIssuerConsent]
def linked (n : Nat) : Transfer := ⟨origin (positive .bg),yes,yes,some n⟩
def receiver := positive .ch
theorem textWitness : test receiver (linked 120000) .ch = yes ∧
    test receiver (linked 120000) .bj = yes ∧ formC receiver (linked 120000) = no ∧
    formB receiver (linked 120000) = yes := by decide
theorem unequalValuesWitness : formC receiver (linked 120001) = yes ∧
    formB receiver (linked 120001) = no := by decide
theorem noLink : test receiver {(linked 120000) with linked := none} .ch = none := by decide
theorem goodsBaseDifference :
    test (positive .cf) {} .bh = yes ∧ test (positive .cf) {} .cf = yes := by decide
theorem missingTotal : low (total yes [some 10,none]) = none ∧ total yes [] = none := by decide
theorem reversalUnknown : difference (some 10) (some 11) = none := by decide
theorem floorEdge : low (difference (some 120001) (some 1)) = yes ∧
 high (difference (some 120002) (some 1)) = yes := by decide
theorem disallowAggregation : total none [some 60001,some 60000] = none ∧
 high (total yes [some 60001,some 60000]) = yes := by decide
theorem holderDistinct : bEvidence [1,1,2,3] yes = no ∧ bEvidence [1,2,3,4] yes = yes := by decide
theorem cardsDistinct : cEvidence [1,1,2,3] none = none ∧ cEvidence [1,2,3,4] none = yes := by decide
theorem presumptionNotVerdict : bEvidence [1,2,3,4] yes = yes ∧ test {} {} .bb = none ∧
 cEvidence [1,2,3,4] yes = yes ∧ test {} {} .cc = none := by decide
theorem incompleteScope :
 test (present [.possessesIncomplete,.requiredMatterMissingBesidesSignature]) {} .ci = no := by decide
theorem invalidNotKnown :
 let x := {present [.uses,.valuePurpose,.invalidDueToElapsedTerm] with actDay := some 91,lastValidDay := some 90}
 expired x = yes ∧ test x {} .bf = no := by decide
theorem expiredNotRevoked :
 let x := {present [.invalidDueToElapsedTerm] with actDay := some 91,lastValidDay := some 90}
 expired x = yes ∧ revoked x = no := by decide
theorem signatureExcluded :
 test (present (cardFacts ++ [.signs,.holderAuthority])) {} .be = no := by decide
theorem missingPermission : arrestPermission yes yes none = none ∧ arrestPermission yes yes no = no := by decide
theorem noSanctionOnUnknown : sanctionTest .b {} {} (some 1) none = none := by decide
theorem exactLimits :
 within .b (some 250000) (some (.local 12)) = true ∧ within .c (some 1000000) (some (.state 60)) = true ∧
 within .c none (some (.local 31)) = false ∧ within .c (some 1000001) none = false := by decide

def checkCases : IO Unit := do
 let mut ct := 0
 for k in bClauses ++ cClauses do
  for intent in [none,no,yes] do
   let x := positive k
   let v := {x with fact := fun f => if f = .fraud then intent else x.fact f}
   unless test v (linked 120000) k == intent do throw (IO.userError s!"clause {repr k}")
   ct := ct + 1
 for n in [0,1,119999,120000,120001,1000000,5000000] do
  let u := {positive .bg with money := some n}
  unless test u {} .bg == some (decide (n ≤ 120000)) && test u {} .ce == some (decide (120000 < n)) do
    throw (IO.userError "amount")
  for v in [0,1,119999,120000,120001,1000000,5000000] do
   let t : Transfer := ⟨origin u,yes,yes,some v⟩
   unless formC receiver t == some (decide (n ≤ 120000 ∧ 120000 < v)) &&
          formB receiver t == some (decide (n ≤ 120000 ∧ v ≤ 120000)) do throw (IO.userError "transfer")
   ct := ct + 1
 IO.println s!"PASS {ct} checks (21 x 3 intents and 7 x 7 transfer values)"
#eval checkCases
end MACards
#print axioms MACards.textWitness
#print axioms MACards.unequalValuesWitness
#print axioms MACards.noLink
#print axioms MACards.goodsBaseDifference
#print axioms MACards.missingTotal
#print axioms MACards.reversalUnknown
#print axioms MACards.floorEdge
#print axioms MACards.disallowAggregation
#print axioms MACards.holderDistinct
#print axioms MACards.cardsDistinct
#print axioms MACards.presumptionNotVerdict
#print axioms MACards.incompleteScope
#print axioms MACards.invalidNotKnown
#print axioms MACards.expiredNotRevoked
#print axioms MACards.signatureExcluded
#print axioms MACards.missingPermission
#print axioms MACards.noSanctionOnUnknown
#print axioms MACards.exactLimits
