import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1380 : List (ℚ × ℚ) := [⟨(529/512),(554665492273901/1000000000000000)⟩, ⟨(2117/2048),(138735358127073/250000000000000)⟩, ⟨(1059/1024),(138804348526149/250000000000000)⟩, ⟨(2119/2048),(138873344269389/250000000000000)⟩, ⟨(265/256),(555769381441921/1000000000000000)⟩, ⟨(2121/2048),(11120908144249/20000000000000)⟩, ⟨(1061/1024),(139080363600977/250000000000000)⟩, ⟨(2123/2048),(556597523031071/1000000000000000)⟩, ⟨(531/512),(556873613108719/1000000000000000)⟩, ⟨(2125/2048),(111429944930329/200000000000000)⟩, ⟨(1063/1024),(278712928837323/500000000000000)⟩, ⟨(2127/2048),(557702012192531/1000000000000000)⟩]
theorem checkDenseClockReplay1380 : (dataDenseClockReplay1380.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1380
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1380) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1380) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1380
