import SinLensRange
import Mathlib.Analysis.Real.Pi.Bounds

namespace Lemniscate22
noncomputable section

theorem cert_pi_lower : (3.141592653589793 : ℝ) < Real.pi := by
  linarith [Real.pi_gt_d20]

theorem cert_pi_upper : Real.pi < (3.141592653589794 : ℝ) := by
  linarith [Real.pi_lt_d20]

def lensAreaRatio (x : ℝ) : ℝ := (2*x-Real.sin (2*x))/(Real.pi*(Real.sin x)^2)

/-- The precise test behind the rational lens-area lookup. -/
theorem lens_area_from_sine {x a S T p : ℝ} (hx : 0<x) (hπ : x<Real.pi)
    (ha : 0≤a) (hS : Real.sin x≤S) (hT : Real.sin (2*x)≤T)
    (hp : Real.pi≤p) (h : a*(p*S^2)≤2*x-T) :
    a≤lensAreaRatio x := by
  have s := Real.sin_pos_of_pos_of_lt_pi hx hπ
  have d : 0 < Real.pi * (Real.sin x)^2 := mul_pos Real.pi_pos (pow_pos s _)
  have s2 : (Real.sin x)^2≤S^2 := (sq_le_sq₀ s.le (s.le.trans hS)).2 hS
  have dd : Real.pi*(Real.sin x)^2≤p*S^2 :=
    mul_le_mul hp s2 (sq_nonneg _) (Real.pi_pos.le.trans hp)
  exact (le_div_iff₀ d).2 ((mul_le_mul_of_nonneg_left dd ha).trans
    (h.trans (sub_le_sub_left hT _)))

theorem lens_area_from_taylor {x a : ℝ} (hx : 0<x)
    (hπ : x≤(3.141592653589793 : ℝ)/2)
    (ha : 0≤a)
    (h : a*((3.141592653589794 : ℝ)*(sinPoly 13 x)^2)≤2*x-sinPoly 17 (2*x)) :
    a≤lensAreaRatio x := by
  have hr : x^2≤5/2 := by
    nlinarith [mul_nonneg hx.le (sub_nonneg.mpr hπ)]
  have hs : (2*x)^2≤10 := by nlinarith
  exact lens_area_from_sine hx (by linarith only [hπ,cert_pi_lower])
    ha (sin_alternating_lens hx.le (by linarith) 6).2
    (sin_alternating_lens (by positivity) hs 8).2 cert_pi_upper.le h

end
end Lemniscate22
#print axioms Lemniscate22.lens_area_from_taylor
