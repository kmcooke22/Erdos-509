import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2364 : List (ℚ × ℚ) := [⟨(3105/2048),(840780266629343/1000000000000000)⟩, ⟨(1553/1024),(841086273482403/1000000000000000)⟩, ⟨(3107/2048),(841392322111833/1000000000000000)⟩, ⟨(777/512),(210424603136689/250000000000000)⟩, ⟨(3109/2048),(842004544816317/1000000000000000)⟩, ⟨(1555/1024),(842310718949689/1000000000000000)⟩, ⟨(3111/2048),(421308467488033/500000000000000)⟩, ⟨(389/256),(842923192924669/1000000000000000)⟩, ⟨(3113/2048),(843229492824741/1000000000000000)⟩, ⟨(1557/1024),(843535834705551/1000000000000000)⟩, ⟨(3115/2048),(843842218596393/1000000000000000)⟩, ⟨(779/512),(844148644526583/1000000000000000)⟩]
theorem checkDenseClockReplay2364 : (dataDenseClockReplay2364.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2364
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2364) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2364) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2364
