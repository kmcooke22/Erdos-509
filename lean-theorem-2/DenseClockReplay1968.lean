import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1968 : List (ℚ × ℚ) := [⟨(169/128),(721147576197417/1000000000000000)⟩, ⟨(2705/2048),(360719472060341/500000000000000)⟩, ⟨(1353/1024),(180432585954967/250000000000000)⟩, ⟨(2707/2048),(180505443829087/250000000000000)⟩, ⟨(677/512),(722313238631513/1000000000000000)⟩, ⟨(2709/2048),(722604733786769/1000000000000000)⟩, ⟨(1355/1024),(45181016300221/62500000000000)⟩, ⟨(2711/2048),(723187819703251/1000000000000000)⟩, ⟨(339/256),(180869852626841/250000000000000)⟩, ⟨(2713/2048),(723771033237343/1000000000000000)⟩, ⟨(1357/1024),(724062687914669/1000000000000000)⟩, ⟨(2715/2048),(724354374560839/1000000000000000)⟩]
theorem checkDenseClockReplay1968 : (dataDenseClockReplay1968.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1968
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1968) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1968) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1968
