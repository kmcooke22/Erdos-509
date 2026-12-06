import FavardUnitDisk
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.Topology.Algebra.GroupWithZero

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal Pointwise
noncomputable section

theorem volume_translate_complex (K : Set ℂ) (hK : IsCompact K) (c : ℂ) :
    volume ((fun z : ℂ => c+z) '' K) = volume K := by
  let e := Homeomorph.addLeft c
  change volume (e '' K) = volume K
  have H : MeasurePreserving e (volume : Measure ℂ) volume := measurePreserving_add_left volume c
  rw [← H.measure_preimage (hK.image e.continuous).measurableSet.nullMeasurableSet,
    preimage_image_eq _ e.injective]

theorem perimeter_translate_complex (K : Set ℂ) (c : ℂ) :
    Measure.hausdorffMeasure 1 (frontier ((fun z : ℂ => c+z) '' K)) =
      Measure.hausdorffMeasure 1 (frontier K) := by
  let e := Homeomorph.addLeft c
  have he : Isometry e := (Isometry.of_dist_eq (fun x y => by change dist (c+x) (c+y) = _; simp))
  change Measure.hausdorffMeasure 1 (frontier (e '' K)) = _
  rw [← e.image_frontier,he.hausdorffMeasure_image (Or.inr e.surjective)]

theorem complex_frontier_smul {r : ℝ} (hr : r ≠ 0) (K : Set ℂ) :
    frontier (r • K) = r • frontier K := by
  let e := Homeomorph.mulLeft₀ (r:ℂ) (Complex.ofReal_ne_zero.mpr hr)
  have E (z : ℂ) : e z = r • z := Complex.real_smul.symm
  have H (S : Set ℂ) : e '' S = r • S := by
    rw [← Set.image_smul]; congr 1
  rw [← H,← e.image_frontier,H]

theorem real_perimeter_smul_complex {r : ℝ} (hr : 0<r) (K : Set ℂ) :
    Measure.hausdorffMeasure 1 (frontier (r • K)) =
      ENNReal.ofReal r * Measure.hausdorffMeasure 1 (frontier K) := by
  rw [complex_frontier_smul hr.ne',Measure.hausdorffMeasure_smul₀ (by norm_num) hr.ne']
  have H : (‖r‖₊ : ℝ≥0∞) = ENNReal.ofReal r := by
    rw [← ENNReal.ofReal_coe_nnreal]
    change ENNReal.ofReal ‖r‖ = _
    rw [Real.norm_eq_abs,abs_of_pos hr]
  simp [H,ENNReal.smul_def,smul_eq_mul]

/-- Full classical sharp Favard area theorem, in units of an attained
smallest enclosing radius and an interval-valid normalized perimeter budget. -/
theorem favard_area_of_smallest_disk {K : Set ℂ} (hK : IsCompact K)
    (hcK : Convex ℝ K) (hN : K.Nonempty) {c : ℂ} {R : ℝ} (hR : 0<R)
    (hB : K ⊆ closedBall c R)
    (hmin : ∀ (d : ℂ) (r : ℝ), K ⊆ closedBall d r → R≤r)
    (hfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤)
    {q : ℝ} (hq : q ∈ Icc 4 (2*Real.pi))
    (hL : (Measure.hausdorffMeasure 1 (frontier K)).toReal ≤ R*q) :
    (volume K).toReal ≤ R^2*lensAreaEnvelope q := by
  let S := (fun z : ℂ => -c+z) '' K
  let U := R⁻¹ • S
  have hS : IsCompact S := hK.image (continuous_const.add continuous_id)
  have hU : IsCompact U := by
    rw [show U = (fun z : ℂ => R⁻¹ • z) '' S from Set.image_smul.symm]
    exact hS.image (show Continuous (fun z : ℂ => R⁻¹ • z) by fun_prop)
  have hcU : Convex ℝ U := (hcK.translate (-c)).smul _
  have hUN : U.Nonempty := (hN.image _).smul_set
  have hUsub : U ⊆ closedBall 0 1 := by
    rintro _ ⟨y,⟨x,hx,rfl⟩,rfl⟩
    have H : ‖-c+x‖≤R := by simpa [dist_eq_norm,sub_eq_add_neg,add_comm] using mem_closedBall.mp (hB hx)
    apply mem_closedBall_zero_iff.mpr
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hR)]
    exact (mul_le_mul_of_nonneg_left H (inv_nonneg.mpr hR.le)).trans_eq (inv_mul_cancel₀ hR.ne')
  have hUmin (d : ℂ) (r : ℝ) (H : U ⊆ closedBall d r) : 1≤r := by
    have G : K ⊆ closedBall (c+R • d) (R*r) := by
      intro x hx
      have hY : R⁻¹ • (-c+x) ∈ U :=
        ⟨-c+x,⟨x,hx,rfl⟩,rfl⟩
      have Hr := mem_closedBall.mp (H hY)
      have E : x-(c+R • d) = R • (R⁻¹ • (-c+x)-d) := by
        rw [smul_sub,smul_smul,mul_inv_cancel₀ hR.ne',one_smul]
        abel
      rw [mem_closedBall,dist_eq_norm,E,norm_smul,Real.norm_eq_abs,abs_of_pos hR]
      exact mul_le_mul_of_nonneg_left (by simpa [dist_eq_norm] using Hr) hR.le
    have HH := hmin _ _ G
    exact le_of_mul_le_mul_left (by simpa using HH) hR
  have Hlen : Measure.hausdorffMeasure 1 (frontier U) =
      ENNReal.ofReal R⁻¹ * Measure.hausdorffMeasure 1 (frontier K) := by
    rw [show U = R⁻¹ • S from rfl, real_perimeter_smul_complex (inv_pos.mpr hR),
      perimeter_translate_complex K (-c)]
  have hUlen : Measure.hausdorffMeasure 1 (frontier U) ≠ ⊤ := by
    rw [Hlen]
    exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top hfin
  have Lu : (Measure.hausdorffMeasure 1 (frontier U)).toReal ≤ q := by
    rw [Hlen,ENNReal.toReal_mul,ENNReal.toReal_ofReal (inv_nonneg.mpr hR.le)]
    refine (mul_le_mul_of_nonneg_left hL (inv_nonneg.mpr hR.le)).trans_eq ?_
    rw [← mul_assoc,inv_mul_cancel₀ hR.ne',one_mul]
  have A := favard_in_smallest_unit_disk hU hcU hUN hUsub hUmin hUlen hq Lu
  have V : volume U = ENNReal.ofReal (R⁻¹^2) * volume K := by
    rw [show U = R⁻¹ • S from rfl, Measure.addHaar_smul_of_nonneg volume (inv_nonneg.mpr hR.le),
      Complex.finrank_real_complex,volume_translate_complex K hK (-c)]
  rw [V,ENNReal.toReal_mul,ENNReal.toReal_ofReal (sq_nonneg _),inv_pow,
    ← div_eq_inv_mul] at A
  exact (div_le_iff₀ (sq_pos_of_pos hR)).mp A |>.trans_eq (mul_comm _ _)

end
end Lemniscate22
#print axioms Lemniscate22.favard_area_of_smallest_disk
