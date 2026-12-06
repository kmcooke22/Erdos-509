import PolynomialGreenFrontier
import Mathlib.Topology.Order.Compact

namespace Lemniscate22
open Set Complex Polynomial Metric
open scoped Polynomial

/-- A polynomial's closed positive-radius sublevel cannot have a bounded
component of its complement. -/
theorem polynomial_superlevel_component_unbounded (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (x : ℂ) (hx : r<‖P.eval x‖) :
    ¬ Bornology.IsBounded (connectedComponentIn {z : ℂ | r<‖P.eval z‖} x) := by
  let S := {z : ℂ | r<‖P.eval z‖}
  let U := connectedComponentIn S x
  have hs : IsOpen S := isOpen_lt continuous_const P.continuous.norm
  have hu : IsOpen U := hs.connectedComponentIn
  have hxU : x ∈ U := mem_connectedComponentIn hx
  intro hb
  have hB : IsCompact (closure U) := hb.isCompact_closure
  obtain ⟨w,hw,hmax⟩ := hB.exists_isMaxOn ⟨x,subset_closure hxU⟩ P.continuous.norm.continuousOn
  have hrs : w ∈ S := lt_of_lt_of_le hx (hmax (subset_closure hxU))
  have hwU : w ∈ U := by
    let v : S := ⟨w,hrs⟩
    have Hv : v ∈ ((↑) : S → ℂ) ⁻¹' closure U := hw
    dsimp only [U] at Hv ⊢
    rw [connectedComponentIn_eq_image (show x ∈ S from hx)] at Hv
    rw [hs.isOpenMap_subtype_val.preimage_closure_image Subtype.val_injective continuous_subtype_val
      _ isClosed_connectedComponent] at Hv
    rw [connectedComponentIn_eq_image (show x ∈ S from hx)]
    exact ⟨v,Hv,rfl⟩
  let R := ‖P.eval w‖
  let V := P.eval '' U
  have ho : IsOpen V := (P.isOpenQuotientMap_eval hd.ne').isOpenMap U hu
  have H : V ⊆ closedBall 0 R := by
    rintro z ⟨y,hy,rfl⟩
    exact mem_closedBall_zero_iff.mpr (hmax (subset_closure hy))
  have hv : P.eval w ∈ V := ⟨w,hwU,rfl⟩
  have I : P.eval w ∈ interior (closedBall 0 R) := interior_maximal H ho hv
  rw [interior_closedBall'] at I
  exact (lt_irrefl R) (mem_ball_zero_iff.mp I)

theorem polynomial_open_sublevel_component_has_root (P : ℂ[X]) (hd : 0<P.natDegree)
    {r : ℝ} (x : ℂ) (hx : ‖P.eval x‖<r) :
    ∃ w ∈ connectedComponentIn {z : ℂ | ‖P.eval z‖<r} x, P.IsRoot w := by
  let S := {z : ℂ | ‖P.eval z‖<r}
  let U := connectedComponentIn S x
  have hs : IsOpen S := isOpen_lt P.continuous.norm continuous_const
  have hu : IsOpen U := hs.connectedComponentIn
  have hxU : x ∈ U := mem_connectedComponentIn hx
  have K : IsCompact {z : ℂ | ‖P.eval z‖≤r} := isCompact_polynomial_norm_sublevel P hd r
  have hB : IsCompact (closure U) :=
    K.of_isClosed_subset isClosed_closure
      (closure_minimal (fun z hz => (show ‖P.eval z‖<r from connectedComponentIn_subset S x hz).le) K.isClosed)
  obtain ⟨w,hw,hmin⟩ := hB.exists_isMinOn ⟨x,subset_closure hxU⟩ P.continuous.norm.continuousOn
  have hrs : w ∈ S := lt_of_le_of_lt (hmin (subset_closure hxU)) hx
  have hwU : w ∈ U := by
    let v : S := ⟨w,hrs⟩
    have Hv : v ∈ ((↑) : S → ℂ) ⁻¹' closure U := hw
    dsimp only [U] at Hv ⊢
    rw [connectedComponentIn_eq_image (show x ∈ S from hx)] at Hv
    rw [hs.isOpenMap_subtype_val.preimage_closure_image Subtype.val_injective continuous_subtype_val
      _ isClosed_connectedComponent] at Hv
    rw [connectedComponentIn_eq_image (show x ∈ S from hx)]
    exact ⟨v,Hv,rfl⟩
  refine ⟨w,hwU,?_⟩
  change P.eval w=0
  by_contra he
  let R := ‖P.eval w‖
  let V := P.eval '' U
  have ho : IsOpen V := (P.isOpenQuotientMap_eval hd.ne').isOpenMap U hu
  have H : V ⊆ (ball 0 R)ᶜ := by
    rintro z ⟨y,hy,rfl⟩
    exact fun h => (not_lt_of_ge (hmin (subset_closure hy))) (mem_ball_zero_iff.mp h)
  have hv : P.eval w ∈ V := ⟨w,hwU,rfl⟩
  have I : P.eval w ∈ interior ((ball 0 R)ᶜ) := interior_maximal H ho hv
  rw [interior_compl,closure_ball _ (norm_ne_zero_iff.mpr he)] at I
  exact I (mem_closedBall_zero_iff.mpr le_rfl)

theorem complex_strict_norm_exterior_connected {R : ℝ} (hR : 0≤R) :
    IsConnected {z : ℂ | R<‖z‖} := by
  let f (u : ℝ×ℝ) : ℂ := (u.1 : ℂ) * cexp ((u.2 : ℂ)*I)
  have hf : Continuous f := by unfold f; fun_prop
  have eq : f '' (Ioi R ×ˢ (univ : Set ℝ)) = {z : ℂ | R<‖z‖} := by
    ext z
    constructor
    · rintro ⟨⟨u,v⟩,⟨hu,_⟩,rfl⟩
      have hu0 : 0≤u := hR.trans hu.le
      change R < ‖(u : ℂ) * cexp ((v : ℂ)*I)‖
      simpa [norm_mul,Complex.norm_exp,Complex.mul_re,abs_of_nonneg hu0] using hu
    · intro hz
      refine ⟨(‖z‖,z.arg),⟨hz,mem_univ _⟩,?_⟩
      exact Complex.norm_mul_exp_arg_mul_I z
  rw [← eq]
  exact (isConnected_Ioi.prod isConnected_univ).image f hf.continuousOn

/-- The polynomial exterior has just one connected component, with no
assumption of simple roots or regularity. -/
theorem polynomial_superlevel_connected (P : ℂ[X]) (hd : 0<P.natDegree) (r : ℝ) :
    IsConnected {z : ℂ | r<‖P.eval z‖} := by
  let S := {z : ℂ | r<‖P.eval z‖}
  obtain ⟨R,hR⟩ := (isCompact_polynomial_norm_sublevel P hd r).isBounded.subset_closedBall (0:ℂ)
  let V := {z : ℂ | max R 0<‖z‖}
  have hV : IsConnected V := complex_strict_norm_exterior_connected (le_max_right R 0)
  have sub : V ⊆ S := by
    intro z hz
    change r<‖P.eval z‖
    by_contra! hp
    exact (not_lt_of_ge (mem_closedBall_zero_iff.mp (hR hp)))
      ((le_max_left R 0).trans_lt hz)
  obtain ⟨x,hx⟩ := hV.nonempty
  have matchComp (y : ℂ) (hy : y ∈ S) : y ∈ connectedComponentIn S x := by
    have unb := polynomial_superlevel_component_unbounded P hd y hy
    obtain ⟨z,hz,hzV⟩ : ∃ z ∈ connectedComponentIn S y, z ∈ V := by
      by_contra! H
      apply unb
      apply (isBounded_closedBall (x := (0:ℂ)) (r := max R 0)).subset
      intro z hz
      exact mem_closedBall_zero_iff.mpr (not_lt.mp (H z hz))
    have xC := hV.isPreconnected.subset_connectedComponentIn hzV sub hx
    rw [← connectedComponentIn_eq hz] at xC
    rw [← connectedComponentIn_eq xC]
    exact mem_connectedComponentIn hy
  have E : S = connectedComponentIn S x :=
    antisymm (fun y hy => matchComp y hy) (connectedComponentIn_subset _ _)
  change IsConnected S
  rw [E]
  exact isConnected_connectedComponentIn_iff.mpr (sub hx)

end Lemniscate22
#print axioms Lemniscate22.polynomial_superlevel_component_unbounded

#print axioms Lemniscate22.polynomial_open_sublevel_component_has_root

#print axioms Lemniscate22.polynomial_superlevel_connected
