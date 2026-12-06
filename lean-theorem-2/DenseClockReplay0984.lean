import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0984 : List (ℚ × ℚ) := [⟨(215/256),(446926461544009/1000000000000000)⟩, ⟨(1721/2048),(223597511974107/500000000000000)⟩, ⟨(861/1024),(447463602440983/1000000000000000)⟩, ⟨(1723/2048),(447732197034391/1000000000000000)⟩, ⟨(431/512),(448000807740519/1000000000000000)⟩, ⟨(1725/2048),(448269434571453/1000000000000000)⟩, ⟨(863/1024),(224269038769643/500000000000000)⟩, ⟨(1727/2048),(89761347331223/200000000000000)⟩, ⟨(27/32),(449075411934043/1000000000000000)⟩, ⟨(1729/2048),(449344103385179/1000000000000000)⟩, ⟨(865/1024),(112403202755409/250000000000000)⟩, ⟨(1731/2048),(224940767427767/500000000000000)⟩]
theorem checkDenseClockReplay0984 : (dataDenseClockReplay0984.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0984
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0984) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0984) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0984
