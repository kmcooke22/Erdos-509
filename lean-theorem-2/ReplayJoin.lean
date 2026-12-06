import RectangleReplay
namespace Lemniscate22

theorem Replay.check_joinT {D : Type} (ok : Rectangle → D → Bool)
    (l r : Replay D) (b bl br : Rectangle)
    (el : bl=b.leftT) (er : br=b.rightT)
    (hl : l.check ok bl=true) (hr : r.check ok br=true) :
    (Replay.splitT l r).check ok b=true := by
  subst bl
  subst br
  exact Bool.and_eq_true_iff.mpr ⟨hl,hr⟩

theorem Replay.check_joinM {D : Type} (ok : Rectangle → D → Bool)
    (l r : Replay D) (b bl br : Rectangle)
    (el : bl=b.leftM) (er : br=b.rightM)
    (hl : l.check ok bl=true) (hr : r.check ok br=true) :
    (Replay.splitM l r).check ok b=true := by
  subst bl
  subst br
  exact Bool.and_eq_true_iff.mpr ⟨hl,hr⟩
end Lemniscate22
#print axioms Lemniscate22.Replay.check_joinT
#print axioms Lemniscate22.Replay.check_joinM
