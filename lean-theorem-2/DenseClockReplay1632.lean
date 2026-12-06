import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1632 : List (ℚ × ℚ) := [⟨(37/32),(624918287000699/1000000000000000)⟩, ⟨(2369/2048),(625200099647987/1000000000000000)⟩, ⟨(1185/1024),(625481937654213/1000000000000000)⟩, ⟨(2371/2048),(156440950259117/250000000000000)⟩, ⟨(593/512),(125209137962371/200000000000000)⟩, ⟨(2373/2048),(626327603997487/1000000000000000)⟩, ⟨(1187/1024),(78326192951311/125000000000000)⟩, ⟨(2375/2048),(78361438583499/125000000000000)⟩, ⟨(297/256),(78396687398393/125000000000000)⟩, ⟨(2377/2048),(627455515185101/1000000000000000)⟩, ⟨(1189/1024),(627737556679027/1000000000000000)⟩, ⟨(2379/2048),(628019623686101/1000000000000000)⟩]
theorem checkDenseClockReplay1632 : (dataDenseClockReplay1632.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1632
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1632) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1632) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1632
