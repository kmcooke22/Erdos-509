import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0168 : List (ℚ × ℚ) := [⟨(27/64),(55443983433777/250000000000000)⟩, ⟨(865/2048),(22203468675081/100000000000000)⟩, ⟨(433/1024),(8891737881683/40000000000000)⟩, ⟨(867/2048),(27819026827237/125000000000000)⟩, ⟨(217/512),(222810989487271/1000000000000000)⟩, ⟨(869/2048),(139418607287/625000000000)⟩, ⟨(109/256),(223846162080329/1000000000000000)⟩, ⟨(873/2048),(44820994710501/200000000000000)⟩, ⟨(437/1024),(224363792372263/1000000000000000)⟩, ⟨(875/2048),(224622618548613/1000000000000000)⟩, ⟨(219/512),(224881452090571/1000000000000000)⟩, ⟨(877/2048),(225140293007153/1000000000000000)⟩]
theorem checkDenseClockReplay0168 : (dataDenseClockReplay0168.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0168
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0168) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0168) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0168
