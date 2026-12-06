import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2052 : List (ℚ × ℚ) := [⟨(2789/2048),(373014716159627/500000000000000)⟩, ⟨(1395/1024),(93290447380459/125000000000000)⟩, ⟨(2791/2048),(74661775941697/100000000000000)⟩, ⟨(349/256),(373455986730941/500000000000000)⟩, ⟨(2793/2048),(149441244240231/200000000000000)⟩, ⟨(1397/1024),(149500100531511/200000000000000)⟩, ⟨(2795/2048),(149558963570773/200000000000000)⟩, ⟨(699/512),(149617833362577/200000000000000)⟩, ⟨(2797/2048),(748383549557429/1000000000000000)⟩, ⟨(1399/1024),(187169491527583/250000000000000)⟩, ⟨(2799/2048),(748972416494443/1000000000000000)⟩, ⟨(175/128),(749266900732629/1000000000000000)⟩]
theorem checkDenseClockReplay2052 : (dataDenseClockReplay2052.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2052
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2052) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2052) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2052
