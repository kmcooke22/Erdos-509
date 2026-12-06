import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0804 : List (ℚ × ℚ) := [⟨(385/512),(398835616448979/1000000000000000)⟩, ⟨(1541/2048),(399101474450457/1000000000000000)⟩, ⟨(771/1024),(39936734645089/100000000000000)⟩, ⟨(1543/2048),(199816616230727/500000000000000)⟩, ⟨(193/256),(24993695780833/62500000000000)⟩, ⟨(1545/2048),(390786178279/976562500000)⟩, ⟨(773/1024),(400430974665747/1000000000000000)⟩, ⟨(1547/2048),(400696916828673/1000000000000000)⟩, ⟨(387/512),(400962873057673/1000000000000000)⟩, ⟨(1549/2048),(401228843363949/1000000000000000)⟩, ⟨(775/1024),(401494827758707/1000000000000000)⟩, ⟨(1551/2048),(401760826253159/1000000000000000)⟩]
theorem checkDenseClockReplay0804 : (dataDenseClockReplay0804.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0804
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0804) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0804) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0804
