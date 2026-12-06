import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic

namespace Lemniscate22
noncomputable section

def lensPerimeter (θ : ℝ) : ℝ := 4*θ/Real.sin θ
def lensArea (θ : ℝ) : ℝ :=
  2*(θ-Real.sin θ*Real.cos θ)/(Real.sin θ)^2

private theorem sin_cos_sum (θ : ℝ) : Real.sin θ^2+Real.cos θ^2=1 :=
  Real.sin_sq_add_cos_sq θ

theorem lensPerimeter_hasDerivAt {θ : ℝ} (hθ : Real.sin θ≠0) :
    HasDerivAt lensPerimeter (4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^2) θ := by
  have h := ((hasDerivAt_id θ).const_mul (4:ℝ)).div (Real.hasDerivAt_sin θ) hθ
  convert h using 1 <;> try rfl
  simp only [id_eq,Pi.pow_apply,Pi.sub_apply,Pi.mul_apply, Nat.reduceSub, Nat.cast_ofNat, pow_one]
  change 4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^2 = _
  field_simp [hθ]

theorem lensArea_hasDerivAt {θ : ℝ} (hθ : Real.sin θ≠0) :
    HasDerivAt lensArea (4*(Real.sin θ-θ*Real.cos θ)/(Real.sin θ)^3) θ := by
  have h := (((hasDerivAt_id θ).sub ((Real.hasDerivAt_sin θ).mul
    (Real.hasDerivAt_cos θ))).const_mul (2:ℝ)).div ((Real.hasDerivAt_sin θ).pow 2) (pow_ne_zero _ hθ)
  convert h using 1 <;> try rfl
  simp only [id_eq,Pi.pow_apply,Pi.sub_apply,Pi.mul_apply, Nat.reduceSub, Nat.cast_ofNat, pow_one]
  field_simp [hθ]
  linear_combination -2*(Real.sin θ) * sin_cos_sum θ

theorem lens_envelope_expression {θ : ℝ} (hθ : Real.sin θ≠0) :
    2*lensArea θ-lensPerimeter θ / Real.sin θ =
      -4*Real.cos θ / Real.sin θ := by
  unfold lensArea lensPerimeter
  field_simp [hθ]
  ring

end
end Lemniscate22
#print axioms Lemniscate22.lensPerimeter_hasDerivAt
#print axioms Lemniscate22.lensArea_hasDerivAt
#print axioms Lemniscate22.lens_envelope_expression
