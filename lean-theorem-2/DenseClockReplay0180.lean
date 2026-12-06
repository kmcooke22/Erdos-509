import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0180 : List (ℚ × ℚ) := [⟨(439/1024),(14087446331711/62500000000000)⟩, ⟨(879/2048),(225657997000261/1000000000000000)⟩, ⟨(55/128),(14119803755927/62500000000000)⟩, ⟨(881/2048),(226175730600111/1000000000000000)⟩, ⟨(441/1024),(226434608525127/1000000000000000)⟩, ⟨(883/2048),(226693493878909/1000000000000000)⟩, ⟨(885/2048),(113605643454447/500000000000000)⟩, ⟨(443/1024),(227470194603167/1000000000000000)⟩, ⟨(887/2048),(227729109762343/1000000000000000)⟩, ⟨(111/256),(227988032395461/1000000000000000)⟩, ⟨(889/2048),(228246962511563/1000000000000000)⟩, ⟨(445/1024),(45701180023939/200000000000000)⟩]
theorem checkDenseClockReplay0180 : (dataDenseClockReplay0180.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0180
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0180) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0180) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0180
