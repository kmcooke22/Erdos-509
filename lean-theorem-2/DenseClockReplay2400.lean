import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2400 : List (ℚ × ℚ) := [⟨(3141/2048),(851823041828493/1000000000000000)⟩, ⟨(1571/1024),(852130571153151/1000000000000000)⟩, ⟨(3143/2048),(852438143318099/1000000000000000)⟩, ⟨(393/256),(106593219794169/125000000000000)⟩, ⟨(3145/2048),(106631677036119/125000000000000)⟩, ⟨(1573/1024),(213340279288741/250000000000000)⟩, ⟨(3147/2048),(21341721524537/25000000000000)⟩, ⟨(787/512),(426988323899309/500000000000000)⟩, ⟨(3149/2048),(21357111940913/25000000000000)⟩, ⟨(1575/1024),(213648087631339/250000000000000)⟩, ⟨(197/128),(6841665804613/8000000000000)⟩, ⟨(3155/2048),(856132361791203/1000000000000000)⟩]
theorem checkDenseClockReplay2400 : (dataDenseClockReplay2400.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2400
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2400) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2400) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2400
