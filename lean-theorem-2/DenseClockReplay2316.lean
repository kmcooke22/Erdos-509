import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2316 : List (ℚ × ℚ) := [⟨(3057/2048),(165228100376831/200000000000000)⟩, ⟨(1529/1024),(33057781490037/40000000000000)⟩, ⟨(3059/2048),(826748613024167/1000000000000000)⟩, ⟨(765/512),(827052729231873/1000000000000000)⟩, ⟨(3061/2048),(103419610737757/125000000000000)⟩, ⟨(1531/1024),(413830541531377/500000000000000)⟩, ⟨(3063/2048),(413982660371013/500000000000000)⟩, ⟨(383/256),(207067399741989/250000000000000)⟩, ⟨(3065/2048),(828573917768649/1000000000000000)⟩, ⟨(1533/1024),(414439138586117/500000000000000)⟩, ⟨(3067/2048),(51823917325429/62500000000000)⟩, ⟨(767/512),(829487117900713/1000000000000000)⟩]
theorem checkDenseClockReplay2316 : (dataDenseClockReplay2316.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2316
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2316) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2316) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2316
