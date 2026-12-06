import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0036 : List (ℚ × ℚ) := [⟨(627/2048),(160636715857529/1000000000000000)⟩, ⟨(157/512),(160893993914819/1000000000000000)⟩, ⟨(315/1024),(20176070703501/125000000000000)⟩, ⟨(159/512),(10184525385877/62500000000000)⟩, ⟨(319/1024),(163467061720373/1000000000000000)⟩, ⟨(5/16),(163981738396697/1000000000000000)⟩, ⟨(645/2048),(165268522982251/1000000000000000)⟩, ⟨(323/1024),(165525895892939/1000000000000000)⟩, ⟨(81/256),(33208131555337/200000000000000)⟩, ⟨(651/2048),(83406420443641/500000000000000)⟩, ⟨(653/2048),(8366382829237/50000000000000)⟩, ⟨(655/2048),(41960623482051/250000000000000)⟩]
theorem checkDenseClockReplay0036 : (dataDenseClockReplay0036.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0036
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0036) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0036) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0036
