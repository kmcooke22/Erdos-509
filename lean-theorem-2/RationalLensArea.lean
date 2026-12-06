import LensAreaEnclosure
import RoundedExpSound

namespace Lemniscate22
noncomputable section
open Finset

def sinPolyRat (n : ℕ) (x : ℚ) : ℚ :=
  ∑ i ∈ range n, (-1)^i * (x^(2*i+1)/(2*i+1).factorial)

theorem cast_sinPolyRat (n : ℕ) (x : ℚ) :
    (sinPolyRat n x : ℝ) = sinPoly n (x : ℝ) := by
  unfold sinPolyRat sinPoly sinTerm
  push_cast
  rfl

theorem rational_lens_area {x a : ℚ} (hx : 0<x) (hr : x≤(3141592653589793:ℚ)/2000000000000000)
    (ha : 0≤a)
    (h : a*(((3141592653589794:ℚ)/1000000000000000)*(sinPolyRat 13 x)^2)≤
      2*x-sinPolyRat 17 (2*x)) : (a:ℝ)≤lensAreaRatio (x:ℝ) := by
  have H := (Rat.cast_le (K := ℝ)).2 h
  push_cast at H
  rw [cast_sinPolyRat,cast_sinPolyRat] at H
  push_cast at H
  refine lens_area_from_taylor (by exact_mod_cast hx) ?_ (by exact_mod_cast ha) ?_
  · have R := (Rat.cast_le (K := ℝ)).2 hr
    push_cast at R
    norm_num at R ⊢
    exact R
  · push_cast
    norm_num at H ⊢
    exact H

theorem exponential_tail_from_rational {u Tup a : ℚ} {T : ℝ}
    (hT : T≤Tup) (hfuel : |2*(u-Tup)|≤2048)
    (ha : a≤(expBounds 12 (2*(u-Tup))).1) :
    (a:ℝ)≤Real.exp (2*((u:ℝ)-T)) := by
  have hfuel' : |2*(u-Tup)|≤(2:ℚ)^12/2 := by rw [show (2:ℚ)^12/2=2048 by norm_num]; exact hfuel
  have H := ((Rat.cast_le (K := ℝ)).2 ha).trans (expBounds_sound 12 _ hfuel').1
  push_cast at H
  exact H.trans (Real.exp_le_exp.mpr (by linarith))

end
end Lemniscate22
#print axioms Lemniscate22.rational_lens_area
#print axioms Lemniscate22.exponential_tail_from_rational

namespace Lemniscate22
def lensAreaOk (x a : ℚ) : Prop :=
    0<x ∧ x≤3141592653589793/2000000000000000 ∧ 0≤a ∧
    a*((3141592653589794/1000000000000000)*(sinPolyRat 13 x)^2)≤
      2*x-sinPolyRat 17 (2*x)

instance (x a : ℚ) : Decidable (lensAreaOk x a) := by unfold lensAreaOk; infer_instance

theorem lens_area_ok_sound {x a : ℚ} (h : lensAreaOk x a) : (a:ℝ)≤lensAreaRatio (x:ℝ) :=
  rational_lens_area h.1 h.2.1 h.2.2.1 h.2.2.2
end Lemniscate22
#print axioms Lemniscate22.lens_area_ok_sound
