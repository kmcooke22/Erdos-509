import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0960 : List (ℚ × ℚ) := [⟨(53/64),(55060719888923/125000000000000)⟩, ⟨(1697/2048),(27547121187411/62500000000000)⟩, ⟨(849/1024),(441022134686147/1000000000000000)⟩, ⟨(1699/2048),(110322586546511/250000000000000)⟩, ⟨(425/512),(220779286755109/500000000000000)⟩, ⟨(1701/2048),(706922906673/1600000000000)⟩, ⟨(851/1024),(442095075679227/1000000000000000)⟩, ⟨(1703/2048),(442363350547991/1000000000000000)⟩, ⟨(213/256),(44263164128889/100000000000000)⟩, ⟨(1705/2048),(442899947913901/1000000000000000)⟩, ⟨(853/1024),(6924504225547/15625000000000)⟩, ⟨(1707/2048),(443436608864199/1000000000000000)⟩]
theorem checkDenseClockReplay0960 : (dataDenseClockReplay0960.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0960
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0960) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0960) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0960
