import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2256 : List (ℚ × ℚ) := [⟨(749/512),(100958706990333/125000000000000)⟩, ⟨(2997/2048),(807971278533537/1000000000000000)⟩, ⟨(1499/1024),(404136469942831/500000000000000)⟩, ⟨(2999/2048),(161714928001137/200000000000000)⟩, ⟨(375/256),(808876378920271/1000000000000000)⟩, ⟨(3001/2048),(809178156656107/1000000000000000)⟩, ⟨(1501/1024),(809479973239903/1000000000000000)⟩, ⟨(3003/2048),(202445457174597/250000000000000)⟩, ⟨(751/512),(810083723058313/1000000000000000)⟩, ⟨(3005/2048),(202596414086613/250000000000000)⟩, ⟨(1503/1024),(405343814294799/500000000000000)⟩, ⟨(3007/2048),(101373704976821/125000000000000)⟩]
theorem checkDenseClockReplay2256 : (dataDenseClockReplay2256.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2256
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2256) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2256) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2256
