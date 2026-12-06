import ConvexRadialLoop
import ConvexCurveDirectionalVariation
import LipschitzCurveArclength
import PolynomialFavardFromCauchy

namespace Lemniscate22
open Set MeasureTheory Complex Function
open scoped ENNReal NNReal

noncomputable section

theorem norm_planeProjection_le (θ : ℝ) (z : ℂ) : ‖planeProjection θ z‖ ≤ ‖z‖ := by
  change |(z * Complex.exp ((θ:ℂ)*I)).re| ≤ ‖z‖
  calc
    _ ≤ ‖z * Complex.exp ((θ:ℂ)*I)‖ := Complex.abs_re_le_norm _
    _ = ‖z‖ := by rw [norm_mul]; simp [Complex.norm_exp,Complex.mul_re]

theorem planeProjection_lipschitz (θ : ℝ) : LipschitzWith 1 (planeProjection θ) := by
  apply LipschitzWith.of_dist_le_mul
  intro z w
  rw [NNReal.coe_one,one_mul,dist_eq_norm,dist_eq_norm,← map_sub]
  exact norm_planeProjection_le _ _

theorem convex_cauchy_width_law : ConvexCauchyWidthLaw := by
  intro K hK hc hI
  obtain ⟨γ,⟨L,hL⟩,hper,hclosed,hinj,hfr⟩ :=
    convex_frontier_lipschitz_loop hK hc hI
  have hp₀ : 0 < Real.pi := Real.pi_pos
  have hp : -Real.pi < Real.pi := by linarith
  have hab : -Real.pi + 2*Real.pi = Real.pi := by ring
  have hT : 0 < 2*Real.pi := by positivity
  have hR : range γ = frontier K := by
    rw [← hper.image_Ioc hT (-Real.pi),hab]
    exact hfr
  have length := complex_closed_curve_hausdorff_eq_lipschitz_speed hp hL hclosed hinj
  rw [hfr] at length
  have nonneg_length : 0 ≤ ∫ t in -Real.pi..Real.pi, ‖deriv γ t‖ :=
    intervalIntegral.integral_nonneg hp.le (fun _ _ => norm_nonneg _)
  refine ⟨by rw [length]; exact ENNReal.ofReal_ne_top,?_⟩
  rw [length,ENNReal.toReal_ofReal nonneg_length]
  let F (θ t : ℝ) := |planeProjection θ (deriv γ t)|
  let μ : Measure ℝ := volume.restrict (Ioc 0 Real.pi)
  let ν : Measure ℝ := volume.restrict (Ioc (-Real.pi) Real.pi)
  letI : IsFiniteMeasure μ := ⟨by rw [show μ=volume.restrict (Ioc 0 Real.pi) from rfl,
    Measure.restrict_apply_univ]; simp [Real.volume_Ioc]⟩
  letI : IsFiniteMeasure ν := ⟨by rw [show ν=volume.restrict (Ioc (-Real.pi) Real.pi) from rfl,
    Measure.restrict_apply_univ]; simp [Real.volume_Ioc]⟩
  have hmeas : Measurable (Function.uncurry F) := (
    continuous_planeProjection.measurable.comp
      (measurable_fst.prodMk ((measurable_deriv γ).comp measurable_snd))).abs
  have hF : Integrable (Function.uncurry F) (μ.prod ν) := by
    apply (integrable_const (L:ℝ)).mono' hmeas.aestronglyMeasurable
    exact Filter.Eventually.of_forall fun p => by
      change ‖|planeProjection p.1 (deriv γ p.2)|‖ ≤ (L:ℝ)
      rw [Real.norm_eq_abs,abs_abs]
      exact (norm_planeProjection_le p.1 _).trans (norm_deriv_le_of_lipschitz hL)
  have H := integral_integral_swap hF
  change (∫ θ in Ioc (0:ℝ) Real.pi, ∫ t in Ioc (-Real.pi) Real.pi, F θ t) =
    ∫ t in Ioc (-Real.pi) Real.pi, ∫ θ in Ioc (0:ℝ) Real.pi, F θ t at H
  simp_rw [← intervalIntegral.integral_of_le hp.le,
    ← intervalIntegral.integral_of_le hp₀.le] at H
  have hD (θ : ℝ) :
      (∫ t in -Real.pi..Real.pi, F θ t) = 2*planarWidth K θ := by
    have A := convex_curve_integral_abs_deriv_eq_two_width hK hc hI hT hper
      (show InjOn γ (Ioc (-Real.pi) (-Real.pi+2*Real.pi)) by rw [hab]; exact hinj)
      hR θ (by simpa only [one_mul,Function.comp_def] using (planeProjection_lipschitz θ).comp hL) (-Real.pi)
    rw [hab] at A
    have H : (∫ t in -Real.pi..Real.pi, F θ t) =
        ∫ t in -Real.pi..Real.pi, |deriv (fun u => planeProjection θ (γ u)) t| := by
      apply intervalIntegral.integral_congr_ae
      filter_upwards [hL.ae_differentiableAt (μ := volume)] with t ht _
      have hDer : HasDerivAt (fun t => (γ t * Complex.exp ((θ:ℂ)*I)).re)
          ((deriv γ t * Complex.exp ((θ:ℂ)*I)).re) t :=
        Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (ht.hasDerivAt.mul_const _)
      change F θ t = |deriv (fun u => (γ u * Complex.exp ((θ:ℂ)*I)).re) t|
      rw [hDer.deriv]
      rfl
    exact H.trans A
  have hKern (t : ℝ) : (∫ θ in (0:ℝ)..Real.pi, F θ t) = 2*‖deriv γ t‖ :=
    integral_abs_real_projection (deriv γ t)
  simp_rw [hD,hKern,intervalIntegral.integral_const_mul] at H
  linarith

end
end Lemniscate22
#print axioms Lemniscate22.convex_cauchy_width_law
