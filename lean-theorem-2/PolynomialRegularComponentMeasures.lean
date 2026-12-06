import PolynomialRegularComponentPartition
import PolynomialIsoperimetryVerified

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Function
open scoped Polynomial ENNReal

theorem polynomialOpenComponent_frontier_closure (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) (U : polynomialOpenComponents P r) :
    frontier (closure (U : Set ℂ)) = frontier (U : Set ℂ) := by
  refine frontier_closure_subset.antisymm ?_
  obtain ⟨x,hx,he⟩ := U.property
  have hx' : ‖P.eval x‖<r := by rw [hx.eq_zero,norm_zero]; exact hr
  rw [← he]
  let V := connectedComponentIn {w : ℂ | ‖P.eval w‖<r} x
  let K := {w : ℂ | ‖P.eval w‖≤r}
  have hVK : closure V ⊆ K := closure_minimal
    (fun z hz => (show ‖P.eval z‖<r from connectedComponentIn_subset {w : ℂ | ‖P.eval w‖ < r} x hz).le)
    (isClosed_le P.continuous.norm continuous_const)
  intro z hz
  have hzK : z ∈ frontier K := by
    rw [show frontier K = {z : ℂ | ‖P.eval z‖ = r} from polynomial_norm_sublevel_frontier P hd hr]
    exact polynomial_sublevel_component_frontier_subset P hx' hz
  exact ⟨subset_closure (frontier_subset_closure hz),fun h => hzK.2 (interior_mono hVK h)⟩

theorem polynomialOpenComponents_frontiers_union (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) :
    (⋃ U : polynomialOpenComponents P r, frontier (U : Set ℂ)) =
      frontier {w : ℂ | ‖P.eval w‖ ≤ r} := by
  apply le_antisymm
  · rw [iUnion_subset_iff,polynomial_norm_sublevel_frontier P hd hr]
    rintro ⟨U,x,hx,rfl⟩
    have hx' : ‖P.eval x‖ < r := by rw [hx.eq_zero,norm_zero]; exact hr
    exact polynomial_sublevel_component_frontier_subset P hx'
  · intro z hz
    have hzK := (isCompact_polynomial_norm_sublevel P hd r).isClosed.frontier_subset hz
    have heq : ‖P.eval z‖ = r := by
      rwa [polynomial_norm_sublevel_frontier P hd hr] at hz
    rw [← polynomialOpenComponents_closure_union P hd hr] at hzK
    obtain ⟨U,hU⟩ := mem_iUnion.mp hzK
    have ho : IsOpen (U : Set ℂ) := by
      obtain ⟨x,_,h⟩ := U.property
      rw [← h]
      exact (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn
    refine mem_iUnion.mpr ⟨U,?_⟩
    rw [frontier,ho.interior_eq]
    refine ⟨hU,fun hzU => ?_⟩
    have hS : z ∈ {w : ℂ | ‖P.eval w‖ < r} := by
      rw [← polynomialOpenComponents_union P hd r]
      exact mem_iUnion.mpr ⟨U,hzU⟩
    exact (ne_of_lt hS) heq

theorem polynomialOpenComponents_measure_sum (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) (hreg : ∀ z : ℂ, ‖P.eval z‖ = r → P.derivative.eval z ≠ 0)
    (μ : Measure ℂ) :
    μ {w : ℂ | ‖P.eval w‖ ≤ r} = ∑' U : polynomialOpenComponents P r, μ (closure (U : Set ℂ)) := by
  letI : Finite (polynomialOpenComponents P r) := (polynomialOpenComponents_finite P hd r).to_subtype
  rw [← polynomialOpenComponents_closure_union P hd hr]
  exact measure_iUnion (polynomialOpenComponents_closures_disjoint P hr hreg)
    (fun _ => isClosed_closure.measurableSet)

theorem polynomialOpenComponents_perimeter_sum (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (hr : 0<r) (hreg : ∀ z : ℂ, ‖P.eval z‖ = r → P.derivative.eval z ≠ 0) :
    Measure.hausdorffMeasure 1 (frontier {w : ℂ | ‖P.eval w‖ ≤ r}) =
      ∑' U : polynomialOpenComponents P r, Measure.hausdorffMeasure 1 (frontier (U : Set ℂ)) := by
  letI : Finite (polynomialOpenComponents P r) := (polynomialOpenComponents_finite P hd r).to_subtype
  rw [← polynomialOpenComponents_frontiers_union P hd hr]
  apply measure_iUnion _ (fun _ => isClosed_frontier.measurableSet)
  intro U V hne
  exact (polynomialOpenComponents_closures_disjoint P hr hreg hne).mono
    frontier_subset_closure frontier_subset_closure

end Lemniscate22
#print axioms Lemniscate22.polynomialOpenComponent_frontier_closure
#print axioms Lemniscate22.polynomialOpenComponents_frontiers_union
#print axioms Lemniscate22.polynomialOpenComponents_measure_sum
#print axioms Lemniscate22.polynomialOpenComponents_perimeter_sum
