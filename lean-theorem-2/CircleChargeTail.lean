import CircleChargeKernel
import Mathlib.Tactic

namespace Lemniscate22
open Complex
open scoped ComplexConjugate

/-- Decay of a single field after subtraction of the common far-field
term. Summing with coefficients of total zero gives quadratic decay. -/
theorem inv_conj_sub_far_field_le (a z : ℂ) (hz : z≠0) (h : 2*‖a‖ ≤ ‖z‖) :
    ‖(conj (z-a))⁻¹-(conj z)⁻¹‖ ≤ 2*‖a‖/‖z‖^2 := by
  have hzn : 0<‖z‖ := norm_pos_iff.mpr hz
  have H : ‖z‖ ≤ ‖z-a‖+‖a‖ := by
    simpa only [sub_add_cancel] using norm_add_le (z-a) a
  have hzab : ‖z‖/2 ≤ ‖z-a‖ := by linarith
  have habp : 0<‖z-a‖ := (by positivity : 0<‖z‖/2).trans_le hzab
  have ha0 : conj (z-a) ≠ 0 := by
    exact norm_ne_zero_iff.mp (by simpa only [norm_conj] using habp.ne')
  have hz0 : conj z ≠ 0 := by
    exact norm_ne_zero_iff.mp (by simpa only [norm_conj] using hzn.ne')
  have E : (conj (z-a))⁻¹-(conj z)⁻¹ =
      conj a/(conj (z-a)*conj z) := by
    field_simp [ha0,hz0]
    simp
  rw [E,norm_div,norm_mul,norm_conj,norm_conj,norm_conj]
  calc
    _ ≤ ‖a‖/(‖z‖/2*‖z‖) :=
      div_le_div_of_nonneg_left (norm_nonneg _) (by positivity)
        (mul_le_mul_of_nonneg_right hzab hzn.le)
    _ = _ := by field_simp [hzn.ne']

end Lemniscate22
#print axioms Lemniscate22.inv_conj_sub_far_field_le
