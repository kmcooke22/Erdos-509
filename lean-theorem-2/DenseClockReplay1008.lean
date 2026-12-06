import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1008 : List (ℚ × ℚ) := [⟨(109/128),(453376424187801/1000000000000000)⟩, ⟨(1745/2048),(18145815042461/40000000000000)⟩, ⟨(873/1024),(9078286886303/20000000000000)⟩, ⟨(1747/2048),(227091664480441/500000000000000)⟩, ⟨(437/512),(454452330010937/1000000000000000)⟩, ⟨(1749/2048),(227360673738767/500000000000000)⟩, ⟨(875/1024),(454990381372899/1000000000000000)⟩, ⟨(1751/2048),(227629715854631/500000000000000)⟩, ⟨(219/256),(455528498498861/1000000000000000)⟩, ⟨(1753/2048),(455797581753937/1000000000000000)⟩, ⟨(877/1024),(228033340743369/500000000000000)⟩, ⟨(1755/2048),(456335797709519/1000000000000000)⟩]
theorem checkDenseClockReplay1008 : (dataDenseClockReplay1008.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1008
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1008) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1008) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1008
