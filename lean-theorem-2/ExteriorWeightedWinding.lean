/-
Adapted from Rado Kirov, Uniformization/Complex/AreaIntegral.lean.
Copyright (c) 2026 Rado Kirov. All rights reserved.
Released under Apache 2.0; see Uniformization/LICENSE.
-/
import ExteriorRadialCauchy

namespace Lemniscate22
open Set Metric Complex Real MeasureTheory Filter
open scoped Topology ENNReal
open Uniformization

/-- Fubini turns a bounded radial weight integrated against winding
into a single contour integral with its radial antiderivative. -/
theorem integral_radial_weighted_winding (h : ℂ → ℂ)
    (hh : AnalyticOnNhd ℂ h (ball 0 1)) {t R : ℝ} (ht : 1 < t)
    (hcurve : ∀ θ : ℝ, ‖extMap h (circleMap 0 t θ)‖ < R)
    (hzero : ∀ θ : ℝ, extMap h (circleMap 0 t θ) ≠ 0)
    (φ : ℝ → ℝ) (hφ : Measurable φ) {C : ℝ} (hC : ∀ r, ‖φ r‖ ≤ C) :
    let γ (θ : ℝ) := extMap h (circleMap 0 t θ)
    let γ' (θ : ℝ) := circleMap 0 t θ * I * deriv (extMap h) (circleMap 0 t θ)
    (∫ p in ball (0:ℂ) R, (φ ‖p‖) • winding h t p) =
      I⁻¹ * ∫ θ in (0:ℝ)..2*π, γ' θ / γ θ *
        (∫ r in Ioo (0:ℝ) ‖γ θ‖, ((r*φ r:ℝ):ℂ)) := by
  intro γ γ'
  have htpos : 0 < t := lt_trans one_pos ht
  set G : ℂ → ℂ := extMap h with hGdef
  set G' : ℂ → ℂ := deriv (extMap h) with hG'def
  set f : ℝ → ℂ → ℂ := fun θ p =>
    (circleMap 0 t θ * I) * (G' (circleMap 0 t θ) / (G (circleMap 0 t θ) - p)) with hfdef
  -- winding unfolds to the θ-integral of f
  have hwind : ∀ p, winding h t p = (2 * ↑π * I)⁻¹ * ∫ θ in (0:ℝ)..2*π, f θ p := by
    intro p
    rw [winding]
    congr 1
    simp only [circleIntegral]
    apply intervalIntegral.integral_congr
    intro θ _
    simp only [deriv_circleMap, smul_eq_mul, hfdef, hGdef, hG'def]
  -- joint integrability for Fubini
  have h_int : Integrable (Function.uncurry f)
      ((volume.restrict (uIoc 0 (2*π))).prod (volume.restrict (ball (0:ℂ) R))) := by
    have hRpos : 0 < R := lt_of_le_of_lt (norm_nonneg _) (hcurve 0)
    have hmem : ∀ θ : ℝ, circleMap 0 t θ ∈ exteriorUnit := by
      intro θ
      simp only [exteriorUnit, mem_ofPred_eq, norm_circleMap_zero, abs_of_pos htpos]
      exact ht
    have hGA : AnalyticOnNhd ℂ (extMap h) exteriorUnit := extMap_analyticOnNhd h hh
    have hGcont : Continuous (fun θ : ℝ => G (circleMap 0 t θ)) := by
      rw [hGdef]; exact hGA.continuousOn.comp_continuous (continuous_circleMap 0 t) hmem
    have hG'cont : Continuous (fun θ : ℝ => G' (circleMap 0 t θ)) := by
      rw [hG'def]; exact hGA.deriv.continuousOn.comp_continuous (continuous_circleMap 0 t) hmem
    have hmeasf : Measurable (Function.uncurry f) := by
      have m1 : Measurable (fun z : ℝ × ℂ => circleMap 0 t z.1 * I) :=
        (((continuous_circleMap 0 t).comp continuous_fst).mul continuous_const).measurable
      have m2 : Measurable (fun z : ℝ × ℂ => G' (circleMap 0 t z.1)) :=
        (hG'cont.comp continuous_fst).measurable
      have m3 : Measurable (fun z : ℝ × ℂ => G (circleMap 0 t z.1) - z.2) :=
        ((hGcont.comp continuous_fst).measurable).sub measurable_snd
      exact m1.mul (m2.div m3)
    obtain ⟨M, hM⟩ := (isCompact_Icc (a := (0:ℝ)) (b := 2*π)).exists_bound_of_continuousOn
      hG'cont.continuousOn
    have hCfin : ∫⁻ q in ball (0:ℂ) (2*R), ‖q⁻¹‖ₑ < ⊤ := by
      have hib : IntegrableOn (fun q : ℂ => q⁻¹) (ball 0 (2*R)) volume := by
        refine integrableOn_ball_of_norm_le_rpow (C := 1) (α := 1) ?_ ?_ ?_ ?_
        · show (1:ℕ) ≤ Module.finrank ℝ ℂ; rw [Complex.finrank_real_complex]; norm_num
        · show (1:ℝ) < (Module.finrank ℝ ℂ : ℝ); rw [Complex.finrank_real_complex]; norm_num
        · filter_upwards with x; rw [norm_inv, Real.rpow_neg_one, one_mul]
        · exact measurable_inv.aestronglyMeasurable
      have hf := hib.hasFiniteIntegral
      rw [hasFiniteIntegral_iff_enorm] at hf
      exact hf
    have hCbound : ∀ γ : ℂ, ‖γ‖ < R →
        ∫⁻ p in ball (0:ℂ) R, ‖(γ - p)⁻¹‖ₑ ≤ ∫⁻ q in ball (0:ℂ) (2*R), ‖q⁻¹‖ₑ := by
      intro γ hγ
      have hrefl : ∫⁻ p in ball (0:ℂ) R, ‖(γ - p)⁻¹‖ₑ = ∫⁻ p in ball (0:ℂ) R, ‖(p - γ)⁻¹‖ₑ := by
        apply setLIntegral_congr_fun measurableSet_ball
        intro p _
        show ‖(γ - p)⁻¹‖ₑ = ‖(p - γ)⁻¹‖ₑ
        rw [show γ - p = -(p - γ) from by ring, inv_neg, enorm_neg]
      rw [hrefl]
      have hmp : MeasurePreserving (fun p : ℂ => p - γ) volume volume :=
        measurePreserving_sub_right volume γ
      have hme : MeasurableEmbedding (fun p : ℂ => p - γ) :=
        (Homeomorph.subRight γ).measurableEmbedding
      rw [hmp.setLIntegral_comp_emb hme (fun q => ‖q⁻¹‖ₑ) (ball 0 R)]
      have himg : (fun p : ℂ => p - γ) '' ball 0 R = ball (-γ) R := by
        ext q; simp only [mem_image, mem_ball_iff_norm]
        constructor
        · rintro ⟨p, hp, rfl⟩; rw [sub_zero] at hp; rw [show p - γ - -γ = p from by ring]; exact hp
        · intro hq; refine ⟨q + γ, ?_, by ring⟩
          rw [sub_zero, show q + γ = q - -γ from by ring]; exact hq
      rw [himg]
      apply lintegral_mono_set
      apply ball_subset_ball'
      rw [dist_zero_right, norm_neg]; linarith
    refine ⟨hmeasf.aestronglyMeasurable, ?_⟩
    rw [hasFiniteIntegral_iff_enorm, uIoc_of_le (by positivity : (0:ℝ) ≤ 2*π)]
    rw [lintegral_prod (fun z => ‖Function.uncurry f z‖ₑ) hmeasf.enorm.aemeasurable]
    calc ∫⁻ θ in Ioc (0:ℝ) (2*π), ∫⁻ p in ball (0:ℂ) R, ‖Function.uncurry f (θ, p)‖ₑ ∂volume ∂volume
        ≤ ∫⁻ _θ in Ioc (0:ℝ) (2*π),
            ENNReal.ofReal (t*M) * ∫⁻ q in ball (0:ℂ) (2*R), ‖q⁻¹‖ₑ ∂volume := by
          apply setLIntegral_mono measurable_const
          intro θ hθ
          have hθIcc : θ ∈ Icc (0:ℝ) (2*π) := ⟨le_of_lt hθ.1, hθ.2⟩
          have hfe : ∀ p : ℂ, ‖Function.uncurry f (θ, p)‖ₑ
              = ‖circleMap 0 t θ * I * G' (circleMap 0 t θ)‖ₑ * ‖(G (circleMap 0 t θ) - p)⁻¹‖ₑ := by
            intro p
            show ‖f θ p‖ₑ = _
            simp only [hfdef]
            rw [show (circleMap 0 t θ * I) * (G' (circleMap 0 t θ) / (G (circleMap 0 t θ) - p))
                = (circleMap 0 t θ * I * G' (circleMap 0 t θ)) * (G (circleMap 0 t θ) - p)⁻¹ from by
                  rw [div_eq_mul_inv]; ring, enorm_mul]
          simp_rw [hfe]
          have hmp2 : Measurable (fun p : ℂ => ‖(G (circleMap 0 t θ) - p)⁻¹‖ₑ) := by
            apply Measurable.enorm
            apply Measurable.inv
            exact measurable_const.sub measurable_id
          rw [lintegral_const_mul _ hmp2]
          apply mul_le_mul'
          · rw [← ofReal_norm]
            apply ENNReal.ofReal_le_ofReal
            rw [norm_mul, norm_mul, norm_circleMap_zero, Complex.norm_I, mul_one, abs_of_pos htpos]
            exact mul_le_mul_of_nonneg_left (hM θ hθIcc) htpos.le
          · exact hCbound (G (circleMap 0 t θ)) (hcurve θ)
      _ = ENNReal.ofReal (t*M) * (∫⁻ q in ball (0:ℂ) (2*R), ‖q⁻¹‖ₑ) * volume (Ioc (0:ℝ) (2*π)) := by
          rw [setLIntegral_const]
      _ < ⊤ := by
          apply ENNReal.mul_lt_top
          · exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top hCfin
          · rw [Real.volume_Ioc]; exact ENNReal.ofReal_lt_top
  let W (θ : ℝ) (p : ℂ) := (φ ‖p‖) • f θ p
  have hIntW : Integrable (Function.uncurry W)
      ((volume.restrict (uIoc 0 (2*π))).prod (volume.restrict (ball (0:ℂ) R))) := by
    apply (h_int.norm.const_mul C).mono'
    · exact ((hφ.comp (continuous_norm.comp continuous_snd).measurable).aestronglyMeasurable.smul
        h_int.aestronglyMeasurable)
    · filter_upwards with q
      change ‖(φ ‖q.2‖) • f q.1 q.2‖ ≤ C * ‖f q.1 q.2‖
      rw [norm_smul]
      exact mul_le_mul_of_nonneg_right (hC ‖q.2‖) (norm_nonneg _)
  calc
    _ = (2 * ↑π * I)⁻¹ * ∫ p in ball (0:ℂ) R, ∫ θ in (0:ℝ)..2*π, W θ p := by
      rw [← MeasureTheory.integral_const_mul]
      apply setIntegral_congr_fun measurableSet_ball
      intro p _
      change φ ‖p‖ • winding h t p =
        (2*↑π*I)⁻¹ * ∫ θ in (0:ℝ)..2*π, φ ‖p‖ • f θ p
      rw [hwind, intervalIntegral.integral_smul,Complex.real_smul,Complex.real_smul]
      ring
    _ = (2 * ↑π * I)⁻¹ * ∫ θ in (0:ℝ)..2*π, ∫ p in ball (0:ℂ) R, W θ p := by
      rw [(intervalIntegral_integral_swap hIntW).symm]
    _ = (2 * ↑π * I)⁻¹ * (2 * ↑π) * ∫ θ in (0:ℝ)..2*π, γ' θ / γ θ *
        (∫ r in Ioo (0:ℝ) ‖γ θ‖, ((r*φ r:ℝ):ℂ)) := by
      rw [mul_assoc ((2*↑π*I)⁻¹ : ℂ)]
      apply congrArg (fun z : ℂ => (2*↑π*I)⁻¹ * z)
      rw [← intervalIntegral.integral_const_mul]
      apply intervalIntegral.integral_congr
      intro θ _
      have hw (p : ℂ) : W θ p = γ' θ * ((φ ‖p‖) • (γ θ-p)⁻¹) := by
        dsimp [W,f,γ,γ',G,G']
        rw [div_eq_mul_inv]
        ring
      simp_rw [hw]
      rw [MeasureTheory.integral_const_mul,radial_cauchy_transform_disk
        (hzero θ) (hcurve θ) φ hφ hC]
      rw [div_eq_mul_inv,div_eq_mul_inv]
      ring
    _ = _ := by
      have he : (2 * (π:ℂ) * I)⁻¹ * (2 * (π:ℂ)) = I⁻¹ := by
        field_simp [Complex.I_ne_zero,Complex.ofReal_ne_zero.mpr Real.pi_ne_zero]
      rw [he]

end Lemniscate22
#print axioms Lemniscate22.integral_radial_weighted_winding
