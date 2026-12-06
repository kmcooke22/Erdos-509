import PolynomialExteriorEnergy
import ExteriorCollarPadding
import ExteriorCollarBallGrowth

namespace Lemniscate22
open Set Metric MeasureTheory Complex Filter Polynomial Bornology
open scoped Topology Polynomial

/-- Lemma 13 for the normalized polynomial lemniscate, reduced to the
single exterior inverse-distortion bound. No energy or radius premise. -/
theorem polynomial_exterior_radius_with_distortion {P : ℂ[X]} {F G : ℂ → ℂ} {c v : ℝ}
    (hc : c ≠ 0) (hv : 0 < v) (hd : 0 < P.natDegree)
    (hF : BijOn F unitExterior {z : ℂ | v < ‖P.eval ((c:ℂ)*z)‖})
    (hFa : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hP : ∀ w∈unitExterior, P.eval ((c:ℂ)*F w) = (v:ℂ)*w^P.natDegree)
    (hInf : Tendsto (fun z => F z/z) (cobounded ℂ) (𝓝 1))
    {r : ℂ → ℝ} (hr : Continuous r)
    (hR : ∀ z : ℂ, ∀ t : ℝ, 1 ≤ t → (r z ≤ t ↔ ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree))
    (hG : ∀ z, 1 < r z → ‖G z‖ = r z)
    (hD : ∀ z, 1 < r z →
      DifferentiableAt ℝ G z ∧ (1-(r z)⁻¹^2)*‖fderiv ℝ G z‖ ≤ 1)
    {s : ℝ} (hs : 1 < s)
    (hN : {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v}.Nonempty) :
    ∃ u : ℂ, {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v} ⊆
      closedBall u (2-s⁻¹ + Real.sqrt
        ((1-(volume {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v}).toReal/Real.pi)
          * Real.artanh ((s⁻¹)^2))) := by
  obtain ⟨b,hb,hE⟩ := polynomial_exterior_energy hc hv hd hF hFa hP hInf
  have hC : ContinuousOn F (sphere 0 s) := by
    intro w hw
    have H : w ∈ unitExterior := by
      change 1<‖w‖
      rwa [mem_sphere_zero_iff_norm.mp hw]
    exact (hFa w H).continuousAt.continuousWithinAt
  have hS : (sphere (0:ℂ) s).Nonempty := by
    refine ⟨s,?_⟩
    rw [mem_sphere_zero_iff_norm,Complex.norm_of_nonneg ((zero_lt_one.trans hs).le)]
  obtain ⟨u,R,_,hCov,hMin⟩ := exists_smallest_closedBall
    ((isCompact_sphere _ _).image_of_continuousOn hC) (hS.image F)
  have hRbound := exterior_circle_radius F hs hC u hCov hMin (b 0) (fun n => b (n+1)) hE hb
  rw [polynomial_exterior_collar_circle_image hv hs hd hF hP] at hCov
  have houter := polynomial_level_cover_set hd hc u hCov
  let K := {z : ℂ | ‖P.eval ((c:ℂ)*z)‖ ≤ v}
  have hK : IsCompact K :=
    (Homeomorph.mulLeft₀ (c:ℂ) (Complex.ofReal_ne_zero.mpr hc)).isCompact_preimage.mpr
      (isCompact_polynomial_norm_sublevel P hd _)
  have hPos : 0 < s+s⁻¹-2 := by
    have hp := zero_lt_one.trans hs
    have H : s+s⁻¹-2 = (s-1)^2/s := by field_simp; ring
    rw [H]
    exact div_pos (sq_pos_of_pos (sub_pos.mpr hs)) hp
  have hThick (x : ℂ) (hx : x ∈ K) (y : ℂ) (hy : dist y x < s+s⁻¹-2) :
      ‖P.eval ((c:ℂ)*y)‖ ≤ v*s^P.natDegree := by
    apply (hR y s hs.le).mp
    apply exterior_collar_padding hr hG hD _ hs hy
    apply (hR x 1 le_rfl).mpr
    simpa [K] using hx
  have hPad := enclosingRadius_grows_with_collar hK hN hPos u hThick houter
  refine ⟨u,?_⟩
  intro x hx
  obtain ⟨_,_,_,hxbound⟩ := enclosingRadiusAt_attained hK hN u
  apply mem_closedBall.mpr
  have H := hxbound x hx
  linarith

end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_radius_with_distortion
