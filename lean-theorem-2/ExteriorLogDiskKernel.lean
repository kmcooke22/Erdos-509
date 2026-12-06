import ExteriorLogDiskCircle
import Mathlib.Analysis.SpecialFunctions.Artanh

namespace Lemniscate22

/-- Sharp centered disk containing the principal log of the circle with
centre 1 and radius q. The endpoints 1 ± q attain equality. -/
theorem exterior_log_disk_kernel {q : ℝ} (hq : 0 ≤ q) (hQ : q < 1) {w : ℂ}
    (hw : ‖w-1‖ = q) :
    ‖Complex.log w - ((Real.log (1-q^2)/2 : ℝ) : ℂ)‖ ≤ Real.artanh q := by
  have hqi : q ∈ Set.Ioo (-1:ℝ) 1 := ⟨by linarith,hQ⟩
  let s := Real.sqrt (1-q^2)
  have hs : 0 < s := Real.sqrt_pos_of_pos (by nlinarith)
  have hsC : (s : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hs.ne'
  have hw₀ : w ≠ 0 := by
    intro h
    simp [h] at hw
    linarith
  have hc : ‖w/(s : ℂ)-(Real.cosh (Real.artanh q) : ℂ)‖ =
      Real.sinh (Real.artanh q) := by
    rw [Real.cosh_artanh hqi, Real.sinh_artanh hqi]
    change ‖w / (s : ℂ) - ((1 / s : ℝ) : ℂ)‖ = q / s
    rw [Complex.ofReal_div,Complex.ofReal_one,← sub_div,norm_div,
      Complex.norm_of_nonneg hs.le,hw]
  have H := exterior_log_disk_circle (Real.artanh_nonneg hq) hc
  have hf : w/s = (((s⁻¹ : ℝ)) : ℂ)*w := by
    rw [div_eq_mul_inv, Complex.ofReal_inv,mul_comm]
  have hLog : Real.log s = Real.log (1-q^2)/2 := by
    have he : s^2=1-q^2 := Real.sq_sqrt (by nlinarith)
    rw [← he, Real.log_pow]
    ring
  rw [hf, mul_comm ((s⁻¹ : ℝ) : ℂ) w, Complex.log_mul_ofReal _ (inv_pos.mpr hs) _ hw₀, Real.log_inv, hLog,
    Complex.ofReal_neg, neg_add_eq_sub] at H
  exact H

end Lemniscate22
#print axioms Lemniscate22.exterior_log_disk_kernel
