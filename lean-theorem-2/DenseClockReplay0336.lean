import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0336 : List (ℚ × ℚ) := [⟨(525/1024),(54007753815701/200000000000000)⟩, ⟨(1051/2048),(54059806492867/200000000000000)⟩, ⟨(263/512),(2113744569047/7812500000000)⟩, ⟨(1053/2048),(135409793104491/500000000000000)⟩, ⟨(527/1024),(10843195063467/40000000000000)⟩, ⟨(1055/2048),(135670087990267/500000000000000)⟩, ⟨(1059/2048),(272381463906573/1000000000000000)⟩, ⟨(265/512),(68160452130747/250000000000000)⟩, ⟨(133/256),(34210409726501/125000000000000)⟩, ⟨(1065/2048),(10957746715497/40000000000000)⟩, ⟨(533/1024),(137102033541523/500000000000000)⟩, ⟨(1067/2048),(274464475408343/1000000000000000)⟩]
theorem checkDenseClockReplay0336 : (dataDenseClockReplay0336.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0336
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0336) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0336) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0336
