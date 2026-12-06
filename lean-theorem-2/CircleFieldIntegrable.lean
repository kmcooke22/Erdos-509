import SignedCircleRadialFTC
import Mathlib.Analysis.SpecialFunctions.Pow.Integral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory Metric
noncomputable section

theorem chargeDot_abs_le (w u : ℂ) : |chargeDot w u| ≤ ‖w‖*‖u‖ := by
  have H : chargeDot w u = (w * conj u).re := by simp [chargeDot,mul_re]
  rw [H,← norm_conj u,← norm_mul]
  exact abs_re_le_norm _

theorem measurable_signedCircleField {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (r : ℝ) : Measurable (signedCircleField s a q r) := by
  unfold signedCircleField
  exact Finset.measurable_sum s fun i hi =>
    measurable_const.mul (measurable_circleChargeField (a i) r)

theorem norm_signedCircleField_bound {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) {r : ℝ} (hr : 0<r) (z : ℂ) :
    ‖signedCircleField s a q r z‖ ≤ ∑ i ∈ s, |q i| * r⁻¹ := by
  unfold signedCircleField
  refine (norm_sum_le _ _).trans ?_
  apply Finset.sum_le_sum
  intro i hi
  rw [norm_mul,Complex.norm_real,Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_left (norm_circleChargeField_le _ _ hr) (abs_nonneg _)

private theorem complex_radial_tail_integrable {S : ℝ} (hS : 0<S) :
    Integrable (fun z : ℂ => (Ioi S).indicator (fun t : ℝ => (t^3)⁻¹) ‖z‖) := by
  rw [integrable_fun_norm_addHaar volume,Complex.finrank_real_complex]
  refine IntegrableOn.congr_fun (f := (Ioi S).indicator (fun y : ℝ => y ^ (-2 : ℝ))) ?_ ?_ measurableSet_Ioi
  · refine ((integrableOn_Ioi_rpow_of_lt (a := (-2 : ℝ)) (by norm_num) hS).integrable_indicator
      measurableSet_Ioi).integrableOn
  · intro y hy
    have hy₀ : 0<y := hy
    simp only [Nat.reduceSub,pow_one]
    by_cases hyS : S<y
    · simp only [indicator_of_mem (mem_Ioi.mpr hyS),smul_eq_mul,Real.rpow_neg hy₀.le,
        Real.rpow_two]
      field_simp [hy₀.ne']
    · simp [indicator_of_notMem (show y ∉ Ioi S from hyS),smul_zero]

/-- A measurable function bounded locally and by inverse cubic decay at infinity
is integrable over the plane. -/
theorem complex_integrable_of_inverse_cube {f : ℂ → ℝ} (hf : Measurable f)
    {S D E : ℝ} (hS : 0<S) (hD : ∀ z, |f z| ≤ D)
    (hE : ∀ z, S<‖z‖ → |f z| ≤ E/‖z‖^3) : Integrable f := by
  let K : Set ℂ := closedBall 0 S
  let g : ℂ → ℝ := (fun z : ℂ => (Ioi S).indicator (fun t : ℝ => (t^3)⁻¹) ‖z‖)
  have hg : Integrable g := complex_radial_tail_integrable hS
  have hK : MeasurableSet K := measurableSet_closedBall
  have hc : Integrable (K.indicator fun _ => |D|) := by
    apply (integrable_indicator_iff hK).2
    exact integrableOn_const (measure_closedBall_lt_top (μ := volume) (x := (0 : ℂ)) (r := S)).ne
  apply Integrable.mono' (hc.add (hg.const_mul |E|)) hf.aestronglyMeasurable
  filter_upwards with z
  rw [Real.norm_eq_abs]
  change |f z| ≤ K.indicator (fun _ => |D|) z + |E| * g z
  by_cases hz : S<‖z‖
  · have hnk : z∉K := by simpa [K,mem_closedBall_zero_iff] using hz.not_ge
    rw [indicator_of_notMem hnk]
    simp only [g,indicator_of_mem (mem_Ioi.mpr hz),zero_add]
    rw [← div_eq_mul_inv]
    exact (hE z hz).trans (div_le_div_of_nonneg_right (le_abs_self _) (by positivity))
  · have hk : z∈K := by simpa [K,mem_closedBall_zero_iff] using le_of_not_gt hz
    rw [indicator_of_mem hk]
    simp [g,indicator_of_notMem (show ‖z‖ ∉ Ioi S from hz)]
    exact (hD z).trans (le_abs_self _)

end
end Lemniscate22
#print axioms Lemniscate22.complex_integrable_of_inverse_cube
