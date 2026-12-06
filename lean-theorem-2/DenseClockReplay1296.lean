import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1296 : List (ℚ × ℚ) := [⟨(127/128),(106312256768853/200000000000000)⟩, ⟨(2033/2048),(265917740743367/500000000000000)⟩, ⟨(1017/1024),(26605484964059/50000000000000)⟩, ⟨(2035/2048),(66547992155211/125000000000000)⟩, ⟨(509/512),(532658195382347/1000000000000000)⟩, ⟨(2037/2048),(266466236858629/500000000000000)⟩, ⟨(1019/1024),(266603386130263/500000000000000)⟩, ⟨(2039/2048),(106696218205253/200000000000000)⟩, ⟨(255/256),(133438857507149/250000000000000)⟩, ⟨(2041/2048),(534029789281647/1000000000000000)⟩, ⟨(1021/1024),(133576042199889/250000000000000)⟩, ⟨(2043/2048),(267289284298233/500000000000000)⟩]
theorem checkDenseClockReplay1296 : (dataDenseClockReplay1296.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1296
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1296) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1296) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1296
