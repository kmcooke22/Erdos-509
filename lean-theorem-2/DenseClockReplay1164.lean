import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1164 : List (ℚ × ℚ) := [⟨(475/512),(19821546551873/40000000000000)⟩, ⟨(1901/2048),(495810322158811/1000000000000000)⟩, ⟨(951/1024),(496081998876753/1000000000000000)⟩, ⟨(1903/2048),(496353693963807/1000000000000000)⟩, ⟨(119/128),(496625407433137/1000000000000000)⟩, ⟨(1905/2048),(496897139297913/1000000000000000)⟩, ⟨(953/1024),(49716888957131/100000000000000)⟩, ⟨(1907/2048),(49744065826651/100000000000000)⟩, ⟨(477/512),(99542489079341/200000000000000)⟩, ⟨(1909/2048),(31124015685943/62500000000000)⟩, ⟨(955/1024),(31141004688429/62500000000000)⟩, ⟨(1911/2048),(498527917529241/1000000000000000)⟩]
theorem checkDenseClockReplay1164 : (dataDenseClockReplay1164.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1164
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1164) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1164) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1164
