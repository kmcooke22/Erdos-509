import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2412 : List (ℚ × ℚ) := [⟨(789/512),(428220246810301/500000000000000)⟩, ⟨(3157/2048),(856748668712829/1000000000000000)⟩, ⟨(1579/1024),(857056887098259/1000000000000000)⟩, ⟨(3159/2048),(85736514880729/100000000000000)⟩, ⟨(395/256),(214418363467587/250000000000000)⟩, ⟨(3161/2048),(214495450579471/250000000000000)⟩, ⟨(1581/1024),(107286274272547/125000000000000)⟩, ⟨(3163/2048),(429299314744163/500000000000000)⟩, ⟨(791/512),(107363388534033/125000000000000)⟩, ⟨(3165/2048),(171843126112549/200000000000000)⟩, ⟨(1583/1024),(859524196390349/1000000000000000)⟩, ⟨(3167/2048),(171966561157137/200000000000000)⟩]
theorem checkDenseClockReplay2412 : (dataDenseClockReplay2412.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2412
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2412) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2412) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2412
