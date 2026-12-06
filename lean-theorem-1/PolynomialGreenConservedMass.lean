import PolynomialRootMass
import PolynomialGreenBoundaryLength
import Mathlib.Algebra.Polynomial.FieldDivision

namespace Lemniscate22
open Set Complex Polynomial Function MeasureTheory
open scoped Polynomial
noncomputable section

theorem rootCountIn_regular_eq_card_labels {P : ℂ[X]} (hd : 0<P.natDegree) {w : ℂ}
    (hr : ∀ z,P.eval z=w → P.derivative.eval z≠0)
    {ι : Type*} (F : ι → ℂ) (he : ∀ i,P.eval (F i)=w) (hi : Injective F)
    (hf : ∀ z,P.eval z=w → ∃ i,F i=z) (U : Set ℂ) (I : Finset ι)
    (hI : ∀ i,F i ∈ U ↔ i∈I) : rootCountIn P U w = I.card := by
  classical
  let Q := P-C w
  have hQ : Q≠0 := by
    intro h
    have E := natDegree_sub_C (p := P) (a := w)
    change Q.natDegree=P.natDegree at E
    rw [h,natDegree_zero] at E
    omega
  have E (z : ℂ) : Q.IsRoot z ↔ P.eval z=w := by
    change (P-C w).eval z=0 ↔ _
    simp [eval_sub,sub_eq_zero]
  have hD : Q.derivative=P.derivative := by simp [Q]
  have nodup : Q.roots.Nodup := by
    rw [Multiset.nodup_iff_count_le_one]
    intro z
    rw [count_roots]
    by_contra! hz
    have A := (one_lt_rootMultiplicity_iff_isRoot hQ).mp hz
    exact hr z ((E z).1 A.1) (hD ▸ A.2)
  have M : ((Q.roots.filter (·∈U)).toFinset) = I.image F := by
    ext z
    simp only [Multiset.mem_toFinset,Multiset.mem_filter,mem_roots hQ, E, Finset.mem_image]
    constructor
    · rintro ⟨hz,hu⟩
      obtain ⟨i,rfl⟩ := hf z hz
      exact ⟨i,(hI i).1 hu,rfl⟩
    · rintro ⟨i,h,rfl⟩
      exact ⟨he i,(hI i).2 h⟩
  change (Q.roots.filter (·∈U)).card = I.card
  rw [← Multiset.toFinset_card_of_nodup (nodup.filter _),M,Finset.card_image_of_injective _ hi]

/-- The localized perimeter inequality with a root count that is independent
of the chosen regular band, even when earlier levels contain mergers. -/
theorem polynomial_green_upper_component_conserved_mass_bound (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n a b : ℝ} (hn : 0<n) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) (x : ℂ) :
    let U := polynomialUpperBandComponent P n b x
    ∀ t : Ioo a b,
      ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t.val)})).toReal)^2 ≤
        (2*Real.pi) * ((rootCountIn P U 0:ℝ)/n) *
          deriv (polynomialRestrictedLogSublevelArea P n U) t.val := by
  classical
  let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  let U := polynomialUpperBandComponent P n b x
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  obtain ⟨F,I,he,hi,hf,hI,H⟩ := polynomial_green_upper_component_speed_bound P hd hn s₀ hreg x
  let w := greenStripTarget n a b s₀
  have hw : ‖w‖ < Real.exp (n*b) := by
    change ‖cexp (((n*s₀.1.val:ℝ):ℂ)+(s₀.2:ℂ)*Complex.I)‖ < _
    have e := Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left s₀.1.property.2 hn)
    simpa [Complex.norm_exp,Complex.mul_re] using e
  have C : (rootCountIn P U w) = I.card :=
    rootCountIn_regular_eq_card_labels hd (hreg s₀) (fun i => F i s₀)
      (fun i => he i s₀) (hi s₀) (hf s₀) U I (fun i => hI i s₀)
  have M : rootCountIn P U w = rootCountIn P U 0 :=
    polynomial_component_root_mass_const P hm hd (Real.exp_pos _) x hw
  dsimp only
  intro t
  rw [← M,C,polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)]
  rw [green_selected_level_length_eq_speed F he hi hf (fun i s => hreg s _ (he i s)) t U I hI]
  exact (H t).2

