import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace Lemniscate22
open Set
open scoped BigOperators
noncomputable section

def favardSectorRoot (L a : ℝ) := Real.sqrt (L^2 - Real.sin a ^ 2)

/-- The area-minus-length score of the area-maximizing cap at multiplier L,
including the triangle between its chord and the disk center. -/
def favardSectorScore (L a : ℝ) :=
  Real.sin a * Real.cos a - L^2 * Real.arcsin (Real.sin a / L) -
    Real.sin a * favardSectorRoot L a

def favardSectorScoreD (L a : ℝ) :=
  Real.cos a ^ 2 - Real.sin a ^ 2 - 2 * (Real.cos a * favardSectorRoot L a)

private theorem sectorRadicand_pos {L : ℝ} (hL : 1 < L) (a : ℝ) :
    0 < L^2 - Real.sin a ^ 2 := by
  have hs := Real.abs_sin_le_one a
  have h := (sq_lt_sq₀ (abs_nonneg (Real.sin a)) (by linarith : 0 ≤ L)).mpr (hs.trans_lt hL)
  rwa [sq_abs, ← sub_pos] at h

private theorem sectorRoot_pos {L : ℝ} (hL : 1 < L) (a : ℝ) :
    0 < favardSectorRoot L a := Real.sqrt_pos.2 (sectorRadicand_pos hL a)

