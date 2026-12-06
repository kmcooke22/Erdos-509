import EndpointExpCheck
import ReplayConstants
import LocalReplaySound

namespace Lemniscate22

theorem Replay.checked_to_AllLeaves {D : Type} (ok : Rectangle → D → Bool)
    (P : Rectangle → D → Prop) (leaf : ∀ b d, ok b d = true → P b d)
    (w : Replay D) (b : Rectangle) (h : w.check ok b = true) : w.AllLeaves P b := by
  induction w generalizing b with
  | leaf d => exact leaf b d h
  | splitT l r ihl ihr =>
    obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp h
    exact ⟨ihl _ h1,ihr _ h2⟩
  | splitM l r ihl ihr =>
    obtain ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp h
    exact ⟨ihl _ h1,ihr _ h2⟩

def expOk (b : Rectangle) (d : CertLeaf) : Bool := decide (expBox b d.1)

def ExpData (b : Rectangle) (d : CertLeaf) : Prop :=
    Real.exp (b.tHi : ℝ) ≤ d.1.cUp ∧
    widthA (b.tLo : ℝ) (b.mHi : ℝ) ≤ d.1.aUp ∧
    widthB (b.tLo : ℝ) (b.mLo : ℝ) ≤ d.1.bUp

theorem expOk_sound (b : Rectangle) (d : CertLeaf) (h : expOk b d = true) :
    ExpData b d := expBox_sound (of_decide_eq_true h)

end Lemniscate22
#print axioms Lemniscate22.Replay.checked_to_AllLeaves
#print axioms Lemniscate22.expOk_sound
