import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0900 : List (ℚ × ℚ) := [⟨(409/512),(106105857983251/250000000000000)⟩, ⟨(1637/2048),(424690685458999/1000000000000000)⟩, ⟨(819/1024),(212478977039107/500000000000000)⟩, ⟨(1639/2048),(106306309450571/250000000000000)⟩, ⟨(205/256),(425492536642849/1000000000000000)⟩, ⟨(1641/2048),(212879925305777/500000000000000)⟩, ⟨(821/1024),(26626698732503/62500000000000)⟩, ⟨(1643/2048),(213147261989993/500000000000000)⟩, ⟨(411/512),(106640470850757/250000000000000)⟩, ⟨(1645/2048),(426829258000839/1000000000000000)⟩, ⟨(823/1024),(427096647785089/1000000000000000)⟩, ⟨(1647/2048),(106841013191863/250000000000000)⟩]
theorem checkDenseClockReplay0900 : (dataDenseClockReplay0900.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0900
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0900) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0900) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0900
