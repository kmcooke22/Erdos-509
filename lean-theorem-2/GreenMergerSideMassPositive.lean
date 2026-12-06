import GreenMergerSideCapacity
import PolynomialMergerSplit
open scoped Polynomial
namespace Lemniscate22
open Set Complex Real Polynomial Metric
noncomputable section

theorem green_side_has_positive_root_mass_and_capacity {P : ℂ[X]} (hd : 0<P.natDegree)
    {ρ : ℝ} (hρ : 1<ρ) (K₁ K₂ : Set ℂ) (hK : IsCompact K₁) (hKne : K₁.Nonempty)
    (hcover : K₁∪K₂={z : ℂ | ‖P.eval z‖≤1})
    (hsep : ∀ x ∈ {z : ℂ | ‖P.eval z‖<ρ}, Disjoint
      (connectedComponentIn {z : ℂ | ‖P.eval z‖<ρ} x) K₁ ∨ Disjoint
      (connectedComponentIn {z : ℂ | ‖P.eval z‖<ρ} x) K₂) :
    0 < rootCountIn P K₁ 0 ∧ 0 < Complex.logCapacity K₁ := by
  classical
  obtain ⟨x,hx₁⟩ := hKne
  let S := {z : ℂ | ‖P.eval z‖<ρ}
  let U := connectedComponentIn S x
  have hS : IsOpen S := isOpen_lt P.continuous.norm continuous_const
  have hx₀ : x ∈ {z : ℂ | ‖P.eval z‖≤1} := hcover ▸ mem_union_left K₂ hx₁
  have hx : x ∈ S := (show ‖P.eval x‖≤1 from hx₀).trans_lt hρ
  have hd₂ : Disjoint U K₂ := (hsep x hx).resolve_left
    (fun H => Set.disjoint_left.mp H (mem_connectedComponentIn hx) hx₁)
  obtain ⟨z,hz,hzP⟩ := polynomial_open_sublevel_component_has_root P hd x hx
  have hSub : U ∩ {z : ℂ | ‖P.eval z‖≤1} ⊆ K₁ := by
    intro y hy
    have hY : y ∈ K₁∪K₂ := hcover.symm ▸ hy.2
    exact hY.resolve_right (fun h => Set.disjoint_left.mp hd₂ hy.1 h)
  have hz₀ : ‖P.eval z‖=0 := by rw [hzP.eq_zero,norm_zero]
  have hzK : z∈K₁ := hSub ⟨hz,hz₀.le.trans zero_le_one⟩
  refine ⟨?_,?_⟩
  · have hP : P ≠ 0 := by
      intro H
      rw [H,natDegree_zero] at hd
      exact lt_irrefl _ hd
    have H : z∈P.roots := (mem_roots hP).mpr hzP
    have H' : z∈ P.roots.filter (·∈K₁) := Multiset.mem_filter.mpr ⟨H,hzK⟩
    simpa only [rootCountIn,map_zero,sub_zero] using
      Nat.zero_lt_of_lt (Multiset.card_pos_iff_exists_mem.mpr ⟨z,H'⟩)
  · let D := U ∩ {y : ℂ | ‖P.eval y‖<1}
    have hD : IsOpen D := hS.connectedComponentIn.inter
      (isOpen_lt P.continuous.norm continuous_const)
    have hzD : z∈D := by
      refine ⟨hz,?_⟩
      change ‖P.eval z‖<1
      rw [hz₀]
      exact zero_lt_one
    obtain ⟨r,hr,hball⟩ := Metric.isOpen_iff.mp hD z hzD
    have H : closedBall z (r/2) ⊆ K₁ := by
      intro y hy
      have h : y ∈ ball z r := (mem_closedBall.mp hy).trans_lt (by linarith)
      have h' := hball h
      refine hSub ⟨h'.1,?_⟩
      change ‖P.eval y‖≤1
      exact (show ‖P.eval y‖<1 from h'.2).le
    have H' := Complex.logCapacity_mono H hK.isBounded
    rw [Complex.logCapacity_closedBall _ (by positivity)] at H'
    exact (by positivity : 0<r/2).trans_le H'

theorem green_side_root_counts_sum {P : ℂ[X]} (hd : 0<P.natDegree) (K₁ K₂ : Set ℂ)
    (hdis : Disjoint K₁ K₂) (hcover : K₁∪K₂={z : ℂ | ‖P.eval z‖≤1}) :
    rootCountIn P K₁ 0 + rootCountIn P K₂ 0 = P.natDegree := by
  classical
  have h (z : ℂ) (hz : z ∈ P.roots) : z∈K₁ ∨ z∈K₂ := by
    have H : z ∈ {z : ℂ | ‖P.eval z‖≤1} := by
      change ‖P.eval z‖≤1
      rw [(isRoot_of_mem_roots hz).eq_zero,norm_zero]
      norm_num
    have H' : z∈K₁∪K₂ := hcover.symm ▸ H
    exact H'
  have H : P.roots.filter (· ∈ K₂) = P.roots.filter (· ∉ K₁) := by
    apply Multiset.filter_congr
    intro z hz
    exact ⟨fun h₂ h₁ => Set.disjoint_left.mp hdis h₁ h₂, fun hh => (h z hz).resolve_left hh⟩
  simp only [rootCountIn,map_zero,sub_zero,H,← Multiset.card_add,Multiset.filter_add_not]
  exact IsAlgClosed.card_roots_eq_natDegree

end
end Lemniscate22
#print axioms Lemniscate22.green_side_has_positive_root_mass_and_capacity
#print axioms Lemniscate22.green_side_root_counts_sum
