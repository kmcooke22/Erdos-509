import DenseClockCheck
set_option maxRecDepth 40000
set_option maxHeartbeats 40000000
namespace Lemniscate22
def dataDenseClockReplay0528 : List (ℚ × ℚ) := [⟨(629/1024),(324381205015327/1000000000000000)⟩, ⟨(1259/2048),(16232177260293/50000000000000)⟩, ⟨(315/512),(324905896409233/1000000000000000)⟩, ⟨(1261/2048),(81292064658877/250000000000000)⟩, ⟨(631/1024),(10169707246711/31250000000000)⟩, ⟨(1263/2048),(40711627024629/125000000000000)⟩, ⟨(79/128),(325955411552423/1000000000000000)⟩, ⟨(1265/2048),(326217817971/1000000000000)⟩, ⟨(633/1024),(326480235462843/1000000000000000)⟩, ⟨(1267/2048),(163371332019017/500000000000000)⟩, ⟨(317/512),(16350255185333/50000000000000)⟩, ⟨(1269/2048),(32726755447881/100000000000000)⟩]
theorem checkDenseClockReplay0528 : (dataDenseClockReplay0528.all (fun d => decide (clockRoundedTest d.1 d.2))) = true := by
  decide +kernel
theorem soundDenseClockReplay0528
    (d : ℚ × ℚ) (h : d ∈ dataDenseClockReplay0528) : angularClock (d.1:ℝ) ≤ (d.2:ℝ) := by
  have hh := (List.all_eq_true.mp checkDenseClockReplay0528) d h
  exact dense_clock_sound (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundDenseClockReplay0528
