import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1800 : List (ℚ × ℚ) := [⟨(317/256),(134526433104411/200000000000000)⟩, ⟨(2537/2048),(672918486837427/1000000000000000)⟩, ⟨(1269/1024),(673204836541003/1000000000000000)⟩, ⟨(2539/2048),(336745607325911/500000000000000)⟩, ⟨(635/512),(673777621188937/1000000000000000)⟩, ⟨(2541/2048),(337032028085707/500000000000000)⟩, ⟨(1271/1024),(168587629904583/250000000000000)⟩, ⟨(2543/2048),(674637011548781/1000000000000000)⟩, ⟨(159/128),(337461765990933/500000000000000)⟩, ⟨(2545/2048),(337605040468351/500000000000000)⟩, ⟨(1273/1024),(675496658432419/1000000000000000)⟩, ⟨(2547/2048),(337891632244079/500000000000000)⟩]
theorem checkDenseClockReplay1800 : (dataDenseClockReplay1800.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1800
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1800) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1800) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1800
