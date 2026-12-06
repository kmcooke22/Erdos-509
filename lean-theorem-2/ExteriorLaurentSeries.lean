import ExteriorLaurentRegularPart
import Mathlib.Analysis.Complex.TaylorSeries
open scoped Topology
namespace Lemniscate22
open Set Complex Filter Bornology Metric
noncomputable section

/-- The normalized exterior function has an actual convergent Laurent
series on its whole exterior, not just a formal expansion at infinity. -/
theorem exterior_laurent_series {F : ℂ → ℂ}
    (hF : ∀ z∈unitExterior, AnalyticAt ℂ F z)
    (hInf : Tendsto (fun z => F z/z) (cobounded ℂ) (𝓝 1)) :
    ∃ b₀ : ℂ, ∃ b : ℕ → ℂ, ∀ ⦃z : ℂ⦄, 1<‖z‖ →
      HasSum (fun n : ℕ => b (n+1) * z ^ (-((n+1:ℕ):ℤ))) (F z-z-b₀) := by
  obtain ⟨B,hBd,hB⟩ := exterior_regular_part hF hInf
  let b (n : ℕ) := ((Nat.factorial n : ℕ):ℂ)⁻¹ * iteratedDeriv n B 0
  have hb₀ : b 0 = B 0 := by simp [b]
  refine ⟨b 0,b,?_⟩
  intro z hz
  have hi : z⁻¹ ∈ ball (0:ℂ) 1 := by
    rw [mem_ball_zero_iff,norm_inv]
    exact inv_lt_one_of_one_lt₀ hz
  have H := Complex.hasSum_taylorSeries_on_ball hBd hi
  have H' : HasSum (fun n : ℕ => b n*(z⁻¹)^n) (B z⁻¹) := by
    simpa only [b, sub_zero, smul_eq_mul, mul_assoc,mul_left_comm,mul_comm] using H
  have T := (hasSum_nat_add_iff' 1).mpr H'
  simp only [Finset.sum_range_one,pow_zero,mul_one] at T
  rw [show B z⁻¹ = F z-z by have H := hB z hz; rw [H]; ring] at T
  simpa only [zpow_neg,zpow_natCast,inv_pow] using T
end
end Lemniscate22
#print axioms Lemniscate22.exterior_laurent_series
