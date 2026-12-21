import Std
namespace MA265C

-- Findings describe a single episode. No inference of force from status or age.
abbrev Known := Option Bool
def andK : Known → Known → Known
  | some false,_ | _,some false => some false
  | some true,some true => some true
  | _,_ => none
def orK : Known → Known → Known
  | some true,_ | _,some true => some true
  | some false,some false => some false
  | _,_ => none
def below (n : Option Nat) (k : Nat) := n.map (fun a => decide (a < k))

theorem positive_and (a b : Known) : andK a b = some true ↔ a = some true ∧ b = some true := by
  cases a with
  | none => cases b with | none => decide | some v => cases v <;> decide
  | some u =>
    cases b with
    | none => cases u <;> decide
    | some v => cases u <;> cases v <;> decide
theorem positive_or (a b : Known) : orK a b = some true ↔ a = some true ∨ b = some true := by
  cases a with
  | none => cases b with | none => decide | some v => cases v <;> decide
  | some u =>
    cases b with
    | none => cases u <;> decide
    | some v => cases u <;> cases v <;> decide

structure Episode where
  intercourse : Known
  unnaturalIntercourse : Known
  victimAge : Option Nat
  compelledPhysical : Known
  compelledConstructive : Known
  compelledByInjuryThreat : Known
  againstWill : Known

def contact (x : Episode) := orK x.intercourse x.unnaturalIntercourse
def means (x : Episode) := orK (orK x.compelledPhysical x.compelledConstructive) x.compelledByInjuryThreat
def ordinary (x : Episode) := andK (contact x) (andK (means x) x.againstWill)
def forceChild (x : Episode) := andK (ordinary x) (below x.victimAge 16)

-- §22(c). Each credential includes its statutory qualification.
inductive Role where
  | police | auxiliary | intermittent | special | partTime | reserve
  | publicHigherEducation15A5 | publicProsecutor | municipalOrPublicEMT
  | deputySheriff | corrections | court | probation | parole | youthServices | constable
  | campus (specialStateAuthority : Known)
  | other
def listed : Role → Known
  | .other => some false
  | .campus a => a
  | _ => some true
structure Official where
  actual : Role
  impersonates : Role
  custody : Known
  control : Known
  intercourseUnderC : Known
  claimedAgreement : Known
def cFacts (x : Official) := andK (orK (listed x.actual) (listed x.impersonates))
  (andK (orK x.custody x.control) x.intercourseUnderC)
def bViaEither (x : Episode) (y : Official) := orK (ordinary x) (cFacts y)

def compelled : Episode :=
  ⟨some true,some false,some 15,some true,some false,some false,some true⟩
def agreed := {compelled with againstWill := some false, compelledPhysical := some false}
def pretender : Official := ⟨.other,.constable,some false,some true,some true,some true⟩
def noOfficer := {pretender with impersonates := .other}

theorem child_implies_ordinary (x : Episode) (h : forceChild x = some true) : ordinary x = some true :=
  ((positive_and _ _).mp h).1
theorem child_below16 (x : Episode) (a : Nat) (h : forceChild x = some true)
    (ha : x.victimAge = some a) : a < 16 := by
  have e := ((positive_and _ _).mp h).2
  simpa [below,ha] using e
theorem real_boundary : forceChild {compelled with victimAge := some 16} = some false ∧
    ordinary {compelled with victimAge := some 16} = some true := by decide
theorem age_unresolved : forceChild {compelled with victimAge := none} = none := by decide
theorem age_alone : forceChild agreed = some false ∧
    forceChild {agreed with againstWill := some true} = some false := by decide
theorem constructive : forceChild {agreed with
    againstWill := some true
    compelledConstructive := some true} = some true := by decide
theorem threat_does_not_erase_will :
    ordinary {agreed with compelledByInjuryThreat := some true} = some false ∧
    ordinary {agreed with compelledByInjuryThreat := some true, againstWill := none} = none := by decide
theorem c_consent_irrelevant (x : Official) (e : Known) :
    cFacts {x with claimedAgreement := e} = cFacts x := by rfl
theorem c_imputation : ordinary agreed = some false ∧ bViaEither agreed pretender = some true := by decide
theorem role_alone :
    cFacts {pretender with control := some false} = some false := by decide
theorem campus_authority :
    cFacts {noOfficer with actual := .campus none} = none ∧
    cFacts {noOfficer with actual := .campus (some false)} = some false ∧
    cFacts {noOfficer with actual := .campus (some true)} = some true := by decide
theorem public_emt : cFacts {noOfficer with actual := .municipalOrPublicEMT} = some true := by decide

end MA265C

#print axioms MA265C.positive_and
#print axioms MA265C.positive_or
#print axioms MA265C.child_implies_ordinary
#print axioms MA265C.child_below16
#print axioms MA265C.real_boundary
#print axioms MA265C.age_unresolved
#print axioms MA265C.age_alone
#print axioms MA265C.constructive
#print axioms MA265C.threat_does_not_erase_will
#print axioms MA265C.c_consent_irrelevant
#print axioms MA265C.c_imputation
#print axioms MA265C.role_alone
#print axioms MA265C.campus_authority
#print axioms MA265C.public_emt
