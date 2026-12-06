import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0300 : List (ℚ × ℚ) := [⟨(1013/2048),(260415256262513/1000000000000000)⟩, ⟨(507/1024),(260675193707681/1000000000000000)⟩, ⟨(1015/2048),(16308446237087/62500000000000)⟩, ⟨(127/256),(261195094528987/1000000000000000)⟩, ⟨(1017/2048),(8170470560119/31250000000000)⟩, ⟨(509/1024),(130857514993601/500000000000000)⟩, ⟨(1019/2048),(52395002145703/200000000000000)⟩, ⟨(255/512),(131117500078549/500000000000000)⟩, ⟨(1021/2048),(4101484348161/15625000000000)⟩, ⟨(1023/2048),(263015020660009/1000000000000000)⟩, ⟨(1/2),(65818761232807/250000000000000)⟩, ⟨(1025/2048),(263535077936507/1000000000000000)⟩]
theorem checkDenseClockReplay0300 : (dataDenseClockReplay0300.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0300
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0300) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0300) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0300
