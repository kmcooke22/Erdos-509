import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2148 : List (ℚ × ℚ) := [⟨(2885/2048),(30976970462343/40000000000000)⟩, ⟨(1443/1024),(774721744692129/1000000000000000)⟩, ⟨(2887/2048),(775019263736031/1000000000000000)⟩, ⟨(361/256),(96914602339339/125000000000000)⟩, ⟨(2889/2048),(387807204826311/500000000000000)⟩, ⟨(1445/1024),(193978009143557/250000000000000)⟩, ⟨(2891/2048),(776209699504017/1000000000000000)⟩, ⟨(723/512),(155301479693299/200000000000000)⟩, ⟨(2893/2048),(388402566743093/500000000000000)⟩, ⟨(1447/1024),(48568931536727/62500000000000)⟩, ⟨(2895/2048),(194350177948849/250000000000000)⟩, ⟨(2897/2048),(777996434628219/1000000000000000)⟩]
theorem checkDenseClockReplay2148 : (dataDenseClockReplay2148.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2148
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2148) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2148) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2148
