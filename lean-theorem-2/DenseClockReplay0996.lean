import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0996 : List (ℚ × ℚ) := [⟨(433/512),(450150274898999/1000000000000000)⟩, ⟨(1733/2048),(351889868097/781250000000)⟩, ⟨(867/1024),(450687803663153/1000000000000000)⟩, ⟨(1735/2048),(450956592408121/1000000000000000)⟩, ⟨(217/256),(451225397411211/1000000000000000)⟩, ⟨(1737/2048),(18059768747383/40000000000000)⟩, ⟨(869/1024),(112940764060093/250000000000000)⟩, ⟨(1739/2048),(113007977522691/250000000000000)⟩, ⟨(435/512),(452300780247923/1000000000000000)⟩, ⟨(1741/2048),(452569666724023/1000000000000000)⟩, ⟨(871/1024),(113209642382811/250000000000000)⟩, ⟨(1743/2048),(453107488681773/1000000000000000)⟩]
theorem checkDenseClockReplay0996 : (dataDenseClockReplay0996.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0996
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0996) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0996) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0996
