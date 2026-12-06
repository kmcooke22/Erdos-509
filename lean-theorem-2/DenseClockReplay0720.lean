import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0720 : List (ℚ × ℚ) := [⟨(727/1024),(188011491528039/500000000000000)⟩, ⟨(1455/2048),(188143839231799/500000000000000)⟩, ⟨(91/128),(376552386925583/1000000000000000)⟩, ⟨(1457/2048),(188408554226417/500000000000000)⟩, ⟨(729/1024),(75416368611231/200000000000000)⟩, ⟨(1459/2048),(377346590746353/1000000000000000)⟩, ⟨(365/512),(188805675767121/500000000000000)⟩, ⟨(1461/2048),(188938062715319/500000000000000)⟩, ⟨(731/1024),(189070456223181/500000000000000)⟩, ⟨(1463/2048),(378405712592239/1000000000000000)⟩, ⟨(183/256),(189335262939549/500000000000000)⟩, ⟨(1465/2048),(378935352317773/1000000000000000)⟩]
theorem checkDenseClockReplay0720 : (dataDenseClockReplay0720.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0720
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0720) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0720) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0720
