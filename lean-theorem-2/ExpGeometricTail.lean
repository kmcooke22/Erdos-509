import ExpEnclosure
import Mathlib.Analysis.SpecialFunctions.Exponential

namespace Lemniscate22
noncomputable section

/-- The exact geometric tail used by the reconstructed proof producer. -/
theorem exp_poly_geometric_tail {x : ℝ} (hx : 0 ≤ x) {n : ℕ}
    (hr : x/(n+1 : ℝ)<1) :
    Real.exp x ≤ expPoly n x + (x^n/n.factorial)/(1-x/(n+1 : ℝ)) := by
  let f (i : ℕ) : ℝ := x^i/i.factorial
  let r := x/(n+1 : ℝ)
  let g (i : ℕ) : ℝ := f n*r^i
  have hs : HasSum f (Real.exp x) := by
    have h := NormedSpace.expSeries_div_hasSum_exp x
    rw [Real.exp_eq_exp_ℝ]; exact h
  have r0 : 0 ≤ r := div_nonneg hx (by positivity)
  have gsum : HasSum g (f n*(1-r)⁻¹) :=
    (hasSum_geometric_of_lt_one r0 hr).mul_left _
  have fsum := hs.summable
  have tail : Summable (fun i => f (i+n)) := (summable_nat_add_iff n).2 fsum
  have point (i : ℕ) : f (i+n) ≤ g i := by
    have fac : (n.factorial : ℝ)*(n+1 : ℝ)^i ≤ ((n+i).factorial : ℝ) := by
      exact_mod_cast Nat.factorial_mul_pow_le_factorial (m:=n) (n:=i)
    have pos : 0 < (n.factorial : ℝ)*(n+1 : ℝ)^i := by positivity
    calc
      f (i+n) = x^(n+i)/((n+i).factorial : ℝ) := by rw [Nat.add_comm i n]
      _ ≤ x^(n+i)/((n.factorial : ℝ)*(n+1 : ℝ)^i) :=
        div_le_div_of_nonneg_left (pow_nonneg hx _) pos fac
      _ = g i := by
        simp [g,r,f,pow_add,div_pow]
        ring
  have E := tail.tsum_le_tsum point gsum.summable
  rw [gsum.tsum_eq] at E
  calc
    Real.exp x = expPoly n x + ∑' i, f (i+n) :=
      hs.tsum_eq.symm.trans (fsum.sum_add_tsum_nat_add n).symm
    _ ≤ expPoly n x + (x^n/n.factorial)/(1-x/(n+1 : ℝ)) := by
      apply add_le_add_right
      simpa [f,r,div_eq_mul_inv] using E

end
end Lemniscate22
#print axioms Lemniscate22.exp_poly_geometric_tail
