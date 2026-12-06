import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1344 : List (ℚ × ℚ) := [⟨(65/64),(136186436794467/250000000000000)⟩, ⟨(2081/2048),(545020928132939/1000000000000000)⟩, ⟨(1041/1024),(545296129924603/1000000000000000)⟩, ⟨(2083/2048),(545571352567313/1000000000000000)⟩, ⟨(521/512),(54584659607553/100000000000000)⟩, ⟨(2085/2048),(273060930231861/500000000000000)⟩, ⟨(1043/1024),(273198572873183/500000000000000)⟩, ⟨(2087/2048),(109334490387589/200000000000000)⟩, ⟨(261/256),(546947779052953/1000000000000000)⟩, ⟨(2089/2048),(17100722722059/31250000000000)⟩, ⟨(1045/1024),(27374924805563/50000000000000)⟩, ⟨(2091/2048),(1069870871257/1953125000000)⟩]
theorem checkDenseClockReplay1344 : (dataDenseClockReplay1344.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1344
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1344) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1344) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1344
