import IntegrateEvenPolynomial
import Mathlib.Algebra.Polynomial.Eval.Defs

namespace Lemniscate22
open Finset Polynomial
noncomputable section

private theorem rat_map_real (r : ℚ) : algebraMap ℚ ℝ r = (r:ℝ) := by
  simpa only [Rat.cast_id] using (map_ratCast (algebraMap ℚ ℝ) r)

def sincP (n : ℕ) : ℚ[X] :=
  ∑ j ∈ range n, monomial j ((-1)^j/(2*j+1).factorial)

def numP (n : ℕ) : ℚ[X] :=
  ∑ j ∈ range n, monomial j ((-1)^j/((2*j+1).factorial*(2*j+3)))

def clockP : ℚ[X] :=
  numP 9 * ((∑ j ∈ range 28, (1-sincP 10)^j) +
    C ((5/12:ℚ)^28/(1-5/12)))

private theorem eval_sincP (n : ℕ) (u : ℝ) :
    (sincP n).eval₂ (algebraMap ℚ ℝ) (u^2) = sincPoly n u := by
  unfold sincP sincPoly
  simp only [eval₂_finsetSum,eval₂_monomial, rat_map_real, Rat.cast_div,
    Rat.cast_pow, Rat.cast_neg, Rat.cast_one, Rat.cast_natCast, ←pow_mul]
  apply Finset.sum_congr rfl
  intro j hj
  ring

private theorem eval_numP (n : ℕ) (u : ℝ) :
    (numP n).eval₂ (algebraMap ℚ ℝ) (u^2) = vPoly n u := by
  unfold numP vPoly vTerm
  simp only [eval₂_finsetSum,eval₂_monomial, rat_map_real, Rat.cast_div,
    Rat.cast_pow, Rat.cast_neg, Rat.cast_one, Rat.cast_natCast, Rat.cast_mul, Rat.cast_add,
    ←pow_mul]
  apply Finset.sum_congr rfl
  intro j hj
  ring

theorem eval_clockP (u : ℝ) :
    clockP.eval₂ (algebraMap ℚ ℝ) (u^2) = polynomialClock u := by
  simp only [clockP,polynomialClock,finiteReciprocal,eval₂_mul,eval₂_add,eval₂_sub,
    eval₂_pow,eval₂_one,eval₂_C,eval₂_finsetSum,eval_numP,eval_sincP,
    rat_map_real,Rat.cast_div,Rat.cast_sub,Rat.cast_pow,Rat.cast_one,
    Rat.cast_ofNat]

theorem angular_clock_of_clockP {u : ℝ} (hu : 0≤u) (hr : u^2≤5/2) :
    angularClock u ≤ Real.pi/2 * ∑ k ∈ clockP.support,
      (clockP.coeff k : ℝ) * u^(2*k+1)/((2*k+1:ℕ):ℝ) := by
  apply angular_clock_of_even_polynomial hu hr
  intro v
  rw [←eval_clockP,eval₂_eq_sum,sum_def]
  simp only [pow_mul]
  rfl

end
end Lemniscate22
#print axioms Lemniscate22.angular_clock_of_clockP
