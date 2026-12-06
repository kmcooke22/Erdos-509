import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0696 : List (ℚ × ℚ) := [⟨(715/1024),(184837090804097/500000000000000)⟩, ⟨(1431/2048),(92484641734439/250000000000000)⟩, ⟨(179/256),(14808118602553/40000000000000)⟩, ⟨(1433/2048),(185233687998551/500000000000000)⟩, ⟨(717/1024),(370731799748291/1000000000000000)⟩, ⟨(1435/2048),(370996236328103/1000000000000000)⟩, ⟨(359/512),(371260685747251/1000000000000000)⟩, ⟨(1437/2048),(92881287004113/250000000000000)⟩, ⟨(719/1024),(92947405786607/250000000000000)⟩, ⟨(1439/2048),(2906672743343/7812500000000)⟩, ⟨(45/64),(372318612031611/1000000000000000)⟩, ⟨(1441/2048),(372583125808281/1000000000000000)⟩]
theorem checkDenseClockReplay0696 : (dataDenseClockReplay0696.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0696
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0696) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0696) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0696
