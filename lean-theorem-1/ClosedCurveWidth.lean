import ClosedCurveProjectedVariation
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Complex.RealDeriv

namespace Lemniscate22
open Set MeasureTheory Complex
noncomputable section

/-- Integrated width of a closed trace is at most its arc length. The given
profile can be any continuous lower bound on the width attained on the trace. -/
theorem closed_curve_width_integral_le_length {a b : ℝ} (hab : a ≤ b)
    {γ v : ℝ → ℂ} (hderiv : ∀ x, HasDerivAt γ (v x) x) (hv : Continuous v)
    (hclosed : γ a = γ b) {W : ℝ → ℝ} (hW : Continuous W)
    (hsupport : ∀ θ ∈ Icc (0:ℝ) Real.pi, ∃ s ∈ Icc a b, ∃ t ∈ Icc a b,
      W θ ≤ |(γ t * Complex.exp ((θ:ℂ)*I)).re -
        (γ s * Complex.exp ((θ:ℂ)*I)).re|) :
    (∫ θ in (0:ℝ)..Real.pi, W θ) ≤ ∫ x in a..b, ‖v x‖ := by
  let F : ℝ → ℝ → ℝ := fun θ x => |(v x * Complex.exp ((θ:ℂ)*I)).re|
  have hE : Continuous (fun θ : ℝ => Complex.exp ((θ:ℂ)*I)) :=
    Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)
  have hF : Continuous (Function.uncurry F) :=
    (Complex.continuous_re.comp ((hv.comp continuous_snd).mul
      (hE.comp continuous_fst))).abs
  have hG θ : Continuous (F θ) := hF.comp (continuous_const.prodMk continuous_id)
  have hH (x : ℝ) : Continuous (fun θ => F θ x) :=
    hF.comp (continuous_id.prodMk continuous_const)
  have hpos : (0:ℝ) ≤ Real.pi := Real.pi_pos.le
  have hswap :
      (∫ θ in (0:ℝ)..Real.pi, ∫ x in a..b, F θ x) =
        ∫ x in a..b, ∫ θ in (0:ℝ)..Real.pi, F θ x := by
    simp only [intervalIntegral.integral_of_le hpos, intervalIntegral.integral_of_le hab]
    apply integral_integral_swap
    rw [Measure.prod_restrict]
    exact (hF.continuousOn.integrableOn_compact (μ := volume.prod volume)
      (isCompact_Icc.prod isCompact_Icc)).mono_set
        (Set.prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
  have hcont : Continuous (fun θ => ∫ x in a..b, F θ x) := by
    exact intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
      hF a b
  have hpoint θ (hθ : θ ∈ Icc (0:ℝ) Real.pi) :
      2 * W θ ≤ ∫ x in a..b, F θ x := by
    obtain ⟨s, hs, t, ht, hst⟩ := hsupport θ hθ
    have D (x : ℝ) : HasDerivAt (fun y => (γ y * Complex.exp ((θ:ℂ)*I)).re)
        ((v x * Complex.exp ((θ:ℂ)*I)).re) x :=
      Complex.reCLM.hasFDerivAt.comp_hasDerivAt x ((hderiv x).mul_const _)
    have C : Continuous (fun y => (v y * Complex.exp ((θ:ℂ)*I)).re) :=
      Complex.continuous_re.comp (hv.mul continuous_const)
    have Z := closed_scalar_double_oscillation_le hs ht D C
      (congrArg (fun z : ℂ => (z * Complex.exp ((θ:ℂ)*I)).re) hclosed)
    exact (mul_le_mul_of_nonneg_left hst (by norm_num)).trans Z
  have M := intervalIntegral.integral_mono_on (μ := volume) hpos ((continuous_const.mul hW).intervalIntegrable _ _)
    (hcont.intervalIntegrable _ _) hpoint
  change (∫ θ in (0:ℝ)..Real.pi, 2 * W θ) ≤ (∫ θ in (0:ℝ)..Real.pi, ∫ x in a..b, F θ x) at M
  rw [intervalIntegral.integral_const_mul, hswap] at M
  simp_rw [show ∀ x, (∫ θ in (0:ℝ)..Real.pi, F θ x) = 2 * ‖v x‖ from
    fun x => integral_abs_real_projection (v x), intervalIntegral.integral_const_mul] at M
  linarith

end
end Lemniscate22
#print axioms Lemniscate22.closed_curve_width_integral_le_length
