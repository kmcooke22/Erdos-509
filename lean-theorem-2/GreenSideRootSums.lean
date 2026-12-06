import GreenSidePartitionMass
open scoped Polynomial BigOperators
namespace Lemniscate22
open Set Complex Polynomial Function
noncomputable section

theorem green_side_root_sum {P : ℂ[X]} {ι : Type*} [Fintype ι]
    (U : ι → Set ℂ) (K₁ K₂ : Set ℂ) (hdis : Disjoint K₁ K₂)
    (hpair : Pairwise (Disjoint on U))
    (hsep : ∀ i, Disjoint (U i) K₁ ∨ Disjoint (U i) K₂)
    (hK : ∀ z ∈ P.roots, z∈K₁∪K₂) (hcov : ∀ z ∈ P.roots, ∃ i,z∈U i) :
    letI : DecidableEq ι := Classical.decEq _
    letI : ∀ i : ι, Decidable (Disjoint (U i) K₁) := fun _ => Classical.propDecidable _
    (∑ i ∈ (Finset.univ.filter fun i => ¬Disjoint (U i) K₁), rootCountIn P (U i) 0) =
      rootCountIn P K₁ 0 ∧
    (∑ i ∈ (Finset.univ.filter fun i => Disjoint (U i) K₁), rootCountIn P (U i) 0) =
      rootCountIn P K₂ 0 := by
  classical
  simpa only [rootCountIn,map_zero,sub_zero] using
    green_side_count_partition U K₁ K₂ hdis hpair hsep P.roots hK hcov

theorem green_side_empirical_sum {κ ι : Type*} [Fintype κ] [Fintype ι]
    (U : ι → Set ℂ) (K₁ K₂ : Set ℂ) (hdis : Disjoint K₁ K₂)
    (hpair : Pairwise (Disjoint on U))
    (hsep : ∀ i, Disjoint (U i) K₁ ∨ Disjoint (U i) K₂)
    (A : κ → ℂ) (hA : ∀ j,A j ∈ K₁) (hc : ∀ j,∃ i,A j∈U i) :
    letI : DecidableEq ι := Classical.decEq _
    letI : ∀ i : ι, Decidable (Disjoint (U i) K₁) := fun _ => Classical.propDecidable _
    (∑ i ∈ (Finset.univ.filter fun i => ¬Disjoint (U i) K₁), empiricalCenterCount A (U i)) =
      Fintype.card κ ∧
    (∀ i, Disjoint (U i) K₁ → empiricalCenterCount A (U i)=0) := by
  classical
  have hdi : Disjoint (A ⁻¹' K₁) (A ⁻¹' K₂) := hdis.preimage A
  have hp : Pairwise (Disjoint on fun i => A ⁻¹' U i) :=
    fun i j hij => (hpair hij).preimage A
  have hs : ∀ i, Disjoint (A ⁻¹' U i) (A ⁻¹' K₁) ∨ Disjoint (A ⁻¹' U i) (A ⁻¹' K₂) :=
    fun i => (hsep i).imp (fun h => h.preimage A) (fun h => h.preimage A)
  have hcount :
      (∑ i ∈ (Finset.univ.filter fun i => ¬Disjoint (U i) K₁), empiricalCenterCount A (U i)) =
        Fintype.card κ := by
    have h : (∑ i ∈ (Finset.univ.filter fun i => ¬Disjoint (U i) K₁), empiricalCenterCount A (U i)) =
        (Finset.univ.filter fun j => A j ∈ K₁).card := by
      simp only [empiricalCenterCount,Finset.filter_val,Finset.card]
      apply multiset_partition_region_count
      · intro j hj c hc' d hd' h₁ h₂
        by_contra hh
        exact Set.disjoint_left.mp (hpair hh) h₁ h₂
      · intro j hj
        simp only [Finset.mem_filter,Finset.mem_univ,true_and]
        constructor
        · intro hj
          obtain ⟨i,hi⟩ := hc j
          exact ⟨i,fun H => Set.disjoint_left.mp H hi hj,hi⟩
        · intro _
          exact hA j
    rw [h]
    simp [hA]
  refine ⟨hcount,?_⟩
  intro i hi
  unfold empiricalCenterCount
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro j hj
  exact Set.disjoint_left.mp hi (Finset.mem_filter.mp hj).2 (hA j)
end
end Lemniscate22
#print axioms Lemniscate22.green_side_root_sum
#print axioms Lemniscate22.green_side_empirical_sum
