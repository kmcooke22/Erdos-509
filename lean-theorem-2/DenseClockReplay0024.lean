import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0024 : List (ℚ × ℚ) := [⟨(145/512),(7427517567907/50000000000000)⟩, ⟨(587/2048),(150349756575723/1000000000000000)⟩, ⟨(589/2048),(150863915841349/1000000000000000)⟩, ⟨(149/512),(4770738341069/31250000000000)⟩, ⟨(299/1024),(153177874257231/1000000000000000)⟩, ⟨(599/2048),(153435005334609/1000000000000000)⟩, ⟨(19/64),(77874704371659/500000000000000)⟩, ⟨(617/2048),(158064219216379/1000000000000000)⟩, ⟨(309/1024),(158321445778211/1000000000000000)⟩, ⟨(619/2048),(158578677451049/1000000000000000)⟩, ⟨(621/2048),(9943322260249/62500000000000)⟩, ⟨(39/128),(159864912779991/1000000000000000)⟩]
theorem checkDenseClockReplay0024 : (dataDenseClockReplay0024.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0024
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0024) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0024) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0024
