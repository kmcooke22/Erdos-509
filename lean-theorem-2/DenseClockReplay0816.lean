import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0816 : List (ℚ × ℚ) := [⟨(97/128),(201013419429261/500000000000000)⟩, ⟨(1553/2048),(80458573117203/200000000000000)⟩, ⟨(777/1024),(80511781289373/200000000000000)⟩, ⟨(1555/2048),(402824961452301/1000000000000000)⟩, ⟨(389/512),(201545515306779/500000000000000)⟩, ⟨(1557/2048),(201678556970937/500000000000000)⟩, ⟨(779/1024),(201811605724247/500000000000000)⟩, ⟨(1559/2048),(201944661572333/500000000000000)⟩, ⟨(195/256),(404155449041643/1000000000000000)⟩, ⟨(1561/2048),(404421589150683/1000000000000000)⟩, ⟨(781/1024),(50585967935381/125000000000000)⟩, ⟨(1563/2048),(101238478012501/250000000000000)⟩]
theorem checkDenseClockReplay0816 : (dataDenseClockReplay0816.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0816
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0816) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0816) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0816
