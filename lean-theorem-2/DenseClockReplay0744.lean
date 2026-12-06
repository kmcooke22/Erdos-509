import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0744 : List (ℚ × ℚ) := [⟨(739/1024),(76475859554527/200000000000000)⟩, ⟨(1479/2048),(1913221547383/5000000000000)⟩, ⟨(185/256),(95727333623847/250000000000000)⟩, ⟨(1481/2048),(383174372839901/1000000000000000)⟩, ⟨(741/1024),(76687884904209/200000000000000)⟩, ⟨(1483/2048),(383704489549729/1000000000000000)⟩, ⟨(371/512),(95992391984217/250000000000000)⟩, ⟨(1485/2048),(19211732984669/50000000000000)⟩, ⟨(743/1024),(384499764830187/1000000000000000)⟩, ⟨(1487/2048),(48095610419777/125000000000000)⟩, ⟨(93/128),(385030015288399/1000000000000000)⟩, ⟨(1489/2048),(48161895078959/125000000000000)⟩]
theorem checkDenseClockReplay0744 : (dataDenseClockReplay0744.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0744
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0744) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0744) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0744
