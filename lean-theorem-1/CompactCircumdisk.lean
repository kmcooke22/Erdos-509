import PolynomialRegularComponentMeasures

namespace Lemniscate22
open Set Metric MeasureTheory Polynomial
open scoped Polynomial
noncomputable section

def enclosingRadiusAt {X : Type*} [MetricSpace X] (K : Set X) (c : X) : ℝ :=
  sSup ((fun x => dist x c) '' K)

theorem enclosingRadiusAt_attained {X : Type*} [MetricSpace X] {K : Set X}
    (hK : IsCompact K) (hN : K.Nonempty) (c : X) :
    ∃ x ∈ K, dist x c = enclosingRadiusAt K c ∧ ∀ y ∈ K, dist y c ≤ enclosingRadiusAt K c := by
  obtain ⟨x,hx,hm⟩ := hK.exists_isMaxOn hN (continuous_id.dist continuous_const).continuousOn
  have H : ∀ y ∈ K, dist y c ≤ dist x c := fun y hy => hm hy
  have E : enclosingRadiusAt K c = dist x c := by
    unfold enclosingRadiusAt
    refine le_antisymm (csSup_le (hN.image _) ?_) (le_csSup ?_ ⟨x,hx,rfl⟩)
    · rintro _ ⟨y,hy,rfl⟩
      exact H y hy
    · refine ⟨dist x c,?_⟩
      rintro _ ⟨y,hy,rfl⟩
      exact H y hy
  exact ⟨x,hx,E.symm,fun y hy => E ▸ H y hy⟩

theorem enclosingRadiusAt_lipschitz {X : Type*} [MetricSpace X] {K : Set X}
    (hK : IsCompact K) (hN : K.Nonempty) :
    LipschitzWith 1 (enclosingRadiusAt K) := by
  apply LipschitzWith.of_dist_le_mul
  intro c d
  obtain ⟨x,hx,hxe,Hx⟩ := enclosingRadiusAt_attained hK hN c
  obtain ⟨y,hy,hye,Hy⟩ := enclosingRadiusAt_attained hK hN d
  rw [Real.dist_eq,NNReal.coe_one,one_mul,abs_le]
  constructor
  · linarith [dist_triangle y c d, Hx y hy]
  · linarith [dist_triangle x d c, Hy x hx,dist_comm d c]

/-- A compact nonempty set in a proper metric space has a minimum closed ball. -/
theorem exists_smallest_closedBall {X : Type*} [MetricSpace X] [ProperSpace X]
    {K : Set X} (hK : IsCompact K) (hN : K.Nonempty) :
    ∃ (c : X) (r : ℝ), 0 ≤ r ∧ K ⊆ closedBall c r ∧
      ∀ (d : X) (s : ℝ), K ⊆ closedBall d s → r ≤ s := by
  obtain ⟨p,hp⟩ := hN
  have hN : K.Nonempty := ⟨p,hp⟩
  let R := enclosingRadiusAt K p
  obtain ⟨q,hq,heq,Hq⟩ := enclosingRadiusAt_attained hK hN p
  have hR : 0 ≤ R := by change 0 ≤ enclosingRadiusAt K p; rw [← heq]; exact dist_nonneg
  have hpB : p ∈ closedBall p R := mem_closedBall_self hR
  obtain ⟨c,hc,hmin⟩ := (isCompact_closedBall p R).exists_isMinOn ⟨p,hpB⟩
    (enclosingRadiusAt_lipschitz hK hN).continuous.continuousOn
  obtain ⟨w,hw,hwe,Hw⟩ := enclosingRadiusAt_attained hK hN c
  refine ⟨c,enclosingRadiusAt K c, by rw [← hwe]; exact dist_nonneg,
    fun x hx => mem_closedBall.mpr (Hw x hx), ?_⟩
  intro d s hd
  obtain ⟨u,hu,hue,Hu⟩ := enclosingRadiusAt_attained hK hN d
  have hds : enclosingRadiusAt K d ≤ s := hue ▸ (mem_closedBall.mp (hd hu))
  by_cases hdb : d ∈ closedBall p R
  · exact (hmin hdb).trans hds
  · have H : R < dist d p := lt_of_not_ge hdb
    have hdp : dist p d ≤ s := mem_closedBall.mp (hd hp)
    have HC : enclosingRadiusAt K c ≤ R := hmin hpB
    linarith [dist_comm p d]

/-- A disk covers the convex hull exactly when it covers the original set. -/
theorem convexHull_subset_closedBall_iff (K : Set ℂ) (c : ℂ) (r : ℝ) :
    convexHull ℝ K ⊆ closedBall c r ↔ K ⊆ closedBall c r :=
  ⟨(subset_convexHull ℝ K).trans,fun h => convexHull_min h (convex_closedBall c r)⟩

end
end Lemniscate22
#print axioms Lemniscate22.enclosingRadiusAt_attained
#print axioms Lemniscate22.enclosingRadiusAt_lipschitz
#print axioms Lemniscate22.exists_smallest_closedBall
#print axioms Lemniscate22.convexHull_subset_closedBall_iff
