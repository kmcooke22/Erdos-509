import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1056 : List (ℚ × ℚ) := [⟨(7/8),(116576200728633/250000000000000)⟩, ⟨(1793/2048),(58321819361611/125000000000000)⟩, ⟨(897/1024),(93368864768717/200000000000000)⟩, ⟨(1795/2048),(467114109779107/1000000000000000)⟩, ⟨(449/512),(233691956355973/500000000000000)⟩, ⟨(1797/2048),(467653732654597/1000000000000000)⟩, ⟨(899/1024),(233961784809781/500000000000000)⟩, ⟨(1799/2048),(9363868472387/20000000000000)⟩, ⟨(225/256),(234231647333237/500000000000000)⟩, ⟨(1801/2048),(93746636554691/200000000000000)⟩, ⟨(901/1024),(234501543976409/500000000000000)⟩, ⟨(1803/2048),(58659126277137/125000000000000)⟩]
theorem checkDenseClockReplay1056 : (dataDenseClockReplay1056.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1056
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1056) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1056) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1056
