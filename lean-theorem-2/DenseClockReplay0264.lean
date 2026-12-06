import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0264 : List (ℚ × ℚ) := [⟨(973/2048),(250024736786543/1000000000000000)⟩, ⟨(487/1024),(62571084060029/250000000000000)⟩, ⟨(975/2048),(125271971981337/500000000000000)⟩, ⟨(61/128),(250803559963459/1000000000000000)⟩, ⟨(977/2048),(251063184251713/1000000000000000)⟩, ⟨(489/1024),(62830704209171/250000000000000)⟩, ⟨(979/2048),(12579122886381/50000000000000)⟩, ⟨(245/512),(25184210693377/100000000000000)⟩, ⟨(981/2048),(63025441116097/250000000000000)⟩, ⟨(983/2048),(252621104536053/1000000000000000)⟩, ⟨(985/2048),(253140478016689/1000000000000000)⟩, ⟨(493/1024),(25340017730853/100000000000000)⟩]
theorem checkDenseClockReplay0264 : (dataDenseClockReplay0264.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0264
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0264) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0264) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0264
