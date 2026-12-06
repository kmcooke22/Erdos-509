import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0096 : List (ℚ × ℚ) := [⟨(767/2048),(24588758636341/125000000000000)⟩, ⟨(3/8),(39393631762509/200000000000000)⟩, ⟨(769/2048),(197226254946931/1000000000000000)⟩, ⟨(385/1024),(197484357502691/1000000000000000)⟩, ⟨(771/2048),(197742466488633/1000000000000000)⟩, ⟨(193/512),(198000581913563/1000000000000000)⟩, ⟨(97/256),(199033108179417/1000000000000000)⟩, ⟨(777/2048),(6227851747859/31250000000000)⟩, ⟨(779/2048),(19980757092009/100000000000000)⟩, ⟨(195/512),(100032869087133/500000000000000)⟩, ⟨(781/2048),(200323911946791/1000000000000000)⟩, ⟨(391/1024),(50145523061623/250000000000000)⟩]
theorem checkDenseClockReplay0096 : (dataDenseClockReplay0096.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0096
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0096) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0096) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0096
