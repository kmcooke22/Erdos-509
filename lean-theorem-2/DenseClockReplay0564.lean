import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0564 : List (ℚ × ℚ) := [⟨(1295/2048),(167047602513447/500000000000000)⟩, ⟨(81/128),(334357959420639/1000000000000000)⟩, ⟨(1297/2048),(334620725201817/1000000000000000)⟩, ⟨(649/1024),(334883502380619/1000000000000000)⟩, ⟨(1299/2048),(83786572741809/250000000000000)⟩, ⟨(325/512),(335409090971867/1000000000000000)⟩, ⟨(1301/2048),(335671902404713/1000000000000000)⟩, ⟨(651/1024),(335934725275977/1000000000000000)⟩, ⟨(1303/2048),(336197559595867/1000000000000000)⟩, ⟨(163/256),(168230202687297/500000000000000)⟩, ⟨(1305/2048),(168361631311187/500000000000000)⟩, ⟨(653/1024),(21061633209339/62500000000000)⟩]
theorem checkDenseClockReplay0564 : (dataDenseClockReplay0564.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0564
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0564) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0564) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0564
