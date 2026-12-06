import CircleChargeKernel

namespace Lemniscate22
open Set Complex Real

theorem circleChargeInteraction_comm (a b : ℂ) (r : ℝ) :
    circleChargeInteraction a b r = circleChargeInteraction b a r := by
  unfold circleChargeInteraction
  calc
    _ = circleAverage (circleChargeLogPotential b r) a (-r) := circleAverage_neg_radius.symm
    _ = _ := by
      unfold circleAverage
      congr 1
      apply congrArg (fun f : ℝ → ℝ => ∫ θ in (0:ℝ)..2*Real.pi, f θ)
      funext θ
      have E : circleMap a (-r) θ - b = -(circleMap b r θ - a) := by
        unfold circleMap
        push_cast
        ring
      rw [circleChargeLogPotential,circleChargeLogPotential,E,norm_neg]

end Lemniscate22
#print axioms Lemniscate22.circleChargeInteraction_comm
