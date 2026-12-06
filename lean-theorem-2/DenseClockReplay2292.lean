import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay2292 : List (ℚ × ℚ) := [⟨(3033/2048),(818855702645719/1000000000000000)⟩, ⟨(1517/1024),(409579388297711/500000000000000)⟩, ⟨(3035/2048),(81946189028661/100000000000000)⟩, ⟨(759/512),(819765043746733/1000000000000000)⟩, ⟨(3037/2048),(820068237003263/1000000000000000)⟩, ⟨(1519/1024),(410185735041847/500000000000000)⟩, ⟨(3039/2048),(410337371507771/500000000000000)⟩, ⟨(95/64),(820978055826347/1000000000000000)⟩, ⟨(3041/2048),(821281408543669/1000000000000000)⟩, ⟨(1521/1024),(821584801195091/1000000000000000)⟩, ⟨(3043/2048),(821888233808221/1000000000000000)⟩, ⟨(761/512),(164438341282137/200000000000000)⟩]
theorem checkDenseClockReplay2292 : (dataDenseClockReplay2292.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay2292
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay2292) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay2292) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay2292
