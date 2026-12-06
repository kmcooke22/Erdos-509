import LensClockInverse
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
namespace Lemniscate22
open Set MeasureTheory
noncomputable section

theorem angular_clock_hasDeriv {θ : ℝ} (h0 : 0<θ) (hπ : θ≤Real.pi/2) :
    HasDerivAt angularClock (Real.pi/2 * angularIntegrand θ) θ := by
  have sq : θ^2 ≤ 5/2 :=
    ((sq_le_sq₀ h0.le (by positivity [Real.pi_pos])).2 hπ).trans angular_half_pi_sq
  have hs : 0<Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith [Real.pi_pos])
  have C : ContinuousAt angularIntegrand θ := by
    unfold angularIntegrand
    fun_prop (disch := positivity)
  exact (intervalIntegral.integral_hasDerivAt_right (angular_integrable h0.le sq)
    angular_integrand_measurable.stronglyMeasurable.stronglyMeasurableAtFilter C).const_mul (Real.pi/2)

theorem lens_clock_substitution_differential {θ : ℝ} (h0 : 0<θ) (hπ : θ≤Real.pi/2) :
    (2*Real.pi/(lensPerimeter θ)^2) *
      (4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^3) = Real.pi/2*angularIntegrand θ := by
  have s : Real.sin θ≠0 := (Real.sin_pos_of_pos_of_lt_pi h0 (by linarith [Real.pi_pos])).ne'
  unfold lensPerimeter angularIntegrand
  field_simp [s,h0.ne']
  <;> ring

/-- Integration constant for the parametric lens-clock substitution. The
continuity premise at the degenerate lens only needs the filled-in value. -/
theorem angular_clock_eq_of_parametric {F : ℝ → ℝ}
    (hc : ContinuousOn F (Icc 0 (Real.pi/2))) (hz : F 0=0)
    (hF : ∀ θ ∈ Ioo 0 (Real.pi/2), HasDerivAt F
      ((2*Real.pi/(lensPerimeter θ)^2) *
        (4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^3)) θ) :
    ∀ θ ∈ Icc 0 (Real.pi/2), F θ=angularClock θ := by
  intro θ hθ
  let f : ℝ → ℝ := F-angularClock
  have hfc : ContinuousOn f (Icc 0 (Real.pi/2)) := hc.sub angular_clock_continuous
  have hd (z : ℝ) (hz : z∈Ioo 0 (Real.pi/2)) : HasDerivAt f 0 z := by
    have H := hF z hz
    rw [lens_clock_substitution_differential hz.1 hz.2.le] at H
    simpa only [sub_self] using H.sub (angular_clock_hasDeriv hz.1 hz.2.le)
  have A : MonotoneOn f (Icc 0 (Real.pi/2)) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) hfc ?_ ?_
    · intro x hx
      rw [interior_Icc] at hx
      exact (hd x hx).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      rw [(hd x hx).deriv]
  have B : AntitoneOn f (Icc 0 (Real.pi/2)) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) hfc ?_ ?_
    · intro x hx
      rw [interior_Icc] at hx
      exact (hd x hx).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [interior_Icc] at hx
      rw [(hd x hx).deriv]
  have hL : (0:ℝ)∈Icc 0 (Real.pi/2) := left_mem_Icc.mpr (by positivity [Real.pi_pos])
  have E : f θ=f 0 := le_antisymm (B hL hθ hθ.1) (A hL hθ hθ.1)
  change F θ-angularClock θ=F 0-angularClock 0 at E
  simp [hz,angularClock] at E
  unfold angularClock
  linarith only [E]

end
end Lemniscate22
#print axioms Lemniscate22.angular_clock_eq_of_parametric
