import ExteriorLogWindingNonneg
import ExteriorLaurentRegularPart
import Mathlib.Analysis.Complex.TaylorSeries

namespace Lemniscate22
open Set Metric Complex Filter Bornology MeasureTheory
open scoped Topology
open Uniformization

/-- Every exterior univalent contour has nonnegative physical log
energy relative to a point on any strictly larger exterior contour. -/
theorem exterior_physical_log_sign {F : ℂ → ℂ} (hinj : InjOn F unitExterior)
    (hF : ∀ w∈unitExterior, AnalyticAt ℂ F w)
    (hInf : Tendsto (fun w => F w/w) (cobounded ℂ) (𝓝 1))
    {s : ℝ} (hs : 1 < s) {z : ℂ} (hz : s < ‖z‖) :
    let w (θ : ℝ) := circleMap 0 s θ
    let γ (θ : ℝ) := F (w θ) - F z
    let V (θ : ℝ) := (w θ*I*deriv F (w θ))/γ θ
    0 ≤ (I⁻¹ * ∫ θ in (0:ℝ)..2*Real.pi, V θ*(Real.log ‖γ θ‖:ℂ)).re := by
  intro w γ V
  obtain ⟨B,hBd,hB⟩ := exterior_regular_part hF hInf
  let h (u : ℂ) := B u-F z
  have hhD : DifferentiableOn ℂ h (ball (0:ℂ) 1) := hBd.sub_const _
  have hh := hhD.analyticOnNhd isOpen_ball
  let b (n : ℕ) := ((Nat.factorial n : ℕ):ℂ)⁻¹ * iteratedDeriv n h 0
  have hb (u : ℂ) (hu : u∈ball (0:ℂ) 1) : HasSum (fun n => b n*u^n) (h u) := by
    simpa only [b,sub_zero,smul_eq_mul,mul_assoc,mul_left_comm,mul_comm] using
      Complex.hasSum_taylorSeries_on_ball hhD hu
  have hG (u : ℂ) (hu : 1<‖u‖) : extMap h u = F u-F z := by
    rw [hB u hu]
    dsimp [extMap,h]
    ring
  have hU : InjOn (fun u => u⁻¹+h u) (ball 0 1 \ {0}) := by
    intro a ha c hc he
    have hI (u : ℂ) (hu : u∈ball (0:ℂ) 1 \ {0}) : 1<‖u⁻¹‖ := by
      rw [norm_inv]
      exact (one_lt_inv₀ (norm_pos_iff.mpr hu.2)).mpr (mem_ball_zero_iff.mp hu.1)
    have hEq : F a⁻¹-F z = F c⁻¹-F z := by
      rw [← hG a⁻¹ (hI a ha),← hG c⁻¹ (hI c hc)]
      simpa only [extMap,inv_inv] using he
    exact inv_injective (hinj (hI a ha) (hI c hc) (sub_left_inj.mp hEq))
  have hS (θ : ℝ) : ‖w θ‖ = s := by
    simp [w,norm_circleMap_zero,abs_of_pos (zero_lt_one.trans hs)]
  have hG₀ (θ : ℝ) : extMap h (w θ) ≠ 0 := by
    have hw : 1<‖w θ‖ := by rwa [hS]
    rw [hG _ hw]
    intro he
    have he' := hinj hw (hs.trans hz) (sub_eq_zero.mp he)
    exact hz.ne ((hS θ).symm.trans (congrArg norm he'))
  have hgrow := extMap_grow_bound hb hs
  have hnum := extMap_num_bound hb hs
  have hW₀ : winding h s 0 = 0 := by
    have hZ : extMap h z = 0 := by rw [hG z (hs.trans hz),sub_self]
    exact winding_eq_zero_of_preimage h hh hU hs hgrow hnum hs hZ hz
  have hW : ∀ᵐ p : ℂ, 0≤(winding h s p).re := by
    have hA := extMap_analyticOnNhd h hh
    have hdiff : DifferentiableOn ℂ (extMap h) (sphere (0:ℂ) s) := by
      intro u hu
      exact ((hA u (by change 1 < ‖u‖; rwa [mem_sphere_zero_iff_norm.mp hu] :
        u ∈ exteriorUnit)).differentiableAt).differentiableWithinAt
    have hznull : volume (extMap h '' sphere (0:ℂ) s) = 0 :=
      addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero volume
        (hdiff.restrictScalars ℝ) (Measure.addHaar_sphere volume 0 s)
    have hΓae : ∀ᵐ p : ℂ, p ∉ extMap h '' sphere (0:ℂ) s := by
      rw [ae_iff]
      simpa only [not_not,ofPred_mem_eq] using hznull
    filter_upwards [hΓae] with p hp
    by_cases H : ∃ u : ℂ, s < ‖u‖ ∧ extMap h u = p
    · obtain ⟨u,hu,he⟩ := H
      rw [winding_eq_zero_of_preimage h hh hU hs hgrow hnum hs he hu]
      norm_num
    · have hNo (u : ℂ) (hu : s≤‖u‖) (he : extMap h u=p) : False := by
        rcases hu.lt_or_eq with hlt | heq
        · exact H ⟨u,hlt,he⟩
        · exact hp ⟨u,mem_sphere_zero_iff_norm.mpr heq.symm,he⟩
      rw [winding_eq_one_of_no_preimage h hh hs hgrow hnum hs hNo]
      norm_num
  have hD (u : ℂ) (hu : 1<‖u‖) : deriv (extMap h) u = deriv F u := by
    have He : extMap h =ᶠ[𝓝 u] (fun x => F x-F z) := by
      filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hu] with v hv
      exact hG v hv
    rw [He.deriv_eq,deriv_sub_const]
  have H := exterior_logarithmic_contour_nonneg h hh hs hG₀ hW₀ hW
  have he (θ : ℝ) : extMap h (w θ) = γ θ := hG _ (by rwa [hS])
  have hd (θ : ℝ) : deriv (extMap h) (w θ) = deriv F (w θ) :=
    hD _ (by rwa [hS])
  simpa only [show circleMap 0 s = w from rfl,he,hd,V] using H

end Lemniscate22
#print axioms Lemniscate22.exterior_physical_log_sign
