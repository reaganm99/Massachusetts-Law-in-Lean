import Cards
namespace MACards
theorem trichotomyT (a : T) : a = none ∨ a = yes ∨ a = no := by
 cases a with
 | none => exact .inl rfl
 | some b => cases b <;> simp [yes,no]
theorem bothIff (a b : T) : both a b = yes ↔ a = yes ∧ b = yes := by
 rcases trichotomyT a with rfl|rfl|rfl <;> rcases trichotomyT b with rfl|rfl|rfl <;> decide
theorem eitherIff (a b : T) : either a b = yes ↔ a = yes ∨ b = yes := by
 rcases trichotomyT a with rfl|rfl|rfl <;> rcases trichotomyT b with rfl|rfl|rfl <;> decide
theorem allIff (xs : List T) : allOf xs = yes ↔ ∀ v ∈ xs, v = yes := by
 induction xs with
 | nil => simp [allOf]
 | cons v vs ih =>
   change both v (allOf vs) = yes ↔ _
   simp [bothIff,ih]
theorem oneIff (xs : List T) : oneOf xs = yes ↔ yes ∈ xs := by
 induction xs with
 | nil => simp [oneOf,yes,no]
 | cons v vs ih =>
   change either v (oneOf vs) = yes ↔ _
   rw [eitherIff,ih,List.mem_cons,eq_comm (a := v)]
theorem intentRequired (x : Case) (t : Transfer) (k : Clause) (h : test x t k = yes) :
    x.fact .fraud = yes := by
 cases k <;> simp only [test,bReceipt,cReceipt,qualifyingReceipt,allOf,List.foldr,bothIff] at h <;> first | exact h.1 | exact h.1.1
theorem noBWithoutIntent (x : Case) (t : Transfer) (h : appliesB x t = yes) :
    x.fact .fraud = yes := by
 obtain ⟨k,_,hk⟩ := List.mem_map.mp ((oneIff _).mp h)
 exact intentRequired x t k hk
theorem noCWithoutIntent (x : Case) (t : Transfer) (h : appliesC x t = yes) :
    x.fact .fraud = yes := by
 obtain ⟨k,_,hk⟩ := List.mem_map.mp ((oneIff _).mp h)
 exact intentRequired x t k hk
theorem overlap (x : Case) (t : Transfer) (h : test x t .ch = yes) :
    test x t .bj = yes := by
 have hf := (bothIff _ _).mp h
 exact (bothIff _ _).mpr ⟨hf.1,(eitherIff _ _).mpr (.inl hf.2)⟩
theorem lowHighDisjoint (v : Option Nat) : ¬ (low v = yes ∧ high v = yes) := by
 cases v with
 | none => decide
 | some v => simp [low,high,yes]
theorem originLow (u : Case) (h : either (origin u).f (origin u).g = yes) : low (mgs u) = yes := by
 simp only [origin,test,eitherIff,bothIff,allOf,List.foldr] at h
 rcases h with h|h
 · exact h.2.2.2.2.1
 · exact h.2.2.1
theorem manualImpossibleSameScope (x u : Case) (t : Transfer)
    (link : t.upstream = origin u) (same : t.value = mgs u) : formC x t ≠ yes := by
 intro h
 have pair := (bothIff _ _).mp h
 have fg : fromFG t = yes := ((bothIff _ _).mp pair.1).2
 unfold fromFG at fg
 rw [link] at fg
 have hhi := pair.2
 rw [same] at hhi
 exact lowHighDisjoint _ ⟨originLow u fg,hhi⟩
theorem manualConditionsExclusive (x : Case) (t : Transfer) :
    ¬ (formB x t = yes ∧ formC x t = yes) := by
 intro h
 exact lowHighDisjoint t.value ⟨((bothIff _ _).mp h.1).2,((bothIff _ _).mp h.2).2⟩
theorem threshold (n : Nat) : low (some n) = yes ↔ n ≤ 120000 := by simp [low,yes]
theorem strictHigh (n : Nat) : high (some n) = yes ↔ 120000 < n := by simp [high,yes]
theorem noUnapprovedSum (xs : List (Option Nat)) : total none xs = none := by simp [total,yes]
theorem minDate (day : Nat) : elapsed (some day) (some day) = no := by simp [elapsed,no]
theorem dateNext (day : Nat) : elapsed (some day) (some (day+1)) = yes := by simp [elapsed,yes]
theorem noAutomaticArrest (v : T) : arrestPermission v no yes ≠ yes := by
 rcases trichotomyT v with rfl|rfl|rfl <;> decide
theorem upperFineB (n : Nat) (p : Option CourtTerm) (h : within .b (some n) p = true) :
    n ≤ 250000 := by simp [within,limits] at h; exact h.1.2
theorem upperFineC (n : Nat) (p : Option CourtTerm) (h : within .c (some n) p = true) :
    n ≤ 1000000 := by simp [within,limits] at h; exact h.1.2
theorem noStateB (n : Nat) (p : Option Nat) : within .b p (some (.state n)) = false := by simp [within,limits]
end MACards
#print axioms MACards.trichotomyT
#print axioms MACards.bothIff
#print axioms MACards.eitherIff
#print axioms MACards.allIff
#print axioms MACards.oneIff
#print axioms MACards.intentRequired
#print axioms MACards.noBWithoutIntent
#print axioms MACards.noCWithoutIntent
#print axioms MACards.overlap
#print axioms MACards.lowHighDisjoint
#print axioms MACards.originLow
#print axioms MACards.manualImpossibleSameScope
#print axioms MACards.manualConditionsExclusive
#print axioms MACards.threshold
#print axioms MACards.strictHigh
#print axioms MACards.noUnapprovedSum
#print axioms MACards.minDate
#print axioms MACards.dateNext
#print axioms MACards.noAutomaticArrest
#print axioms MACards.upperFineB
#print axioms MACards.upperFineC
#print axioms MACards.noStateB
