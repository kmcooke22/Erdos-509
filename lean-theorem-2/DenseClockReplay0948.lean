import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0948 : List (ℚ × ℚ) := [⟨(421/512),(437268828553771/1000000000000000)⟩, ⟨(1685/2048),(109384204941557/250000000000000)⟩, ⟨(843/1024),(437804826636131/1000000000000000)⟩, ⟨(1687/2048),(438072849175363/1000000000000000)⟩, ⟨(211/256),(438340887395811/1000000000000000)⟩, ⟨(1689/2048),(438608941309367/1000000000000000)⟩, ⟨(845/1024),(43887701092793/100000000000000)⟩, ⟨(1691/2048),(219572548131701/500000000000000)⟩, ⟨(423/512),(109853299331923/250000000000000)⟩, ⟨(1693/2048),(439681314132713/1000000000000000)⟩, ⟨(847/1024),(219974723345193/500000000000000)⟩, ⟨(1695/2048),(440217595012633/1000000000000000)⟩]
theorem checkDenseClockReplay0948 : (dataDenseClockReplay0948.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0948
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0948) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0948) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0948
