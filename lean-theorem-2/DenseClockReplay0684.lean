import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0684 : List (ℚ × ℚ) := [⟨(709/1024),(183251275945639/500000000000000)⟩, ⟨(1419/2048),(366766784495977/1000000000000000)⟩, ⟨(355/512),(367031029769083/1000000000000000)⟩, ⟨(1421/2048),(367295287721251/1000000000000000)⟩, ⟨(711/1024),(367559558363137/1000000000000000)⟩, ⟨(1423/2048),(367823841705401/1000000000000000)⟩, ⟨(89/128),(92022034439677/250000000000000)⟩, ⟨(1425/2048),(11511013954179/31250000000000)⟩, ⟨(713/1024),(92154192010283/250000000000000)⟩, ⟨(1427/2048),(368881102291597/1000000000000000)⟩, ⟨(357/512),(184572724647903/500000000000000)⟩, ⟨(1429/2048),(184704904532221/500000000000000)⟩]
theorem checkDenseClockReplay0684 : (dataDenseClockReplay0684.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0684
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0684) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0684) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0684
