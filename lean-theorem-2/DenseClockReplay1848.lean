import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1848 : List (ℚ × ℚ) := [⟨(323/256),(171601985590727/250000000000000)⟩, ⟨(2585/2048),(343347824005661/500000000000000)⟩, ⟨(1293/1024),(686983382976407/1000000000000000)⟩, ⟨(2587/2048),(343635573638913/500000000000000)⟩, ⟨(647/512),(687558940935257/1000000000000000)⟩, ⟨(2589/2048),(687846763968391/1000000000000000)⟩, ⟨(1295/1024),(344067308198467/500000000000000)⟩, ⟨(2591/2048),(688422498240601/1000000000000000)⟩, ⟨(81/64),(5509683276153/8000000000000)⟩, ⟨(2593/2048),(2755993401009/4000000000000)⟩, ⟨(1297/1024),(344643160229867/500000000000000)⟩, ⟨(2595/2048),(172393580040337/250000000000000)⟩]
theorem checkDenseClockReplay1848 : (dataDenseClockReplay1848.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1848
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1848) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1848) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1848
