import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0636 : List (ℚ × ℚ) := [⟨(685/1024),(353834077113297/1000000000000000)⟩, ⟨(1371/2048),(177048857042167/500000000000000)⟩, ⟨(343/512),(354361363217089/1000000000000000)⟩, ⟨(1373/2048),(177312512261013/500000000000000)⟩, ⟨(687/1024),(22180543625601/62500000000000)⟩, ⟨(1375/2048),(355152383690329/1000000000000000)⟩, ⟨(43/64),(355416081574643/1000000000000000)⟩, ⟨(1377/2048),(177839895836519/500000000000000)⟩, ⟨(689/1024),(355943513995997/1000000000000000)⟩, ⟨(1379/2048),(356207248554009/1000000000000000)⟩, ⟨(345/512),(71294199071513/200000000000000)⟩, ⟨(1381/2048),(356734754417161/1000000000000000)⟩]
theorem checkDenseClockReplay0636 : (dataDenseClockReplay0636.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0636
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0636) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0636) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0636
