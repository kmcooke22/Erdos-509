import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1080 : List (ℚ × ℚ) := [⟨(227/256),(236391780046343/500000000000000)⟩, ⟨(1817/2048),(59131715358117/125000000000000)⟩, ⟨(909/1024),(473323902910793/1000000000000000)⟩, ⟨(1819/2048),(94718820048577/200000000000000)⟩, ⟨(455/512),(118466078718461/250000000000000)⟩, ⟨(1821/2048),(59266818352039/125000000000000)⟩, ⟨(911/1024),(474404796082933/1000000000000000)⟩, ⟨(1823/2048),(474675062686359/1000000000000000)⟩, ⟨(57/64),(474945346639249/1000000000000000)⟩, ⟨(1825/2048),(95043129590853/200000000000000)⟩, ⟨(913/1024),(237742983322039/500000000000000)⟩, ⟨(1827/2048),(118939075680341/250000000000000)⟩]
theorem checkDenseClockReplay1080 : (dataDenseClockReplay1080.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1080
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1080) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1080) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1080
