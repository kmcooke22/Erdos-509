import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1668 : List (ℚ × ℚ) := [⟨(601/512),(158769910274691/250000000000000)⟩, ⟨(2405/2048),(25414495100483/40000000000000)⟩, ⟨(1203/1024),(317822569953197/500000000000000)⟩, ⟨(2407/2048),(397454955187/625000000000)⟩, ⟨(301/256),(127242148541597/200000000000000)⟩, ⟨(2409/2048),(159123395787563/250000000000000)⟩, ⟨(1205/1024),(127355289928703/200000000000000)⟩, ⟨(2411/2048),(637059342205299/1000000000000000)⟩, ⟨(603/512),(637342260853139/1000000000000000)⟩, ⟨(2413/2048),(637625205604583/1000000000000000)⟩, ⟨(1207/1024),(637908176477189/1000000000000000)⟩, ⟨(2415/2048),(25527646939541/40000000000000)⟩]
theorem checkDenseClockReplay1668 : (dataDenseClockReplay1668.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1668
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1668) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1668) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1668
