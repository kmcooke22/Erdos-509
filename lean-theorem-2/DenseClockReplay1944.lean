import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1944 : List (ℚ × ℚ) := [⟨(335/256),(357082111752763/500000000000000)⟩, ⟨(2681/2048),(28578193407197/40000000000000)⟩, ⟨(1341/1024),(89343184765221/125000000000000)⟩, ⟨(2683/2048),(71503615235207/100000000000000)⟩, ⟨(671/512),(715326857891859/1000000000000000)⟩, ⟨(2685/2048),(715617594762181/1000000000000000)⟩, ⟨(1343/1024),(143181672596819/200000000000000)⟩, ⟨(2687/2048),(716199162578673/1000000000000000)⟩, ⟨(21/16),(358244996783503/500000000000000)⟩, ⟨(2689/2048),(716780855970197/1000000000000000)⟩, ⟨(1345/1024),(143414349961873/200000000000000)⟩, ⟨(2691/2048),(717362675105643/1000000000000000)⟩]
theorem checkDenseClockReplay1944 : (dataDenseClockReplay1944.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1944
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1944) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1944) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1944
