import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1128 : List (ℚ × ℚ) := [⟨(233/256),(485771077380563/1000000000000000)⟩, ⟨(1865/2048),(243021041817713/500000000000000)⟩, ⟨(933/1024),(486313107776933/1000000000000000)⟩, ⟨(1867/2048),(48658414981801/100000000000000)⟩, ⟨(467/512),(243427604885793/500000000000000)⟩, ⟨(1869/2048),(487126287650599/1000000000000000)⟩, ⟨(935/1024),(487397383467993/1000000000000000)⟩, ⟨(1871/2048),(121917124309179/250000000000000)⟩, ⟨(117/128),(121984907242431/250000000000000)⟩, ⟨(1873/2048),(488210778679981/1000000000000000)⟩, ⟨(937/1024),(244240973190227/500000000000000)⟩, ⟨(1875/2048),(12218828302103/25000000000000)⟩]
theorem checkDenseClockReplay1128 : (dataDenseClockReplay1128.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1128
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1128) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1128) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1128
