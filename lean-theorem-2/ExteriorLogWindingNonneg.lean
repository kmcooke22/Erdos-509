import ExteriorWeightedWinding
import ExteriorLogRadialWeight

namespace Lemniscate22
open Set Metric Complex Real MeasureTheory Filter
open scoped Topology ENNReal
open Uniformization

/-- The physical contour has nonnegative radial logarithmic energy,
provided its winding is nonnegative and the polar origin is exterior. -/
theorem exterior_logarithmic_contour_nonneg (h : ℂ → ℂ)
    (hh : AnalyticOnNhd ℂ h (ball 0 1)) {t : ℝ} (ht : 1 < t)
    (hzero : ∀ θ : ℝ, extMap h (circleMap 0 t θ) ≠ 0)
    (hW₀ : winding h t 0 = 0)
    (hW : ∀ᵐ p : ℂ, 0 ≤ (winding h t p).re) :
    let γ (θ : ℝ) := extMap h (circleMap 0 t θ)
    let vel (θ : ℝ) := circleMap 0 t θ * I * deriv (extMap h) (circleMap 0 t θ) / γ θ
    0 ≤ (I⁻¹ * ∫ θ in (0:ℝ)..2*π, vel θ * (Real.log ‖γ θ‖:ℂ)).re := by
  intro γ vel
  have hmem (θ : ℝ) : circleMap 0 t θ ∈ exteriorUnit := by
    simp only [exteriorUnit,mem_ofPred_eq,norm_circleMap_zero,abs_of_pos (zero_lt_one.trans ht)]
    exact ht
  have hGA := extMap_analyticOnNhd h hh
  have hc : Continuous γ := hGA.continuousOn.comp_continuous (continuous_circleMap 0 t) hmem
  have hd : Continuous (fun θ : ℝ => deriv (extMap h) (circleMap 0 t θ)) :=
    hGA.deriv.continuousOn.comp_continuous (continuous_circleMap 0 t) hmem
  have hvel : Continuous vel := (((continuous_circleMap 0 t).mul continuous_const).mul hd).div hc hzero
  have hlog : Continuous (fun θ : ℝ => (Real.log ‖γ θ‖:ℂ)) :=
    continuous_ofReal.comp (hc.norm.log (fun θ => norm_ne_zero_iff.mpr (hzero θ)))
  have hCcont : ContinuousOn (fun θ => ‖γ θ‖) (Icc (0:ℝ) (2*π)) := hc.norm.continuousOn
  have hN : (Icc (0:ℝ) (2*π)).Nonempty := ⟨0,le_rfl,by positivity⟩
  obtain ⟨l,hl,hMin⟩ := isCompact_Icc.exists_isMinOn hN hCcont
  have hδ : 0 < ‖γ l‖/2 := half_pos (norm_pos_iff.mpr (hzero l))
  let δ := ‖γ l‖/2
  obtain ⟨a,ha,hMax⟩ := isCompact_Icc.exists_isMaxOn hN hCcont
  let R := ‖γ a‖+1
  -- Use periodicity to extend the compact radius bound to all angles.
  have hper : Function.Periodic γ (2*π) := by
    intro θ
    dsimp [γ]
    rw [periodic_circleMap 0 t θ]
  have hRange (θ : ℝ) : ∃ θ' ∈ Icc (0:ℝ) (2*π), γ θ = γ θ' := by
    have HI : γ '' Ioc (0:ℝ) (2*π) = range γ := by
      simpa only [zero_add] using hper.image_Ioc Real.two_pi_pos 0
    have hm : γ θ ∈ γ '' Ioc (0:ℝ) (2*π) := by rw [HI]; exact mem_range_self θ
    obtain ⟨u,hu,he⟩ := hm
    exact ⟨u,Ioc_subset_Icc_self hu,he.symm⟩
  have hR (θ : ℝ) : ‖γ θ‖ < R := by
    obtain ⟨θ',hθ',he⟩ := hRange θ
    rw [he]
    exact (hMax hθ').trans_lt (by dsimp [R]; linarith)
  have hj (θ : ℝ) : δ < ‖γ θ‖ := by
    obtain ⟨θ',hθ',he⟩ := hRange θ
    rw [he]
    exact (by dsimp [δ]; linarith [norm_pos_iff.mpr (hzero l)] : δ < ‖γ l‖).trans_le (hMin hθ')
  let φ := exteriorRadialLogWeight δ
  have H := integral_radial_weighted_winding h hh ht hR hzero φ
    (exterior_radial_log_weight_measurable δ) (exterior_radial_log_weight_bound hδ)
  change (∫ p in ball (0:ℂ) R, φ ‖p‖ • winding h t p) =
    I⁻¹ * ∫ θ in (0:ℝ)..2*π, vel θ *
      (∫ r in Ioo (0:ℝ) ‖γ θ‖, ((r*φ r:ℝ):ℂ)) at H
  simp_rw [show ∀ θ : ℝ, (∫ r in Ioo (0:ℝ) ‖γ θ‖, ((r*φ r:ℝ):ℂ)) =
    ((Real.log ‖γ θ‖-Real.log δ:ℝ):ℂ) from
    fun θ => exterior_radial_log_weight_integral hδ (hj θ)] at H
  have hWzero : (∫ θ in (0:ℝ)..2*π, vel θ) = 0 := by
    have he : winding h t 0 = (2*↑π*I)⁻¹ * ∫ θ in (0:ℝ)..2*π, vel θ := by
      rw [winding]
      congr 1
      simp only [circleIntegral]
      apply intervalIntegral.integral_congr
      intro θ _
      simp only [vel,γ,sub_zero,deriv_circleMap,smul_eq_mul, mul_div_assoc]
    rw [hW₀,eq_comm] at he
    exact (mul_eq_zero.mp he).resolve_left (by
      exact inv_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero))
        Complex.I_ne_zero))
  simp_rw [Complex.ofReal_sub,mul_sub] at H
  have hc₁ : Continuous (fun θ => vel θ*(Real.log ‖γ θ‖:ℂ)) := hvel.mul hlog
  have hc₂ : Continuous (fun θ => vel θ*(Real.log δ:ℂ)) := hvel.mul_const _
  rw [intervalIntegral.integral_sub (hc₁.intervalIntegrable 0 (2*π))
    (hc₂.intervalIntegrable 0 (2*π)),intervalIntegral.integral_mul_const,hWzero,zero_mul,sub_zero] at H
  rw [← H]
  by_cases hI : IntegrableOn (fun p => φ ‖p‖ • winding h t p) (ball (0:ℂ) R)
  · have hRe := Complex.reCLM.integral_comp_comm hI
    simp only [Complex.reCLM_apply] at hRe
    rw [← hRe]
    apply setIntegral_nonneg_of_ae
    filter_upwards [hW] with p hp
    change (0:ℝ) ≤ (φ ‖p‖ • winding h t p).re
    simp only [Complex.real_smul,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero]
    exact mul_nonneg (exterior_radial_log_weight_nonneg δ ‖p‖) hp
  · rw [MeasureTheory.integral_undef hI]
    norm_num

end Lemniscate22
#print axioms Lemniscate22.exterior_logarithmic_contour_nonneg
