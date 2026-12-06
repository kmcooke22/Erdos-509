import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0660 : List (ℚ × ℚ) := [⟨(697/1024),(180082371137007/500000000000000)⟩, ⟨(1395/2048),(9010716850559/25000000000000)⟩, ⟨(349/512),(360692618184643/1000000000000000)⟩, ⟨(1397/2048),(360956574771421/1000000000000000)⟩, ⟨(699/1024),(180610271896627/500000000000000)⟩, ⟨(1399/2048),(361484525260709/1000000000000000)⟩, ⟨(175/256),(72349703836871/200000000000000)⟩, ⟨(1401/2048),(72402505114953/200000000000000)⟩, ⟨(701/1024),(362276544442517/1000000000000000)⟩, ⟨(1403/2048),(362540575798191/1000000000000000)⟩, ⟨(351/512),(362804619652373/1000000000000000)⟩, ⟨(1405/2048),(363068676015651/1000000000000000)⟩]
theorem checkDenseClockReplay0660 : (dataDenseClockReplay0660.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0660
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0660) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0660) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0660
