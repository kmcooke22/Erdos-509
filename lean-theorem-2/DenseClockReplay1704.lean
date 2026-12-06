import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1704 : List (ℚ × ℚ) := [⟨(305/256),(80659330684731/125000000000000)⟩, ⟨(2441/2048),(64555832829959/100000000000000)⟩, ⟨(1221/1024),(645842037738667/1000000000000000)⟩, ⟨(2443/2048),(161531443453241/250000000000000)⟩, ⟨(611/512),(646409536540377/1000000000000000)⟩, ⟨(2445/2048),(646693325938813/1000000000000000)⟩, ⟨(1223/1024),(40436071376637/62500000000000)⟩, ⟨(2447/2048),(647260984820443/1000000000000000)⟩, ⟨(153/128),(161886213584877/250000000000000)⟩, ⟨(2449/2048),(323914375300671/500000000000000)⟩, ⟨(1225/1024),(648112673623909/1000000000000000)⟩, ⟨(2451/2048),(129679324685037/200000000000000)⟩]
theorem checkDenseClockReplay1704 : (dataDenseClockReplay1704.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1704
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1704) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1704) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1704
