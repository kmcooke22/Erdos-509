import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1956 : List (ℚ × ℚ) := [⟨(673/512),(35882681594009/50000000000000)⟩, ⟨(2693/2048),(717944620154139/1000000000000000)⟩, ⟨(1347/1024),(7182356399487/10000000000000)⟩, ⟨(2695/2048),(11226979551329/15625000000000)⟩, ⟨(337/256),(143763554836883/200000000000000)⟩, ⟨(2697/2048),(719108888668001/1000000000000000)⟩, ⟨(1349/1024),(719400034757053/1000000000000000)⟩, ⟨(2699/2048),(28787648498913/40000000000000)⟩, ⟨(675/512),(143996484367317/200000000000000)⟩, ⟨(2701/2048),(720273662869617/1000000000000000)⟩, ⟨(1351/1024),(720564935593221/1000000000000000)⟩, ⟨(2703/2048),(720856240028711/1000000000000000)⟩]
theorem checkDenseClockReplay1956 : (dataDenseClockReplay1956.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1956
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1956) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1956) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1956
