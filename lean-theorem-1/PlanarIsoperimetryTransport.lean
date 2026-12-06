import PolynomialPolyaFromIsoperimetry
import PolynomialRegularLevelFiniteLength
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal
noncomputable section

abbrev PlanarEuclidean := EuclideanSpace ℝ (Fin 2)

theorem planar_iso_transport
    (hiso : ∀ B : Set PlanarEuclidean, IsCompact B →
      4 * ENNReal.ofReal Real.pi * volume B ≤ (Measure.hausdorffMeasure 1 (frontier B)) ^ 2)
    (B : Set ℂ) (hB : IsCompact B) :
    4 * ENNReal.ofReal Real.pi * volume B ≤ (Measure.hausdorffMeasure 1 (frontier B)) ^ 2 := by
  let e := Complex.orthonormalBasisOneI.repr
  have h := hiso (e '' B) (hB.image e.continuous)
  have hv : volume (e '' B) = volume B := by
    rw [← Complex.orthonormalBasisOneI.measurePreserving_repr.measure_preimage
      ((hB.image e.continuous).measurableSet.nullMeasurableSet), Set.preimage_image_eq _ e.injective]
  have hfr : frontier (e '' B) = e '' frontier B :=
    (e.toHomeomorph.image_frontier B).symm
  have hh : Measure.hausdorffMeasure 1 (e '' frontier B)
      = Measure.hausdorffMeasure 1 (frontier B) :=
    e.isometry.hausdorffMeasure_image (Or.inr e.surjective) _
  rwa [hv,hfr,hh] at h

theorem polynomial_polya_area_of_planar_isoperimetry
    (hiso : ∀ B : Set PlanarEuclidean, IsCompact B →
      4 * ENNReal.ofReal Real.pi * volume B ≤ (Measure.hausdorffMeasure 1 (frontier B)) ^ 2)
    (P : ℂ[X]) (hm : P.Monic) (hd : 0 < P.natDegree) (t : ℝ) :
    polynomialLogSublevelArea P P.natDegree t ≤ Real.pi * (Real.exp t)^2 := by
  apply polynomial_polya_area_of_regular_isoperimetry P hm hd _ t
  intro u hu
  let B := {z : ℂ | ‖P.eval z‖ ≤ Real.exp ((P.natDegree:ℝ)*u)}
  have h := planar_iso_transport hiso B
    (isCompact_polynomial_norm_sublevel P hd _)
  have hn : 0 < (P.natDegree : ℝ) := by exact_mod_cast hd
  have hfinite := polynomial_regular_level_length_ne_top P hd hn hu
  have hreal := ENNReal.toReal_mono (ENNReal.pow_ne_top hfinite) h
  simpa [B, polynomialLogSublevelArea, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal Real.pi_pos.le] using hreal

end
end Lemniscate22
#print axioms Lemniscate22.planar_iso_transport
#print axioms Lemniscate22.polynomial_polya_area_of_planar_isoperimetry
