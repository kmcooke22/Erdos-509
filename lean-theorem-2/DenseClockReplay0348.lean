import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0348 : List (ℚ × ℚ) := [⟨(1069/2048),(274985319485881/1000000000000000)⟩, ⟨(535/1024),(137622877628541/500000000000000)⟩, ⟨(1071/2048),(68876550048971/250000000000000)⟩, ⟨(67/128),(275766654311773/1000000000000000)⟩, ⟨(1073/2048),(276027117614241/1000000000000000)⟩, ⟨(537/1024),(13814379505639/50000000000000)⟩, ⟨(1075/2048),(138274035908443/500000000000000)⟩, ⟨(269/512),(138404281368029/500000000000000)⟩, ⟨(1077/2048),(69267265719949/250000000000000)⟩, ⟨(539/1024),(55465914451521/200000000000000)⟩, ⟨(1079/2048),(277590090878991/1000000000000000)⟩, ⟨(135/256),(277850618753463/1000000000000000)⟩]
theorem checkDenseClockReplay0348 : (dataDenseClockReplay0348.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0348
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0348) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0348) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0348
