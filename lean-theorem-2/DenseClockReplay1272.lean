import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1272 : List (ℚ × ℚ) := [⟨(251/256),(524986549531827/1000000000000000)⟩, ⟨(2009/2048),(26263013386627/50000000000000)⟩, ⟨(1005/1024),(32845875359341/62500000000000)⟩, ⟨(2011/2048),(1643149261239/3125000000000)⟩, ⟨(503/512),(21043261651501/40000000000000)⟩, ⟨(2013/2048),(526355338836513/1000000000000000)⟩, ⟨(1007/1024),(526629156257371/1000000000000000)⟩, ⟨(2015/2048),(526902993564033/1000000000000000)⟩, ⟨(63/64),(263588425385221/500000000000000)⟩, ⟨(2017/2048),(131862681972637/250000000000000)⟩, ⟨(1009/1024),(527724624938309/1000000000000000)⟩, ⟨(2019/2048),(65999817740961/125000000000000)⟩]
theorem checkDenseClockReplay1272 : (dataDenseClockReplay1272.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1272
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1272) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1272) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1272
