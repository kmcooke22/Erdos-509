import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1620 : List (ℚ × ℚ) := [⟨(589/512),(31076925351167/50000000000000)⟩, ⟨(2357/2048),(310910008346351/500000000000000)⟩, ⟨(1179/1024),(311050775758361/500000000000000)⟩, ⟨(2359/2048),(155595777878091/250000000000000)⟩, ⟨(295/256),(622664696696607/1000000000000000)⟩, ⟨(2361/2048),(311473153543217/500000000000000)⟩, ⟨(1181/1024),(124645588539769/200000000000000)⟩, ⟨(2363/2048),(124701920710169/200000000000000)⟩, ⟨(591/512),(311895644829727/500000000000000)⟩, ⟨(2365/2048),(624073001041699/1000000000000000)⟩, ⟨(1183/1024),(624354737714621/1000000000000000)⟩, ⟨(2367/2048),(624636499695267/1000000000000000)⟩]
theorem checkDenseClockReplay1620 : (dataDenseClockReplay1620.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1620
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1620) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1620) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1620
