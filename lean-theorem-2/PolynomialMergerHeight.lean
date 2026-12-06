import PolynomialFullMassUpperSide
import PolynomialLevelAreaContinuity

namespace Lemniscate22
open Set Complex Polynomial Filter Metric
open scoped Polynomial

def polynomialMergerConnectedHeights (P : ℂ[X]) (n : ℝ) : Set ℝ :=
  {t | IsConnected {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*t)}}

theorem polynomial_connected_sublevel_increases {P : ℂ[X]} (hd : 0<P.natDegree)
    {r s : ℝ} (hr : 0 < r) (hrs : r<s)
    (hK : IsConnected {z : ℂ | ‖P.eval z‖ ≤ r}) :
    IsConnected {z : ℂ | ‖P.eval z‖ ≤ s} := by
  rw [← polynomial_norm_sublevel_closure_open P hd (hr.trans hrs)]
  apply IsConnected.closure
  exact polynomial_open_sublevel_connected_of_all_roots hd hK
    (fun z hz => lt_of_le_of_lt hz hrs) (fun z hz => by
      change ‖P.eval z‖ ≤ r
      rw [hz.eq_zero,norm_zero]
      exact hr.le)

theorem polynomialMergerConnectedHeights_upper {P : ℂ[X]} (hd : 0<P.natDegree)
    {n : ℝ} (hn : 0<n) :
    IsUpperSet (polynomialMergerConnectedHeights P n) := by
  intro s t hst hs
  rcases eq_or_lt_of_le hst with rfl|hlt
  · exact hs
  · exact polynomial_connected_sublevel_increases hd (Real.exp_pos _)
      (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hlt hn)) hs

theorem polynomialMergerConnectedHeights_nonempty {P : ℂ[X]} (hd : 0<P.natDegree)
    {n : ℝ} (hn : 0<n) :
    (polynomialMergerConnectedHeights P n).Nonempty := by
  let K := closedBall (0:ℂ) 1
  let Sc := {z : ℂ | P.IsRoot z}
  have hs : Sc.Finite := Polynomial.finite_setOfPred_isRoot (by intro h; simpa [h] using hd)
  obtain ⟨r,hr⟩ := hs.isBounded.subset_closedBall (0:ℂ)
  let R := max r 1
  let Q := closedBall (0:ℂ) R
  have hQ : IsConnected Q := (convex_closedBall 0 R).isConnected
    ⟨0,mem_closedBall_self (zero_le_one.trans (le_max_right _ _))⟩
  obtain ⟨M,hM⟩ := (isCompact_closedBall (0:ℂ) R).bddAbove_image P.continuous.norm.continuousOn
  let B := Real.log (max M 1)/n+1
  have E : M < Real.exp (n*B) := by
    have H : Real.log (max M 1)<n*B := by
      dsimp [B]
      have := (div_mul_cancel₀ (Real.log (max M 1)) hn.ne')
      linarith only [this,hn]
    have h := Real.exp_lt_exp.mpr H
    rw [Real.exp_log (zero_lt_one.trans_le (le_max_right M 1))] at h
    exact (le_max_left M 1).trans_lt h
  refine ⟨B,?_⟩
  change IsConnected {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*B)}
  rw [← polynomial_norm_sublevel_closure_open P hd (Real.exp_pos _)]
  apply IsConnected.closure
  exact polynomial_open_sublevel_connected_of_all_roots hd hQ
    (fun z hz => (hM (mem_image_of_mem _ hz)).trans_lt E)
    (fun z hz => closedBall_subset_closedBall (le_max_left r 1) (hr hz))

theorem connected_iInter_antitone_compact {ι X : Type*} [LinearOrder ι] [Nonempty ι]
    [TopologicalSpace X] [T2Space X] [NormalSpace X]
    (K : ι → Set X) (hK : Antitone K)
    (hc : ∀ i, IsCompact (K i)) (hn : ∀ i, IsConnected (K i)) :
    IsConnected (⋂ i, K i) := by
  have hD : Directed (· ⊇ ·) K := fun i j =>
    ⟨max i j,hK (le_max_left _ _),hK (le_max_right _ _)⟩
  refine ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hD
    (fun i => (hn i).nonempty) hc (fun i => (hc i).isClosed),?_⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed
    (isClosed_iInter fun i => (hc i).isClosed)]
  intro A B hA hB H hAB
  obtain ⟨U,V,hU,hV,hAU,hBV,hUV⟩ := normal_separation hA hB hAB
  obtain ⟨i,hi⟩ : ∃ i, K i ⊆ U ∪ V := by
    by_contra! hh
    let L (i : ι) := K i ∩ (U ∪ V)ᶜ
    have hLD : Directed (· ⊇ ·) L := fun i j =>
      ⟨max i j, inter_subset_inter_left _ (hK (le_max_left _ _)),
        inter_subset_inter_left _ (hK (le_max_right _ _))⟩
    have hLn (i : ι) : (L i).Nonempty := by
      have := Set.not_subset.mp (hh i)
      exact this
    have hLc (i : ι) : IsCompact (L i) := (hc i).inter_right (hU.union hV).isClosed_compl
    obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      L hLD hLn hLc (fun i => (hLc i).isClosed)
    have hxK : x ∈ ⋂ i, K i := mem_iInter.mpr (fun i => (mem_iInter.mp hx i).1)
    exact (mem_iInter.mp hx (Classical.choice ‹Nonempty ι›)).2
      ((union_subset_union hAU hBV) (H hxK))
  rcases (hn i).isPreconnected.subset_or_subset hU hV hUV hi with h|h
  · left
    intro x hx
    rcases H hx with hA|hB
    · exact hA
    · exact (Set.disjoint_left.mp hUV (h (mem_iInter.mp hx i)) (hBV hB)).elim
  · right
    intro x hx
    rcases H hx with hA|hB
    · exact (Set.disjoint_left.mp hUV (hAU hA) (h (mem_iInter.mp hx i))).elim
    · exact hB

