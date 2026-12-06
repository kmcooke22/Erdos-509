import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1368 : List (ℚ × ℚ) := [⟨(263/256),(551355870335717/1000000000000000)⟩, ⟨(2105/2048),(275815777687007/500000000000000)⟩, ⟨(1053/1024),(275953630798981/500000000000000)⟩, ⟨(2107/2048),(138045747255551/250000000000000)⟩, ⟨(527/512),(552458737661393/1000000000000000)⟩, ⟨(2109/2048),(138183626882547/250000000000000)⟩, ⟨(1055/1024),(276505149321629/500000000000000)⟩, ⟨(2111/2048),(553286111015279/1000000000000000)⟩, ⟨(33/32),(69195243082617/125000000000000)⟩, ⟨(2113/2048),(276918899797461/500000000000000)⟩, ⟨(1057/1024),(277056837915969/500000000000000)⟩, ⟨(2115/2048),(138597393346673/250000000000000)⟩]
theorem checkDenseClockReplay1368 : (dataDenseClockReplay1368.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1368
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1368) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1368) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1368
