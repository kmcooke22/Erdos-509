import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1356 : List (ℚ × ℚ) := [⟨(523/512),(68506162129673/125000000000000)⟩, ⟨(2093/2048),(548324728987193/1000000000000000)⟩, ⟨(1047/1024),(548600181947549/1000000000000000)⟩, ⟨(2095/2048),(548875655933/1000000000000)⟩, ⟨(131/128),(549151150958103/1000000000000000)⟩, ⟨(2097/2048),(274713333518711/500000000000000)⟩, ⟨(1049/1024),(549702204185527/1000000000000000)⟩, ⟨(2099/2048),(549977762416999/1000000000000000)⟩, ⟨(525/512),(275126670873213/500000000000000)⟩, ⟨(2101/2048),(137632235547101/250000000000000)⟩, ⟨(1051/1024),(110160912751507/200000000000000)⟩, ⟨(2103/2048),(551080206468433/1000000000000000)⟩]
theorem checkDenseClockReplay1356 : (dataDenseClockReplay1356.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1356
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1356) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1356) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1356
