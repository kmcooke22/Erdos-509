import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1536 : List (ℚ × ℚ) := [⟨(71/64),(23919191342389/40000000000000)⟩, ⟨(2273/2048),(299129619878503/500000000000000)⟩, ⟨(1137/1024),(598538719720131/1000000000000000)⟩, ⟨(2275/2048),(598818223465223/1000000000000000)⟩, ⟨(569/512),(18721804719013/31250000000000)⟩, ⟨(2277/2048),(599377302365851/1000000000000000)⟩, ⟨(1139/1024),(599656877553683/1000000000000000)⟩, ⟨(2279/2048),(299968238294037/500000000000000)⟩, ⟨(285/256),(300108049742597/500000000000000)⟩, ⟨(2281/2048),(300247873130613/500000000000000)⟩, ⟨(1141/1024),(15019385423309/25000000000000)⟩, ⟨(2283/2048),(300527555757399/500000000000000)⟩]
theorem checkDenseClockReplay1536 : (dataDenseClockReplay1536.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1536
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1536) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1536) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1536
