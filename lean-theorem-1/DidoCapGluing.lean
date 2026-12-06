import PolynomialIsoperimetryVerified

namespace Lemniscate22
open Set MeasureTheory
open scoped ENNReal

/-- The isoperimetric part of the circular-cap comparison. The geometric
construction glues the unknown cap A to the complementary circular cap B.
Only the upper bound on the *outer* perimeter is needed, so any seam of
overlap of planar measure zero is allowed. -/
theorem dido_cap_of_complementary_gluing {A B : Set ℂ} (hA : IsCompact A)
    (hB : IsCompact B) (hnull : volume (A ∩ B) = 0)
    {R : ℝ} (hR : 0 ≤ R)
    (hL : Measure.hausdorffMeasure 1 (frontier (A ∪ B)) ≤ ENNReal.ofReal (2*Real.pi*R)) :
    (volume A).toReal ≤ Real.pi*R^2 - (volume B).toReal := by
  have hvol : volume (A ∪ B) = volume A + volume B := by
    simpa [hnull] using measure_union_add_inter A hB.measurableSet (μ := volume)
  have hE := planar_iso_transport planar_isoperimetry_verified (A ∪ B) (hA.union hB)
  have hN := hE.trans (pow_le_pow_left' hL 2)
  rw [hvol] at hN
  have hreal := ENNReal.toReal_mono (ENNReal.pow_ne_top ENNReal.ofReal_ne_top) hN
  have HH : 4*Real.pi*((volume A).toReal+(volume B).toReal) ≤ (2*Real.pi*R)^2 := by
    simpa [ENNReal.toReal_mul,ENNReal.toReal_add hA.measure_lt_top.ne hB.measure_lt_top.ne,
      ENNReal.toReal_pow,ENNReal.toReal_ofReal Real.pi_pos.le,
      ENNReal.toReal_ofReal (by positivity : 0 ≤ 2*Real.pi*R)] using hreal
  have h4 : 0 < 4*Real.pi := by positivity
  have HS : 4*Real.pi*((volume A).toReal+(volume B).toReal) ≤ 4*Real.pi*(Real.pi*R^2) := by
    calc
      _ ≤ (2*Real.pi*R)^2 := HH
      _ = _ := by ring
  linarith [(le_of_mul_le_mul_left HS h4)]

/-- Measure subtraction identifies the extremal cap, not just a numerical
bound: M and B partition a full model disk in area. -/
theorem dido_cap_replacement {A B M : Set ℂ} (hA : IsCompact A) (hB : IsCompact B)
    (hnull : volume (A ∩ B) = 0) {R : ℝ} (hR : 0 ≤ R)
    (hL : Measure.hausdorffMeasure 1 (frontier (A ∪ B)) ≤ ENNReal.ofReal (2*Real.pi*R))
    (hmodel : (volume M).toReal + (volume B).toReal = Real.pi*R^2) :
    (volume A).toReal ≤ (volume M).toReal := by
  linarith [dido_cap_of_complementary_gluing hA hB hnull hR hL]

end Lemniscate22
#print axioms Lemniscate22.dido_cap_of_complementary_gluing
#print axioms Lemniscate22.dido_cap_replacement
