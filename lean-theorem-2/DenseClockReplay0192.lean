import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0192 : List (ℚ × ℚ) := [⟨(891/2048),(228764845228901/1000000000000000)⟩, ⟨(223/512),(22902379784823/100000000000000)⟩, ⟨(893/2048),(57320689496683/250000000000000)⟩, ⟨(447/1024),(114770862826731/500000000000000)⟩, ⟨(895/2048),(1795317975449/7812500000000)⟩, ⟨(7/16),(230059683607821/1000000000000000)⟩, ⟨(897/2048),(7197458559799/31250000000000)⟩, ⟨(225/512),(11554784512691/50000000000000)⟩, ⟨(901/2048),(46270942174359/200000000000000)⟩, ⟨(451/1024),(3618964673289/15625000000000)⟩, ⟨(905/2048),(232390869441697/1000000000000000)⟩, ⟨(453/1024),(58162482038513/250000000000000)⟩]
theorem checkDenseClockReplay0192 : (dataDenseClockReplay0192.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0192
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0192) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0192) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0192
