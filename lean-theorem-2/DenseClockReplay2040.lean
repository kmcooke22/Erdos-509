import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2040 : List (ℚ × ℚ) := [⟨(2777/2048),(742502287987211/1000000000000000)⟩, ⟨(1389/1024),(742796032692097/1000000000000000)⟩, ⟨(2779/2048),(371544905387189/500000000000000)⟩, ⟨(695/512),(371691811128293/500000000000000)⟩, ⟨(2781/2048),(74367746716127/100000000000000)⟩, ⟨(1391/1024),(185992836377749/250000000000000)⟩, ⟨(2783/2048),(744265257328347/1000000000000000)⟩, ⟨(87/64),(9306990032949/12500000000000)⟩, ⟨(2785/2048),(186213295364083/250000000000000)⟩, ⟨(1393/1024),(372573596906107/500000000000000)⟩, ⟨(2787/2048),(149088247945243/200000000000000)⟩, ⟨(697/512),(745735319221001/1000000000000000)⟩]
theorem checkDenseClockReplay2040 : (dataDenseClockReplay2040.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2040
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2040) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2040) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2040
