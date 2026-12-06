import ExteriorPhysicalLogSign
import ExteriorLogContourAreaIdentity
import ExteriorDividedDifferenceLog

set_option maxHeartbeats 1000000

namespace Lemniscate22
open Set Metric Complex Filter Bornology
open scoped Topology ComplexConjugate

/-- The one-point logarithmic test curve has nonnegative signed area. -/
theorem exterior_log_loop {F : ℂ → ℂ} (hinj : InjOn F unitExterior)
    (hF : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hInf : Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1))
    {s : ℝ} (hs : 1 < s) {z : ℂ} (hz : s < ‖z‖)
    {L : ℂ → ℂ} (hLd : DifferentiableOn ℂ L (ball 0 1))
    (hLe : ∀ w : ℂ, 1 < ‖w‖ → w ≠ z →
        Complex.exp (L w⁻¹) = (F w-F z)/(w-z)) :
    let w (θ : ℝ) := circleMap 0 s θ
    let Q (θ : ℝ) := L (w θ)⁻¹ + Complex.log (1-w θ/z)
    let V (θ : ℝ) := w θ*I*deriv F (w θ)/(F (w θ)-F z)
    (∀ θ : ℝ, HasDerivAt Q (V θ) θ) ∧ Continuous V ∧
    0 ≤ (I⁻¹ * ∫ θ in (0:ℝ)..2*Real.pi, conj (Q θ)*V θ).re := by
  intro w Q V
  let γ (θ : ℝ) := F (w θ)-F z
  have hz0 : z ≠ 0 := norm_ne_zero_iff.mp (zero_lt_one.trans (hs.trans hz)).ne'
  have hR (θ : ℝ) : ‖w θ‖ = s := by
    dsimp [w]
    rw [norm_circleMap_zero,abs_of_pos (zero_lt_one.trans hs)]
  have hw (θ : ℝ) : 1 < ‖w θ‖ := by rwa [hR]
  have hne (θ : ℝ) : w θ ≠ z := by
    intro h
    apply hz.ne
    rw [← h,hR]
  have hγ₀ (θ : ℝ) : γ θ ≠ 0 := sub_ne_zero.mpr
    (fun h => hne θ (hinj (hw θ) (hs.trans hz) h))
  have hp (θ : ℝ) : 1-w θ/z ∈ slitPlane := by
    rw [sub_eq_add_neg]
    apply mem_slitPlane_of_norm_lt_one
    change ‖-(w θ/z)‖ < 1
    rw [norm_neg,norm_div,hR]
    exact (div_lt_one (zero_lt_one.trans (hs.trans hz))).mpr hz
  have he (θ : ℝ) : Complex.exp (Q θ) = γ θ / (-z) := by
    dsimp [Q,γ]
    rw [Complex.exp_add,hLe _ (hw θ) (hne θ),Complex.exp_log (slitPlane_ne_zero (hp θ))]
    field_simp [hz0,sub_ne_zero.mpr (hne θ)]
    ring
  have hwd (θ : ℝ) : HasDerivAt w (w θ*I) θ := by simpa [w] using hasDerivAt_circleMap 0 s θ
  have hFd (θ : ℝ) : HasDerivAt γ (w θ*I*deriv F (w θ)) θ := by
    have H₀ := (hF (w θ) (hw θ)).differentiableAt.hasDerivAt.hasFDerivAt.restrictScalars ℝ
    have H := (H₀.comp_hasDerivAt θ (hwd θ)).sub_const (F z)
    simpa [γ,Function.comp_def,smul_eq_mul,mul_comm,mul_left_comm,mul_assoc] using H
  have hγ : Continuous γ := continuous_iff_continuousAt.mpr (fun θ => (hFd θ).continuousAt)
  have hDFc : ContinuousOn (deriv F) unitExterior := by
    have H : AnalyticOnNhd ℂ F unitExterior := hF
    exact H.deriv.continuousOn
  have hwc : Continuous w := continuous_circleMap 0 s
  have hVc : Continuous V := (((hwc.mul continuous_const).mul
    (hDFc.comp_continuous hwc hw))).div hγ hγ₀
  have hQV (θ : ℝ) : HasDerivAt Q (V θ) θ := by
    have hr : (w θ)⁻¹ ∈ ball (0:ℂ) 1 := by
      rw [mem_ball_zero_iff,norm_inv]
      exact inv_lt_one_of_one_lt₀ (hw θ)
    have hv0 : w θ ≠ 0 := norm_pos_iff.mp (zero_lt_one.trans (hw θ))
    have hA : DifferentiableAt ℂ (fun u => L u⁻¹) (w θ) :=
      (hLd.differentiableAt (isOpen_ball.mem_nhds hr)).comp (w θ) (differentiableAt_id.inv hv0)
    have hl : DifferentiableAt ℂ (fun u : ℂ => 1-u/z) (w θ) :=
      (differentiableAt_const (1:ℂ)).sub (differentiableAt_id.div_const z)
    have hB : DifferentiableAt ℂ (fun u => Complex.log (1-u/z)) (w θ) := by
      have houter : DifferentiableAt ℂ Complex.log ((fun u : ℂ => 1-u/z) (w θ)) :=
        Complex.differentiableAt_log (hp θ)
      simpa only [Function.comp_def] using houter.comp (w θ) hl
    have hC : DifferentiableAt ℝ Q θ :=
      (((hA.add hB).restrictScalars ℝ).comp θ (hwd θ).differentiableAt)
    have hd := hC.hasDerivAt
    have hD := hd.cexp
    have hE := (hFd θ).div_const (-z)
    have H := (hD.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => (he u).symm)).unique hE
    rw [he] at H
    have hres : deriv Q θ = V θ := by
      dsimp [V]
      apply (eq_div_iff (hγ₀ θ)).mpr
      field_simp [hz0] at H
      linear_combination -H
    rwa [hres] at hd
  refine ⟨hQV,hVc,?_⟩
  have hClose : Q 0=Q (2*Real.pi) := by
    have H := periodic_circleMap 0 s (0:ℝ)
    rw [zero_add] at H
    simp only [Q,w,H]
  have hArea := exterior_log_contour_area_identity (neg_ne_zero.mpr hz0)
    hγ hγ₀ hQV hVc he hClose
  rw [hArea]
  have H := exterior_physical_log_sign hinj hF hInf hs hz
  change 0 ≤ (I⁻¹ * ∫ θ in (0:ℝ)..2*Real.pi, V θ*(Real.log ‖γ θ‖:ℂ)).re at H
  let Y := ∫ θ in (0:ℝ)..2*Real.pi, V θ*(Real.log ‖γ θ‖:ℂ)
  change 0 ≤ (I⁻¹ * (2*Y)).re
  rw [show I⁻¹ * (2*Y) = 2*(I⁻¹*Y) by ring, Complex.mul_re]
  change 0 ≤ 2*(I⁻¹*Y).re - 0*(I⁻¹*Y).im
  simpa only [zero_mul,sub_zero] using mul_nonneg (by norm_num : (0:ℝ) ≤ 2) H

end Lemniscate22
#print axioms Lemniscate22.exterior_log_loop
