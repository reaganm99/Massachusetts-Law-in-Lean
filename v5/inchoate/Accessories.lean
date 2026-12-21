import Inchoate
namespace MA274
-- §§2–3. A conditional reference to the principal's legally prescribed
-- punishment; no assumption concerning a particular sentence imposed.
structure Participation where
  underlying : Target := .unknown
  underlyingCommission : Tri := none
  knowinglyParticipated : Tri := none
  requisiteSharedIntent : Tri := none
  aidDuringCommission : Tri := none
  counselledHiredOrProcuredBefore : Tri := none
def Participation.basis (p : Participation) :=
  felony p.underlying ⋏ p.underlyingCommission ⋏ p.knowinglyParticipated ⋏ p.requisiteSharedIntent
def Participation.s2 (p : Participation) :=
  p.basis ⋏ (p.aidDuringCommission ⋎ p.counselledHiredOrProcuredBefore)
def Participation.before (p : Participation) := p.basis ⋏ p.counselledHiredOrProcuredBefore
def inheritPenalty (p : Participation) (principal : Option Menu) :=
  if p.s2 = some true then principal else none
structure Process where
  jointWithPrincipal : Tri := none
  principalConvicted : Tri := none
  principalAmenable : Tri := none
  venueAvailableForPrincipal : Tri := none
  accessoryCounty : Tri := none
  felonyCounty : Tri := none
def separateAccessoryForm (p : Participation) (j : Process) :=
  p.before ⋏ (j.jointWithPrincipal ⋎ j.principalConvicted)
def substantiveForm (p : Participation) (_ : Process) := p.before
def venueBefore (p : Participation) (j : Process) :=
  p.before ⋏ j.venueAvailableForPrincipal

-- §§4–5. Statutory defense is checked separately from prosecution predicates.
inductive Relation where
  | spouse | parent | grandparent | child | grandchild | sibling | other
  deriving DecidableEq, Repr
structure Family where
  relationship : Option Relation := none
  bloodAffinityOrAdoption : Tri := none
def Family.defense (f : Family) :=
  match f.relationship with
  | none => none
  | some .spouse => some true
  | some .other => some false
  | some _ => f.bloodAffinityOrAdoption
structure Assistance where
  underlying : Target := .unknown
  felonyOccurredBeforeAid : Tri := none
  principalOrAccessoryBefore : Tri := none
  harborConcealMaintainAssistOrOtherAid : Tri := none
  knowledgeOfOffenderRole : Tri := none
  intentAvoidDetentionArrestTrialOrPunishment : Tri := none
  family : Family := {}
def Assistance.elements (a : Assistance) :=
  felony a.underlying ⋏ a.felonyOccurredBeforeAid ⋏ a.principalOrAccessoryBefore ⋏
  a.harborConcealMaintainAssistOrOtherAid ⋏ a.knowledgeOfOffenderRole ⋏
  a.intentAvoidDetentionArrestTrialOrPunishment
def Assistance.afterDefense (a : Assistance) := a.elements ⋏ neg a.family.defense
def menu4 : Menu := ⟨some 84,some (.jail,30),.usd 1000,false⟩
def useMenu4 (a : Assistance) (otherProvision : Tri) :=
  a.afterDefense ⋏ neg otherProvision
-- Positive results only remove or impose the §4-specific restriction.
def crossExamBar (solelyRelationship otherSubject : Tri) := solelyRelationship ⋏ otherSubject
def impeachmentBar (solelyRelationship perjuryOrSubornation : Tri) :=
  solelyRelationship ⋏ neg perjuryOrSubornation
def venueAfter (a : Assistance) (j : Process) :=
  a.elements ⋏ (j.accessoryCounty ⋎ j.felonyCounty)

def participant : Participation :=
  ⟨.state 120,some true,some true,some true,some false,some true⟩
def prior : Process := ⟨some false,some false,some false,some true,some false,some true⟩
def assisted : Assistance :=
  ⟨.state 120,some true,some true,some true,some true,some true,⟨some .other,none⟩⟩
theorem presenceNotEnough :
    ({ participant with knowinglyParticipated := some false } : Participation).s2 = some false ∧
    ({ participant with requisiteSharedIntent := none } : Participation).s2 = none := by decide
theorem beforeAndDuring :
    let d := { participant with aidDuringCommission := some true, counselledHiredOrProcuredBefore := some false }
    d.s2 = some true ∧ d.before = some false := by decide
theorem accessoryVersusSolicitation :
    ({ participant with underlyingCommission := some false } : Participation).before = some false ∧
    sought.elements (.state 120) = some true := by decide
theorem inherited (m : Menu) : inheritPenalty participant (some m) = some m := by rfl
theorem routeDifference :
    separateAccessoryForm participant prior = some false ∧
    substantiveForm participant prior = some true ∧
    separateAccessoryForm participant { prior with jointWithPrincipal := some true } = some true := by decide
theorem substantiveUnaffected (p : Participation) (j j' : Process) :
    substantiveForm p j = substantiveForm p j' := by rfl
theorem familyIsSeparate :
    let x := { assisted with family := ⟨some .spouse,none⟩ }
    x.elements = some true ∧ x.afterDefense = some false ∧ useMenu4 x (some false) = some false := by decide
theorem undeterminedRelationship :
    ({ assisted with family := ⟨some .sibling,none⟩ } : Assistance).afterDefense = none ∧
    ({ assisted with family := ⟨some .grandchild,some true⟩ } : Assistance).afterDefense = some false := by decide
theorem noEvadingIntent :
    ({ assisted with intentAvoidDetentionArrestTrialOrPunishment := some false } : Assistance).elements =
      some false := by decide
theorem testimonyLimited :
    crossExamBar (some true) (some true) = some true ∧
    impeachmentBar (some true) (some false) = some true ∧
    impeachmentBar (some true) (some true) = some false ∧
    impeachmentBar (some false) (some false) = some false := by decide
theorem venueChoices :
    venueBefore participant prior = some true ∧
    venueAfter assisted prior = some true ∧
    venueAfter assisted { prior with felonyCounty := some false, accessoryCounty := some true } = some true ∧
    venueAfter assisted { prior with felonyCounty := some false } = some false := by decide
theorem otherPunishment :
    useMenu4 assisted (some true) = some false ∧ useMenu4 assisted none = none ∧
    useMenu4 assisted (some false) = some true := by decide
end MA274
#print axioms MA274.presenceNotEnough
#print axioms MA274.beforeAndDuring
#print axioms MA274.accessoryVersusSolicitation
#print axioms MA274.inherited
#print axioms MA274.routeDifference
#print axioms MA274.substantiveUnaffected
#print axioms MA274.familyIsSeparate
#print axioms MA274.undeterminedRelationship
#print axioms MA274.noEvadingIntent
#print axioms MA274.testimonyLimited
#print axioms MA274.venueChoices
#print axioms MA274.otherPunishment
