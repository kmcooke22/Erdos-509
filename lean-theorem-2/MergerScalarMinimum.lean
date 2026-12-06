import EndpointEnclosures
import BoxSoundness
namespace Lemniscate22
noncomputable section

def mergerMinimizer (Y : ℝ → ℝ) (t m : ℝ) : ℝ :=
  let u := Y (t/m)
  let v := Y (t/(1-m))
  clamp (1-widthB t m) (widthA t m) (v/(u+v))

def mergerQ22 (Y : ℝ → ℝ) (t m : ℝ) : ℝ :=
  (bound22:ℝ)^2 * branchCost (Y (t/m)) (Y (t/(1-m))) (mergerMinimizer Y t m)

theorem mergerQ22_minimum (Y : ℝ → ℝ) {t m : ℝ}
    (hu : 0≤Y (t/m)) (hv : 0≤Y (t/(1-m)))
    {x : ℝ} (hl : 1-widthB t m≤x) (hr : x≤widthA t m) :
    mergerQ22 Y t m ≤ (bound22:ℝ)^2*branchCost (Y (t/m)) (Y (t/(1-m))) x :=
  mul_le_mul_of_nonneg_left (branchCost_minimizer hu hv hl hr) (sq_nonneg _)

end
end Lemniscate22
#print axioms Lemniscate22.mergerQ22_minimum
