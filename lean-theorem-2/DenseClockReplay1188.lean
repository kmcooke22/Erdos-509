import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1188 : List (ℚ × ℚ) := [⟨(481/512),(15689486169597/31250000000000)⟩, ⟨(1925/2048),(502335659976581/1000000000000000)⟩, ⟨(963/1024),(125651945299899/250000000000000)⟩, ⟨(1927/2048),(100575984221893/200000000000000)⟩, ⟨(241/256),(503152079719509/1000000000000000)⟩, ⟨(1929/2048),(503424257043059/1000000000000000)⟩, ⟨(965/1024),(10073929061869/20000000000000)⟩, ⟨(1931/2048),(251984333942013/500000000000000)⟩, ⟨(483/512),(63030112678517/125000000000000)⟩, ⟨(1933/2048),(504513153739137/1000000000000000)⟩, ⟨(967/1024),(504785424830391/1000000000000000)⟩, ⟨(1935/2048),(50505771471527/100000000000000)⟩]
theorem checkDenseClockReplay1188 : (dataDenseClockReplay1188.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1188
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1188) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1188) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1188
