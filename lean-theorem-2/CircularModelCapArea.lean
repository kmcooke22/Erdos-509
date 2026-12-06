import CircularModelSlice
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

namespace Lemniscate22
open Set MeasureTheory Metric
open scoped ENNReal
noncomputable section

def rightDiskCap (R d : ℝ) : Set ℂ := closedBall 0 R ∩ {z : ℂ | d ≤ z.re}

theorem isCompact_rightDiskCap (R d : ℝ) : IsCompact (rightDiskCap R d) :=
  (isCompact_closedBall _ _).inter_right (isClosed_le continuous_const Complex.continuous_re)

theorem rightDiskCap_area_slice {R d : ℝ} (hR : 0 ≤ R) (hd : 0 ≤ d) (hdR : d ≤ R) :
    (volume (rightDiskCap R d)).toReal = ∫ x in d..R, 2*Real.sqrt (R^2-x^2) := by
  let K := {p : ℝ × ℝ | d ≤ p.1 ∧ p.1^2+p.2^2 ≤ R^2}
  have hKm : MeasurableSet K := by
    change MeasurableSet ({p : ℝ × ℝ | d ≤ p.1} ∩ {p : ℝ × ℝ | p.1^2+p.2^2 ≤ R^2})
    have H : Continuous (fun p : ℝ × ℝ => p.1^2+p.2^2) := by fun_prop
    exact ((isClosed_le continuous_const continuous_fst).inter (isClosed_le H continuous_const)).measurableSet
  have heq : Complex.measurableEquivRealProd ⁻¹' K = rightDiskCap R d := by
    ext z
    simp only [mem_preimage,Complex.measurableEquivRealProd_apply,K,rightDiskCap,
      mem_inter_iff,mem_setOf_eq,mem_closedBall_zero_iff]
    have iden : z.re^2+z.im^2 = ‖z‖^2 := by
      rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
      ring
    rw [iden, sq_le_sq₀ (norm_nonneg _) hR]
    exact and_comm
  have hvol : volume (rightDiskCap R d) = volume K := by
    rw [← heq,Complex.volume_preserving_equiv_real_prod.measure_preimage hKm.nullMeasurableSet]
  have hsec (x : ℝ) :
      Prod.mk x ⁻¹' K = if x ∈ Icc d R then
        Icc (-Real.sqrt (R^2-x^2)) (Real.sqrt (R^2-x^2)) else ∅ := by
    ext y
    change (d ≤ x ∧ x^2+y^2≤R^2) ↔ _
    by_cases hx : x ∈ Icc d R
    · rw [if_pos hx]
      have hsq := (sq_le_sq₀ (hd.trans hx.1) hR).mpr hx.2
      have h := Real.sq_sqrt (sub_nonneg.mpr hsq)
      rw [mem_Icc, ← abs_le]
      constructor
      · intro H
        apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
        rw [sq_abs,h]
        linarith [H.2]
      · intro H
        have G := (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mpr H
        rw [sq_abs,h] at G
        exact ⟨hx.1,by linarith⟩
    · rw [if_neg hx]
      simp only [mem_empty_iff_false,iff_false]
      intro H
      apply hx
      exact ⟨H.1,(sq_le_sq₀ (hd.trans H.1) hR).mp (by nlinarith [H.2,sq_nonneg y])⟩
  have hlin : volume K =
      ∫⁻ x in Icc d R, ENNReal.ofReal (2*Real.sqrt (R^2-x^2)) := by
    change Measure.prod (volume : Measure ℝ) volume K = _
    rw [Measure.prod_apply hKm,← lintegral_indicator measurableSet_Icc]
    apply lintegral_congr
    intro x
    rw [hsec]
    by_cases hx : x ∈ Icc d R
    · simp [hx,Real.volume_Icc,two_mul]
    · simp [hx]
  rw [hvol,hlin,← integral_eq_lintegral_of_nonneg_ae
    (Filter.Eventually.of_forall (fun _ => by positivity))
    (show Continuous (fun x : ℝ => 2*Real.sqrt (R^2-x^2)) by fun_prop).aestronglyMeasurable]
  rw [intervalIntegral.integral_of_le hdR]
  exact setIntegral_congr_set (Ioc_ae_eq_Icc (μ := (volume : Measure ℝ))).symm

theorem rightDiskCap_area {R b : ℝ} (hR : 0 < R) (hb : b ∈ Icc 0 (Real.pi/2)) :
    (volume (rightDiskCap R (R*Real.cos b))).toReal = R^2*(b-Real.sin b*Real.cos b) := by
  rw [rightDiskCap_area_slice hR.le
      (mul_nonneg hR.le (Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.pi_pos,hb.1],hb.2⟩))
      (by nlinarith [Real.cos_le_one b]),
    disk_chord_integral hR hb]

end
end Lemniscate22
#print axioms Lemniscate22.rightDiskCap_area_slice
#print axioms Lemniscate22.rightDiskCap_area
