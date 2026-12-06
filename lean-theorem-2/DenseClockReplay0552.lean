import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0552 : List (ℚ × ℚ) := [⟨(1283/2048),(33094303681731/100000000000000)⟩, ⟨(321/512),(331205655355411/1000000000000000)⟩, ⟨(1285/2048),(165734142579469/500000000000000)⟩, ⟨(643/1024),(331730926238037/1000000000000000)⟩, ⟨(1287/2048),(165996789301431/500000000000000)⟩, ⟨(161/256),(166128121131783/500000000000000)⟩, ⟨(1289/2048),(332518917230309/1000000000000000)⟩, ⟨(645/1024),(83195400878313/250000000000000)⟩, ⟨(1291/2048),(166522150561281/500000000000000)⟩, ⟨(323/512),(166653505034203/500000000000000)⟩, ⟨(1293/2048),(333569730360959/1000000000000000)⟩, ⟨(647/1024),(66766492402079/200000000000000)⟩]
theorem checkDenseClockReplay0552 : (dataDenseClockReplay0552.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0552
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0552) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0552) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0552
