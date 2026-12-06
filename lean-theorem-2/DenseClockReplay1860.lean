import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1860 : List (ℚ × ℚ) := [⟨(649/512),(689862349376879/1000000000000000)⟩, ⟨(2597/2048),(690150408126123/1000000000000000)⟩, ⟨(1299/1024),(172609624107223/250000000000000)⟩, ⟨(2599/2048),(345363307152507/500000000000000)⟩, ⟨(325/256),(27640590470973/40000000000000)⟩, ⟨(2601/2048),(691302938856679/1000000000000000)⟩, ⟨(1301/1024),(691591145571941/1000000000000000)⟩, ⟨(2603/2048),(86484922742499/125000000000000)⟩, ⟨(651/512),(27686705919229/40000000000000)⟩, ⟨(2605/2048),(138491188742809/200000000000000)⟩, ⟨(1303/1024),(346372134579937/500000000000000)⟩, ⟨(2607/2048),(346516312169073/500000000000000)⟩]
theorem checkDenseClockReplay1860 : (dataDenseClockReplay1860.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1860
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1860) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1860) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1860
