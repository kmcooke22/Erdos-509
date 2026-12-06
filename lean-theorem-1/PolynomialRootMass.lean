import PolynomialRootTuples
import PolynomialGreenNoHoles
import Mathlib.Topology.Connected.TotallyDisconnected

namespace Lemniscate22
open Set Complex Polynomial Filter Function Metric
open scoped Topology Polynomial
noncomputable section

def rootCountIn (P : ℂ[X]) (U : Set ℂ) (w : ℂ) : ℕ :=
  by classical exact ((P-C w).roots.filter (· ∈ U)).card

theorem rootCountIn_eq_of_tuple_agreement {P : ℂ[X]} {U : Set ℂ} {w v : ℂ}
    {f g : Fin P.natDegree → ℂ} (hf : P-C w = ∏ i,(X-C (f i)))
    (hg : P-C v = ∏ i,(X-C (g i))) (h : ∀ i, f i ∈ U ↔ g i ∈ U) :
    rootCountIn P U w = rootCountIn P U v := by
  classical
  unfold rootCountIn
  rw [← polynomial_root_tuple_of_factor hf,← polynomial_root_tuple_of_factor hg,
    List.ofFn_eq_map,List.ofFn_eq_map]
  simp only [← Multiset.map_coe,Multiset.filter_map,Multiset.card_map]
  congr 1
  exact Multiset.filter_congr (fun i _ => h i)

theorem continuous_rootCountIn_target_ball {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {R : ℝ} {U : Set ℂ} (hUo : IsOpen U)
    (hVo : IsOpen ({z : ℂ | ‖P.eval z‖<R} \ U)) :
    Continuous (fun w : ball (0:ℂ) R => rootCountIn P U w.val) := by
  classical
  apply continuous_iff_isClosed.mpr
  intro T _
  apply IsSeqClosed.isClosed
  intro w w₀ hT hw
  have W : Tendsto (fun j => (w j).val) atTop (𝓝 w₀.val) := continuous_subtype_val.continuousAt.tendsto.comp hw
  choose z hz using fun j => polynomial_exists_root_tuple hm hd (w j : ℂ)
  have H (j : ℕ) := polynomial_root_tuple_factor hm hd (hz j)
  let K := {z : ℂ | ‖P.eval z‖≤R}
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd R
  have hK' : IsCompact (Set.pi univ (fun _ : Fin P.natDegree => K)) :=
    isCompact_univ_pi fun _ => hK
  have hZ (j : ℕ) : z j ∈ Set.pi univ (fun _ => K) := by
    intro i _
    change ‖P.eval (z j i)‖≤R
    rw [polynomial_root_tuple_eval (H j)]
    exact (mem_ball_zero_iff.mp (w j).2).le
  obtain ⟨z₀,_,φ,hφ,hz₀⟩ := hK'.tendsto_subseq hZ
  have Wφ : Tendsto (fun j => (w (φ j)).val) atTop (𝓝 w₀.val) :=
    W.comp hφ.tendsto_atTop
  have H₀ := polynomial_factor_tuple_tendsto Wφ hz₀ (fun j => H (φ j))
  have hzS (i : Fin P.natDegree) : ‖P.eval (z₀ i)‖<R := by
    rw [polynomial_root_tuple_eval H₀ i]
    exact mem_ball_zero_iff.mp w₀.2
  have M (i : Fin P.natDegree) : ∀ᶠ j in atTop, z (φ j) i ∈ U ↔ z₀ i ∈ U := by
    have Z := tendsto_pi_nhds.mp hz₀ i
    by_cases h : z₀ i ∈ U
    · filter_upwards [Z.eventually (hUo.mem_nhds h)] with j hj
      exact iff_of_true hj h
    · have Hc : z₀ i ∈ {z : ℂ | ‖P.eval z‖<R} \ U := ⟨hzS i,h⟩
      filter_upwards [Z.eventually (hVo.mem_nhds Hc)] with j hj
      exact iff_of_false hj.2 h
  have A : ∀ᶠ j in atTop, ∀ i, z (φ j) i ∈ U ↔ z₀ i ∈ U := eventually_all.mpr M
  obtain ⟨j,hj⟩ := A.exists
  have EQ := rootCountIn_eq_of_tuple_agreement (H (φ j)) H₀ hj
  change rootCountIn P U w₀.val ∈ T
  exact EQ ▸ hT (φ j)

/-- The multiplicity count is invariant throughout the entire target disk.
The statement does not require regular target values. -/
theorem rootCountIn_const_on_target_ball {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {R : ℝ} (hR : 0<R) {U : Set ℂ} (hUo : IsOpen U)
    (hVo : IsOpen ({z : ℂ | ‖P.eval z‖<R} \ U))
    {w : ℂ} (hw : ‖w‖<R) : rootCountIn P U w = rootCountIn P U 0 := by
  let w' : ball (0:ℂ) R := ⟨w,mem_ball_zero_iff.mpr hw⟩
  let z' : ball (0:ℂ) R := ⟨0,by simpa using hR⟩
  have hp : PreconnectedSpace (ball (0:ℂ) R) := isPreconnected_iff_preconnectedSpace.mp (convex_ball (0:ℂ) R).isPreconnected
  exact hp.constant (continuous_rootCountIn_target_ball hm hd hUo hVo) (x := w') (y := z')

theorem isOpen_sdiff_connectedComponentIn {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X]
    {S : Set X} (hS : IsOpen S) (x : X) :
    IsOpen (S \ connectedComponentIn S x) := by
  rw [isOpen_iff_mem_nhds]
  intro y hy
  have hyc : y ∈ connectedComponentIn S y := mem_connectedComponentIn hy.1
  have J : connectedComponentIn S y ⊆ S \ connectedComponentIn S x := by
    intro z hz
    refine ⟨connectedComponentIn_subset _ _ hz,fun h => hy.2 ?_⟩
    rw [connectedComponentIn_eq h,← connectedComponentIn_eq hz]
    exact hyc
  exact mem_of_superset (hS.connectedComponentIn.mem_nhds hyc) J

theorem polynomial_component_root_mass_const (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree)
    {R : ℝ} (hR : 0<R) (x : ℂ) {w : ℂ} (hw : ‖w‖<R) :
    let U := connectedComponentIn {z : ℂ | ‖P.eval z‖<R} x
    rootCountIn P U w = rootCountIn P U 0 := by
  have hS : IsOpen {z : ℂ | ‖P.eval z‖<R} := isOpen_lt P.continuous.norm continuous_const
  exact rootCountIn_const_on_target_ball hm hd hR hS.connectedComponentIn
    (isOpen_sdiff_connectedComponentIn hS x) hw

end
end Lemniscate22
#print axioms Lemniscate22.continuous_rootCountIn_target_ball

#print axioms Lemniscate22.polynomial_component_root_mass_const
