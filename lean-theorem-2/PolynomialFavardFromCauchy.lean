import FavardHullAdapter
import PolynomialComponentSmoothBoundary
import WidthTriangle

namespace Lemniscate22
open Set Complex Polynomial Metric MeasureTheory
open scoped Polynomial ENNReal

/-- The one remaining convex-geometry input needed by the polynomial
assembly, stated for compact convex bodies with interior. -/
def ConvexCauchyWidthLaw : Prop :=
  ∀ K : Set ℂ, IsCompact K → Convex ℝ K → (interior K).Nonempty →
    Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤ ∧
      (Measure.hausdorffMeasure 1 (frontier K)).toReal =
        ∫ θ in (0:ℝ)..Real.pi, planarWidth K θ

theorem polynomial_level_favard_of_cauchy (hC : ConvexCauchyWidthLaw)
    (P : ℂ[X]) (hd : 0 < P.natDegree) (t : ℝ)
    (hreg : Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P) :
    PolynomialLevelFavard P t := by
  intro U
  let r := Real.exp ((P.natDegree:ℝ)*t)
  let K := closure (U : Set ℂ)
  let H := closure (convexHull ℝ K)
  have hr : 0 < r := Real.exp_pos _
  have hn : 0 < (P.natDegree:ℝ) := by exact_mod_cast hd
  have hsub : K ⊆ {z : ℂ | ‖P.eval z‖ ≤ r} := by
    rw [← polynomialOpenComponents_closure_union P hd hr]
    exact subset_iUnion (fun V : polynomialOpenComponents P r => closure (V : Set ℂ)) U
  have hK : IsCompact K :=
    (isCompact_polynomial_norm_sublevel P hd r).of_isClosed_subset isClosed_closure hsub
  have hUi : IsOpen (U : Set ℂ) := by
    obtain ⟨V,x,hx,rfl⟩ := U
    exact (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn
  have hUn : (U : Set ℂ).Nonempty := by
    obtain ⟨V,x,hx,rfl⟩ := U
    refine ⟨x, mem_connectedComponentIn ?_⟩
    change ‖P.eval x‖ < r
    rw [hx.eq_zero,norm_zero]
    exact hr
  have hKi : (interior K).Nonempty :=
    hUn.mono (interior_maximal subset_closure hUi)
  have hKn : K.Nonempty := hKi.mono interior_subset
  obtain ⟨c,R,hR,hB,hMin⟩ := exists_smallest_closedBall hK hKn
  have hR' : 0 < R := by
    rcases hR.eq_or_lt with h|h
    · rw [← h, closedBall_zero] at hB
      have he : interior K ⊆ interior ({c}:Set ℂ) := interior_mono hB
      rw [interior_singleton] at he
      exact ((hKi.mono he).ne_empty rfl).elim
    · exact h
  have hKH : K ⊆ H := (subset_convexHull ℝ K).trans subset_closure
  have hHB : H ⊆ closedBall c R :=
    closure_minimal ((convexHull_subset_closedBall_iff K c R).mpr hB) isClosed_closedBall
  have hH : IsCompact H := (isCompact_closedBall c R).of_isClosed_subset isClosed_closure hHB
  have hconv : Convex ℝ H := (convex_convexHull ℝ K).closure
  have hHi : (interior H).Nonempty := hKi.mono (interior_mono hKH)
  obtain ⟨hfin, hperim⟩ := hC H hH hconv hHi
  obtain ⟨p,hp,f,v,hD,hv,hcl,hI,hfront⟩ :=
    polynomial_regular_component_has_smooth_boundary P hd hn hreg U
  have hW := planarWidth_integral_le_frontier_length_of_smooth_loop hK hKn hp hD hv hcl hI hfront
  have hUpper : (Measure.hausdorffMeasure 1 (frontier H)).toReal ≤
      (Measure.hausdorffMeasure 1 (frontier K)).toReal := by
    rw [hperim]
    simp_rw [show ∀ θ, planarWidth H θ = planarWidth K θ from planarWidth_closure_convexHull hK hKn]
    exact hW
  obtain ⟨x,hx,y,hy,z,hz,hT⟩ := smallest_closedBall_contact_triple hK hKn hR' hB hMin
  exact compact_lens_witness_of_hull_perimeter hK hKn hR' hB hMin hfin hUpper
    (hT.trans ((triangle_perimeter_le_integrated_width hK hx hy hz).trans hW))

end Lemniscate22
#print axioms Lemniscate22.polynomial_level_favard_of_cauchy
