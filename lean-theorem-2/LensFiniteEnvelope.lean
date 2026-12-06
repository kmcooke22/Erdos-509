import LensIsoperimetricEnvelope
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

namespace Lemniscate22
open Set Finset
open scoped BigOperators
noncomputable section

/-- Finite lens envelope, after dividing all lengths by the target radius.
This is the Jensen and scaling part of the manuscript's Lemma 7. -/
theorem normalized_finite_lens_perimeter {ι : Type*} (I : Finset ι)
    (r q A : ι→ℝ) {L : ℝ} (hr : ∀ i ∈ I,0≤r i)
    (hS : 1≤∑ i ∈ I,r i) (hq : ∀ i ∈ I,q i ∈ Icc 4 (2*Real.pi))
    (hA : ∀ i∈I,A i≤(r i)^2*lensAreaEnvelope (q i))
    (hL : (∑ i ∈ I,r i*q i)≤L)
    (hy : (∑ i ∈ I,A i) ∈ Icc 0 Real.pi) :
    actualLensPerimeterProfile (∑ i ∈ I,A i) ≤ L := by
  classical
  by_cases h2 : 2*Real.pi≤L
  · exact (actualLensPerimeterProfile_le_saturation _).trans h2
  have lh : L<2*Real.pi := lt_of_not_ge h2
  let S := ∑ i ∈ I,r i
  let P := ∑ i ∈ I,r i*q i
  have s0 : 0<S := zero_lt_one.trans_le hS
  have E : 4*S≤P := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i hi => by
      rw [mul_comm (4:ℝ)]
      exact mul_le_mul_of_nonneg_left (hq i hi).1 (hr i hi))
  have B : P≤ (2*Real.pi)*S := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i hi => by
      rw [mul_comm (2*Real.pi)]
      exact mul_le_mul_of_nonneg_left (hq i hi).2 (hr i hi))
  have hP : P/S ∈ Icc 4 (2*Real.pi) := ⟨(le_div_iff₀ s0).mpr E,(div_le_iff₀ s0).mpr B⟩
  have hLa : L/S ∈ Icc 4 (2*Real.pi) := by
    refine ⟨(le_div_iff₀ s0).mpr (E.trans hL),(div_le_iff₀ s0).mpr ?_⟩
    exact lh.le.trans (le_mul_of_one_le_right (by positivity) hS)
  have HJ := lensAreaEnvelope_concave.le_map_sum (t := I) (w := fun i => r i/S) (p := q)
    (fun i hi => div_nonneg (hr i hi) s0.le) (by
      simp_rw [div_eq_mul_inv,← Finset.sum_mul]
      exact mul_inv_cancel₀ s0.ne') hq
  simp only [smul_eq_mul] at HJ
  have HP : (∑ i ∈ I,r i/S*q i) = P/S := by
    simp_rw [div_eq_mul_inv, mul_right_comm (r _) S⁻¹,← Finset.sum_mul]
    rfl
  rw [HP] at HJ
  have R (i : ι) (hi : i∈I) : r i≤S := Finset.single_le_sum hr hi
  have N (i : ι) (hi : i∈I) :
      (r i)^2*lensAreaEnvelope (q i) ≤ S^2*((r i/S)*lensAreaEnvelope (q i)) := by
    have H := mul_le_mul_of_nonneg_right (R i hi)
      (mul_nonneg (hr i hi) (lensAreaEnvelope_nonneg (q i)))
    have K : S^2*(r i/S*lensAreaEnvelope (q i)) = S*(r i*lensAreaEnvelope (q i)) := by
      field_simp
    rw [K,pow_two,mul_assoc]
    exact H
  have Z : (∑ i ∈ I,A i) ≤ lensAreaEnvelope L := by
    calc
      _ ≤ ∑ i ∈ I,S^2*((r i/S)*lensAreaEnvelope (q i)) :=
        Finset.sum_le_sum (fun i hi => (hA i hi).trans (N i hi))
      _ ≤ S^2*lensAreaEnvelope (P/S) := by
        rw [← Finset.mul_sum]
        exact mul_le_mul_of_nonneg_left HJ (sq_nonneg S)
      _ ≤ S^2*lensAreaEnvelope (L/S) :=
        mul_le_mul_of_nonneg_left (lensAreaEnvelope_monoOn hP hLa
          (div_le_div_of_nonneg_right hL s0.le)) (sq_nonneg S)
      _ ≤ _ := lensAreaEnvelope_scaled_le hS (E.trans hL) lh
  have hLI : L ∈ Icc 4 (2*Real.pi) :=
    ⟨(by linarith [E.trans hL,show 1≤S from hS]),lh.le⟩
  have hEL : lensAreaEnvelope L ∈ Icc 0 Real.pi :=
    extendedLensArea_range ▸ mem_image_of_mem _ (perimeterToLensAngleHomeo (clippedLensPerimeter L)).2
  exact (actualLensPerimeterProfile_monoOn hy hEL Z).trans_eq (actualLensProfile_envelope_inverse hLI)

/-- The isoperimetric tail sums componentwise without losing a factor. -/
theorem finite_isoperimetric_tail {ι : Type*} (I : Finset ι) (l A : ι→ℝ)
    (hl : ∀ i∈I,0≤l i) (hA : ∀ i∈I,4*Real.pi*A i≤(l i)^2) :
    4*Real.pi*(∑ i∈I,A i) ≤ (∑ i∈I,l i)^2 := by
  rw [Finset.mul_sum]
  exact (Finset.sum_le_sum hA).trans (Finset.sum_sq_le_sq_sum_of_nonneg hl)

/-- The two geometric phases together provide exactly the rate used by
the integrated clock, provided the one-component lens and isoperimetric
bounds have been supplied. -/
theorem finite_lens_both_phases {ι : Type*} (I : Finset ι) (r q A l : ι→ℝ)
    {R : ℝ} (hR : 0<R) (hr : ∀ i∈I,0≤r i) (hcover : R≤∑ i∈I,r i)
    (hq : ∀ i∈I,q i ∈ Icc 4 (2*Real.pi))
    (hA0 : ∀ i∈I,0≤A i)
    (hA : ∀ i∈I,A i ≤ (r i)^2*lensAreaEnvelope (q i))
    (hl : ∀ i∈I,r i*q i ≤ l i) (hl0 : ∀ i∈I,0≤l i)
    (hiso : ∀ i∈I,4*Real.pi*A i ≤ (l i)^2) :
    (2*Real.pi)*scaledLensRate actualLensPerimeterProfile R (∑ i∈I,A i)
      ≤ (∑ i∈I,l i)^2 := by
  let a := ∑ i∈I,A i
  let L := ∑ i∈I,l i
  have a0 : 0≤a := Finset.sum_nonneg hA0
  have L0 : 0≤L := Finset.sum_nonneg hl0
  change (2*Real.pi)*scaledLensRate actualLensPerimeterProfile R a ≤ L^2
  unfold scaledLensRate normalizedLensRate
  split_ifs with H
  · let r' i := r i/R
    let A' i := A i/R^2
    have E : (∑ i∈I,A' i)=a/R^2 := by simp [A',a,Finset.sum_div]
    have W := normalized_finite_lens_perimeter I r' q A' (L := L/R)
      (fun i hi => div_nonneg (hr i hi) hR.le) (by
        simp_rw [r',← Finset.sum_div]
        exact (le_div_iff₀ hR).mpr (by simpa using hcover))
      hq (fun i hi => by
        have F := div_le_div_of_nonneg_right (hA i hi) (sq_nonneg R)
        simpa [A',r',div_pow,mul_div_assoc,mul_comm,mul_left_comm] using F)
      (by
        simp_rw [r',div_mul_eq_mul_div,← Finset.sum_div]
        exact div_le_div_of_nonneg_right (Finset.sum_le_sum hl) hR.le)
      (by rw [E]; exact ⟨div_nonneg a0 (sq_nonneg R),H⟩)
    rw [E] at W
    have V := (le_div_iff₀ hR).mp W
    have V2 := (sq_le_sq₀ (mul_nonneg (actualLensPerimeterProfile_pos _).le hR.le) L0).mpr V
    calc
      _ = (actualLensPerimeterProfile (a/R^2)*R)^2 := by
        field_simp [Real.pi_pos.ne']
        <;> ring
      _ ≤ _ := V2
  · calc
      _ = 4*Real.pi*a := by field_simp; ring
      _ ≤ _ := finite_isoperimetric_tail I l A hl0 hiso

end
end Lemniscate22
#print axioms Lemniscate22.normalized_finite_lens_perimeter
#print axioms Lemniscate22.finite_isoperimetric_tail

#print axioms Lemniscate22.finite_lens_both_phases
