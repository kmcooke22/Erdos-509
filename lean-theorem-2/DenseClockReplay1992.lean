import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1992 : List (ℚ × ℚ) := [⟨(341/256),(145629843987049/200000000000000)⟩, ⟨(2729/2048),(91055169551387/125000000000000)⟩, ⟨(1365/1024),(91091690647513/125000000000000)⟩, ⟨(2731/2048),(45564107891501/62500000000000)⟩, ⟨(683/512),(45582372480287/62500000000000)⟩, ⟨(2733/2048),(91201278182951/125000000000000)⟩, ⟨(1367/1024),(729902523622857/1000000000000000)⟩, ⟨(2735/2048),(730194854184147/1000000000000000)⟩, ⟨(171/128),(7304872171693/10000000000000)⟩, ⟨(2737/2048),(365389806300079/500000000000000)⟩, ⟨(1369/1024),(365536020249287/500000000000000)⟩, ⟨(2739/2048),(731364500886419/1000000000000000)⟩]
theorem checkDenseClockReplay1992 : (dataDenseClockReplay1992.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1992
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1992) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1992) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1992
