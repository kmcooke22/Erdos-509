import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2460 : List (ℚ × ℚ) := [⟨(801/512),(435641131827673/500000000000000)⟩, ⟨(3205/2048),(87159255156539/100000000000000)⟩, ⟨(1603/1024),(435951442128769/500000000000000)⟩, ⟨(3207/2048),(218053315440867/250000000000000)⟩, ⟨(401/256),(218130921028721/250000000000000)⟩, ⟨(3209/2048),(5455213445897/6250000000000)⟩, ⟨(1605/1024),(873144663481133/1000000000000000)⟩, ⟨(3211/2048),(873455220559513/1000000000000000)⟩, ⟨(803/512),(436882911305237/500000000000000)⟩, ⟨(3213/2048),(874076469665859/1000000000000000)⟩, ⟨(1607/1024),(437193580878769/500000000000000)⟩, ⟨(3215/2048),(27334309341169/31250000000000)⟩]
theorem checkDenseClockReplay2460 : (dataDenseClockReplay2460.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2460
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2460) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2460) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2460
