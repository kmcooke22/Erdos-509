import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1728 : List (ℚ × ℚ) := [⟨(77/64),(326045207952339/500000000000000)⟩, ⟨(2465/2048),(326187371250949/500000000000000)⟩, ⟨(1233/1024),(326329548074433/500000000000000)⟩, ⟨(2467/2048),(2550560456499/3906250000000)⟩, ⟨(617/512),(326613942332353/500000000000000)⟩, ⟨(2469/2048),(653512319569939/1000000000000000)⟩, ⟨(1235/1024),(653796781597641/1000000000000000)⟩, ⟨(2471/2048),(32704063538301/50000000000000)⟩, ⟨(309/256),(327182893546649/500000000000000)⟩, ⟨(2473/2048),(163662582649427/250000000000000)⟩, ⟨(1237/1024),(81866862662187/125000000000000)⟩, ⟨(2475/2048),(655219499210917/1000000000000000)⟩]
theorem checkDenseClockReplay1728 : (dataDenseClockReplay1728.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1728
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1728) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1728) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1728
