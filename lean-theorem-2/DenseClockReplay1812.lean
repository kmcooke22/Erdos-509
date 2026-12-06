import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1812 : List (ℚ × ℚ) := [⟨(637/512),(169017474780769/250000000000000)⟩, ⟨(2549/2048),(338178281178169/500000000000000)⟩, ⟨(1275/1024),(338321627103563/500000000000000)⟩, ⟨(2551/2048),(338464987347317/500000000000000)⟩, ⟨(319/256),(338608361919033/500000000000000)⟩, ⟨(2553/2048),(338751750828321/500000000000000)⟩, ⟨(1277/1024),(338895154084797/500000000000000)⟩, ⟨(2555/2048),(339038571698083/500000000000000)⟩, ⟨(639/512),(21198875229863/31250000000000)⟩, ⟨(2557/2048),(135730180013443/200000000000000)⟩, ⟨(1279/1024),(135787564310049/200000000000000)⟩, ⟨(2559/2048),(679224771824003/1000000000000000)⟩]
theorem checkDenseClockReplay1812 : (dataDenseClockReplay1812.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1812
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1812) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1812) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1812
