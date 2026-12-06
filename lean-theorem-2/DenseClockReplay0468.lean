import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0468 : List (ℚ × ℚ) := [⟨(597/1024),(153806940809713/500000000000000)⟩, ⟨(1195/2048),(307875537766403/1000000000000000)⟩, ⟨(299/512),(308137204289081/1000000000000000)⟩, ⟨(1197/2048),(154199440598657/500000000000000)⟩, ⟨(599/1024),(154330284250479/500000000000000)⟩, ⟨(1199/2048),(154461133104937/500000000000000)⟩, ⟨(75/128),(12367358973357/40000000000000)⟩, ⟨(1201/2048),(154722846441489/500000000000000)⟩, ⟨(601/1024),(309707421866901/1000000000000000)⟩, ⟨(1203/2048),(19373072580973/62500000000000)⟩, ⟨(301/512),(62046182235771/200000000000000)⟩, ⟨(1207/2048),(311016223655241/1000000000000000)⟩]
theorem checkDenseClockReplay0468 : (dataDenseClockReplay0468.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0468
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0468) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0468) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0468
