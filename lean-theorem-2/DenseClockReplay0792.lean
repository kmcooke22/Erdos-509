import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0792 : List (ℚ × ℚ) := [⟨(191/256),(79129281657667/200000000000000)⟩, ⟨(1529/2048),(98978024793083/250000000000000)⟩, ⟨(765/1024),(396177803921541/1000000000000000)⟩, ⟨(1531/2048),(9911088063677/25000000000000)⟩, ⟨(383/512),(396709255060077/1000000000000000)⟩, ⟨(1533/2048),(396975001471659/1000000000000000)⟩, ⟨(767/1024),(198620380896481/500000000000000)⟩, ⟨(1535/2048),(397506536035123/1000000000000000)⟩, ⟨(3/4),(397772324209287/1000000000000000)⟩, ⟨(1537/2048),(398038126326599/1000000000000000)⟩, ⟨(769/1024),(199151971199107/500000000000000)⟩, ⟨(1539/2048),(398569772435287/1000000000000000)⟩]
theorem checkDenseClockReplay0792 : (dataDenseClockReplay0792.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0792
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0792) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0792) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0792
