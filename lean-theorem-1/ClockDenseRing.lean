import ClockIntegrability
namespace Lemniscate22
namespace Dense
open Finset
noncomputable section
def add : List ℚ → List ℚ → List ℚ
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def scale (a : ℚ) : List ℚ → List ℚ := List.map (a*·)

def mul : List ℚ → List ℚ → List ℚ
  | [], _ => []
  | a::as, b => add (scale a b) (0::mul as b)

def pow (a : List ℚ) : ℕ → List ℚ
  | 0 => [1]
  | n+1 => mul (pow a n) a

def mono (a : ℚ) : ℕ → List ℚ
  | 0 => [a]
  | n+1 => 0::mono a n

def sum (f : ℕ → List ℚ) : ℕ → List ℚ
  | 0 => []
  | n+1 => add (sum f n) (f n)

def eval (y : ℝ) : List ℚ → ℝ
  | [] => 0
  | a::as => (a:ℝ)+y*eval y as

@[simp] theorem eval_add (y : ℝ) : ∀ a b, eval y (add a b) = eval y a + eval y b := by
  intro a
  induction a with
  | nil => simp [add,eval]
  | cons a as ih =>
    intro b
    cases b with
    | nil => simp [add,eval]
    | cons b bs => simp only [add,eval,Rat.cast_add,ih]; ring

@[simp] theorem eval_scale (y : ℝ) (a : ℚ) (b : List ℚ) :
    eval y (scale a b) = (a:ℝ)*eval y b := by
  induction b with
  | nil => simp [scale,eval]
  | cons b bs ih => simp only [scale,List.map_cons,eval,Rat.cast_mul] at ih ⊢; rw [ih]; ring

@[simp] theorem eval_mul (y : ℝ) (a b : List ℚ) :
    eval y (mul a b) = eval y a * eval y b := by
  induction a with
  | nil => simp [mul,eval]
  | cons a as ih => simp only [mul,eval_add,eval_scale,eval,Rat.cast_zero,zero_add,ih]; ring

@[simp] theorem eval_pow (y : ℝ) (a : List ℚ) (n : ℕ) :
    eval y (pow a n) = (eval y a)^n := by
  induction n with
  | zero => simp [pow,eval]
  | succ n ih => simp only [pow,eval_mul,ih,pow_succ]

@[simp] theorem eval_mono (y : ℝ) (a : ℚ) (n : ℕ) :
    eval y (mono a n) = (a:ℝ)*y^n := by
  induction n with
  | zero => simp [mono,eval]
  | succ n ih => simp only [mono,eval,Rat.cast_zero,zero_add,ih,pow_succ]; ring

@[simp] theorem eval_sum (y : ℝ) (f : ℕ → List ℚ) (n : ℕ) :
    eval y (sum f n) = ∑ k ∈ range n, eval y (f k) := by
  induction n with
  | zero => simp [sum,eval]
  | succ n ih => simp only [sum,eval_add,ih,sum_range_succ]

def sic (n : ℕ) : List ℚ := sum (fun k => mono ((-1)^k/(2*k+1).factorial) k) n
def num (n : ℕ) : List ℚ := sum (fun k => mono ((-1)^k/((2*k+1).factorial*(2*k+3))) k) n

def clock : List ℚ :=
  mul (num 9) (add (sum (fun k => pow (add [1] (scale (-1) (sic 10))) k) 28)
    [((5/12 : ℚ)^28/(1-5/12))])

theorem eval_is_clock (x : ℝ) : eval (x^2) clock = polynomialClock x := by
  have hs (n : ℕ) : eval (x^2) (sic n) = sincPoly n x := by
    unfold sic sincPoly
    simp only [eval_sum,eval_mono,Rat.cast_div,Rat.cast_pow,Rat.cast_neg,
      Rat.cast_one,Rat.cast_natCast,←pow_mul]
    apply sum_congr rfl
    intro k _
    ring
  have hn (n : ℕ) : eval (x^2) (num n) = vPoly n x := by
    unfold num vPoly vTerm
    simp only [eval_sum,eval_mono,Rat.cast_div,Rat.cast_pow,Rat.cast_neg,
      Rat.cast_one,Rat.cast_natCast,Rat.cast_mul,Rat.cast_add,←pow_mul]
    apply sum_congr rfl
    intro k _
    ring
  simp [clock,eval,hs,hn,polynomialClock,finiteReciprocal,sub_eq_add_neg]
end
end Dense
end Lemniscate22
#print axioms Lemniscate22.Dense.eval_is_clock
