import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2376 : List (ℚ × ℚ) := [⟨(3117/2048),(105556889065683/125000000000000)⟩, ⟨(1559/1024),(844761622622403/1000000000000000)⟩, ⟨(3119/2048),(84506817484679/100000000000000)⟩, ⟨(195/128),(422687384614021/500000000000000)⟩, ⟨(3121/2048),(845681405795599/1000000000000000)⟩, ⟨(1561/1024),(33839523383157/40000000000000)⟩, ⟨(3123/2048),(105786850700939/125000000000000)⟩, ⟨(781/512),(105825196113859/125000000000000)⟩, ⟨(3125/2048),(423454187259273/500000000000000)⟩, ⟨(1563/1024),(423607611230049/500000000000000)⟩, ⟨(3127/2048),(847522112765117/1000000000000000)⟩, ⟨(391/256),(52989315341451/62500000000000)⟩]
theorem checkDenseClockReplay2376 : (dataDenseClockReplay2376.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2376
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2376) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2376) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2376
