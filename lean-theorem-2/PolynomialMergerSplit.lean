import PolynomialMergerContinuum
import PolynomialRegularNoMerger

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

def polynomialOpenLogSublevel (P : ℂ[X]) (n s : ℝ) : Set ℂ :=
  {z : ℂ | ‖P.eval z‖ < Real.exp (n*s)}

def polynomialClosedLogSublevel (P : ℂ[X]) (n s : ℝ) : Set ℂ :=
  {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*s)}

/-- A gap just below any chosen positive logarithmic height. It need not
be a regular height itself. -/
theorem exists_final_regular_strip_below (P : ℂ[X]) (hd : 0<P.natDegree)
    {n t : ℝ} (hn : 0<n) (ht : 0<t) :
    ∃ a : ℝ, 0≤a ∧ a<t ∧ ∀ s ∈ Ioo a t, Real.exp (n*s) ∉ criticalNormValues P := by
  let D := {s : ℝ | Real.exp (n*s) ∈ criticalNormValues P} ∩ Iio t
  have hD : D.Finite := (finite_polynomial_critical_heights P hd hn).subset inter_subset_left
  have htD : t ∈ Dᶜ := by
    intro h
    exact lt_irrefl t h.2
  obtain ⟨ε,hε,H⟩ := Metric.isOpen_iff.mp hD.isClosed.isOpen_compl t htD
  let a := max 0 (t-ε)
  refine ⟨a,le_max_left _ _,max_lt ht (by linarith),?_⟩
  intro s hs hbad
  have hsB : s ∈ ball t ε := by
    rw [Real.ball_eq_Ioo]
    exact ⟨(le_max_right 0 (t-ε)).trans_lt hs.1,hs.2.trans (by linarith)⟩
  exact H hsB ⟨hbad,hs.2⟩

