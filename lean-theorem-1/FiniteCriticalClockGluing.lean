import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace Lemniscate22
open Set
noncomputable section

/-- A continuous clock with nonnegative derivative between finitely
many critical heights cannot lose time across those heights. -/
theorem clock_le_of_nonneg_deriv_off_finite (E : Finset ℝ) {f : ℝ→ℝ}
    {a b : ℝ} (hab : a≤b) (hc : ContinuousOn f (Icc a b))
    (hd : ∀ x ∈ Ioo a b, x ∉ E → HasDerivAt f (deriv f x) x ∧ 0≤deriv f x) :
    f a ≤ f b := by
  classical
  induction E using Finset.induction_on generalizing a b with
  | empty =>
    have H : MonotoneOn f (Icc a b) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc a b) hc
      · rw [interior_Icc]
        intro x hx
        exact (hd x hx (by simp)).1.differentiableAt.differentiableWithinAt
      · rw [interior_Icc]
        intro x hx
        exact (hd x hx (by simp)).2
    exact H ⟨le_rfl,hab⟩ ⟨hab,le_rfl⟩ hab
  | insert t E _ ih =>
    by_cases ht : t ∈ Ioo a b
    · have h₁ : f a ≤ f t := by
        apply ih ht.1.le (hc.mono (Icc_subset_Icc_right ht.2.le))
        intro x hx hE
        exact hd x ⟨hx.1,hx.2.trans ht.2⟩ (by simp [hx.2.ne,hE])
      have h₂ : f t ≤ f b := by
        apply ih ht.2.le (hc.mono (Icc_subset_Icc_left ht.1.le))
        intro x hx hE
        exact hd x ⟨ht.1.trans hx.1,hx.2⟩ (by simp [hx.1.ne',hE])
      exact h₁.trans h₂
    · apply ih hab hc
      intro x hx hE
      have hne : x≠t := fun h => ht (h ▸ hx)
      exact hd x hx (by simp [hne,hE])

end
end Lemniscate22
#print axioms Lemniscate22.clock_le_of_nonneg_deriv_off_finite
