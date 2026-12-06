import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2304 : List (ℚ × ℚ) := [⟨(3045/2048),(102811902378767/125000000000000)⟩, ⟨(1523/1024),(411399385847123/500000000000000)⟩, ⟨(3047/2048),(823102364430711/1000000000000000)⟩, ⟨(381/256),(3293623989069/4000000000000)⟩, ⟨(3049/2048),(205927417557901/250000000000000)⟩, ⟨(1525/1024),(51500836459471/62500000000000)⟩, ⟨(3051/2048),(824317136654833/1000000000000000)⟩, ⟨(763/512),(824620930169303/1000000000000000)⟩, ⟨(3053/2048),(412462381961389/500000000000000)⟩, ⟨(1527/1024),(103153579742889/125000000000000)⟩, ⟨(3055/2048),(825532552258183/1000000000000000)⟩, ⟨(191/128),(82583650689589/100000000000000)⟩]
theorem checkDenseClockReplay2304 : (dataDenseClockReplay2304.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2304
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2304) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2304) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2304
