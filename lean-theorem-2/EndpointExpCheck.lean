import RoundedExpSound
import EndpointEnclosures

namespace Lemniscate22

def argA (b : Rectangle) : ℚ := -(b.tLo*((1-b.mHi)/b.mHi))
def argB (b : Rectangle) : ℚ := -(b.tLo*(b.mLo/(1-b.mLo)))

/-- Endpoint-only exponential test. The choice of fuel is not trusted:
the certified range check guarantees enough halvings. -/
def expBox (b : Rectangle) (w : Bounds) : Prop :=
  |b.tHi| ≤ 2048 ∧ |argA b| ≤ 2048 ∧ |argB b| ≤ 2048 ∧
    (expBounds 12 b.tHi).2 ≤ w.cUp ∧ (expBounds 12 (argA b)).2 ≤ w.aUp ∧
      (expBounds 12 (argB b)).2 ≤ w.bUp

instance (b : Rectangle) (w : Bounds) : Decidable (expBox b w) := by unfold expBox; infer_instance

private theorem cert {x h : ℚ} (hx : |x| ≤ 2048) (hh : (expBounds 12 x).2 ≤ h) :
    Real.exp (x:ℝ) ≤ (h:ℝ) := by
  have Hr : |x|≤(2:ℚ)^12/2 := by norm_num; exact hx
  have H := (expBounds_sound 12 x Hr).2
  exact H.trans (by exact_mod_cast hh)

theorem expBox_sound {b : Rectangle} {w : Bounds} (h : expBox b w) :
    Real.exp (b.tHi : ℝ) ≤ w.cUp ∧
    widthA (b.tLo : ℝ) (b.mHi : ℝ) ≤ w.aUp ∧
    widthB (b.tLo : ℝ) (b.mLo : ℝ) ≤ w.bUp := by
  obtain ⟨h1,h2,h3,h4,h5,h6⟩ := h
  exact ⟨cert h1 h4, by
    simpa only [argA,widthA,Rat.cast_mul,Rat.cast_neg,Rat.cast_div,Rat.cast_sub,Rat.cast_one]
      using cert h2 h5, by
    simpa only [argB,widthB,Rat.cast_mul,Rat.cast_neg,Rat.cast_div,Rat.cast_sub,Rat.cast_one]
      using cert h3 h6⟩

end Lemniscate22
#print axioms Lemniscate22.expBox_sound
