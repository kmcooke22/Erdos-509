import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2472 : List (ℚ × ℚ) := [⟨(201/128),(875008681177397/1000000000000000)⟩]
theorem checkDenseClockReplay2472 : (dataDenseClockReplay2472.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2472
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2472) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2472) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2472
