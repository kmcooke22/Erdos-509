import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1068 : List (ℚ × ℚ) := [⟨(451/512),(18781717983153/40000000000000)⟩, ⟨(1805/2048),(9396258121011/20000000000000)⟩, ⟨(903/1024),(23504143982241/50000000000000)⟩, ⟨(1807/2048),(47035287037419/100000000000000)⟩, ⟨(113/128),(470622878251223/1000000000000000)⟩, ⟨(1809/2048),(235446451644243/500000000000000)⟩, ⟨(905/1024),(58895368187319/125000000000000)⟩, ⟨(1811/2048),(235716502447/500000000000)⟩, ⟨(453/512),(471703081487417/1000000000000000)⟩, ⟨(1813/2048),(235986587645697/500000000000000)⟩, ⟨(907/1024),(472243286318527/1000000000000000)⟩, ⟨(1815/2048),(236256707290711/500000000000000)⟩]
theorem checkDenseClockReplay1068 : (dataDenseClockReplay1068.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1068
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1068) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1068) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1068
