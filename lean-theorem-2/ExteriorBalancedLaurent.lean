import ExteriorLaurentCauchy

namespace Lemniscate22
open scoped BigOperators Topology

/-- On a fixed exterior circle, every balanced weighted real evaluation is
bounded by the leading radius plus the sharp Laurent moment error. -/
theorem exterior_balanced_laurent {ι : Type*} [Fintype ι]
    (F : ℂ → ℂ) (a z : ι → ℂ) {s D : ℝ} (hs : 1 < s)
    (hz : ∀ i, ‖z i‖ = 1) (hbal : ∑ i, a i = 0) (hm : ∑ i, ‖a i‖ ≤ 1)
    (b₀ : ℂ) (b : ℕ → ℂ)
    (hd : HasSum (fun n : ℕ => (n+1:ℕ) * ‖b n‖^2) D)
    (hF : ∀ w : ℂ, 1 < ‖w‖ →
      HasSum (fun n : ℕ => b n * (w⁻¹)^(n+1)) (F w-w-b₀)) :
    (∑ i, a i * F ((s:ℂ) * (z i)⁻¹)).re ≤ s + Real.sqrt (D * Real.artanh ((s⁻¹)^2)) := by
  classical
  let r : ℝ := s⁻¹
  have hsp : 0 < s := zero_lt_one.trans hs
  have hr : 0 ≤ r := (inv_pos.mpr hsp).le
  have hr₁ : r < 1 := inv_lt_one_of_one_lt₀ hs
  have hq : r^2 < 1 := by nlinarith [mul_nonneg hr (sub_nonneg.mpr hr₁.le)]
  let w (i : ι) := (s:ℂ) * (z i)⁻¹
  have hw (i : ι) : ‖w i‖ = s := by
    simp [w,hz, abs_of_nonneg hsp.le]
  let h (n : ℕ) := ∑ i, a i * z i^(n+1)
  let W := ∑ i, a i * (F (w i)-w i-b₀)
  have hWS : HasSum (fun n : ℕ => b n * (r:ℂ)^(n+1) * h n) W := by
    have H : HasSum (fun n : ℕ => ∑ i, a i * (b n * ((w i)⁻¹)^(n+1))) W :=
      hasSum_sum (fun i _ => (hF (w i) ((hw i).symm ▸ hs)).mul_left (a i))
    have hEq (n : ℕ) : (∑ i, a i * (b n * ((w i)⁻¹)^(n+1))) =
        b n * (r:ℂ)^(n+1) * h n := by
      rw [show h n = ∑ i, a i * z i^(n+1) from rfl,Finset.mul_sum]
      refine Finset.sum_congr rfl (fun i _ => ?_)
      dsimp [w,r]
      rw [mul_inv_rev,inv_inv,Complex.ofReal_inv,mul_pow]
      ring
    simpa only [hEq] using H
  obtain ⟨B,hB,hBS⟩ := exterior_balanced_energy a z (sq_nonneg r) hq hz hbal hm
  have hD : 0 ≤ D := by
    simpa using sum_le_hasSum (∅ : Finset ℕ) (fun n _ => by positivity) hd
  have hW : ‖W‖ ≤ Real.sqrt (D * Real.artanh (r^2)) :=
    (exterior_laurent_cauchy b h r hr hd hBS hWS).trans
      (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hB hD))
  have hlead : ‖∑ i, a i * w i‖ ≤ s := by
    calc
      _ ≤ ∑ i, ‖a i * w i‖ := norm_sum_le _ _
      _ = (∑ i, ‖a i‖)*s := by simp only [norm_mul,hw,Finset.sum_mul]
      _ ≤ s := by simpa using mul_le_mul_of_nonneg_right hm hsp.le
  have hsplit : ∑ i, a i * F (w i) = (∑ i, a i * w i) + W := by
    simp only [W,mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul,hbal,zero_mul,sub_zero]
    abel
  change (∑ i, a i * F (w i)).re ≤ s + Real.sqrt (D * Real.artanh (r^2))
  rw [hsplit,Complex.add_re]
  exact add_le_add ((Complex.re_le_norm _).trans hlead) ((Complex.re_le_norm _).trans hW)

end Lemniscate22
#print axioms Lemniscate22.exterior_balanced_laurent
