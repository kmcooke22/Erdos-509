import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0324 : List (ℚ × ℚ) := [⟨(519/1024),(266916306069591/1000000000000000)⟩, ⟨(1039/2048),(2671764623363/10000000000000)⟩, ⟨(65/128),(66859156869457/250000000000000)⟩, ⟨(1041/2048),(13384840075179/50000000000000)⟩, ⟨(521/1024),(267956984422963/1000000000000000)⟩, ⟨(1043/2048),(268217176245387/1000000000000000)⟩, ⟨(261/512),(53695475396053/200000000000000)⟩, ⟨(1045/2048),(268737586637013/1000000000000000)⟩, ⟨(523/1024),(268997805225047/1000000000000000)⟩, ⟨(1047/2048),(269258032753789/1000000000000000)⟩, ⟨(131/256),(134759134616331/500000000000000)⟩, ⟨(1049/2048),(269778514671091/1000000000000000)⟩]
theorem checkDenseClockReplay0324 : (dataDenseClockReplay0324.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0324
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0324) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0324) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0324
