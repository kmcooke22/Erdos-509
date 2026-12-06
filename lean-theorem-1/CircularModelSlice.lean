import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace Lemniscate22
open Set MeasureTheory
noncomputable section

def diskChordPrimitive (R x : ℝ) :=
  x * Real.sqrt (R^2-x^2) + R^2 * Real.arcsin (x/R)

set_option backward.isDefEq.respectTransparency false in
theorem diskChordPrimitive_hasDerivAt {R x : ℝ} (hR : 0 < R) (hx0 : 0 ≤ x) (hxR : x < R) :
    HasDerivAt (diskChordPrimitive R) (2*Real.sqrt (R^2-x^2)) x := by
  have hh : 0 < R^2-x^2 := sub_pos.mpr ((sq_lt_sq₀ hx0 hR.le).mpr hxR)
  have hs : 0 < Real.sqrt (R^2-x^2) := Real.sqrt_pos.2 hh
  have hm0 : 0 ≤ x/R := div_nonneg hx0 hR.le
  have hm1 : x/R < 1 := (div_lt_one hR).mpr hxR
  have hE : Real.sqrt (1-(x/R)^2) = Real.sqrt (R^2-x^2)/R := by
    rw [show 1-(x/R)^2 = (R^2-x^2)/R^2 by field_simp <;> ring,
      Real.sqrt_div hh.le, Real.sqrt_sq hR.le]
  have h₁ := (Real.hasDerivAt_sqrt hh.ne').comp x
    ((hasDerivAt_const x (R^2)).sub ((hasDerivAt_id x).pow 2))
  have h₂ := (Real.hasDerivAt_arcsin (by linarith) hm1.ne).comp x ((hasDerivAt_id x).div_const R)
  unfold diskChordPrimitive
  refine (((hasDerivAt_id x).mul h₁).add (h₂.const_mul (R^2))).congr_deriv ?_
  simp only [Function.comp_apply, Pi.sub_apply, Pi.pow_apply, id_eq,one_mul,zero_sub,Nat.reduceSub,pow_one,hE]
  have HH := Real.sq_sqrt hh.le
  field_simp [hs.ne',hR.ne']
  linear_combination -2 * HH

/-- Exact cross-section integral giving a circular segment of angle 2β. -/
theorem disk_chord_integral {R b : ℝ} (hR : 0 < R) (hb : b ∈ Icc 0 (Real.pi/2)) :
    (∫ x in (R * Real.cos b)..R, 2 * Real.sqrt (R^2-x^2)) =
      R^2 * (b-Real.sin b * Real.cos b) := by
  have hbc : 0 ≤ Real.cos b :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith [hb.1,Real.pi_pos],hb.2⟩
  have hbs : 0 ≤ Real.sin b :=
    Real.sin_nonneg_of_nonneg_of_le_pi hb.1 (hb.2.trans (by linarith [Real.pi_pos]))
  have hOrder : R * Real.cos b ≤ R := by nlinarith [Real.cos_le_one b]
  have hc : Continuous (diskChordPrimitive R) := by
    unfold diskChordPrimitive
    fun_prop
  have hd : ∀ x ∈ Ioo (R*Real.cos b) R,
      HasDerivAt (diskChordPrimitive R) (2*Real.sqrt (R^2-x^2)) x :=
    fun x hx => diskChordPrimitive_hasDerivAt hR ((mul_nonneg hR.le hbc).trans hx.1.le) hx.2
  have hi : IntervalIntegrable (fun x : ℝ => 2 * Real.sqrt (R^2-x^2)) volume (R*Real.cos b) R :=
    (show Continuous (fun x : ℝ => 2 * Real.sqrt (R^2-x^2)) by fun_prop).intervalIntegrable _ _
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hOrder hc.continuousOn hd hi]
  unfold diskChordPrimitive
  have hE : R^2-(R*Real.cos b)^2 = (R*Real.sin b)^2 := by
    linear_combination -(R^2) * Real.sin_sq_add_cos_sq b
  rw [sub_self,Real.sqrt_zero,mul_zero,zero_add,div_self hR.ne',Real.arcsin_one,hE,
    Real.sqrt_sq (mul_nonneg hR.le hbs),mul_div_cancel_left₀ _ hR.ne']
  have hAc : Real.arcsin (Real.cos b) = Real.pi/2-b := by
    rw [← Real.sin_pi_div_two_sub,Real.arcsin_sin]
    · linarith [hb.2,Real.pi_pos]
    · linarith [hb.1]
  rw [hAc]
  ring

end
end Lemniscate22
#print axioms Lemniscate22.diskChordPrimitive_hasDerivAt
#print axioms Lemniscate22.disk_chord_integral
