import PolynomialGreenNoHoles

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

/-- Any bounded region enclosed by a subset of the level boundary is a whole
open sublevel component. This uses no smoothness or critical-value assumption. -/
theorem polynomial_bounded_complement_component_eq_sublevel_component
    (P : ℂ[X]) (hd : 0 < P.natDegree) (r : ℝ) {C : Set ℂ}
    (hc : IsClosed C) (hlevel : C ⊆ {z : ℂ | ‖P.eval z‖ = r})
    {x : ℂ} (hx : x ∈ Cᶜ)
    (hb : Bornology.IsBounded (connectedComponentIn Cᶜ x)) :
    connectedComponentIn Cᶜ x = connectedComponentIn {z : ℂ | ‖P.eval z‖ < r} x := by
  let U := connectedComponentIn Cᶜ x
  let S : Set ℂ := {z | r < ‖P.eval z‖}
  let T : Set ℂ := {z | ‖P.eval z‖ < r}
  have sub_gt : S ⊆ Cᶜ := fun z hz hzc => (ne_of_gt hz) (hlevel hzc)
  have sub_lt : T ⊆ Cᶜ := fun z hz hzc => (ne_of_lt hz) (hlevel hzc)
  have hle : ∀ z ∈ U, ‖P.eval z‖ ≤ r := by
    intro z hz
    by_contra! h
    have heq := connectedComponentIn_eq hz
    have hh := (polynomial_superlevel_connected P hd r).isPreconnected.subset_connectedComponentIn h sub_gt
    rw [← heq] at hh
    have : Bornology.IsBounded (connectedComponentIn S z) := hb.subset
      ((connectedComponentIn_subset S z).trans hh)
    exact polynomial_superlevel_component_unbounded P hd z h this
  have hu : IsOpen U := hc.isOpen_compl.connectedComponentIn
  have hstrict : U ⊆ T := by
    intro z hz
    have himg : IsOpen (P.eval '' U) :=
      (P.isOpenQuotientMap_eval hd.ne').isOpenMap U hu
    have hsub : P.eval '' U ⊆ closedBall 0 r := by
      rintro _ ⟨w,hw,rfl⟩
      exact mem_closedBall_zero_iff.mpr (hle w hw)
    have ht : P.eval z ∈ interior (closedBall 0 r) :=
      interior_maximal hsub himg ⟨z,hz,rfl⟩
    rw [interior_closedBall'] at ht
    exact mem_ball_zero_iff.mp ht
  have hxU : x ∈ U := mem_connectedComponentIn hx
  have hU : IsPreconnected U := isPreconnected_connectedComponentIn
  exact le_antisymm (hU.subset_connectedComponentIn hxU hstrict)
    ((isPreconnected_connectedComponentIn :
      IsPreconnected (connectedComponentIn T x)).subset_connectedComponentIn
      (mem_connectedComponentIn (hstrict hxU)) ((connectedComponentIn_subset T x).trans sub_lt))

end Lemniscate22
#print axioms Lemniscate22.polynomial_bounded_complement_component_eq_sublevel_component
