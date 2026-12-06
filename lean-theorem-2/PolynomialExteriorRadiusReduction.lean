import PolynomialExteriorRadiusWithDistortion
import PolynomialExteriorRadiusCoordinate

namespace Lemniscate22
open Set Metric MeasureTheory Complex Filter Polynomial Bornology
open scoped Topology Polynomial

/-- The sole remaining exterior analytic input to Lemma 13, formulated
independently of the polynomial and its covering geometry. -/
def ExteriorSharpDistortion : Prop :=
  ∀ F : ℂ → ℂ, InjOn F unitExterior →
    (∀ w∈unitExterior, AnalyticAt ℂ F w) →
    Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1) →
    ∀ w∈unitExterior, 1-‖w‖⁻¹^2 ≤ ‖deriv F w‖

theorem polynomial_exterior_radius_reduction (hDist : ExteriorSharpDistortion)
    {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u})
    {s : ℝ} (hs : 1<s) :
    let c := v ^ ((P.natDegree:ℝ)⁻¹)
    let E := {z : ℂ | ‖P.eval ((c:ℂ)*z)‖≤v}
    ∃ a : ℂ, E ⊆ closedBall a
      (2-s⁻¹ + Real.sqrt ((1-(volume E).toReal/Real.pi) * Real.artanh ((s⁻¹)^2))) := by
  intro c E
  obtain ⟨F,hF,hFa,hP,hInf⟩ := normalized_polynomial_exterior_collar hm hd hu huv hK
  have hv := hu.trans_lt huv
  have hc : 0 < c := Real.rpow_pos_of_pos hv _
  obtain ⟨r,G,hr,hR,hG,hD⟩ :=
    polynomial_exterior_radius_coordinate hv hd hF hFa hP (hDist F hF.injOn hFa hInf)
  refine polynomial_exterior_radius_with_distortion hc.ne' hv hd hF hFa hP hInf hr hR hG hD hs ?_
  obtain ⟨z,hz⟩ := hK.nonempty
  refine ⟨(c:ℂ)⁻¹*z,?_⟩
  change ‖P.eval ((c:ℂ)*((c:ℂ)⁻¹*z))‖ ≤ v
  rw [← mul_assoc,mul_inv_cancel₀ (Complex.ofReal_ne_zero.mpr hc.ne'),one_mul]
  exact (show ‖P.eval z‖ ≤ u from hz).trans huv.le

end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_radius_reduction
