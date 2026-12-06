import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1608 : List (ℚ × ℚ) := [⟨(293/256),(123632469378619/200000000000000)⟩, ⟨(2345/2048),(309221778013039/500000000000000)⟩, ⟨(1173/1024),(309362395055473/500000000000000)⟩, ⟨(2347/2048),(619006049164539/1000000000000000)⟩, ⟨(587/512),(619287333203707/1000000000000000)⟩, ⟨(2349/2048),(619568642245313/1000000000000000)⟩, ⟨(1175/1024),(154962494076557/250000000000000)⟩, ⟨(2351/2048),(124026267080667/200000000000000)⟩, ⟨(147/128),(24816508782141/40000000000000)⟩, ⟨(2353/2048),(620694128773703/1000000000000000)⟩, ⟨(1177/1024),(31048778154039/50000000000000)⟩, ⟨(2355/2048),(621257022491681/1000000000000000)⟩]
theorem checkDenseClockReplay1608 : (dataDenseClockReplay1608.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1608
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1608) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1608) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1608
