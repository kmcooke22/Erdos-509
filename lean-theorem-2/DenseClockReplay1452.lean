import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1452 : List (ℚ × ℚ) := [⟨(547/512),(574588677918679/1000000000000000)⟩, ⟨(2189/2048),(114973238877327/200000000000000)⟩, ⟨(1095/1024),(575143733299303/1000000000000000)⟩, ⟨(2191/2048),(575421294672033/1000000000000000)⟩, ⟨(137/128),(575698878520187/1000000000000000)⟩, ⟨(2193/2048),(287988242429567/500000000000000)⟩, ⟨(1097/1024),(288127056852127/500000000000000)⟩, ⟨(2195/2048),(144132941267733/250000000000000)⟩, ⟨(549/512),(576809438974567/1000000000000000)⟩, ⟨(2197/2048),(288543567715281/500000000000000)⟩, ⟨(1099/1024),(577364854454331/1000000000000000)⟩, ⟨(2199/2048),(577642596061297/1000000000000000)⟩]
theorem checkDenseClockReplay1452 : (dataDenseClockReplay1452.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1452
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1452) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1452) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1452
