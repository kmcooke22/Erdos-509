import FeketeVandermonde
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Algebra.BigOperators.Intervals

namespace Lemniscate22
open Set Finset Complex Polynomial Filter
open scoped Polynomial Topology

private theorem eventually_linear_lt_pow {r : ℝ} (hr : 1 < r) (C : ℝ) :
    ∀ᶠ k : ℕ in atTop, ((2*k+1 : ℕ) : ℝ)*C < r^k :=
  by
    have T := tendsto_pow_const_div_const_pow_of_one_lt 1 hr
    simp only [pow_one] at T
    have HT : Tendsto (fun k : ℕ => (3*C)*(k/r^k)) atTop (𝓝 0) := by
      simpa using tendsto_const_nhds.mul T
    have HA := HT.eventually (gt_mem_nhds (show (0:ℝ)<1 by norm_num))
    filter_upwards [HA, eventually_ge_atTop (1:ℕ)] with k hk hk₁
    have hb : 0 < r^k := pow_pos (by linarith) _
    have H : (3*C)*(k:ℝ) < r^k := by
      have hk' : (3*C)*((k:ℝ)/r^k) < 1 := hk
      rw [← mul_div_assoc, div_lt_iff₀ hb, one_mul] at hk'
      exact hk'
    have hK : (1:ℝ) ≤ (k:ℝ) := by exact_mod_cast hk₁
    push_cast
    by_cases hC : 0 ≤ C
    · nlinarith [mul_nonneg hC (sub_nonneg.mpr hK)]
    · have := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2*(k:ℝ)+1 by positivity) (le_of_not_ge hC)
      linarith

/-- Geometric bounds for monic polynomials in successive degrees imply a
bound for the Fekete product at arbitrarily large even degrees. -/
theorem eventually_fekete_bound_of_monic_geometric {K : Set ℂ} (p : ℕ → ℂ[X])
    {C d b : ℝ} (hC : 0 ≤ C) (hd : 0 < d) (hdb : d < b)
    (hp : ∀ j, (p j).natDegree = j) (hm : ∀ j, (p j).Monic)
    (hB : ∀ j z, z ∈ K → ‖(p j).eval z‖ ≤ C*d^j) :
    ∀ᶠ k : ℕ in atTop, ∀ a : Fin (2*k+1) → ℂ, (∀ i, a i ∈ K) →
      feketeTotal a ≤ (b^(2*k))^(2*k+1) := by
  have hR : 1 < b/d := (lt_div_iff₀ hd).mpr (by simpa)
  filter_upwards [eventually_linear_lt_pow hR C] with k hk
  intro a ha
  let N := 2*k+1
  have hpol := Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde a
    (fun i : Fin N => p i.val) (fun i => hp i.val) (fun i => hm i.val)
  have hdet : ‖(Matrix.vandermonde a).det‖ ≤
      (N.factorial : ℝ)*(∏ j : Fin N, C*d^j.val) := by
    rw [hpol]
    exact norm_det_le_factorial_mul_column_bounds _ _ (fun i j => hB j (a i) (ha i))
  have hS : (∑ j : Fin N, j.val) = k*N := by
    rw [show (∑ j : Fin N, j.val) = ∑ j ∈ Finset.range N, j from Fin.sum_univ_eq_sum_range (fun j : ℕ => j) N, Finset.sum_range_id]
    have H : N*(N-1) = (k*N)*2 := by rw [show N-1 = 2*k by simp [N]]; ring
    rw [H, Nat.mul_div_cancel _ (by decide : 0 < 2)]
  have hP : (∏ j : Fin N, C*d^j.val) = C^N*d^(k*N) := by
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      Finset.prod_pow_eq_pow_sum, hS]
  rw [hP] at hdet
  have hF : (N.factorial : ℝ) ≤ (N:ℝ)^N := by
    exact_mod_cast N.factorial_le_pow
  have hD : ‖(Matrix.vandermonde a).det‖ ≤ (((N:ℝ)*C)*d^k)^N := by
    calc
      _ ≤ (N.factorial : ℝ)*(C^N*d^(k*N)) := hdet
      _ ≤ (N:ℝ)^N*(C^N*d^(k*N)) :=
        mul_le_mul_of_nonneg_right hF (by positivity)
      _ = _ := by rw [pow_mul, mul_pow, mul_pow]; ring
  have hbase : ((N:ℝ)*C)*d^k ≤ b^k := by
    have K : (N:ℝ)*C < (b/d)^k := hk
    rw [div_pow, lt_div_iff₀ (pow_pos hd _)] at K
    exact K.le
  have hD' : ‖(Matrix.vandermonde a).det‖ ≤ (b^k)^N :=
    hD.trans (pow_le_pow_left₀ (by positivity) hbase _)
  rw [feketeTotal_eq_norm_vandermonde_sq]
  calc
    _ ≤ ((b^k)^N)^2 := pow_le_pow_left₀ (norm_nonneg _) hD' _
    _ = _ := by
      simp only [← pow_mul]
      congr 1
      dsimp [N]
      ring

end Lemniscate22
#print axioms Lemniscate22.eventually_fekete_bound_of_monic_geometric
