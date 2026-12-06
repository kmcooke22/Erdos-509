import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2232 : List (ℚ × ℚ) := [⟨(743/512),(200110566683129/250000000000000)⟩, ⟨(2973/2048),(400371483745907/500000000000000)⟩, ⟨(1487/1024),(160208741271843/200000000000000)⟩, ⟨(2975/2048),(801344483360859/1000000000000000)⟩, ⟨(93/64),(801645298522909/1000000000000000)⟩, ⟨(2977/2048),(801946151871547/1000000000000000)⟩, ⟨(1489/1024),(802247043432977/1000000000000000)⟩, ⟨(2979/2048),(401273986616711/500000000000000)⟩, ⟨(745/512),(802848941299127/1000000000000000)⟩, ⟨(2981/2048),(803149947656359/1000000000000000)⟩, ⟨(1491/1024),(200862748082851/250000000000000)⟩, ⟨(2983/2048),(803752075350569/1000000000000000)⟩]
theorem checkDenseClockReplay2232 : (dataDenseClockReplay2232.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2232
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2232) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2232) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2232
