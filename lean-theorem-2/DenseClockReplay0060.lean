import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0060 : List (ℚ × ℚ) := [⟨(689/2048),(176598107471389/1000000000000000)⟩, ⟨(173/512),(2771421472571/15625000000000)⟩, ⟨(347/1024),(177886247488231/1000000000000000)⟩, ⟨(695/2048),(178143892754571/1000000000000000)⟩, ⟨(349/1024),(44729215808927/250000000000000)⟩, ⟨(175/512),(17943220587837/100000000000000)⟩, ⟨(351/1024),(179947571792941/1000000000000000)⟩, ⟨(11/32),(180462961048921/1000000000000000)⟩, ⟨(177/512),(181493809863251/1000000000000000)⟩, ⟨(711/2048),(45566752065627/250000000000000)⟩, ⟨(89/256),(182524752877903/1000000000000000)⟩, ⟨(713/2048),(182782503415627/1000000000000000)⟩]
theorem checkDenseClockReplay0060 : (dataDenseClockReplay0060.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0060
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0060) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0060) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0060
