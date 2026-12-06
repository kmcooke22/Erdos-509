import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2436 : List (ℚ × ℚ) := [⟨(795/512),(172769741312507/200000000000000)⟩, ⟨(3181/2048),(864157929134547/1000000000000000)⟩, ⟨(1591/1024),(17289343914731/20000000000000)⟩, ⟨(3183/2048),(432388253199787/500000000000000)⟩, ⟨(199/128),(865085861154673/1000000000000000)⟩, ⟨(3185/2048),(865395260032929/1000000000000000)⟩, ⟨(1593/1024),(865704703065453/1000000000000000)⟩, ⟨(3187/2048),(866014190283379/1000000000000000)⟩, ⟨(797/512),(86632372171787/100000000000000)⟩, ⟨(3189/2048),(433316648700057/500000000000000)⟩, ⟨(1595/1024),(866942917361329/1000000000000000)⟩, ⟨(3191/2048),(867252581632757/1000000000000000)⟩]
theorem checkDenseClockReplay2436 : (dataDenseClockReplay2436.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2436
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2436) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2436) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2436
