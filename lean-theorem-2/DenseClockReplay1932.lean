import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay1932 : List (ℚ × ℚ) := [⟨(667/512),(142135862928849/200000000000000)⟩, ⟨(2669/2048),(177742388185769/250000000000000)⟩, ⟨(1335/1024),(711259821858327/1000000000000000)⟩, ⟨(2671/2048),(177887530502709/250000000000000)⟩, ⟨(167/128),(142368090644291/200000000000000)⟩, ⟨(2673/2048),(712130815511051/1000000000000000)⟩, ⟨(1337/1024),(712421208900507/1000000000000000)⟩, ⟨(2675/2048),(712711633410719/1000000000000000)⟩, ⟨(669/512),(356501044531299/500000000000000)⟩, ⟨(2677/2048),(713292575877071/1000000000000000)⟩, ⟨(1339/1024),(713583093875077/1000000000000000)⟩, ⟨(2679/2048),(178468410769393/250000000000000)⟩]
theorem checkDenseClockReplay1932 : (dataDenseClockReplay1932.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay1932
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay1932) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay1932) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay1932
