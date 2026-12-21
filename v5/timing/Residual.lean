import Std
namespace MA.Remaining
-- Remaining table rows for c.265. Abstract facts have already been legally characterized.
inductive Channel where | verbal | written | printed | outside deriving DecidableEq
inductive Position where | policeOrEquivalent | licensingOfficerOrEmployee | other deriving DecidableEq
structure Threat where
 medium : Channel
 malicious : Bool
 accusation : Bool
 injuryPersonOrProperty : Bool
 publicRole : Position
 unlawfullyUsesOrThreatensVestedPower : Bool
 intentToExtortPecuniaryBenefit : Bool
 intentToCompelAgainstWill : Bool
def extort (t : Threat) :=
 t.medium != .outside && t.malicious &&
 (t.accusation || t.injuryPersonOrProperty ||
 (t.publicRole != .other && t.unlawfullyUsesOrThreatensVestedPower)) &&
 (t.intentToExtortPecuniaryBenefit || t.intentToCompelAgainstWill)
def statute28 (firstEnumeratedAct secondEnumeratedAct willful killOrInjureIntent : Bool) :=
 (firstEnumeratedAct || (secondEnumeratedAct && willful)) && killOrInjureIntent
def residual29 (assault intentFelony : Bool) (specificEarlierPenalty : Option Bool) :=
 if assault && intentFelony then specificEarlierPenalty.map Bool.not else some false
def carrier (managementOrControl publicTransport grossNegligenceInControl
 inCommonPassengerUse : Bool) :=
 managementOrControl && publicTransport && grossNegligenceInControl && inCommonPassengerUse
def glass (throwOrDrop glassArticle publicWay beachOrNear immediateSidewalkOrReservation : Bool) :=
 throwOrDrop && glassArticle && (publicWay || beachOrNear || immediateSidewalkOrReservation)
def way (willful negligent releasedArticle statutoryWay turnpike tunnel potentialPublicDanger : Bool) :=
 (willful || negligent) && releasedArticle && (statutoryWay || turnpike || tunnel) &&
 potentialPublicDanger
def banText (qualifiedPhysician marksByTattoo : Bool) := !qualifiedPhysician && marksByTattoo
def banOnly (lanphearApplies qualifiedPhysician marksByTattoo : Bool) :=
 banText qualifiedPhysician marksByTattoo && !lanphearApplies
-- §60. No inference about diagnosis or qualifications from names or titles.
structure Clinical where
 licensedProvider : Bool
 necessaryToPreserveOrProtectHealth : Bool
 inMedicalTreatment : Bool
 requestedStatutoryReassignment : Bool
def exception60 (c : Clinical) := c.licensedProvider &&
 ((c.necessaryToPreserveOrProtectHealth && c.inMedicalTreatment) || c.requestedStatutoryReassignment)
structure Incident where
 age : Nat
 knowingCoveredAct : Bool
 clinical : Clinical
 knowingTransportWithin : Bool
 knowingSendOut : Bool
 intentSelfOrOtherStatutoryAct : Bool
 customaryOrRitualBelief : Bool
 personalOrGuardianConsent : Bool
def direct (x : Incident) := decide (x.age < 18) && x.knowingCoveredAct && !exception60 x.clinical
def transport (x : Incident) := decide (x.age < 18) &&
 (x.knowingTransportWithin || x.knowingSendOut) && x.intentSelfOrOtherStatutoryAct
inductive Mode where | state | house | jail | unspecified deriving DecidableEq
inductive Joint where | eitherOrBoth | either | together | custodyOnly deriving DecidableEq
structure Alternative where
 venue : Mode
 upperMonths : Option Nat
 life : Bool
 fineCap : Nat
 joint : Joint
 deriving DecidableEq
def schedule : Nat → List Alternative
 | 25 => [⟨.state,some 180,false,5000,.eitherOrBoth⟩,⟨.house,some 30,false,5000,.eitherOrBoth⟩]
 | 28 => [⟨.state,none,true,0,.custodyOnly⟩]
 | 29 => [⟨.state,some 120,false,0,.custodyOnly⟩,⟨.jail,some 30,false,1000,.together⟩]
 | 30 => [⟨.jail,some 30,false,5000,.either⟩]
 | 32 => [⟨.unspecified,some 1,false,100,.either⟩]
 | 34 => [⟨.unspecified,some 12,false,300,.eitherOrBoth⟩]
 | 35 => [⟨.unspecified,some 12,false,100,.eitherOrBoth⟩]
 | 60 => [⟨.state,some 60,false,0,.custodyOnly⟩,⟨.house,some 30,false,10000,.together⟩]
 | _ => []
