import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2328 : List (ℚ × ℚ) := [⟨(3069/2048),(41489579964099/50000000000000)⟩, ⟨(1535/1024),(415048060689443/500000000000000)⟩, ⟨(3071/2048),(207600171054919/250000000000000)⟩, ⟨(3/2),(415352643916309/500000000000000)⟩, ⟨(3073/2048),(831009932246003/1000000000000000)⟩, ⟨(1537/1024),(166262923497629/200000000000000)⟩, ⟨(3075/2048),(831619343587381/1000000000000000)⟩, ⟨(769/512),(831924110572073/1000000000000000)⟩, ⟨(3077/2048),(166445783694121/200000000000000)⟩, ⟨(1539/1024),(166506753462277/200000000000000)⟩, ⟨(3079/2048),(208209664280711/250000000000000)⟩, ⟨(385/256),(208285896983359/250000000000000)⟩]
theorem checkDenseClockReplay2328 : (dataDenseClockReplay2328.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2328
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2328) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2328) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2328
