import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2088 : List (ℚ × ℚ) := [⟨(2825/2048),(189160019123653/250000000000000)⟩, ⟨(1413/1024),(9461693112759/12500000000000)⟩, ⟨(2827/2048),(151446171204951/200000000000000)⟩, ⟨(707/512),(378763148765033/500000000000000)⟩, ⟨(2829/2048),(378910886780009/500000000000000)⟩, ⟨(1415/1024),(94764660517249/125000000000000)⟩, ⟨(2831/2048),(189603207321847/250000000000000)⟩, ⟨(177/128),(94838551128953/125000000000000)⟩, ⟨(2833/2048),(379502011697067/500000000000000)⟩, ⟨(1417/1024),(75929967239837/100000000000000)⟩, ⟨(2835/2048),(759595356067803/1000000000000000)⟩, ⟨(709/512),(2374659607581/3125000000000)⟩]
theorem checkDenseClockReplay2088 : (dataDenseClockReplay2088.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2088
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2088) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2088) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2088
