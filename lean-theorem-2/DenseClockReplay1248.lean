import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1248 : List (ℚ × ℚ) := [⟨(31/32),(259211610774267/500000000000000)⟩, ⟨(1985/2048),(518696468313177/1000000000000000)⟩, ⟨(993/1024),(16217804205077/31250000000000)⟩, ⟨(1987/2048),(519243020310127/1000000000000000)⟩, ⟨(497/512),(259758162784953/500000000000000)⟩, ⟨(1989/2048),(519789650355547/1000000000000000)⟩, ⟨(995/1024),(130015748670201/250000000000000)⟩, ⟨(1991/2048),(520336358559437/1000000000000000)⟩, ⟨(249/256),(260304871002607/500000000000000)⟩, ⟨(1993/2048),(520883145031911/1000000000000000)⟩, ⟨(997/1024),(521156567653309/1000000000000000)⟩, ⟨(1995/2048),(260715004941599/500000000000000)⟩]
theorem checkDenseClockReplay1248 : (dataDenseClockReplay1248.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1248
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1248) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1248) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1248
