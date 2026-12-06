import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2220 : List (ℚ × ℚ) := [⟨(2959/2048),(199134153210559/250000000000000)⟩, ⟨(185/128),(398418410282839/500000000000000)⟩, ⟨(2961/2048),(39856853302963/50000000000000)⟩, ⟨(2963/2048),(398868835230179/500000000000000)⟩, ⟨(741/512),(159607605883937/200000000000000)⟩, ⟨(2965/2048),(798338426252771/1000000000000000)⟩, ⟨(1483/1024),(199659715246393/250000000000000)⟩, ⟨(2967/2048),(159787866728813/200000000000000)⟩, ⟨(371/256),(399619922127123/500000000000000)⟩, ⟨(2969/2048),(399770196421067/500000000000000)⟩, ⟨(1485/1024),(159968195886753/200000000000000)⟩, ⟨(2971/2048),(800141604055199/1000000000000000)⟩]
theorem checkDenseClockReplay2220 : (dataDenseClockReplay2220.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2220
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2220) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2220) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2220