theorem polynomial_green_fixed_component_conserved_mass_bound (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n a b B : ℝ} (hn : 0<n) (hB : b≤B) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) (x : ℂ) :
    let U := polynomialUpperBandComponent P n B x
    ∀ t : Ioo a b,
      ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t.val)})).toReal)^2 ≤
        (2*Real.pi) * ((rootCountIn P U 0:ℝ)/n) *
          deriv (polynomialRestrictedLogSublevelArea P n U) t.val := by
  classical
  let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  let U := polynomialUpperBandComponent P n B x
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  obtain ⟨F,I,he,hi,hf,hI,H⟩ := polynomial_green_fixed_component_speed_bound P hd hn hB s₀ hreg x
  let w := greenStripTarget n a b s₀
  have hw : ‖w‖ < Real.exp (n*B) := by
    change ‖cexp (((n*s₀.1.val:ℝ):ℂ)+(s₀.2:ℂ)*Complex.I)‖ < _
    have e := Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left (s₀.1.property.2.trans_le hB) hn)
    simpa [Complex.norm_exp,Complex.mul_re] using e
  have C : (rootCountIn P U w) = I.card :=
    rootCountIn_regular_eq_card_labels hd (hreg s₀) (fun i => F i s₀)
      (fun i => he i s₀) (hi s₀) (hf s₀) U I (fun i => hI i s₀)
  have M : rootCountIn P U w = rootCountIn P U 0 :=
    polynomial_component_root_mass_const P hm hd (Real.exp_pos _) x hw
  dsimp only
  intro t
  rw [← M,C,polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)]
  rw [green_selected_level_length_eq_speed F he hi hf (fun i s => hreg s _ (he i s)) t U I hI]
  exact (H t).2

/-- For a fixed side all noncritical lower heights use one and the same
normalized root mass, regardless of intervening critical heights. -/
theorem polynomial_green_fixed_side_perimeter_bound (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n B t : ℝ} (hn : 0<n) (htB : t<B)
    (hcrit : Real.exp (n*t) ∉ criticalNormValues P) (x : ℂ) :
    let U := polynomialUpperBandComponent P n B x
    ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2 ≤
        (2*Real.pi) * ((rootCountIn P U 0:ℝ)/n) *
          deriv (polynomialRestrictedLogSublevelArea P n U) t := by
  let S := {q : ℝ | Real.exp (n*q) ∈ criticalNormValues P}ᶜ ∩ Iio B
  have hS : IsOpen S := (finite_polynomial_critical_heights P hd hn).isClosed.isOpen_compl.inter isOpen_Iio
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp hS t ⟨hcrit,htB⟩
  let a := t-ε/2
  let b := t+ε/2
  have htab : t ∈ Ioo a b := ⟨by dsimp [a]; linarith,by dsimp [b]; linarith⟩
  have hb : b < B := (hsub (by
    rw [Real.ball_eq_Ioo]
    exact ⟨by dsimp [b]; linarith,by dsimp [b]; linarith⟩)).2
  let s₀ : GreenStrip a b := (⟨t,htab⟩,0)
  exact polynomial_green_fixed_component_conserved_mass_bound P hm hd hn hb.le s₀
    (fun s w he => by
      have Hn : ‖P.eval w‖ = Real.exp (n*s.1.val) := by
        rw [he]
        change ‖cexp (((n*s.1.val:ℝ):ℂ)+(s.2:ℂ)*Complex.I)‖ = _
        simp [Complex.norm_exp,Complex.mul_re]
      have hS' : s.1.val ∈ S := hsub (by
        rw [Real.ball_eq_Ioo]
        have H := s.1.property
        exact ⟨by dsimp [a] at H; linarith [H.1],by dsimp [b] at H; linarith [H.2]⟩)
      intro e
      exact hS'.1 ⟨w,e,Hn⟩) x ⟨t,htab⟩

