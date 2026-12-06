import FavardScale
import PolynomialFavardAssembly
import CompactCircumdisk

namespace Lemniscate22
open Set Complex Metric MeasureTheory
open scoped ENNReal

/-- A shortest disk for the nonconvex set also encloses its convex hull.
This adapter isolates the two perimeter facts still needed on actual
polynomial level components, including the saturated circular budget. -/
theorem compact_lens_witness_of_hull_perimeter {K : Set ℂ} (hK : IsCompact K)
    (hne : K.Nonempty) {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hB : K ⊆ closedBall c R)
    (hmin : ∀ (d : ℂ) (r : ℝ), K ⊆ closedBall d r → R ≤ r)
    (hfin : Measure.hausdorffMeasure 1 (frontier (closure (convexHull ℝ K))) ≠ ⊤)
    (hupper : (Measure.hausdorffMeasure 1 (frontier (closure (convexHull ℝ K)))).toReal ≤
      (Measure.hausdorffMeasure 1 (frontier K)).toReal)
    (hlower : 4*R ≤ (Measure.hausdorffMeasure 1 (frontier K)).toReal) :
    Nonempty (CompactLensWitness K) := by
  let L := (Measure.hausdorffMeasure 1 (frontier K)).toReal
  let H := closure (convexHull ℝ K)
  have hsub : K ⊆ H := (subset_convexHull ℝ K).trans subset_closure
  have hHB : H ⊆ closedBall c R :=
    closure_minimal ((convexHull_subset_closedBall_iff K c R).mpr hB) isClosed_closedBall
  have hH : IsCompact H := (isCompact_closedBall c R).of_isClosed_subset isClosed_closure hHB
  have hcH : Convex ℝ H := (convex_convexHull ℝ K).closure
  have q24 : 4 ≤ 2*Real.pi := by linarith [Real.pi_gt_three]
  by_cases hs : L/R ≤ 2*Real.pi
  · have q4 : 4 ≤ L/R := (le_div_iff₀ hR).mpr hlower
    have hq : L/R ∈ Icc 4 (2*Real.pi) := ⟨q4,hs⟩
    have hcomp : R*(L/R) = L := by field_simp
    have hLen : (Measure.hausdorffMeasure 1 (frontier H)).toReal ≤ R*(L/R) := by
      rw [hcomp]; exact hupper
    have A := favard_area_of_smallest_disk hH hcH (hne.mono hsub) hR hHB
      (fun d r hr => hmin d r (hsub.trans hr)) hfin hq hLen
    exact ⟨⟨c,R,L/R,hR.le,hB,hq,(ENNReal.toReal_mono hH.measure_lt_top.ne (measure_mono hsub)).trans A,
      hcomp.le⟩⟩
  · have Harea : (volume (closedBall c R)).toReal = R^2*Real.pi := by
      rw [Complex.volume_closedBall,ENNReal.toReal_mul,ENNReal.toReal_pow,
        ENNReal.toReal_ofReal hR.le]
      rfl
    have A := ENNReal.toReal_mono ((isCompact_closedBall c R).measure_lt_top (μ := volume)).ne (measure_mono hB)
    rw [Harea,← lensAreaEnvelope_at_circle] at A
    have C : R*(2*Real.pi) ≤ L := by
      rw [mul_comm]
      exact (lt_div_iff₀ hR).mp (lt_of_not_ge hs) |>.le
    exact ⟨⟨c,R,2*Real.pi,hR.le,hB,⟨q24,le_rfl⟩,A,C⟩⟩

end Lemniscate22
#print axioms Lemniscate22.compact_lens_witness_of_hull_perimeter
