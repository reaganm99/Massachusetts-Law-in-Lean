import Depth
/- Individually modeled readings. Facts and classifications must be established independently.
   The Boolean results are local conclusions under the stipulated facts, not general remedies. -/
namespace MADepth.Applied

namespace Leave
-- MGL c.149 §52D(a)-(f). The workweek and baseline federal eligibility are inputs.
inductive School where
 | publicElementary | privateElementary | publicSecondary | privateSecondary
 | assistedHeadStart | licensedChildCare | other
 deriving Repr, DecidableEq, BEq
inductive Purpose where
 | school (child : Bool) (school : School) (advancement : Bool)
 | childVisit (child routineMedicalOrDental : Bool)
 | elderVisit (age : Nat) (blood marriage routine careService : Bool)
 | other
 deriving Repr
def fits : Purpose → Bool
 | .school child school direct => child && school != .other && direct
 | .childVisit child routine => child && routine
 | .elderVisit years blood marriage routine care =>
    decide (60 ≤ years) && (blood || marriage) && (routine || care)
 | .other => false
-- Input is the minutes already counted against the relevant 12-month window.
-- No borrowing from federal leave. A mixed request is split, not denied wholesale.
def available (eligible : Bool) (why : Purpose) (used : Nat) : Nat :=
  if eligible && fits why then 24 * 60 - used else 0
def covered (eligible : Bool) (why : Purpose) (used request : Nat) :=
  min request (available eligible why used)
def notice (foreseeable : Option Bool) (days : Option Nat) (practicable : Option Bool) : Option Bool :=
  match foreseeable with
  | none => none
  | some true => days.map fun d => decide (7 ≤ d)
  | some false => practicable
-- Substitution may be elected or required. Section alone creates no accrued balance.
def substitution (coveredMin balance : Nat) (elect requireIt : Bool) :=
  if elect || requireIt then min coveredMin balance else 0
theorem noOverrun (e : Bool) (p : Purpose) (u r : Nat) :
    covered e p u r ≤ 1440 - u := by
  unfold covered available
  split <;> omega
theorem partialHour :
    covered true (.elderVisit 60 false true false true) 1410 60 = 30 := by decide
theorem narrowReadingLoses : fits (.elderVisit 60 true false true false) = true ∧
    fits (.elderVisit 59 true false true false) = false := by decide
theorem unlicensedExcluded : fits (.school true .other true) = false := by decide
theorem onePurposeSufficient : fits (.childVisit true true) = true := by decide
theorem foreseeableBoundary : notice (some true) (some 6) (some true) = some false ∧
    notice (some true) (some 7) none = some true := by decide
theorem unforeseenSameDays : notice (some false) (some 6) (some true) = some true := by decide
theorem noGuess : notice none (some 7) (some true) = none ∧
    notice (some false) (some 7) none = none := by decide
theorem cappedByAccrual (n b : Nat) (e r : Bool) : substitution n b e r ≤ b := by
  unfold substitution
  split <;> omega

-- Employee and employer powers are separate from employee notice duties.
def advance : Rule :=
  ⟨.duty, "employee", .fact "foreseeable", .no, "provide advance notice",
    [⟨"not less than seven days",.ge,7,1,"day"⟩],
    .both (.fact "notice received") (.quantity "lead" ⟨"seven days",.ge,7,1,"day"⟩),.selected,0⟩
def practical : Rule :=
  ⟨.duty,"employee",.neg (.fact "foreseeable"),.no,"provide practicable notice",[],
    .fact "practicable notice given",.selected,0⟩
def certify : Rule :=
  ⟨.permission,"employer",.fact "covered request",.no,"require supporting certification",[],
    .fact "certificate requested",.selected,0⟩
def enforce : Rule :=
  ⟨.duty,"attorney general",.fact "within section",.no,"enforce this section",[],
    .fact "enforcement",.selected,0⟩
def seekRelief : Rule :=
  ⟨.permission,"attorney general",.fact "for enforcement",.no,"seek injunction or declaration",[],
    .either (.fact "injunction") (.fact "declaration"),.selected,0⟩
