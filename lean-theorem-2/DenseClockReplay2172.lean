import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2172 : List (ℚ × ℚ) := [⟨(2911/2048),(782170557694577/1000000000000000)⟩, ⟨(91/64),(782468982486049/1000000000000000)⟩, ⟨(2913/2048),(156553488765839/200000000000000)⟩, ⟨(1457/1024),(39153297087447/50000000000000)⟩, ⟨(2915/2048),(391682238135113/500000000000000)⟩, ⟨(729/512),(24489470231813/31250000000000)⟩, ⟨(2917/2048),(783961655217291/1000000000000000)⟩, ⟨(1459/1024),(196065074923263/250000000000000)⟩, ⟨(2919/2048),(9806987260879/12500000000000)⟩, ⟨(365/256),(784857698774133/1000000000000000)⟩, ⟨(2921/2048),(49072278339347/62500000000000)⟩, ⟨(1461/1024),(785455244861653/1000000000000000)⟩]
theorem checkDenseClockReplay2172 : (dataDenseClockReplay2172.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2172
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2172) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2172) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2172
