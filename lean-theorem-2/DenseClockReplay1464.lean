import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1464 : List (ℚ × ℚ) := [⟨(275/256),(144480090066723/250000000000000)⟩, ⟨(2201/2048),(578198147086557/1000000000000000)⟩, ⟨(1101/1024),(28923797826787/50000000000000)⟩, ⟨(2203/2048),(5787537886299/10000000000000)⟩, ⟨(551/512),(72378955423063/125000000000000)⟩, ⟨(2205/2048),(144827380203757/250000000000000)⟩, ⟨(1103/1024),(289793710468479/500000000000000)⟩, ⟨(2207/2048),(579865343765787/1000000000000000)⟩, ⟨(69/64),(290071644658509/500000000000000)⟩, ⟨(2209/2048),(580421257606163/1000000000000000)⟩, ⟨(1105/1024),(580699248648743/1000000000000000)⟩, ⟨(2211/2048),(580977262460287/1000000000000000)⟩]
theorem checkDenseClockReplay1464 : (dataDenseClockReplay1464.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1464
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1464) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1464) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1464
