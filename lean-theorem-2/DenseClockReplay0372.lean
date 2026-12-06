import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0372 : List (ℚ × ℚ) := [⟨(1093/2048),(140619163742153/500000000000000)⟩, ⟨(547/1024),(70374746475507/250000000000000)⟩, ⟨(1095/2048),(281759653715809/1000000000000000)⟩, ⟨(1097/2048),(28228101756977/100000000000000)⟩, ⟨(549/1024),(35317714203633/125000000000000)⟩, ⟨(1099/2048),(282802419122651/1000000000000000)⟩, ⟨(275/512),(56612626812019/200000000000000)⟩, ⟨(1101/2048),(283323858450963/1000000000000000)⟩, ⟨(551/1024),(141792296152413/500000000000000)⟩, ⟨(1103/2048),(283845335631259/1000000000000000)⟩, ⟨(69/128),(71026522109959/250000000000000)⟩, ⟨(1105/2048),(142183425370069/500000000000000)⟩]
theorem checkDenseClockReplay0372 : (dataDenseClockReplay0372.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0372
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0372) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0372) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0372