theorem polynomial_green_fixed_component_conserved_mass_analysis (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n a b B : ℝ} (hn : 0<n) (hB : b≤B) (s₀ : GreenStrip a b)
    (hreg : ∀ s : GreenStrip a b, ∀ z : ℂ,
      P.eval z=greenStripTarget n a b s → P.derivative.eval z≠0) (x : ℂ) :
    let U := polynomialUpperBandComponent P n B x
    ∀ t : Ioo a b,
      DifferentiableAt ℝ (polynomialRestrictedLogSublevelArea P n U) t.val ∧
      ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t.val)})).toReal)^2 ≤
        (2*Real.pi) * ((rootCountIn P U 0:ℝ)/n) *
          deriv (polynomialRestrictedLogSublevelArea P n U) t.val := by
  classical
  let ι := {z : ℂ // P.eval z=greenStripTarget n a b s₀}
  let U := polynomialUpperBandComponent P n B x
  letI : Finite ι := polynomial_green_fiber_finite P hd _
  letI : Fintype ι := Fintype.ofFinite ι
  obtain ⟨F,I,he,hi,hf,hI,H⟩ := polynomial_green_fixed_component_speed_bound P hd hn hB s₀ hreg x
  let w := greenStripTarget n a b s₀
  have hw : ‖w‖ < Real.exp (n*B) := by
    change ‖cexp (((n*s₀.1.val:ℝ):ℂ)+(s₀.2:ℂ)*Complex.I)‖ < _
    have e := Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left (s₀.1.property.2.trans_le hB) hn)
    simpa [Complex.norm_exp,Complex.mul_re] using e
  have C : (rootCountIn P U w) = I.card :=
    rootCountIn_regular_eq_card_labels hd (hreg s₀) (fun i => F i s₀)
      (fun i => he i s₀) (hi s₀) (hf s₀) U I (fun i => hI i s₀)
  have M : rootCountIn P U w = rootCountIn P U 0 :=
    polynomial_component_root_mass_const P hm hd (Real.exp_pos _) x hw
  dsimp only
  intro t
  refine ⟨(H t).1.differentiableAt,?_⟩
  rw [← M,C,polynomial_norm_sublevel_frontier P hd (Real.exp_pos _)]
  rw [green_selected_level_length_eq_speed F he hi hf (fun i s => hreg s _ (he i s)) t U I hI]
  exact (H t).2

theorem polynomial_green_fixed_side_perimeter_analysis (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {n B t : ℝ} (hn : 0<n) (htB : t<B)
    (hcrit : Real.exp (n*t) ∉ criticalNormValues P) (x : ℂ) :
    let U := polynomialUpperBandComponent P n B x
    DifferentiableAt ℝ (polynomialRestrictedLogSublevelArea P n U) t ∧
    ((Measure.hausdorffMeasure 1 (U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal)^2 ≤
        (2*Real.pi) * ((rootCountIn P U 0:ℝ)/n) *
          deriv (polynomialRestrictedLogSublevelArea P n U) t := by
  let S := {q : ℝ | Real.exp (n*q) ∈ criticalNormValues P}ᶜ ∩ Iio B
  have hS : IsOpen S := (finite_polynomial_critical_heights P hd hn).isClosed.isOpen_compl.inter isOpen_Iio
  obtain ⟨ε,hε,hsub⟩ := Metric.isOpen_iff.mp hS t ⟨hcrit,htB⟩
  let a := t-ε/2
  let b := t+ε/2
  have htab : t ∈ Ioo a b := ⟨by dsimp [a]; linarith,by dsimp [b]; linarith⟩
  have hb : b < B := (hsub (by
    rw [Real.ball_eq_Ioo]
    exact ⟨by dsimp [b]; linarith,by dsimp [b]; linarith⟩)).2
  let s₀ : GreenStrip a b := (⟨t,htab⟩,0)
  exact polynomial_green_fixed_component_conserved_mass_analysis P hm hd hn hb.le s₀
    (fun s w he => by
      have Hn : ‖P.eval w‖ = Real.exp (n*s.1.val) := by
        rw [he]
        change ‖cexp (((n*s.1.val:ℝ):ℂ)+(s.2:ℂ)*Complex.I)‖ = _
        simp [Complex.norm_exp,Complex.mul_re]
      have hS' : s.1.val ∈ S := hsub (by
        rw [Real.ball_eq_Ioo]
        have H := s.1.property
        exact ⟨by dsimp [a] at H; linarith [H.1],by dsimp [b] at H; linarith [H.2]⟩)
      intro e
      exact hS'.1 ⟨w,e,Hn⟩) x ⟨t,htab⟩

end
end Lemniscate22
#print axioms Lemniscate22.rootCountIn_regular_eq_card_labels
#print axioms Lemniscate22.polynomial_green_upper_component_conserved_mass_bound

#print axioms Lemniscate22.polynomial_green_fixed_component_conserved_mass_bound

#print axioms Lemniscate22.polynomial_green_fixed_side_perimeter_bound

#print axioms Lemniscate22.polynomial_green_fixed_side_perimeter_analysis
