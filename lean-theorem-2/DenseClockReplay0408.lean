import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0408 : List (ℚ × ℚ) := [⟨(1133/2048),(291672087769557/1000000000000000)⟩, ⟨(567/1024),(18245820594351/62500000000000)⟩, ⟨(71/128),(29245524234069/100000000000000)⟩, ⟨(1137/2048),(146358156725523/500000000000000)⟩, ⟨(569/1024),(146488697185423/500000000000000)⟩, ⟨(1139/2048),(293238485109767/1000000000000000)⟩, ⟨(285/512),(29349958567749/100000000000000)⟩, ⟨(1141/2048),(293760696083697/1000000000000000)⟩, ⟨(571/1024),(11760872653523/40000000000000)⟩, ⟨(1143/2048),(36785368306289/125000000000000)⟩, ⟨(143/256),(294544086430101/1000000000000000)⟩, ⟨(1145/2048),(294805236287137/1000000000000000)⟩]
theorem checkDenseClockReplay0408 : (dataDenseClockReplay0408.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0408
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0408) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0408) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0408
