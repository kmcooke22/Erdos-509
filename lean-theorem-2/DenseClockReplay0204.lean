import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0204 : List (ℚ × ℚ) := [⟨(907/2048),(232908994512519/1000000000000000)⟩, ⟨(911/2048),(233945336589199/1000000000000000)⟩, ⟨(57/128),(117102220657259/500000000000000)⟩, ⟨(229/512),(117620468656613/500000000000000)⟩, ⟨(917/2048),(117750040316381/500000000000000)⟩, ⟨(459/1024),(235759231698449/1000000000000000)⟩, ⟨(919/2048),(236018390519397/1000000000000000)⟩, ⟨(115/256),(118138778552357/500000000000000)⟩, ⟨(921/2048),(118268365731757/500000000000000)⟩, ⟨(461/1024),(14799744600307/62500000000000)⟩, ⟨(923/2048),(29631887942253/125000000000000)⟩, ⟨(231/512),(237314301271969/1000000000000000)⟩]
theorem checkDenseClockReplay0204 : (dataDenseClockReplay0204.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0204
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0204) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0204) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0204
