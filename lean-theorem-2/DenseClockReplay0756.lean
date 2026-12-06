import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0756 : List (ℚ × ℚ) := [⟨(745/1024),(192780159699487/500000000000000)⟩, ⟨(1491/2048),(12057046612539/31250000000000)⟩, ⟨(373/512),(77218135449889/200000000000000)⟩, ⟨(1493/2048),(96588969088629/250000000000000)⟩, ⟨(747/1024),(19331054446371/50000000000000)⟩, ⟨(1495/2048),(96721578744779/250000000000000)⟩, ⟨(187/256),(387151554520571/1000000000000000)⟩, ⟨(1497/2048),(96854201890689/250000000000000)⟩, ⟨(749/1024),(77536414823329/200000000000000)⟩, ⟨(1499/2048),(6061677409269/15625000000000)⟩, ⟨(1501/2048),(48559744369793/125000000000000)⟩, ⟨(1503/2048),(389008609946057/1000000000000000)⟩]
theorem checkDenseClockReplay0756 : (dataDenseClockReplay0756.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0756
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0756) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0756) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0756
