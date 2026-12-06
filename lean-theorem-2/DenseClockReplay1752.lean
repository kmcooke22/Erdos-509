import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1752 : List (ℚ × ℚ) := [⟨(311/256),(329460878427251/500000000000000)⟩, ⟨(2489/2048),(82400842210301/125000000000000)⟩, ⟨(1245/1024),(329745872999613/500000000000000)⟩, ⟨(2491/2048),(131955356364681/200000000000000)⟩, ⟨(623/512),(660061845173403/1000000000000000)⟩, ⟨(2493/2048),(660346936067693/1000000000000000)⟩, ⟨(1247/1024),(330316027262379/500000000000000)⟩, ⟨(2495/2048),(330458600281547/500000000000000)⟩, ⟨(39/32),(66120237420121/100000000000000)⟩, ⟨(2497/2048),(82685946932203/125000000000000)⟩, ⟨(1249/1024),(66177280435087/100000000000000)⟩, ⟨(2499/2048),(662058060899491/1000000000000000)⟩]
theorem checkDenseClockReplay1752 : (dataDenseClockReplay1752.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1752
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1752) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1752) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1752
