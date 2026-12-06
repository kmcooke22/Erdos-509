import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1308 : List (ℚ × ℚ) := [⟨(511/512),(534852988686529/1000000000000000)⟩, ⟨(2045/2048),(2090341519859/3906250000000)⟩, ⟨(1023/1024),(133850472450689/250000000000000)⟩, ⟨(2047/2048),(267838185428631/500000000000000)⟩, ⟨1,(535950872261601/1000000000000000)⟩, ⟨(2049/2048),(107245078805993/200000000000000)⟩, ⟨(1025/1024),(536499936176549/1000000000000000)⟩, ⟨(2051/2048),(536774498715559/1000000000000000)⟩, ⟨(513/512),(537049081661207/1000000000000000)⟩, ⟨(2053/2048),(4197841289279/7812500000000)⟩, ⟨(1027/1024),(537598308829303/1000000000000000)⟩, ⟨(2055/2048),(268936476540107/500000000000000)⟩]
theorem checkDenseClockReplay1308 : (dataDenseClockReplay1308.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1308
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1308) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1308) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1308
