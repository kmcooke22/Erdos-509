import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0504 : List (ℚ × ℚ) := [⟨(617/1024),(31808831819087/100000000000000)⟩, ⟨(1235/2048),(3979379963541/12500000000000)⟩, ⟨(309/512),(159306243374017/500000000000000)⟩, ⟨(1237/2048),(63774917439023/200000000000000)⟩, ⟨(619/1024),(79784174608627/250000000000000)⟩, ⟨(1239/2048),(159699410238101/500000000000000)⟩, ⟨(155/256),(319660953330189/1000000000000000)⟩, ⟨(1241/2048),(159961548503233/500000000000000)⟩, ⟨(621/1024),(320185251515031/1000000000000000)⟩, ⟨(1243/2048),(320447416865887/1000000000000000)⟩, ⟨(311/512),(160354796534519/500000000000000)⟩, ⟨(1245/2048),(64194356026899/200000000000000)⟩]
theorem checkDenseClockReplay0504 : (dataDenseClockReplay0504.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0504
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0504) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0504) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0504
