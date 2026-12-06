import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0240 : List (ℚ × ℚ) := [⟨(949/2048),(243796806612139/1000000000000000)⟩, ⟨(475/1024),(244056210376111/1000000000000000)⟩, ⟨(951/2048),(244315622188003/1000000000000000)⟩, ⟨(119/256),(244575042056999/1000000000000000)⟩, ⟨(953/2048),(48966893998457/200000000000000)⟩, ⟨(477/1024),(245093906003049/1000000000000000)⟩, ⟨(955/2048),(61338337524621/250000000000000)⟩, ⟨(239/512),(12280640114389/50000000000000)⟩, ⟨(957/2048),(30734032822517/125000000000000)⟩, ⟨(479/1024),(246131730984747/1000000000000000)⟩, ⟨(959/2048),(7699725234713/31250000000000)⟩, ⟨(15/32),(246650692167543/1000000000000000)⟩]
theorem checkDenseClockReplay0240 : (dataDenseClockReplay0240.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0240
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0240) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0240) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0240
