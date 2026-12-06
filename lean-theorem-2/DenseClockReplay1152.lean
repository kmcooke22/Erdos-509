import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1152 : List (ℚ × ℚ) := [⟨(59/64),(246140095218789/500000000000000)⟩, ⟨(1889/2048),(123137907387977/250000000000000)⟩, ⟨(945/1024),(123205771716207/250000000000000)⟩, ⟨(1891/2048),(98618912477883/200000000000000)⟩, ⟨(473/512),(493366056138753/1000000000000000)⟩, ⟨(1893/2048),(98727513625187/200000000000000)⟩, ⟨(947/1024),(493909098364057/1000000000000000)⟩, ⟨(1895/2048),(494180646866223/1000000000000000)⟩, ⟨(237/256),(98890442729109/200000000000000)⟩, ⟨(1897/2048),(494723798715139/1000000000000000)⟩, ⟨(949/1024),(494995402088129/1000000000000000)⟩, ⟨(1899/2048),(247633511888823/500000000000000)⟩]
theorem checkDenseClockReplay1152 : (dataDenseClockReplay1152.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1152
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1152) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1152) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1152
