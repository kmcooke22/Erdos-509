import LensClockBoundsInterface
namespace Lemniscate22
def tailUpperTime : ℚ := (875316672772849/1000000000000000)
def tailOk (u a : ℚ) : Prop := tailUpperTime≤u ∧ |2*(u-tailUpperTime)|≤2048 ∧
  a≤(expBounds 12 (2*(u-tailUpperTime))).1
instance (u a : ℚ) : Decidable (tailOk u a) := by unfold tailOk; infer_instance
theorem tailOk_sound {Y T} (h : LensClockBounds Y T) (hT : T≤(tailUpperTime:ℝ))
    {u a : ℚ} (hc : tailOk u a) : (a:ℝ)≤Y u :=
  tail_lookup_lower h hT hc.1 hc.2.1 hc.2.2
end Lemniscate22
#print axioms Lemniscate22.tailOk_sound
