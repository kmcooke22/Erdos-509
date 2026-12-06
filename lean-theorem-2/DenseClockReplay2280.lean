import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2280 : List (ℚ × ℚ) := [⟨(755/512),(407459672662749/500000000000000)⟩, ⟨(3021/2048),(815221905123731/1000000000000000)⟩, ⟨(1511/1024),(815524504308617/1000000000000000)⟩, ⟨(3023/2048),(815827142907319/1000000000000000)⟩, ⟨(189/128),(408064910473511/500000000000000)⟩, ⟨(3025/2048),(204108134613733/250000000000000)⟩, ⟨(1513/1024),(408367647729139/500000000000000)⟩, ⟨(757/512),(8173409280603/10000000000000)⟩, ⟨(3029/2048),(102205475464193/125000000000000)⟩, ⟨(1515/1024),(408973359485679/500000000000000)⟩, ⟨(3031/2048),(818249673861081/1000000000000000)⟩, ⟨(379/256),(818552668410073/1000000000000000)⟩]
theorem checkDenseClockReplay2280 : (dataDenseClockReplay2280.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2280
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2280) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2280) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2280
