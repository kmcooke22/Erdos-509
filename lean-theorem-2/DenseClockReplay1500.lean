import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1500 : List (ℚ × ℚ) := [⟨(559/512),(587935053271967/1000000000000000)⟩, ⟨(2237/2048),(23528546582287/40000000000000)⟩, ⟨(1119/1024),(3678076868963/6250000000000)⟩, ⟨(2239/2048),(4599773099363/7812500000000)⟩, ⟨(35/32),(589049637626123/1000000000000000)⟩, ⟨(2241/2048),(29466417088643/50000000000000)⟩, ⟨(1121/1024),(73700883646811/125000000000000)⟩, ⟨(2243/2048),(147471454961707/250000000000000)⟩, ⟨(561/512),(590164593805711/1000000000000000)⟩, ⟨(2245/2048),(590443391066979/1000000000000000)⟩, ⟨(1123/1024),(7384027645581/12500000000000)⟩, ⟨(2247/2048),(295500527780037/500000000000000)⟩]
theorem checkDenseClockReplay1500 : (dataDenseClockReplay1500.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1500
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1500) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1500) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1500
