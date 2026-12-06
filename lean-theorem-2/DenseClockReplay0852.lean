import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0852 : List (ℚ × ℚ) := [⟨(397/512),(411612785517941/1000000000000000)⟩, ⟨(1589/2048),(205939664077169/500000000000000)⟩, ⟨(795/1024),(412145885331311/1000000000000000)⟩, ⟨(1591/2048),(412412457060257/1000000000000000)⟩, ⟨(199/256),(206339521676291/500000000000000)⟩, ⟨(1593/2048),(412945644219693/1000000000000000)⟩, ⟨(797/1024),(82642451934601/200000000000000)⟩, ⟨(1595/2048),(82695777944787/200000000000000)⟩, ⟨(399/512),(413745534383907/1000000000000000)⟩, ⟨(1597/2048),(103503048416087/250000000000000)⟩, ⟨(799/1024),(414278867576691/1000000000000000)⟩, ⟨(1599/2048),(207272778066187/500000000000000)⟩]
theorem checkDenseClockReplay0852 : (dataDenseClockReplay0852.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0852
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0852) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0852) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0852
