import ExpGeometricTail
import Mathlib.Data.Rat.Floor

namespace Lemniscate22
open scoped BigOperators

def grid : ℚ := 10^15

def down (x : ℚ) : ℚ := (⌊x*grid⌋ : ℤ)/grid
def up (x : ℚ) : ℚ := -down (-x)

theorem grid_pos : 0 < grid := by norm_num [grid]
theorem down_le (x : ℚ) : down x ≤ x :=
  (div_le_iff₀ grid_pos).mpr (Int.floor_le (x*grid))
theorem le_up (x : ℚ) : x ≤ up x := by
  unfold up
  linarith only [down_le (-x)]

theorem down_nonneg {x : ℚ} (h : 0 ≤ x) : 0 ≤ down x := by
  unfold down
  have H : (0:ℤ) ≤ ⌊x*grid⌋ := Int.floor_nonneg.mpr (mul_nonneg h grid_pos.le)
  exact div_nonneg (by exact_mod_cast H) grid_pos.le

def expPolyQ (n : ℕ) (x : ℚ) : ℚ := ∑ k ∈ Finset.range n, x^k/k.factorial
def expTailQ (n : ℕ) (x : ℚ) : ℚ := (x^n/n.factorial)/(1-x/(n+1 : ℚ))

def reduced (x : ℚ) : ℚ × ℚ :=
  (down (expPolyQ 19 x), up (expPolyQ 19 x + expTailQ 19 x))

def repeatedSquare : ℕ → (ℚ × ℚ) → ℚ × ℚ
  | 0, b => b
  | n+1, b => repeatedSquare n (down (b.1^2),up (b.2^2))

def halveDecision : ℕ → ℚ → ℕ × ℚ
  | 0, x => (0,x)
  | n+1,x => if x ≤ 1/2 then (0,x) else
      let r := halveDecision n (x/2)
      (r.1+1,r.2)

def positiveExpBounds (fuel : ℕ) (x : ℚ) : ℚ × ℚ :=
  let z := halveDecision fuel x
  repeatedSquare z.1 (reduced z.2)

def expBounds (fuel : ℕ) (x : ℚ) : ℚ × ℚ :=
  if x < 0 then
    let r := positiveExpBounds fuel (-x)
    (down (1/r.2),up (1/r.1))
  else positiveExpBounds fuel x

theorem cast_expPolyQ (n : ℕ) (x : ℚ) :
    (expPolyQ n x : ℝ) = expPoly n (x:ℝ) := by
  simp [expPolyQ,expPoly]

theorem cast_expTailQ (n : ℕ) (x : ℚ) :
    (expTailQ n x : ℝ) =
      ((x:ℝ)^n/(n.factorial:ℝ))/(1-(x:ℝ)/(n+1:ℝ)) := by
  simp [expTailQ]

theorem reduced_sound (x : ℚ) (hx : 0 ≤ x) (h : x ≤ 1/2) :
    (0:ℝ) < (reduced x).1 ∧ (reduced x).1 ≤ Real.exp (x:ℝ) ∧
      Real.exp (x:ℝ) ≤ (reduced x).2 := by
  have hxr : 0 ≤ (x:ℝ) := by exact_mod_cast hx
  have hhr : (x:ℝ) ≤ 1/2 := by
    simpa using (Rat.cast_le.mpr h : (x:ℝ) ≤ ((1/2:ℚ):ℝ))
  have one : 1 ≤ expPolyQ 19 x := by
    have H := expPoly_one_le hxr (by decide : 0<19)
    rw [← cast_expPolyQ] at H
    exact_mod_cast H
  have A : (1:ℤ) ≤ ⌊expPolyQ 19 x * grid⌋ := by
    apply Int.le_floor.mpr
    change (1:ℚ) ≤ expPolyQ 19 x*grid
    have G : (1:ℚ)≤grid := by norm_num [grid]
    nlinarith only [one,G,mul_nonneg (sub_nonneg.mpr one) (sub_nonneg.mpr G)]
  have lowPos : (0:ℚ)<(reduced x).1 := by
    change 0 < (⌊expPolyQ 19 x*grid⌋:ℤ)/grid
    exact div_pos (Int.cast_pos.mpr (by omega)) grid_pos
  have low : ((reduced x).1:ℝ) ≤ (expPolyQ 19 x:ℝ) := by
    exact_mod_cast down_le (expPolyQ 19 x)
  have upper : ((expPolyQ 19 x + expTailQ 19 x:ℚ):ℝ) ≤ ((reduced x).2:ℝ) := by
    exact_mod_cast le_up (expPolyQ 19 x+expTailQ 19 x)
  rw [cast_expPolyQ] at low
  push_cast at upper
  rw [cast_expPolyQ,cast_expTailQ] at upper
  exact ⟨by exact_mod_cast lowPos, low.trans (Real.sum_le_exp_of_nonneg hxr 19),
    (exp_poly_geometric_tail hxr (n:=19) (by linarith)).trans upper⟩

end Lemniscate22
#print axioms Lemniscate22.reduced_sound
