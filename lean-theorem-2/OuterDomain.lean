import EndpointEnclosures
import ExpEnclosure

namespace Lemniscate22
noncomputable section

private theorem exp_nine_hundredths :
    Real.exp (9/100) < 11/10 := by
  have h := Real.exp_bound_div_one_sub_of_interval (x:=(9/100:ℝ)) (by norm_num) (by norm_num)
  exact h.trans_lt (by norm_num)

private theorem exp_seven_tenths : (2:ℝ)<Real.exp (7/10) := by
  have h := Real.sum_le_exp_of_nonneg (x:=(7/10:ℝ)) (by norm_num) 4
  have l : (2:ℝ) < ∑ i ∈ Finset.range 4, (7/10:ℝ)^i/i.factorial := by
    simp only [Finset.sum_range_succ,Finset.sum_range_zero]
    norm_num [Nat.factorial]
  exact l.trans_le h

theorem time_bounds {t : ℝ} (h1 : (bound22:ℝ)<2*Real.exp t)
    (h2 : t<Real.log 2) : (9/100:ℝ) < t ∧ t < 7/10 := by
  constructor
  · by_contra e
    have h := Real.exp_le_exp.mpr (le_of_not_gt e)
    have B : (bound22:ℝ)=11/5 := by norm_num [bound22]
    linarith [exp_nine_hundredths]
  · apply Real.exp_lt_exp.mp
    exact ((Real.exp_lt_exp.mpr h2).trans_eq (Real.exp_log (by norm_num : 0<(2:ℝ)))).trans
      exp_seven_tenths

private theorem exp_one_ge_two_half : (5/2:ℝ)≤Real.exp 1 := by
  have h := Real.sum_le_exp_of_nonneg (x:=(1:ℝ)) (by norm_num) 3
  norm_num [Finset.sum_range_succ,Nat.factorial] at h ⊢
  linarith only [h]

private theorem small_m_a {t m : ℝ} (ht : (9/100:ℝ)≤t)
    (hm : 0<m) (hm' : m≤1/100) : widthA t m < t*m := by
  have invm : (100:ℝ) ≤ 1/m := (le_div_iff₀ hm).mpr (by linarith)
  let z : ℝ := 1/m-100
  have z0 : 0 ≤ z := sub_nonneg.mpr invm
  have expz := Real.add_one_le_exp (t*z)
  have D : (1/m)/100 ≤ Real.exp (t*z) := by
    have zt : z/100≤t*z := by nlinarith only [mul_nonneg (show 0≤t-1/100 by linarith) z0]
    have e : (1/m)/100 = z/100+1 := by unfold z; ring
    rw [e]
    linarith only [zt,expz]
  have arg : -(t*((1-m)/m))=-(99*t)-(t*z) := by
    unfold z
    field_simp
    <;> ring
  have D' : (Real.exp (t*z))⁻¹ ≤ 100*m := by
    rw [← one_div]
    apply (div_le_iff₀ (Real.exp_pos _)).2
    have H := (div_le_iff₀ (by norm_num : (0:ℝ)<100)).1 D
    have K := (div_le_iff₀ hm).1 H
    simpa only [mul_assoc,mul_left_comm,mul_comm] using K
  have a : widthA t m ≤ 100*m*Real.exp (-(99*t)) := by
    rw [widthA,arg,Real.exp_sub,div_eq_mul_inv]
    rw [mul_comm (Real.exp (-(99*t))) ((Real.exp (t*z))⁻¹)]
    exact mul_le_mul_of_nonneg_right D' (Real.exp_pos _).le
  have c : (5/2:ℝ)^8 ≤ Real.exp (99*t) := by
    have E : Real.exp (8:ℝ) = Real.exp 1^8 := by
      rw [show (8:ℝ)=(8:ℕ)*(1:ℝ) by norm_num,Real.exp_nat_mul]
    exact ((pow_le_pow_left₀ (by norm_num) exp_one_ge_two_half 8).trans_eq E.symm).trans
      (Real.exp_le_exp.mpr (by linarith))
  have H : 100*Real.exp (-(99*t)) < t := by
    rw [Real.exp_neg,← div_eq_mul_inv]
    apply (div_lt_iff₀ (Real.exp_pos _)).2
    have h := mul_le_mul ht c (by norm_num : (0:ℝ)≤(5/2)^8) (by linarith : (0:ℝ)≤t)
    norm_num at h
    linarith
  exact a.trans_lt (by simpa [mul_assoc,mul_left_comm,mul_comm] using mul_lt_mul_of_pos_right H hm)

private theorem small_m_b {t m : ℝ} (ht : 0≤t) (ht' : t≤1) (hm : 0<m) (hm' : m<1) :
    t*m ≤ 1-widthB t m := by
  let u := t*(m/(1-m))
  have u0 : 0≤u := by dsimp [u]; positivity
  have h := Real.add_one_le_exp u
  have denom : 0<1+u := by linarith
  have k : t*m ≤ u/(1+u) := by
    apply (le_div_iff₀ denom).2
    have hval : u*(1-m)=t*m := by
      unfold u
      field_simp [ne_of_gt (sub_pos.mpr hm')]
    have htM : t*m≤m := by nlinarith only [mul_nonneg (sub_nonneg.mpr ht') hm.le]
    have H := mul_le_mul_of_nonneg_left htM u0
    nlinarith only [hval,H]
  have up : (Real.exp u)⁻¹ ≤ (1+u)⁻¹ := inv_anti₀ denom (by linarith)
  have E : u/(1+u)=1-(1+u)⁻¹ := by field_simp; ring
  rw [E] at k
  show t*m ≤ 1-Real.exp (-u)
  rw [Real.exp_neg]
  linarith only [k,up]

theorem small_mass_impossible {t m : ℝ}
    (ht : (9/100:ℝ)≤t) (ht' : t≤7/10) (hm : 0<m) (hm' : m≤1/100) :
    widthA t m + widthB t m < 1 := by
  have sa := small_m_a ht hm hm'
  have sb := small_m_b (by linarith : 0≤t) (by linarith : t≤1) hm (by linarith : m<1)
  linarith only [sa,sb]

end
end Lemniscate22
#print axioms Lemniscate22.time_bounds
#print axioms Lemniscate22.small_mass_impossible
