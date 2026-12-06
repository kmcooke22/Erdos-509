import ClockDenseRing
namespace Lemniscate22
namespace Dense
noncomputable section

def prim (k : ℕ) : List ℚ → List ℚ
  | [] => []
  | a::as => (a/((2*k+1:ℕ):ℚ))::prim (k+1) as

def horner (y : ℚ) : List ℚ → ℚ
  | [] => 0
  | a::as => a+y*horner y as

@[simp] theorem cast_horner (y : ℚ) (a : List ℚ) :
    (horner y a : ℝ) = eval (y:ℝ) a := by
  induction a with
  | nil => simp [horner,eval]
  | cons a as ih => simp [horner,eval,ih]

theorem continuous_eval (a : List ℚ) : Continuous (fun y => eval y a) := by
  induction a with
  | nil => exact continuous_const
  | cons a as ih =>
    simp only [eval]
    fun_prop

theorem integral_eval (a : List ℚ) (x : ℝ) (k : ℕ) :
    (∫ u in 0..x, u^(2*k)*eval (u^2) a) = x^(2*k+1)*eval (x^2) (prim k a) := by
  induction a generalizing k with
  | nil => simp [eval,prim]
  | cons a as ih =>
    have e (u : ℝ) : u^(2*k)*eval (u^2) (a::as) =
      (a:ℝ)*u^(2*k) + u^(2*(k+1))*eval (u^2) as := by
      simp only [eval,show 2*(k+1)=2*k+2 by omega,pow_add]
      ring
    simp_rw [e]
    have I : Continuous (fun u : ℝ => (a:ℝ)*u^(2*k)) := by fun_prop
    have J : Continuous (fun u : ℝ => u^(2*(k+1))*eval (u^2) as) := by
      have A := continuous_eval as
      fun_prop
    rw [intervalIntegral.integral_add (I.intervalIntegrable _ _) (J.intervalIntegrable _ _)]
    rw [ih,intervalIntegral.integral_const_mul,integral_pow]
    simp only [prim,eval,Rat.cast_div,Rat.cast_natCast,zero_pow (by omega : 2*k+1≠0),sub_zero,
      show 2*(k+1)+1=2*k+1+2 by omega,pow_add]
    push_cast
    ring

def primitive (x : ℚ) : ℚ := x * horner (x^2) (prim 0 clock)

theorem cast_primitive (x : ℚ) :
    (primitive x : ℝ) = ∫ u in 0..(x:ℝ), polynomialClock u := by
  have H := integral_eval clock (x:ℝ) 0
  simp only [Nat.mul_zero,pow_zero,zero_add,pow_one,one_mul,eval_is_clock] at H
  simpa [primitive] using H.symm

end
end Dense
end Lemniscate22
#print axioms Lemniscate22.Dense.cast_primitive
