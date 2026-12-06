import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2136 : List (ℚ × ℚ) := [⟨(2873/2048),(385428628047927/500000000000000)⟩, ⟨(1437/1024),(192788577551007/250000000000000)⟩, ⟨(2875/2048),(385725699965417/500000000000000)⟩, ⟨(719/512),(771748525300481/1000000000000000)⟩, ⟨(2877/2048),(386022843168597/500000000000000)⟩, ⟨(1439/1024),(38617144153261/50000000000000)⟩, ⟨(2879/2048),(772640115508821/1000000000000000)⟩, ⟨(45/32),(386468691846139/500000000000000)⟩, ⟨(2881/2048),(773234687639893/1000000000000000)⟩, ⟨(1441/1024),(773532027375983/1000000000000000)⟩, ⟨(2883/2048),(386914701462443/500000000000000)⟩, ⟨(721/512),(774126814310959/1000000000000000)⟩]
theorem checkDenseClockReplay2136 : (dataDenseClockReplay2136.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2136
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2136) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2136) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2136
