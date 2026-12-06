import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1104 : List (ℚ × ℚ) := [⟨(115/128),(479272259764791/1000000000000000)⟩, ⟨(1841/2048),(59942855075137/125000000000000)⟩, ⟨(921/1024),(119953359753937/250000000000000)⟩, ⟨(1843/2048),(6001050687769/12500000000000)⟩, ⟨(461/512),(480354688631193/1000000000000000)⟩, ⟨(1845/2048),(240312669928777/500000000000000)⟩, ⟨(923/1024),(96179201742679/200000000000000)⟩, ⟨(1847/2048),(120291673802879/250000000000000)⟩, ⟨(231/256),(6017967492059/12500000000000)⟩, ⟨(1849/2048),(24085406059291/50000000000000)⟩, ⟨(925/1024),(481978860687633/1000000000000000)⟩, ⟨(1851/2048),(241124808941491/500000000000000)⟩]
theorem checkDenseClockReplay1104 : (dataDenseClockReplay1104.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1104
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1104) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1104) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1104
