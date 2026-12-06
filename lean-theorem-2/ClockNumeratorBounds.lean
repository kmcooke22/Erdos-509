import ClockNumeratorSeries

namespace Lemniscate22
noncomputable section
open Filter Finset
open scoped Topology

private theorem v_step {x : ℝ} (hx : 0 ≤ x) (h10 : x^2 ≤ 10) (i : ℕ) :
    vTerm x (i+1) ≤ vTerm x i := by
  have e : 2*(i+1)+1=2*i+1+1+1 := by omega
  unfold vTerm
  rw [e,Nat.factorial_succ,Nat.factorial_succ,show 2*(i+1)=2*i+2 by omega,pow_add]
  push_cast
  have p : 0 < ((2*i+1).factorial : ℝ) := by positivity
  have d : x^2 ≤ (2*(i:ℝ)+2)*(2*(i:ℝ)+5) := by
    have i0 : (0:ℝ) ≤ (i:ℝ) := by positivity
    nlinarith only [h10,i0,sq_nonneg (i:ℝ)]
  have xk : 0 ≤ x^(2*i) := pow_nonneg hx _
  have H := mul_le_mul_of_nonneg_left d xk
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  -- Cancel the shared positive factorial and the odd factor.
  have hp : 0 ≤ ((2*i+1).factorial : ℝ)*(2*(i:ℝ)+3) := by positivity
  have M := mul_le_mul_of_nonneg_right H hp
  simp only [mul_assoc,mul_comm,mul_left_comm,add_assoc,add_comm,add_left_comm] at M ⊢
  nlinarith only [M]

theorem v_polynomial_bounds {x : ℝ} (hx : 0 < x) (h10 : x^2≤10) (k : ℕ) :
    vPoly (2*k) x ≤ clockNumerator x ∧ clockNumerator x ≤ vPoly (2*k+1) x := by
  have H := (clock_numerator_series hx).tendsto_sum_nat
  have A : Antitone (vTerm x) := antitone_nat_of_succ_le (v_step hx.le h10)
  exact ⟨A.alternating_series_le_tendsto H k,A.tendsto_le_alternating_series H k⟩

theorem clock_numerator_nonnegative {x : ℝ} (hx : 0<x) (h : x^2≤5/2) :
    0 ≤ clockNumerator x := by
  have L := (v_polynomial_bounds hx (by linarith) 1).1
  have E : vPoly 2 x = 1/3-x^2/30 := by
    simp only [vPoly,Finset.sum_range_succ,Finset.sum_range_zero,vTerm]
    norm_num [Nat.factorial]
    ring
  rw [E] at L
  linarith only [L,h]

end
end Lemniscate22
#print axioms Lemniscate22.v_polynomial_bounds
#print axioms Lemniscate22.clock_numerator_nonnegative
