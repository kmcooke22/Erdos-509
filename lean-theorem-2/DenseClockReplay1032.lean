import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1032 : List (ℚ × ℚ) := [⟨(221/256),(57479476847437/125000000000000)⟩, ⟨(1769/2048),(230052581575897/500000000000000)⟩, ⟨(885/1024),(460374528198559/1000000000000000)⟩, ⟨(1771/2048),(230321954966067/500000000000000)⟩, ⟨(443/512),(46091330836487/100000000000000)⟩, ⟨(1773/2048),(115295680877281/250000000000000)⟩, ⟨(887/1024),(461452155377257/1000000000000000)⟩, ⟨(1775/2048),(230860801990819/500000000000000)⟩, ⟨(111/128),(5774888366683/12500000000000)⟩, ⟨(1777/2048),(231130275724321/500000000000000)⟩, ⟨(889/1024),(462530050336031/1000000000000000)⟩, ⟨(1779/2048),(115699891502299/250000000000000)⟩]
theorem checkDenseClockReplay1032 : (dataDenseClockReplay1032.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1032
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1032) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1032) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1032
