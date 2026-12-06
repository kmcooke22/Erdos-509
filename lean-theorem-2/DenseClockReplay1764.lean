import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1764 : List (ℚ × ℚ) := [⟨(625/512),(165585836280511/250000000000000)⟩, ⟨(2501/2048),(331314328518549/500000000000000)⟩, ⟨(1251/1024),(331456998331617/500000000000000)⟩, ⟨(2503/2048),(663199364019043/1000000000000000)⟩, ⟨(313/256),(165871189780783/250000000000000)⟩, ⟨(2505/2048),(331885090997059/500000000000000)⟩, ⟨(1253/1024),(66405563265063/100000000000000)⟩, ⟨(2507/2048),(664341111111311/1000000000000000)⟩, ⟨(627/512),(664626617394813/1000000000000000)⟩, ⟨(2509/2048),(166228037879951/250000000000000)⟩, ⟨(1255/1024),(332598856752481/500000000000000)⟩, ⟨(2511/2048),(332741651684489/500000000000000)⟩]
theorem checkDenseClockReplay1764 : (dataDenseClockReplay1764.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1764
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1764) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1764) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1764
