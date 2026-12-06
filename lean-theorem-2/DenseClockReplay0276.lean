import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0276 : List (ℚ × ℚ) := [⟨(987/2048),(31707485622551/125000000000000)⟩, ⟨(247/512),(50783920208319/200000000000000)⟩, ⟨(989/2048),(254179325501363/1000000000000000)⟩, ⟨(495/1024),(254439058368987/1000000000000000)⟩, ⟨(991/2048),(50939759930749/200000000000000)⟩, ⟨(31/64),(254958549364917/1000000000000000)⟩, ⟨(993/2048),(51043661502357/200000000000000)⟩, ⟨(497/1024),(127739037051817/500000000000000)⟩, ⟨(995/2048),(255737849149753/1000000000000000)⟩, ⟨(249/512),(25599763265943/100000000000000)⟩, ⟨(997/2048),(128128712320979/500000000000000)⟩, ⟨(499/1024),(256517225106633/1000000000000000)⟩]
theorem checkDenseClockReplay0276 : (dataDenseClockReplay0276.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0276
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0276) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0276) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0276
