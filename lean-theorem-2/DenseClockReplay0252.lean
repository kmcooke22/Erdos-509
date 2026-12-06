import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0252 : List (ℚ × ℚ) := [⟨(961/2048),(49382036992827/200000000000000)⟩, ⟨(481/1024),(247169685909799/1000000000000000)⟩, ⟨(963/2048),(15464324688359/62500000000000)⟩, ⟨(241/512),(247688712285183/1000000000000000)⟩, ⟨(965/2048),(24794823773333/100000000000000)⟩, ⟨(483/1024),(124103885683701/500000000000000)⟩, ⟨(967/2048),(248467313196619/1000000000000000)⟩, ⟨(121/256),(248726863230203/1000000000000000)⟩, ⟨(969/2048),(248986421477377/1000000000000000)⟩, ⟨(485/1024),(249245987947367/1000000000000000)⟩, ⟨(971/2048),(62376390662351/250000000000000)⟩, ⟨(243/512),(124882572796359/500000000000000)⟩]
theorem checkDenseClockReplay0252 : (dataDenseClockReplay0252.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0252
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0252) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0252) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0252
