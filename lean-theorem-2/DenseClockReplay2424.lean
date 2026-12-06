import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2424 : List (ℚ × ℚ) := [⟨(99/64),(172028291755877/200000000000000)⟩, ⟨(3169/2048),(860450155402109/1000000000000000)⟩, ⟨(1585/1024),(430379447842271/500000000000000)⟩, ⟨(3171/2048),(861067679657397/1000000000000000)⟩, ⟨(793/512),(215344126837853/250000000000000)⟩, ⟨(3173/2048),(861685378797351/1000000000000000)⟩, ⟨(1587/1024),(215498573506501/250000000000000)⟩, ⟨(3175/2048),(862303253068189/1000000000000000)⟩, ⟨(397/256),(3450449023819/4000000000000)⟩, ⟨(3177/2048),(172584260543311/200000000000000)⟩, ⟨(1589/1024),(863230393384501/1000000000000000)⟩, ⟨(3179/2048),(107942440998689/125000000000000)⟩]
theorem checkDenseClockReplay2424 : (dataDenseClockReplay2424.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2424
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2424) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2424) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2424
