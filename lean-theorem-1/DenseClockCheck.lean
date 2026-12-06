import ClockDenseCoefficients
import LensClockBoundsInterface
namespace Lemniscate22
noncomputable section
open Dense

def clockRoundedTest (x hi : ℚ) : Prop :=
  let v := x * horner (x^2) primitiveCoefficients
  0≤x ∧ x^2≤5/2 ∧ 0≤v ∧
    (3141592653589794/2000000000000000:ℚ)*v≤hi

instance (x hi : ℚ) : Decidable (clockRoundedTest x hi) := by
  unfold clockRoundedTest
  infer_instance

theorem dense_clock_sound {x hi : ℚ} (h : clockRoundedTest x hi) :
    angularClock (x:ℝ)≤(hi:ℝ) := by
  obtain ⟨hx,h2,hp,h⟩ := h
  have P : (↑(x * horner (x^2) primitiveCoefficients):ℝ) =
      ∫ u in 0..(x:ℝ), polynomialClock u := by
    rw [←primitive_coefficients_check]
    exact cast_primitive x
  have hr : (x:ℝ)^2≤5/2 := by
    have Z := (Rat.cast_le (K:=ℝ)).2 h2
    push_cast at Z
    exact Z
  have H := angular_clock_certified_polynomial (by exact_mod_cast hx) hr
  rw [←P] at H
  have hreal := (Rat.cast_le (K:=ℝ)).2 h
  have C : (0:ℝ)≤↑(x * horner (x^2) primitiveCoefficients) :=
    (Rat.cast_nonneg (K:=ℝ)).2 hp
  push_cast at hreal
  push_cast at H C
  apply H.trans
  apply (mul_le_mul_of_nonneg_right ?_ C).trans hreal
  push_cast
  norm_num
  linarith only [cert_pi_upper]

end
end Lemniscate22
#print axioms Lemniscate22.dense_clock_sound
