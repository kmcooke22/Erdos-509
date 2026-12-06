import CircleChargeTail
import Mathlib.MeasureTheory.Function.LocallyIntegrable
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Set MeasureTheory
noncomputable section

/-- Field of a circular charge, with an arbitrary value on its rim. -/
def circleChargeField (a : ℂ) (r : ℝ) (z : ℂ) : ℂ :=
  if r < ‖z-a‖ then (conj (z-a))⁻¹ else 0

theorem measurable_circleChargeField (a : ℂ) (r : ℝ) :
    Measurable (circleChargeField a r) := by
  unfold circleChargeField
  have hsub : Continuous (fun z : ℂ => z - a) := continuous_id.sub continuous_const
  exact Measurable.piecewise (measurableSet_lt measurable_const hsub.norm.measurable)
    (continuous_conj.measurable.comp hsub.measurable).inv measurable_const

theorem norm_circleChargeField_le (a z : ℂ) {r : ℝ} (hr : 0<r) :
    ‖circleChargeField a r z‖ ≤ r⁻¹ := by
  unfold circleChargeField
  split_ifs with hz
  · rw [norm_inv,norm_conj]
    exact inv_anti₀ hr hz.le
  · simpa only [norm_zero] using (inv_nonneg.mpr hr.le)

def signedCircleField {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (r : ℝ) (z : ℂ) : ℂ :=
  ∑ i ∈ s, (q i : ℂ) * circleChargeField (a i) r z

theorem signedCircleField_tail {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) {r : ℝ} {z : ℂ} (hz : z≠0) (hzero : ∑ i ∈ s, q i = 0)
    (ha : ∀ i ∈ s, 2*‖a i‖ ≤ ‖z‖)
    (hr : ∀ i ∈ s, r < ‖z-a i‖) :
    ‖signedCircleField s a q r z‖ ≤ (∑ i ∈ s, 2*|q i| *‖a i‖)/‖z‖^2 := by
  have hzsum : ∑ i ∈ s, (q i : ℂ) = 0 := by exact_mod_cast hzero
  unfold signedCircleField
  have hfield :
      ∑ i ∈ s, (q i : ℂ) * circleChargeField (a i) r z =
      ∑ i ∈ s, (q i : ℂ) * ((conj (z-a i))⁻¹ - (conj z)⁻¹) := by
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hzsum, zero_mul, sub_zero]
    exact Finset.sum_congr rfl fun i hi => by rw [circleChargeField, if_pos (hr i hi)]
  rw [hfield]
  refine (norm_sum_le _ _).trans ?_
  rw [Finset.sum_div]
  apply Finset.sum_le_sum
  intro i hi
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
  calc
    _ ≤ |q i| * (2*‖a i‖/‖z‖^2) :=
      mul_le_mul_of_nonneg_left (inv_conj_sub_far_field_le (a i) z hz (ha i hi)) (abs_nonneg _)
    _ = _ := by ring

end
end Lemniscate22
#print axioms Lemniscate22.measurable_circleChargeField
#print axioms Lemniscate22.norm_circleChargeField_le
#print axioms Lemniscate22.signedCircleField_tail
