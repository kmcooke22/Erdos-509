import ExteriorLogDiskKernel

namespace Lemniscate22
open scoped BigOperators ComplexConjugate

/-- Centering the logarithmic kernel costs nothing for a balanced system
of weighted contact normals. Its pairwise quadratic form is at most
`artanh q`, independently of the number and placement of contacts. -/
theorem exterior_balanced_kernel {ι : Type*} [Fintype ι]
    (a : ι → ℂ) (w : ι → ι → ℂ) {q : ℝ}
    (hq : 0 ≤ q) (hQ : q < 1)
    (hW : ∀ i j, ‖w i j - 1‖ = q)
    (hb : ∑ i, a i = 0) (hm : ∑ i, ‖a i‖ ≤ 1) :
    ‖∑ i, ∑ j, a i * conj (a j) * (-Complex.log (w i j))‖ ≤ Real.artanh q := by
  classical
  let c : ℂ := ((Real.log (1-q^2)/2 : ℝ) : ℂ)
  have hc : ∑ i, ∑ j, a i * conj (a j) * c = 0 := by
    simp_rw [mul_assoc, ← Finset.mul_sum]
    rw [← Finset.sum_mul, hb, zero_mul]
  have he :
      ∑ i, ∑ j, a i * conj (a j) * (-Complex.log (w i j) + c) =
        ∑ i, ∑ j, a i * conj (a j) * (-Complex.log (w i j)) := by
    simp_rw [mul_add, Finset.sum_add_distrib]
    rw [hc,add_zero]
  rw [← he]
  let A := Real.artanh q
  have hA : 0 ≤ A := Real.artanh_nonneg hq
  have h (i j : ι) :
      ‖a i * conj (a j) * (-Complex.log (w i j) + c)‖ ≤ ‖a i‖ * ‖a j‖ * A := by
    rw [norm_mul,norm_mul,Complex.norm_conj,neg_add_eq_sub,← norm_neg (c-Complex.log (w i j)),
      neg_sub]
    exact mul_le_mul_of_nonneg_left
      (exterior_log_disk_kernel hq hQ (hW i j)) (mul_nonneg (norm_nonneg _) (norm_nonneg _))
  calc
    _ ≤ ∑ i, ∑ j, ‖a i * conj (a j) * (-Complex.log (w i j) + c)‖ :=
      (norm_sum_le _ _).trans <| Finset.sum_le_sum fun i _ => norm_sum_le _ _
    _ ≤ ∑ i, ∑ j, ‖a i‖ * ‖a j‖ * A :=
      Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => h i j
    _ = (∑ i, ‖a i‖)^2 * A := by
      simp_rw [← Finset.sum_mul, ← Finset.mul_sum]
      rw [← Finset.sum_mul]
      ring
    _ ≤ A := by
      have hm' : (∑ i, ‖a i‖)^2 ≤ 1^2 :=
        (sq_le_sq₀ (Finset.sum_nonneg fun i _ => norm_nonneg (a i)) zero_le_one).mpr hm
      simpa using mul_le_mul_of_nonneg_right hm' hA

end Lemniscate22
#print axioms Lemniscate22.exterior_balanced_kernel
