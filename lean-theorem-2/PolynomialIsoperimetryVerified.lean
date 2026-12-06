import PlanarIsoperimetryTransport
import Submission

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Metric
open scoped Polynomial ENNReal
noncomputable section

-- Adapted from Kim Morrison, Isoperimetric/BoundaryInequality.lean
-- (Apache-2.0, commit 919aa52aca02625e4525d67d688940261ab5d459).
set_option backward.isDefEq.respectTransparency false in
theorem normalized_hausdorff_one {X : Type*} [EMetricSpace X] [MeasurableSpace X] [BorelSpace X] :
    (Measure.euclideanHausdorffMeasure 1 : Measure X) = Measure.hausdorffMeasure 1 := by
  let e := (OrthonormalBasis.singleton (Fin 1) ℝ).repr
  have heq : (Measure.hausdorffMeasure 1 : Measure (EuclideanSpace ℝ (Fin 1))) = volume := by
    have hm := e.isometry.map_hausdorffMeasure (d := 1) (Or.inr e.surjective)
    rw [MeasureTheory.hausdorffMeasure_real, e.measurePreserving.map_eq,
      e.surjective.range_eq, Measure.restrict_univ] at hm
    exact hm.symm
  simp [Measure.euclideanHausdorffMeasure_def, heq]

theorem planar_isoperimetry_verified (B : Set PlanarEuclidean) (hB : IsCompact B) :
    4 * ENNReal.ofReal Real.pi * volume B ≤ (Measure.hausdorffMeasure 1 (frontier B)) ^ 2 := by
  have h := Submission.isoperimetric 2 (by norm_num) B hB.measurableSet hB.isBounded
  norm_num [EuclideanSpace.volume_closedBall_fin_two,normalized_hausdorff_one] at h
  simpa [mul_right_comm] using h

/-- Unconditional Pólya area bound for every monic nonconstant polynomial level. -/
theorem polynomial_polya_area_verified (P : ℂ[X]) (hm : P.Monic) (hd : 0 < P.natDegree)
    (t : ℝ) : polynomialLogSublevelArea P P.natDegree t ≤ Real.pi * (Real.exp t)^2 :=
  polynomial_polya_area_of_planar_isoperimetry planar_isoperimetry_verified P hm hd t

/-- The 2.4 assembly now assumes only the paper's individual lens geometry. -/
theorem polynomial_radius_lt_24_of_lens_geometry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {r : ℝ} (hr : 0<r)
    (hpieces : ∀ t ∈ Ioo 0 saturationTime,
      Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      Nonempty (LensComponentData r (polynomialLogSublevelArea P P.natDegree t)
        (Measure.hausdorffMeasure 1 (frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal)) :
    r < 12/5 :=
  polynomial_radius_lt_24_of_whole_level_geometry P hm hd hr hpieces
    (polynomial_polya_area_verified P hm hd saturationTime)

end
end Lemniscate22
#print axioms Submission.isoperimetric
#print axioms Lemniscate22.planar_isoperimetry_verified
#print axioms Lemniscate22.polynomial_polya_area_verified
#print axioms Lemniscate22.polynomial_radius_lt_24_of_lens_geometry
