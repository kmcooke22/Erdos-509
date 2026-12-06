import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2388 : List (ℚ × ℚ) := [⟨(3129/2048),(424068010292017/500000000000000)⟩, ⟨(1565/1024),(424221519078617/500000000000000)⟩, ⟨(3131/2048),(424375049106253/500000000000000)⟩, ⟨(783/512),(424528600389781/500000000000000)⟩, ⟨(3133/2048),(849364345888141/1000000000000000)⟩, ⟨(1567/1024),(424835766784003/500000000000000)⟩, ⟨(3135/2048),(849978763848947/1000000000000000)⟩, ⟨(49/32),(106285754595097/125000000000000)⟩, ⟨(3137/2048),(850593352333333/1000000000000000)⟩, ⟨(1569/1024),(425450355298241/500000000000000)⟩, ⟨(3139/2048),(851208111580111/1000000000000000)⟩, ⟨(785/512),(425757777657067/500000000000000)⟩]
theorem checkDenseClockReplay2388 : (dataDenseClockReplay2388.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2388
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2388) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2388) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2388
