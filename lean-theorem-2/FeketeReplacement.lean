import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

namespace Lemniscate22
open Set Finset
noncomputable section
open scoped BigOperators

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def feketeRow (a : ι → ℂ) (i : ι) : ℝ :=
  ∏ j ∈ univ.erase i, ‖a i - a j‖

def feketeTotal (a : ι → ℂ) : ℝ :=
  ∏ i, feketeRow a i

/-- Split the product of all oriented pair distances into the square of
one incident row and a factor which does not depend on that point. -/
private theorem feketeTotal_split (a : ι → ℂ) (i : ι) :
    feketeTotal a = feketeRow a i ^ 2 *
      ∏ k ∈ univ.erase i, ∏ j ∈ (univ.erase k).erase i, ‖a k-a j‖ := by
  have H k (hk : k ∈ (univ : Finset ι).erase i) :
      feketeRow a k = ‖a i - a k‖ *
        ∏ j ∈ (univ.erase k).erase i, ‖a k-a j‖ := by
    rw [feketeRow, ← mul_prod_erase (univ.erase k) (fun j => ‖a k - a j‖)
      (mem_erase.mpr ⟨(mem_erase.mp hk).1.symm, mem_univ _⟩), norm_sub_rev]
  rw [feketeTotal, ← mul_prod_erase univ (feketeRow a) (mem_univ i),
    prod_congr rfl H, prod_mul_distrib, ← feketeRow, pow_two, mul_assoc]

theorem feketeRow_nonneg (a : ι → ℂ) (i : ι) :
    0 ≤ feketeRow a i := Finset.prod_nonneg fun _ _ => norm_nonneg _

/-- The point-replacement inequality for a nondegenerate maximizing tuple. -/
theorem feketeRow_update_le (a : ι → ℂ) (i : ι) (z : ℂ) (ha : Function.Injective a)
    (hmax : feketeTotal (Function.update a i z) ≤ feketeTotal a) :
    (∏ j ∈ univ.erase i, ‖z - a j‖) ≤ feketeRow a i := by
  have H : (∏ k ∈ univ.erase i, ∏ j ∈ (univ.erase k).erase i,
      ‖Function.update a i z k - Function.update a i z j‖) =
      ∏ k ∈ univ.erase i, ∏ j ∈ (univ.erase k).erase i, ‖a k-a j‖ := by
    apply prod_congr rfl
    intro k hk
    apply prod_congr rfl
    intro j hj
    rw [Function.update_of_ne (mem_erase.mp hk).1, Function.update_of_ne (mem_erase.mp hj).1]
  have hpos : 0 < ∏ k ∈ univ.erase i, ∏ j ∈ (univ.erase k).erase i, ‖a k-a j‖ := by
    apply Finset.prod_pos
    intro k hk
    apply Finset.prod_pos
    intro j hj
    exact norm_pos_iff.mpr (sub_ne_zero.mpr (ha.ne (mem_erase.mp (mem_erase.mp hj).2).1.symm))
  rw [feketeTotal_split _ i, feketeTotal_split _ i, H] at hmax
  have hh := (mul_le_mul_iff_of_pos_right hpos).mp hmax
  have hm := sq_le_sq.mp hh
  have hr := feketeRow_nonneg a i
  have hl := feketeRow_nonneg (Function.update a i z) i
  rw [abs_of_nonneg hl, abs_of_nonneg hr] at hm
  have hu : feketeRow (Function.update a i z) i =
      ∏ j ∈ univ.erase i, ‖z - a j‖ := by
    unfold feketeRow
    apply prod_congr rfl
    intro j hj
    rw [Function.update_self, Function.update_of_ne (mem_erase.mp hj).1]
  rwa [hu] at hm

