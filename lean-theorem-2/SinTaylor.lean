import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic

namespace Lemniscate22
open Filter Finset
open scoped Topology
noncomputable section

def sinTerm (x : ℝ) (i : ℕ) : ℝ := x^(2*i+1)/(2*i+1).factorial
def sinPoly (n : ℕ) (x : ℝ) : ℝ := ∑ j ∈ range n, (-1)^j*sinTerm x j

theorem sinTerm_step {x : ℝ} (hx : 0 ≤ x) (i : ℕ)
    (h : x^2 ≤ ((2*i+2:ℕ):ℝ)*((2*i+3:ℕ):ℝ)) :
    sinTerm x (i+1)≤sinTerm x i := by
  unfold sinTerm
  have e : 2*(i+1)+1=(2*i+1)+1+1 := by omega
  rw [e,Nat.factorial_succ,Nat.factorial_succ]
  have pos : 0<((2*i+1).factorial:ℝ) := by positivity
  have ps : 0<((2*i+2:ℕ):ℝ)*((2*i+3:ℕ):ℝ) := by positivity
  have hu : x^(2*i+1)*x^2 ≤ x^(2*i+1)*(((2*i+2:ℕ):ℝ)*((2*i+3:ℕ):ℝ)) :=
    mul_le_mul_of_nonneg_left h (pow_nonneg hx _)
  rw [show (2*i+1)+1+1=2*i+1+2 by omega,pow_add]
  push_cast
  apply (div_le_div_iff₀ (by positivity) pos).2
  push_cast at hu
  exact le_of_sub_nonpos (by nlinarith only [mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hu) pos.le])

private theorem sin_series_tends (x : ℝ) :
    Tendsto (fun n => sinPoly n x) atTop (𝓝 (Real.sin x)) := by
  simpa only [sinPoly,sinTerm,mul_div_assoc] using (Real.hasSum_sin x).tendsto_sum_nat

/-- Alternating orders with an even/odd number of terms give lower/upper
bounds on the small nonnegative arguments used in the lens polynomials. -/
theorem sin_alternating_small {x : ℝ} (hx : 0≤x) (h6 : x^2≤6) (k : ℕ) :
    sinPoly (2*k) x ≤ Real.sin x ∧ Real.sin x ≤ sinPoly (2*k+1) x := by
  have anti : Antitone (sinTerm x) := antitone_nat_of_succ_le (fun i => by
    apply sinTerm_step hx
    push_cast
    have i0 : (0:ℝ)≤ (i : ℝ) := by positivity
    nlinarith only [h6,i0,sq_nonneg (i:ℝ)])
  exact ⟨anti.alternating_series_le_tendsto (sin_series_tends x) k,
    anti.tendsto_le_alternating_series (sin_series_tends x) k⟩

end
end Lemniscate22
#print axioms Lemniscate22.sin_alternating_small
