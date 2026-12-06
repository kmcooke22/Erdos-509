import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2076 : List (ℚ × ℚ) := [⟨(2813/2048),(94137285873129/125000000000000)⟩, ⟨(1407/1024),(753393247590767/1000000000000000)⟩, ⟨(2815/2048),(23552757574863/31250000000000)⟩, ⟨(11/8),(753983271422719/1000000000000000)⟩, ⟨(2817/2048),(754278334695233/1000000000000000)⟩, ⟨(1409/1024),(754573432236331/1000000000000000)⟩, ⟨(2819/2048),(188717141017301/250000000000000)⟩, ⟨(705/512),(755163730217061/1000000000000000)⟩, ⟨(2821/2048),(94432366337891/125000000000000)⟩, ⟨(1411/1024),(755754165550647/1000000000000000)⟩, ⟨(2823/2048),(4725308967393/6250000000000)⟩, ⟨(353/256),(756344738423103/1000000000000000)⟩]
theorem checkDenseClockReplay2076 : (dataDenseClockReplay2076.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2076
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2076) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2076) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2076
