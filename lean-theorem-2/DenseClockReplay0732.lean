import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0732 : List (ℚ × ℚ) := [⟨(733/1024),(3792001919191/10000000000000)⟩, ⟨(1467/2048),(379465044693923/1000000000000000)⟩, ⟨(367/512),(379729910653087/1000000000000000)⟩, ⟨(1469/2048),(189997394903721/500000000000000)⟩, ⟨(735/1024),(380259682167843/1000000000000000)⟩, ⟨(1471/2048),(95131146936287/250000000000000)⟩, ⟨(23/32),(380789506550221/1000000000000000)⟩, ⟨(1473/2048),(381054438593929/1000000000000000)⟩, ⟨(737/1024),(381319383887143/1000000000000000)⟩, ⟨(1475/2048),(190792171220369/500000000000000)⟩, ⟨(369/512),(76369862853119/200000000000000)⟩, ⟨(1477/2048),(191057149686299/500000000000000)⟩]
theorem checkDenseClockReplay0732 : (dataDenseClockReplay0732.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0732
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0732) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0732) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0732
