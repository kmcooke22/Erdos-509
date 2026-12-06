import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1548 : List (ℚ × ℚ) := [⟨(571/512),(2405339320099/4000000000000)⟩, ⟨(2285/2048),(150403643119609/250000000000000)⟩, ⟨(1143/1024),(300947169446043/500000000000000)⟩, ⟨(2287/2048),(30108706464097/50000000000000)⟩, ⟨(143/128),(301226971832123/500000000000000)⟩, ⟨(2289/2048),(18835430689227/31250000000000)⟩, ⟨(1145/1024),(603013644471263/1000000000000000)⟩, ⟨(2291/2048),(603293530928521/1000000000000000)⟩, ⟨(573/512),(301786720721663/500000000000000)⟩, ⟨(2293/2048),(75481672003997/125000000000000)⟩, ⟨(1147/1024),(30206666735539/50000000000000)⟩, ⟨(2295/2048),(302206658748027/500000000000000)⟩]
theorem checkDenseClockReplay1548 : (dataDenseClockReplay1548.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1548
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1548) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1548) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1548
