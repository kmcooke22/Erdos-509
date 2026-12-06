import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0000 : List (ℚ × ℚ) := [⟨(1570796326794897/1000000000000000),(875316672772849/1000000000000000)⟩, ⟨(187/1024),(4784457731427/50000000000000)⟩, ⟨(49/256),(100301865623059/1000000000000000)⟩, ⟨(411/2048),(3286623969567/31250000000000)⟩, ⟨(215/1024),(110043283604903/1000000000000000)⟩, ⟨(7/32),(57329693886463/500000000000000)⟩, ⟨(449/2048),(57457936231267/500000000000000)⟩, ⟨(117/512),(119789790829107/1000000000000000)⟩, ⟨(469/2048),(240092701527/2000000000000)⟩, ⟨(243/1024),(31102116387299/250000000000000)⟩, ⟨(491/2048),(125691658234357/1000000000000000)⟩, ⟨(31/128),(126974951784179/1000000000000000)⟩]
theorem checkDenseClockReplay0000 : (dataDenseClockReplay0000.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0000
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0000) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0000) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0000
