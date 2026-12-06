import PolynomialGreenNoHoles
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

/-- At a noncritical point the part of the sublevel in a sufficiently small open
neighborhood is preconnected: in polynomial coordinates it is a convex lens. -/
theorem polynomial_regular_local_sublevel_preconnected (P : ℂ[X]) {z : ℂ}
    (hd : P.derivative.eval z ≠ 0) (r : ℝ) :
    ∃ N : Set ℂ, IsOpen N ∧ z ∈ N ∧
      IsPreconnected (N ∩ {w : ℂ | ‖P.eval w‖ < r}) := by
  let H := (P.hasStrictDerivAt z).hasStrictFDerivAt_equiv hd
  let e := H.toOpenPartialHomeomorph P.eval
  have hzS : z ∈ e.source := H.mem_toOpenPartialHomeomorph_source
  have hzT : P.eval z ∈ e.target := H.image_mem_toOpenPartialHomeomorph_target
  obtain ⟨δ,hδ,hsub⟩ := Metric.isOpen_iff.mp e.open_target _ hzT
  let N := e.source ∩ P.eval ⁻¹' ball (P.eval z) δ
  refine ⟨N,e.open_source.inter (isOpen_ball.preimage P.continuous),
    ⟨hzS,mem_ball_self hδ⟩,?_⟩
  let V := ball (P.eval z) δ ∩ ball (0:ℂ) r
  have hV : V ⊆ e.target := fun _ h => hsub h.1
  have E : N ∩ {w : ℂ | ‖P.eval w‖ < r} = e.symm '' V := by
    ext w
    constructor
    · rintro ⟨⟨hwS,hwB⟩,hwL⟩
      exact ⟨P.eval w,⟨hwB,mem_ball_zero_iff.mpr hwL⟩,e.left_inv hwS⟩
    · rintro ⟨y,hy,rfl⟩
      have hs := e.map_target (hV hy)
      have he : P.eval (e.symm y) = y := e.right_inv (hV hy)
      refine ⟨⟨hs,?_⟩,?_⟩
      · change P.eval (e.symm y) ∈ ball (P.eval z) δ
        rw [he]; exact hy.1
      · change ‖P.eval (e.symm y)‖ < r
        rw [he]
        exact mem_ball_zero_iff.mp hy.2
  rw [E]
  exact ((convex_ball (P.eval z) δ).inter (convex_ball (0:ℂ) r)).isPreconnected.image _
    (e.continuousOn_symm.mono hV)

/-- Distinct regular sublevel components cannot have a common closure point at
which the derivative is nonzero. -/
theorem polynomial_sublevel_components_eq_of_regular_common_closure
    (P : ℂ[X]) (r : ℝ) {x y z : ℂ} (hd : P.derivative.eval z ≠ 0)
    (hx : z ∈ closure (connectedComponentIn {w : ℂ | ‖P.eval w‖ < r} x))
    (hy : z ∈ closure (connectedComponentIn {w : ℂ | ‖P.eval w‖ < r} y)) :
    connectedComponentIn {w : ℂ | ‖P.eval w‖ < r} x =
      connectedComponentIn {w : ℂ | ‖P.eval w‖ < r} y := by
  let S := {w : ℂ | ‖P.eval w‖ < r}
  obtain ⟨N,hN,hz,hcon⟩ := polynomial_regular_local_sublevel_preconnected P hd r
  obtain ⟨p,hpN,hpx⟩ := mem_closure_iff.mp hx N hN hz
  obtain ⟨q,hqN,hqy⟩ := mem_closure_iff.mp hy N hN hz
  have hp : p ∈ N ∩ S := ⟨hpN,connectedComponentIn_subset S x hpx⟩
  have hq : q ∈ N ∩ S := ⟨hqN,connectedComponentIn_subset S y hqy⟩
  have hqx := hcon.subset_connectedComponentIn hp inter_subset_right hq
  exact (connectedComponentIn_eq hpx).trans
    ((connectedComponentIn_eq hqx).trans (connectedComponentIn_eq hqy).symm)

end Lemniscate22
#print axioms Lemniscate22.polynomial_regular_local_sublevel_preconnected
#print axioms Lemniscate22.polynomial_sublevel_components_eq_of_regular_common_closure
