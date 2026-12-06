import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1488 : List (ℚ × ℚ) := [⟨(139/128),(584593521068609/1000000000000000)⟩, ⟨(2225/2048),(584871855281337/1000000000000000)⟩, ⟨(1113/1024),(29257510624853/50000000000000)⟩, ⟨(2227/2048),(585428592731453/1000000000000000)⟩, ⟨(557/512),(585706996000199/1000000000000000)⟩, ⟨(2229/2048),(36624088894937/62500000000000)⟩, ⟨(1115/1024),(586263871703533/1000000000000000)⟩, ⟨(2231/2048),(586542344169533/1000000000000000)⟩, ⟨(279/256),(293410419866357/500000000000000)⟩, ⟨(2233/2048),(146774839602201/250000000000000)⟩, ⟨(1117/1024),(587377900213543/1000000000000000)⟩, ⟨(2235/2048),(293828232581339/500000000000000)⟩]
theorem checkDenseClockReplay1488 : (dataDenseClockReplay1488.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1488
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1488) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1488) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1488
