import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1332 : List (ℚ × ℚ) := [⟨(517/512),(541445195721241/1000000000000000)⟩, ⟨(2069/2048),(135430031940411/250000000000000)⟩, ⟨(1035/1024),(27099754023291/50000000000000)⟩, ⟨(2071/2048),(8472969591377/15625000000000)⟩, ⟨(259/256),(542545047922933/1000000000000000)⟩, ⟨(2073/2048),(542820062704611/1000000000000000)⟩, ⟨(1037/1024),(67886887275943/125000000000000)⟩, ⟨(2075/2048),(543370154446121/1000000000000000)⟩, ⟨(519/512),(27182261571737/50000000000000)⟩, ⟨(2077/2048),(543920329187807/1000000000000000)⟩, ⟨(1039/1024),(108839089543947/200000000000000)⟩, ⟨(2079/2048),(272235293522473/500000000000000)⟩]
theorem checkDenseClockReplay1332 : (dataDenseClockReplay1332.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1332
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1332) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1332) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1332
