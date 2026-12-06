import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1980 : List (ℚ × ℚ) := [⟨(679/512),(724646093197367/1000000000000000)⟩, ⟨(2717/2048),(724937843845781/1000000000000000)⟩, ⟨(1359/1024),(725229626527623/1000000000000000)⟩, ⟨(2719/2048),(725521441264453/1000000000000000)⟩, ⟨(85/64),(362906644038923/500000000000000)⟩, ⟨(2721/2048),(72610516698939/100000000000000)⟩, ⟨(1361/1024),(726397078020691/1000000000000000)⟩, ⟨(2723/2048),(72668902119337/100000000000000)⟩, ⟨(681/512),(726980996529063/1000000000000000)⟩, ⟨(2725/2048),(363636502024711/500000000000000)⟩, ⟨(1363/1024),(363782521888057/500000000000000)⟩, ⟨(2727/2048),(727857115730823/1000000000000000)⟩]
theorem checkDenseClockReplay1980 : (dataDenseClockReplay1980.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1980
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1980) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1980) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1980
