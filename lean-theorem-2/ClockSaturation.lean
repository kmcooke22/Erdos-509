import DenseClockReplay0000
import TailReplaySound
namespace Lemniscate22

theorem saturation_clock_le_certificate :
    angularClock (Real.pi/2)≤(tailUpperTime:ℝ) := by
  let x : ℚ := 3141592653589794/2000000000000000
  have hm : (x,tailUpperTime) ∈ dataDenseClockReplay0000 := by decide +kernel
  have hi := soundDenseClockReplay0000 (x,tailUpperTime) hm
  have hmid : Real.pi/2≤(x:ℝ) := by
    norm_num [x]
    linarith only [cert_pi_upper]
  have hsq : (x:ℝ)^2≤5/2 := by norm_num [x]
  exact (angular_clock_mono_on (by positivity [Real.pi_pos]) hmid hsq).trans hi

end Lemniscate22
#print axioms Lemniscate22.saturation_clock_le_certificate