/-- A root-based split at a regular height immediately before the first
merger keeps the two original sides separated at all lower open levels. -/
theorem polynomial_last_merger_has_separated_sides {P : ℂ[X]} (hd : 0<P.natDegree)
    {n t : ℝ} (hn : 0<n) (ht : 0<t)
    (hcut : polynomialMergerConnectedHeights P n = Ici t) :
    ∃ (s₀ : ℝ) (K₁ K₂ : Set ℂ),
      0<s₀ ∧ s₀<t ∧ Real.exp (n*s₀) ∉ criticalNormValues P ∧
      IsCompact K₁ ∧ IsCompact K₂ ∧ K₁.Nonempty ∧ K₂.Nonempty ∧
      Disjoint K₁ K₂ ∧ K₁ ∪ K₂ = polynomialClosedLogSublevel P n 0 ∧
      (∀ s<t, ∀ z ∈ polynomialOpenLogSublevel P n s,
        Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n s) z) K₁ ∨
        Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n s) z) K₂) := by
  obtain ⟨a,ha,hat,haReg⟩ := exists_final_regular_strip_below P hd hn ht
  let s₀ := (a+t)/2
  have has₀ : a < s₀ := by dsimp [s₀]; linarith
  have hs₀t : s₀ < t := by dsimp [s₀]; linarith
  have hs₀ : 0 < s₀ := ha.trans_lt has₀
  have hreg := haReg s₀ ⟨has₀,hs₀t⟩
  let S := polynomialOpenLogSublevel P n s₀
  let K := polynomialClosedLogSublevel P n 0
  have hS : IsOpen S := isOpen_lt P.continuous.norm continuous_const
  have hK : IsCompact K := isCompact_polynomial_norm_sublevel P hd _
  have hKS : K ⊆ S := fun z hz =>
    (show ‖P.eval z‖ ≤ Real.exp (n*0) from hz).trans_lt
      (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hs₀ hn))
  have hdisc : ¬IsConnected S := by
    intro h
    have hh := h.closure
    change IsConnected (closure {z : ℂ | ‖P.eval z‖ < Real.exp (n*s₀)}) at hh
    rw [polynomial_norm_sublevel_closure_open P hd (Real.exp_pos _)] at hh
    have hh' : s₀ ∈ polynomialMergerConnectedHeights P n := hh
    rw [hcut] at hh'
    exact hs₀t.not_ge hh'
  have hrootK {z : ℂ} (hz : P.IsRoot z) : z ∈ K := by
    change ‖P.eval z‖ ≤ Real.exp (n*0)
    rw [hz.eq_zero,norm_zero]
    positivity
  obtain ⟨x,hxr⟩ := Complex.exists_root (natDegree_pos_iff_degree_pos.mp hd)
  have hxS : x ∈ S := hKS (hrootK hxr)
  let U := connectedComponentIn S x
  have hU : IsOpen U := hS.connectedComponentIn
  have hUX : U ≠ S := fun h => hdisc (h ▸ isConnected_connectedComponentIn_iff.mpr hxS)
  obtain ⟨z,hzS,hzU⟩ := Set.not_subset.mp (fun g => hUX ((connectedComponentIn_subset _ _).antisymm g))
  obtain ⟨y,hyC,hyr⟩ := polynomial_open_sublevel_component_has_root P hd z hzS
  have hyU : y ∉ U := by
    intro hyU
    have E := (connectedComponentIn_eq hyC).trans (connectedComponentIn_eq hyU).symm
    exact hzU (E ▸ mem_connectedComponentIn hzS)
  let K₁ := K ∩ U
  let K₂ := K \ U
  have hK₁ : IsCompact K₁ := by
    have E : K₁ = K ∩ closure U := by
      apply subset_antisymm (fun z (hz : z ∈ K ∩ U) => (show z ∈ K ∩ closure U from ⟨hz.1,subset_closure hz.2⟩))
      intro z hz
      refine ⟨hz.1,?_⟩
      by_contra h
      have H : z ∈ frontier U := ⟨hz.2,fun g => h (interior_subset g)⟩
      have he := polynomial_sublevel_component_frontier_subset P hxS H
      exact (not_lt_of_ge (le_of_eq he.symm)) (hKS hz.1)
    rw [E]
    exact hK.inter_right isClosed_closure
  have hK₂ : IsCompact K₂ := hK.diff hU
  have hK₁n : K₁.Nonempty := ⟨x,hrootK hxr,mem_connectedComponentIn hxS⟩
  have hK₂n : K₂.Nonempty := ⟨y,hrootK hyr,hyU⟩
  have hD : Disjoint K₁ K₂ := Set.disjoint_left.mpr fun _ h₁ h₂ => h₂.2 h₁.2
  have hE : K₁ ∪ K₂ = K := by
    ext z
    change (z ∈ K ∧ z ∈ U) ∨ (z ∈ K ∧ z ∉ U) ↔ z ∈ K
    tauto
  refine ⟨s₀,K₁,K₂,hs₀,hs₀t,hreg,hK₁,hK₂,hK₁n,hK₂n,hD,hE,?_⟩
  intro s hs z hz
  let C := connectedComponentIn (polynomialOpenLogSublevel P n s) z
  by_cases h₁ : Disjoint C K₁
  · exact Or.inl h₁
  · right
    apply Set.disjoint_left.mpr
    intro q hqC hq2
    obtain ⟨p,hpC,hp1⟩ := not_disjoint_iff_nonempty_inter.mp h₁
    have hpU : p ∈ U := hp1.2
    have hpS : p ∈ S := hKS hp1.1
    have hqS : q ∈ S := hKS hq2.1
    have heq : connectedComponentIn S p = connectedComponentIn S q := by
      rcases le_or_gt s s₀ with hle|hlt
      · have hsub : polynomialOpenLogSublevel P n s ⊆ S :=
          fun w hw => (show ‖P.eval w‖ < Real.exp (n*s) from hw).trans_le
            (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hle hn.le))
        exact (connectedComponentIn_eq (connectedComponentIn_mono _ hsub hpC)).symm.trans
          (connectedComponentIn_eq (connectedComponentIn_mono _ hsub hqC))
      · exact polynomial_no_merger_on_regular_strip hd hn haReg
          ⟨has₀,hs₀t⟩ ⟨has₀.trans hlt,hs⟩ hlt hpS hqS
          ((connectedComponentIn_eq hpC).symm.trans (connectedComponentIn_eq hqC))
    have he' : U = connectedComponentIn S q := (connectedComponentIn_eq hpU).trans heq
    exact hq2.2 (he'.symm ▸ mem_connectedComponentIn hqS)

end Lemniscate22
#print axioms Lemniscate22.polynomial_last_merger_has_separated_sides
