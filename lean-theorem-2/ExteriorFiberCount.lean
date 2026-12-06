import PolynomialExteriorRootBranch
import PolynomialRootMass
open scoped Topology Polynomial
namespace Lemniscate22
open Set Complex Polynomial Filter Function Metric
noncomputable section

def exteriorFiberCount (P : ℂ[X]) (G : ℂ → ℂ) (w : ℂ) : ℕ :=
  by classical exact ((P-C (w^P.natDegree)).roots.filter (fun z => G z=w)).card

private theorem exterior_count_tuple {P : ℂ[X]} {G : ℂ → ℂ} {w : ℂ}
    {f : Fin P.natDegree → ℂ} (hf : P-C (w^P.natDegree) = ∏ i,(X-C (f i))) :
    exteriorFiberCount P G w = (Finset.univ.filter fun i => G (f i)=w).card := by
  classical
  unfold exteriorFiberCount
  rw [← polynomial_root_tuple_of_factor hf,List.ofFn_eq_map]
  simp only [← Multiset.map_coe,Multiset.filter_map,Multiset.card_map,Finset.filter_val,Finset.card]
  congr 1

private theorem eventually_color_one {f : ℕ → ℂ} {x : ℂ} {d : ℕ} (hd : 0<d)
    (hf : Tendsto f atTop (𝓝 x)) (hp : ∀ j,(f j)^d=1) :
    ∀ᶠ j in atTop, f j=1 ↔ x=1 := by
  classical
  let S : Set ℂ := ↑(nthRootsFinset d (1:ℂ))
  have hS (j : ℕ) : f j∈S := (mem_nthRootsFinset hd _).mpr (hp j)
  by_cases hx : x=1
  · subst x
    have hC : IsClosed (S\{1}) := ((Finset.finite_toSet _).sdiff : (S\{1}).Finite).isClosed
    have hN : (S\{1})ᶜ ∈ 𝓝 (1:ℂ) := hC.isOpen_compl.mem_nhds (by simp)
    filter_upwards [hf.eventually hN] with j hj
    have hj' : f j = 1 := by
      by_contra hh
      exact hj ⟨hS j,hh⟩
    simp [hj']
  · filter_upwards [hf.eventually ((isClosed_singleton (x := (1:ℂ))).isOpen_compl.mem_nhds hx)]
      with j hj
    exact iff_of_false hj hx

/-- The number of preimages under the normalized polynomial root branch
is locally constant with multiplicity, even at possible critical values. -/
theorem continuous_exterior_fiber_count {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {v : ℝ} (hv : 0≤v) {G : ℂ → ℂ}
    (hG : ContinuousOn G {z : ℂ | v<‖P.eval z‖})
    (hp : ∀ z : ℂ, v<‖P.eval z‖ → G z ^ P.natDegree = P.eval z) :
    Continuous (fun w : {w : ℂ | v<‖w‖^P.natDegree} => exteriorFiberCount P G w.val) := by
  classical
  let S := {w : ℂ | v<‖w‖^P.natDegree}
  change Continuous (fun w : S => exteriorFiberCount P G w.val)
  apply continuous_iff_isClosed.mpr
  intro D _
  apply IsSeqClosed.isClosed
  intro w w₀ hD hw
  have hw' : Tendsto (fun j => (w j).val) atTop (𝓝 w₀.val) :=
    continuous_subtype_val.continuousAt.tendsto.comp hw
  let q (j : ℕ) := (w j).val ^ P.natDegree
  have hq : Tendsto q atTop (𝓝 (w₀.val^P.natDegree)) := hw'.pow _
  obtain ⟨R,hR⟩ := (isBounded_range_of_tendsto q hq).exists_norm_le
  choose z hz using fun j => polynomial_exists_root_tuple hm hd (q j)
  have H (j : ℕ) := polynomial_root_tuple_factor hm hd (hz j)
  let K := {z : ℂ | ‖P.eval z‖≤R}
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd R
  have hK' : IsCompact (Set.pi univ (fun _ : Fin P.natDegree => K)) := isCompact_univ_pi fun _ => hK
  have hZ (j : ℕ) : z j ∈ Set.pi univ (fun _ : Fin P.natDegree => K) := by
    intro i _
    change ‖P.eval (z j i)‖≤R
    rw [polynomial_root_tuple_eval (H j)]
    exact hR _ ⟨j,rfl⟩
  obtain ⟨z₀,_,φ,hφ,hz₀⟩ := hK'.tendsto_subseq hZ
  have Wφ : Tendsto (fun j => (w (φ j)).val) atTop (𝓝 w₀.val) := hw'.comp hφ.tendsto_atTop
  have H₀ := polynomial_factor_tuple_tendsto (hq.comp hφ.tendsto_atTop) hz₀ (fun j => H (φ j))
  have pos (w : S) : (w:ℂ) ≠ 0 := by
    intro E
    have H := w.property
    change v<‖(w:ℂ)‖^P.natDegree at H
    rw [E,norm_zero,zero_pow hd.ne'] at H
    exact hv.not_gt H
  have hzsub (j : ℕ) (i : Fin P.natDegree) : v<‖P.eval (z j i)‖ := by
    rw [polynomial_root_tuple_eval (H j),show q j = (w j).val^P.natDegree from rfl,norm_pow]
    exact (w j).property
  have hz0sub (i : Fin P.natDegree) : v<‖P.eval (z₀ i)‖ := by
    rw [polynomial_root_tuple_eval H₀,norm_pow]
    exact w₀.property
  have M (i : Fin P.natDegree) : ∀ᶠ j in atTop, G (z (φ j) i) = (w (φ j)).val ↔ G (z₀ i) = w₀.val := by
    have Z : Tendsto (fun j => z (φ j) i) atTop (𝓝 (z₀ i)) := tendsto_pi_nhds.mp hz₀ i
    have Z' : Tendsto (fun j => z (φ j) i) atTop (𝓝[{z : ℂ | v<‖P.eval z‖}] (z₀ i)) :=
      tendsto_nhdsWithin_iff.mpr ⟨Z,Filter.Eventually.of_forall (fun j => hzsub (φ j) i)⟩
    have GG : Tendsto (fun j => G (z (φ j) i)) atTop (𝓝 (G (z₀ i))) :=
      (hG (z₀ i) (hz0sub i)).tendsto.comp Z'
    have T : Tendsto (fun j => G (z (φ j) i)/(w (φ j)).val) atTop (𝓝 (G (z₀ i)/w₀.val)) :=
      GG.div Wφ (pos w₀)
    have hp' (j : ℕ) : (G (z (φ j) i)/(w (φ j)).val)^P.natDegree=1 := by
      rw [div_pow,hp _ (hzsub (φ j) i),polynomial_root_tuple_eval (H (φ j))]
      exact div_self (pow_ne_zero _ (pos (w (φ j))))
    filter_upwards [eventually_color_one hd T hp'] with j hj
    rwa [div_eq_iff (pos (w (φ j))),div_eq_iff (pos w₀),one_mul,one_mul] at hj
  have HH : ∀ᶠ j in atTop, ∀ i, G (z (φ j) i) = (w (φ j)).val ↔ G (z₀ i) = w₀.val :=
    eventually_all.mpr M
  obtain ⟨j,hj⟩ := HH.exists
  have EQ : exteriorFiberCount P G (w (φ j)).val = exteriorFiberCount P G w₀.val := by
    rw [exterior_count_tuple (H (φ j)),exterior_count_tuple H₀]
    congr 1
    exact Finset.filter_congr (fun i hi => hj i)
  change exteriorFiberCount P G w₀.val ∈ D
  exact EQ ▸ hD (φ j)

end
end Lemniscate22
#print axioms Lemniscate22.continuous_exterior_fiber_count
