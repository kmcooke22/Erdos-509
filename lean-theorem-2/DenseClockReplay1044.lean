import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1044 : List (ℚ × ℚ) := [⟨(445/512),(92613819696107/200000000000000)⟩, ⟨(1781/2048),(463338647762451/1000000000000000)⟩, ⟨(891/1024),(463608213867351/1000000000000000)⟩, ⟨(1783/2048),(9277555936153/20000000000000)⟩, ⟨(223/256),(58018424574471/125000000000000)⟩, ⟨(1785/2048),(464417013244131/1000000000000000)⟩, ⟨(893/1024),(464686646765171/1000000000000000)⟩, ⟨(1787/2048),(18598251886853/40000000000000)⟩, ⟨(447/512),(116306491118759/250000000000000)⟩, ⟨(1789/2048),(93099129737751/200000000000000)⟩, ⟨(895/1024),(93153069964987/200000000000000)⟩, ⟨(1791/2048),(466035067896039/1000000000000000)⟩]
theorem checkDenseClockReplay1044 : (dataDenseClockReplay1044.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1044
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1044) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1044) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1044
