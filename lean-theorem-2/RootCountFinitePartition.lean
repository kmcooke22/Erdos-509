import PolynomialRootMass

namespace Lemniscate22
open Set Complex Polynomial
open scoped BigOperators Polynomial Function

theorem multiset_card_filter_disjoint_iUnion {α ι : Type*} [Fintype ι]
    (U : ι → Set α) (hD : Pairwise (Disjoint on U)) (s : Multiset α) :
    by classical exact (s.filter (· ∈ ⋃ i, U i)).card = ∑ i, (s.filter (· ∈ U i)).card := by
  classical
  induction s using Multiset.induction_on with
  | empty => simp
  | @cons a s ih =>
    have hI : (if a ∈ ⋃ i, U i then 1 else 0 : ℕ) =
        ∑ i, if a ∈ U i then 1 else 0 := by
      by_cases h : a ∈ ⋃ i, U i
      · obtain ⟨i,hi⟩ := mem_iUnion.mp h
        rw [if_pos h,Finset.sum_eq_single i]
        · simp [hi]
        · intro j _ hj
          exact if_neg (fun hjU => Set.disjoint_left.mp (hD hj) hjU hi)
        · simp
      · rw [if_neg h,Finset.sum_eq_zero]
        intro i _
        exact if_neg (fun hi => h (mem_iUnion.mpr ⟨i,hi⟩))
    have hcons (K : Set α) : ((a::ₘs).filter (· ∈ K)).card =
        (if a∈K then 1 else 0) + (s.filter (· ∈ K)).card := by
      by_cases H : a∈K <;> simp [H,Nat.add_comm]
    simp only [hcons,Finset.sum_add_distrib,hI,ih]

theorem rootCountIn_disjoint_iUnion {ι : Type*} [Fintype ι] (P : ℂ[X]) (w : ℂ)
    (U : ι → Set ℂ) (hD : Pairwise (Disjoint on U)) :
    rootCountIn P (⋃ i, U i) w = ∑ i, rootCountIn P (U i) w := by
  classical
  exact multiset_card_filter_disjoint_iUnion U hD (P-C w).roots

end Lemniscate22
#print axioms Lemniscate22.rootCountIn_disjoint_iUnion
