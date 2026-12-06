import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0864 : List (ℚ × ℚ) := [⟨(25/32),(10370306483571/25000000000000)⟩, ⟨(1601/2048),(83015795443907/200000000000000)⟩, ⟨(801/1024),(415345709773911/1000000000000000)⟩, ⟨(1603/2048),(207806228508713/500000000000000)⟩, ⟨(401/512),(415879218961541/1000000000000000)⟩, ⟨(1605/2048),(416145995617723/1000000000000000)⟩, ⟨(803/1024),(208206393498721/500000000000000)⟩, ⟨(1607/2048),(416679593112177/1000000000000000)⟩, ⟨(201/256),(416946413973407/1000000000000000)⟩, ⟨(1609/2048),(417213249592619/1000000000000000)⟩, ⟨(805/1024),(52185012497663/125000000000000)⟩, ⟨(1611/2048),(417746965150957/1000000000000000)⟩]
theorem checkDenseClockReplay0864 : (dataDenseClockReplay0864.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0864
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0864) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0864) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0864
