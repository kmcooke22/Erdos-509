import CircleChargeEnergyBounds
import PolynomialLevelAreaContinuity

namespace Lemniscate22
open Set Complex Polynomial Finset Filter Metric
open scoped Polynomial

/-- A regular polynomial unit level has a strictly positive uniform
lower derivative norm. -/
theorem polynomial_unit_derivative_uniform_positive {P : ℂ[X]} (hd : 0<P.natDegree)
    (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0) :
    ∃ d : ℝ, 0<d ∧ ∀ z, ‖P.eval z‖=1 → d ≤ ‖P.derivative.eval z‖ := by
  let S := {z : ℂ | ‖P.eval z‖=1}
  have hSc : IsCompact S := (isCompact_polynomial_norm_sublevel P hd 1).of_isClosed_subset
    (isClosed_eq P.continuous.norm continuous_const) (fun z hz => (show ‖P.eval z‖=1 from hz).le)
  have hD : 0 < (P-C 1).natDegree := by rwa [natDegree_sub_C]
  obtain ⟨z,hz⟩ := Complex.exists_root (natDegree_pos_iff_degree_pos.mp hD)
  have hzS : z ∈ S := by
    have H := hz.eq_zero
    rw [eval_sub,eval_C,sub_eq_zero] at H
    change ‖P.eval z‖=1
    simp [H]
  obtain ⟨w,hw,hmin⟩ := hSc.exists_isMinOn ⟨z,hzS⟩
    P.derivative.continuous.norm.continuousOn
  exact ⟨‖P.derivative.eval w‖,norm_pos_iff.mpr (hreg w hw),fun x hx => hmin hx⟩

/-- For sufficiently fine unit-target grids, the signed off-diagonal
energy of the polynomial root tuple is nonpositive. After smearing each
root, only the explicit diagonal term remains. -/
theorem exists_poly_base_charge_with_energy_bound {P : ℂ[X]} (hm : P.Monic)
    (hd : 0<P.natDegree) (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0)
    (N : ℕ) :
    ∃ (k : ℕ) (a : Fin (P.natDegree*k) → ℂ), N ≤ k ∧ 0<k ∧ Function.Injective a ∧
      (∀ i, ‖P.eval (a i)‖=1) ∧ polynomialUnitCharge P k = ∏ j, (X-C (a j)) ∧
      ∀ r>0, finiteCircleChargeEnergy a r ≤ -Real.log r/((P.natDegree*k:ℕ):ℝ) := by
  classical
  obtain ⟨d,hdp,hdu⟩ := polynomial_unit_derivative_uniform_positive hd hreg
  obtain ⟨k₀,hk₀⟩ := exists_nat_ge (1/d)
  let k := max 1 (max N k₀)
  have hk : 0<k := Nat.zero_lt_one.trans_le (le_max_left _ _)
  have hNk : N≤k := (le_max_left _ _).trans (le_max_right _ _)
  have hkD : 1 ≤ (k:ℝ)*d :=
    (div_le_iff₀ hdp).mp (hk₀.trans (by exact_mod_cast (le_max_right N k₀).trans (le_max_right 1 (max N k₀))))
  let Q := polynomialUnitCharge P k
  have qd : Q.natDegree = P.natDegree*k := by
    unfold Q polynomialUnitCharge
    rw [← C_1,natDegree_sub_C,natDegree_pow,mul_comm]
  have qdpos : 0<Q.natDegree := qd ▸ Nat.mul_pos hd hk
  have hpowdeg : 0<(P^k).natDegree := by rw [natDegree_pow]; exact Nat.mul_pos hk hd
  have qm : Q.Monic := by simpa [Q,polynomialUnitCharge] using polynomial_sub_C_monic (hm.pow k) hpowdeg (1:ℂ)
  obtain ⟨f,hf⟩ := polynomial_exists_root_tuple qm qdpos 0
  have hF : Q = ∏ i, (X-C (f i)) := by
    simpa using polynomial_root_tuple_factor qm qdpos hf
  let a : Fin (P.natDegree*k) → ℂ := fun i => f (Fin.cast qd.symm i)
  have hA : Q = ∏ i, (X-C (a i)) := by
    rw [hF]
    exact Fintype.prod_equiv (finCongr qd) _ _ (fun i => by simp [a])
  have hroot (i : Fin (P.natDegree*k)) : Q.IsRoot (a i) := by
    rw [hA,isRoot_prod]
    exact ⟨i,mem_univ i,by simp [IsRoot]⟩
  have hainj : Function.Injective a := by
    intro i j he
    by_contra hnij
    have hM : feketeRow a i = 0 := by
      unfold feketeRow
      apply Finset.prod_eq_zero (mem_erase.mpr ⟨Ne.symm hnij,mem_univ j⟩)
      simp [he]
    rw [← norm_derivative_root_eq_fekete_row a i hA] at hM
    exact (polynomialUnitCharge_simple_roots_of_regular hk.ne' hreg (hroot i))
      (norm_eq_zero.mp hM)
  have hAn (i : Fin (P.natDegree*k)) : ‖P.eval (a i)‖=1 :=
    polynomialUnitCharge_root_norm hk.ne' (hroot i)
  have hDprod : 1 ≤ feketeTotal a := by
    rw [fekete_total_eq_prod_norm_derivative_roots a hA,← Finset.prod_const_one]
    exact Finset.prod_le_prod (fun i _ => by norm_num) (fun i _ => by
      rw [show Q = polynomialUnitCharge P k from rfl,polynomialUnitCharge_derivative_norm_at_root hk.ne' (hroot i)]
      exact hkD.trans (mul_le_mul_of_nonneg_left (hdu _ (hAn i)) (by positivity)))
  refine ⟨k,a,hNk,hk,hainj,hAn,hA,?_⟩
  intro r hr
  have H := finiteCircleChargeEnergy_le_pair_product a hainj hr
  rw [Fintype.card_fin] at H
  refine H.trans ?_
  have hNpos : 0 < ((P.natDegree*k:ℕ):ℝ) := by exact_mod_cast Nat.mul_pos hd hk
  calc
    _ ≤ -(((P.natDegree*k:ℕ):ℝ)*Real.log r)/((P.natDegree*k:ℕ):ℝ)^2 :=
      div_le_div_of_nonneg_right
        (neg_le_neg (le_add_of_nonneg_right (Real.log_nonneg hDprod))) (sq_nonneg _)
    _ = _ := by field_simp [hNpos.ne'] <;> ring

end Lemniscate22
#print axioms Lemniscate22.exists_poly_base_charge_with_energy_bound
