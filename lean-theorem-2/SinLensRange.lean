import SinTaylor
namespace Lemniscate22
open Filter Finset
open scoped Topology
noncomputable section

private theorem shifted_sine_terms {x : ℝ} (hx : 0≤x) (h : x^2≤10) :
  Antitone (fun i : ℕ => sinTerm x (i+1)) := by
  apply antitone_nat_of_succ_le
  intro i
  apply sinTerm_step hx
  push_cast
  have hi : 0≤(i:ℝ) := by positivity
  nlinarith only [h,hi,sq_nonneg (i:ℝ)]

private theorem shift_sum (x : ℝ) (k : ℕ) :
    sinPoly (k+1) x = x - ∑ i ∈ range k, (-1)^i * sinTerm x (i+1) := by
  unfold sinPoly
  rw [Finset.sum_range_succ']
  simp only [pow_succ, pow_zero, one_mul]
  have hh : (∑ i ∈ range k, ((-1:ℝ)^i * -1) * sinTerm x (i+1)) =
      -(∑ i ∈ range k, (-1)^i * sinTerm x (i+1)) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [hh]
  simp [sinTerm,sub_eq_add_neg,add_comm]

/-- Alternating sine bounds through π; only the first term is peeled off. -/
theorem sin_alternating_lens {x : ℝ} (hx : 0≤x) (h : x^2≤10) (k : ℕ) :
    sinPoly (2*k+2) x ≤ Real.sin x ∧ Real.sin x ≤ sinPoly (2*k+1) x := by
  have ht : Tendsto (fun n => sinPoly n x) atTop (𝓝 (Real.sin x)) := by
    simpa only [sinPoly,sinTerm,mul_div_assoc] using (Real.hasSum_sin x).tendsto_sum_nat
  have ht' := ht.comp (tendsto_add_atTop_nat 1)
  have hlim : Tendsto (fun n => ∑ i ∈ range n, (-1:ℝ)^i*sinTerm x (i+1))
      atTop (𝓝 (x - Real.sin x)) := by
    convert tendsto_const_nhds.sub ht' using 1
    funext n
    change _ = x - sinPoly (n+1) x
    rw [shift_sum]
    ring
  have A := shifted_sine_terms hx h
  have h1 := A.alternating_series_le_tendsto hlim k
  have h2 := A.tendsto_le_alternating_series hlim k
  constructor
  · rw [show 2*k+2=2*k+1+1 by omega,shift_sum]
    linarith only [h2]
  · rw [shift_sum]
    linarith only [h1]

end
end Lemniscate22
#print axioms Lemniscate22.sin_alternating_lens
