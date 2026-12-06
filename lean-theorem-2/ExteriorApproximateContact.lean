import ExteriorBalancedLaurent

namespace Lemniscate22
open scoped BigOperators ComplexConjugate

/-- Correcting any approximate contact barycenter costs only its norm. -/
theorem exterior_approximate_contact {ι : Type*} [Fintype ι]
    (p : ι → ℝ) (x : ι → ℂ) (c m : ℂ) {R : ℝ} (hR : 0 < R)
    (hp : ∀ i, 0 ≤ p i) (hp₁ : ∑ i, p i = 1)
    (hx : ∀ i, ‖x i‖ = R) (hm : ∑ i, (p i : ℂ) * x i = m) :
    ∃ a : ι → ℂ, (∑ i, a i = 0) ∧ (∑ i, ‖a i‖ ≤ 1) ∧
      (∑ i, a i * (x i + c)).re = R - ‖m‖ := by
  classical
  let d := R + ‖m‖
  have hd : 0 < d := add_pos_of_pos_of_nonneg hR (norm_nonneg _)
  have hdC : (d : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hd.ne'
  let a (i : ι) : ℂ := (p i : ℂ) * conj (x i-m) / (d:ℂ)
  have hpC : ∑ i, (p i : ℂ) = 1 := by exact_mod_cast hp₁
  have hbal : ∑ i, a i = 0 := by
    have H : ∑ i, (p i : ℂ) * (x i-m) = 0 := by
      simp only [mul_sub,Finset.sum_sub_distrib,hm,← Finset.sum_mul,hpC,one_mul,sub_self]
    -- Move conjugation through the finite sum, using that weights are real.
    simpa only [a,map_mul,Complex.conj_ofReal,map_sub, Finset.sum_div, map_zero,zero_div] using
      congrArg (fun y : ℂ => y / (d:ℂ))
        (show ∑ i, conj ((p i : ℂ) * (x i-m)) = 0 by rw [← map_sum,H,map_zero])
  have hmass : ∑ i, ‖a i‖ ≤ 1 := by
    calc
      _ = ∑ i, p i * ‖x i-m‖ / d := by
        apply Finset.sum_congr rfl
        intro i _
        change ‖(p i : ℂ) * conj (x i-m) / (d:ℂ)‖ = _
        rw [norm_div,norm_mul,Complex.norm_conj,Complex.norm_of_nonneg (hp i),
          Complex.norm_of_nonneg hd.le]
      _ ≤ ∑ i, p i * (R+‖m‖) / d := by
        apply Finset.sum_le_sum
        intro i _
        have H := norm_sub_le (x i) m
        rw [hx] at H
        exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left H (hp i)) hd.le
      _ = 1 := by
        simp only [show R+‖m‖=d from rfl, mul_div_cancel_right₀ _ hd.ne',hp₁]
  have hxx (i : ι) : conj (x i) * x i = ((R^2 : ℝ):ℂ) := by
    rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq,hx]
  have hmx : conj m * m = (((‖m‖^2) : ℝ):ℂ) := by
    rw [mul_comm,Complex.mul_conj,Complex.normSq_eq_norm_sq]
  have hPair : ∑ i, a i * (x i + c) = ((((R^2 - ‖m‖^2)/d : ℝ)) : ℂ) := by
    simp only [mul_add,Finset.sum_add_distrib,← Finset.sum_mul _ _ c,hbal,zero_mul,add_zero]
    simp only [a, div_mul_eq_mul_div, ← Finset.sum_div]
    have he (i : ι) : ((p i : ℂ)*conj (x i-m))*x i =
        (p i : ℂ)*((R^2 : ℝ):ℂ) - conj m * ((p i : ℂ)*x i) := by
      rw [map_sub, mul_sub, sub_mul, mul_assoc, hxx]
      ring
    simp_rw [he, Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum, hpC, hm,
      hmx, one_mul, Complex.ofReal_div, Complex.ofReal_sub]
  refine ⟨a,hbal,hmass,?_⟩
  rw [hPair,Complex.ofReal_re,div_eq_iff hd.ne']
  dsimp [d]
  ring

end Lemniscate22
#print axioms Lemniscate22.exterior_approximate_contact
