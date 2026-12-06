import LensGeometryInterface

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter Metric
open scoped Polynomial ENNReal Topology
noncomputable section

theorem polynomial_open_sublevel_connected_of_all_roots {P : ℂ[X]} (hd : 0<P.natDegree)
    {K : Set ℂ} (hK : IsConnected K) {R : ℝ}
    (hSub : K ⊆ {z : ℂ | ‖P.eval z‖<R})
    (hroot : ∀ z,P.IsRoot z → z ∈ K) :
    IsConnected {z : ℂ | ‖P.eval z‖<R} := by
  let S := {z : ℂ | ‖P.eval z‖<R}
  obtain ⟨x,hx⟩ := hK.nonempty
  have kc : K ⊆ connectedComponentIn S x := hK.isPreconnected.subset_connectedComponentIn hx hSub
  have E : S = connectedComponentIn S x := by
    refine antisymm ?_ (connectedComponentIn_subset _ _)
    intro z hz
    obtain ⟨w,hw,hr⟩ := polynomial_open_sublevel_component_has_root P hd z hz
    have W := kc (hroot w hr)
    rw [connectedComponentIn_eq W,← connectedComponentIn_eq hw]
    exact mem_connectedComponentIn hz
  change IsConnected S
  rw [E]
  exact isConnected_connectedComponentIn_iff.mpr (hSub hx)

theorem polynomial_obtain_full_mass_upper_side (P : ℂ[X]) (hd : 0<P.natDegree)
    {n : ℝ} (hn : 0<n) (T : ℝ) :
    ∃ B : ℝ, T<B ∧
      (∀ t≤T,{z : ℂ | ‖P.eval z‖≤Real.exp (n*t)} ⊆ polynomialUpperBandComponent P n B 0) ∧
      rootCountIn P (polynomialUpperBandComponent P n B 0) 0=P.natDegree := by
  classical
  let K := {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*T)}
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd _
  obtain ⟨r,hr⟩ := hK.isBounded.subset_closedBall (0:ℂ)
  let Q := closedBall (0:ℂ) (max r 0)
  have hQ : IsConnected Q := (convex_closedBall (0:ℂ) (max r 0)).isConnected
    ⟨0,mem_closedBall_self (le_max_right _ _)⟩
  have kQ : K ⊆ Q := hr.trans (closedBall_subset_closedBall (le_max_left _ _))
  obtain ⟨M,hM⟩ := (isCompact_closedBall (x := (0:ℂ)) (r := max r 0)).bddAbove_image
    P.continuous.norm.continuousOn
  let B := max T (Real.log (max M 1)/n)+1
  have ht : T<B := (le_max_left _ _).trans_lt (lt_add_one _)
  have HB : Real.log (max M 1)/n < B := (le_max_right _ _).trans_lt (lt_add_one _)
  have H : Real.log (max M 1)<n*B := by
    have Z := (div_lt_iff₀ hn).mp HB
    rwa [mul_comm] at Z
  have H' : M < Real.exp (n*B) := by
    have e := Real.exp_lt_exp.mpr H
    rw [Real.exp_log (zero_lt_one.trans_le (le_max_right M 1))] at e
    exact (le_max_left M 1).trans_lt e
  let S := {z : ℂ | ‖P.eval z‖<Real.exp (n*B)}
  have HS : Q ⊆ S := fun z hz => (hM (mem_image_of_mem _ hz)).trans_lt H'
  have hRoots : ∀ z,P.IsRoot z → z ∈ K := by
    intro z hz
    change ‖P.eval z‖≤Real.exp (n*T)
    rw [show P.eval z=0 from hz,norm_zero]
    positivity
  have U : polynomialUpperBandComponent P n B 0 = S := by
    apply IsPreconnected.connectedComponentIn _ (HS (mem_closedBall_self (le_max_right _ _)))
    exact (polynomial_open_sublevel_connected_of_all_roots hd hQ HS
      (fun z hz => kQ (hRoots z hz))).isPreconnected
  refine ⟨B,ht,?_,?_⟩
  · intro t ht z hz
    rw [U]
    exact HS (kQ (le_trans hz (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht hn.le))))
  · unfold rootCountIn
    rw [map_zero,sub_zero]
    have P0 : P≠0 := by
      intro e
      rw [e,natDegree_zero] at hd
      omega
    have K' : P.roots.filter (· ∈ polynomialUpperBandComponent P n B 0) = P.roots := by
      apply Multiset.filter_eq_self.mpr
      intro z hz
      rw [U]
      exact HS (kQ (hRoots z ((mem_roots P0).mp hz)))
    rw [K',IsAlgClosed.card_roots_eq_natDegree]

/-- With no auxiliary large side to choose, the conditional numerical bound
now uses only the whole-level geometric certificates. -/
theorem polynomial_radius_lt_24_of_whole_level_geometry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {r : ℝ} (hr : 0<r)
    (hpieces : ∀ t ∈ Ioo 0 saturationTime,
      Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      Nonempty (LensComponentData r (polynomialLogSublevelArea P P.natDegree t)
        (Measure.hausdorffMeasure 1 (frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal))
    (harea : polynomialLogSublevelArea P P.natDegree saturationTime ≤
      Real.pi*(Real.exp saturationTime)^2) :
    r<12/5 := by
  obtain ⟨B,hB,hsub,hmass⟩ := polynomial_obtain_full_mass_upper_side P hd
    (show (0:ℝ)<P.natDegree by exact_mod_cast hd) saturationTime
  let U := polynomialUpperBandComponent P P.natDegree B 0
  have HA (t : ℝ) (ht : t≤saturationTime) :
      polynomialRestrictedLogSublevelArea P P.natDegree U t = polynomialLogSublevelArea P P.natDegree t := by
    unfold polynomialRestrictedLogSublevelArea polynomialLogSublevelArea
    rw [inter_eq_right.mpr (hsub t ht)]
  have HL (t : ℝ) (ht : t≤saturationTime) :
      U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} =
          frontier {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} := by
    have hc := (isCompact_polynomial_norm_sublevel P hd (Real.exp ((P.natDegree:ℝ)*t))).isClosed
    exact inter_eq_right.mpr ((hc.frontier_subset).trans (hsub t ht))
  apply polynomial_full_mass_radius_lt_24_of_component_data P hm hd hr 0 hB.le hmass
  · dsimp only
    intro t ht hreg
    rw [HA t ht.2.le,HL t ht.2.le]
    exact hpieces t ht hreg
  · rw [HA saturationTime le_rfl]
    exact harea

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_obtain_full_mass_upper_side

#print axioms Lemniscate22.polynomial_radius_lt_24_of_whole_level_geometry
