import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2352 : List (ℚ × ℚ) := [⟨(3093/2048),(418555716190953/500000000000000)⟩, ⟨(1547/1024),(837416940181283/1000000000000000)⟩, ⟨(3095/2048),(209430622352361/250000000000000)⟩, ⟨(387/256),(838028080095221/1000000000000000)⟩, ⟨(3097/2048),(838333712267471/1000000000000000)⟩, ⟨(1549/1024),(419319692977539/500000000000000)⟩, ⟨(3099/2048),(6554258603023/7812500000000)⟩, ⟨(775/512),(839250857992001/1000000000000000)⟩, ⟨(3101/2048),(839556656399201/1000000000000000)⟩, ⟨(1551/1024),(419931248218761/500000000000000)⟩, ⟨(3103/2048),(210042094533991/250000000000000)⟩, ⟨(97/64),(168094860304711/200000000000000)⟩]
theorem checkDenseClockReplay2352 : (dataDenseClockReplay2352.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2352
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2352) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2352) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2352
