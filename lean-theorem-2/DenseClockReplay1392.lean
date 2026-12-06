import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1392 : List (ℚ × ℚ) := [⟨(133/128),(278989094110057/500000000000000)⟩, ⟨(2129/2048),(27912719288611/50000000000000)⟩, ⟨(1065/1024),(558530604863681/1000000000000000)⟩, ⟨(2131/2048),(111761369101867/200000000000000)⟩, ⟨(533/512),(559083107724033/1000000000000000)⟩, ⟨(2133/2048),(559359391522631/1000000000000000)⟩, ⟨(1067/1024),(279817848459997/500000000000000)⟩, ⟨(2135/2048),(111982404786199/200000000000000)⟩, ⟨(267/256),(140047093142629/250000000000000)⟩, ⟨(2137/2048),(560464742853447/1000000000000000)⟩, ⟨(1069/1024),(280370567397343/500000000000000)⟩, ⟨(2139/2048),(561017548409141/1000000000000000)⟩]
theorem checkDenseClockReplay1392 : (dataDenseClockReplay1392.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1392
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1392) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1392) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1392
