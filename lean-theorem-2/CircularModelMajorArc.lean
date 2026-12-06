import CircularModelArcLength
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

namespace Lemniscate22
open Set Complex MeasureTheory
open scoped ENNReal
noncomputable section

/-- The major arc contains the whole circular part to the left of
the chord at R cos β. -/
theorem leftCircularPart_subset_majorArc {R b : ℝ} (hR : 0<R)
    (hb : b ∈ Ioc 0 (Real.pi/2)) :
    {z : ℂ | ‖z‖ = R ∧ z.re ≤ R*Real.cos b} ⊆
      circularArcParam 0 R '' Icc b (2*Real.pi-b) := by
  rintro z ⟨hz,hre⟩
  let a := z.arg
  have hza : z ≠ 0 := norm_ne_zero_iff.mp (hz ▸ hR.ne')
  have hcos : Real.cos a ≤ Real.cos b := by
    rw [Complex.cos_arg hza,hz]
    exact (div_le_iff₀ hR).mpr (by linarith only [hre])
  have hp0 := Real.pi_pos
  have hlo : -Real.pi < a := Complex.neg_pi_lt_arg z
  have hhi : a ≤ Real.pi := Complex.arg_le_pi z
  have habs : |a| ≤ Real.pi := abs_le.mpr ⟨hlo.le,hhi⟩
  have H : b ≤ |a| := by
    apply (Real.strictAntiOn_cos.le_iff_ge ⟨abs_nonneg _,habs⟩
      ⟨hb.1.le,hb.2.trans (by linarith)⟩).mp
    simpa only [Real.cos_abs] using hcos
  have repr : (R:ℂ) * Complex.exp ((a:ℂ)*I) = z := by
    rw [← hz]
    exact Complex.norm_mul_exp_arg_mul_I z
  rcases le_total 0 a with h | h
  · rw [abs_of_nonneg h] at H
    exact ⟨a,⟨H,hhi.trans (by linarith [hb.2])⟩,by simpa [circularArcParam] using repr⟩
  · rw [abs_of_nonpos h] at H
    refine ⟨a+2*Real.pi,⟨by linarith [hb.2],by linarith⟩,?_⟩
    unfold circularArcParam
    rw [zero_add]
    have circleEq := congrArg (fun x : Circle => (x:ℂ)) (Circle.exp_add_two_pi a)
    change Complex.exp (((a+2*Real.pi:ℝ):ℂ)*I) = Complex.exp ((a:ℂ)*I) at circleEq
    rwa [circleEq]

theorem leftCircularPart_length_le {R b : ℝ} (hR : 0<R) (hb : b ∈ Ioc 0 (Real.pi/2)) :
    Measure.hausdorffMeasure 1 ({z : ℂ | ‖z‖ = R ∧ z.re ≤ R*Real.cos b}) ≤
      ENNReal.ofReal (2*R*(Real.pi-b)) := by
  apply (measure_mono (leftCircularPart_subset_majorArc hR hb)).trans
  have E := circularArc_length 0 hR
    (show b ≤ 2*Real.pi-b by linarith [hb.2,Real.pi_pos])
    (show 2*Real.pi-b-b < 2*Real.pi by linarith [hb.1])
  rw [E,show R*(2*Real.pi-b-b) = 2*R*(Real.pi-b) by ring]

end
end Lemniscate22
#print axioms Lemniscate22.leftCircularPart_length_le
