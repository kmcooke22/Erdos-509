import TailReplaySound
set_option maxRecDepth 16000
set_option maxHeartbeats 12000000
namespace Lemniscate22
def dataTailReplay3520 : List (ℚ × ℚ) := [⟨(388/65),(26577710514648209237/1000000000000000)⟩, ⟨(12477/2080),(7045804962715795691/250000000000000)⟩, ⟨(6269/1040),(29885714976251279121/1000000000000000)⟩, ⟨(12599/2080),(3961381827413786153/125000000000000)⟩, ⟨(633/104),(8401362855817360941/250000000000000)⟩, ⟨(12721/2080),(35635493325413764047/1000000000000000)⟩, ⟨(6391/1040),(755763324557664533/20000000000000)⟩, ⟨(12843/2080),(20035439018994001973/500000000000000)⟩, ⟨(1613/260),(5311435520091643067/125000000000000)⟩]
theorem checkTailReplay3520 : (dataTailReplay3520.all (fun d => decide (tailOk d.1 d.2))) = true := by
  decide +kernel
theorem soundTailReplay3520 {Y T} (hY : LensClockBounds Y T) (hT : T≤(tailUpperTime:ℝ))
    (d : ℚ × ℚ) (h : d ∈ dataTailReplay3520) : (d.2:ℝ) ≤ Y d.1 := by
  have hh := (List.all_eq_true.mp checkTailReplay3520) d h
  exact tailOk_sound hY hT (of_decide_eq_true hh)
end Lemniscate22
#print axioms Lemniscate22.soundTailReplay3520
