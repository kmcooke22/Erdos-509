import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1836 : List (ℚ × ℚ) := [⟨(643/512),(136591550828517/200000000000000)⟩, ⟨(2573/2048),(683245109519929/1000000000000000)⟩, ⟨(1287/1024),(683532493979009/1000000000000000)⟩, ⟨(2575/2048),(683819907539329/1000000000000000)⟩, ⟨(161/128),(684107350220407/1000000000000000)⟩, ⟨(2577/2048),(27375792881671/40000000000000)⟩, ⟨(1289/1024),(684682323022979/1000000000000000)⟩, ⟨(2579/2048),(27398794127343/40000000000000)⟩, ⟨(645/512),(137051482508627/200000000000000)⟩, ⟨(2581/2048),(137109000224249/200000000000000)⟩, ⟨(1291/1024),(10973321903/16000000000)⟩, ⟨(2583/2048),(686120266011513/1000000000000000)⟩]
theorem checkDenseClockReplay1836 : (dataDenseClockReplay1836.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1836
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1836) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1836) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1836
