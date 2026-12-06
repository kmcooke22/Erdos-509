import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1524 : List (ℚ × ℚ) := [⟨(565/512),(118925631414427/200000000000000)⟩, ⟨(2261/2048),(594907329333471/1000000000000000)⟩, ⟨(1131/1024),(595186525167909/1000000000000000)⟩, ⟨(2263/2048),(29773287229573/50000000000000)⟩, ⟨(283/256),(297872493810071/500000000000000)⟩, ⟨(2265/2048),(596024254269983/1000000000000000)⟩, ⟨(1133/1024),(596303544557023/1000000000000000)⟩, ⟨(2267/2048),(596582858497307/1000000000000000)⟩, ⟨(567/512),(596862196106893/1000000000000000)⟩, ⟨(2269/2048),(597141557401847/1000000000000000)⟩, ⟨(1135/1024),(119484188479649/200000000000000)⟩, ⟨(2271/2048),(149425087778043/250000000000000)⟩]
theorem checkDenseClockReplay1524 : (dataDenseClockReplay1524.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1524
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1524) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1524) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1524
