import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0360 : List (ℚ × ℚ) := [⟨(1081/2048),(55622231178107/200000000000000)⟩, ⟨(541/1024),(6959292557493/25000000000000)⟩, ⟨(1083/2048),(278632257990537/1000000000000000)⟩, ⟨(271/512),(139446411486253/500000000000000)⟩, ⟨(1085/2048),(5583067945103/20000000000000)⟩, ⟨(543/1024),(69853495211999/250000000000000)⟩, ⟨(1087/2048),(279674573760571/1000000000000000)⟩, ⟨(17/32),(279935176002407/1000000000000000)⟩, ⟨(1089/2048),(280195787583039/1000000000000000)⟩, ⟨(545/1024),(280456408512003/1000000000000000)⟩, ⟨(1091/2048),(280717038798841/1000000000000000)⟩, ⟨(273/512),(280977678453093/1000000000000000)⟩]
theorem checkDenseClockReplay0360 : (dataDenseClockReplay0360.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0360
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0360) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0360) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0360
