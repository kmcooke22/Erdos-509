import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0492 : List (ℚ × ℚ) := [⟨(611/1024),(157472104047801/500000000000000)⟩, ⟨(1223/2048),(31520615849733/100000000000000)⟩, ⟨(153/256),(315468119551867/1000000000000000)⟩, ⟨(1225/2048),(78932522817289/250000000000000)⟩, ⟨(613/1024),(39499009207393/125000000000000)⟩, ⟨(1227/2048),(15812703336589/50000000000000)⟩, ⟨(307/512),(316516070497019/1000000000000000)⟩, ⟨(1229/2048),(19798630310301/62500000000000)⟩, ⟨(615/1024),(31704011014513/100000000000000)⟩, ⟨(1231/2048),(12692085841917/40000000000000)⟩, ⟨(77/128),(158782096341583/500000000000000)⟩, ⟨(1233/2048),(317826250060823/1000000000000000)⟩]
theorem checkDenseClockReplay0492 : (dataDenseClockReplay0492.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0492
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0492) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0492) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0492
