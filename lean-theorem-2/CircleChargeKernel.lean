import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage

namespace Lemniscate22
open Set Complex Real Filter Metric

noncomputable section

def circleChargeLogPotential (b : ℂ) (r : ℝ) (z : ℂ) : ℝ :=
  Real.log (max r ‖z-b‖)

/-- The exact truncated logarithmic potential of a circular charge. -/
theorem circleAverage_log_norm_sub_eq_charge (b z : ℂ) {r : ℝ} (hr : 0<r) :
    circleAverage (fun w : ℂ => Real.log ‖w-b‖) z r =
      circleChargeLogPotential b r z := by
  rw [circleAverage_log_norm_sub_const_eq_log_radius_add_posLog hr.ne',
    Real.posLog_eq_log_max_one (by positivity),circleChargeLogPotential,
    ← Real.log_mul hr.ne' (by positivity : (max (1:ℝ) (r⁻¹*‖z-b‖)) ≠ 0)]
  congr 1
  rw [mul_max_of_nonneg _ _ hr.le,mul_one,← mul_assoc,mul_inv_cancel₀ hr.ne',one_mul]

theorem continuous_circleChargeLogPotential (b : ℂ) {r : ℝ} (hr : 0<r) :
    Continuous (circleChargeLogPotential b r) := by
  apply Real.continuousOn_log.comp_continuous
    (continuous_const.max (continuous_id.sub continuous_const).norm)
  intro z
  exact (hr.trans_le (le_max_left _ _)).ne'

def circleChargeInteraction (a b : ℂ) (r : ℝ) : ℝ :=
  circleAverage (circleChargeLogPotential b r) a r

/-- Self interaction is precisely the logarithm of the circle radius. -/
theorem circleChargeInteraction_self (a : ℂ) {r : ℝ} (hr : 0<r) :
    circleChargeInteraction a a r = Real.log r := by
  unfold circleChargeInteraction
  rw [← circleAverage_const (Real.log r) a r]
  apply circleAverage_congr_sphere
  intro z hz
  unfold circleChargeLogPotential
  have H : ‖z-a‖ = r := by
    simpa only [dist_eq_norm,abs_of_pos hr] using mem_sphere.mp hz
  rw [H,max_self]

/-- Averaging both charges never reduces the raw logarithmic kernel.
This controls off-diagonal terms without requiring separated atoms. -/
theorem log_norm_sub_le_circleChargeInteraction {a b : ℂ} (hab : a≠b)
    {r : ℝ} (hr : 0<r) :
    Real.log ‖a-b‖ ≤ circleChargeInteraction a b r := by
  let f (x : ℂ) := if x=b then Real.log r else Real.log ‖x-b‖
  have hcod : (fun x : ℂ => Real.log ‖x-b‖) =ᶠ[codiscreteWithin (sphere a |r|)] f := by
    have H : {x : ℂ | x ≠ b} ∈ codiscreteWithin (sphere a |r|) := by
      apply codiscreteWithin_iff_locallyFiniteComplementWithin.mpr
      intro z hz
      refine ⟨univ,Filter.univ_mem,?_⟩
      exact (finite_singleton b).subset (by simp)
    filter_upwards [H] with x hx
    exact (if_neg hx).symm
  have hfi : CircleIntegrable f a r :=
    (circleIntegrable_log_norm_sub_const r).congr_codiscreteWithin hcod
  have hgi : CircleIntegrable (circleChargeLogPotential b r) a r :=
    (continuous_circleChargeLogPotential b hr).continuousOn.circleIntegrable hr.le
  have hmono : circleAverage f a r ≤ circleChargeInteraction a b r := by
    apply circleAverage_mono hfi hgi
    intro x _
    by_cases hx : x=b
    · simp [f,hx,circleChargeLogPotential,hr.le]
    · rw [show f x = Real.log ‖x-b‖ by exact if_neg hx,circleChargeLogPotential]
      exact Real.log_le_log (norm_pos_iff.mpr (sub_ne_zero.mpr hx)) (le_max_right _ _)
  rw [← circleAverage_congr_codiscreteWithin hcod hr.ne',circleAverage_log_norm_sub_eq_charge b a hr] at hmono
  exact (Real.log_le_log (norm_pos_iff.mpr (sub_ne_zero.mpr hab)) (le_max_right _ _)).trans hmono

end
end Lemniscate22
#print axioms Lemniscate22.circleAverage_log_norm_sub_eq_charge
#print axioms Lemniscate22.log_norm_sub_le_circleChargeInteraction
