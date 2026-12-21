import Homicide
namespace MA.Life
open MA.Homicide
-- Minimum years to eligibility. The life sentence remains life. Use valid YYYYMMDD inputs.
inductive Result where
 | unresolved | barred | range (lower upper : Nat)
 deriving DecidableEq, Repr
def modern (v : Verdict) : Result :=
 if v.atrocity then .range 30 30 else if v.premed then .range 25 30 else .range 20 30
def emerging (date : Nat) (v : Verdict) : Result :=
 if date < 20120802 then .range 15 15
 else if date < 20140725 then .range 15 25 else modern v
structure Facts where
 ageAtOffense : Nat
 date : Nat
 bridgewaterHospital : Bool
 separateLifeEpisodes : Bool
 differentTimes : Bool
 secondAfterFirstConviction : Bool
def excluded (f : Facts) := f.bridgewaterHospital ||
 (f.separateLifeEpisodes && f.differentTimes && f.secondAfterFirstConviction)
-- Isolate the first-degree age screen under the printed provisions from
-- the application of Mattis. Historical juvenile cases are not reconstructed.
def firstScreen (applyMattis : Bool) (f : Facts) (v : Verdict) : Result :=
 if excluded f || !first v || f.ageAtOffense < 14 then .unresolved
 else if f.ageAtOffense < 18 then
  if f.date < 20140725 then .unresolved else modern v
 else if applyMattis && f.ageAtOffense < 21 then emerging f.date v
 else .barred
def assess (packet : Option (Facts × Verdict)) (secondEstablished : Bool) : Result :=
 match packet with
 | none => .unresolved
 | some (f,v) =>
   if excluded f || f.ageAtOffense < 14 then .unresolved
   else if first v then firstScreen true f v
   else if secondEstablished && f.date >= 20140725 then .range 15 25 else .unresolved
def sample (age date : Nat) : Facts := ⟨age,date,false,false,false,false⟩
def ordinary : Verdict := ⟨false,false,true⟩
def planned : Verdict := ⟨true,false,false⟩
def atrocity : Verdict := ⟨false,true,false⟩
theorem exactAgeBand (a d : Nat) :
 firstScreen false (sample a d) ordinary ≠ firstScreen true (sample a d) ordinary
 ↔ 18 ≤ a ∧ a < 21 := by
 simp [firstScreen,excluded,sample,first,ordinary,emerging,modern]
 by_cases h : a < 14
 · simp [h]; omega
 by_cases j : a < 18
 · simp [h,j]; omega
 by_cases k : a < 21
 · have l : 18 ≤ a := by omega
   simp [h,j,k,l]
   split
   · simp
   split <;> simp
 · simp [h,j,k]
theorem conflictNotRelease (a d : Nat) (h : 18 ≤ a) (u : a < 21)
 (v : Verdict) (hv : first v = true) :
 firstScreen false (sample a d) v = .barred ∧
 firstScreen true (sample a d) v = emerging d v := by
 have b : ¬a < 14 := by omega
 have c : ¬a < 18 := by omega
 simp [firstScreen,sample,excluded,hv,b,c,u]
theorem exactMin (d : Nat) (h : 20140725 ≤ d) (v : Verdict)
 (hc : v.atrocity = true) : emerging d v = .range 30 30 := by
 have h1 : ¬ d < 20120802 := by omega
 have h2 : ¬ d < 20140725 := by omega
 simp [emerging,modern,hc,h1,h2]
theorem history :
 emerging 20120801 planned = .range 15 15 ∧
 emerging 20120802 planned = .range 15 25 ∧
 emerging 20140724 planned = .range 15 25 ∧
 emerging 20140725 planned = .range 25 30 := by decide
theorem allThree : modern yes = .range 30 30 ∧ modern ordinary = .range 20 30 ∧
 modern planned = .range 25 30 := by decide
theorem exactlyFourteen :
 firstScreen true (sample 13 20190701) ordinary = .unresolved ∧
 firstScreen true (sample 14 20190701) ordinary = .range 20 30 := by decide
theorem transition :
 firstScreen true (sample 17 20201201) planned = .range 25 30 ∧
 firstScreen true (sample 18 20201201) planned = .range 25 30 ∧
 firstScreen true (sample 20 20201201) planned = .range 25 30 ∧
 firstScreen true (sample 21 20201201) planned = .barred := by decide
theorem multipleLife : excluded ⟨27,20200101,false,true,true,false⟩ = false ∧
 assess (some (⟨27,20200101,false,true,true,true⟩,planned)) false = .unresolved := by decide
theorem noSilentFallback : assess none true = .unresolved ∧
 assess (some (sample 23 20200101,⟨false,false,false⟩)) true = .range 15 25 ∧
 assess (some (sample 23 20200101,⟨false,false,false⟩)) false = .unresolved := by decide
theorem linked : assess (some (sample 19 20201101,routes base attempt yes)) false =
 .range 30 30 := by decide
-- For one ordinary, finite, non-enhanced state sentence only.
def ordinaryTerms (houseAlternative : Bool) (cap lower upper : Nat) :=
  decide (0 < lower ∧ lower < upper ∧ upper ≤ cap ∧
    (houseAlternative = true → 12 ≤ lower))
theorem oneYear (cap l u : Nat) (hl : 0 < l) (hu : l < u) (hc : u ≤ cap) :
 ordinaryTerms true cap l u ≠ ordinaryTerms false cap l u ↔ l < 12 := by
 simp [ordinaryTerms,hl,hu,hc]
theorem twoExamples : ordinaryTerms true 60 11 60 = false ∧
 ordinaryTerms false 60 11 60 = true ∧ ordinaryTerms true 60 12 60 = true ∧
 ordinaryTerms true 60 13 61 = false := by decide

#print axioms MA.Life.exactAgeBand
#print axioms MA.Life.conflictNotRelease
#print axioms MA.Life.exactMin
#print axioms MA.Life.history
#print axioms MA.Life.allThree
#print axioms MA.Life.exactlyFourteen
#print axioms MA.Life.transition
#print axioms MA.Life.multipleLife
#print axioms MA.Life.noSilentFallback
#print axioms MA.Life.linked
#print axioms MA.Life.oneYear
#print axioms MA.Life.twoExamples
end MA.Life
