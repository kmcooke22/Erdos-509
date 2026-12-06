import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0012 : List (ℚ × ℚ) := [⟨(505/2048),(25857027541047/200000000000000)⟩, ⟨(1/4),(65541090595229/500000000000000)⟩, ⟨(521/2048),(133392969282273/1000000000000000)⟩, ⟨(131/512),(67081654421423/500000000000000)⟩, ⟨(533/2048),(34118640325687/250000000000000)⟩, ⟨(543/2048),(139043036750581/1000000000000000)⟩, ⟨(273/1024),(34953416555223/250000000000000)⟩, ⟨(69/256),(552168151729/3906250000000)⟩, ⟨(555/2048),(142125798451271/1000000000000000)⟩, ⟨(561/2048),(35916856351989/250000000000000)⟩, ⟨(571/2048),(36559293650323/250000000000000)⟩, ⟨(9/32),(29504445060137/200000000000000)⟩]
theorem checkDenseClockReplay0012 : (dataDenseClockReplay0012.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0012
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0012) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0012) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0012
