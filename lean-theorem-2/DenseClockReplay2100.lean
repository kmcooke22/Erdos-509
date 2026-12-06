import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2100 : List (ℚ × ℚ) := [⟨(2837/2048),(760186827496227/1000000000000000)⟩, ⟨(1419/1024),(190120653825561/250000000000000)⟩, ⟨(2839/2048),(380389218933757/500000000000000)⟩, ⟨(355/256),(380537147607797/500000000000000)⟩, ⟨(2841/2048),(38068509368503/50000000000000)⟩, ⟨(1421/1024),(152333222870901/200000000000000)⟩, ⟨(2843/2048),(761962076192541/1000000000000000)⟩, ⟨(711/512),(190564518226949/250000000000000)⟩, ⟨(2845/2048),(381277052261959/500000000000000)⟩, ⟨(1423/1024),(76285017106457/100000000000000)⟩, ⟨(2847/2048),(381573136276717/500000000000000)⟩, ⟨(89/64),(190860602253553/250000000000000)⟩]
theorem checkDenseClockReplay2100 : (dataDenseClockReplay2100.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2100
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2100) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2100) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2100
