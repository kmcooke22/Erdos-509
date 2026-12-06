import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0084 : List (ℚ × ℚ) := [⟨(369/1024),(94614108556351/500000000000000)⟩, ⟨(739/2048),(94743062346013/500000000000000)⟩, ⟨(371/1024),(19025988441307/100000000000000)⟩, ⟨(93/256),(4769393878347/25000000000000)⟩, ⟨(745/2048),(95516849896297/500000000000000)⟩, ⟨(373/1024),(191291650661863/1000000000000000)⟩, ⟨(747/2048),(3830992155009/20000000000000)⟩, ⟨(187/512),(191807571067121/1000000000000000)⟩, ⟨(753/2048),(193097481378643/1000000000000000)⟩, ⟨(757/2048),(19412952262809/100000000000000)⟩, ⟨(379/1024),(48596887177021/250000000000000)⟩, ⟨(381/1024),(97709858181069/500000000000000)⟩]
theorem checkDenseClockReplay0084 : (dataDenseClockReplay0084.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0084
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0084) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0084) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0084
