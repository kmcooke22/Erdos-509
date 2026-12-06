import PolynomialExteriorArea
import ExteriorBoundaryEnergy

namespace Lemniscate22
open Set Metric MeasureTheory Complex Filter Polynomial Bornology
open scoped Topology Polynomial

/-- The actual Laurent coefficient energy equals the area deficit of
the limiting normalized polynomial lemniscate. -/
theorem polynomial_exterior_energy {P : ℂ[X]} {F : ℂ → ℂ} {c v : ℝ}
    (hc : c ≠ 0) (hv : 0 < v) (hd : 0 < P.natDegree)
    (hF : BijOn F unitExterior {z : ℂ | v < ‖P.eval ((c:ℂ)*z)‖})
    (hFa : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hP : ∀ w∈unitExterior, P.eval ((c:ℂ)*F w) = (v:ℂ)*w^P.natDegree)
    (hInf : Tendsto (fun z => F z/z) (cobounded ℂ) (𝓝 1)) :
    ∃ b : ℕ → ℂ,
      (∀ w : ℂ, 1 < ‖w‖ →
        HasSum (fun n : ℕ => b (n+1) * (w⁻¹)^(n+1)) (F w-w-b 0)) ∧
      HasSum (fun n : ℕ => (n+1:ℕ) * ‖b (n+1)‖^2)
        (1 - (volume {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v}).toReal/Real.pi) := by
  obtain ⟨b,hb,hS,hArea⟩ := polynomial_exterior_area hc hv hd hF hFa hP hInf
  let Q := P.comp (C (c:ℂ)*X)
  have hQdeg : Q.natDegree = P.natDegree := by
    simp [Q,natDegree_comp,natDegree_C_mul_X _ (Complex.ofReal_ne_zero.mpr hc)]
  have hQeval (z : ℂ) : Q.eval z = P.eval ((c:ℂ)*z) := by simp [Q]
  let A (t : ℝ) := (volume {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree}).toReal
  have hA : Continuous A := by
    have H := (continuous_polynomial_sublevel_real_area Q (hQdeg.symm ▸ hd)).comp
      (continuous_const (y := v) |>.mul (continuous_pow P.natDegree))
    simpa [A,Function.comp_def,hQeval] using H
  have H := exterior_boundary_energy A (fun n => (n:ℝ)*‖b n‖^2) hA.continuousAt
    (fun n => by positivity) hS hArea
  have T := (hasSum_nat_add_iff' 1).mpr H
  refine ⟨b,hb,?_⟩
  simpa only [A,one_pow,mul_one,Finset.sum_range_one,Nat.cast_zero,zero_mul,sub_zero] using T

end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_energy
