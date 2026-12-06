import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2064 : List (ℚ × ℚ) := [⟨(2801/2048),(749561418847773/1000000000000000)⟩, ⟨(1401/1024),(29994238834511/40000000000000)⟩, ⟨(2803/2048),(375075278400277/500000000000000)⟩, ⟨(701/512),(187611294171011/250000000000000)⟩, ⟨(2805/2048),(187684957634049/250000000000000)⟩, ⟨(1403/1024),(375517259189989/500000000000000)⟩, ⟨(2807/2048),(93916155029797/125000000000000)⟩, ⟨(351/256),(751623996134393/1000000000000000)⟩, ⟨(2809/2048),(751918786091047/1000000000000000)⟩, ⟨(1405/1024),(47013350633211/62500000000000)⟩, ⟨(2811/2048),(752508468278433/1000000000000000)⟩, ⟨(703/512),(752803360555289/1000000000000000)⟩]
theorem checkDenseClockReplay2064 : (dataDenseClockReplay2064.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2064
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2064) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2064) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2064
