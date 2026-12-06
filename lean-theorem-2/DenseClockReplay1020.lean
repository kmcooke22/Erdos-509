import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1020 : List (ℚ × ℚ) := [⟨(439/512),(228302465217269/500000000000000)⟩, ⟨(1757/2048),(456874079674061/1000000000000000)⟩, ⟨(879/1024),(228571622720179/500000000000000)⟩, ⟨(1759/2048),(91482485549141/200000000000000)⟩, ⟨(55/64),(28605101662649/62500000000000)⟩, ⟨(1761/2048),(457950842022683/1000000000000000)⟩, ⟨(881/1024),(28638754626181/62500000000000)⟩, ⟨(1763/2048),(458489322603321/1000000000000000)⟩, ⟨(441/512),(229379293894131/500000000000000)⟩, ⟨(1765/2048),(28689241849127/62500000000000)⟩, ⟨(883/1024),(91859433601789/200000000000000)⟩, ⟨(1767/2048),(114891620767331/250000000000000)⟩]
theorem checkDenseClockReplay1020 : (dataDenseClockReplay1020.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1020
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1020) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1020) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1020
