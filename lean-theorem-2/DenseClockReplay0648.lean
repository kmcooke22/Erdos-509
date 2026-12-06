import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0648 : List (ℚ × ℚ) := [⟨(691/1024),(71399705148659/200000000000000)⟩, ⟨(1383/2048),(357262309346473/1000000000000000)⟩, ⟨(173/256),(357526105237199/1000000000000000)⟩, ⟨(1385/2048),(178894956712993/500000000000000)⟩, ⟨(693/1024),(358053733923349/1000000000000000)⟩, ⟨(1387/2048),(71663513347961/200000000000000)⟩, ⟨(347/512),(179290705942939/500000000000000)⟩, ⟨(1389/2048),(179422634686047/500000000000000)⟩, ⟨(695/1024),(359109139208983/1000000000000000)⟩, ⟨(1391/2048),(359373021407079/1000000000000000)⟩, ⟨(87/128),(359636915976921/1000000000000000)⟩, ⟨(1393/2048),(359900822929051/1000000000000000)⟩]
theorem checkDenseClockReplay0648 : (dataDenseClockReplay0648.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0648
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0648) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0648) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0648
