import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0840 : List (ℚ × ℚ) := [⟨(197/256),(408415403903267/1000000000000000)⟩, ⟨(1577/2048),(204340886470079/500000000000000)⟩, ⟨(789/1024),(204474078190603/500000000000000)⟩, ⟨(1579/2048),(409214554237753/1000000000000000)⟩, ⟨(395/512),(409480966521147/1000000000000000)⟩, ⟨(1581/2048),(409747393242739/1000000000000000)⟩, ⟨(791/1024),(102503458603471/250000000000000)⟩, ⟨(1583/2048),(82056058009189/200000000000000)⟩, ⟨(99/128),(410546760150287/1000000000000000)⟩, ⟨(1585/2048),(410813244738279/1000000000000000)⟩, ⟨(793/1024),(205539871910649/500000000000000)⟩, ⟨(1587/2048),(102836564352681/250000000000000)⟩]
theorem checkDenseClockReplay0840 : (dataDenseClockReplay0840.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0840
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0840) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0840) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0840
