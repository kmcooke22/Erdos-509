import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1200 : List (ℚ × ℚ) := [⟨(121/128),(505330023407149/1000000000000000)⟩, ⟨(1937/2048),(126400587729853/250000000000000)⟩, ⟨(969/1024),(505874697265449/1000000000000000)⟩, ⟨(1939/2048),(253073531229329/500000000000000)⟩, ⟨(485/512),(506419446512443/1000000000000000)⟩, ⟨(1941/2048),(101338369888043/200000000000000)⟩, ⟨(971/1024),(506964271255391/1000000000000000)⟩, ⟨(1943/2048),(101447342394279/200000000000000)⟩, ⟨(243/256),(507509171601659/1000000000000000)⟩, ⟨(1945/2048),(507781650159621/1000000000000000)⟩, ⟨(973/1024),(508054147658727/1000000000000000)⟩, ⟨(1947/2048),(508326664112427/1000000000000000)⟩]
theorem checkDenseClockReplay1200 : (dataDenseClockReplay1200.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1200
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1200) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1200) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1200
