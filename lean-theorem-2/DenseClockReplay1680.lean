import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1680 : List (ℚ × ℚ) := [⟨(151/128),(638474196656173/1000000000000000)⟩, ⟨(2417/2048),(159689311499431/250000000000000)⟩, ⟨(1209/1024),(639040321530779/1000000000000000)⟩, ⟨(2419/2048),(639323423272953/1000000000000000)⟩, ⟨(605/512),(639606551241871/1000000000000000)⟩, ⟨(2421/2048),(9998276647737/15625000000000)⟩, ⟨(1211/1024),(160043221482623/250000000000000)⟩, ⟨(2423/2048),(640456092685501/1000000000000000)⟩, ⟨(303/256),(80092415717233/125000000000000)⟩, ⟨(2425/2048),(641022585105263/1000000000000000)⟩, ⟨(1213/1024),(641305870805389/1000000000000000)⟩, ⟨(2427/2048),(320794591427973/500000000000000)⟩]
theorem checkDenseClockReplay1680 : (dataDenseClockReplay1680.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1680
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1680) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1680) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1680
