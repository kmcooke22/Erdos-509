import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0072 : List (ℚ × ℚ) := [⟨(715/2048),(18329802229289/100000000000000)⟩, ⟨(359/1024),(7362853809759/40000000000000)⟩, ⟨(45/128),(184586923736483/1000000000000000)⟩, ⟨(723/2048),(1158502102733/6250000000000)⟩, ⟨(725/2048),(46468993745231/250000000000000)⟩, ⟨(363/1024),(5816681353183/31250000000000)⟩, ⟨(91/256),(93324739042793/500000000000000)⟩, ⟨(365/1024),(4679129427917/25000000000000)⟩, ⟨(733/2048),(187938771279999/1000000000000000)⟩, ⟨(367/1024),(47049162050127/250000000000000)⟩, ⟨(735/2048),(188454531235287/1000000000000000)⟩, ⟨(23/64),(94356210196541/500000000000000)⟩]
theorem checkDenseClockReplay0072 : (dataDenseClockReplay0072.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0072
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0072) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0072) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0072
