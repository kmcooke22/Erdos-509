import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1476 : List (ℚ × ℚ) := [⟨(553/512),(116251059811267/200000000000000)⟩, ⟨(2213/2048),(116306671690487/200000000000000)⟩, ⟨(1107/1024),(290905720332071/500000000000000)⟩, ⟨(2215/2048),(36380596606689/62500000000000)⟩, ⟨(277/256),(291183836798327/500000000000000)⟩, ⟨(2217/2048),(72830728043577/125000000000000)⟩, ⟨(1109/1024),(72865499747313/125000000000000)⟩, ⟨(2219/2048),(3645013715637/6250000000000)⟩, ⟨(555/512),(291740206967237/500000000000000)⟩, ⟨(2221/2048),(291879328145893/500000000000000)⟩, ⟨(1111/1024),(116807384317897/200000000000000)⟩, ⟨(2223/2048),(584315209843211/1000000000000000)⟩]
theorem checkDenseClockReplay1476 : (dataDenseClockReplay1476.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1476
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1476) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1476) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1476
