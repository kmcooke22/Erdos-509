import ExteriorBalancedKernel
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

namespace Lemniscate22
open scoped BigOperators ComplexConjugate

/-- The logarithmic kernel equals the exact series of squared moments.
The radius equals `q`, and the zeroth moment is absent by balance. -/
theorem exterior_balanced_energy {ι : Type*} [Fintype ι]
    (a z : ι → ℂ) {q : ℝ} (hq : 0 ≤ q) (hQ : q < 1)
    (hz : ∀ i, ‖z i‖ = 1) (hb : ∑ i, a i = 0) (hm : ∑ i, ‖a i‖ ≤ 1) :
    ∃ B ≤ Real.artanh q, HasSum (fun n : ℕ =>
      q^(n+1) * ‖∑ i, a i * z i^(n+1)‖^2 / (n+1:ℕ)) B := by
  classical
  let v (i j : ι) : ℂ := (q : ℂ) * z i * conj (z j)
  have hv (i j : ι) : ‖v i j‖ = q := by
    simp [v,hz,abs_of_nonneg hq]
  let F (i j : ι) (n : ℕ) : ℂ := (a i * conj (a j)) * (v i j^(n+1) / (n+1:ℕ))
  let L (i j : ι) : ℂ := a i * conj (a j) * (-Complex.log (1-v i j))
  have hF (i j : ι) : HasSum (F i j) (L i j) := by
    have T := (Complex.hasSum_taylorSeries_neg_log' (z := v i j)
      (lt_of_eq_of_lt (hv i j) hQ)).mul_left (a i * conj (a j))
    simpa only [F,L,Nat.cast_add,Nat.cast_one] using T
  have hS : HasSum (fun n => ∑ i, ∑ j, F i j n) (∑ i, ∑ j, L i j) :=
    hasSum_sum fun i _ => hasSum_sum fun j _ => hF i j
  have hW (i j : ι) : ‖(1 - v i j) - 1‖ = q := by
    rw [show 1-v i j-1 = - v i j by ring, norm_neg,hv]
  have hZ : ‖∑ i, ∑ j, L i j‖ ≤ Real.artanh q :=
    exterior_balanced_kernel a (fun i j => 1-v i j) hq hQ hW hb hm
  refine ⟨(∑ i, ∑ j, L i j).re, (Complex.re_le_norm _).trans hZ, ?_⟩
  have hEq (n : ℕ) : ∑ i, ∑ j, F i j n =
      (((q^(n+1) * ‖∑ i, a i * z i^(n+1)‖^2 / (n+1:ℕ)) : ℝ) : ℂ) := by
    rw [← Complex.normSq_eq_norm_sq]
    push_cast
    rw [← Complex.mul_conj]
    simp_rw [map_sum, map_mul, map_pow, Finset.sum_mul_sum, Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
    dsimp [F,v]
    simp only [mul_pow,Nat.cast_add,Nat.cast_one]
    ring
  simpa only [hEq,Complex.ofReal_re] using Complex.hasSum_re hS

end Lemniscate22
#print axioms Lemniscate22.exterior_balanced_energy
