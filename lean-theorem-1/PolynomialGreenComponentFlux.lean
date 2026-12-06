import PolynomialGreenComponentArea
import PolynomialGreenFluxInequality

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Function
open scoped Polynomial
noncomputable section

def polynomialUpperBandComponent (P : ℂ[X]) (n b : ℝ) (x : ℂ) : Set ℂ :=
  connectedComponentIn {z : ℂ | ‖P.eval z‖<Real.exp (n*b)} x

/-- The branchwise area derivative and perimeter-speed bound on a fixed
side, with exactly one factor of the sheet fraction, not the whole flux. -/
theorem polynomial_green_upper_component_speed_bound (P : ℂ[X]) (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) (x : ℂ) :
    let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
    let U := polynomialUpperBandComponent P n b x
    ∃ (F : ι → C(GreenStrip a b,ℂ)) (I : Finset ι),
      (∀ i s,P.eval (F i s)=greenStripTarget n a b s) ∧
      (∀ s, Injective (fun i => F i s)) ∧
      (∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z) ∧
      (∀ i s, F i s ∈ U ↔ i ∈ I) ∧
      ∀ t : Ioo a b,
        HasDerivAt (polynomialRestrictedLogSublevelArea P n U)
          (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n (F i) (t,θ)) t.val ∧
        (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAngleSpeed P (F i) (t,θ))^2 ≤
          (2*Real.pi) * ((I.card : ℝ)/n) *
            deriv (polynomialRestrictedLogSublevelArea P n U) t.val := by
  classical
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  let U := polynomialUpperBandComponent P n b x
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  let I := Finset.univ.filter fun i : ι => F i s₀ ∈ U
  have hI (i : ι) (s : GreenStrip a b) : F i s ∈ U ↔ i ∈ I := by
    simpa only [I,U,polynomialUpperBandComponent,Finset.mem_filter,Finset.mem_univ,true_and] using
      green_sheet_mem_upper_component hn (F i) (he i) s₀ s x
  have M : MeasurableSet U := (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn.measurableSet
  refine ⟨F,I,he,hi,hf,hI,fun t => ?_⟩
  have D := polynomial_green_restricted_area_hasDerivAt P hd hn F he hi hf
    (fun i s => hreg s _ (he i s)) U M I hI t
  refine ⟨D,?_⟩
  let f (i : ι) (θ : ℝ) := greenSheetAngleSpeed P (F i) (t,θ)
  have Cs := green_angular_finset_integral_sq_le I f
    (fun i => (continuous_greenSheetAngleSpeed (F i) (fun s => hreg s _ (he i s))).comp
      (continuous_const.prodMk continuous_id))
  rw [D.deriv]
  change (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, f i θ)^2 ≤
    (2*Real.pi)*((I.card : ℝ)/n)*(∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi,n*(f i θ)^2)
  simp_rw [integral_const_mul, ← Finset.mul_sum]
  refine Cs.trans_eq ?_
  field_simp
  <;> ring

theorem polynomial_green_fixed_component_speed_bound (P : ℂ[X]) (hd : 0<P.natDegree)
    {n a b B : ℝ} (hn : 0<n) (hB : b≤B) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) (x : ℂ) :
    let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
    let U := polynomialUpperBandComponent P n B x
    ∃ (F : ι → C(GreenStrip a b,ℂ)) (I : Finset ι),
      (∀ i s,P.eval (F i s)=greenStripTarget n a b s) ∧
      (∀ s, Injective (fun i => F i s)) ∧
      (∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z) ∧
      (∀ i s, F i s ∈ U ↔ i ∈ I) ∧
      ∀ t : Ioo a b,
        HasDerivAt (polynomialRestrictedLogSublevelArea P n U)
          (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAreaDensity P n (F i) (t,θ)) t.val ∧
        (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, greenSheetAngleSpeed P (F i) (t,θ))^2 ≤
          (2*Real.pi) * ((I.card : ℝ)/n) *
            deriv (polynomialRestrictedLogSublevelArea P n U) t.val := by
  classical
  obtain ⟨F,_,he,hi,hf⟩ := polynomial_green_strip_sheets P s₀ hreg
  let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  let U := polynomialUpperBandComponent P n B x
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  let I := Finset.univ.filter fun i : ι => F i s₀ ∈ U
  have hI (i : ι) (s : GreenStrip a b) : F i s ∈ U ↔ i ∈ I := by
    simpa only [I,U,polynomialUpperBandComponent,Finset.mem_filter,Finset.mem_univ,true_and] using
      green_sheet_mem_fixed_component hn hB (F i) (he i) s₀ s x
  have M : MeasurableSet U := (isOpen_lt P.continuous.norm continuous_const).connectedComponentIn.measurableSet
  refine ⟨F,I,he,hi,hf,hI,fun t => ?_⟩
  have D := polynomial_green_restricted_area_hasDerivAt P hd hn F he hi hf
    (fun i s => hreg s _ (he i s)) U M I hI t
  refine ⟨D,?_⟩
  let f (i : ι) (θ : ℝ) := greenSheetAngleSpeed P (F i) (t,θ)
  have Cs := green_angular_finset_integral_sq_le I f
    (fun i => (continuous_greenSheetAngleSpeed (F i) (fun s => hreg s _ (he i s))).comp
      (continuous_const.prodMk continuous_id))
  rw [D.deriv]
  change (∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi, f i θ)^2 ≤
    (2*Real.pi)*((I.card : ℝ)/n)*(∑ i ∈ I, ∫ θ in Ioc (-Real.pi) Real.pi,n*(f i θ)^2)
  simp_rw [integral_const_mul, ← Finset.mul_sum]
  refine Cs.trans_eq ?_
  field_simp
  <;> ring

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_green_upper_component_speed_bound
