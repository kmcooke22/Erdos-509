import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0972 : List (ℚ × ℚ) := [⟨(427/512),(110926240803367/250000000000000)⟩, ⟨(1709/2048),(88794666698963/200000000000000)⟩, ⟨(855/1024),(111060429930061/250000000000000)⟩, ⟨(1711/2048),(444510121901767/1000000000000000)⟩, ⟨(107/128),(444778540051397/1000000000000000)⟩, ⟨(1713/2048),(445046974181157/1000000000000000)⟩, ⟨(857/1024),(445315424303073/1000000000000000)⟩, ⟨(1715/2048),(445583890429177/1000000000000000)⟩, ⟨(429/512),(222926186285753/500000000000000)⟩, ⟨(1717/2048),(223060435371051/500000000000000)⟩, ⟨(859/1024),(89277876990603/200000000000000)⟩, ⟨(1719/2048),(223328957608149/500000000000000)⟩]
theorem checkDenseClockReplay0972 : (dataDenseClockReplay0972.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0972
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0972) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0972) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0972
