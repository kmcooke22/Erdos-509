import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0432 : List (ℚ × ℚ) := [⟨(579/1024),(298201087674699/1000000000000000)⟩, ⟨(1159/2048),(4663474638013/15625000000000)⟩, ⟨(145/256),(149361838006997/500000000000000)⟩, ⟨(1161/2048),(298984985227929/1000000000000000)⟩, ⟨(581/1024),(149623152242191/500000000000000)⟩, ⟨(1163/2048),(149753816896551/500000000000000)⟩, ⟨(291/512),(299768973163841/1000000000000000)⟩, ⟨(1165/2048),(60006064521271/200000000000000)⟩, ⟨(583/1024),(300291682130401/1000000000000000)⟩, ⟨(1167/2048),(15027652587287/50000000000000)⟩, ⟨(73/128),(37601803932767/125000000000000)⟩, ⟨(1169/2048),(301075821289357/1000000000000000)⟩]
theorem checkDenseClockReplay0432 : (dataDenseClockReplay0432.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0432
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0432) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0432) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0432
