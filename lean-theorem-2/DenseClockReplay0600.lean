import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0600 : List (ℚ × ℚ) := [⟨(1331/2048),(171780805125151/500000000000000)⟩, ⟨(333/512),(85956195259183/250000000000000)⟩, ⟨(1333/2048),(344087963579683/1000000000000000)⟩, ⟨(667/1024),(344351157889473/1000000000000000)⟩, ⟨(1335/2048),(13784574559057/40000000000000)⟩, ⟨(167/256),(344877581850867/1000000000000000)⟩, ⟨(1337/2048),(43142601440391/125000000000000)⟩, ⟨(669/1024),(345404053003541/1000000000000000)⟩, ⟨(1339/2048),(172833653151223/500000000000000)⟩, ⟨(335/512),(172965285715091/500000000000000)⟩, ⟨(1341/2048),(43274231049637/125000000000000)⟩, ⟨(671/1024),(173228568606767/500000000000000)⟩]
theorem checkDenseClockReplay0600 : (dataDenseClockReplay0600.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0600
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0600) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0600) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0600
