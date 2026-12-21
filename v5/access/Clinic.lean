import Withdrawal
namespace MA266A

inductive Site where
  | office | clinic | laboratory | hospital | other
  deriving DecidableEq
structure Notice where
  receivedBlockingOrder : Bool
  awareOfContents : Bool
  oralRequestByAuthorizedRepresentative : Bool
  oralRequestByLawEnforcement : Bool
  postedOutsideEntrance : Bool
def delivered (n : Notice) := n.receivedBlockingOrder || n.awareOfContents ||
  n.oralRequestByAuthorizedRepresentative || n.oralRequestByLawEnforcement || n.postedOutsideEntrance
structure Medical where
  site : Site
  priorNotice : Notice
  knowinglyObstructsEntryOrDeparture : Bool
  entersOrRemains : Bool
  impedimentToServices : Bool
def medical120E (x : Medical) := x.site != .other && delivered x.priorNotice &&
  (x.knowinglyObstructsEntryOrDeparture || (x.entersOrRemains && x.impedimentToServices))
def savedPicket (peaceful obstructsEntryOrDeparture : Bool) := peaceful && !obstructsEntryOrDeparture
def mayArrestE (x : Medical) (sheriffDeputyConstablePolice : Bool) :=
  medical120E x && sheriffDeputyConstablePolice

structure Passage where
  obstructBlockOrDetain : Bool
  impossible : Bool
  dangerousPassage : Bool
  unreasonablyDifficult : Bool
def impede (p : Passage) := p.obstructBlockOrDetain || p.impossible || p.dangerousPassage || p.unreasonablyDifficult

structure Interference where
  place : Facility
  personAttemptingAccessOrDeparture : Bool
  vehicleAttemptingAccessOrDeparture : Bool
  vehicleAttemptingParking : Bool
  forcePhysicalActOrThreat : Bool
  intentional : Bool
  injury : Bool
  reasonableApprehensionOfHarmToSelfOrOther : Bool
  attemptsInjuryOrIntimidation : Bool
  passage : Passage
  intendsToInterfereWithProvisionSupportOrReceipt : Bool
  knowing : Bool
  attemptsToImpede : Bool
  reckless : Bool
  interferesWithVehicleOperation : Bool
def d (x : Interference) := covered x.place && x.personAttemptingAccessOrDeparture &&
  x.forcePhysicalActOrThreat && x.intentional &&
  (x.injury || x.reasonableApprehensionOfHarmToSelfOrOther || x.attemptsInjuryOrIntimidation)
def e (x : Interference) := covered x.place && x.personAttemptingAccessOrDeparture &&
  impede x.passage && x.intendsToInterfereWithProvisionSupportOrReceipt
def f (x : Interference) := covered x.place && x.knowing &&
  (x.personAttemptingAccessOrDeparture || x.vehicleAttemptingAccessOrDeparture) &&
  (impede x.passage || x.attemptsToImpede)
def g (x : Interference) := covered x.place && x.reckless && x.interferesWithVehicleOperation &&
  (x.vehicleAttemptingAccessOrDeparture || x.vehicleAttemptingParking)
def civilTrigger (breach : Option Bool) (found : Interference) :=
  if d found || e found || f found || g found then some true else breach
def warrantless (official : Bool) (breach : Option Bool) (found : Interference) :=
  if official then civilTrigger breach found else some false

structure SuperiorCounty where
  conduct : Bool
  respondentResidence : Bool
  respondentPrincipalBusiness : Bool
def venue (v : SuperiorCounty) := v.conduct || v.respondentResidence || v.respondentPrincipalBusiness
def medicalClaim (v : SuperiorCounty) (rightsViolated reasonToBelieveImminent : Bool) :=
  venue v && (rightsViolated || reasonToBelieveImminent)
def feeEntitlement (authorizedAction aggrievedFacilityPrevails : Bool) :=
  authorizedAction && aggrievedFacilityPrevails
def civilClaim (v : SuperiorCounty) (violation : Option Bool) (aggrieved ag : Bool) :=
  if venue v && (aggrieved || ag) then violation else some false
