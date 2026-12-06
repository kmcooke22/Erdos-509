import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1404 : List (ℚ × ℚ) := [⟨(535/512),(22451759348469/40000000000000)⟩, ⟨(2141/2048),(561570440717363/1000000000000000)⟩, ⟨(1071/1024),(561846919440987/1000000000000000)⟩, ⟨(2143/2048),(112424683979507/200000000000000)⟩, ⟨(67/64),(562399942101957/1000000000000000)⟩, ⟨(2145/2048),(56267648606921/100000000000000)⟩, ⟨(1073/1024),(562953051814259/1000000000000000)⟩, ⟨(2147/2048),(563229639352077/1000000000000000)⟩, ⟨(537/512),(563506248697647/1000000000000000)⟩, ⟨(2149/2048),(563782879865959/1000000000000000)⟩, ⟨(1075/1024),(141014883218003/250000000000000)⟩, ⟨(2151/2048),(282168103865407/500000000000000)⟩]
theorem checkDenseClockReplay1404 : (dataDenseClockReplay1404.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1404
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1404) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1404) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1404
