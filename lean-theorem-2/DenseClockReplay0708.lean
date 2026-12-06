import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0708 : List (ℚ × ℚ) := [⟨(721/1024),(372847652488653/1000000000000000)⟩, ⟨(1443/2048),(373112192083469/1000000000000000)⟩, ⟨(361/512),(14935069784139/40000000000000)⟩, ⟨(1445/2048),(373641310059421/1000000000000000)⟩, ⟨(723/1024),(186952944231031/500000000000000)⟩, ⟨(1447/2048),(74834095964431/200000000000000)⟩, ⟨(181/256),(74887016830093/200000000000000)⟩, ⟨(1449/2048),(374699701457757/1000000000000000)⟩, ⟨(725/1024),(187482165877401/500000000000000)⟩, ⟨(1451/2048),(3001831800419/8000000000000)⟩, ⟨(363/512),(46936703920157/125000000000000)⟩, ⟨(1453/2048),(93939575173057/250000000000000)⟩]
theorem checkDenseClockReplay0708 : (dataDenseClockReplay0708.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0708
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0708) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0708) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0708
