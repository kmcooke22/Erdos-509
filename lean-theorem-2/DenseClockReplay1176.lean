import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1176 : List (ℚ × ℚ) := [⟨(239/256),(99759955706287/200000000000000)⟩, ⟨(1913/2048),(124767914508667/250000000000000)⟩, ⟨(957/1024),(499343556052169/1000000000000000)⟩, ⟨(1915/2048),(19984618903887/40000000000000)⟩, ⟨(479/512),(31242962980183/62500000000000)⟩, ⟨(1917/2048),(20006374452907/40000000000000)⟩, ⟨(959/1024),(250215666764837/500000000000000)⟩, ⟨(1919/2048),(500703324317187/1000000000000000)⟩, ⟨(15/16),(250487666849241/500000000000000)⟩, ⟨(1921/2048),(125311840421709/250000000000000)⟩, ⟨(961/1024),(50151940829553/100000000000000)⟩, ⟨(1923/2048),(250895736768927/500000000000000)⟩]
theorem checkDenseClockReplay1176 : (dataDenseClockReplay1176.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1176
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1176) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1176) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1176
