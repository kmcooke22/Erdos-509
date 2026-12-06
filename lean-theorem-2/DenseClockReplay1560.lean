import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1560 : List (ℚ × ℚ) := [⟨(287/256),(302346662202063/500000000000000)⟩, ⟨(2297/2048),(604973355451333/1000000000000000)⟩, ⟨(1149/1024),(605253410654023/1000000000000000)⟩, ⟨(2299/2048),(605533490028551/1000000000000000)⟩, ⟨(575/512),(121162718718257/200000000000000)⟩, ⟨(2301/2048),(303046860679301/500000000000000)⟩, ⟨(1151/1024),(303186936673443/500000000000000)⟩, ⟨(2303/2048),(75831756196567/125000000000000)⟩, ⟨(9/8),(151733562512989/250000000000000)⟩, ⟨(2305/2048),(607214474801563/1000000000000000)⟩, ⟨(1153/1024),(303747361918891/500000000000000)⟩, ⟨(2307/2048),(12155499943541/20000000000000)⟩]
theorem checkDenseClockReplay1560 : (dataDenseClockReplay1560.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1560
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1560) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1560) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1560
