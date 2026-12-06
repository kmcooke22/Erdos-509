import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1512 : List (ℚ × ℚ) := [⟨(281/256),(591279922823629/1000000000000000)⟩, ⟨(2249/2048),(591558813453023/1000000000000000)⟩, ⟨(1125/1024),(36989857966509/62500000000000)⟩, ⟨(2251/2048),(592116664872887/1000000000000000)⟩, ⟨(563/512),(296197812847579/500000000000000)⟩, ⟨(2253/2048),(74084326243359/125000000000000)⟩, ⟨(1127/1024),(118590723528791/200000000000000)⟩, ⟨(2255/2048),(593232648802339/1000000000000000)⟩, ⟨(141/128),(593511703437969/1000000000000000)⟩, ⟨(2257/2048),(148447695391699/250000000000000)⟩, ⟨(1129/1024),(37129367700299/62500000000000)⟩, ⟨(2259/2048),(594349008367903/1000000000000000)⟩]
theorem checkDenseClockReplay1512 : (dataDenseClockReplay1512.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1512
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1512) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1512) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1512
