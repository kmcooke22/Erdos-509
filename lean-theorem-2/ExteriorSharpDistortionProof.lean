import ExteriorLogFourierData
import ExteriorLogLoop
import ExteriorDiagonalEnergyLimit
import PolynomialExteriorRadiusReduction

namespace Lemniscate22
open Set Metric Complex Filter Bornology
open scoped Topology ComplexConjugate BigOperators

/-- Sharp diagonal Grunsky distortion from the logarithmic-contour
energy identity. No general bivariate Grunsky machinery is needed. -/
theorem exterior_sharp_distortion_verified : ExteriorSharpDistortion := by
  intro F hinj hF hInf z hz
  change 1 < ‖z‖ at hz
  obtain ⟨L,hLd,hL0,hLdiag,hLe⟩ := exterior_divided_difference_log hinj hF hInf hz
  let r := ‖z⁻¹‖
  have hr₀ : 0<r := by
    dsimp [r]; rw [norm_inv]
    exact inv_pos.mpr (zero_lt_one.trans hz)
  have hr : r<1 := by
    dsimp [r]; rw [norm_inv]
    exact inv_lt_one_of_one_lt₀ hz
  have hrInv : r⁻¹ = ‖z‖ := by dsimp [r]; rw [norm_inv,inv_inv]
  let b (n : ℕ) := ((Nat.factorial n : ℕ):ℂ)⁻¹ * iteratedDeriv n L 0
  have hb (w : ℂ) (hw : w∈ball (0:ℂ) 1) :
      HasSum (fun n => b n*w^n) (L w) := by
    simpa only [b, sub_zero, smul_eq_mul, mul_assoc,mul_left_comm,mul_comm] using
      Complex.hasSum_taylorSeries_on_ball hLd hw
  have hb0 : b 0=0 := by simp [b,hL0]
  have hEst (s : ℝ) (hs : 1<s) (hst : s<r⁻¹) (J : Finset ℕ) :
       (∑ n ∈ J, (n+1:ℕ)*‖b (n+1)‖^2*((s^2)⁻¹)^(n+1)) ≤ -Real.log (1-(s*r)^2) := by
    rw [hrInv] at hst
    let w (θ : ℝ) := circleMap 0 s θ
    let Q (θ : ℝ) := L (w θ)⁻¹+Complex.log (1-w θ/z)
    let V (θ : ℝ) := w θ*I*deriv F (w θ)/(F (w θ)-F z)
    let E := ∑' n : ℕ, (n+1:ℕ)*‖b (n+1)‖^2*((s^2)⁻¹)^(n+1)
    obtain ⟨hVd,hVc,hSign⟩ := exterior_log_loop hinj hF hInf hs hst hLd hLe
    obtain ⟨hSum,hArea⟩ := exterior_log_fourier_area hLd hL0 b hb hs hst (Q := Q) (V := V)
      (fun θ => rfl) hVd hVc
    change 0 ≤ (I⁻¹ * ∫ θ in (0:ℝ)..2*Real.pi, conj (Q θ)*V θ).re at hSign
    rw [hArea] at hSign
    have hAreaS : 0 ≤ (2*Real.pi)*(-Real.log (1-(s*r)^2)-E) := by
      have hI : I⁻¹ * (2*(Real.pi:ℂ)*I) = 2*(Real.pi:ℂ) := by
        field_simp [Complex.I_ne_zero]
      rw [← mul_assoc,hI] at hSign
      rw [← Complex.ofReal_ofNat, ← Complex.ofReal_mul, ← Complex.ofReal_mul,
        Complex.ofReal_re] at hSign
      exact hSign
    have he : E ≤ -Real.log (1-(s*r)^2) :=
      sub_nonneg.mp (nonneg_of_mul_nonneg_right hAreaS (mul_pos (by norm_num) Real.pi_pos))
    exact (sum_le_hasSum J (fun n _ => by positivity) hSum).trans he
  obtain ⟨D,hD,hDsum⟩ := exterior_diagonal_energy_limit hr₀ hr (fun n => b (n+1)) hEst
  have hsub := (hasSum_nat_add_iff' 1).mpr
    (hb z⁻¹ (mem_ball_zero_iff.mpr hr))
  have hval : HasSum (fun n : ℕ => b (n+1)*(z⁻¹)^(n+1)) (L z⁻¹) := by
    simpa only [Finset.sum_range_one,pow_zero,mul_one,hb0,sub_zero] using hsub
  have H := exterior_diagonal_from_energy (inv_ne_zero
    (norm_ne_zero_iff.mp (zero_lt_one.trans hz).ne')) hr (fun n => b (n+1))
      hDsum hD hval hLdiag
  simpa only [norm_inv] using H

end Lemniscate22
#print axioms Lemniscate22.exterior_sharp_distortion_verified
