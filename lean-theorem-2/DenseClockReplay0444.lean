import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0444 : List (ℚ × ℚ) := [⟨(585/1024),(75334305309293/250000000000000)⟩, ⟨(1171/2048),(60319726263071/200000000000000)⟩, ⟨(293/512),(150930025766841/500000000000000)⟩, ⟨(1173/2048),(302121481901933/1000000000000000)⟩, ⟨(587/1024),(302382922429889/1000000000000000)⟩, ⟨(1175/2048),(302644373127337/1000000000000000)⟩, ⟨(147/256),(9465807312627/31250000000000)⟩, ⟨(1177/2048),(303167305069863/1000000000000000)⟩, ⟨(589/1024),(303428786334529/1000000000000000)⟩, ⟨(1179/2048),(151845138903929/500000000000000)⟩, ⟨(295/512),(75987944874913/250000000000000)⟩, ⟨(1181/2048),(60842658283943/200000000000000)⟩]
theorem checkDenseClockReplay0444 : (dataDenseClockReplay0444.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0444
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0444) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0444) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0444
