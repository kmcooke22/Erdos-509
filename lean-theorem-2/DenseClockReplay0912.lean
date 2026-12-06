import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0912 : List (ℚ × ℚ) := [⟨(103/128),(42763147295961/100000000000000)⟩, ⟨(1649/2048),(213949454186623/500000000000000)⟩, ⟨(825/1024),(107041589755013/250000000000000)⟩, ⟨(1651/2048),(214216912455861/500000000000000)⟩, ⟨(413/512),(214350653029979/500000000000000)⟩, ⟨(1653/2048),(428968802476463/1000000000000000)⟩, ⟨(827/1024),(429236314172951/1000000000000000)⟩, ⟨(1655/2048),(85900768232227/200000000000000)⟩, ⟨(207/256),(6715177866449/15625000000000)⟩, ⟨(1657/2048),(215019470529741/500000000000000)⟩, ⟨(829/1024),(215153256996551/500000000000000)⟩, ⟨(1659/2048),(215287051132667/500000000000000)⟩]
theorem checkDenseClockReplay0912 : (dataDenseClockReplay0912.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0912
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0912) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0912) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0912
