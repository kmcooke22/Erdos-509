import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1284 : List (ℚ × ℚ) := [⟨(505/512),(264136239436329/500000000000000)⟩, ⟨(2021/2048),(528546435787197/1000000000000000)⟩, ⟨(1011/1024),(264410206342647/500000000000000)⟩, ⟨(2023/2048),(529094409580941/1000000000000000)⟩, ⟨(253/256),(529368426488141/1000000000000000)⟩, ⟨(2025/2048),(264821231710451/500000000000000)⟩, ⟨(1013/1024),(529916520393241/1000000000000000)⟩, ⟨(2027/2048),(530190597419181/1000000000000000)⟩, ⟨(507/512),(106092938902551/200000000000000)⟩, ⟨(2029/2048),(66342351461/125000000000)⟩, ⟨(1015/1024),(531012948958963/1000000000000000)⟩, ⟨(2031/2048),(265643553169849/500000000000000)⟩]
theorem checkDenseClockReplay1284 : (dataDenseClockReplay1284.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1284
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1284) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1284) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1284
