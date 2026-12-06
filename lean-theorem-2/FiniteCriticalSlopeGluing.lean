import FiniteCriticalClockGluing
namespace Lemniscate22
open Set

theorem le_on_open_interval_extends {f : ℝ → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a<b) (hm : MonotoneOn f (Ioo a b)) : f a ≤ f b := by
  have H (y : ℝ) (hy : y ∈ Ioo a b) : f a ≤ f y := by
    let S := {x : ℝ | f x ≤ f y}
    have hS : IsClosed S := isClosed_le hf continuous_const
    have hsub : Ioo a y ⊆ S := fun x hx => hm ⟨hx.1,hx.2.trans hy.2⟩ hy hx.2.le
    have ha : a ∈ closure (Ioo a y) := by
      rw [closure_Ioo hy.1.ne]
      exact left_mem_Icc.mpr hy.1.le
    exact closure_minimal hsub hS ha
  let S := {y : ℝ | f a ≤ f y}
  have hS : IsClosed S := isClosed_le continuous_const hf
  have hsub : Ioo a b ⊆ S := fun y hy => H y hy
  have hb : b ∈ closure (Ioo a b) := by
    rw [closure_Ioo hab.ne]
    exact right_mem_Icc.mpr hab.le
  exact closure_minimal hsub hS hb

/-- A continuous cumulative quantity with the required monotonicity on
each component off finitely many levels retains it across the levels. -/
theorem le_of_monotone_off_finite_intervals (E : Finset ℝ) {f : ℝ → ℝ}
    (hf : Continuous f) {a b : ℝ} (hab : a≤b)
    (h : ∀ u v, a≤u → u<v → v≤b → (∀ x ∈ Ioo u v, x∉E) → f u≤f v) :
    f a≤f b := by
  classical
  induction E using Finset.induction_on generalizing a b with
  | empty =>
    rcases hab.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact h a b le_rfl hlt le_rfl (by simp)
  | insert t E hn ih =>
    by_cases ht : t∈Ioo a b
    · have h1 : f a≤f t := by
        apply ih ht.1.le
        intro u v hu huv hv hfree
        exact h u v hu huv (hv.trans ht.2.le) (fun x hx => by
          simp [hfree x hx,(hx.2.trans_le hv).ne])
      have h2 : f t≤f b := by
        apply ih ht.2.le
        intro u v hu huv hv hfree
        exact h u v (ht.1.le.trans hu) huv hv (fun x hx => by
          simp [hfree x hx,(hu.trans_lt hx.1).ne'])
      exact h1.trans h2
    · apply ih hab
      intro u v hu huv hv hfree
      exact h u v hu huv hv (fun x hx => by
        have hxt : x≠t := fun H => ht (H ▸ ⟨hu.trans_lt hx.1,hx.2.trans_le hv⟩)
        simp [hxt,hfree x hx])

end Lemniscate22
#print axioms Lemniscate22.le_of_monotone_off_finite_intervals
