import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0384 : List (ℚ × ℚ) := [⟨(553/1024),(142313811270873/500000000000000)⟩, ⟨(1107/2048),(56977680770849/200000000000000)⟩, ⟨(1109/2048),(285409995050269/1000000000000000)⟩, ⟨(555/1024),(142835402476489/500000000000000)⟩, ⟨(1111/2048),(142965812202473/500000000000000)⟩, ⟨(139/256),(71548113353943/250000000000000)⟩, ⟨(1113/2048),(286453291995057/1000000000000000)⟩, ⟨(557/1024),(143357070076203/500000000000000)⟩, ⟨(1115/2048),(286974997897427/1000000000000000)⟩, ⟨(279/512),(28723586523973/100000000000000)⟩, ⟨(1117/2048),(287496742188929/1000000000000000)⟩, ⟨(559/1024),(3596970359433/12500000000000)⟩]
theorem checkDenseClockReplay0384 : (dataDenseClockReplay0384.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0384
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0384) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0384) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0384
