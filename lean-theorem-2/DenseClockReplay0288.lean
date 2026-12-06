import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0288 : List (ℚ × ℚ) := [⟨(999/2048),(8024282314461/31250000000000)⟩, ⟨(125/256),(128518425759807/500000000000000)⟩, ⟨(1001/2048),(128648338743261/500000000000000)⟩, ⟨(501/1024),(128778255986391/500000000000000)⟩, ⟨(1003/2048),(257816354987699/1000000000000000)⟩, ⟨(1005/2048),(16146004165047/62500000000000)⟩, ⟨(503/1024),(129297967648757/500000000000000)⟩, ⟨(1007/2048),(25885581252019/100000000000000)⟩, ⟨(1009/2048),(129687796350281/500000000000000)⟩, ⟨(505/1024),(259635495676907/1000000000000000)⟩, ⟨(1011/2048),(12994770362823/50000000000000)⟩, ⟨(253/512),(260155327448551/1000000000000000)⟩]
theorem checkDenseClockReplay0288 : (dataDenseClockReplay0288.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0288
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0288) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0288) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0288
