import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0612 : List (ℚ × ℚ) := [⟨(1343/2048),(6934408757797/20000000000000)⟩, ⟨(21/32),(346983750436401/1000000000000000)⟩, ⟨(1345/2048),(43405884357943/125000000000000)⟩, ⟨(673/1024),(86877602795411/250000000000000)⟩, ⟨(1347/2048),(86943439850267/250000000000000)⟩, ⟨(337/512),(348037119532187/1000000000000000)⟩, ⟨(1349/2048),(2786403932683/8000000000000)⟩, ⟨(675/1024),(348563875571011/1000000000000000)⟩, ⟨(1351/2048),(87206817874869/250000000000000)⟩, ⟨(169/256),(87272669845289/250000000000000)⟩, ⟨(1353/2048),(349354099226441/1000000000000000)⟩, ⟨(339/512),(350144430647873/1000000000000000)⟩]
theorem checkDenseClockReplay0612 : (dataDenseClockReplay0612.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0612
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0612) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0612) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0612
