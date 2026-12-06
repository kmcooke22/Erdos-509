import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1596 : List (ℚ × ℚ) := [⟨(583/512),(76848722178539/125000000000000)⟩, ⟨(2333/2048),(615070688448511/1000000000000000)⟩, ⟨(1167/1024),(615351624219309/1000000000000000)⟩, ⟨(2335/2048),(307816292378711/500000000000000)⟩, ⟨(73/64),(307956785039789/500000000000000)⟩, ⟨(2337/2048),(154048645050629/250000000000000)⟩, ⟨(1169/1024),(77059451892873/125000000000000)⟩, ⟨(2339/2048),(616756674917739/1000000000000000)⟩, ⟨(585/512),(617037759543551/1000000000000000)⟩, ⟨(2341/2048),(308659434518599/500000000000000)⟩, ⟨(1171/1024),(61760000341547/100000000000000)⟩, ⟨(2343/2048),(123576232539033/200000000000000)⟩]
theorem checkDenseClockReplay1596 : (dataDenseClockReplay1596.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1596
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1596) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1596) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1596
