import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0216 : List (ℚ × ℚ) := [⟨(925/2048),(23757350681587/100000000000000)⟩, ⟨(463/1024),(4756654403577/20000000000000)⟩, ⟨(927/2048),(47618388274007/200000000000000)⟩, ⟨(29/64),(238351170398553/1000000000000000)⟩, ⟨(929/2048),(3728287613649/15625000000000)⟩, ⟨(465/1024),(59717413001029/250000000000000)⟩, ⟨(931/2048),(59782226149857/250000000000000)⟩, ⟨(233/512),(23938816506861/100000000000000)⟩, ⟨(933/2048),(239647433420801/1000000000000000)⟩, ⟨(467/1024),(29988338708143/125000000000000)⟩, ⟨(935/2048),(240165993810783/1000000000000000)⟩, ⟨(117/256),(48085057173373/200000000000000)⟩]
theorem checkDenseClockReplay0216 : (dataDenseClockReplay0216.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0216
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0216) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0216) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0216
