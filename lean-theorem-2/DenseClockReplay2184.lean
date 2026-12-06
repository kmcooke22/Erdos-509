import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2184 : List (ℚ × ℚ) := [⟨(2923/2048),(785754073095537/1000000000000000)⟩, ⟨(731/512),(786052938156319/1000000000000000)⟩, ⟨(2925/2048),(49146990004321/62500000000000)⟩, ⟨(1463/1024),(393325389429573/500000000000000)⟩, ⟨(2927/2048),(786949754551523/1000000000000000)⟩, ⟨(183/128),(98406095896433/125000000000000)⟩, ⟨(2929/2048),(787547816744183/1000000000000000)⟩, ⟨(1465/1024),(196961725823729/250000000000000)⟩, ⟨(2931/2048),(157629205369783/200000000000000)⟩, ⟨(733/512),(788445187431457/1000000000000000)⟩, ⟨(2933/2048),(788744385067833/1000000000000000)⟩, ⟨(1467/1024),(789043619783357/1000000000000000)⟩]
theorem checkDenseClockReplay2184 : (dataDenseClockReplay2184.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2184
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2184) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2184) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2184
