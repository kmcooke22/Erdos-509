import LemniscateStatement
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Order.Compact

namespace Lemniscate22
open Set Metric
open scoped BigOperators

def FixedCoverAtCost (E : Set ℂ) (N : ℕ) (B : ℝ) : Prop :=
  ∃ (c : Fin N → ℂ) (r : Fin N → ℝ),
    (∀ i, 0 ≤ r i) ∧ E ⊆ ⋃ i, closedBall (c i) (r i) ∧ ∑ i,r i ≤ B

theorem FixedCoverAtCost.toCoveredAtCost {E : Set ℂ} {N : ℕ} {B : ℝ}
    (h : FixedCoverAtCost E N B) : CoveredAtCost E B := by
  obtain ⟨c,r,hn,hcov,hs⟩ := h
  exact ⟨N,c,r,hn,hcov,hs⟩

theorem FixedCoverAtCost.mono_size {E : Set ℂ} {N M : ℕ} {B : ℝ}
    (h : FixedCoverAtCost E N B) (hn : N ≤ M) : FixedCoverAtCost E M B := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨c,r,hr,hC,hs⟩ := h
  let C : Fin (N+d) → ℂ := Fin.addCases c (fun _ => 0)
  let R : Fin (N+d) → ℝ := Fin.addCases r (fun _ => 0)
  refine ⟨C,R,?_,?_,?_⟩
  · intro i
    refine Fin.addCases (motive := fun i => 0 ≤ R i) ?_ ?_ i
    · intro j
      simpa [R] using hr j
    · intro j
      simp [R]
  · intro z hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hC hz)
    exact mem_iUnion.mpr ⟨Fin.castAdd d i,by simpa [C,R] using hi⟩
  · rw [Fin.sum_univ_add]
    simpa [R] using hs

/-- Fixed-size covers at every slightly larger cost imply an attained cover
at the limit. Unused disks are sent to the origin, so escape of centers is
impossible. -/
theorem fixedCoverAtCost_of_forall_gt {E : Set ℂ} {N : ℕ} {B : ℝ}
    (hB : 0 ≤ B) (hE : Bornology.IsBounded E)
    (h : ∀ M > B, FixedCoverAtCost E N M) : FixedCoverAtCost E N B := by
  classical
  obtain ⟨R,hR⟩ := hE.subset_closedBall (0:ℂ)
  let R₀ := max R 0
  let M := B+1
  have hEp : E ⊆ closedBall 0 R₀ := hR.trans (closedBall_subset_closedBall (le_max_left _ _))
  have hM : 0 ≤ M := by dsimp [M]; linarith
  have hR₀ : 0 ≤ R₀ := le_max_right _ _
  let α := (Fin N → ℂ) × (Fin N → ℝ)
  let C : Set (Fin N → ℂ) := Set.pi univ (fun _ => closedBall 0 (R₀+M))
  let D : Set (Fin N → ℝ) := Set.pi univ (fun _ => Icc 0 M)
  let A : Set α := {p | ∀ z ∈ E, ∃ i : Fin N, dist z (p.1 i) ≤ p.2 i}
  let K : Set α := (C ×ˢ D) ∩ A
  let cost (p : α) : ℝ := ∑ i,p.2 i
  have hC : IsCompact C := isCompact_univ_pi fun _ => isCompact_closedBall _ _
  have hD : IsCompact D := isCompact_univ_pi fun _ => isCompact_Icc
  have hA : IsClosed A := by
    have HA : A = ⋂ z ∈ E, ⋃ i : Fin N, {p : α | dist z (p.1 i) ≤ p.2 i} := by
      ext p
      simp [A]
    rw [HA]
    apply isClosed_iInter
    intro z
    apply isClosed_iInter
    intro _
    apply isClosed_iUnion_of_finite
    intro i
    exact isClosed_le (continuous_const.dist ((continuous_apply i).comp continuous_fst))
      ((continuous_apply i).comp continuous_snd)
  have hK : IsCompact K := (hC.prod hD).inter_right hA
  have H : ∀ b ≤ M, FixedCoverAtCost E N b → ∃ p ∈ K, cost p ≤ b := by
    intro b hb H
    obtain ⟨c,r,hn,hcov,hs⟩ := H
    let c' (i : Fin N) := if (E ∩ closedBall (c i) (r i)).Nonempty then c i else 0
    have hr (i : Fin N) : r i ≤ M :=
      (Finset.single_le_sum (fun j _ => hn j) (Finset.mem_univ i)).trans (hs.trans hb)
    have hc' (i : Fin N) : c' i ∈ closedBall 0 (R₀+M) := by
      by_cases H' : (E ∩ closedBall (c i) (r i)).Nonempty
      · obtain ⟨z,hz,hzi⟩ := H'
        rw [show c' i = c i by simp [c',show (E ∩ closedBall (c i) (r i)).Nonempty from ⟨z,hz,hzi⟩]]
        apply mem_closedBall.mpr
        calc
          dist (c i) 0 ≤ dist (c i) z + dist z 0 := dist_triangle _ _ _
          _ ≤ M + R₀ := add_le_add (by rw [dist_comm]; exact (mem_closedBall.mp hzi).trans (hr i))
            (mem_closedBall.mp (hEp hz))
          _ = R₀ + M := add_comm _ _
      · rw [show c' i = 0 by simp [c',H']]
        exact mem_closedBall_self (add_nonneg hR₀ hM)
    refine ⟨(c',r),⟨⟨?_,?_⟩,?_⟩,hs⟩
    · exact fun i _ => hc' i
    · exact fun i _ => ⟨hn i,hr i⟩
    · intro z hz
      obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov hz)
      refine ⟨i,?_⟩
      change dist z (c' i) ≤ r i
      rw [show c' i = c i by simp [c',show (E ∩ closedBall (c i) (r i)).Nonempty from ⟨z,hz,hi⟩]]
      exact mem_closedBall.mp hi
  obtain ⟨p,hp,_⟩ := H M le_rfl (h M (by dsimp [M]; linarith))
  have costC : Continuous cost := continuous_finset_sum _ fun i _ =>
    (continuous_apply i).comp continuous_snd
  obtain ⟨q,hq,hmin⟩ := hK.exists_isMinOn ⟨p,hp⟩ costC.continuousOn
  have Hq : cost q ≤ B := by
    by_contra! bad
    have hqM : cost q ≤ M := (hmin hp).trans ‹cost p ≤ M›
    let b := (B+cost q)/2
    obtain ⟨s,hs,hc⟩ := H b (by dsimp [b]; linarith) (h b (by dsimp [b]; linarith))
    have hh := (hmin hs).trans hc
    dsimp [b] at hh
    linarith
  refine ⟨q.1,q.2,fun i => (hq.1.2 i (mem_univ _)).1,?_,Hq⟩
  intro z hz
  obtain ⟨i,hi⟩ := hq.2 z hz
  exact mem_iUnion.mpr ⟨i,mem_closedBall.mpr hi⟩

end Lemniscate22
#print axioms Lemniscate22.fixedCoverAtCost_of_forall_gt
