import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0888 : List (ℚ × ℚ) := [⟨(203/256),(421217562664121/1000000000000000)⟩, ⟨(1625/2048),(52685579497143/125000000000000)⟩, ⟨(813/1024),(105437931061041/250000000000000)⟩, ⟨(1627/2048),(422018827476753/1000000000000000)⟩, ⟨(407/512),(422285945686493/1000000000000000)⟩, ⟨(1629/2048),(422553078884967/1000000000000000)⟩, ⟨(815/1024),(84564045416753/200000000000000)⟩, ⟨(1631/2048),(423087390294481/1000000000000000)⟩, ⟨(51/64),(105838642132179/250000000000000)⟩, ⟨(1633/2048),(211810880899037/500000000000000)⟩, ⟨(817/1024),(105972242528541/250000000000000)⟩, ⟨(1635/2048),(424156193488601/1000000000000000)⟩]
theorem checkDenseClockReplay0888 : (dataDenseClockReplay0888.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0888
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0888) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0888) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0888
