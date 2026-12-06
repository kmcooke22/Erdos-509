import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0480 : List (ℚ × ℚ) := [⟨(1209/2048),(62307963552093/200000000000000)⟩, ⟨(605/1024),(311801630579043/1000000000000000)⟩, ⟨(303/512),(15616264389881/50000000000000)⟩, ⟨(1213/2048),(12503485288697/40000000000000)⟩, ⟨(607/1024),(62569797438157/200000000000000)⟩, ⟨(1215/2048),(313110852727609/1000000000000000)⟩, ⟨(19/32),(313372728837813/1000000000000000)⟩, ⟨(1217/2048),(313634615531313/1000000000000000)⟩, ⟨(609/1024),(313896512818031/1000000000000000)⟩, ⟨(1219/2048),(31415842070789/100000000000000)⟩, ⟨(305/512),(157210169605409/500000000000000)⟩, ⟨(1221/2048),(39335283542093/125000000000000)⟩]
theorem checkDenseClockReplay0480 : (dataDenseClockReplay0480.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0480
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0480) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0480) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0480
