import BoxSoundness
import RectangleReplay
import Mathlib.Tactic

namespace Lemniscate22

structure Bounds where
  cUp : ℚ
  aUp : ℚ
  bUp : ℚ
  uLo : ℚ
  vLo : ℚ
  areaLo : ℚ
deriving DecidableEq, Repr

def bound22 : ℚ := 11/5

def ratClamp (l r x : ℚ) : ℚ := max l (min r x)

def ratArea (w : Bounds) : ℚ :=
  let x := ratClamp (1-w.bUp) w.aUp (w.vLo/(w.uLo+w.vLo))
  bound22^2*(w.uLo*x^2+w.vLo*(1-x)^2)

def areaCheck (w : Bounds) : Prop :=
  0 ≤ w.uLo ∧ 0 ≤ w.vLo ∧ 0 ≤ w.areaLo ∧ w.areaLo ≤ ratArea w

def radiusCheck (base gain : ℚ) (w : Bounds) : Prop :=
  let gap := bound22/w.cUp-base
  0 < w.cUp ∧ 0 ≤ gap ∧ gain*(1-w.areaLo/w.cUp^2) ≤ gap^2

/-- Exact checks for one claimed discard. The analytic center, area and
clock enclosure certificates are deliberately separate data. -/
def arith (base gain : ℚ) (w : Bounds) (kind : Fin 4) : Prop :=
  match kind.val with
  | 0 => 2*w.cUp ≤ bound22
  | 1 => w.aUp < 1-w.bUp
  | 2 => areaCheck w ∧ w.cUp^2 < w.areaLo
  | _ => areaCheck w ∧ radiusCheck base gain w

instance (base gain : ℚ) (w : Bounds) (kind : Fin 4) : Decidable (arith base gain w kind) := by
  unfold arith areaCheck radiusCheck
  split <;> infer_instance

def checkArithmetic (base gain : ℚ) (w : Bounds) (kind : Fin 4) : Bool :=
  decide (arith base gain w kind)

theorem ratArea_cast (w : Bounds) :
    (ratArea w : ℝ) = (bound22 : ℝ)^2 *
        branchCost (w.uLo : ℝ) (w.vLo : ℝ)
          (clamp (1-w.bUp) w.aUp ((w.vLo : ℝ)/((w.uLo : ℝ)+w.vLo))) := by
  simp [ratArea,ratClamp,clamp,branchCost,Rat.cast_max,Rat.cast_min,Rat.cast_div,Rat.cast_pow]

end Lemniscate22
#print axioms Lemniscate22.ratArea_cast
