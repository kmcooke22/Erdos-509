import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1140 : List (ℚ × ℚ) := [⟨(469/512),(244512167901979/500000000000000)⟩, ⟨(1877/2048),(489295557552959/1000000000000000)⟩, ⟨(939/1024),(97913359468823/200000000000000)⟩, ⟨(1879/2048),(489838055190427/1000000000000000)⟩, ⟨(235/256),(490109331104903/1000000000000000)⟩, ⟨(1881/2048),(122595156275139/250000000000000)⟩, ⟨(941/1024),(490651937190407/1000000000000000)⟩, ⟨(1883/2048),(12273081684687/25000000000000)⟩, ⟨(471/512),(49119461570481/100000000000000)⟩, ⟨(1885/2048),(122866495538859/250000000000000)⟩, ⟨(943/1024),(491737366752403/1000000000000000)⟩, ⟨(1887/2048),(123002192377191/250000000000000)⟩]
theorem checkDenseClockReplay1140 : (dataDenseClockReplay1140.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1140
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1140) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1140) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1140
