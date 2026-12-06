import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0156 : List (ℚ × ℚ) := [⟨(213/512),(21867146176913/100000000000000)⟩, ⟨(853/2048),(54732532044737/250000000000000)⟩, ⟨(427/1024),(219188801756551/1000000000000000)⟩, ⟨(855/2048),(109723741255453/500000000000000)⟩, ⟨(107/256),(219706170450987/1000000000000000)⟩, ⟨(857/2048),(27495608198221/125000000000000)⟩, ⟨(429/1024),(110111783962113/500000000000000)⟩, ⟨(859/2048),(110241138737669/500000000000000)⟩, ⟨(215/512),(44148198849617/200000000000000)⟩, ⟨(861/2048),(4419994365029/20000000000000)⟩, ⟨(431/1024),(221258449494417/1000000000000000)⟩, ⟨(863/2048),(221517187985973/1000000000000000)⟩]
theorem checkDenseClockReplay0156 : (dataDenseClockReplay0156.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0156
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0156) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0156) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0156
