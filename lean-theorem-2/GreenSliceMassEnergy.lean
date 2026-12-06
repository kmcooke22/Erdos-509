import MergerMassEnergy
open scoped BigOperators
namespace Lemniscate22
open Real Set
noncomputable section

/-- Normalize the contour-wise bounds by the polynomial degree and combine
them into the merger slice estimate. -/
theorem green_slice_mass_energy {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A B : Finset ι) (hab : Disjoint A B) (hab' : A ∪ B = Finset.univ)
    (p σ e : ι → ℝ) {n M : ℝ} (hn : 0<n) (hM : 0<M)
    (hp : ∀ i, 0<p i)
    (hA : ∑ i ∈ A, p i/n = M) (hB : ∑ i ∈ B, p i/n = 1-M)
    (hσA : ∑ i ∈ A, σ i = 1) (hσB : ∀ i ∈ B, σ i=0)
    (he : ∀ i, (2*π)*(σ i-p i/n)^2/p i ≤ e i) :
    (2*π)*((1-M)/M) ≤ n * ∑ i, e i := by
  have hp' (i : ι) : 0 < p i/n := div_pos (hp i) hn
  have H := merger_two_side_mass_energy A B (fun i => p i/n) σ hM
    (fun i hi => hp' i) hA hB hσA hσB
  calc
    _ ≤ (2*π)*((∑ i ∈ A, (σ i-p i/n)^2/(p i/n)) +
        ∑ i ∈ B, (σ i-p i/n)^2/(p i/n)) :=
      mul_le_mul_of_nonneg_left H (by positivity)
    _ = ∑ i, (2*π)*((σ i-p i/n)^2/(p i/n)) := by
      rw [← Finset.sum_union hab,hab',Finset.mul_sum]
    _ ≤ n * ∑ i, e i := by
      rw [Finset.mul_sum]
      apply Finset.sum_le_sum
      intro i hi
      have E : (2*π)*((σ i-p i/n)^2/(p i/n)) =
          n*((2*π)*(σ i-p i/n)^2/p i) := by
        field_simp [hn.ne', (hp i).ne'] <;> ring
      rw [E]
      exact mul_le_mul_of_nonneg_left (he i) hn.le
end
end Lemniscate22
#print axioms Lemniscate22.green_slice_mass_energy
