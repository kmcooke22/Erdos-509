import ExpCertificate22Grouped
import ReplayConstantBounds
import LensClockBoundsInterface
namespace Lemniscate22
noncomputable section

theorem Replay.AllLeaves.combine {D : Type} {P Q R : Rectangle → D → Prop}
    (leaf : ∀ b d, P b d → Q b d → R b d)
    (tree : Replay D) (b : Rectangle) (p : tree.AllLeaves P b) (q : tree.AllLeaves Q b) :
    tree.AllLeaves R b := by
  induction tree generalizing b with
  | leaf d => exact leaf b d p q
  | splitT l r ihl ihr => exact ⟨ihl _ p.1 q.1,ihr _ p.2 q.2⟩
  | splitM l r ihl ihr => exact ⟨ihl _ p.1 q.1,ihr _ p.2 q.2⟩

def TimeAreaData (Y : ℝ → ℝ) (b : Rectangle) (w : CertLeaf) : Prop :=
    0 ≤ (b.tLo : ℝ) ∧ 0 < (b.mLo : ℝ) ∧ (b.mHi : ℝ) < 1 ∧
    (w.1.uLo:ℝ) ≤ Y ((b.tLo : ℝ)/(b.mHi : ℝ)) ∧
    (w.1.vLo:ℝ) ≤ Y ((b.tLo : ℝ)/(1-(b.mLo : ℝ)))

theorem rectangle22_of_time_area (Y : ℝ → ℝ) (hm : Monotone Y)
    (cover : certificate22.AllLeaves (TimeAreaData Y) rectangle22) :
    ∀ t m, rectangle22.Contains t m →
      ¬ CandidateAt (Real.exp t) (widthA t m) (widthB t m) (Y (t/m)) (Y (t/(1-m)))
        (2-Real.sqrt (3/4)) (Real.log 7/2) := by
  apply rectangle22_from_enclosures Y hm
  apply Replay.AllLeaves.combine (fun b d => ?_) certificate22 rectangle22
    (p := certificate22_exp_enclosures) (q := cover)
  rintro ⟨c,a,b'⟩ ⟨ht,hl,hh,u,v⟩
  exact ⟨ht,hl,hh,c,a,b',u,v,baseUp_valid,gainUp_valid⟩

end
end Lemniscate22
#print axioms Lemniscate22.rectangle22_of_time_area
