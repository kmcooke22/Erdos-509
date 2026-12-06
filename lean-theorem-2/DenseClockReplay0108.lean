import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0108 : List (ℚ × ℚ) := [⟨(49/128),(100549236231371/500000000000000)⟩, ⟨(393/1024),(50403719723417/250000000000000)⟩, ⟨(787/2048),(100936545980861/500000000000000)⟩, ⟨(789/2048),(50597384461801/250000000000000)⟩, ⟨(395/1024),(101323885341157/500000000000000)⟩, ⟨(791/2048),(202906010124127/1000000000000000)⟩, ⟨(99/256),(20316425618149/100000000000000)⟩, ⟨(795/2048),(637309481673/3125000000000)⟩, ⟨(199/512),(25524663342927/125000000000000)⟩, ⟨(797/2048),(204455586011279/1000000000000000)⟩, ⟨(399/1024),(40942774389561/200000000000000)⟩, ⟨(25/64),(102615231931143/500000000000000)⟩]
theorem checkDenseClockReplay0108 : (dataDenseClockReplay0108.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0108
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0108) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0108) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0108
