import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Multiset.Filter
import Mathlib.Tactic
open scoped BigOperators
namespace Lemniscate22
open Set Finset
noncomputable section

private theorem count_filter_cons {α : Type*} (x : α) (m : Multiset α)
    (p : α → Prop) [DecidablePred p] :
    ((x::ₘm).filter p).card = (if p x then 1 else 0)+ (m.filter p).card := by
  by_cases h : p x <;> simp [h,Multiset.filter_cons] <;> omega

/-- Finite counting measure, with multiplicities, is additive over a
partition of its support. Membership equivalence is required only on the
multiset support, so regions can extend beyond the mass being counted. -/
theorem multiset_partition_region_count {α ι : Type*} [DecidableEq ι]
    (m : Multiset α) (S : Finset ι) (U : ι → Set α) (A : Set α)
    [DecidablePred (· ∈ A)] [∀ i, DecidablePred (· ∈ U i)]
    (hdis : ∀ x ∈ m, ∀ i ∈ S, ∀ j ∈ S, x ∈ U i → x ∈ U j → i=j)
    (hcover : ∀ x ∈ m, x ∈ A ↔ ∃ i ∈ S, x ∈ U i) :
    (∑ i ∈ S, (m.filter (· ∈ U i)).card) = (m.filter (· ∈ A)).card := by
  induction m using Multiset.induction_on with
  | empty => simp
  | cons x m ih =>
    have hx : x ∈ x::ₘm := Multiset.mem_cons_self _ _
    have hN : (∑ i ∈ S, if x∈U i then (1:ℕ) else 0) = if x∈A then 1 else 0 := by
      by_cases ha : x∈A
      · obtain ⟨j,hj,hxj⟩ := (hcover x hx).mp ha
        rw [if_pos ha,Finset.sum_eq_single j]
        · exact if_pos hxj
        · intro i hi hij
          exact if_neg fun hxi => hij (hdis x hx i hi j hj hxi hxj)
        · exact fun H => (H hj).elim
      · rw [if_neg ha]
        apply Finset.sum_eq_zero
        intro i hi
        exact if_neg fun hxi => ha ((hcover x hx).mpr ⟨i,hi,hxi⟩)
    simp_rw [count_filter_cons]
    rw [Finset.sum_add_distrib, hN, ih]
    · exact fun y hy => hdis y (Multiset.mem_cons_of_mem hy)
    · exact fun y hy => hcover y (Multiset.mem_cons_of_mem hy)

end
end Lemniscate22
#print axioms Lemniscate22.multiset_partition_region_count
