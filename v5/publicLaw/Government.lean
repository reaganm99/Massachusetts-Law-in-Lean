import Std
namespace MA.Government

def citizenshipRoute (usCitizen domiciled : Bool) := usCitizen && domiciled
inductive ASL where | language | culture | study | credit | other deriving DecidableEq
def recognized (purpose : ASL) := purpose != .other
inductive CoastalGoal where | facilities | finance | planning | sharing | privateClaim deriving DecidableEq
def legislativePurpose (g : CoastalGoal) := g != .privateClaim
inductive Rulemaker where | inspections | secretary | other deriving DecidableEq
inductive Topic where | horses | implementation (letter : Nat) | other
def directed : Rulemaker → Topic → Bool
 | .inspections,.horses => true
 | .secretary,.implementation n => decide (7 ≤ n ∧ n ≤ 13)
 | _,_ => false
inductive Policy where | participation | competitiveOpportunity | serviceUse | award
def policyStatus : Policy → Option Bool
 | .participation | .competitiveOpportunity | .serviceUse => some true
 | .award => none
inductive School where | program | authority | grantToApplicant
inductive Effect where | established | recommended | unspecified deriving DecidableEq
def schoolProgram : School → Effect
 | .program => .established
 | .authority => .recommended
 | .grantToApplicant => .unspecified
theorem noAward : policyStatus .serviceUse = some true ∧ policyStatus .award = none := by decide
theorem school : schoolProgram .program = .established ∧ schoolProgram .authority ≠ .established ∧
 schoolProgram .grantToApplicant = .unspecified := by decide
def chargeAndNotify (agencyEmployee commonwealthCost beyondAnniversary : Bool) :=
 agencyEmployee && commonwealthCost && beyondAnniversary
def compliance8A (required charged noticeCharges noticeLeave transferredToFund : Bool) :=
 !required || (charged && noticeCharges && noticeLeave && transferredToFund)
structure Wage where
 written : Bool
 name : Bool
 address : Bool
 pay : Bool
 taxWithheld : Bool
 employee : Bool
 internalRevenue : Bool
 revenue : Bool
 deliveredByJan31NextYear : Bool
def furnished (w : Wage) := w.written && w.name && w.address && w.pay && w.taxWithheld &&
 w.employee && w.internalRevenue && w.revenue && w.deliveredByJan31NextYear
def full : Wage := ⟨true,true,true,true,true,true,true,true,true⟩

theorem bothRequired : citizenshipRoute true true ∧ ¬ citizenshipRoute true false ∧ ¬ citizenshipRoute false true := by decide
theorem credit : recognized .credit ∧ recognized .study ∧ ¬ recognized .other := by decide
theorem purposeLimit : legislativePurpose .finance ∧ ¬ legislativePurpose .privateClaim := by decide
theorem assigned : directed .inspections .horses ∧ ¬ directed .secretary .horses := by decide
theorem range : directed .secretary (.implementation 7) ∧ directed .secretary (.implementation 13) ∧
 ¬ directed .secretary (.implementation 14) := by decide
theorem anniversary : ¬ chargeAndNotify true true false ∧ chargeAndNotify true true true := by decide
theorem secondNotice : ¬ compliance8A true true true false true := by decide
theorem missingCopy : furnished full ∧ ¬ furnished {full with internalRevenue := false} := by decide

def hearingOfficer (appointedByMunicipality chapterHearing : Bool) := appointedByMunicipality && chapterHearing
def unpaid (unpaidFine violation shortTerm housing sanitary snowIce : Bool) :=
 unpaidFine && violation && (shortTerm || housing || sanitary || snowIce)
def localChapter (accepted officer charge : Bool) := accepted && officer && charge
def payment7H (takingAndAward titlePreventsPromptPayment feasible authorized preventHardship : Bool) (cents : Nat) :=
 takingAndAward && titlePreventsPromptPayment && feasible && authorized && preventHardship && decide (cents < 200000)
def cumulative (chapter82A sections40to40D : Bool) := chapter82A && sections40to40D
def endorsement (nonowner hired general multiPeril distinctOrAdditional : Bool) :=
 (nonowner || hired) && (general || multiPeril) && distinctOrAdditional
def airScope (approved approach pattern structureOrAssociatedUse : Bool) :=
 approved && (approach || pattern) && structureOrAssociatedUse
structure Filing where
 covered : Bool := true
 existingCertificate : Bool := false
 deliveredCertificate : Bool := false
 application : Bool := true
 lienholderName : Bool := true
 address : Bool := true
 agreementDate : Bool := true
 fee : Bool := true
def valid (f : Filing) := f.covered && (!f.existingCertificate || f.deliveredCertificate) &&
 f.application && f.lienholderName && f.address && f.agreementDate && f.fee
def perfected (f : Filing) (delivery attachment : Nat) : Option Nat :=
 if valid f then some (max delivery attachment) else none
def voidProvision (consignor chapterWaiver : Bool) := consignor && chapterWaiver
theorem adoption : ¬ localChapter false true true := by decide
theorem snow : unpaid true true false false false true := by decide
theorem hardship : payment7H true true true true true 199999 ∧ ¬ payment7H true true true true true 200000 := by decide
theorem cumulativeBoth : ¬ cumulative true false ∧ ¬ cumulative false true := by decide
theorem hiredRoute : endorsement false true false true true := by decide
theorem approach : airScope true true false true ∧ ¬ airScope false true true true := by decide
theorem existing : perfected {existingCertificate := true} 5 4 = none ∧ perfected {} 5 4 = some 5 := by decide
theorem later (d a t : Nat) :
 perfected {} d a = some t ↔ (d ≤ t ∧ a ≤ t ∧ (t = d ∨ t = a)) := by
 change some (max d a) = some t ↔ _
 simp only [Option.some.injEq]; omega
theorem attachment : perfected {} 3 9 ≠ some 3 := by decide
theorem waiver : voidProvision true true ∧ ¬ voidProvision false true := by decide


#print axioms MA.Government.noAward
#print axioms MA.Government.school
#print axioms MA.Government.bothRequired
#print axioms MA.Government.credit
#print axioms MA.Government.purposeLimit
#print axioms MA.Government.assigned
#print axioms MA.Government.range
#print axioms MA.Government.anniversary
#print axioms MA.Government.secondNotice
#print axioms MA.Government.missingCopy
#print axioms MA.Government.adoption
#print axioms MA.Government.snow
#print axioms MA.Government.hardship
#print axioms MA.Government.cumulativeBoth
#print axioms MA.Government.hiredRoute
#print axioms MA.Government.approach
#print axioms MA.Government.existing
#print axioms MA.Government.later
#print axioms MA.Government.attachment
#print axioms MA.Government.waiver
end MA.Government
