import PolynomialMergerSplit
import Mathlib.Topology.Connected.LocallyPathConnected

namespace Lemniscate22
open Set Complex Polynomial
open scoped Polynomial

/-- A compact path in the open merger level already lies below some
strictly smaller height. Consequentially the open level at the merger
does not mix the original separated sides. -/
theorem polynomial_open_merger_still_separated {P : ℂ[X]} {n t : ℝ} (hn : 0<n)
    {K₁ K₂ : Set ℂ}
    (hsep : ∀ s<t, ∀ z ∈ polynomialOpenLogSublevel P n s,
      Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n s) z) K₁ ∨
      Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n s) z) K₂)
    (z : ℂ) (hz : z ∈ polynomialOpenLogSublevel P n t) :
    Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n t) z) K₁ ∨
    Disjoint (connectedComponentIn (polynomialOpenLogSublevel P n t) z) K₂ := by
  by_contra! H
  let S := polynomialOpenLogSublevel P n t
  let U := connectedComponentIn S z
  obtain ⟨x,hx,hxK⟩ := not_disjoint_iff.mp H.1
  obtain ⟨y,hy,hyK⟩ := not_disjoint_iff.mp H.2
  have hSo : IsOpen S := isOpen_lt P.continuous.norm continuous_const
  have hUp : IsPathConnected U := (hSo.connectedComponentIn.isConnected_iff_isPathConnected).mp
    (isConnected_connectedComponentIn_iff.mpr hz)
  obtain ⟨γ,hγ⟩ := hUp.joinedIn x hx y hy
  let C := range γ
  have hC : IsCompact C := isCompact_range γ.continuous
  have hxC : x ∈ C := ⟨0,Path.source γ⟩
  have hyC : y ∈ C := ⟨1,Path.target γ⟩
  obtain ⟨p,hp,hmax⟩ := hC.exists_isMaxOn ⟨x,hxC⟩ P.continuous.norm.continuousOn
  have hlt : ‖P.eval p‖ < Real.exp (n*t) := by
    obtain ⟨a,rfl⟩ := hp
    exact connectedComponentIn_subset S z (hγ a)
  let m := (‖P.eval p‖+Real.exp (n*t))/2
  have hm : 0 < m := by
    dsimp [m]
    positivity
  let s := Real.log m/n
  have hExp : Real.exp (n*s) = m := by
    dsimp [s]
    rw [mul_comm n,div_mul_cancel₀ _ hn.ne',Real.exp_log hm]
  have hst : s<t := by
    apply lt_of_mul_lt_mul_left _ hn.le
    apply Real.exp_lt_exp.mp
    rw [hExp]
    dsimp [m]
    linarith
  have hCS : C ⊆ polynomialOpenLogSublevel P n s := by
    intro w hw
    change ‖P.eval w‖ < Real.exp (n*s)
    rw [hExp]
    have hh := hmax hw
    change ‖P.eval w‖ ≤ ‖P.eval p‖ at hh
    dsimp [m]
    linarith
  letI : PreconnectedSpace (↑unitInterval) := isPreconnected_iff_preconnectedSpace.mp
    (isConnected_Icc (by norm_num : (0:ℝ) ≤ 1)).isPreconnected
  have hCp : IsPreconnected C := isPreconnected_range γ.continuous
  have hsub := hCp.subset_connectedComponentIn hxC hCS
  rcases hsep s hst x (hCS hxC) with h | h
  · exact Set.disjoint_left.mp h (hsub hxC) hxK
  · exact Set.disjoint_left.mp h (hsub hyC) hyK

end Lemniscate22
#print axioms Lemniscate22.polynomial_open_merger_still_separated
