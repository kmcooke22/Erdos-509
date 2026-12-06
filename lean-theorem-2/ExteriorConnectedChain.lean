import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Connected.Clopen
namespace Lemniscate22
open Set Metric Relation

/-- The finite short-step chain relation on a connected metric subset is
universal, without a path-connectedness assumption. -/
theorem connected_short_chain {α : Type*} [PseudoMetricSpace α]
    {K : Set α} (hK : IsPreconnected K) {δ : ℝ} (hδ : 0<δ) (a b : K) :
    ReflTransGen (fun x y : K => dist x y < δ) a b := by
  let R : K → K → Prop := fun x y => dist x y < δ
  let S : Set K := {z | ReflTransGen R a z}
  have hS : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    refine Filter.mem_of_superset (ball_mem_nhds x hδ) ?_
    intro y hy
    have hr : R x y := by simpa only [R,mem_ball,dist_comm] using hy
    exact ReflTransGen.tail hx hr
  have hC : IsOpen Sᶜ := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    refine Filter.mem_of_superset (ball_mem_nhds x hδ) ?_
    intro y hy hyS
    exact hx (ReflTransGen.tail hyS (show R y x from hy))
  letI : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hK
  have hc : IsClopen S := ⟨by simpa only [compl_compl] using hC.isClosed_compl, hS⟩
  have ha : a ∈ S := ReflTransGen.refl
  change b ∈ S
  exact (hc.eq_univ ⟨a,ha⟩).symm ▸ mem_univ b

end Lemniscate22
#print axioms Lemniscate22.connected_short_chain