theorem exists_max_feketeTotal {K : Set ℂ} (hK : IsCompact K) {b : ι → ℂ}
    (hb : ∀ i, b i ∈ K) (hbi : Function.Injective b) :
    ∃ a : ι → ℂ, (∀ i, a i ∈ K) ∧ Function.Injective a ∧
      ∀ c : ι → ℂ, (∀ i, c i ∈ K) → feketeTotal c ≤ feketeTotal a := by
  let S : Set (ι → ℂ) := Set.pi Set.univ (fun _ => K)
  have hC : IsCompact S := isCompact_univ_pi fun _ => hK
  have hB : b ∈ S := fun i _ => hb i
  have hcont : Continuous (feketeTotal (ι := ι)) := by
    unfold feketeTotal feketeRow
    exact continuous_finsetProd _ fun i _ => continuous_finsetProd _ fun j _ =>
      ((continuous_apply i).sub (continuous_apply j)).norm
  obtain ⟨a, ha, hmax⟩ := hC.exists_isMaxOn ⟨b,hB⟩ hcont.continuousOn
  have hpos : 0 < feketeTotal b := by
    apply Finset.prod_pos
    intro i hi
    apply Finset.prod_pos
    intro j hj
    exact norm_pos_iff.mpr (sub_ne_zero.mpr (hbi.ne (mem_erase.mp hj).1.symm))
  have hT : 0 < feketeTotal a := hpos.trans_le (hmax hB)
  have hinj : Function.Injective a := by
    intro i j hij
    by_contra hne
    have h0 : feketeRow a i = 0 := by
      apply Finset.prod_eq_zero (mem_erase.mpr ⟨Ne.symm hne, mem_univ _⟩)
      rw [hij, sub_self, norm_zero]
    have h00 : feketeTotal a = 0 := Finset.prod_eq_zero (mem_univ i) h0
    exact (ne_of_gt hT) h00
  exact ⟨a, fun i => ha i (Set.mem_univ i), hinj, fun c hc => hmax (fun i _ => hc i)⟩

end
end Lemniscate22
#print axioms Lemniscate22.feketeRow_update_le

#print axioms Lemniscate22.exists_max_feketeTotal

namespace Lemniscate22
open Set Finset
open scoped BigOperators

/-- A uniform bound on ordered products produces one finite tuple in the
set and one omitted index whose remaining factors are uniformly small. -/
theorem exists_fekete_omission {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    {K : Set ℂ} (hK : IsCompact K) {b : ι → ℂ}
    (hb : ∀ i, b i ∈ K) (hbi : Function.Injective b)
    {B : ℝ} (hB : 0 < B)
    (hbound : ∀ c : ι → ℂ, (∀ i, c i ∈ K) → feketeTotal c ≤ B ^ Fintype.card ι) :
    ∃ (a : ι → ℂ) (i : ι), (∀ j, a j ∈ K) ∧ Function.Injective a ∧
      ∀ z ∈ K, (∏ j ∈ univ.erase i, ‖z - a j‖) ≤ B := by
  obtain ⟨a, ha, hai, hmax⟩ := exists_max_feketeTotal hK hb hbi
  have hex : ∃ i, feketeRow a i ≤ B := by
    by_contra hn
    push Not at hn
    have hh : (∏ _ : ι, B) < ∏ i, feketeRow a i :=
      Finset.prod_lt_prod_of_nonempty (fun _ _ => hB) (fun i _ => hn i)
        Finset.univ_nonempty
    rw [Finset.prod_const, Finset.card_univ, ← feketeTotal] at hh
    exact (not_lt_of_ge (hbound a ha)) hh
  obtain ⟨i, hi⟩ := hex
  refine ⟨a, i, ha, hai, fun z hz => (?_ : _ ≤ feketeRow a i).trans hi⟩
  apply feketeRow_update_le a i z hai
  apply hmax
  intro j
  by_cases hji : j = i
  · simpa [hji] using hz
  · simpa [Function.update_of_ne hji] using ha j

end Lemniscate22
#print axioms Lemniscate22.exists_fekete_omission
