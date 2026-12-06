import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0540 : List (ℚ × ℚ) := [⟨(635/1024),(327530016364577/1000000000000000)⟩, ⟨(1271/2048),(163896244687029/500000000000000)⟩, ⟨(159/256),(328054973517353/1000000000000000)⟩, ⟨(1273/2048),(164158734402283/500000000000000)⟩, ⟨(637/1024),(164289987622901/500000000000000)⟩, ⟨(1275/2048),(82210623212793/250000000000000)⟩, ⟨(319/512),(329105021630789/1000000000000000)⟩, ⟨(1277/2048),(329367561594771/1000000000000000)⟩, ⟨(639/1024),(329630112753239/1000000000000000)⟩, ⟨(1279/2048),(65978535023263/200000000000000)⟩, ⟨(5/8),(20634703043383/62500000000000)⟩, ⟨(641/1024),(330680429534489/1000000000000000)⟩]
theorem checkDenseClockReplay0540 : (dataDenseClockReplay0540.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0540
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0540) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0540) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0540
