import ClockMajorant
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import SineRatioBounds
import ClockNumeratorBounds

namespace Lemniscate22
noncomputable section

def polynomialClock (x : ℝ) : ℝ :=
  vPoly 9 x * finiteReciprocal 28 (1-sincPoly 10 x) (5/12)

theorem polynomial_majorizes_angular_clock {x : ℝ} (hx : 0<x) (h : x^2≤5/2) :
    (1 - x*Real.cos x/Real.sin x)/x^2 ≤ polynomialClock x := by
  have L := sinc_lower_bounds hx (by linarith) 5 (by decide)
  have hs : 0<Real.sin x := by
    have D : 0<Real.sin x/x := by linarith only [L.1,L.2,h]
    simpa only [zero_mul] using (lt_div_iff₀ hx).1 D
  have H := quotient_majorant
    (clock_numerator_nonnegative hx h) (v_polynomial_bounds hx (by linarith) 4).2
    L.2
    (by
      have Z : Real.sin x/x≤1 := (div_le_iff₀ hx).2 (by simpa using Real.sin_le hx.le)
      linarith only [Z,L.2])
    (show 1-sincPoly 10 x≤5/12 from by linarith only [L.1,h])
    (by norm_num : (5/12:ℝ)<1) 28
  have eq : (1-x*Real.cos x/Real.sin x)/x^2=clockNumerator x/(Real.sin x/x) := by
    unfold clockNumerator
    field_simp [hx.ne',hs.ne']
  rw [eq]
  exact H

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_majorizes_angular_clock
