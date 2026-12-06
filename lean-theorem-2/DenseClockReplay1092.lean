import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1092 : List (ℚ × ℚ) := [⟨(457/512),(95205331239761/200000000000000)⟩, ⟨(1829/2048),(7442141048267/15625000000000)⟩, ⟨(915/1024),(47656741540491/100000000000000)⟩, ⟨(1831/2048),(59604727644871/125000000000000)⟩, ⟨(229/256),(119277061090993/250000000000000)⟩, ⟨(1833/2048),(59672335629079/125000000000000)⟩, ⟨(917/1024),(477649143177667/1000000000000000)⟩, ⟨(1835/2048),(119479904702951/250000000000000)⟩, ⟨(459/512),(478190111947771/1000000000000000)⟩, ⟨(1837/2048),(478460622598307/1000000000000000)⟩, ⟨(919/1024),(95746230155231/200000000000000)⟩, ⟨(1839/2048),(95800339298813/200000000000000)⟩]
theorem checkDenseClockReplay1092 : (dataDenseClockReplay1092.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1092
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1092) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1092) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1092
