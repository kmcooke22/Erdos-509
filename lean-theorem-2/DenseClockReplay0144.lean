import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0144 : List (ℚ × ℚ) := [⟨(837/2048),(26849039957807/125000000000000)⟩, ⟨(419/1024),(215050879630543/1000000000000000)⟩, ⟨(839/2048),(53827361658027/250000000000000)⟩, ⟨(841/2048),(21582660177143/100000000000000)⟩, ⟨(421/1024),(6752662185221/31250000000000)⟩, ⟨(843/2048),(108171892575981/500000000000000)⟩, ⟨(211/512),(216602387455047/1000000000000000)⟩, ⟨(423/1024),(217119613331601/1000000000000000)⟩, ⟨(847/2048),(217378236922977/1000000000000000)⟩, ⟨(53/128),(217636867628359/1000000000000000)⟩, ⟨(849/2048),(3404617272761/15625000000000)⟩, ⟨(851/2048),(218412802518127/1000000000000000)⟩]
theorem checkDenseClockReplay0144 : (dataDenseClockReplay0144.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0144
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0144) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0144) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0144