theorem noBoth (f : Facts) : ¬ (advance.trigger f = some true ∧ practical.trigger f = some true) := by
  simp [advance, practical, Rule.trigger, Test.eval]
  cases f.fact "foreseeable" with
  | none => decide
  | some x => cases x <;> decide
def advanceFacts (d : Nat) (unit : String) : Facts :=
  ⟨fun k => if k == "foreseeable" || k == "notice received" then some true else none,
   fun k => if k == "lead" then some ⟨d,1,unit⟩ else none⟩
theorem wrongClock : advance.assess (advanceFacts 7 "business day") (some true) true = .unknown := by decide
theorem dutyBoundary : advance.assess (advanceFacts 7 "day") (some true) true = .complied ∧
    advance.assess (advanceFacts 6 "day") (some true) true = .breached := by decide
end Leave

namespace Forms
-- MGL c.106 §2-207. A single proposed term in a goods transaction.
structure Exchange where
  definite : Bool
  seasonable : Bool
  writtenConfirmation : Bool
  confirmationTimely : Bool
  conditionalOnAssent : Bool
  bothMerchants : Bool
  limitsAcceptance : Bool
  material : Bool
  priorObjection : Bool
  timelyObjection : Bool
  mutualConduct : Bool
  writingsAloneInsufficient : Bool
  sharedTerm : Bool
  supplementaryTerm : Bool
  deriving Repr, DecidableEq
def acceptance (e : Exchange) :=
  ((e.definite && e.seasonable) || (e.writtenConfirmation && e.confirmationTimely)) &&
  !e.conditionalOnAssent
def objection (e : Exchange) := e.priorObjection || e.timelyObjection
-- Incoming term is stipulated to be additional or different. This path assumes
-- there is a contract and no independently negotiated adoption of the term.
def autoTerm (e : Exchange) :=
  e.bothMerchants && !(e.limitsAcceptance || e.material || objection e)
def conductRoute (e : Exchange) := e.mutualConduct && e.writingsAloneInsufficient
def termByConduct (e : Exchange) := conductRoute e && (e.sharedTerm || e.supplementaryTerm)
def ordinary : Exchange := ⟨true,true,false,false,false,true,false,false,false,false,false,false,false,false⟩

theorem oneException (e : Exchange) (h : e.material = true) : autoTerm e = false := by
  simp [autoTerm,h]
theorem priorObjectionBlocks (e : Exchange) (h : e.priorObjection = true) :
    autoTerm e = false := by simp [autoTerm,objection,h]
theorem acceptanceCanSurvive : let e := { ordinary with material := true }
    acceptance e = true ∧ autoTerm e = false := by decide
theorem proposalOnly : autoTerm { ordinary with bothMerchants := false } = false := by decide
theorem acceptanceAlternatives : acceptance { ordinary with definite := false, writtenConfirmation := true, confirmationTimely := true } = true := by decide
theorem conductCanSurvive :
    let e := { ordinary with conditionalOnAssent := true, mutualConduct := true, writingsAloneInsufficient := true, sharedTerm := true }
    acceptance e = false ∧ termByConduct e = true := by decide
theorem unsignedTermNotImported :
    termByConduct { ordinary with mutualConduct := true, writingsAloneInsufficient := true } = false := by decide
-- Counterexample to conflating all three exceptions with a conjunction.
def wrongJoin (e : Exchange) :=
  e.bothMerchants && !(e.limitsAcceptance && e.material && objection e)
theorem disagreementIff (e : Exchange) (h : e.bothMerchants = true) :
    (wrongJoin e = true ∧ autoTerm e = false) ↔
    ((e.limitsAcceptance || e.material || objection e) = true ∧
     (e.limitsAcceptance && e.material && objection e) = false) := by
  unfold wrongJoin autoTerm
  rw [h]
  cases e.limitsAcceptance <;> cases e.material <;> cases objection e <;> decide
end Forms

namespace Modification
-- c.106 §2-209(2)-(5). "May operate as a waiver" does not establish waiver.
def signedRestriction (signed excludes merchantForm merchants separatelySigned : Bool) :=
  signed && excludes && (!merchantForm || merchants || separatelySigned)
