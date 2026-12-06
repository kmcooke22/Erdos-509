import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1428 : List (ℚ × ℚ) := [⟨(541/512),(283967488169553/500000000000000)⟩, ⟨(2165/2048),(284105979358453/500000000000000)⟩, ⟨(1083/1024),(568488963173583/1000000000000000)⟩, ⟨(2167/2048),(568765989724281/1000000000000000)⟩, ⟨(271/256),(569043038384153/1000000000000000)⟩, ⟨(2169/2048),(284660054584179/500000000000000)⟩, ⟨(1085/1024),(569597202092067/1000000000000000)⟩, ⟨(2171/2048),(569874317170457/1000000000000000)⟩, ⟨(543/512),(114030290883743/200000000000000)⟩, ⟨(2173/2048),(142607153463009/250000000000000)⟩, ⟨(1087/1024),(71338224435703/125000000000000)⟩, ⟨(2175/2048),(570982999334691/1000000000000000)⟩]
theorem checkDenseClockReplay1428 : (dataDenseClockReplay1428.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1428
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1428) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1428) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1428
