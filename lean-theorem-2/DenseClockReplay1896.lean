import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1896 : List (ℚ × ℚ) := [⟨(329/256),(175062806356651/250000000000000)⟩, ⟨(2633/2048),(700540360690223/1000000000000000)⟩, ⟨(1317/1024),(700829526229709/1000000000000000)⟩, ⟨(2635/2048),(87639840258173/125000000000000)⟩, ⟨(659/512),(701407948217583/1000000000000000)⟩, ⟨(2637/2048),(701697204706657/1000000000000000)⟩, ⟨(1319/1024),(87748311444121/125000000000000)⟩, ⟨(2639/2048),(10973059512139/15625000000000)⟩, ⟨(165/128),(43910322274927/62500000000000)⟩, ⟨(2641/2048),(702854534439183/1000000000000000)⟩, ⟨(1321/1024),(21973248216199/31250000000000)⟩, ⟨(2643/2048),(87929172732103/125000000000000)⟩]
theorem checkDenseClockReplay1896 : (dataDenseClockReplay1896.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1896
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1896) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1896) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1896
