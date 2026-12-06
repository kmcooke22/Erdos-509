import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0132 : List (ℚ × ℚ) := [⟨(409/1024),(20988100475463/100000000000000)⟩, ⟨(819/2048),(105069716391243/500000000000000)⟩, ⟨(205/512),(4207957353487/20000000000000)⟩, ⟨(821/2048),(105328154719561/500000000000000)⟩, ⟨(823/2048),(211173213623009/1000000000000000)⟩, ⟨(825/2048),(1058450727027/5000000000000)⟩, ⟨(413/1024),(211948621668309/1000000000000000)⟩, ⟨(827/2048),(212207104857579/1000000000000000)⟩, ⟨(415/1024),(212982596072711/1000000000000000)⟩, ⟨(831/2048),(106620553528297/500000000000000)⟩, ⟨(13/32),(42699925002287/200000000000000)⟩, ⟨(417/1024),(214016681869691/1000000000000000)⟩]
theorem checkDenseClockReplay0132 : (dataDenseClockReplay0132.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0132
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0132) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0132) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0132
