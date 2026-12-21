import Sentences
namespace MA.Corporate

-- Narrow item list inferred from the form's "such item"; no general holding.
def printed70 (b : Badge) (extraSignOnly : Bool) :=
  badge70 false {b with coveredItemOrSignOrStatement :=
    b.coveredItemOrSignOrStatement && !extraSignOnly}

def occupancy : Badge :=
  {badge with wearsOrUsesCoveredInsignia := false, displaysOrAllowsOnOwnProperty := true, coveredItemOrSignOrStatement := true, purposeFalseClaimOfOrganizationOccupancy := true}

def plain63 (u : UseCase) :=
  u.willful && u.mischievous && u.withoutRight && u.ofAnother &&
  !u.consentOwnerOrCustodian && (u.thing == .boat || u.thing == .nonmotorVehicle) && u.takesOrUses

def broadSignature (a : Application) :=
  solicitation71 {a with allegedDegreeOrMembership :=
    a.allegedDegreeOrMembership || a.obtainsSignatureOnWrittenApplication}

-- Alternative parse: the amount qualifier does not extend to the disposal clause.
def broadCertificate (p : Paper) := excess65 p ||
  (p.kind == .stock && p.negotiateTransferDispose && p.fraudulent)

theorem signWitness : badge70 true occupancy = true ∧ printed70 occupancy true = false ∧
    printed70 occupancy false = true := by decide
theorem formDoesNotExpand (b : Badge) (h : printed70 b true = true) :
    badge70 false b = true := by
  simp [printed70,badge70] at h
  simp [badge70]
  grind
theorem formVehicleMiss :
    let a := {boat with thing := .draughtAnimal}
    let b := {boat with takenWithTheftIntent := true}
    use63 a = true ∧ plain63 a = false ∧ use63 b = false ∧ plain63 b = true := by decide
theorem signatureScope :
    let s := {application with allegedDegreeOrMembership := false}
    broadSignature s = true ∧ solicitation71 s = false ∧
    broadSignature {s with obtainsSignatureOnWrittenApplication := false,obtainsMoneyOrProperty := true} = false := by decide
theorem certificateScope :
    let p := {share with excessiveByLaw := false,issues := false,negotiateTransferDispose := true}
    excess65 p = false ∧ broadCertificate p = true ∧
    broadCertificate {p with fraudulent := false} = false := by decide

#print axioms MA.Corporate.signWitness
#print axioms MA.Corporate.formDoesNotExpand
#print axioms MA.Corporate.formVehicleMiss
#print axioms MA.Corporate.signatureScope
#print axioms MA.Corporate.certificateScope
end MA.Corporate
