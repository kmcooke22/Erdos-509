import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0312 : List (ℚ × ℚ) := [⟨(513/1024),(65948779921303/250000000000000)⟩, ⟨(1027/2048),(264055170186711/1000000000000000)⟩, ⟨(257/512),(264315229450377/1000000000000000)⟩, ⟨(1029/2048),(264575297485581/1000000000000000)⟩, ⟨(515/1024),(2648353743017/10000000000000)⟩, ⟨(1031/2048),(132547729954057/500000000000000)⟩, ⟨(129/256),(132677777157101/500000000000000)⟩, ⟨(1033/2048),(5312313150587/20000000000000)⟩, ⟨(517/1024),(265875769562943/1000000000000000)⟩, ⟨(1035/2048),(26613589042437/100000000000000)⟩, ⟨(259/512),(16649751257689/62500000000000)⟩, ⟨(1037/2048),(266656158668299/1000000000000000)⟩]
theorem checkDenseClockReplay0312 : (dataDenseClockReplay0312.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0312
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0312) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0312) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0312
