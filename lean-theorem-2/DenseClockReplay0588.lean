import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0588 : List (ℚ × ℚ) := [⟨(1319/2048),(340404474070513/1000000000000000)⟩, ⟨(165/256),(340667504582271/1000000000000000)⟩, ⟨(1321/2048),(340930546727003/1000000000000000)⟩, ⟨(661/1024),(42649200064373/125000000000000)⟩, ⟨(1323/2048),(341456665956493/1000000000000000)⟩, ⟨(331/512),(170859871530907/500000000000000)⟩, ⟨(1325/2048),(341982831841233/1000000000000000)⟩, ⟨(663/1024),(4278074153813/12500000000000)⟩, ⟨(1327/2048),(342509044463529/1000000000000000)⟩, ⟨(83/128),(342772168326997/1000000000000000)⟩, ⟨(1329/2048),(21439706494109/62500000000000)⟩, ⟨(665/1024),(343298451210077/1000000000000000)⟩]
theorem checkDenseClockReplay0588 : (dataDenseClockReplay0588.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0588
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0588) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0588) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0588
