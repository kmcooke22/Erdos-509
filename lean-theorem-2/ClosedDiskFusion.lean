import FixedDiskCoverLimit

namespace Lemniscate22
open Set Metric
open scoped BigOperators

/-- Two touching or overlapping closed discs are contained in a disc
whose radius is the sum of their radii. -/
theorem closed_disk_fusion {a b : ℂ} {r s : ℝ} (hr : 0≤r) (hs : 0≤s)
    (hab : dist a b≤r+s) :
    ∃ c : ℂ, closedBall a r ∪ closedBall b s ⊆ closedBall c (r+s) := by
  by_cases hzero : r+s=0
  · have hd : a=b := dist_le_zero.mp (hzero ▸ hab)
    have hrr : r=0 := by linarith
    have hss : s=0 := by linarith
    subst b
    simp [hrr,hss]
  · have hp : 0<r+s := lt_of_le_of_ne (add_nonneg hr hs) (Ne.symm hzero)
    let c := a+((s/(r+s):ℝ):ℂ)*(b-a)
    have H : ‖b-a‖ ≤ r+s := by simpa only [dist_eq_norm, norm_sub_rev] using hab
    have hA : dist a c ≤ s := by
      have e : a-c = -(((s/(r+s):ℝ):ℂ)*(b-a)) := by dsimp [c]; ring
      rw [dist_eq_norm,e,norm_neg,norm_mul,Complex.norm_of_nonneg (div_nonneg hs hp.le)]
      exact (mul_le_mul_of_nonneg_left H (div_nonneg hs hp.le)).trans_eq
        (div_mul_cancel₀ _ hzero)
    have hB : dist b c ≤ r := by
      have er : 1-s/(r+s) = r/(r+s) := by field_simp; ring
      have e : b-c = (((r/(r+s):ℝ):ℂ)*(b-a)) := by
        rw [← er]
        dsimp [c]
        push_cast
        ring
      rw [dist_eq_norm,e,norm_mul,Complex.norm_of_nonneg (div_nonneg hr hp.le)]
      exact (mul_le_mul_of_nonneg_left H (div_nonneg hr hp.le)).trans_eq
        (div_mul_cancel₀ _ hzero)
    refine ⟨c,?_⟩
    rintro z (hz|hz)
    · exact mem_closedBall.mpr ((dist_triangle z a c).trans
        (add_le_add (mem_closedBall.mp hz) hA))
    · exact mem_closedBall.mpr ((dist_triangle z b c).trans
        ((add_le_add (mem_closedBall.mp hz) hB).trans_eq (add_comm _ _)))

/-- A finite cover indexed by any finite type can be presented as a
fixed-length cover with that type's cardinality. -/
theorem fixed_cover_of_fintype {ι : Type*} [Fintype ι] {K : Set ℂ} {B : ℝ}
    (c : ι → ℂ) (r : ι → ℝ) (hr : ∀ i, 0≤r i)
    (hcov : K ⊆ ⋃ i, closedBall (c i) (r i)) (hSum : ∑ i,r i ≤ B) :
    FixedCoverAtCost K (Fintype.card ι) B := by
  classical
  let e := (Fintype.equivFin ι).symm
  refine ⟨c ∘ e,r ∘ e,fun i => hr _,?_,?_⟩
  · intro z hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov hz)
    obtain ⟨j,rfl⟩ := e.surjective i
    exact mem_iUnion.mpr ⟨j,hi⟩
  · change (∑ i, r (e i)) ≤ B
    rw [e.sum_comp]
    exact hSum

end Lemniscate22
#print axioms Lemniscate22.closed_disk_fusion
#print axioms Lemniscate22.fixed_cover_of_fintype