theorem favardSectorRoot_hasDerivAt {L : ℝ} (hL : 1 < L) (a : ℝ) :
    HasDerivAt (favardSectorRoot L) (-(Real.sin a * Real.cos a)/favardSectorRoot L a) a := by
  have H := (hasDerivAt_const a (L^2)).sub ((Real.hasDerivAt_sin a).pow 2)
  have Q := (Real.hasDerivAt_sqrt (sectorRadicand_pos hL a).ne').comp a H
  refine Q.congr_deriv ?_
  change 1/(2*favardSectorRoot L a) * (0 - 2 * Real.sin a ^ (2-1) * Real.cos a) =
    -(Real.sin a * Real.cos a)/favardSectorRoot L a
  ring

private theorem sectorArcsin_hasDerivAt {L : ℝ} (hL : 1 < L) (a : ℝ) :
    HasDerivAt (fun a => Real.arcsin (Real.sin a/L)) (Real.cos a / favardSectorRoot L a) a := by
  have hLp : 0 < L := by linarith
  have hf : |Real.sin a / L| < 1 := by
    rw [abs_div,abs_of_pos hLp]
    exact (div_lt_one hLp).mpr ((Real.abs_sin_le_one a).trans_lt hL)
  have hh := abs_lt.mp hf
  have Q := (Real.hasDerivAt_arcsin (ne_of_gt hh.1) (ne_of_lt hh.2)).comp a
    ((Real.hasDerivAt_sin a).div_const L)
  refine Q.congr_deriv ?_
  change 1 / Real.sqrt (1 - (Real.sin a/L)^2) * (Real.cos a / L) = _
  rw [show 1 - (Real.sin a/L)^2 = (L^2-Real.sin a^2)/L^2 by field_simp <;> ring,
    Real.sqrt_div (sectorRadicand_pos hL a).le, Real.sqrt_sq hLp.le]
  change 1/(favardSectorRoot L a/L)*(Real.cos a/L) = Real.cos a / favardSectorRoot L a
  field_simp [(sectorRoot_pos hL a).ne',hLp.ne']

theorem favardSectorScore_hasDerivAt {L : ℝ} (hL : 1 < L) (a : ℝ) :
    HasDerivAt (favardSectorScore L) (favardSectorScoreD L a) a := by
  have hs := Real.hasDerivAt_sin a
  have hc := Real.hasDerivAt_cos a
  have ha := sectorArcsin_hasDerivAt hL a
  have hu := favardSectorRoot_hasDerivAt hL a
  have hq : favardSectorRoot L a ^ 2 = L^2-Real.sin a^2 := Real.sq_sqrt (sectorRadicand_pos hL a).le
  refine (((hs.mul hc).sub (ha.const_mul (L^2))).sub (hs.mul hu)).congr_deriv ?_
  unfold favardSectorScoreD
  field_simp [(sectorRoot_pos hL a).ne']
  linear_combination Real.cos a * hq

theorem favardSectorScoreD_hasDerivAt {L : ℝ} (hL : 1 < L) (a : ℝ) :
    HasDerivAt (favardSectorScoreD L)
      (2 * Real.sin a * (favardSectorRoot L a - Real.cos a)^2 / favardSectorRoot L a) a := by
  have hs := Real.hasDerivAt_sin a
  have hc := Real.hasDerivAt_cos a
  have hu := favardSectorRoot_hasDerivAt hL a
  refine (((hc.pow 2).sub (hs.pow 2)).sub ((hc.mul hu).const_mul 2)).congr_deriv ?_
  field_simp [(sectorRoot_pos hL a).ne']
  ring

/-- The multi-contact optimization hinges on a perfect-square second derivative. -/
theorem favardSectorScore_convex {L : ℝ} (hL : 1 < L) :
    ConvexOn ℝ (Icc 0 (Real.pi/2)) (favardSectorScore L) := by
  have HD := fun a => favardSectorScore_hasDerivAt hL a
  have HE := fun a => favardSectorScoreD_hasDerivAt hL a
  have EQ : deriv (favardSectorScore L) = favardSectorScoreD L := funext fun a => (HD a).deriv
  apply convexOn_of_deriv2_nonneg (convex_Icc _ _)
    (fun a _ => (HD a).continuousAt.continuousWithinAt)
    (fun a _ => (HD a).differentiableAt.differentiableWithinAt)
  · rw [EQ]
    exact fun a _ => (HE a).differentiableAt.differentiableWithinAt
  · intro a ha
    change 0 ≤ deriv (deriv (favardSectorScore L)) a
    rw [EQ,(HE a).deriv]
    have h := interior_subset ha
    have hs := Real.sin_nonneg_of_nonneg_of_le_pi h.1
      (h.2.trans (by linarith [Real.pi_pos]))
    exact div_nonneg (mul_nonneg (mul_nonneg (by norm_num) hs) (sq_nonneg _))
      (sectorRoot_pos hL a).le

theorem favardSectorScore_zero (L : ℝ) : favardSectorScore L 0 = 0 := by
  simp [favardSectorScore]

theorem favardSectorScore_le_chord {L a : ℝ} (hL : 1<L) (ha : a ∈ Icc 0 (Real.pi/2)) :
    favardSectorScore L a ≤ (a/(Real.pi/2)) * favardSectorScore L (Real.pi/2) := by
  have hp : 0 < Real.pi/2 := by positivity
  have hq0 := div_nonneg ha.1 hp.le
  have hq1 := (div_le_one hp).mpr ha.2
  have H := (favardSectorScore_convex hL).2
    (show 0 ∈ Icc 0 (Real.pi/2) from ⟨le_rfl,hp.le⟩)
    (show Real.pi/2 ∈ Icc 0 (Real.pi/2) from ⟨hp.le,le_rfl⟩)
    (sub_nonneg.mpr hq1) hq0 (sub_add_cancel 1 (a/(Real.pi/2)))
  simp only [smul_eq_mul,favardSectorScore_zero,mul_zero,zero_add] at H
  rwa [div_mul_cancel₀ _ hp.ne'] at H

theorem favardSectorScore_sum_le_two {ι : Type*} (I : Finset ι) {L : ℝ}
    (a : ι → ℝ) (hL : 1 < L)
    (ha : ∀ i ∈ I, a i ∈ Icc 0 (Real.pi/2)) (hs : ∑ i ∈ I, a i = Real.pi) :
    (∑ i ∈ I, favardSectorScore L (a i)) ≤ 2 * favardSectorScore L (Real.pi/2) := by
  calc
    _ ≤ ∑ i ∈ I, (a i/(Real.pi/2))*favardSectorScore L (Real.pi/2) :=
      Finset.sum_le_sum fun i hi => favardSectorScore_le_chord hL (ha i hi)
    _ = _ := by
      rw [← Finset.sum_mul]
      simp_rw [div_eq_mul_inv]
      rw [← Finset.sum_mul,hs]
      congr 1
      field_simp [Real.pi_ne_zero]

end
end Lemniscate22
#print axioms Lemniscate22.favardSectorScore_hasDerivAt
#print axioms Lemniscate22.favardSectorScoreD_hasDerivAt
#print axioms Lemniscate22.favardSectorScore_sum_le_two
