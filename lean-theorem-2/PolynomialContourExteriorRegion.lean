import PolynomialJordanActualComponents
import GreenSheetComponentCorrespondence
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial
noncomputable section

theorem polynomial_jordan_component_has_exterior (P : ℂ[X]) (hd : 0<P.natDegree)
    {ρ : ℝ} (hreg : ρ ∉ criticalNormValues P) {x : ℂ} (hx : ‖P.eval x‖<ρ)
    {C : Set ℂ} (hc : IsClosed C) (hlevel : C ⊆ {z : ℂ | ‖P.eval z‖ = ρ})
    (hj : MovingSofa.IsJordanCurve (Complex.orthonormalBasisOneI.repr '' C))
    (hU : frontier (connectedComponentIn {z : ℂ | ‖P.eval z‖ < ρ} x) = C) :
    ∃ V : Set ℂ, IsPreconnected V ∧ ¬Bornology.IsBounded V ∧
      (connectedComponentIn {z : ℂ | ‖P.eval z‖ < ρ} x) ∪ V = Cᶜ := by
  let e := Complex.orthonormalBasisOneI.repr
  let f := e.toHomeomorph
  obtain ⟨U',V',_,_,hUC,hVC,hUb,hVb,_,hcover,hfront,_,hcomp,_⟩ :=
    MovingSofa.jordan_separation hj
  have hcompl : e '' Cᶜ = (e '' C)ᶜ := e.toEquiv.image_compl C
  obtain ⟨u,hu⟩ := hUC.nonempty
  let y := e.symm u
  have Huy : e y = u := e.apply_symm_apply u
  have hy : y ∈ Cᶜ := by
    have H : u ∈ (e '' C)ᶜ := hcover ▸ mem_union_left V' hu
    intro hy
    exact H ⟨y,hy,Huy⟩
  have Hcomp : e '' connectedComponentIn Cᶜ y = U' := by
    change f '' connectedComponentIn Cᶜ y = U'
    rw [f.image_connectedComponentIn hy]
    change connectedComponentIn (e '' Cᶜ) (e y) = U'
    rw [hcompl,Huy]
    exact hcomp u hu
  have hb : Bornology.IsBounded (connectedComponentIn Cᶜ y) := by
    have H := e.symm.isometry.lipschitz.isBounded_image hUb
    rw [← Hcomp,image_image] at H
    simpa only [e.symm_apply_apply,image_id'] using H
  have E := polynomial_bounded_complement_component_eq_sublevel_component P hd ρ hc hlevel hy hb
  have Hfront : frontier (connectedComponentIn Cᶜ y) = C := by
    apply image_injective.mpr e.injective
    change f '' frontier (connectedComponentIn Cᶜ y) = e '' C
    rw [f.image_frontier]
    change frontier (e '' connectedComponentIn Cᶜ y) = e '' C
    rw [Hcomp,hfront]
  have hXu : connectedComponentIn {z : ℂ | ‖P.eval z‖ < ρ} x =
      connectedComponentIn Cᶜ y := by
    have hcne : C.Nonempty := by
      obtain ⟨p,_,_,hh⟩ := hj
      have : (e '' C).Nonempty := by
        rw [← hh]
        exact range_nonempty _
      exact this.of_image
    obtain ⟨w,hw⟩ := hcne
    have hP : P.derivative.eval w ≠ 0 := fun hh => hreg ⟨w,hh,hlevel hw⟩
    rw [E]
    exact polynomial_sublevel_components_eq_of_regular_common_closure P _ hP
      (frontier_subset_closure (hU.symm ▸ hw))
      (frontier_subset_closure ((E ▸ Hfront).symm ▸ hw))
  refine ⟨e.symm '' V',hVC.isPreconnected.image _ e.symm.continuous.continuousOn,?_ ,?_⟩
  · intro h
    apply hVb
    have H := e.isometry.lipschitz.isBounded_image h
    simpa only [image_image,e.apply_symm_apply,image_id'] using H
  · apply image_injective.mpr e.injective
    rw [image_union,hXu,Hcomp,hcompl]
    simpa only [image_image,e.apply_symm_apply,image_id'] using hcover
end
end Lemniscate22
#print axioms Lemniscate22.polynomial_jordan_component_has_exterior
