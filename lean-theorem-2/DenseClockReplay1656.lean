import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1656 : List (ℚ × ℚ) := [⟨(299/256),(631688824309541/1000000000000000)⟩, ⟨(2393/2048),(631971250310277/1000000000000000)⟩, ⟨(1197/1024),(316126851041553/500000000000000)⟩, ⟨(2395/2048),(9883377806959/15625000000000)⟩, ⟨(599/512),(632818683014449/1000000000000000)⟩, ⟨(2397/2048),(39568825762981/62500000000000)⟩, ⟨(1199/1024),(633383767242499/1000000000000000)⟩, ⟨(2399/2048),(506933078509/800000000000)⟩, ⟨(75/64),(316974477453177/500000000000000)⟩, ⟨(2401/2048),(634231587570227/1000000000000000)⟩, ⟨(1201/1024),(634514246145293/1000000000000000)⟩, ⟨(2403/2048),(634796930648989/1000000000000000)⟩]
theorem checkDenseClockReplay1656 : (dataDenseClockReplay1656.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1656
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1656) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1656) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1656
