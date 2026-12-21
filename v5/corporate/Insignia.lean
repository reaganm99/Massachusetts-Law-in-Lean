import Accounts
namespace MA.Corporate

structure Badge where
  societyAssociationOrLaborUnion : Bool
  wearsOrUsesCoveredInsignia : Bool
  nonmember : Bool
  registeredWithStateSecretary : Bool
  willful : Bool
  purposeClaimMembership : Bool
  employeesParticipate : Bool
  dealsWithEmployersOnLaborConditions : Bool
  knowingly : Bool
  fraudulently : Bool
  displaysOrUsesSealTrademarkInsignia : Bool
  listedVeteransBody : Bool
  authority : Bool
  displaysOrAllowsOnOwnProperty : Bool
  coveredItemOrSignOrStatement : Bool
  purposeFalseClaimOfOrganizationOccupancy : Bool

def badge69 (b : Badge) := b.societyAssociationOrLaborUnion &&
  b.wearsOrUsesCoveredInsignia && b.nonmember && b.registeredWithStateSecretary &&
  b.willful && b.purposeClaimMembership
def badge69A (b : Badge) := b.employeesParticipate && b.dealsWithEmployersOnLaborConditions &&
  b.knowingly && b.fraudulently && b.displaysOrUsesSealTrademarkInsignia
def badge70 (willfulBoth : Bool) (b : Badge) :=
  b.listedVeteransBody && b.nonmember && !b.authority &&
  ((b.willful && b.wearsOrUsesCoveredInsignia && b.purposeClaimMembership) ||
   ((!willfulBoth || b.willful) && b.displaysOrAllowsOnOwnProperty &&
    b.coveredItemOrSignOrStatement && b.purposeFalseClaimOfOrganizationOccupancy))

structure Application where
  willful : Bool
  misleadingTokenWritingStatementOrPretence : Bool
  governingAuthority : Bool
  allegedDegreeOrMembership : Bool
  governingBodyInMA : Bool
  coveredEntityOrSubordinate : Bool
  obtainsSignatureOnWrittenApplication : Bool
  obtainsMoneyOrProperty : Bool
def solicitation71 (a : Application) :=
  a.willful && (a.misleadingTokenWritingStatementOrPretence || !a.governingAuthority) &&
  a.allegedDegreeOrMembership && a.governingBodyInMA && a.coveredEntityOrSubordinate &&
  (a.obtainsSignatureOnWrittenApplication || a.obtainsMoneyOrProperty)

inductive Org where
  | benevolent | humane | fraternal | charitable | labor | other
  deriving BEq
structure NameUse where
  kind : Org
  knowingly : Bool
  assumesAdoptsUses : Bool
  identicalName : Bool
  nearName : Bool
  colorableImitation : Bool
  calculatedToDeceiveNonmembers : Bool
  governingBody : Bool
  priorityInMA : Bool
  unauthorized : Bool
  fraudulent : Bool
  nearLikelyOrCalculatedToDeceive : Bool
  printedWrittenOrPublishedUseOrAid : Bool
  disseminatesWrittenOrPrintedSolicitation : Bool
  offersDegreeWorkOrInformationThereby : Bool

def name71A (u : NameUse) := u.kind != .other && u.knowingly && u.assumesAdoptsUses &&
  (u.identicalName || (u.nearName && (u.colorableImitation || u.calculatedToDeceiveNonmembers)))
def equityJurisdiction (u : NameUse) (superior : Bool) := superior && name71A u
def name72 (u : NameUse) :=
  u.governingBody && u.priorityInMA && u.unauthorized && u.fraudulent &&
  (u.identicalName || (u.nearName && u.nearLikelyOrCalculatedToDeceive)) &&
  (u.printedWrittenOrPublishedUseOrAid || u.disseminatesWrittenOrPrintedSolicitation ||
    u.offersDegreeWorkOrInformationThereby)

def badge : Badge :=
  ⟨true,true,true,true,true,true,false,false,false,false,false,true,false,false,false,false⟩
def laborSeal : Badge :=
  ⟨true,false,false,false,false,false,true,true,true,true,true,false,false,false,false,false⟩
def application : Application := ⟨true,false,false,true,true,true,true,false⟩
def nameExample : NameUse :=
  ⟨.charitable,true,true,false,true,true,false,true,true,true,true,true,true,false,false⟩

theorem registration : badge69 badge = true ∧ badge70 true badge = true ∧
    badge69 {badge with registeredWithStateSecretary := false} = false ∧
    badge70 true {badge with registeredWithStateSecretary := false} = true := by decide
theorem authorization : badge69 {badge with authority := true} = true ∧
    badge70 true {badge with authority := true} = false := by decide
theorem independentLabor : badge69A laborSeal = true ∧ badge69 laborSeal = false ∧
    badge69A {laborSeal with employeesParticipate := false} = false ∧
    badge69A {laborSeal with dealsWithEmployersOnLaborConditions := false} = false := by decide
theorem occupancyAlternative :
    let x := {badge with wearsOrUsesCoveredInsignia := false, displaysOrAllowsOnOwnProperty := true, coveredItemOrSignOrStatement := true, purposeFalseClaimOfOrganizationOccupancy := true}
    badge70 true x = true ∧ badge70 false {x with willful := false} = true ∧
    badge70 true {x with willful := false} = false := by decide
theorem authorityOrFalse :
    let x := {application with governingAuthority := true}
    solicitation71 application = true ∧ solicitation71 x = false ∧
    solicitation71 {x with misleadingTokenWritingStatementOrPretence := true} = true := by decide
theorem signingOrMoney :
    let x := {application with obtainsSignatureOnWrittenApplication := false}
    solicitation71 x = false ∧ solicitation71 {x with obtainsMoneyOrProperty := true} = true ∧
    solicitation71 {application with governingBodyInMA := false} = false := by decide
theorem equityNotAutomatic : name71A nameExample = true ∧
    equityJurisdiction nameExample false = false ∧ equityJurisdiction nameExample true = true := by decide
theorem prioritySeparate : name71A {nameExample with priorityInMA := false} = true ∧
    name72 {nameExample with priorityInMA := false} = false ∧
    name71A {nameExample with kind := .other} = false ∧ name72 {nameExample with kind := .other} = true := by decide
theorem fraudGate (u : NameUse) : name72 {u with fraudulent := false} = false := by
  simp [name72]
theorem nearOnly : name71A {nameExample with colorableImitation := false} = false ∧
    name72 {nameExample with nearLikelyOrCalculatedToDeceive := false} = false := by decide
theorem distributionFork :
    let x := {nameExample with printedWrittenOrPublishedUseOrAid := false}
    name72 nameExample = true ∧ name72 x = false ∧
    name72 {x with disseminatesWrittenOrPrintedSolicitation := true} = true ∧
    name72 {x with offersDegreeWorkOrInformationThereby := true} = true := by decide

#print axioms MA.Corporate.registration
#print axioms MA.Corporate.authorization
#print axioms MA.Corporate.independentLabor
#print axioms MA.Corporate.occupancyAlternative
#print axioms MA.Corporate.authorityOrFalse
#print axioms MA.Corporate.signingOrMoney
#print axioms MA.Corporate.equityNotAutomatic
#print axioms MA.Corporate.prioritySeparate
#print axioms MA.Corporate.fraudGate
#print axioms MA.Corporate.nearOnly
#print axioms MA.Corporate.distributionFork
end MA.Corporate
