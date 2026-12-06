import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0456 : List (ℚ × ℚ) := [⟨(591/1024),(152237406788927/500000000000000)⟩, ⟨(1183/2048),(152368172991939/500000000000000)⟩, ⟨(37/64),(152498944323801/500000000000000)⟩, ⟨(1185/2048),(305259441578841/1000000000000000)⟩, ⟨(593/1024),(38190125598427/125000000000000)⟩, ⟨(1187/2048),(305782578283147/1000000000000000)⟩, ⟨(297/512),(153022081037931/500000000000000)⟩, ⟨(1189/2048),(306305756175389/1000000000000000)⟩, ⟨(595/1024),(306567360591559/1000000000000000)⟩, ⟨(1191/2048),(306828975334209/1000000000000000)⟩, ⟨(149/256),(12283624016527/40000000000000)⟩, ⟨(1193/2048),(307352235838299/1000000000000000)⟩]
theorem checkDenseClockReplay0456 : (dataDenseClockReplay0456.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0456
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0456) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0456) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0456
