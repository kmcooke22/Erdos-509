import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1884 : List (ℚ × ℚ) := [⟨(655/512),(174195989100709/250000000000000)⟩, ⟨(2621/2048),(174268182484011/250000000000000)⟩, ⟨(1311/1024),(13947230670047/20000000000000)⟩, ⟨(2623/2048),(174412591780477/250000000000000)⟩, ⟨(41/32),(697939230814887/1000000000000000)⟩, ⟨(2625/2048),(698228124601469/1000000000000000)⟩, ⟨(1313/1024),(87314631062731/125000000000000)⟩, ⟨(2627/2048),(139761200507247/200000000000000)⟩, ⟨(657/512),(349547493362427/500000000000000)⟩, ⟨(2629/2048),(699384001087941/1000000000000000)⟩, ⟨(1315/1024),(699673045645749/1000000000000000)⟩, ⟨(2631/2048),(43747632526159/62500000000000)⟩]
theorem checkDenseClockReplay1884 : (dataDenseClockReplay1884.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1884
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1884) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1884) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1884
