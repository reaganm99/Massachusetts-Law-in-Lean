import Scope
namespace MACorr
inductive Severity where
  | greatest | high | moderate | low
  deriving DecidableEq
inductive Context where
  | mitigating | ordinary | aggravating
  deriving DecidableEq
inductive Duration where
  | notListed | unspecified | hours (n : Nat)
  deriving DecidableEq
-- 431.12 loss of related privileges only. This non-exclusive guide is not an adjudicated maximum.
def guideline (s : Severity) (c : Context) : Duration :=
  match s,c with
  | .greatest,.mitigating => .hours (60*24)
  | .greatest,.ordinary => .hours (70*24)
  | .greatest,.aggravating => .hours (80*24)
  | .high,.mitigating => .hours (30*24)
  | .high,.ordinary => .hours (40*24)
  | .high,.aggravating => .hours (50*24)
  | .moderate,.mitigating => .hours (10*24)
  | .moderate,.ordinary => .hours (15*24)
  | .moderate,.aggravating => .unspecified
  | .low,.mitigating => .notListed
  | .low,.ordinary => .hours 24
  | .low,.aggravating => .hours (5*24)
def recommendation (foundMoreLikely : Bool) (s : Severity) (m a : Bool) : Option Duration :=
  if !foundMoreLikely || (m && a) then none
  else some (guideline s (if m then .mitigating else if a then .aggravating else .ordinary))
def suspension12 (s : Severity) (months : Nat) :=
  decide (months ≤ if s == .greatest || s == .high then 6 else 3)
def commissionerReferral (forfeitureRecommended : Bool) := forfeitureRecommended
theorem adjustments : recommendation true .high true false = some (.hours 720) ∧
    recommendation true .high false true = some (.hours 1200) ∧
    recommendation true .moderate false true = some .unspecified ∧
    recommendation true .low true true = none := by decide
theorem findingRequired : recommendation false .greatest false false = none ∧
    suspension12 .high 4 = true ∧ suspension12 .moderate 4 = false := by decide
structure Appeal where
  coveredResident : Bool := true
  finding : Bool := false
  sanction : Bool := true
  filed : Bool := true
  authorizedRecipient : Bool := true
  workingDays : Nat := 5
  days : Nat := 7
  causeShown : Bool := false
  validWaiver13 : Bool := false
inductive Path where
  | outside | ordinary | discretionary | late | waiverReview
  deriving DecidableEq
def route10 (x : Appeal) : Option Path :=
  if !(x.coveredResident && (x.finding || x.sanction) && x.filed && x.authorizedRecipient) then some .outside
  else if x.workingDays > x.days then none
  else if x.workingDays ≤ 5 then some .ordinary
  else if x.validWaiver13 then some .waiverReview
  else if x.days ≤ 15 && x.causeShown then some .discretionary
  else some .late
def pending10 (x : Appeal) (acceptedByAuthority : Option Bool) (finalAfterReview : Bool) : Option Bool := do
  match ← route10 x with
  | .ordinary => return !finalAfterReview
  | .late | .outside => return false
  | _ => return (← acceptedByAuthority) && !finalAfterReview
def continue08 (pending imposedUnder08 brcOrders : Bool) := pending && imposedUnder08 && brcOrders
def restricted08 (necessaryOrderOrSafety pendingInvestigation reportIssued commanderAuthorized : Bool) :=
  necessaryOrderOrSafety && (pendingInvestigation || reportIssued) && commanderAuthorized
def daily08 (restricted reviewed adjustmentsAsNeeded : Bool) :=
  !restricted || (reviewed && adjustmentsAsNeeded)
def writtenDisposition10 (daysFromAppeal : Nat) (resident chair : Bool) :=
  (decide (daysFromAppeal ≤ 30),resident && chair)
theorem clocks10 : route10 {} = some .ordinary ∧ route10 {workingDays := 6} = some .late ∧
    route10 {workingDays := 6,days := 15,causeShown := true} = some .discretionary ∧
    route10 {workingDays := 6,days := 16,causeShown := true} = some .late := by decide
theorem exceptionNeedsRuling : pending10 {workingDays := 6,causeShown := true} none false = none ∧
    route10 {workingDays := 12,days := 16,validWaiver13 := true} = some .waiverReview := by decide
theorem suspensionIndependent : pending10 {} none false = some true ∧
    continue08 true true true = true ∧ daily08 true false true = false ∧ pending10 {} none true = some false := by decide
theorem ordinaryResponse : writtenDisposition10 31 true true = (false,true) ∧
    writtenDisposition10 30 true false = (true,false) := by decide
end MACorr
#print axioms MACorr.adjustments
#print axioms MACorr.findingRequired
#print axioms MACorr.clocks10
#print axioms MACorr.exceptionNeedsRuling
#print axioms MACorr.suspensionIndependent
#print axioms MACorr.ordinaryResponse
