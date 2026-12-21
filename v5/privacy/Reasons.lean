import Records
namespace MA.Privacy

-- Sentencing and protected underlying investigation can have different charges.
structure Disposition where
  convictedUnder265 : Bool
  imprisonmentIncluded : Bool
  imprisonmentImposed : Bool
  superiorOrSix : Bool
  specificReasonsOnRecord : Bool
  nameSeparableFromReasons : Bool
def required41 (d : Disposition) :=
  d.convictedUnder265 && d.imprisonmentIncluded && !d.imprisonmentImposed && d.superiorOrSix

-- Models compare record classification, not publication or direct inspection.
-- allOrNothing encodes the extra constraint of a single bit for both portions.
def meets (d : Disposition) (r : Item) (allOrNothing reasonsPublic namePublic : Bool) :=
  (!required41 d || (d.specificReasonsOnRecord && reasonsPublic)) &&
  (!nonpublicPortion r || !namePublic) &&
  (!(allOrNothing || !d.nameSeparableFromReasons) || reasonsPublic == namePublic)

def splitExample : Disposition := ⟨true,true,false,true,true,true⟩
def nameInRecord := {sample with medium := .judicialOther}

theorem globalFailure (d : Disposition) (r : Item) (a : required41 d = true)
    (b : nonpublicPortion r = true) (x y : Bool) : meets d r true x y = false := by
  unfold meets
  rw [a,b]
  cases x <;> cases y <;> simp
theorem exactRepair (d : Disposition) (r : Item) (a : required41 d = true)
    (b : nonpublicPortion r = true) (x y : Bool) :
    meets d r false x y = true ↔ d.specificReasonsOnRecord = true ∧
      d.nameSeparableFromReasons = true ∧ x = true ∧ y = false := by
  unfold meets
  rw [a,b]
  cases x <;> cases y <;> simp
theorem singleBitWitness : required41 splitExample = true ∧
    nonpublicPortion nameInRecord = true ∧
    meets splitExample nameInRecord true true true = false ∧
    meets splitExample nameInRecord true false false = false ∧
    meets splitExample nameInRecord false true false = true := by decide
theorem judicialConsentInsufficient :
    let r := {nameInRecord with judicialConsentAtProperCourt := true}
    withhold24C r = false ∧ meets splitExample r true true true = false := by decide
theorem noCustodyCondition :
    required41 {splitExample with imprisonmentImposed := true} = false ∧
    required41 {splitExample with imprisonmentIncluded := false} = false ∧
    required41 {splitExample with superiorOrSix := false} = false := by decide
theorem separateCounterfactual :
    meets splitExample {nameInRecord with relevantVictimName := false} true true true = true ∧
    meets {splitExample with nameSeparableFromReasons := false} nameInRecord false true false =
      false := by decide

#print axioms MA.Privacy.globalFailure
#print axioms MA.Privacy.exactRepair
#print axioms MA.Privacy.singleBitWitness
#print axioms MA.Privacy.judicialConsentInsufficient
#print axioms MA.Privacy.noCustodyCondition
#print axioms MA.Privacy.separateCounterfactual
end MA.Privacy
