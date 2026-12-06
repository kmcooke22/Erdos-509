import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2004 : List (ℚ × ℚ) := [⟨(685/512),(731656993785581/1000000000000000)⟩, ⟨(2741/2048),(731949519217961/1000000000000000)⟩, ⟨(1371/1024),(366121038602739/500000000000000)⟩, ⟨(2743/2048),(146506933554013/200000000000000)⟩, ⟨(343/256),(366413645466837/500000000000000)⟩, ⟨(2745/2048),(733119946718269/1000000000000000)⟩, ⟨(1373/1024),(91676579393229/125000000000000)⟩, ⟨(2747/2048),(733705356238361/1000000000000000)⟩, ⟨(687/512),(733998110017869/1000000000000000)⟩, ⟨(2749/2048),(367145448253193/500000000000000)⟩, ⟨(1375/1024),(367291857862979/500000000000000)⟩, ⟨(2751/2048),(183719141924661/250000000000000)⟩]
theorem checkDenseClockReplay2004 : (dataDenseClockReplay2004.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2004
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2004) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2004) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2004
