import PolynomialRadiusThreeQuarters
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

namespace Lemniscate22
open Set Metric MeasureTheory Complex Polynomial
open scoped Polynomial ENNReal

/-- Scaling a normalized lemniscate to its original coordinates
multiplies its area by the square of its scaling factor. -/
theorem polynomial_scaled_level_area (P : ℂ[X]) {c : ℝ} (hc : 0<c) (v : ℝ) :
    (volume {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v}).toReal =
      (volume {z : ℂ | ‖P.eval z‖ ≤ v}).toReal / c^2 := by
  change (volume ((c • ·) ⁻¹' {z : ℂ | ‖P.eval z‖≤v})).toReal = _
  rw [MeasureTheory.Measure.addHaar_preimage_smul volume hc.ne',
    Complex.finrank_real_complex,abs_of_nonneg (inv_nonneg.mpr (sq_nonneg c)),
    ENNReal.toReal_mul,ENNReal.toReal_ofReal (inv_nonneg.mpr (sq_nonneg c))]
  ring

theorem polynomial_scaled_level_disk (P : ℂ[X]) {c : ℝ} (hc : 0<c) (v : ℝ)
    {z : ℂ} {R : ℝ} (h : {w : ℂ | ‖P.eval ((c:ℂ)*w)‖≤v} ⊆ closedBall z R) :
    {w : ℂ | ‖P.eval w‖≤v} ⊆ closedBall ((c:ℂ)*z) (c*R) := by
  intro w hw
  have hcC : (c:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hc.ne'
  have he : (c:ℂ)*(w/(c:ℂ)) = w := by field_simp
  have H := h (show w/(c:ℂ) ∈ {w : ℂ | ‖P.eval ((c:ℂ)*w)‖≤v} from by
    change ‖P.eval ((c:ℂ)*(w/(c:ℂ)))‖ ≤ v
    rwa [he])
  apply mem_closedBall.mpr
  rw [dist_eq_norm,show w-(c:ℂ)*z=(c:ℂ)*(w/(c:ℂ)-z) by rw [mul_sub,he],
    norm_mul,Complex.norm_of_nonneg hc.le]
  exact mul_le_mul_of_nonneg_left (by simpa only [mem_closedBall,dist_eq_norm] using H) hc.le

end Lemniscate22
#print axioms Lemniscate22.polynomial_scaled_level_area
#print axioms Lemniscate22.polynomial_scaled_level_disk
