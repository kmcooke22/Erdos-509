import LensDerivatives
import LensClockBoundsInterface
namespace Lemniscate22
noncomputable section
open Set

theorem lensAreaRatio_eq (x : ℝ) : lensAreaRatio x = lensArea x / Real.pi := by
  rw [lensAreaRatio,lensArea,Real.sin_two_mul]
  ring

theorem lensAreaRatio_pi_half : lensAreaRatio (Real.pi/2) = 1 := by
  rw [lensAreaRatio_eq]
  simp [lensArea, Real.sin_pi_div_two,Real.cos_pi_div_two]
  field_simp [Real.pi_ne_zero]
  <;> ring

theorem lens_area_ratio_nonnegative {x : ℝ} (h0 : 0≤x) : 0≤lensAreaRatio x := by
  unfold lensAreaRatio
  exact div_nonneg (sub_nonneg.mpr (Real.sin_le (by positivity))) (by positivity [Real.pi_pos])

theorem lens_area_ratio_mono {x y : ℝ} (h0 : 0≤x) (hxy : x≤y) (hπ : y≤Real.pi/2) :
    lensAreaRatio x≤lensAreaRatio y := by
  have hy0 := h0.trans hxy
  rcases h0.eq_or_lt with h|h
  · subst x
    rw [show lensAreaRatio 0=0 by norm_num [lensAreaRatio]]
    exact lens_area_ratio_nonnegative hy0
  have mid (z : ℝ) (hz : z∈Icc x y) : Real.sin z≠0 :=
    (Real.sin_pos_of_pos_of_lt_pi (h.trans_le hz.1) (by linarith [hz.2,Real.pi_pos])).ne'
  have mono : MonotoneOn lensArea (Icc x y) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) ?_ ?_ ?_
    · exact fun z hy => (lensArea_hasDerivAt (mid z hy)).continuousAt.continuousWithinAt
    · intro z hy
      exact (lensArea_hasDerivAt (mid z (interior_subset hy))).differentiableAt.differentiableWithinAt
    · intro z hy
      have hy' := interior_subset hy
      rw [(lensArea_hasDerivAt (mid z hy')).deriv]
      have p : 0<z := h.trans_le hy'.1
      have hq : z^2≤5/2 := by
        have b : z≤1.570796326794897 := by linarith [hy'.2,cert_pi_upper]
        nlinarith [mul_nonneg p.le (sub_nonneg.mpr b)]
      have V := clock_numerator_nonnegative p hq
      unfold clockNumerator at V
      have D : 0 ≤ Real.sin z-z*Real.cos z := by
        have W := mul_nonneg V (pow_pos p 3).le
        rwa [div_mul_cancel₀ _ (pow_ne_zero _ p.ne')] at W
      exact div_nonneg (mul_nonneg (by norm_num) D)
        (pow_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi p.le (by linarith [hy'.2,Real.pi_pos])) _)
  rw [lensAreaRatio_eq,lensAreaRatio_eq]
  exact div_le_div_of_nonneg_right
    (mono (left_mem_Icc.mpr hxy) (right_mem_Icc.mpr hxy) hxy) Real.pi_pos.le


theorem lens_area_ratio_le_one {x : ℝ} (hx : 0≤x) (hπ : x≤Real.pi/2) :
    lensAreaRatio x≤1 :=
  (lens_area_ratio_mono hx hπ le_rfl).trans_eq lensAreaRatio_pi_half

end
end Lemniscate22
#print axioms Lemniscate22.lens_area_ratio_le_one
