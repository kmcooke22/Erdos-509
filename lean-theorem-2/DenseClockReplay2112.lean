import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2112 : List (ℚ × ℚ) := [⟨(2849/2048),(763738580470621/1000000000000000)⟩, ⟨(1425/1024),(764034786946397/1000000000000000)⟩, ⟨(2851/2048),(764331028465293/1000000000000000)⟩, ⟨(713/512),(382313652525541/500000000000000)⟩, ⟨(2853/2048),(1493991438921/1953125000000)⟩, ⟨(1427/1024),(47826247719907/62500000000000)⟩, ⟨(2855/2048),(765516345447787/1000000000000000)⟩, ⟨(357/256),(765812762539221/1000000000000000)⟩, ⟨(2857/2048),(30644368592667/40000000000000)⟩, ⟨(1429/1024),(191601425576007/250000000000000)⟩, ⟨(2859/2048),(766702225025179/1000000000000000)⟩, ⟨(715/512),(766998783004043/1000000000000000)⟩]
theorem checkDenseClockReplay2112 : (dataDenseClockReplay2112.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2112
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2112) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2112) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2112
