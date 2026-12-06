import PolynomialRegularComponentMeasures

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal BigOperators

/-- A lower closed component cannot straddle a component of a strictly
higher open level. This uses the higher level strictly, not regularity
of its boundary. -/
theorem polynomial_lower_component_in_upper_or_disjoint {P : ℂ[X]} (hd : 0<P.natDegree)
    {r R : ℝ} (hr : 0<r) (hR : r<R)
    (V : polynomialOpenComponents P r) (a : ℂ) :
    let U := connectedComponentIn {z : ℂ | ‖P.eval z‖<R} a
    closure (V : Set ℂ) ⊆ U ∨ Disjoint (closure (V : Set ℂ)) U := by
  intro U
  by_cases h : Disjoint (closure (V : Set ℂ)) U
  · exact Or.inr h
  · left
    obtain ⟨z,hz,hzU⟩ := not_disjoint_iff.mp h
    let S := {z : ℂ | ‖P.eval z‖<R}
    have hConn : IsPreconnected (closure (V : Set ℂ)) := by
      obtain ⟨a,_,ha⟩ := V.property
      rw [← ha]
      exact isPreconnected_connectedComponentIn.closure
    have hSub : closure (V : Set ℂ) ⊆ S := by
      have H : closure (V : Set ℂ) ⊆ (⋃ W : polynomialOpenComponents P r, closure (W : Set ℂ)) :=
        subset_iUnion (fun W : polynomialOpenComponents P r => closure (W : Set ℂ)) V
      rw [polynomialOpenComponents_closure_union P hd hr] at H
      exact fun z hz => (H hz).trans_lt hR
    have H := hConn.subset_connectedComponentIn hz hSub
    unfold U at hzU ⊢
    have he : connectedComponentIn S z = connectedComponentIn S a := (connectedComponentIn_eq hzU).symm
    rwa [he] at H

/-- Restricting the regular lower level to a selected set of upper
components retains precisely those lower components lying inside. -/
theorem polynomial_selected_restriction_partition {P : ℂ[X]} (hd : 0<P.natDegree)
    {r R : ℝ} (hr : 0<r) (hR : r<R) {ι : Type*} (a : ι → ℂ) :
    let U := ⋃ i, connectedComponentIn {z : ℂ | ‖P.eval z‖<R} (a i)
    let W := {V : polynomialOpenComponents P r // closure (V : Set ℂ) ⊆ U}
    (U ∩ {z : ℂ | ‖P.eval z‖≤r}) = (⋃ v : W, closure ((v.val : polynomialOpenComponents P r) : Set ℂ)) ∧
    (U ∩ frontier {z : ℂ | ‖P.eval z‖≤r}) =
      (⋃ v : W, frontier (closure ((v.val : polynomialOpenComponents P r) : Set ℂ))) := by
  intro U W
  have hAux (V : polynomialOpenComponents P r) {z : ℂ} (hz : z ∈ closure (V : Set ℂ))
      (hU : z ∈ U) : closure (V : Set ℂ) ⊆ U := by
    obtain ⟨i,hi⟩ := mem_iUnion.mp hU
    rcases polynomial_lower_component_in_upper_or_disjoint hd hr hR V (a i) with H|H
    · exact H.trans (subset_iUnion (fun i => connectedComponentIn {z : ℂ | ‖P.eval z‖<R} (a i)) i)
    · exact False.elim (Set.disjoint_left.mp H hz hi)
  have hSub (V : polynomialOpenComponents P r) : closure (V : Set ℂ) ⊆
      {z : ℂ | ‖P.eval z‖≤r} := by
    rw [← polynomialOpenComponents_closure_union P hd hr]
    exact subset_iUnion (fun W : polynomialOpenComponents P r => closure (W : Set ℂ)) V
  constructor
  · ext z
    constructor
    · rintro ⟨hzU,hz⟩
      rw [← polynomialOpenComponents_closure_union P hd hr] at hz
      obtain ⟨V,hV⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨⟨V,hAux V hV hzU⟩,hV⟩
    · intro h
      obtain ⟨V,hV⟩ := mem_iUnion.mp h
      exact ⟨V.property hV,hSub V.val hV⟩
  · ext z
    constructor
    · rintro ⟨hzU,hz⟩
      rw [← polynomialOpenComponents_frontiers_union P hd hr] at hz
      obtain ⟨V,hV⟩ := mem_iUnion.mp hz
      have H := hAux V (frontier_subset_closure hV) hzU
      exact mem_iUnion.mpr ⟨⟨V,H⟩,by rwa [polynomialOpenComponent_frontier_closure P hd hr V]⟩
    · intro h
      obtain ⟨V,hV⟩ := mem_iUnion.mp h
      have hV' : z ∈ frontier (V.val : Set ℂ) := by
        rwa [polynomialOpenComponent_frontier_closure P hd hr V.val] at hV
      refine ⟨V.property (frontier_subset_closure hV'),?_⟩
      rw [← polynomialOpenComponents_frontiers_union P hd hr]
      exact mem_iUnion.mpr ⟨V.val,hV'⟩

end Lemniscate22
#print axioms Lemniscate22.polynomial_lower_component_in_upper_or_disjoint
#print axioms Lemniscate22.polynomial_selected_restriction_partition
