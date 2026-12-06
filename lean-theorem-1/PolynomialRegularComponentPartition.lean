import PolynomialRegularComponentExhaustion
import Mathlib.Topology.LocallyFinite

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

def polynomialOpenComponents (P : ℂ[X]) (r : ℝ) : Set (Set ℂ) :=
  (connectedComponentIn {w : ℂ | ‖P.eval w‖ < r}) '' {w : ℂ | P.IsRoot w}

theorem polynomialOpenComponents_finite (P : ℂ[X]) (hd : 0<P.natDegree) (r : ℝ) :
    (polynomialOpenComponents P r).Finite :=
  (Polynomial.finite_setOfPred_isRoot (fun h => by simp [h] at hd)).image _

theorem polynomialOpenComponents_union (P : ℂ[X]) (hd : 0<P.natDegree) (r : ℝ) :
    (⋃ U : polynomialOpenComponents P r, (U : Set ℂ)) = {w : ℂ | ‖P.eval w‖ < r} := by
  let S := {w : ℂ | ‖P.eval w‖ < r}
  apply subset_antisymm
  · rw [iUnion_subset_iff]
    rintro ⟨U,u,h,rfl⟩
    exact connectedComponentIn_subset S u
  · intro x hx
    obtain ⟨u,hu,hur⟩ := polynomial_open_sublevel_component_has_root P hd x hx
    refine mem_iUnion.mpr ⟨⟨connectedComponentIn S u,⟨u,hur,rfl⟩⟩,?_⟩
    change x ∈ connectedComponentIn S u
    rw [← connectedComponentIn_eq hu]
    exact mem_connectedComponentIn hx

theorem polynomialOpenComponents_closure_union (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) :
    (⋃ U : polynomialOpenComponents P r, closure (U : Set ℂ)) =
      {w : ℂ | ‖P.eval w‖ ≤ r} := by
  letI : Finite (polynomialOpenComponents P r) := (polynomialOpenComponents_finite P hd r).to_subtype
  rw [← (locallyFinite_of_finite (fun U : polynomialOpenComponents P r => (U : Set ℂ))).closure_iUnion,
    polynomialOpenComponents_union P hd, polynomial_norm_sublevel_closure_open P hd hr]

theorem polynomialOpenComponents_closures_disjoint (P : ℂ[X]) {r : ℝ} (hr : 0<r)
    (hreg : ∀ z : ℂ, ‖P.eval z‖ = r → P.derivative.eval z ≠ 0) :
    Pairwise fun U V : polynomialOpenComponents P r =>
      Disjoint (closure (U : Set ℂ)) (closure (V : Set ℂ)) := by
  let S := {w : ℂ | ‖P.eval w‖ < r}
  have hs : IsOpen S := isOpen_lt P.continuous.norm continuous_const
  rintro ⟨U,x,hx,rfl⟩ ⟨V,y,hy,rfl⟩ hne
  apply Set.disjoint_left.mpr
  intro z hzU hzV
  have hxr : ‖P.eval x‖ < r := by rw [hx.eq_zero,norm_zero]; exact hr
  have hyr : ‖P.eval y‖ < r := by rw [hy.eq_zero,norm_zero]; exact hr
  have hfront {w : ℂ} (hw : z ∉ connectedComponentIn S w)
      (h : z ∈ closure (connectedComponentIn S w)) :
      z ∈ frontier (connectedComponentIn S w) := by
    rw [frontier,hs.connectedComponentIn.interior_eq]
    exact ⟨h,hw⟩
  have hh : connectedComponentIn S x = connectedComponentIn S y := by
    by_cases U : z ∈ connectedComponentIn S x
    · by_cases V : z ∈ connectedComponentIn S y
      · exact (connectedComponentIn_eq U).trans (connectedComponentIn_eq V).symm
      · have eq := polynomial_sublevel_component_frontier_subset P hyr (hfront V hzV)
        exact False.elim ((ne_of_lt (connectedComponentIn_subset S x U)) eq)
    · have eq := polynomial_sublevel_component_frontier_subset P hxr (hfront U hzU)
      exact polynomial_sublevel_components_eq_of_regular_common_closure P r (hreg z eq) hzU hzV
  exact hne (Subtype.ext hh)

end Lemniscate22
#print axioms Lemniscate22.polynomialOpenComponents_finite
#print axioms Lemniscate22.polynomialOpenComponents_union
#print axioms Lemniscate22.polynomialOpenComponents_closure_union
#print axioms Lemniscate22.polynomialOpenComponents_closures_disjoint
