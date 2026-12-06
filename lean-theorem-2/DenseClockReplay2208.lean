import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2208 : List (ℚ × ℚ) := [⟨(2947/2048),(79293705684123/100000000000000)⟩, ⟨(737/512),(793236813333817/1000000000000000)⟩, ⟨(2949/2048),(793536607287631/1000000000000000)⟩, ⟨(1475/1024),(158767287745661/200000000000000)⟩, ⟨(2951/2048),(79413630768149/100000000000000)⟩, ⟨(369/256),(397218107086429/500000000000000)⟩, ⟨(2953/2048),(397368079114051/500000000000000)⟩, ⟨(1477/1024),(198759034968233/250000000000000)⟩, ⟨(2955/2048),(397668079566541/500000000000000)⟩, ⟨(739/512),(159127243206861/200000000000000)⟩, ⟨(2957/2048),(795936310602373/1000000000000000)⟩, ⟨(1479/1024),(398118221431539/500000000000000)⟩]
theorem checkDenseClockReplay2208 : (dataDenseClockReplay2208.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2208
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2208) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2208) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2208
