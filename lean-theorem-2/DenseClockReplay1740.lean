import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1740 : List (ℚ × ℚ) := [⟨(619/512),(655504124356241/1000000000000000)⟩, ⟨(2477/2048),(163947194187937/250000000000000)⟩, ⟨(1239/1024),(656073456415731/1000000000000000)⟩, ⟨(2479/2048),(164089540841623/250000000000000)⟩, ⟨(155/128),(13132857952447/20000000000000)⟩, ⟨(2481/2048),(65692765920163/100000000000000)⟩, ⟨(1241/1024),(328606224061337/500000000000000)⟩, ⟨(2483/2048),(657497264403833/1000000000000000)⟩, ⟨(621/512),(65778210806347/100000000000000)⟩, ⟨(2485/2048),(329033489559981/500000000000000)⟩, ⟨(1243/1024),(658351877591697/1000000000000000)⟩, ⟨(2487/2048),(658636803497073/1000000000000000)⟩]
theorem checkDenseClockReplay1740 : (dataDenseClockReplay1740.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1740
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1740) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1740) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1740
