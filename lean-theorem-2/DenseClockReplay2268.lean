import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2268 : List (ℚ × ℚ) := [⟨(47/32),(811291690048199/1000000000000000)⟩, ⟨(3009/2048),(811593779317349/1000000000000000)⟩, ⟨(1505/1024),(811895907648899/1000000000000000)⟩, ⟨(3011/2048),(3248792300279/4000000000000)⟩, ⟨(753/512),(406250140803413/500000000000000)⟩, ⟨(3013/2048),(25400078977721/31250000000000)⟩, ⟨(1507/1024),(162620962427491/200000000000000)⟩, ⟨(3015/2048),(813407136184963/1000000000000000)⟩, ⟨(377/256),(813709499456607/1000000000000000)⟩, ⟨(3017/2048),(407005950989709/500000000000000)⟩, ⟨(1509/1024),(814314343780449/1000000000000000)⟩, ⟨(3019/2048),(814616824886777/1000000000000000)⟩]
theorem checkDenseClockReplay2268 : (dataDenseClockReplay2268.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2268
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2268) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2268) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2268
