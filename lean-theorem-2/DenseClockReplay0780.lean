import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0780 : List (ℚ × ℚ) := [⟨(379/512),(392459195125077/1000000000000000)⟩, ⟨(1517/2048),(49090590061539/125000000000000)⟩, ⟨(759/1024),(19649512979583/50000000000000)⟩, ⟨(1519/2048),(39325581243419/100000000000000)⟩, ⟨(95/128),(393521379030971/1000000000000000)⟩, ⟨(1521/2048),(393786959393081/1000000000000000)⟩, ⟨(761/1024),(394052553531599/1000000000000000)⟩, ⟨(1523/2048),(39431816145761/100000000000000)⟩, ⟨(381/512),(394583783182203/1000000000000000)⟩, ⟨(1525/2048),(49356177339559/125000000000000)⟩, ⟨(763/1024),(197557534035757/500000000000000)⟩, ⟨(1527/2048),(395380731258433/1000000000000000)⟩]
theorem checkDenseClockReplay0780 : (dataDenseClockReplay0780.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0780
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0780) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0780) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0780
