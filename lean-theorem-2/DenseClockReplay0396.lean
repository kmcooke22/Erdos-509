import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0396 : List (ℚ × ℚ) := [⟨(1119/2048),(288018524946481/1000000000000000)⟩, ⟨(35/64),(72069857693519/250000000000000)⟩, ⟨(1121/2048),(36067543280881/125000000000000)⟩, ⟨(561/1024),(11552050855001/40000000000000)⟩, ⟨(1123/2048),(289062206167639/1000000000000000)⟩, ⟨(281/512),(144661575317261/500000000000000)⟩, ⟨(1125/2048),(289584104785311/1000000000000000)⟩, ⟨(563/1024),(57969013725929/200000000000000)⟩, ⟨(1127/2048),(145053021088583/500000000000000)⟩, ⟨(141/256),(3629587817969/12500000000000)⟩, ⟨(565/1024),(290889021135319/1000000000000000)⟩, ⟨(1131/2048),(29115003359207/100000000000000)⟩]
theorem checkDenseClockReplay0396 : (dataDenseClockReplay0396.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0396
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0396) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0396) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0396
