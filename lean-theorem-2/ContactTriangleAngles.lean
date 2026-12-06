import ContactChordRotation
import Mathlib.Geometry.Euclidean.Angle.Sphere
import Mathlib.Geometry.Euclidean.Triangle

namespace Lemniscate22
open Set Complex EuclideanGeometry
open scoped ComplexConjugate RealInnerProductSpace BigOperators EuclideanGeometry
noncomputable section

/-- In chord-adapted coordinates the inscribed angle's cosine and sine
are exactly the chord offset and half-length in the unit disk. -/
theorem normalized_chord_angle (b : AffineBasis (Fin 3) ℝ ℂ)
    (hv : ∀ i, ‖b i‖=1) {i j k : Fin 3}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (e : ℂ ≃ₗᵢ[ℝ] ℂ) {d c : ℝ} (hd : 0≤d) (hc : 0<c) (hdc : d^2+c^2=1)
    (hi : (e (b i)).re<d)
    (hj : e (b j) = (⟨d,-c⟩:ℂ)) (hk : e (b k) = (⟨d,c⟩:ℂ)) :
    let a := ∠ (b j) (b i) (b k)
    a ∈ Ioc 0 (Real.pi/2) ∧ Real.sin a=c ∧ Real.cos a=d := by
  let a := ∠ (b j) (b i) (b k)
  let p := e (b i)
  let T : Affine.Triangle ℝ ℂ := ⟨b,b.ind⟩
  have hrad : (1:ℝ) = T.circumradius := by
    apply T.eq_circumradius_of_dist_eq (p := (0:ℂ))
    · change (0:ℂ) ∈ affineSpan ℝ (range b)
      rw [b.tot]
      trivial
    · intro x
      simpa [T, dist_zero_right] using hv x
  have hdist : dist (b j) (b k)=2*c := by
    rw [← e.isometry.dist_eq,hj,hk,dist_eq_norm]
    have H : (⟨d,-c⟩:ℂ)-(⟨d,c⟩:ℂ) = (-(2*c:ℝ):ℂ)*I := by
      apply Complex.ext <;> simp [Complex.sub_re,Complex.sub_im,Complex.mul_re,Complex.mul_im]
      <;> ring
    rw [H,norm_mul,norm_I,mul_one,norm_neg,norm_real,Real.norm_eq_abs,abs_of_pos (by positivity)]
  have HD := T.dist_div_sin_angle_eq_two_mul_circumradius hij.symm hjk hik
  change dist (b j) (b k)/Real.sin a = 2*T.circumradius at HD
  rw [← hrad,hdist,mul_one] at HD
  have hs0 : Real.sin a≠0 := by
    intro H
    rw [H,div_zero] at HD
    norm_num at HD
  have hs : Real.sin a = c := by
    have H := (div_eq_iff hs0).mp HD
    linarith
  have ha0 : 0 < a := by
    refine lt_of_le_of_ne (EuclideanGeometry.angle_nonneg _ _ _) ?_
    intro H
    rw [← H,Real.sin_zero] at hs
    linarith
  have hpN : p.re^2+p.im^2 = 1 := by
    have HH : ‖p‖^2 = 1 := by rw [show ‖p‖ = 1 from (e.norm_map _).trans (hv i)]; norm_num
    rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply] at HH
    simpa [pow_two] using HH
  have hn : 0 ≤ ⟪(⟨d,-c⟩:ℂ)-p,(⟨d,c⟩:ℂ)-p⟫ := by
    have H : ⟪(⟨d,-c⟩:ℂ)-p,(⟨d,c⟩:ℂ)-p⟫ = 2*d*(d-p.re) := by
      rw [Complex.inner]
      simp only [Complex.mul_re,Complex.sub_re,Complex.sub_im,
        Complex.conj_re,Complex.conj_im]
      linear_combination hpN-hdc
    rw [H]
    exact mul_nonneg (by positivity) (sub_nonneg.mpr hi.le)
  have hAngle : a = InnerProductGeometry.angle ((⟨d,-c⟩:ℂ)-p) ((⟨d,c⟩:ℂ)-p) := by
    change InnerProductGeometry.angle (b j-b i) (b k-b i) = _
    rw [← e.toLinearIsometry.angle_map _ _]
    change InnerProductGeometry.angle (e (b j-b i)) (e (b k-b i)) = _
    rw [e.map_sub,e.map_sub,hj,hk]
  have ha1 : a ≤ Real.pi/2 := by
    rw [hAngle,InnerProductGeometry.angle,Real.arccos_le_pi_div_two]
    exact div_nonneg hn (mul_nonneg (norm_nonneg _) (norm_nonneg _))
  have hap : 0 ≤ Real.cos a :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.pi_pos],ha1⟩
  have hcossq : Real.cos a^2 = d^2 := by
    have H := Real.sin_sq_add_cos_sq a
    rw [hs] at H
    linarith
  exact ⟨⟨ha0,ha1⟩,hs, (sq_eq_sq₀ hap hd).mp hcossq⟩

end
end Lemniscate22
#print axioms Lemniscate22.normalized_chord_angle
