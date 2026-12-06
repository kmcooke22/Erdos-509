import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0828 : List (ℚ × ℚ) := [⟨(391/512),(50652511857853/125000000000000)⟩, ⟨(1565/2048),(25342893245799/62500000000000)⟩, ⟨(783/1024),(81150500654233/200000000000000)⟩, ⟨(1567/2048),(101504682222313/250000000000000)⟩, ⟨(49/64),(3174101318737/7812500000000)⟩, ⟨(1569/2048),(406551223009711/1000000000000000)⟩, ⟨(785/1024),(203408745767339/500000000000000)⟩, ⟨(1571/2048),(407083774384541/1000000000000000)⟩, ⟨(393/512),(25459379473163/62500000000000)⟩, ⟨(1573/2048),(407616383104193/1000000000000000)⟩, ⟨(787/1024),(81576541799323/200000000000000)⟩, ⟨(1575/2048),(408149049259197/1000000000000000)⟩]
theorem checkDenseClockReplay0828 : (dataDenseClockReplay0828.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0828
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0828) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0828) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0828
