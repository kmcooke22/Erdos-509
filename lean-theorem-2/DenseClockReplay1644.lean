import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1644 : List (ℚ × ℚ) := [⟨(595/512),(62830171622351/100000000000000)⟩, ⟨(2381/2048),(628583834308453/1000000000000000)⟩, ⟨(1191/1024),(314432988979069/500000000000000)⟩, ⟨(2383/2048),(314574073594893/500000000000000)⟩, ⟨(149/128),(629430342020627/1000000000000000)⟩, ⟨(2385/2048),(629712562467903/1000000000000000)⟩, ⟨(1193/1024),(314997404274433/500000000000000)⟩, ⟨(2387/2048),(315138540140389/500000000000000)⟩, ⟨(597/512),(315279688840457/500000000000000)⟩, ⟨(2389/2048),(630841700766557/1000000000000000)⟩, ⟨(1195/1024),(631124049555003/1000000000000000)⟩, ⟨(2391/2048),(631406424063559/1000000000000000)⟩]
theorem checkDenseClockReplay1644 : (dataDenseClockReplay1644.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1644
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1644) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1644) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1644
