import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1116 : List (ℚ × ℚ) := [⟨(463/512),(482520392784699/1000000000000000)⟩, ⟨(1853/2048),(241395592702809/500000000000000)⟩, ⟨(927/1024),(483061995758583/1000000000000000)⟩, ⟨(1855/2048),(483332823856443/1000000000000000)⟩, ⟨(29/32),(483603669712051/1000000000000000)⟩, ⟨(1857/2048),(48387453333827/100000000000000)⟩, ⟨(929/1024),(484145414747967/1000000000000000)⟩, ⟨(1859/2048),(15138009811063/31250000000000)⟩, ⟨(465/512),(484687230969297/1000000000000000)⟩, ⟨(1861/2048),(484958165806697/1000000000000000)⟩, ⟨(931/1024),(485229118479107/1000000000000000)⟩, ⟨(1863/2048),(485500088999427/1000000000000000)⟩]
theorem checkDenseClockReplay1116 : (dataDenseClockReplay1116.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1116
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1116) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1116) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1116
