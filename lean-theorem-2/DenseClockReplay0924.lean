import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0924 : List (ℚ × ℚ) := [⟨(415/512),(215420852943959/500000000000000)⟩, ⟨(1661/2048),(2155546624363/5000000000000)⟩, ⟨(831/1024),(431376959231133/1000000000000000)⟩, ⟨(1663/2048),(215822304487637/500000000000000)⟩, ⟨(13/16),(26994517132299/62500000000000)⟩, ⟨(1665/2048),(43217995466743/100000000000000)⟩, ⟨(833/1024),(54055956329873/125000000000000)⟩, ⟨(1667/2048),(17308614481729/40000000000000)⟩, ⟨(417/512),(216491544445967/500000000000000)⟩, ⟨(1669/2048),(4332508311969/10000000000000)⟩, ⟨(835/1024),(86703717793983/200000000000000)⟩, ⟨(1671/2048),(216893181111389/500000000000000)⟩]
theorem checkDenseClockReplay0924 : (dataDenseClockReplay0924.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0924
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0924) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0924) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0924
