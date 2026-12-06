import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0936 : List (ℚ × ℚ) := [⟨(209/256),(434054150967291/1000000000000000)⟩, ⟨(1673/2048),(13572561100477/31250000000000)⟩, ⟨(837/1024),(434589774978511/1000000000000000)⟩, ⟨(1675/2048),(8697152205377/20000000000000)⟩, ⟨(419/512),(87025092219621/200000000000000)⟩, ⟨(1677/2048),(217696663739053/500000000000000)⟩, ⟨(839/1024),(27228825588793/62500000000000)⟩, ⟨(1679/2048),(43592910693769/100000000000000)⟩, ⟨(105/128),(218098510020479/500000000000000)⟩, ⟨(1681/2048),(436464948742341/1000000000000000)⟩, ⟨(841/1024),(436732893053697/1000000000000000)⟩, ⟨(1683/2048),(87400170597377/200000000000000)⟩]
theorem checkDenseClockReplay0936 : (dataDenseClockReplay0936.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0936
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0936) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0936) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0936
