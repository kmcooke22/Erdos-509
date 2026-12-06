import PolynomialNormalizedExteriorCollar
import ExteriorInverseDistortion
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

namespace Lemniscate22
open Set Metric Polynomial Complex Filter
open scoped Topology Polynomial

/-- The continuous polynomial radius is the modulus of the inverse map
on the exterior, and the Grunsky lower bound transfers to that inverse. -/
theorem polynomial_exterior_radius_coordinate {P : ℂ[X]} {F : ℂ → ℂ} {c v : ℝ}
    (hv : 0 < v) (hd : 0 < P.natDegree)
    (hF : BijOn F unitExterior {z : ℂ | v < ‖P.eval ((c:ℂ)*z)‖})
    (hFa : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hP : ∀ w∈unitExterior, P.eval ((c:ℂ)*F w) = (v:ℂ)*w^P.natDegree)
    (hFd : ∀ w∈unitExterior, 1-‖w‖⁻¹^2 ≤ ‖deriv F w‖) :
    ∃ r : ℂ → ℝ, ∃ G : ℂ → ℂ, Continuous r ∧
      (∀ z : ℂ, ∀ t : ℝ, 1 ≤ t → (r z ≤ t ↔ ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree)) ∧
      (∀ z, 1 < r z → ‖G z‖ = r z) ∧
      (∀ z, 1 < r z → DifferentiableAt ℝ G z ∧ (1-(r z)⁻¹^2)*‖fderiv ℝ G z‖ ≤ 1) := by
  let r (z : ℂ) := (‖P.eval ((c:ℂ)*z)‖/v)^((P.natDegree:ℝ)⁻¹)
  have hr : Continuous r := (Real.continuous_rpow_const (by positivity)).comp
    ((P.continuous.comp (continuous_const.mul continuous_id)).norm.div_const v)
  have hr₀ (z : ℂ) : 0 ≤ r z := Real.rpow_nonneg (div_nonneg (norm_nonneg _) hv.le) _
  have hrPow (z : ℂ) : r z^P.natDegree = ‖P.eval ((c:ℂ)*z)‖/v :=
    Real.rpow_inv_natCast_pow (div_nonneg (norm_nonneg _) hv.le) hd.ne'
  have hrCmp (z : ℂ) (t : ℝ) (ht : 1 ≤ t) :
      r z ≤ t ↔ ‖P.eval ((c:ℂ)*z)‖ ≤ v*t^P.natDegree := by
    rw [mul_comm v,← div_le_iff₀ hv,← hrPow]
    exact (pow_le_pow_iff_left₀ (hr₀ z) (zero_le_one.trans ht) hd.ne').symm
  let G := Function.invFunOn F unitExterior
  obtain ⟨hGF,hFG⟩ := hF.invOn_invFunOn
  have hGmap := hF.surjOn.mapsTo_invFunOn
  have hΩ (z : ℂ) : 1 < r z ↔ z ∈ {z : ℂ | v < ‖P.eval ((c:ℂ)*z)‖} := by
    simpa only [not_le,one_pow,mul_one,mem_ofPred_eq] using not_congr (hrCmp z 1 le_rfl)
  have hG (z : ℂ) (hz : 1 < r z) : ‖G z‖ = r z := by
    have hT := congrArg norm (hP (G z) (hGmap ((hΩ z).mp hz)))
    rw [hFG ((hΩ z).mp hz),norm_mul,norm_pow,Complex.norm_of_nonneg hv.le] at hT
    apply (pow_left_inj₀ (norm_nonneg _) (hr₀ _) hd.ne').mp
    rw [hrPow,hT,mul_comm v,mul_div_cancel_right₀ _ hv.ne']
  have hGa (z : ℂ) (hz : 1 < r z) : DifferentiableAt ℂ G z := by
    let w := G z
    have hw := hGmap ((hΩ z).mp hz)
    have hww : 1 < ‖w‖ := hw
    have hpos : 0 < 1-‖w‖⁻¹^2 := by
      have H := inv_lt_one_of_one_lt₀ hww
      have H₀ : 0 ≤ ‖w‖⁻¹ := inv_nonneg.mpr (norm_nonneg _)
      nlinarith [mul_pos (sub_pos.mpr H) (by linarith : 0 < 1+‖w‖⁻¹)]
    have hne : deriv F w ≠ 0 := norm_ne_zero_iff.mp (hpos.trans_le (hFd w hw)).ne'
    let H := (hFa w hw).hasStrictDerivAt
    have he : F w = z := hFG ((hΩ z).mp hz)
    have hh : H.localInverse F _ w hne (F w) = w := by
      have hh' := mem_of_mem_nhds (H.eventually_left_inverse hne)
      exact hh'
    have hExt : unitExterior ∈ 𝓝 w := (isOpen_lt continuous_const continuous_norm).mem_nhds hww
    have hLin : ∀ᶠ q in 𝓝 (F w), H.localInverse F _ w hne q ∈ unitExterior := by
      have hc := (H.to_localInverse hne).hasDerivAt.continuousAt.tendsto
      rw [hh] at hc
      exact hc.eventually hExt
    have hEq : H.localInverse F _ w hne =ᶠ[𝓝 (F w)] G := by
      filter_upwards [H.eventually_right_inverse hne,hLin] with q hq hqw
      have E := hGF hqw
      change G (F (H.localInverse F _ w hne q)) = H.localInverse F _ w hne q at E
      rw [hq] at E
      exact E.symm
    rw [← he]
    exact (H.to_localInverse hne).hasDerivAt.differentiableAt.congr_of_eventuallyEq hEq.symm
  refine ⟨r,G,hr,hrCmp,hG,?_⟩
  exact exterior_inverse_distortion hr hG (fun z hz => hFG ((hΩ z).mp hz)) hGa
    (fun w hw => (hFa w hw).differentiableAt) hFd

end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_radius_coordinate
