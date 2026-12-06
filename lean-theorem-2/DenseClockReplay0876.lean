import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0876 : List (ℚ × ℚ) := [⟨(403/512),(10450346127827/25000000000000)⟩, ⟨(1613/2048),(209140369939589/500000000000000)⟩, ⟨(807/1024),(418547649460761/1000000000000000)⟩, ⟨(1615/2048),(83762914773869/200000000000000)⟩, ⟨(101/128),(8381630262329/20000000000000)⟩, ⟨(1617/2048),(209674233606801/500000000000000)⟩, ⟨(809/1024),(419615436172331/1000000000000000)⟩, ⟨(1619/2048),(419882420004171/1000000000000000)⟩, ⟨(405/512),(420149418720663/1000000000000000)⟩, ⟨(1621/2048),(420416432333351/1000000000000000)⟩, ⟨(811/1024),(210341730426893/500000000000000)⟩, ⟨(1623/2048),(420950504293523/1000000000000000)⟩]
theorem checkDenseClockReplay0876 : (dataDenseClockReplay0876.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0876
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0876) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0876) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0876
