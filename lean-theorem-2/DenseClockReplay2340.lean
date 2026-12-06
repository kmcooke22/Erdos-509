import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2340 : List (ℚ × ℚ) := [⟨(3081/2048),(833448559771639/1000000000000000)⟩, ⟨(1541/1024),(166750714533191/200000000000000)⟩, ⟨(3083/2048),(834058626644909/1000000000000000)⟩, ⟨(771/512),(834363721737049/1000000000000000)⟩, ⟨(3085/2048),(208667214492737/250000000000000)⟩, ⟨(1543/1024),(834974035375201/1000000000000000)⟩, ⟨(3087/2048),(835279253978427/1000000000000000)⟩, ⟨(193/128),(835584513809271/1000000000000000)⟩, ⟨(3089/2048),(417944907448199/500000000000000)⟩, ⟨(1545/1024),(836195157268499/1000000000000000)⟩, ⟨(3091/2048),(52281283809643/62500000000000)⟩, ⟨(773/512),(836805965982503/1000000000000000)⟩]
theorem checkDenseClockReplay2340 : (dataDenseClockReplay2340.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2340
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2340) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2340) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2340
