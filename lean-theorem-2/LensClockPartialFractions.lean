import AngularClockIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent

namespace Lemniscate22
open Set Filter Complex
open scoped Topology
noncomputable section

def lensPartialTerm (n : ℕ) (x : ℝ) : ℝ := 1 / (((n : ℝ)+1)^2 - x^2)

theorem lensPartialTerm_hasSum {x : ℝ} (hx : 0 < x) (h1 : x ≤ 1/2) :
    HasSum (fun n => lensPartialTerm n x)
      (Real.pi^2/2 * angularIntegrand (Real.pi*x)) := by
  have hxlt : x < 1 := by linarith
  have hz : (x : ℂ) ∈ Complex.integerComplement := by
    intro hz
    obtain ⟨k,hk⟩ := hz
    have H : (k:ℝ) = x := by exact_mod_cast hk
    have hp : 0 < k := by exact_mod_cast (show 0 < (k:ℝ) from H ▸ hx)
    have hk' : 1 ≤ k := by omega
    have K : 1 ≤ (k:ℝ) := by exact_mod_cast hk'
    linarith
  have S := (summable_cotTerm hz).hasSum
  rw [← cot_series_rep' hz] at S
  have F := Complex.reCLM.hasSum S
  have F' : HasSum (fun n : ℕ => 1/(x-((n:ℝ)+1)) + 1/(x+((n:ℝ)+1)))
      (Real.pi*(Real.cos (Real.pi*x)/Real.sin (Real.pi*x))-1/x) := by
    simpa only [ContinuousLinearMap.coe_coe, Complex.reCLM_apply, cotTerm, ← Complex.ofReal_one,
      ← Complex.ofReal_natCast, ← Complex.ofReal_add, ← Complex.ofReal_sub,
      ← Complex.ofReal_div, ← Complex.ofReal_mul, Complex.cot,
      ← Complex.ofReal_sin, ← Complex.ofReal_cos, Complex.ofReal_re] using F
  have Q := F'.mul_left (-(2*x)⁻¹)
  have he : Real.pi^2/2 * angularIntegrand (Real.pi*x) =
      -(2*x)⁻¹ * (Real.pi*(Real.cos (Real.pi*x)/Real.sin (Real.pi*x))-1/x) := by
    have hs := Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hx)
      (by nlinarith [mul_lt_mul_of_pos_left hxlt Real.pi_pos] : Real.pi*x < Real.pi)
    unfold angularIntegrand
    field_simp [Real.pi_ne_zero, hx.ne',hs.ne']
    <;> ring
  rw [he]
  have EQ : (fun n : ℕ => -(2*x)⁻¹ * (1/(x-((n:ℝ)+1))+1/(x+((n:ℝ)+1)))) =
      (fun n : ℕ => lensPartialTerm n x) := by
    funext n
    unfold lensPartialTerm
    have Hn : 0 ≤ (n:ℝ) := Nat.cast_nonneg n
    have Hsq : x^2 < ((n:ℝ)+1)^2 := (sq_lt_sq₀ hx.le (by positivity)).mpr (by linarith)
    field_simp [hx.ne', (show x - ((n:ℝ)+1) ≠ 0 by linarith),
      (show x + ((n:ℝ)+1) ≠ 0 by positivity), (sub_ne_zero.mpr Hsq.ne')]
    <;> ring
  simpa only [EQ] using Q

end
end Lemniscate22
#print axioms Lemniscate22.lensPartialTerm_hasSum
