import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0048 : List (ℚ × ℚ) := [⟨(329/1024),(168614790680399/1000000000000000)⟩, ⟨(331/1024),(169644596087673/1000000000000000)⟩, ⟨(83/256),(85079765845613/500000000000000)⟩, ⟨(333/1024),(21334311165009/125000000000000)⟩, ⟨(167/512),(171189469043249/1000000000000000)⟩, ⟨(671/2048),(171961980205979/1000000000000000)⟩, ⟨(21/64),(43054873762223/250000000000000)⟩, ⟨(337/1024),(34546908293913/200000000000000)⟩, ⟨(677/2048),(86753576533669/500000000000000)⟩, ⟨(339/1024),(173764701492317/1000000000000000)⟩, ⟨(683/2048),(35010505639881/200000000000000)⟩, ⟨(43/128),(176340496670287/1000000000000000)⟩]
theorem checkDenseClockReplay0048 : (dataDenseClockReplay0048.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0048
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0048) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0048) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0048
