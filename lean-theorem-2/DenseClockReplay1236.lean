import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1236 : List (ℚ × ℚ) := [⟨(493/512),(16098305474573/31250000000000)⟩, ⟨(1973/2048),(103083757840751/200000000000000)⟩, ⟨(987/1024),(515691822541589/1000000000000000)⟩, ⟨(1975/2048),(128991218803371/250000000000000)⟩, ⟨(247/256),(103247589446619/200000000000000)⟩, ⟨(1977/2048),(258255519307041/500000000000000)⟩, ⟨(989/1024),(516784149370113/1000000000000000)⟩, ⟨(1979/2048),(32316079969679/62500000000000)⟩, ⟨(495/512),(4041643977047/7812500000000)⟩, ⟨(1981/2048),(517603598025259/1000000000000000)⟩, ⟨(991/1024),(51787678641829/100000000000000)⟩, ⟨(1983/2048),(518149994254811/1000000000000000)⟩]
theorem checkDenseClockReplay1236 : (dataDenseClockReplay1236.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1236
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1236) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1236) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1236
