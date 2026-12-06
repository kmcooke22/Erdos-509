import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2016 : List (ℚ × ℚ) := [⟨(43/32),(183792363111631/250000000000000)⟩, ⟨(2753/2048),(73546236999169/100000000000000)⟩, ⟨(1377/1024),(183938830089063/250000000000000)⟩, ⟨(2755/2048),(147209660712467/200000000000000)⟩, ⟨(689/512),(736341319632081/1000000000000000)⟩, ⟨(2757/2048),(5754956004591/7812500000000)⟩, ⟨(1379/1024),(92115931306401/125000000000000)⟩, ⟨(2759/2048),(737220565244953/1000000000000000)⟩, ⟨(345/256),(737513712991087/1000000000000000)⟩, ⟨(2761/2048),(368903446855917/500000000000000)⟩, ⟨(1381/1024),(738100107429431/1000000000000000)⟩, ⟨(2763/2048),(738393354166133/1000000000000000)⟩]
theorem checkDenseClockReplay2016 : (dataDenseClockReplay2016.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2016
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2016) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2016) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2016
