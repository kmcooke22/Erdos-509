import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2124 : List (ℚ × ℚ) := [⟨(2861/2048),(767295376264553/1000000000000000)⟩, ⟨(1431/1024),(767592004830663/1000000000000000)⟩, ⟨(2863/2048),(767888668726341/1000000000000000)⟩, ⟨(179/128),(768185367975577/1000000000000000)⟩, ⟨(2865/2048),(96060262825297/125000000000000)⟩, ⟨(1433/1024),(192194718157691/250000000000000)⟩, ⟨(2867/2048),(769075678084783/1000000000000000)⟩, ⟨(717/512),(384686259494247/500000000000000)⟩, ⟨(2869/2048),(769669395365977/1000000000000000)⟩, ⟨(1435/1024),(76996630724133/100000000000000)⟩, ⟨(2871/2048),(770263254638667/1000000000000000)⟩, ⟨(359/256),(6164481900657/8000000000000)⟩]
theorem checkDenseClockReplay2124 : (dataDenseClockReplay2124.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2124
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2124) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2124) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2124
