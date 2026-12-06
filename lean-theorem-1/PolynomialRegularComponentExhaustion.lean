import PolynomialJordanActualComponents
import PolynomialRegularLocalSide
import Mathlib.Topology.Connected.Clopen

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

theorem polynomial_sublevel_component_frontier_subset (P : ℂ[X])
    {r : ℝ} {x : ℂ} (hx : ‖P.eval x‖ < r) :
    frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < r} x)
      ⊆ {w : ℂ | ‖P.eval w‖ = r} := by
  let S := {w : ℂ | ‖P.eval w‖ < r}
  let U := connectedComponentIn S x
  have hs : IsOpen S := isOpen_lt P.continuous.norm continuous_const
  have hu : IsOpen U := hs.connectedComponentIn
  have hcl : closure U ⊆ {w : ℂ | ‖P.eval w‖ ≤ r} :=
    closure_minimal (fun _ h => (show ‖P.eval _‖ < r from connectedComponentIn_subset S x h).le)
      (isClosed_le P.continuous.norm continuous_const)
  intro z hz
  change z ∈ frontier U at hz
  rw [frontier,hu.interior_eq] at hz
  have hzle := hcl hz.1
  apply le_antisymm hzle
  by_contra! hzlt
  let v : S := ⟨z,hzlt⟩
  have Hv : v ∈ ((↑) : S → ℂ) ⁻¹' closure U := hz.1
  change v ∈ ((↑) : S → ℂ) ⁻¹' closure (connectedComponentIn S x) at Hv
  apply hz.2
  rw [connectedComponentIn_eq_image (show x ∈ S from hx)] at Hv
  rw [hs.isOpenMap_subtype_val.preimage_closure_image Subtype.val_injective continuous_subtype_val
    _ isClosed_connectedComponent] at Hv
  change z ∈ connectedComponentIn S x
  rw [connectedComponentIn_eq_image (show x ∈ S from hx)]
  exact ⟨v,Hv,rfl⟩

theorem polynomial_regular_component_frontier_is_level_component
    (P : ℂ[X]) (hd : 0 < P.natDegree) {n t : ℝ} (hn : 0 < n)
    (ht : Real.exp (n*t) ∉ criticalNormValues P)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t)) :
    ∃ z ∈ frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t)},
      frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t)} x) =
        connectedComponentIn (frontier {w : ℂ | ‖P.eval w‖ ≤ Real.exp (n*t)}) z := by
  let r := Real.exp (n*t)
  let S := {w : ℂ | ‖P.eval w‖ < r}
  let U := connectedComponentIn S x
  have hUn : U.Nonempty := ⟨x,mem_connectedComponentIn hx⟩
  obtain ⟨q,hq⟩ := (polynomial_superlevel_connected P hd r).nonempty
  have hUne : U ≠ univ := by
    intro H
    have hq' : q ∈ U := by rw [H]; trivial
    exact (not_lt_of_ge (show r≤‖P.eval q‖ from hq.le)) (connectedComponentIn_subset S x hq')
  have hb : (frontier U).Nonempty := nonempty_frontier_iff.mpr ⟨hUn,hUne⟩
  obtain ⟨z,hz⟩ := hb
  have hzlevel := polynomial_sublevel_component_frontier_subset P hx hz
  have hzF : z ∈ frontier {w : ℂ | ‖P.eval w‖ ≤ r} := by
    rw [polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)]
    exact hzlevel
  have hzreg : P.derivative.eval z ≠ 0 := fun h => ht ⟨z,h,hzlevel⟩
  obtain ⟨y,hy,hyF⟩ := polynomial_regular_jordan_bounds_actual_component P hd hn ht hzF
  have hzy : z ∈ closure (connectedComponentIn S y) := by
    apply frontier_subset_closure
    rw [hyF]
    exact mem_connectedComponentIn hzF
  have he := polynomial_sublevel_components_eq_of_regular_common_closure P r hzreg
    (frontier_subset_closure hz) hzy
  exact ⟨z,hzF,by rw [show connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t)} x = connectedComponentIn S y from he]; exact hyF⟩

end Lemniscate22
#print axioms Lemniscate22.polynomial_sublevel_component_frontier_subset
#print axioms Lemniscate22.polynomial_regular_component_frontier_is_level_component
