import PolynomialJordanInterior
import MovingSofa.Curve.Jordan.Separation

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

/-- A boundary circle of a regular polynomial level is the exact frontier
of a bounded open sublevel component, not merely a curve in that frontier. -/
theorem polynomial_regular_jordan_bounds_actual_component
    (P : ℂ[X]) (hd : 0 < P.natDegree) {n t : ℝ} (hn : 0 < n)
    (ht : Real.exp (n*t) ∉ criticalNormValues P)
    {z : ℂ} (hz : z ∈ frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t)}) :
    ∃ x ∈ {w : ℂ | ‖P.eval w‖ < Real.exp (n*t)},
      frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t)} x) =
        connectedComponentIn (frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t)}) z := by
  let r := Real.exp (n*t)
  let C := connectedComponentIn (frontier {w : ℂ | ‖P.eval w‖ ≤ r}) z
  obtain ⟨p,hp,γ,hγ,hrange⟩ := polynomial_regular_frontier_jordan P hd hn ht hz
  let e := Complex.orthonormalBasisOneI.repr
  let f := e.toHomeomorph
  let φ := (AddCircle.homeomorphCircle hp.ne').symm
  have hj : MovingSofa.IsJordanCurve (e '' C) := by
    refine ⟨e ∘ γ ∘ φ,e.continuous.comp (γ.continuous.comp φ.continuous),
      e.injective.comp (hγ.comp φ.injective),?_⟩
    rw [range_comp,range_comp,φ.surjective.range_eq,image_univ,hrange]
  obtain ⟨U,V,_,_,hU,_,hUb,_,_,hcover,hfront,_,hcomp,_⟩ := MovingSofa.jordan_separation hj
  obtain ⟨u,hu⟩ := hU.nonempty
  let x := e.symm u
  have Hux : e x = u := e.apply_symm_apply u
  have hx : x ∈ Cᶜ := by
    have H : u ∈ (e '' C)ᶜ := hcover ▸ mem_union_left V hu
    intro hx
    exact H ⟨x,hx,Hux⟩
  have Hcomp : e '' connectedComponentIn Cᶜ x = U := by
    change f '' connectedComponentIn Cᶜ x = U
    rw [f.image_connectedComponentIn hx]
    change connectedComponentIn (e '' Cᶜ) (e x) = U
    have J : e '' Cᶜ = (e '' C)ᶜ := e.toEquiv.image_compl C
    rw [J,Hux]
    exact hcomp u hu
  have hb : Bornology.IsBounded (connectedComponentIn Cᶜ x) := by
    have H := e.symm.isometry.lipschitz.isBounded_image hUb
    rw [← Hcomp, image_image] at H
    simpa only [e.symm_apply_apply, image_id'] using H
  have hc : IsClosed C := by
    letI : Fact (0 < p) := ⟨hp⟩
    rw [← show range γ = C from hrange]
    exact (isCompact_range γ.continuous).isClosed
  have hlevel : C ⊆ {w : ℂ | ‖P.eval w‖ = r} := by
    rw [← polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)]
    exact connectedComponentIn_subset _ _
  have E := polynomial_bounded_complement_component_eq_sublevel_component P hd r hc hlevel hx hb
  refine ⟨x, connectedComponentIn_subset _ _ ((le_of_eq E) (mem_connectedComponentIn hx)), ?_⟩
  rw [← E]
  apply image_injective.mpr e.injective
  change f '' frontier (connectedComponentIn Cᶜ x) = e '' C
  rw [f.image_frontier]
  change frontier (e '' connectedComponentIn Cᶜ x) = e '' C
  rw [Hcomp,hfront]

end Lemniscate22
#print axioms Lemniscate22.polynomial_regular_jordan_bounds_actual_component
