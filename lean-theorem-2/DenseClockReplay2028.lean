import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2028 : List (ℚ × ℚ) := [⟨(691/512),(738686633944211/1000000000000000)⟩, ⟨(1383/1024),(369636646356829/500000000000000)⟩, ⟨(2767/2048),(739566671749649/1000000000000000)⟩, ⟨(173/128),(369930041958131/500000000000000)⟩, ⟨(2769/2048),(92519191154481/125000000000000)⟩, ⟨(1385/1024),(29617880309231/40000000000000)⟩, ⟨(2771/2048),(740740519423429/1000000000000000)⟩, ⟨(693/512),(74103406433621/100000000000000)⟩, ⟨(2773/2048),(46332977655721/62500000000000)⟩, ⟨(1387/1024),(741621253911841/1000000000000000)⟩, ⟨(2775/2048),(370957449309787/500000000000000)⟩, ⟨(347/256),(742208576637203/1000000000000000)⟩]
theorem checkDenseClockReplay2028 : (dataDenseClockReplay2028.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2028
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2028) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2028) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2028
