import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1416 : List (ℚ × ℚ) := [⟨(269/256),(564612904457379/1000000000000000)⟩, ⟨(2153/2048),(282444811533367/500000000000000)⟩, ⟨(1077/1024),(565166363573909/1000000000000000)⟩, ⟨(2155/2048),(565443125993947/1000000000000000)⟩, ⟨(539/512),(282859955170949/500000000000000)⟩, ⟨(2157/2048),(282998358316409/500000000000000)⟩, ⟨(1079/1024),(35392096555111/62500000000000)⟩, ⟨(2159/2048),(283275197551923/500000000000000)⟩, ⟨(135/128),(566827267314111/1000000000000000)⟩, ⟨(2161/2048),(113420832305533/200000000000000)⟩, ⟨(1081/1024),(70922634719951/125000000000000)⟩, ⟨(2163/2048),(567658016025049/1000000000000000)⟩]
theorem checkDenseClockReplay1416 : (dataDenseClockReplay1416.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1416
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1416) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1416) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1416
