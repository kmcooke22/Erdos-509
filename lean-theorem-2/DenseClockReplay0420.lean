import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0420 : List (ℚ × ℚ) := [⟨(573/1024),(147533198015559/500000000000000)⟩, ⟨(1147/2048),(4614493213621/15625000000000)⟩, ⟨(287/512),(1847429657617/6250000000000)⟩, ⟨(1149/2048),(295849934681753/1000000000000000)⟩, ⟨(575/1024),(37013891758819/125000000000000)⟩, ⟨(1151/2048),(29637234339483/100000000000000)⟩, ⟨(9/16),(296633562664303/1000000000000000)⟩, ⟨(1153/2048),(296894791888689/1000000000000000)⟩, ⟨(577/1024),(18572251942357/62500000000000)⟩, ⟨(1155/2048),(148708640120547/500000000000000)⟩, ⟨(289/512),(148839269694283/500000000000000)⟩, ⟨(1157/2048),(4655309508279/15625000000000)⟩]
theorem checkDenseClockReplay0420 : (dataDenseClockReplay0420.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0420
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0420) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0420) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0420
