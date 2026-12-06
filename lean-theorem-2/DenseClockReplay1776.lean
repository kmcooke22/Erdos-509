import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1776 : List (ℚ × ℚ) := [⟨(157/128),(133153784226111/200000000000000)⟩, ⟨(2513/2048),(666054566808409/1000000000000000)⟩, ⟨(1257/1024),(666340240421267/1000000000000000)⟩, ⟨(2515/2048),(666625941987869/1000000000000000)⟩, ⟨(629/512),(83363958940871/125000000000000)⟩, ⟨(2517/2048),(667197429057329/1000000000000000)⟩, ⟨(1259/1024),(667483214597729/1000000000000000)⟩, ⟨(2519/2048),(667769028166957/1000000000000000)⟩, ⟨(315/256),(668054869783817/1000000000000000)⟩, ⟨(2521/2048),(668340739467121/1000000000000000)⟩, ⟨(1261/1024),(668626637235697/1000000000000000)⟩, ⟨(2523/2048),(20903517597137/31250000000000)⟩]
theorem checkDenseClockReplay1776 : (dataDenseClockReplay1776.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1776
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1776) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1776) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1776
