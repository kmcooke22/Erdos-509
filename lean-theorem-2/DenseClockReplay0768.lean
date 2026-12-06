import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0768 : List (ℚ × ℚ) := [⟨(47/64),(194636978900439/500000000000000)⟩, ⟨(1505/2048),(77907863848869/200000000000000)⟩, ⟨(753/1024),(38980469428747/100000000000000)⟩, ⟨(1507/2048),(195035041470633/500000000000000)⟩, ⟨(377/512),(1561341940867/4000000000000)⟩, ⟨(1509/2048),(390600901124947/1000000000000000)⟩, ⟨(755/1024),(195433165338441/500000000000000)⟩, ⟨(1511/2048),(391131773883587/1000000000000000)⟩, ⟨(189/256),(391397230756099/1000000000000000)⟩, ⟨(1513/2048),(391662701305457/1000000000000000)⟩, ⟨(757/1024),(195964092771353/500000000000000)⟩, ⟨(1515/2048),(78438736695779/200000000000000)⟩]
theorem checkDenseClockReplay0768 : (dataDenseClockReplay0768.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0768
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0768) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0768) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0768
