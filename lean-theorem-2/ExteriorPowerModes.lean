import ExteriorFourierPairing
import Uniformization.Complex.AreaIntegral

namespace Lemniscate22
open Set Metric Complex
open scoped Topology
open Uniformization

/-- Express an analytic disk series, and the derivative along a rotated
circle in the disk, as a one-sided absolutely convergent Fourier series. -/
theorem exterior_power_modes {H : ℂ → ℂ} (b : ℕ → ℂ)
    (hB : ∀ w∈ball (0:ℂ) 1, HasSum (fun n => b n*w^n) (H w))
    {a : ℂ} (ha : ‖a‖<1) (k : ℤ) (θ : ℝ) :
    let w := a*exteriorPhase k θ
    HasSum (fun n : ℕ => b n*a^n*exteriorPhase ((n:ℤ)*k) θ) (H w) ∧
    HasSum (fun n : ℕ => ((n:ℂ)*(k:ℂ)*I)*(b n*a^n)*exteriorPhase ((n:ℤ)*k) θ)
      (((k:ℂ)*I)*w*deriv H w) := by
  intro w
  have hw : ‖w‖<1 := by
    dsimp [w]
    rwa [norm_mul,exterior_phase_norm,mul_one]
  have hwB : w ∈ ball (0:ℂ) 1 := mem_ball_zero_iff.mpr hw
  have hθ (n : ℕ) : (exteriorPhase k θ)^n = exteriorPhase ((n:ℤ)*k) θ := by
    unfold exteriorPhase
    rw [← Complex.exp_nat_mul]
    congr 1
    push_cast
    ring
  constructor
  · have he (n : ℕ) : b n*w^n = b n*a^n*exteriorPhase ((n:ℤ)*k) θ := by
      dsimp [w]
      rw [mul_pow,hθ]
      ring
    simpa only [he] using hB w hwB
  · have hd : HasSum (fun n : ℕ => (n:ℂ)*b n*w^(n-1)) (deriv H w) := by
      rw [(h_hasDerivAt hB hwB).deriv]
      exact (deriv_family_summable hB hw).hasSum
    have hd' := hd.mul_left (((k:ℂ)*I)*w)
    have he (n : ℕ) : ((k:ℂ)*I*w)*((n:ℂ)*b n*w^(n-1)) =
        ((n:ℂ)*(k:ℂ)*I)*(b n*a^n)*exteriorPhase ((n:ℤ)*k) θ := by
      cases n with
      | zero => simp [exteriorPhase]
      | succ n =>
        rw [← hθ (n+1)]
        simp only [Nat.succ_sub_one,Nat.cast_succ]
        dsimp [w]
        simp only [pow_succ,mul_pow]
        ring
    simpa only [he] using hd'

end Lemniscate22
#print axioms Lemniscate22.exterior_power_modes
