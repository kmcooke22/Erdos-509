import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1716 : List (ℚ × ℚ) := [⟨(613/512),(648680600023159/1000000000000000)⟩, ⟨(2453/2048),(64896460343583/100000000000000)⟩, ⟨(1227/1024),(81156079210151/125000000000000)⟩, ⟨(2455/2048),(324766345388659/500000000000000)⟩, ⟨(307/256),(649816774742193/1000000000000000)⟩, ⟨(2457/2048),(325050442796939/500000000000000)⟩, ⟨(1229/1024),(20324531979701/31250000000000)⟩, ⟨(2459/2048),(162667297007481/250000000000000)⟩, ⟨(615/512),(325476689825217/500000000000000)⟩, ⟨(2461/2048),(325618799115027/500000000000000)⟩, ⟨(1231/1024),(651521843786889/1000000000000000)⟩, ⟨(2463/2048),(130361223267811/200000000000000)⟩]
theorem checkDenseClockReplay1716 : (dataDenseClockReplay1716.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1716
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1716) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1716) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1716
