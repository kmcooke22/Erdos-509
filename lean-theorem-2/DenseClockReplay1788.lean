import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1788 : List (ℚ × ℚ) := [⟨(631/512),(334599258552017/500000000000000)⟩, ⟨(2525/2048),(83685562405189/125000000000000)⟩, ⟨(1263/1024),(669770509539693/1000000000000000)⟩, ⟨(2527/2048),(167514137004367/250000000000000)⟩, ⟨(79/64),(670342614693737/1000000000000000)⟩, ⟨(2529/2048),(134125741917483/200000000000000)⟩, ⟨(1265/1024),(67091483271743/100000000000000)⟩, ⟨(2531/2048),(2097503075321/3125000000000)⟩, ⟨(633/512),(671487163762237/1000000000000000)⟩, ⟨(2533/2048),(134354674342989/200000000000000)⟩, ⟨(1267/1024),(336029803989911/500000000000000)⟩, ⟨(2535/2048),(336172936287929/500000000000000)⟩]
theorem checkDenseClockReplay1788 : (dataDenseClockReplay1788.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1788
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1788) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1788) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1788