-- §279:11 modeled separately. A court finding and actual exercise of discretion are needed.
def exception11 (eligibleOffense provesNoPriorSimilar courtUsesDiscretion : Bool) :=
 eligibleOffense && provesNoPriorSimilar && courtUsesDiscretion
def fits (a : Alternative) (relax : Bool) (months dollars : Nat) :=
 let limits := (a.upperMonths.all fun n => decide (months ≤ n)) && decide (dollars ≤ a.fineCap)
 let m := decide (0 < months)
 let d := decide (0 < dollars)
 limits && (match a.joint with
 | .either => m != d
 | .together => (m && d) || (relax && (a.venue == .house || a.venue == .jail) && (m || d))
 | .eitherOrBoth => m || d
 | .custodyOnly => m && !d)
def selected (code : Nat) (v : Mode) (relax : Bool) (months dollars : Nat) :=
 (schedule code).any fun a => a.venue == v && fits a relax months dollars
def actor : Threat := ⟨.written,true,false,false,.policeOrEquivalent,true,false,true⟩
def sample : Incident := ⟨17,false,⟨false,false,false,false⟩,true,false,true,false,false⟩
theorem compulsionOnly : extort actor = true ∧
 extort {actor with publicRole:=.other} = false ∧
 extort {actor with publicRole:=.other,accusation:=true} = true := by decide
theorem purposeGate : extort {actor with intentToCompelAgainstWill:=false} = false ∧
 extort {actor with malicious:=false} = false := by decide
theorem specific28 : statute28 false true false true = false ∧
 statute28 true false false true = true ∧ statute28 true true true false = false := by decide
theorem noFallback : residual29 true true (some true) = some false ∧
 residual29 true true none = none ∧ residual29 true true (some false) = some true := by decide
theorem actualUse : carrier true true true false = false ∧ carrier true true true true = true ∧
 selected 30 .jail false 30 1 = false ∧ selected 30 .jail false 30 0 = true := by decide
theorem bothWays : glass true true true false false = true ∧
 way false true true true false false false = false ∧
 glass true false true false false = false ∧ way false true true true false false true = true := by decide
theorem differentUnit : selected 32 .unspecified false 2 0 = false ∧
 selected 35 .unspecified false 2 100 = true := by decide
theorem lanphear (q m : Bool) :
 banText q m ≠ banOnly true q m ↔ q = false ∧ m = true := by cases q <;> cases m <;> decide
theorem noExecution (q m : Bool) : banOnly true q m = false := by simp [banOnly]
theorem mismatch : transport sample = true ∧ direct sample = false ∧
 transport {sample with age:=18} = false := by decide
theorem ignored (x : Incident) :
 direct {x with customaryOrRitualBelief:=true,personalOrGuardianConsent:=true} =
 direct {x with customaryOrRitualBelief:=false,personalOrGuardianConsent:=false} ∧
 transport {x with personalOrGuardianConsent:=true} = transport {x with personalOrGuardianConsent:=false} :=
 by constructor <;> rfl
theorem treatment : exception60 ⟨true,true,true,false⟩ = true ∧
 exception60 ⟨true,true,false,false⟩ = false ∧ exception60 ⟨true,false,false,true⟩ = true ∧
 exception60 ⟨false,true,true,true⟩ = false := by decide
theorem localCombination : selected 60 .house false 30 10000 = true ∧
 selected 60 .house false 30 0 = false ∧
 selected 60 .house (exception11 true true true) 30 0 = true ∧
 selected 60 .house (exception11 true false true) 30 0 = false := by decide
theorem otherRule : selected 29 .jail false 30 1000 = true ∧
 selected 29 .state true 120 1000 = false ∧ selected 29 .jail true 0 1000 = true := by decide
theorem transportDifference (x : Incident) :
 direct x ≠ transport x ↔ x.age < 18 ∧
 (x.knowingCoveredAct && !exception60 x.clinical) ≠
 ((x.knowingTransportWithin || x.knowingSendOut) && x.intentSelfOrOtherStatutoryAct) := by
 unfold direct transport
 by_cases h : x.age < 18 <;> simp [h]

#print axioms MA.Remaining.compulsionOnly
#print axioms MA.Remaining.purposeGate
#print axioms MA.Remaining.specific28
#print axioms MA.Remaining.noFallback
#print axioms MA.Remaining.actualUse
#print axioms MA.Remaining.bothWays
#print axioms MA.Remaining.differentUnit
#print axioms MA.Remaining.lanphear
#print axioms MA.Remaining.noExecution
#print axioms MA.Remaining.mismatch
#print axioms MA.Remaining.ignored
#print axioms MA.Remaining.treatment
#print axioms MA.Remaining.localCombination
#print axioms MA.Remaining.otherRule
#print axioms MA.Remaining.transportDifference
end MA.Remaining
