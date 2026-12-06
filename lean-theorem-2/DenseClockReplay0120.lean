import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0120 : List (ℚ × ℚ) := [⟨(801/2048),(41097753971593/200000000000000)⟩, ⟨(401/1024),(51436770639439/250000000000000)⟩, ⟨(803/2048),(51501350492631/250000000000000)⟩, ⟨(201/512),(206263728105139/1000000000000000)⟩, ⟨(403/1024),(6461887517981/31250000000000)⟩, ⟨(807/2048),(207038746928777/1000000000000000)⟩, ⟨(809/2048),(103777729958223/500000000000000)⟩, ⟨(405/1024),(25976728321061/125000000000000)⟩, ⟨(811/2048),(20807220000451/100000000000000)⟩, ⟨(813/2048),(41717793452807/200000000000000)⟩, ⟨(815/2048),(209105761766117/1000000000000000)⟩, ⟨(817/2048),(209622583581881/1000000000000000)⟩]
theorem checkDenseClockReplay0120 : (dataDenseClockReplay0120.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0120
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0120) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0120) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0120
