import ExteriorBalancedEnergy
import Mathlib.Topology.Algebra.InfiniteSum.Real

namespace Lemniscate22
open scoped BigOperators Topology

/-- Weighted Cauchy--Schwarz for a convergent Laurent pairing. -/
theorem exterior_laurent_cauchy (b h : ℕ → ℂ) (r : ℝ) (hr : 0 ≤ r) {D B : ℝ}
    (hd : HasSum (fun n : ℕ => (n+1:ℕ) * ‖b n‖^2) D)
    (hb : HasSum (fun n : ℕ => (r^2)^(n+1) * ‖h n‖^2 / (n+1:ℕ)) B)
    {W : ℂ} (hW : HasSum (fun n : ℕ => b n * (r:ℂ)^(n+1) * h n) W) :
    ‖W‖ ≤ Real.sqrt (D*B) := by
  let u (n : ℕ) : ℂ := b n * (r:ℂ)^(n+1) * h n
  let f (n : ℕ) : ℝ := (n+1:ℕ) * ‖b n‖^2
  let g (n : ℕ) : ℝ := (r^2)^(n+1) * ‖h n‖^2 / (n+1:ℕ)
  have hf (n : ℕ) : 0 ≤ f n := by positivity
  have hg (n : ℕ) : 0 ≤ g n := by positivity
  have he (n : ℕ) : ‖u n‖^2 = f n * g n := by
    simp only [u,f,g,norm_mul,norm_pow,Complex.norm_of_nonneg hr]
    have hP : (r^2)^(n+1) = (r^(n+1))^2 := by
      rw [← pow_mul,← pow_mul,Nat.mul_comm 2 (n+1)]
    rw [hP]
    have hn : ((n+1:ℕ):ℝ) ≠ 0 := by positivity
    field_simp
  have hD : 0 ≤ D := by simpa using sum_le_hasSum (∅ : Finset ℕ) (fun n _ => hf n) hd
  have hB : 0 ≤ B := by simpa using sum_le_hasSum (∅ : Finset ℕ) (fun n _ => hg n) hb
  have hDB : 0 ≤ D*B := mul_nonneg hD hB
  have hBound (s : Finset ℕ) : ‖∑ n ∈ s, u n‖ ≤ Real.sqrt (D*B) := by
    apply (sq_le_sq₀ (norm_nonneg _) (Real.sqrt_nonneg _)).mp
    rw [Real.sq_sqrt hDB]
    calc
      _ ≤ (∑ n ∈ s, ‖u n‖)^2 :=
        (sq_le_sq₀ (norm_nonneg _) (Finset.sum_nonneg fun n _ => norm_nonneg _)).mpr
          (norm_sum_le _ _)
      _ ≤ (∑ n ∈ s, f n) * ∑ n ∈ s, g n :=
        Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul _ (fun n _ => hf n)
          (fun n _ => hg n) (fun n _ => (he n).le)
      _ ≤ D*B := mul_le_mul (sum_le_hasSum _ (fun n _ => hf n) hd)
        (sum_le_hasSum _ (fun n _ => hg n) hb) (Finset.sum_nonneg fun n _ => hg n) hD
  exact le_of_tendsto' hW.tendsto_sum_nat.norm (fun n => hBound (Finset.range n))

end Lemniscate22
#print axioms Lemniscate22.exterior_laurent_cauchy
