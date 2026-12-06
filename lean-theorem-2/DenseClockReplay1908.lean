import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1908 : List (ℚ × ℚ) := [⟨(661/512),(351861425637499/500000000000000)⟩, ⟨(2645/2048),(704012351193353/1000000000000000)⟩, ⟨(1323/1024),(44018867602023/62500000000000)⟩, ⟨(2647/2048),(176147860653133/250000000000000)⟩, ⟨(331/256),(704881034154353/1000000000000000)⟩, ⟨(2649/2048),(14103413125567/20000000000000)⟩, ⟨(1325/1024),(705460309005057/1000000000000000)⟩, ⟨(2651/2048),(705749992355023/1000000000000000)⟩, ⟨(663/512),(706039706348811/1000000000000000)⟩, ⟨(2653/2048),(353164725503499/500000000000000)⟩, ⟨(1327/1024),(22081850823443/31250000000000)⟩, ⟨(2655/2048),(14138180647979/20000000000000)⟩]
theorem checkDenseClockReplay1908 : (dataDenseClockReplay1908.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1908
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1908) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1908) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1908
