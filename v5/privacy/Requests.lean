import Records
namespace MA.Privacy

inductive Role where
  | victim | victimsLawyer | authorizedByVictim | prosecutor
  | advocate258B | domesticCounsel20K | assaultCounsel20J
  | officer | districtAttorney | assistantDA | bail276s57 | stranger
  deriving BEq, DecidableEq, Repr
inductive Channel where
  | written | phone | fax | email | other
  deriving BEq, DecidableEq, Repr
inductive Result where
  | outside | confidential | mustAllowReport | mayShareCommunication
  deriving BEq, DecidableEq, Repr
inductive Reading where
  | onlySecond | bothGroups
  deriving DecidableEq, BEq

def first : List Role := [.victim,.victimsLawyer,.authorizedByVictim,.prosecutor]
def second : List Role := [.advocate258B,.domesticCounsel20K,.assaultCounsel20J]
def third : List Role := [.officer,.districtAttorney,.assistantDA,.bail276s57]

-- A request can assert several capacities. Separate writing determination for email/fax.
structure Request where
  roles : List Role
  channel : Channel
  writtenAsMatterOfLaw : Bool
  reasonableTime : Bool
  dutyNecessary : Bool

def writing (q : Request) := q.channel == .written ||
  ((q.channel == .fax || q.channel == .email) && q.writtenAsMatterOfLaw)
def direct (q : Request) := q.channel != .other && q.roles.any third.contains
def recognized (q : Request) := q.roles.any (fun r =>
  first.contains r || second.contains r || third.contains r)
def eligible (v : Reading) (q : Request) :=
  q.reasonableTime && (direct q || (writing q &&
  ((q.roles.any first.contains && (v == .onlySecond || q.dutyNecessary)) ||
    (q.roles.any second.contains && q.dutyNecessary))))

def respond (v : Reading) (r : Item) (q : Request) : Result :=
  if report97D r then if eligible v q then .mustAllowReport else .confidential
  else if communication97D r then
    if recognized q && q.dutyNecessary then .mayShareCommunication else .confidential
  else .outside

def q1 : Request := ⟨[.prosecutor],.written,false,true,false⟩
def msg := {sample with medium := .officerVictimCommunication}

theorem scopeDivergence : respond .onlySecond sample q1 = .mustAllowReport ∧
    respond .bothGroups sample q1 = .confidential := by decide
theorem scopeOrder (q : Request) : eligible .bothGroups q = true →
    eligible .onlySecond q = true := by
  have eq : (Reading.onlySecond == Reading.onlySecond) = true := rfl
  simp only [eligible, eq, Bool.and_eq_true, Bool.or_eq_true]
  grind
theorem scopeAgreeWhenNecessary (q : Request) (h : q.dutyNecessary = true) :
    eligible .bothGroups q = eligible .onlySecond q := by simp [eligible,h]
theorem distinctCapacity :
    let phone := {q1 with channel := .phone}
    respond .onlySecond sample phone = .confidential ∧
    respond .bothGroups sample {phone with roles := [.prosecutor,.assistantDA]} =
      .mustAllowReport := by decide
theorem writingFork :
    let email := {q1 with roles := [.victimsLawyer], channel := .email}
    respond .onlySecond sample email = .confidential ∧
    respond .onlySecond sample {email with writtenAsMatterOfLaw := true} =
      .mustAllowReport := by decide
theorem dutyEvenForOfficer :
    let o := {q1 with roles := [.officer], channel := .fax}
    respond .bothGroups sample o = .mustAllowReport ∧
    respond .bothGroups msg o = .confidential ∧
    respond .bothGroups msg {o with dutyNecessary := true} = .mayShareCommunication := by decide
theorem timeOnlyReport (v : Reading) (q : Request) :
    respond v sample {q with reasonableTime := false} = .confidential ∧
    respond v msg {q with reasonableTime := false} = respond v msg q := by
  exact ⟨rfl,rfl⟩
theorem noCommunicationMandate (v : Reading) (q : Request) :
    respond v msg q ≠ .mustAllowReport := by
  change (if recognized q && q.dutyNecessary then Result.mayShareCommunication
          else Result.confidential) ≠ .mustAllowReport
  split <;> decide
theorem counselorLimits :
    let q := {q1 with roles := [.assaultCounsel20J]}
    respond .onlySecond sample q = .confidential ∧
    respond .onlySecond sample {q with dutyNecessary := true} = .mustAllowReport := by decide
theorem noPublicRight : bars sample = true ∧
    respond .onlySecond sample {q1 with roles := [.victim]} = .mustAllowReport ∧
    respond .onlySecond sample {q1 with roles := [.stranger]} = .confidential := by decide

#print axioms MA.Privacy.scopeDivergence
#print axioms MA.Privacy.scopeOrder
#print axioms MA.Privacy.scopeAgreeWhenNecessary
#print axioms MA.Privacy.distinctCapacity
#print axioms MA.Privacy.writingFork
#print axioms MA.Privacy.dutyEvenForOfficer
#print axioms MA.Privacy.timeOnlyReport
#print axioms MA.Privacy.noCommunicationMandate
#print axioms MA.Privacy.counselorLimits
#print axioms MA.Privacy.noPublicRight
end MA.Privacy
