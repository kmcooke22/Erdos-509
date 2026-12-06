import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1692 : List (ℚ × ℚ) := [⟨(607/512),(80234065159331/125000000000000)⟩, ⟨(2429/2048),(32107794303961/50000000000000)⟩, ⟨(1215/1024),(3212196386437/5000000000000)⟩, ⟨(2431/2048),(642722694916937/1000000000000000)⟩, ⟨(19/16),(160751534746397/250000000000000)⟩, ⟨(2433/2048),(321644804755563/500000000000000)⟩, ⟨(1217/1024),(643573106511333/1000000000000000)⟩, ⟨(2435/2048),(321928315002001/500000000000000)⟩, ⟨(609/512),(322070090003469/500000000000000)⟩, ⟨(2437/2048),(322211878268979/500000000000000)⟩, ⟨(1219/1024),(80588419951861/125000000000000)⟩, ⟨(2439/2048),(40311936828473/62500000000000)⟩]
theorem checkDenseClockReplay1692 : (dataDenseClockReplay1692.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1692
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1692) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1692) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1692
