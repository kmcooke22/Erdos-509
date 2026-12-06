import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2196 : List (ℚ × ℚ) := [⟨(2935/2048),(789342891603363/1000000000000000)⟩, ⟨(367/256),(789642200553203/1000000000000000)⟩, ⟨(2937/2048),(3159766186633/4000000000000)⟩, ⟨(1469/1024),(158048185988779/200000000000000)⟩, ⟨(2939/2048),(24704385951111/31250000000000)⟩, ⟨(735/512),(790839808158653/1000000000000000)⟩, ⟨(2941/2048),(98892412892331/125000000000000)⟩, ⟨(1471/1024),(79143883540101/100000000000000)⟩, ⟨(2943/2048),(791738404971231/1000000000000000)⟩, ⟨(23/16),(396019005937411/500000000000000)⟩, ⟨(2945/2048),(396168828068657/500000000000000)⟩, ⟨(1473/1024),(39631866889213/50000000000000)⟩]
theorem checkDenseClockReplay2196 : (dataDenseClockReplay2196.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2196
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2196) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2196) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2196
