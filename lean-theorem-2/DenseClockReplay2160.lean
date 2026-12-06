import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2160 : List (ℚ × ℚ) := [⟨(2899/2048),(31143692087261/40000000000000)⟩, ⟨(725/512),(155778058057993/200000000000000)⟩, ⟨(2901/2048),(77918831465249/100000000000000)⟩, ⟨(1451/1024),(155897275058759/200000000000000)⟩, ⟨(2903/2048),(1523016547341/1953125000000)⟩, ⟨(363/256),(390041302755807/500000000000000)⟩, ⟨(2905/2048),(195095193784403/250000000000000)⟩, ⟨(1453/1024),(195169745285339/250000000000000)⟩, ⟨(2907/2048),(780977223547637/1000000000000000)⟩, ⟨(727/512),(390637751190631/500000000000000)⟩, ⟨(2909/2048),(781573817667059/1000000000000000)⟩, ⟨(1455/1024),(6254977355439/8000000000000)⟩]
theorem checkDenseClockReplay2160 : (dataDenseClockReplay2160.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2160
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2160) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2160) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2160
