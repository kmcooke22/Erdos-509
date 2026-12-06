import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1224 : List (ℚ × ℚ) := [⟨(245/256),(255935554505903/500000000000000)⟩, ⟨(1961/2048),(512143892246141/1000000000000000)⟩, ⟨(981/1024),(512416694637677/1000000000000000)⟩, ⟨(1963/2048),(512689516199977/1000000000000000)⟩, ⟨(491/512),(512962356946611/1000000000000000)⟩, ⟨(1965/2048),(256617608445577/500000000000000)⟩, ⟨(983/1024),(513508096047191/1000000000000000)⟩, ⟨(1967/2048),(64222624303539/125000000000000)⟩, ⟨(123/128),(257026956024057/500000000000000)⟩, ⟨(1969/2048),(257163424460101/500000000000000)⟩, ⟨(985/1024),(128649951264547/250000000000000)⟩, ⟨(1971/2048),(514872780475691/1000000000000000)⟩]
theorem checkDenseClockReplay1224 : (dataDenseClockReplay1224.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1224
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1224) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1224) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1224
