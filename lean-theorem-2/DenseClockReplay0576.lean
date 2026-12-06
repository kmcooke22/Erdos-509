import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0576 : List (ℚ × ℚ) := [⟨(1307/2048),(337249011565967/1000000000000000)⟩, ⟨(327/512),(337511903282227/1000000000000000)⟩, ⟨(1309/2048),(168887403254217/500000000000000)⟩, ⟨(655/1024),(338037721254821/1000000000000000)⟩, ⟨(1311/2048),(338300647531623/1000000000000000)⟩, ⟨(41/64),(8464089633727/25000000000000)⟩, ⟨(1313/2048),(84706633679359/250000000000000)⟩, ⟨(657/1024),(339089495646937/1000000000000000)⟩, ⟨(1315/2048),(169676234073917/500000000000000)⟩, ⟨(329/512),(16980772611519/50000000000000)⟩, ⟨(1317/2048),(67975689580967/200000000000000)⟩, ⟨(659/1024),(340141455181457/1000000000000000)⟩]
theorem checkDenseClockReplay0576 : (dataDenseClockReplay0576.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0576
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0576) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0576) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0576
