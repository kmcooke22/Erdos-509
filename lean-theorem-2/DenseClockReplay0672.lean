import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0672 : List (ℚ × ℚ) := [⟨(703/1024),(363332744898619/1000000000000000)⟩, ⟨(1407/2048),(363596826311873/1000000000000000)⟩, ⟨(11/16),(72772184053203/200000000000000)⟩, ⟨(1409/2048),(364125026771649/1000000000000000)⟩, ⟨(705/1024),(72877829167877/200000000000000)⟩, ⟨(1411/2048),(182326638739917/500000000000000)⟩, ⟨(353/512),(182458710851807/500000000000000)⟩, ⟨(1413/2048),(73036315704269/200000000000000)⟩, ⟨(707/1024),(365445747943653/1000000000000000)⟩, ⟨(1415/2048),(73141985996233/200000000000000)⟩, ⟨(177/256),(73194824928903/200000000000000)⟩, ⟨(1417/2048),(366238331944339/1000000000000000)⟩]
theorem checkDenseClockReplay0672 : (dataDenseClockReplay0672.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0672
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0672) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0672) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0672
