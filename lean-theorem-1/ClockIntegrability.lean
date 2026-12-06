import AngularClockIntegral
namespace Lemniscate22
noncomputable section
open MeasureTheory Set

theorem angular_integrand_measurable : Measurable angularIntegrand := by
  unfold angularIntegrand
  fun_prop

theorem angular_integrand_nonnegative {x : ℝ} (hx : 0≤x) (h : x^2≤5/2) :
    0 ≤ angularIntegrand x := by
  rcases hx.eq_or_lt with e|p
  · subst x
    simp [angularIntegrand]
  have L := sinc_lower_bounds p (by linarith) 5 (by decide)
  have D : 0 < Real.sin x/x := by linarith only [L.1,L.2,h]
  have hs : 0<Real.sin x := by
    simpa only [zero_mul] using (lt_div_iff₀ p).1 D
  have eq : angularIntegrand x = clockNumerator x / (Real.sin x/x) := by
    unfold angularIntegrand clockNumerator
    field_simp [p.ne',hs.ne']
  rw [eq]
  exact div_nonneg (clock_numerator_nonnegative p h) D.le

theorem angular_integrable {x : ℝ} (hx : 0≤x) (h : x^2≤5/2) :
    IntervalIntegrable angularIntegrand volume 0 x := by
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hx]
  have H := (continuous_clock_polynomial.intervalIntegrable (μ:=volume) 0 x)
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hx] at H
  apply H.mono' angular_integrand_measurable.aestronglyMeasurable
  filter_upwards [ae_restrict_mem (s := Set.Ioc 0 x) measurableSet_Ioc] with y hy
  have hy2 := (((sq_le_sq₀ hy.1.le hx).2 hy.2).trans h)
  rw [Real.norm_eq_abs,abs_of_nonneg (angular_integrand_nonnegative hy.1.le hy2)]
  exact polynomial_majorizes_angular_clock hy.1 hy2

theorem angular_clock_certified_polynomial {x : ℝ} (hx : 0≤x) (h : x^2≤5/2) :
    angularClock x ≤ Real.pi/2 * ∫ u in 0..x, polynomialClock u :=
  angular_clock_le_polynomial_integral hx h (angular_integrable hx h)

end
end Lemniscate22
#print axioms Lemniscate22.angular_clock_certified_polynomial
