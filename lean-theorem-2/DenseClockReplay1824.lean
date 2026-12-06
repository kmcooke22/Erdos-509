import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1824 : List (ℚ × ℚ) := [⟨(5/4),(679511750907799/1000000000000000)⟩, ⟨(2561/2048),(135959751764191/200000000000000)⟩, ⟨(1281/1024),(136017159116561/200000000000000)⟩, ⟨(2563/2048),(680372861212699/1000000000000000)⟩, ⟨(641/512),(680659955729997/1000000000000000)⟩, ⟨(2565/2048),(680947079154073/1000000000000000)⟩, ⟨(1283/1024),(136246846300863/200000000000000)⟩, ⟨(2567/2048),(170380353200031/250000000000000)⟩, ⟨(321/256),(42613038941307/62500000000000)⟩, ⟨(2569/2048),(341047931153053/500000000000000)⟩, ⟨(1285/1024),(136476626111029/200000000000000)⟩, ⟨(2571/2048),(682670427827483/1000000000000000)⟩]
theorem checkDenseClockReplay1824 : (dataDenseClockReplay1824.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1824
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1824) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1824) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1824
