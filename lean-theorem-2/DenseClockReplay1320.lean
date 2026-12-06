import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1320 : List (ℚ × ℚ) := [⟨(257/256),(538147617794689/1000000000000000)⟩, ⟨(2057/2048),(269211151493489/500000000000000)⟩, ⟨(1029/1024),(538697008671339/1000000000000000)⟩, ⟨(2059/2048),(269485867431019/500000000000000)⟩, ⟨(515/512),(539246481573349/1000000000000000)⟩, ⟨(2061/2048),(539521248819553/1000000000000000)⟩, ⟨(1031/1024),(539796036614939/1000000000000000)⟩, ⟨(2063/2048),(108014168994761/200000000000000)⟩, ⟨(129/128),(540345673910453/1000000000000000)⟩, ⟨(2065/2048),(540620523439197/1000000000000000)⟩, ⟨(1033/1024),(540895393574357/1000000000000000)⟩, ⟨(2067/2048),(27058514216513/50000000000000)⟩]
theorem checkDenseClockReplay1320 : (dataDenseClockReplay1320.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1320
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1320) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1320) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1320
