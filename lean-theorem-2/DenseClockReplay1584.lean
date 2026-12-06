import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1584 : List (ℚ × ℚ) := [⟨(145/128),(61142076966133/100000000000000)⟩, ⟨(2321/2048),(611701384974609/1000000000000000)⟩, ⟨(1161/1024),(152995506209667/250000000000000)⟩, ⟨(2323/2048),(306131344635053/500000000000000)⟩, ⟨(581/512),(306271689142763/500000000000000)⟩, ⟨(2325/2048),(122564818380309/200000000000000)⟩, ⟨(1163/1024),(613104830134789/1000000000000000)⟩, ⟨(2327/2048),(306692796500947/500000000000000)⟩, ⟨(291/256),(613666380519507/1000000000000000)⟩, ⟨(2329/2048),(613947192704283/1000000000000000)⟩, ⟨(1165/1024),(61422802957289/100000000000000)⟩, ⟨(2331/2048),(153627222785501/250000000000000)⟩]
theorem checkDenseClockReplay1584 : (dataDenseClockReplay1584.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1584
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1584) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1584) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1584
