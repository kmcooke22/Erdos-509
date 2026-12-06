import ExteriorLaurentCauchy
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

namespace Lemniscate22
open Complex

/-- The sharp exterior distortion bound follows from the single diagonal
Dirichlet-energy bound for the normalized logarithmic divided difference. -/
theorem exterior_diagonal_from_energy {u L f : ℂ} (hu₀ : u ≠ 0) (hu : ‖u‖ < 1)
    {D : ℝ} (b : ℕ → ℂ)
    (hD : HasSum (fun n : ℕ => (n+1:ℕ) * ‖b n‖^2) D)
    (hB : D ≤ -Real.log (1-‖u‖^2))
    (hL : HasSum (fun n : ℕ => b n*u^(n+1)) L)
    (hf : Complex.exp L = f) :
    1-‖u‖^2 ≤ ‖f‖ := by
  let r := ‖u‖
  have hr₀ : 0 < r := norm_pos_iff.mpr hu₀
  have hr₂ : r^2 < 1 := (sq_lt_sq₀ hr₀.le zero_le_one).mpr hu |>.trans_eq (one_pow _)
  let v := u/(r:ℂ)
  have hv : ‖v‖ = 1 := by
    rw [show v=u/(r:ℂ) from rfl,norm_div,Complex.norm_of_nonneg hr₀.le]
    exact div_self hr₀.ne'
  have he : (r:ℂ)*v = u := by
    dsimp [v]
    field_simp [Complex.ofReal_ne_zero.mpr hr₀.ne']
  let H (n : ℕ) := v^(n+1)
  have hH (n : ℕ) : ‖H n‖ = 1 := by simp [H,norm_pow,hv]
  have hW : HasSum (fun n : ℕ => b n*(r:ℂ)^(n+1)*H n) L := by
    simpa only [H,mul_assoc,← mul_pow,he] using hL
  let B := -Real.log (1-r^2)
  have hBs : HasSum (fun n : ℕ => (r^2)^(n+1)*‖H n‖^2/(n+1:ℕ)) B := by
    have R := Real.hasSum_pow_div_log_of_abs_lt_one
      (show |r^2| < 1 by rwa [abs_of_nonneg (sq_nonneg _)])
    simpa only [hH,one_pow,mul_one,Nat.cast_add,Nat.cast_one] using R
  have hpos : 0 < 1-r^2 := sub_pos.mpr hr₂
  have hBle : 0 ≤ B := by
    exact neg_nonneg.mpr (Real.log_nonpos hpos.le (by nlinarith [sq_nonneg r]))
  have ha := exterior_laurent_cauchy b H r hr₀.le hD hBs hW
  have hh : ‖L‖ ≤ B := calc
    _ ≤ Real.sqrt (D*B) := ha
    _ ≤ Real.sqrt (B^2) := Real.sqrt_le_sqrt (by
      simpa only [pow_two] using mul_le_mul_of_nonneg_right (show D ≤ B from hB) hBle)
    _ = B := Real.sqrt_sq hBle
  have hre : Real.log (1-r^2) ≤ L.re := by
    have hh' := Complex.abs_re_le_norm L
    dsimp [B] at hh
    linarith [(abs_le.mp hh').1]
  rw [← hf,Complex.norm_exp,← Real.exp_log hpos]
  exact Real.exp_le_exp.mpr hre

end Lemniscate22
#print axioms Lemniscate22.exterior_diagonal_from_energy
