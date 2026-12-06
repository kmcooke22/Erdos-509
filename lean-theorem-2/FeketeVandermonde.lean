import FeketeRootPolynomial
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Data.Fintype.Perm

namespace Lemniscate22
open Set Finset Complex Polynomial
open scoped Polynomial

/-- The ordered-pair distance product is exactly the squared modulus
of the Vandermonde determinant. -/
theorem feketeTotal_eq_norm_vandermonde_sq {n : ℕ} (a : Fin n → ℂ) :
    feketeTotal a = ‖(Matrix.vandermonde a).det‖ ^ 2 := by
  classical
  have H i : (univ : Finset (Fin n)).erase i = Finset.Ioi i ∪ Finset.Iio i := by
    apply Finset.ext
    intro j
    constructor
    · intro hj
      rcases lt_or_gt_of_ne (Finset.mem_erase.mp hj).1 with h|h
      · exact Finset.mem_union.mpr (Or.inr (Finset.mem_Iio.mpr h))
      · exact Finset.mem_union.mpr (Or.inl (Finset.mem_Ioi.mpr h))
    · intro hj
      refine Finset.mem_erase.mpr ⟨?_, Finset.mem_univ _⟩
      rcases Finset.mem_union.mp hj with h|h
      · exact (Finset.mem_Ioi.mp h).ne.symm
      · exact (Finset.mem_Iio.mp h).ne
  have HD (i : Fin n) : Disjoint (Finset.Ioi i) (Finset.Iio i) := by
    apply Finset.disjoint_left.mpr
    intro j hj hj'
    exact (Finset.mem_Ioi.mp hj).asymm (Finset.mem_Iio.mp hj')
  have HS : (∏ i : Fin n, ∏ j ∈ Finset.Iio i, ‖a i-a j‖) =
      ∏ j : Fin n, ∏ i ∈ Finset.Ioi j, ‖a i-a j‖ := by
    apply Finset.prod_comm'
    intro i j
    simp
  have HR (i : Fin n) : feketeRow a i =
      (∏ j ∈ Finset.Ioi i, ‖a i-a j‖) * (∏ j ∈ Finset.Iio i, ‖a i-a j‖) := by
    unfold feketeRow
    rw [H i, Finset.prod_union (HD i)]
  unfold feketeTotal
  simp_rw [HR]
  rw [Finset.prod_mul_distrib, HS, Matrix.det_vandermonde]
  simp_rw [norm_prod]
  rw [pow_two]
  congr 1
  apply Finset.prod_congr rfl
  intro i _
  exact Finset.prod_congr rfl (fun j _ => norm_sub_rev _ _)

/-- Every row-independent column norm bound controls the determinant
via the Leibniz expansion. -/
theorem norm_det_le_factorial_mul_column_bounds {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ)
    (B : Fin n → ℝ) (hB : ∀ i j, ‖A i j‖ ≤ B j) :
    ‖A.det‖ ≤ (n.factorial : ℝ) * ∏ j, B j := by
  classical
  rw [Matrix.det_apply]
  calc
    _ ≤ ∑ σ : Equiv.Perm (Fin n), ‖Equiv.Perm.sign σ • ∏ i, A (σ i) i‖ := norm_sum_le _ _
    _ ≤ ∑ _ : Equiv.Perm (Fin n), ∏ j, B j := by
      apply Finset.sum_le_sum
      intro σ _
      have HS : ‖(↑(Equiv.Perm.sign σ) : ℂ)‖ = 1 := by
        rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h|h <;> simp [h]
      rw [Units.smul_def, zsmul_eq_mul, norm_mul, HS, one_mul, norm_prod]
      exact Finset.prod_le_prod (fun _ _ => norm_nonneg _) (fun j _ => hB (σ j) j)
    _ = _ := by simp [Fintype.card_perm]

end Lemniscate22
#print axioms Lemniscate22.feketeTotal_eq_norm_vandermonde_sq
#print axioms Lemniscate22.norm_det_le_factorial_mul_column_bounds
