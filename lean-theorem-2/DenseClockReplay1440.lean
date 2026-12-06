import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1440 : List (ℚ × ℚ) := [⟨(17/16),(571260225414459/1000000000000000)⟩, ⟨(2177/2048),(571537473740157/1000000000000000)⟩, ⟨(1089/1024),(22872589773081/40000000000000)⟩, ⟨(2179/2048),(143023009297577/250000000000000)⟩, ⟨(545/512),(572369352345263/1000000000000000)⟩, ⟨(2181/2048),(114529337961431/200000000000000)⟩, ⟨(1091/1024),(572924049591257/1000000000000000)⟩, ⟨(2183/2048),(573201431712851/1000000000000000)⟩, ⟨(273/256),(573478836187227/1000000000000000)⟩, ⟨(2185/2048),(114751252605937/200000000000000)⟩, ⟨(1093/1024),(287016856127767/500000000000000)⟩, ⟨(2187/2048),(57431118388009/100000000000000)⟩]
theorem checkDenseClockReplay1440 : (dataDenseClockReplay1440.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1440
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1440) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1440) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1440