def cleared (restriction signedChange withinStatute meetsStatute : Bool) :=
  (!restriction || signedChange) && (!withinStatute || meetsStatute)
def retract (waived executory reasonableNotice received demandsStrict
    relianceChange unjustBecauseOfChange : Bool) :=
  waived && executory && reasonableNotice && received && demandsStrict &&
  !(relianceChange && unjustBecauseOfChange)
theorem merchantFormEdge :
    signedRestriction true true true false false = false ∧
    signedRestriction true true true true false = true := by decide
theorem independentWritingGate : cleared false false true false = false := by decide
theorem relianceNotAlone :
    retract true true true true true true false = true ∧
    retract true true true true true true true = false := by decide
theorem noticeMustArrive (a b c d e f : Bool) :
    retract a b c false d e f = false := by simp [retract]
end Modification

namespace Office
-- MGL c.106 §§9-523(e), 9-524. Elapsed business days, supplied externally.
def excuse : Test :=
  .both (.either (.either (.fact "interruption") (.fact "war"))
           (.either (.fact "emergency") (.either (.fact "equipment failure") (.fact "other cause beyond control"))))
        (.fact "reasonable diligence")
def filing : Rule :=
  ⟨.duty,"§9-501(a)(2) filing office",
   .both (.fact "covered request") (.fact "covered office"),
   .both (.quantity "elapsed" ⟨"after second business day",.gt,2,1,"business day"⟩) excuse,
   "two-business-day component only", [⟨"2 business days",.le,2,1,"business day"⟩],
   .quantity "elapsed" ⟨"2 business days",.le,2,1,"business day"⟩,.selected,0⟩
def late (diligence : Option Bool) : Facts :=
  ⟨fun k => if k == "reasonable diligence" then diligence else
     some (["covered request","covered office","interruption"].contains k),
   fun _ => some ⟨3,1,"business day"⟩⟩
theorem unknownDiligence : filing.assess (late none) (some true) true = .unknown := by decide
theorem excusedDelay : filing.assess (late (some true)) (some true) true = .outside := by decide
theorem delayUnexcused : filing.assess (late (some false)) (some true) true = .breached := by decide
end Office
end MADepth.Applied
#print axioms MADepth.Applied.Leave.noOverrun
#print axioms MADepth.Applied.Leave.partialHour
#print axioms MADepth.Applied.Leave.narrowReadingLoses
#print axioms MADepth.Applied.Leave.unlicensedExcluded
#print axioms MADepth.Applied.Leave.onePurposeSufficient
#print axioms MADepth.Applied.Leave.foreseeableBoundary
#print axioms MADepth.Applied.Leave.unforeseenSameDays
#print axioms MADepth.Applied.Leave.noGuess
#print axioms MADepth.Applied.Leave.cappedByAccrual
#print axioms MADepth.Applied.Leave.noBoth
#print axioms MADepth.Applied.Leave.wrongClock
#print axioms MADepth.Applied.Leave.dutyBoundary
#print axioms MADepth.Applied.Forms.oneException
#print axioms MADepth.Applied.Forms.priorObjectionBlocks
#print axioms MADepth.Applied.Forms.acceptanceCanSurvive
#print axioms MADepth.Applied.Forms.proposalOnly
#print axioms MADepth.Applied.Forms.acceptanceAlternatives
#print axioms MADepth.Applied.Forms.conductCanSurvive
#print axioms MADepth.Applied.Forms.unsignedTermNotImported
#print axioms MADepth.Applied.Forms.disagreementIff
#print axioms MADepth.Applied.Modification.merchantFormEdge
#print axioms MADepth.Applied.Modification.independentWritingGate
#print axioms MADepth.Applied.Modification.relianceNotAlone
#print axioms MADepth.Applied.Modification.noticeMustArrive
#print axioms MADepth.Applied.Office.unknownDiligence
#print axioms MADepth.Applied.Office.excusedDelay
#print axioms MADepth.Applied.Office.delayUnexcused
