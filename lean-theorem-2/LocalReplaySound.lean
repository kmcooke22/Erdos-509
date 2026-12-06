import RectangleReplay

namespace Lemniscate22

/-- Certification is needed only for the actual leaves, not for arbitrary
metadata values that happen to pass the rational test. -/
def Replay.AllLeaves {D : Type} (P : Rectangle → D → Prop) :
    Replay D → Rectangle → Prop
  | .leaf d, b => P b d
  | .splitT l r, b => l.AllLeaves P b.leftT ∧ r.AllLeaves P b.rightT
  | .splitM l r, b => l.AllLeaves P b.leftM ∧ r.AllLeaves P b.rightM

theorem Replay.sound_local {D : Type} (ok : Rectangle → D → Bool)
    (P : Rectangle → D → Prop) (candidate : ℝ → ℝ → Prop)
    (soundLeaf : ∀ b d, P b d → ok b d = true → ∀ t m, b.Contains t m → ¬ candidate t m)
    (w : Replay D) (b : Rectangle) (cert : w.AllLeaves P b) (h : w.check ok b = true) :
    ∀ t m, b.Contains t m → ¬ candidate t m := by
  induction w generalizing b with
  | leaf d => exact soundLeaf b d cert h
  | splitT l r ihl ihr =>
      have h' := Bool.and_eq_true_iff.mp h
      intro t m H
      exact (Rectangle.t_split H).elim (ihl b.leftT cert.1 h'.1 t m)
        (ihr b.rightT cert.2 h'.2 t m)
  | splitM l r ihl ihr =>
      have h' := Bool.and_eq_true_iff.mp h
      intro t m H
      exact (Rectangle.m_split H).elim (ihl b.leftM cert.1 h'.1 t m)
        (ihr b.rightM cert.2 h'.2 t m)

end Lemniscate22
#print axioms Lemniscate22.Replay.sound_local
