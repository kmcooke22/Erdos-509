import SinTaylor

namespace Lemniscate22
noncomputable section
open Finset

def sincPoly (n : ℕ) (x : ℝ) : ℝ := ∑ j ∈ range n, (-1)^j*x^(2*j)/(2*j+1).factorial

theorem sinPoly_eq_mul_sincPoly (n : ℕ) (x : ℝ) : sinPoly n x = x*sincPoly n x := by
  unfold sinPoly sinTerm sincPoly
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [pow_succ]
  ring

theorem sinc_lower {x : ℝ} (hx : 0<x) (h6 : x^2≤6) (k : ℕ) :
    sincPoly (2*k) x ≤ Real.sin x/x := by
  apply (le_div_iff₀ hx).2
  rw [mul_comm,←sinPoly_eq_mul_sincPoly]
  exact (sin_alternating_small hx.le h6 k).1

private theorem sin_pairs_increase {x : ℝ} (hx : 0≤x) (h6 : x^2≤6) :
    Monotone (fun k : ℕ => sinPoly (2*k) x) := by
  apply monotone_nat_of_le_succ
  intro k
  have H : sinTerm x (2*k+1)≤sinTerm x (2*k) := by
    apply sinTerm_step hx
    push_cast
    have kn : 0≤(k:ℝ) := by positivity
    nlinarith only [h6,kn,sq_nonneg (k:ℝ)]
  simp only [sinPoly]
  rw [show 2*(k+1)=2*k+1+1 by omega,Finset.sum_range_succ,Finset.sum_range_succ]
  have ev : (-1:ℝ)^(2*k)=1 := by rw [pow_mul]; norm_num
  have od : (-1:ℝ)^(2*k+1)= -1 := by rw [pow_succ,ev,one_mul]
  rw [ev,od]
  linarith only [H]

/-- The even Taylor lower approximation lies between the two-term lower
approximation and the true sine ratio. -/
theorem sinc_lower_bounds {x : ℝ} (hx : 0<x) (h6 : x^2≤6) (k : ℕ) (hk : 1≤k) :
    1-x^2/6 ≤ sincPoly (2*k) x ∧ sincPoly (2*k) x ≤ Real.sin x/x := by
  have H := sin_pairs_increase hx.le h6 hk
  change sinPoly (2*1) x≤sinPoly (2*k) x at H
  rw [sinPoly_eq_mul_sincPoly,sinPoly_eq_mul_sincPoly] at H
  have L : sincPoly (2*1) x ≤ sincPoly (2*k) x := le_of_mul_le_mul_left H hx
  have E : sincPoly 2 x = 1-x^2/6 := by
    norm_num [sincPoly,Finset.sum_range_succ,Nat.factorial] <;> ring
  rw [E] at L
  exact ⟨L,sinc_lower hx h6 k⟩

end
end Lemniscate22
#print axioms Lemniscate22.sinc_lower_bounds
