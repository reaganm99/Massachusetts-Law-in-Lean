import Penalties
namespace MA.Testimony

-- Variation on pleading the attempt, not on proving it.
inductive Theory where | generic | senior | martinez deriving BEq
def survivesActObjection (t : Theory) (elementsAndNotice distinctOvertActAlleged : Bool) :=
  elementsAndNotice && (distinctOvertActAlleged || t != .generic)

-- Two mutually exclusive yes/no answers to a single unchanging proposition.
structure Answer where
  propositionId : Nat
  timeReferredTo : Nat
  yes : Bool
  metadata : Declaration

def incompatible (a b : Answer) :=
  a.propositionId == b.propositionId && a.timeReferredTo == b.timeReferredTo && a.yes != b.yes
def asSeries (a b : Answer) (judicial violentLink : Bool) : Series :=
  ⟨[a.metadata,b.metadata],judicial,violentLink,incompatible a b⟩
def one : Answer := ⟨1,0,true,statement⟩
def two : Answer := ⟨1,0,false,statement⟩

def prosecutorMayOmit (a b : Answer) (v : Violent) (residual : Bool) :=
  omissionPermitted (asSeries a b true (violent121 residual v))

def exposure1 (o : Oath) (capitalTrial : Option Bool) (p : Sentence) : Option Bool :=
  if perjury1 o then capitalTrial.map (fun x => perjuryPenalty x p) else some false

def ordinaryWitness := {event with target := {recipient with witnessOrPotential := true}}
def criminalEvidence := {evidence with proceeding := {tribunal with criminalStatute := true}}

def positive : List (Nat × Bool × Sentence) :=
  [(1855,perjury1 sworn,⟨.life,0,0⟩),
   (1856,perjury1 sworn,⟨.state,240,0⟩),
   (1857,perjury1A report,⟨.jail,30,1000⟩),
   (1858,suborn2 true (perjury1 sworn),⟨.state,240,0⟩),
   (1859,suborn2 true (perjury1 sworn),⟨.life,0,0⟩),
   (1860,attempt3 true true,⟨.jail,12,0⟩),
   (1861,agency6 filing,⟨.unspecified,12,1000⟩),
   (1862,public6A employee,⟨.unspecified,12,1000⟩),
   (1863,process6B true true true false true,⟨.unspecified,12,0⟩),
   (1864,office8B post,⟨.house,2,50⟩),
   (1865,juror13 true true true true true,⟨.jail,12,1000⟩),
   (1866,picket13A true true false true false,⟨.unspecified,12,5000⟩),
   (1867,intimidation13B ordinaryWitness,⟨.state,120,1000⟩),
   (1868,disruption13C true true true false,⟨.house,12,1000⟩),
   (1869,distribution13D disclosure,⟨.house,30,5000⟩),
   (1870,tampering13E true evidence && !evidence.proceeding.criminalStatute,⟨.state,60,10000⟩),
   (1871,tampering13E true criminalEvidence && criminalEvidence.proceeding.criminalStatute,⟨.state,120,25000⟩),
   (1872,accepts14 true true false true true,⟨.state,60,0⟩),
   (1873,witness14B witness,⟨.unspecified,1,200⟩)]

theorem pleadingNotProof :
    survivesActObjection .generic true false = false ∧
    survivesActObjection .martinez true false = true ∧
    survivesActObjection .senior true false = true ∧
    survivesActObjection .martinez false true = false ∧
    tampering13E true {evidence with sufficientOvertAct := false} = false := by decide
theorem necessarilyFalse (a b : Answer) (truth : Bool) (h : incompatible a b = true) :
    a.yes ≠ truth ∨ b.yes ≠ truth := by
  simp [incompatible] at h
  grind
theorem wrongTimeOrSubject :
    prosecutorMayOmit one two violent false = true ∧
    prosecutorMayOmit one {two with timeReferredTo := 1} violent false = false ∧
    prosecutorMayOmit one {two with propositionId := 2} violent false = false := by decide
theorem residualAloneChangesResult :
    let v := {violent with forceOrDeadlyWeaponElement := false,seriousRiskOnly := true}
    prosecutorMayOmit one two v false = false ∧ prosecutorMayOmit one two v true = true := by decide
theorem unresolvedCapital :
    exposure1 sworn none ⟨.life,0,0⟩ = none ∧
    exposure1 sworn (some false) ⟨.life,0,0⟩ = some false ∧
    exposure1 sworn (some true) ⟨.life,0,0⟩ = some true := by decide
theorem allRows : positive.map Prod.fst = (List.range 19).map (1855 + ·) := by decide
theorem allSampled : positive.all (fun (n,a,s) => a && rowPenalty n s) = true := by decide
theorem moreThanCap : positive.all (fun (n,_,s) =>
    !rowPenalty n {s with months := s.months+1}) = true := by decide

#print axioms MA.Testimony.pleadingNotProof
#print axioms MA.Testimony.necessarilyFalse
#print axioms MA.Testimony.wrongTimeOrSubject
#print axioms MA.Testimony.residualAloneChangesResult
#print axioms MA.Testimony.unresolvedCapital
#print axioms MA.Testimony.allRows
#print axioms MA.Testimony.allSampled
#print axioms MA.Testimony.moreThanCap
end MA.Testimony
