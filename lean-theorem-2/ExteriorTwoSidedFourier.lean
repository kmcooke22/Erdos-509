import ExteriorFourierPairing

namespace Lemniscate22
open Complex
open scoped ComplexConjugate BigOperators

set_option maxHeartbeats 1500000
/-- Signed area of a contour with positive and negative Fourier modes. -/
theorem exterior_two_sided_fourier_area (p m : ℕ → ℂ) (Q V : ℝ → ℂ) (hV : Continuous V)
    (hps : Summable (fun n => ‖p n‖)) (hms : Summable (fun n => ‖m n‖))
    (hpd : Summable (fun n : ℕ => (n+1:ℕ)*‖p n‖))
    (hmd : Summable (fun n : ℕ => (n+1:ℕ)*‖m n‖))
    {P M : ℝ}
    (hpe : HasSum (fun n : ℕ => (n+1:ℕ)*‖p n‖^2) P)
    (hme : HasSum (fun n : ℕ => (n+1:ℕ)*‖m n‖^2) M)
    (hQ : ∀ θ, ∃ Qpos Qneg : ℂ,
      HasSum (fun n : ℕ => p n*exteriorPhase ((n:ℤ)+1) θ) Qpos ∧
      HasSum (fun n : ℕ => m n*exteriorPhase (-((n:ℤ)+1)) θ) Qneg ∧ Q θ = Qpos+Qneg)
    (hD : ∀ θ, ∃ Vpos Vneg : ℂ,
      HasSum (fun n : ℕ => ((n:ℂ)+1)*I*p n*exteriorPhase ((n:ℤ)+1) θ) Vpos ∧
      HasSum (fun n : ℕ => (-((n:ℂ)+1))*I*m n*exteriorPhase (-((n:ℤ)+1)) θ) Vneg ∧ V θ = Vpos+Vneg) :
    (∫ θ in (0:ℝ)..2*Real.pi, conj (Q θ)*V θ) = (2*(Real.pi:ℂ)*I)*((P-M:ℝ):ℂ) := by
  let f : ℕ ⊕ ℕ → ℤ := Sum.elim (fun n => (n:ℤ)+1) (fun n => -((n:ℤ)+1))
  have hf : Function.Injective f := by
    rintro (n|n) (k|k) h <;> dsimp [f] at h <;> (try congr) <;> omega
  let a : ℕ ⊕ ℕ → ℂ := Sum.elim p m
  let b (j : ℕ ⊕ ℕ) := (f j : ℂ)*I*a j
  have ha : Summable (fun j => ‖a j‖) := (hps.hasSum.sum hms.hasSum).summable
  have hb₁ : Summable (fun n : ℕ => ‖b (Sum.inl n)‖) := by
    have he (n : ℕ) : ‖b (Sum.inl n)‖ = (n+1:ℕ)*‖p n‖ := by
      dsimp [b,f,a]
      have H : ‖(n:ℂ)+1‖ = (n:ℝ)+1 := by
        simpa only [Nat.cast_add,Nat.cast_one] using (Complex.norm_natCast (n+1))
      simp only [Int.cast_add,Int.cast_one,Int.cast_natCast,Int.cast_neg,
        norm_mul,norm_neg,Complex.norm_I,mul_one,Nat.cast_add,Nat.cast_one,H]
    simpa only [he] using hpd
  have hb₂ : Summable (fun n : ℕ => ‖b (Sum.inr n)‖) := by
    have he (n : ℕ) : ‖b (Sum.inr n)‖ = (n+1:ℕ)*‖m n‖ := by
      dsimp [b,f,a]
      have H : ‖(n:ℂ)+1‖ = (n:ℝ)+1 := by
        simpa only [Nat.cast_add,Nat.cast_one] using (Complex.norm_natCast (n+1))
      simp only [Int.cast_add,Int.cast_one,Int.cast_natCast,Int.cast_neg,
        norm_mul,norm_neg,Complex.norm_I,mul_one,Nat.cast_add,Nat.cast_one,H]
    simpa only [he] using hmd
  have hb : Summable (fun j => ‖b j‖) := (hb₁.hasSum.sum hb₂.hasSum).summable
  have hQ' (θ : ℝ) : HasSum (fun j => a j*exteriorPhase (f j) θ) (Q θ) := by
    obtain ⟨Qpos,Qneg,h₁,h₂,he⟩ := hQ θ
    rw [he]
    exact h₁.sum h₂
  have hV' (θ : ℝ) : HasSum (fun j => b j*exteriorPhase (f j) θ) (V θ) := by
    obtain ⟨Vpos,Vneg,h₁,h₂,he⟩ := hD θ
    rw [he]
    apply HasSum.sum
    · simpa [f,b,a,Function.comp_def] using h₁
    · simpa [f,b,a,Function.comp_def] using h₂
  have H := exterior_fourier_pairing f hf a b Q V ha hb hV hQ' hV'
  have hpS := ((Complex.hasSum_ofReal.mpr hpe).mul_left (2*(Real.pi:ℂ)*I))
  have hmS := ((Complex.hasSum_ofReal.mpr hme).mul_left (-(2*(Real.pi:ℂ)*I)))
  have hPos (n : ℕ) : 2*(Real.pi:ℂ)*conj (a (Sum.inl n))*b (Sum.inl n) =
      (2*(Real.pi:ℂ)*I) * (((n+1:ℕ)*‖p n‖^2 : ℝ):ℂ) := by
    have h := (Complex.normSq_eq_conj_mul_self (z := p n)).symm
    rw [Complex.normSq_eq_norm_sq] at h
    dsimp [a,b,f]
    push_cast
    rw [← Complex.ofReal_pow, ← h]
    ring
  have hNeg (n : ℕ) : 2*(Real.pi:ℂ)*conj (a (Sum.inr n))*b (Sum.inr n) =
      (-(2*(Real.pi:ℂ)*I)) * (((n+1:ℕ)*‖m n‖^2 : ℝ):ℂ) := by
    have h := (Complex.normSq_eq_conj_mul_self (z := m n)).symm
    rw [Complex.normSq_eq_norm_sq] at h
    dsimp [a,b,f]
    push_cast
    rw [← Complex.ofReal_pow, ← h]
    ring
  have hA : HasSum (fun j => 2*(Real.pi:ℂ)*conj (a j)*b j)
      ((2*(Real.pi:ℂ)*I)*(P:ℂ) + (-(2*(Real.pi:ℂ)*I))*(M:ℂ)) := by
    apply HasSum.sum
    · simpa only [Function.comp_def,hPos] using hpS
    · simpa only [Function.comp_def,hNeg] using hmS
  rw [H.unique hA,Complex.ofReal_sub]
  ring

end Lemniscate22
#print axioms Lemniscate22.exterior_two_sided_fourier_area