def penaltyCap (ag subsequent nonviolent : Bool) : Option Nat :=
  if !ag then none
  else if subsequent then some (if nonviolent then 7500 else 12500)
  else some (if nonviolent then 5000 else 7500)
def refers11J (injunctionInActionI violated : Bool) := injunctionInActionI && violated

def medical : Medical := ⟨.hospital,⟨false,true,false,false,false⟩,true,false,false⟩
def attempt : Interference :=
  ⟨clinic,true,false,false,true,true,false,false,true,⟨false,false,false,false⟩,
    true,true,true,false,false⟩
def difficulty := {attempt with passage := ⟨false,false,true,false⟩}
def parking := {attempt with
  personAttemptingAccessOrDeparture := false
  vehicleAttemptingParking := true
  reckless := true
  interferesWithVehicleOperation := true}
def county : SuperiorCounty := ⟨false,false,true⟩
theorem notice_required : medical120E medical = true ∧
    medical120E {medical with priorNotice := ⟨false,false,false,false,false⟩} = false := by decide
theorem second_path : medical120E {medical with
    knowinglyObstructsEntryOrDeparture := false
    entersOrRemains := true
    impedimentToServices := true} = true := by decide
theorem attempt_scope : d attempt = true ∧ f attempt = true ∧ e attempt = false := by decide
theorem unsafe_not_impossible : e difficulty = true ∧ difficulty.passage.impossible = false := by decide
theorem intent_independent : e {difficulty with intendsToInterfereWithProvisionSupportOrReceipt := false} =
    false ∧ f {difficulty with intendsToInterfereWithProvisionSupportOrReceipt := false} = true := by decide
theorem parking_not_departure : g parking = true ∧ f parking = false := by decide
theorem without_order : warrantless true (some false) attempt = some true := by decide
theorem advance_equity : medicalClaim county false true = true ∧
    civilClaim county (some false) true true = some false := by decide
theorem ag_only : penaltyCap false true false = none ∧ penaltyCap true true false = some 12500 ∧
    penaltyCap true false true = some 5000 := by decide
theorem distinct_orders : refers11J false true = false := by decide


inductive Remedy where
  | interimInjunction | preliminaryInjunction | permanentInjunction
  | compensatory | punitive | costs | attorneyFees | expertFees | civilPenalty
  deriving DecidableEq
def discretionaryJ (actionI ag : Bool) (r : Remedy) :=
  actionI && (r != .civilPenalty || ag)
def civilLimit (actionI ag subsequent nonviolent : Bool) :=
  if actionI then penaltyCap ag subsequent nonviolent else none
-- §120E½(k) makes a referral. §11J separately identifies orders under 11H(a) / 11I.
def serviceGate11J (referral : Bool) (covered11HOrI served : Option Bool) : Option Bool :=
  if !referral then some false else
    match covered11HOrI with
    | some true => served
    | _ => none
theorem expert_fees : discretionaryJ true false .expertFees = true ∧
    discretionaryJ true false .civilPenalty = false := by decide
theorem different_7500 : civilLimit true true true true = some 7500 ∧
    civilLimit true true false false = some 7500 := by decide
theorem reference_not_service :
    serviceGate11J (refers11J true true) none (some true) = none ∧
    serviceGate11J (refers11J true true) (some true) (some false) = some false := by decide
theorem costs_predicate : feeEntitlement true true = true ∧
    feeEntitlement true false = false := by decide
theorem peaceful : savedPicket true false = true ∧ savedPicket true true = false := by decide

end MA266A
#print axioms MA266A.notice_required
#print axioms MA266A.second_path
#print axioms MA266A.attempt_scope
#print axioms MA266A.unsafe_not_impossible
#print axioms MA266A.intent_independent
#print axioms MA266A.parking_not_departure
#print axioms MA266A.without_order
#print axioms MA266A.advance_equity
#print axioms MA266A.ag_only
#print axioms MA266A.distinct_orders
#print axioms MA266A.expert_fees
#print axioms MA266A.different_7500
#print axioms MA266A.reference_not_service
#print axioms MA266A.costs_predicate
#print axioms MA266A.peaceful
