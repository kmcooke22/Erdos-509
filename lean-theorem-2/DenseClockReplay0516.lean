import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0516 : List (ℚ × ℚ) := [⟨(623/1024),(321233978072269/1000000000000000)⟩, ⟨(1247/2048),(321496186892377/1000000000000000)⟩, ⟨(39/64),(80439601651209/250000000000000)⟩, ⟨(1249/2048),(322020637219669/1000000000000000)⟩, ⟨(625/1024),(161141439373451/500000000000000)⟩, ⟨(1251/2048),(322545131196563/1000000000000000)⟩, ⟨(313/512),(161403697289343/500000000000000)⟩, ⟨(1253/2048),(40383708612913/125000000000000)⟩, ⟨(627/1024),(323331954180459/1000000000000000)⟩, ⟨(1255/2048),(323594250420191/1000000000000000)⟩, ⟨(157/256),(161928278816273/500000000000000)⟩, ⟨(1257/2048),(162059437913787/500000000000000)⟩]
theorem checkDenseClockReplay0516 : (dataDenseClockReplay0516.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0516
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0516) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0516) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0516
