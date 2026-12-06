import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1260 : List (ℚ × ℚ) := [⟨(499/512),(4173627773883/8000000000000)⟩, ⟨(1997/2048),(130494238305911/250000000000000)⟩, ⟨(999/1024),(65281306795227/125000000000000)⟩, ⟨(1999/2048),(52252397516371/100000000000000)⟩, ⟨(125/128),(10455950312863/20000000000000)⟩, ⟨(2001/2048),(523071075813969/1000000000000000)⟩, ⟨(1001/1024),(523344655690009/1000000000000000)⟩, ⟨(2003/2048),(130904563821279/250000000000000)⟩, ⟨(501/512),(104778374922629/200000000000000)⟩, ⟨(2005/2048),(262082756843979/500000000000000)⟩, ⟨(1003/1024),(524439172523423/1000000000000000)⟩, ⟨(2007/2048),(524712851133419/1000000000000000)⟩]
theorem checkDenseClockReplay1260 : (dataDenseClockReplay1260.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1260
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1260) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1260) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1260
