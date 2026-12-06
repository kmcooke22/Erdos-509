import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1920 : List (ℚ × ℚ) := [⟨(83/64),(707198869173941/1000000000000000)⟩, ⟨(2657/2048),(88436092086973/125000000000000)⟩, ⟨(1329/1024),(707778634985127/1000000000000000)⟩, ⟨(2659/2048),(141613712812527/200000000000000)⟩, ⟨(665/512),(141671704789797/200000000000000)⟩, ⟨(2661/2048),(70864851466487/100000000000000)⟩, ⟨(1331/1024),(177234634057749/250000000000000)⟩, ⟨(2663/2048),(354614294334043/500000000000000)⟩, ⟨(333/256),(354759335998437/500000000000000)⟩, ⟨(2665/2048),(22181524569941/31250000000000)⟩, ⟨(1333/1024),(142019786282513/200000000000000)⟩, ⟨(2667/2048),(710389107541011/1000000000000000)⟩]
theorem checkDenseClockReplay1920 : (dataDenseClockReplay1920.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1920
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1920) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1920) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1920
