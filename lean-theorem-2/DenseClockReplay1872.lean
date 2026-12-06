import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1872 : List (ℚ × ℚ) := [⟨(163/128),(693321009268809/1000000000000000)⟩, ⟨(2609/2048),(346804711985911/500000000000000)⟩, ⟨(1305/1024),(693897868467163/1000000000000000)⟩, ⟨(2611/2048),(694186342774819/1000000000000000)⟩, ⟨(653/512),(86809355864349/125000000000000)⟩, ⟨(2613/2048),(6947633809071/10000000000000)⟩, ⟨(1307/1024),(69505194477177/100000000000000)⟩, ⟨(2615/2048),(43458783658053/62500000000000)⟩, ⟨(327/256),(695629162198391/1000000000000000)⟩, ⟨(2617/2048),(695917815800469/1000000000000000)⟩, ⟨(1309/1024),(21756453104849/31250000000000)⟩, ⟨(2619/2048),(348247606441293/500000000000000)⟩]
theorem checkDenseClockReplay1872 : (dataDenseClockReplay1872.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1872
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1872) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1872) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1872
