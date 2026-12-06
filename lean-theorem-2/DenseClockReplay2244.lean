import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2244 : List (ℚ × ℚ) := [⟨(373/256),(402026598370091/500000000000000)⟩, ⟨(2985/2048),(804354356526593/1000000000000000)⟩, ⟨(1493/1024),(201163888684043/250000000000000)⟩, ⟨(2987/2048),(804956791395311/1000000000000000)⟩, ⟨(747/512),(40262903326521/50000000000000)⟩, ⟨(2989/2048),(402779690083967/500000000000000)⟩, ⟨(1495/1024),(402930366167153/500000000000000)⟩, ⟨(2991/2048),(806162123056013/1000000000000000)⟩, ⟨(187/128),(806463552359549/1000000000000000)⟩, ⟨(2993/2048),(806765020271433/1000000000000000)⟩, ⟨(1497/1024),(201766631704551/250000000000000)⟩, ⟨(2995/2048),(40368403601321/50000000000000)⟩]
theorem checkDenseClockReplay2244 : (dataDenseClockReplay2244.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2244
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2244) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2244) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2244
