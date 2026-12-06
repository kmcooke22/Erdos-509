import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1572 : List (ℚ × ℚ) := [⟨(577/512),(608055294835813/1000000000000000)⟩, ⟨(2309/2048),(24333424673221/40000000000000)⟩, ⟨(1155/1024),(152153990794413/250000000000000)⟩, ⟨(2311/2048),(608896333893671/1000000000000000)⟩, ⟨(289/256),(121835345799013/200000000000000)⟩, ⟨(2313/2048),(152364287124583/250000000000000)⟩, ⟨(1157/1024),(76217199052497/125000000000000)⟩, ⟨(2315/2048),(610018060776513/1000000000000000)⟩, ⟨(579/512),(152574638396117/250000000000000)⟩, ⟨(2317/2048),(610579070860377/1000000000000000)⟩, ⟨(1159/1024),(122171922524157/200000000000000)⟩, ⟨(2319/2048),(611140178882247/1000000000000000)⟩]
theorem checkDenseClockReplay1572 : (dataDenseClockReplay1572.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1572
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1572) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1572) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1572
