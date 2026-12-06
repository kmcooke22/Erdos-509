import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2448 : List (ℚ × ℚ) := [⟨(399/256),(216890572561417/250000000000000)⟩, ⟨(3193/2048),(433936021615679/500000000000000)⟩, ⟨(1597/1024),(27130682519411/31250000000000)⟩, ⟨(3195/2048),(542807301529/625000000000)⟩, ⟨(799/512),(868801568738479/1000000000000000)⟩, ⟨(3197/2048),(217277874882199/250000000000000)⟩, ⟨(1599/1024),(869421474848781/1000000000000000)⟩, ⟨(3199/2048),(869731494729893/1000000000000000)⟩, ⟨(25/16),(43502077960181/50000000000000)⟩, ⟨(3201/2048),(435175834150737/500000000000000)⟩, ⟨(1601/1024),(870661822054997/1000000000000000)⟩, ⟨(3203/2048),(217743005123939/250000000000000)⟩]
theorem checkDenseClockReplay2448 : (dataDenseClockReplay2448.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2448
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2448) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2448) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2448
