import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0228 : List (ℚ × ℚ) := [⟨(937/2048),(240684585842539/1000000000000000)⟩, ⟨(469/1024),(48188778749391/200000000000000)⟩, ⟨(939/2048),(60300802397317/250000000000000)⟩, ⟨(235/512),(241462533378633/1000000000000000)⟩, ⟨(941/2048),(15107616570263/62500000000000)⟩, ⟨(471/1024),(48396240967031/200000000000000)⟩, ⟨(943/2048),(48448110504127/200000000000000)⟩, ⟨(59/128),(48499981637963/200000000000000)⟩, ⟨(945/2048),(242759271851861/1000000000000000)⟩, ⟨(473/1024),(243018643515943/1000000000000000)⟩, ⟨(947/2048),(243278023191233/1000000000000000)⟩, ⟨(237/512),(243537410886907/1000000000000000)⟩]
theorem checkDenseClockReplay0228 : (dataDenseClockReplay0228.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0228
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0228) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0228) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0228
