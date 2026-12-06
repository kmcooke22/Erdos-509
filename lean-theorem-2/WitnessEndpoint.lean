import LensClockBoundsInterface
import Rectangle22FinalBridge
import ClockSaturation
namespace Lemniscate22

structure EndpointWitness where
  cutoff : ℚ
  lower : ℚ
  sound : ∀ Y, LensClockBounds Y (angularClock (Real.pi/2)) → (lower:ℝ)≤Y cutoff

def EndpointWitness.zero : EndpointWitness :=
  ⟨0,0,fun Y h => by simpa using h.nonneg 0 le_rfl⟩

def EndpointWitness.lens (θ u a : ℚ)
    (h0 : 0<θ) (hπ : θ≤(3141592653589793:ℚ)/2000000000000000)
    (hc : angularClock (θ:ℝ)≤(u:ℝ)) (ha : (a:ℝ)≤lensAreaRatio (θ:ℝ)) : EndpointWitness :=
  ⟨u,a,fun Y h => by
    have hR := (Rat.cast_le (K:=ℝ)).2 hπ
    push_cast at hR
    exact lens_lookup_lower h (by exact_mod_cast h0) (by linarith only [hR,cert_pi_lower]) hc ha⟩

def EndpointWitness.tail (u a : ℚ)
    (h : ∀ Y, LensClockBounds Y (angularClock (Real.pi/2)) →
      (angularClock (Real.pi/2))≤(tailUpperTime:ℝ) → (a:ℝ)≤Y u) : EndpointWitness :=
  ⟨u,a,fun Y hY => h Y hY saturation_clock_le_certificate⟩

def boxWitnessCheck (b : Rectangle) (d : CertLeaf) (w : EndpointWitness × EndpointWitness) : Bool :=
  decide (0≤b.tLo ∧ 0<b.mLo ∧ b.mHi<1 ∧
    w.1.cutoff≤b.tLo/b.mHi ∧ d.1.uLo≤w.1.lower ∧
    w.2.cutoff≤b.tLo/(1-b.mLo) ∧ d.1.vLo≤w.2.lower)

theorem boxWitnessCheck_sound {Y} (hY : LensClockBounds Y (angularClock (Real.pi/2)))
    (b : Rectangle) (d : CertLeaf) (w : EndpointWitness × EndpointWitness)
    (h : boxWitnessCheck b d w=true) : TimeAreaData Y b d := by
  have H : 0≤b.tLo ∧ 0<b.mLo ∧ b.mHi<1 ∧
    w.1.cutoff≤b.tLo/b.mHi ∧ d.1.uLo≤w.1.lower ∧
    w.2.cutoff≤b.tLo/(1-b.mLo) ∧ d.1.vLo≤w.2.lower := of_decide_eq_true h
  obtain ⟨ht,hl,hh,cu,lu,cv,lv⟩ := H
  have U := ((Rat.cast_le (K:=ℝ)).2 lu).trans
    ((w.1.sound _ hY).trans (hY.mono ((Rat.cast_le (K:=ℝ)).2 cu)))
  have V := ((Rat.cast_le (K:=ℝ)).2 lv).trans
    ((w.2.sound _ hY).trans (hY.mono ((Rat.cast_le (K:=ℝ)).2 cv)))
  push_cast at U V
  exact ⟨by exact_mod_cast ht,by exact_mod_cast hl,by exact_mod_cast hh,U,V⟩

def Replay.checkWitness : Replay CertLeaf → Rectangle → Replay (EndpointWitness × EndpointWitness) → Bool
  | .leaf d,b,.leaf w => boxWitnessCheck b d w
  | .splitT l r,b,.splitT wl wr => l.checkWitness b.leftT wl && r.checkWitness b.rightT wr
  | .splitM l r,b,.splitM wl wr => l.checkWitness b.leftM wl && r.checkWitness b.rightM wr
  | _,_,_ => false

theorem Replay.witness_sound {Y} (hY : LensClockBounds Y (angularClock (Real.pi/2)))
    (d : Replay CertLeaf) (b : Rectangle) (w : Replay (EndpointWitness × EndpointWitness))
    (h : d.checkWitness b w=true) : d.AllLeaves (TimeAreaData Y) b := by
  induction d generalizing b w with
  | leaf d =>
    cases w <;> simp [Replay.checkWitness] at h
    exact boxWitnessCheck_sound hY _ _ _ h
  | splitT l r ihl ihr =>
    cases w <;> simp [Replay.checkWitness] at h
    exact ⟨ihl _ _ h.1,ihr _ _ h.2⟩
  | splitM l r ihl ihr =>
    cases w <;> simp [Replay.checkWitness] at h
    exact ⟨ihl _ _ h.1,ihr _ _ h.2⟩

theorem Replay.allLeaves_joinT {D} (P : Rectangle → D → Prop) (l r : Replay D)
    (b bl br : Rectangle) (el : bl=b.leftT) (er : br=b.rightT)
    (hl : l.AllLeaves P bl) (hr : r.AllLeaves P br) :
    (Replay.splitT l r).AllLeaves P b := by subst bl; subst br; exact ⟨hl,hr⟩
theorem Replay.allLeaves_joinM {D} (P : Rectangle → D → Prop) (l r : Replay D)
    (b bl br : Rectangle) (el : bl=b.leftM) (er : br=b.rightM)
    (hl : l.AllLeaves P bl) (hr : r.AllLeaves P br) :
    (Replay.splitM l r).AllLeaves P b := by subst bl; subst br; exact ⟨hl,hr⟩

end Lemniscate22
#print axioms Lemniscate22.Replay.witness_sound
