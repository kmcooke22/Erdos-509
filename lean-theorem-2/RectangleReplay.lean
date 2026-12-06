import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic

namespace Lemniscate22

structure Rectangle where
  tLo : ℚ
  tHi : ℚ
  mLo : ℚ
  mHi : ℚ
deriving DecidableEq, Repr

def Rectangle.Contains (r : Rectangle) (t m : ℝ) : Prop :=
  (r.tLo : ℝ) ≤ t ∧ t ≤ (r.tHi : ℝ) ∧ (r.mLo : ℝ) ≤ m ∧ m ≤ (r.mHi : ℝ)

def Rectangle.midT (b : Rectangle) : ℚ := (b.tLo+b.tHi)/2
def Rectangle.midM (b : Rectangle) : ℚ := (b.mLo+b.mHi)/2
def Rectangle.leftT (b : Rectangle) : Rectangle := { b with tHi := b.midT }
def Rectangle.rightT (b : Rectangle) : Rectangle := { b with tLo := b.midT }
def Rectangle.leftM (b : Rectangle) : Rectangle := { b with mHi := b.midM }
def Rectangle.rightM (b : Rectangle) : Rectangle := { b with mLo := b.midM }

theorem Rectangle.t_split {b : Rectangle} {t m : ℝ} (h : b.Contains t m) :
    b.leftT.Contains t m ∨ b.rightT.Contains t m := by
  rcases le_total t (b.midT : ℝ) with h'|h'
  · exact Or.inl ⟨h.1,h',h.2.2.1,h.2.2.2⟩
  · exact Or.inr ⟨h',h.2.1,h.2.2.1,h.2.2.2⟩

theorem Rectangle.m_split {b : Rectangle} {t m : ℝ} (h : b.Contains t m) :
    b.leftM.Contains t m ∨ b.rightM.Contains t m := by
  rcases le_total m (b.midM : ℝ) with h'|h'
  · exact Or.inl ⟨h.1,h.2.1,h.2.2.1,h'⟩
  · exact Or.inr ⟨h.1,h.2.1,h',h.2.2.2⟩

/-- The producer may be untrusted. The checker rebuilds subrectangles itself. -/
inductive Replay (D : Type) where
  | leaf : D → Replay D
  | splitT : Replay D → Replay D → Replay D
  | splitM : Replay D → Replay D → Replay D
deriving Repr

def Replay.check {D : Type} (ok : Rectangle → D → Bool) :
    Replay D → Rectangle → Bool
  | .leaf d, b => ok b d
  | .splitT l r, b => l.check ok b.leftT && r.check ok b.rightT
  | .splitM l r, b => l.check ok b.leftM && r.check ok b.rightM

theorem Replay.sound {D : Type} (ok : Rectangle → D → Bool) (candidate : ℝ → ℝ → Prop)
    (soundLeaf : ∀ b d, ok b d = true → ∀ t m, b.Contains t m → ¬ candidate t m)
    (w : Replay D) (b : Rectangle) (h : w.check ok b = true) :
    ∀ t m, b.Contains t m → ¬ candidate t m := by
  induction w generalizing b with
  | leaf d => exact soundLeaf b d h
  | splitT l r ihl ihr =>
      have h' := Bool.and_eq_true_iff.mp h
      intro t m H
      exact (Rectangle.t_split H).elim (ihl b.leftT h'.1 t m) (ihr b.rightT h'.2 t m)
  | splitM l r ihl ihr =>
      have h' := Bool.and_eq_true_iff.mp h
      intro t m H
      exact (Rectangle.m_split H).elim (ihl b.leftM h'.1 t m) (ihr b.rightM h'.2 t m)

end Lemniscate22
#print axioms Lemniscate22.Replay.sound
