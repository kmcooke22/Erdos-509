import SinTaylor

namespace Lemniscate22
noncomputable section
open Filter Finset
open scoped Topology

def clockNumerator (x : ℝ) : ℝ := (Real.sin x-x*Real.cos x)/x^3

def vTerm (x : ℝ) (i : ℕ) : ℝ := x^(2*i)/((2*i+1).factorial*(2*i+3))
def vPoly (n : ℕ) (x : ℝ) : ℝ := ∑ i ∈ range n, (-1)^i*vTerm x i

private theorem vTerm_normalize (x : ℝ) (i : ℕ) :
    (-1:ℝ)^(i+1)*x^(2*(i+1)+1)/(2*(i+1)+1).factorial -
      x*((-1:ℝ)^(i+1)*x^(2*(i+1))/(2*(i+1)).factorial) =
      x^3*((-1:ℝ)^i*vTerm x i) := by
  have E : 2*(i+1)+1=2*i+3 := by omega
  have F : 2*(i+1)=2*i+2 := by omega
  have fe : ((2*(i+1)+1).factorial : ℝ) =
       (2*(i:ℝ)+3)*(2*(i:ℝ)+2)*((2*i+1).factorial : ℝ) := by
    rw [show 2*(i+1)+1=(2*i+1)+1+1 by omega,Nat.factorial_succ,Nat.factorial_succ]
    push_cast
    ring
  have ff : ((2*(i+1)).factorial : ℝ) =
       (2*(i:ℝ)+2)*((2*i+1).factorial : ℝ) := by
    rw [show 2*(i+1)=(2*i+1)+1 by omega,Nat.factorial_succ]
    push_cast
    ring
  unfold vTerm
  rw [fe,ff,E,F,pow_succ (-1:ℝ) i,pow_add x (2*i) 3,pow_add x (2*i) 2]
  push_cast
  field_simp
  <;> ring

theorem clock_numerator_series {x : ℝ} (hx : 0<x) :
    HasSum (fun i : ℕ => (-1:ℝ)^i*vTerm x i) (clockNumerator x) := by
  let f (i : ℕ) := (-1:ℝ)^i*x^(2*i+1)/(2*i+1).factorial -
      x*((-1:ℝ)^i*x^(2*i)/(2*i).factorial)
  have h : HasSum f (Real.sin x-x*Real.cos x) :=
    (Real.hasSum_sin x).sub ((Real.hasSum_cos x).mul_left x)
  have h0 : f 0=0 := by simp [f]
  have shifted : HasSum (fun i => f (i+1)) (Real.sin x-x*Real.cos x) := by
    have shifted0 := (hasSum_nat_add_iff' (f:=f) 1).2 h
    simpa only [Finset.sum_range_one,h0,sub_zero] using shifted0
  have e (i : ℕ) : f (i+1) = x^3*((-1:ℝ)^i*vTerm x i) := vTerm_normalize x i
  simp_rw [e] at shifted
  have out := shifted.mul_left (x^3)⁻¹
  have ef : (fun i : ℕ => (x^3)⁻¹*(x^3*((-1:ℝ)^i*vTerm x i))) =
      fun i : ℕ => (-1:ℝ)^i*vTerm x i := by
    funext i
    rw [←mul_assoc,inv_mul_cancel₀ (pow_ne_zero _ hx.ne'),one_mul]
  have hval : (x^3)⁻¹*(Real.sin x-x*Real.cos x)=clockNumerator x := by
    unfold clockNumerator
    rw [div_eq_mul_inv,mul_comm]
  rwa [ef,hval] at out

end
end Lemniscate22
#print axioms Lemniscate22.clock_numerator_series
