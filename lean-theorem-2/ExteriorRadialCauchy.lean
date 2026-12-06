/-
Adapted from Rado Kirov, Uniformization/Complex/AreaIntegral.lean.
Copyright (c) 2026 Rado Kirov. All rights reserved.
Released under Apache 2.0, see Uniformization/LICENSE.
-/
import Uniformization.Complex.AreaIntegral

namespace Lemniscate22
open Set Metric Complex Real MeasureTheory Filter
open scoped Topology ENNReal
open Uniformization

/-- A radial weight only changes the radial antiderivative in the
Cauchy transform. Angular cancellation remains exact. -/
theorem radial_cauchy_transform_disk {ζ : ℂ} {R : ℝ} (hζ : ζ ≠ 0) (hζR : ‖ζ‖ < R)
    (φ : ℝ → ℝ) (hφ : Measurable φ) {C : ℝ} (hC : ∀ r, ‖φ r‖ ≤ C) :
    ∫ p in ball (0:ℂ) R, (φ ‖p‖) • (ζ-p)⁻¹ =
      (2 * (Real.pi:ℂ) / ζ) * (∫ r in Ioo (0:ℝ) ‖ζ‖, ((r*φ r : ℝ) : ℂ)) := by
  have hR : 0 < R := lt_of_le_of_lt (norm_nonneg ζ) hζR
  have hsymm : ∀ q : ℝ × ℝ, Complex.polarCoord.symm q = circleMap 0 q.1 q.2 := by
    intro q
    rw [Complex.polarCoord_symm_apply]
    simp only [circleMap, zero_add]
    rw [Complex.exp_mul_I]; push_cast; ring
  -- STEP 1: integrability of (ζ - ·)⁻¹ on ball 0 R
  have hint : IntegrableOn (fun p : ℂ => (ζ - p)⁻¹) (ball 0 R) volume := by
    have hbig : IntegrableOn (fun q : ℂ => q⁻¹) (ball 0 (‖ζ‖ + R)) volume := by
      refine integrableOn_ball_of_norm_le_rpow (C := 1) (α := 1) ?_ ?_ ?_ ?_
      · show (1:ℕ) ≤ Module.finrank ℝ ℂ
        rw [Complex.finrank_real_complex]; norm_num
      · show (1:ℝ) < (Module.finrank ℝ ℂ : ℝ)
        rw [Complex.finrank_real_complex]; norm_num
      · filter_upwards with x
        rw [norm_inv, Real.rpow_neg_one, one_mul]
      · exact measurable_inv.aestronglyMeasurable
    have hballζ : IntegrableOn (fun q : ℂ => q⁻¹) (ball (-ζ) R) volume := by
      apply hbig.mono_set
      apply ball_subset_ball'
      rw [dist_zero_right, norm_neg]; linarith
    have hmp : MeasurePreserving (fun p : ℂ => p - ζ) volume volume :=
      measurePreserving_sub_right volume ζ
    have hme : MeasurableEmbedding (fun p : ℂ => p - ζ) :=
      (Homeomorph.subRight ζ).measurableEmbedding
    have himg : (fun p : ℂ => p - ζ) '' ball 0 R = ball (-ζ) R := by
      ext q
      simp only [mem_image, mem_ball_iff_norm]
      constructor
      · rintro ⟨p, hp, rfl⟩
        rw [sub_zero] at hp
        have : p - ζ - -ζ = p := by ring
        rw [this]; exact hp
      · intro hq
        refine ⟨q + ζ, ?_, by ring⟩
        rw [sub_zero]
        have : q + ζ = q - -ζ := by ring
        rw [this]; exact hq
    have hiff := (hmp.integrableOn_image (f := fun q : ℂ => q⁻¹) (s := ball 0 R) hme)
    rw [himg] at hiff
    have hpz : IntegrableOn (fun p : ℂ => (p - ζ)⁻¹) (ball 0 R) volume := hiff.mp hballζ
    have heqfun : (fun p : ℂ => (ζ - p)⁻¹) = fun p => -((p - ζ)⁻¹) := by
      ext p
      have hpp : ζ - p = -(p - ζ) := by ring
      rw [hpp, inv_neg]
    rw [heqfun]
    exact hpz.neg
  -- STEP 2a: product integrability of the polar integrand
  have hprodint : IntegrableOn (fun q : ℝ × ℝ => q.1 • (ζ - circleMap 0 q.1 q.2)⁻¹)
      (Ioo (0:ℝ) R ×ˢ Ioo (-π) π) (volume.prod volume) := by
    set g : ℂ → ℂ := fun w => (ζ - w)⁻¹ with hg
    set hn : ℂ → ENNReal := fun p => ‖(ball (0:ℂ) R).indicator g p‖ₑ with hhn
    constructor
    · apply Measurable.aestronglyMeasurable
      have hcm : Continuous (fun q : ℝ × ℝ => circleMap 0 q.1 q.2) := by
        unfold circleMap; fun_prop
      exact measurable_fst.smul (((continuous_const.sub hcm).measurable).inv)
    · rw [hasFiniteIntegral_iff_enorm, ← Measure.volume_eq_prod]
      have hsub : (Ioo (0:ℝ) R ×ˢ Ioo (-π) π) ⊆ polarCoord.target := by
        rw [_root_.polarCoord_target]
        exact Set.prod_mono Ioo_subset_Ioi_self (le_refl _)
      calc ∫⁻ q in (Ioo (0:ℝ) R ×ˢ Ioo (-π) π), ‖q.1 • (ζ - circleMap 0 q.1 q.2)⁻¹‖ₑ ∂volume
          = ∫⁻ q in (Ioo (0:ℝ) R ×ˢ Ioo (-π) π),
              ENNReal.ofReal q.1 • hn (Complex.polarCoord.symm q) ∂volume := by
            apply setLIntegral_congr_fun (measurableSet_Ioo.prod measurableSet_Ioo)
            intro q hq
            have hr : (0:ℝ) < q.1 := hq.1.1
            have hlt : q.1 < R := hq.1.2
            have hmem : circleMap 0 q.1 q.2 ∈ ball (0:ℂ) R := by
              rw [mem_ball_zero_iff, norm_circleMap_zero, abs_of_pos hr]; exact hlt
            show ‖q.1 • (ζ - circleMap 0 q.1 q.2)⁻¹‖ₑ
                = ENNReal.ofReal q.1 • hn (Complex.polarCoord.symm q)
            rw [hhn]
            simp only [hsymm, indicator_of_mem hmem, hg]
            rw [enorm_smul, enorm_of_nonneg hr.le, smul_eq_mul]
        _ ≤ ∫⁻ q in polarCoord.target,
              ENNReal.ofReal q.1 • hn (Complex.polarCoord.symm q) ∂volume :=
            lintegral_mono_set hsub
        _ = ∫⁻ p, hn p := Complex.lintegral_comp_polarCoord_symm hn
        _ = ∫⁻ p in ball (0:ℂ) R, ‖g p‖ₑ ∂volume := by
            simp only [hhn]
            rw [← lintegral_indicator measurableSet_ball]
            congr 1
            funext p
            by_cases hp : p ∈ ball (0:ℂ) R
            · rw [indicator_of_mem hp, indicator_of_mem hp]
            · rw [indicator_of_notMem hp, indicator_of_notMem hp, enorm_zero]
        _ < ⊤ := by
            have hfi := hint.hasFiniteIntegral
            rw [hasFiniteIntegral_iff_enorm] at hfi
            exact hfi
  let f (q : ℝ × ℝ) := (q.1*φ q.1) • (ζ-circleMap 0 q.1 q.2)⁻¹
  have hprodW : IntegrableOn f (Ioo (0:ℝ) R ×ˢ Ioo (-π) π) (volume.prod volume) := by
    apply (hprodint.norm.const_mul C).mono'
    · have hcm : Continuous (fun q : ℝ × ℝ => circleMap 0 q.1 q.2) := by
        unfold circleMap; fun_prop
      exact ((measurable_fst.mul (hφ.comp measurable_fst)).smul
        ((measurable_const.sub hcm.measurable).inv)).aestronglyMeasurable
    · filter_upwards with q
      change ‖(q.1*φ q.1) • (ζ-circleMap 0 q.1 q.2)⁻¹‖ ≤
        C * ‖q.1 • (ζ-circleMap 0 q.1 q.2)⁻¹‖
      rw [mul_comm q.1, mul_smul,norm_smul]
      exact mul_le_mul_of_nonneg_right (hC q.1) (norm_nonneg _)
  have hpolar : ∫ p in ball (0:ℂ) R, (φ ‖p‖) • (ζ-p)⁻¹
      = ∫ q in (Ioo (0:ℝ) R ×ˢ Ioo (-π) π), f q := by
    rw [← integral_indicator measurableSet_ball]
    rw [← Complex.integral_comp_polarCoord_symm
      (fun p => (ball (0:ℂ) R).indicator (fun w => (φ ‖w‖) • (ζ-w)⁻¹) p)]
    rw [_root_.polarCoord_target]
    rw [← integral_indicator (measurableSet_Ioi.prod measurableSet_Ioo),
      ← integral_indicator (measurableSet_Ioo.prod measurableSet_Ioo)]
    congr 1
    funext q
    by_cases hq : q ∈ Ioo (0:ℝ) R ×ˢ Ioo (-π) π
    · have hi : q ∈ Ioi (0:ℝ) ×ˢ Ioo (-π) π := ⟨hq.1.1,hq.2⟩
      rw [indicator_of_mem hi,indicator_of_mem hq,hsymm]
      have hh : ‖circleMap 0 q.1 q.2‖ = q.1 := by
        rw [norm_circleMap_zero, abs_of_pos hq.1.1]
      have hm : circleMap 0 q.1 q.2 ∈ ball (0:ℂ) R :=
        mem_ball_zero_iff.mpr (by rw [hh]; exact hq.1.2)
      rw [indicator_of_mem hm,hh,← mul_smul]
    · rw [indicator_of_notMem hq]
      by_cases hi : q ∈ Ioi (0:ℝ) ×ˢ Ioo (-π) π
      · rw [indicator_of_mem hi,hsymm]
        have hh : ‖circleMap 0 q.1 q.2‖ = q.1 := by
          rw [norm_circleMap_zero, abs_of_pos hi.1]
        have hm : circleMap 0 q.1 q.2 ∉ ball (0:ℂ) R :=
          fun H => hq ⟨⟨hi.1, by simpa only [hh] using mem_ball_zero_iff.mp H⟩,hi.2⟩
        rw [indicator_of_notMem hm,smul_zero]
      · rw [indicator_of_notMem hi]
  have hiter : ∫ q in (Ioo (0:ℝ) R ×ˢ Ioo (-π) π), f q
      = ∫ r in Ioo (0:ℝ) R, (r*φ r) • (∫ θ in (0:ℝ)..2*π, (ζ-circleMap 0 r θ)⁻¹) := by
    rw [Measure.volume_eq_prod ℝ ℝ, setIntegral_prod _ hprodW]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro r _
    change (∫ θ in Ioo (-π) π, (r*φ r) • (ζ-circleMap 0 r θ)⁻¹) = _
    rw [MeasureTheory.integral_smul]
    congr 1
    have hp : Function.Periodic (fun θ => (ζ-circleMap 0 r θ)⁻¹) (2*π) := by
      intro θ
      simp only
      rw [periodic_circleMap 0 r θ]
    rw [setIntegral_congr_set Ioo_ae_eq_Ioc,
      ← intervalIntegral.integral_of_le (by linarith [Real.pi_pos] : (-π:ℝ) ≤ π)]
    have hs := hp.intervalIntegral_add_eq (-π) 0
    rw [show (-π)+2*π=π by ring,zero_add] at hs
    rw [hs]
  rw [hpolar,hiter]
  let g (r : ℝ) : ℂ := (2 * (Real.pi:ℂ)/ζ) * ((r*φ r:ℝ):ℂ)
  have hpne : ∀ᵐ r ∂(volume:Measure ℝ), r ≠ ‖ζ‖ := by
    rw [ae_iff]
    simp only [not_not]
    rw [show {r : ℝ | r = ‖ζ‖} = {‖ζ‖} from by ext x; simp]
    exact Real.volume_singleton
  have he : (fun r => (r*φ r) • (∫ θ in (0:ℝ)..2*π, (ζ-circleMap 0 r θ)⁻¹))
      =ᵐ[volume.restrict (Ioo (0:ℝ) R)] (Ioo (0:ℝ) ‖ζ‖).indicator g := by
    rw [Filter.EventuallyEq,ae_restrict_iff' measurableSet_Ioo]
    filter_upwards [hpne] with r hrne hri
    rcases lt_or_gt_of_ne hrne with hlt | hgt
    · rw [angular_lt ζ (by rw [abs_of_pos hri.1]; exact hlt),
        indicator_of_mem (show r ∈ Ioo (0:ℝ) ‖ζ‖ from ⟨hri.1,hlt⟩),Complex.real_smul]
      dsimp [g]
      ring
    · rw [angular_gt ζ hri.1 hgt,smul_zero,
        indicator_of_notMem (show r ∉ Ioo (0:ℝ) ‖ζ‖ from fun h => hgt.not_ge h.2.le)]
  rw [integral_congr_ae he,setIntegral_indicator measurableSet_Ioo,
    inter_eq_right.mpr (Ioo_subset_Ioo le_rfl hζR.le)]
  exact MeasureTheory.integral_const_mul _ _

end Lemniscate22
#print axioms Lemniscate22.radial_cauchy_transform_disk