/-- The first connected closed level is attained, and is strictly above
the initial level whenever the latter is disconnected. -/
theorem polynomial_last_merger_height {P : ℂ[X]} (hd : 0<P.natDegree)
    {n : ℝ} (hn : 0<n) (hbase : 0 ∉ polynomialMergerConnectedHeights P n) :
    ∃ t : ℝ, 0<t ∧ polynomialMergerConnectedHeights P n = Ici t := by
  let S := polynomialMergerConnectedHeights P n
  have hup : IsUpperSet S := polynomialMergerConnectedHeights_upper hd hn
  have hne : S.Nonempty := polynomialMergerConnectedHeights_nonempty hd hn
  have hlb : BddBelow S := ⟨0,fun s hs =>
    le_of_not_gt (fun h => hbase (hup h.le hs))⟩
  let t := sInf S
  have ht (s : ℝ) (h : t<s) : s ∈ S := by
    obtain ⟨x,hx,hxs⟩ := exists_lt_of_csInf_lt hne h
    exact hup hxs.le hx
  let K (s : Ioi t) : Set ℂ := {z | ‖P.eval z‖ ≤ Real.exp (n*s.val)}
  letI : Nonempty (Ioi t) := ⟨⟨t+1,by change t<t+1; linarith⟩⟩
  let K' (s : (Ioi t)ᵒᵈ) : Set ℂ := K (OrderDual.ofDual s)
  have hdec : Antitone K' := by
    intro s u hsu z hz
    change ‖P.eval z‖ ≤ Real.exp (n*(OrderDual.ofDual u).val) at hz
    change ‖P.eval z‖ ≤ Real.exp (n*(OrderDual.ofDual s).val)
    exact hz.trans (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left
      (show (OrderDual.ofDual u).val ≤ (OrderDual.ofDual s).val from hsu) hn.le))
  have hcn : IsConnected (⋂ s, K s) := connected_iInter_antitone_compact K' hdec
    (fun _ => isCompact_polynomial_norm_sublevel P hd _)
    (fun s => ht (OrderDual.ofDual s : Ioi t).val (OrderDual.ofDual s : Ioi t).property)
  have HE : (⋂ s, K s) = {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*t)} := by
    apply subset_antisymm
    · intro z hz
      change ‖P.eval z‖ ≤ Real.exp (n*t)
      by_contra! h
      have hpos : 0 < ‖P.eval z‖ := (Real.exp_pos _).trans h
      have hLog : n*t < Real.log ‖P.eval z‖ := (Real.lt_log_iff_exp_lt hpos).mpr h
      have H : t < Real.log ‖P.eval z‖/n := (lt_div_iff₀ hn).mpr (by simpa [mul_comm] using hLog)
      obtain ⟨s,hts,hsu⟩ := exists_between H
      have hzs : ‖P.eval z‖ ≤ Real.exp (n*s) := mem_iInter.mp hz ⟨s,hts⟩
      have hnS : n*s < Real.log ‖P.eval z‖ := by
        simpa only [mul_comm] using (lt_div_iff₀ hn).mp hsu
      exact (not_lt_of_ge hzs) ((Real.lt_log_iff_exp_lt hpos).mp hnS)
    · intro z hz
      apply mem_iInter.mpr
      intro s
      exact (show ‖P.eval z‖ ≤ Real.exp (n*t) from hz).trans
        (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left s.property.le hn.le))
  have htS : t ∈ S := by rw [HE] at hcn; exact hcn
  have hte : S = Ici t := subset_antisymm (fun s hs => csInf_le hlb hs)
    (fun _ hs => hup hs htS)
  have h0t : 0<t := by
    apply lt_of_not_ge
    intro h
    exact hbase (hup h htS)
  exact ⟨t,h0t,hte⟩

end Lemniscate22
#print axioms Lemniscate22.polynomialMergerConnectedHeights_upper
#print axioms Lemniscate22.polynomialMergerConnectedHeights_nonempty

#print axioms Lemniscate22.connected_iInter_antitone_compact

#print axioms Lemniscate22.polynomial_last_merger_height
