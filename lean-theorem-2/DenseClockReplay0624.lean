import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0624 : List (ℚ × ℚ) := [⟨(679/1024),(14026855130833/40000000000000)⟩, ⟨(1359/2048),(87733717529031/250000000000000)⟩, ⟨(85/128),(351198373997859/1000000000000000)⟩, ⟨(1361/2048),(351461889926449/1000000000000000)⟩, ⟨(681/1024),(351725417912317/1000000000000000)⟩, ⟨(1363/2048),(35198895796589/100000000000000)⟩, ⟨(341/512),(176126255048799/500000000000000)⟩, ⟨(1365/2048),(352516074317877/1000000000000000)⟩, ⟨(683/1024),(88194912659291/250000000000000)⟩, ⟨(1367/2048),(176521619532951/500000000000000)⟩, ⟨(171/256),(44163354951817/125000000000000)⟩, ⟨(1369/2048),(353570452293517/1000000000000000)⟩]
theorem checkDenseClockReplay0624 : (dataDenseClockReplay0624.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0624
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0624) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0624) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0624
