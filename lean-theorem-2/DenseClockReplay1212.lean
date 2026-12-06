import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1212 : List (ℚ × ℚ) := [⟨(487/512),(508599199534181/1000000000000000)⟩, ⟨(1949/2048),(101774350787491/200000000000000)⟩, ⟨(975/1024),(12728608183393/25000000000000)⟩, ⟨(1951/2048),(63677114967807/125000000000000)⟩, ⟨(61/64),(10193790623423/20000000000000)⟩, ⟨(1953/2048),(101992432327059/200000000000000)⟩, ⟨(977/1024),(51023481114839/100000000000000)⟩, ⟨(1955/2048),(510507479723943/1000000000000000)⟩, ⟨(489/512),(127695041843867/250000000000000)⟩, ⟨(1957/2048),(102210574823297/200000000000000)⟩, ⟨(979/1024),(511325599960523/1000000000000000)⟩, ⟨(1959/2048),(127899586230279/250000000000000)⟩]
theorem checkDenseClockReplay1212 : (dataDenseClockReplay1212.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1212
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1212) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1212) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1212
