import ExteriorFiberCount
import ExteriorEventuallyBijective
import Mathlib.Algebra.Polynomial.FieldDivision
open scoped Topology Polynomial
namespace Lemniscate22
open Set Complex Polynomial Filter Metric Bornology
set_option maxHeartbeats 1100000
noncomputable section

/-- Every exterior fiber has multiplicity one. This extends the local
reciprocal-coordinate inverse at infinity to the whole exterior. -/
theorem polynomial_exterior_fiber_count_one {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {v : ℝ} (hv : 0≤v) {G : ℂ → ℂ}
    (hdG : ∀ z : ℂ, v<‖P.eval z‖ → DifferentiableAt ℂ G z)
    (hp : ∀ z : ℂ, v<‖P.eval z‖ → G z ^ P.natDegree = P.eval z)
    (hG : Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1)) :
    ∀ w : ℂ, v<‖w‖^P.natDegree → exteriorFiberCount P G w=1 := by
  classical
  let Ω := {z : ℂ | v<‖P.eval z‖}
  let S := {w : ℂ | v<‖w‖^P.natDegree}
  have hn (z : ℂ) (hz : z∈Ω) : G z ≠ 0 := by
    intro H
    have E := hp z hz
    rw [H,zero_pow hd.ne'] at E
    have hz' : v < ‖P.eval z‖ := hz
    rw [← E,norm_zero] at hz'
    exact hv.not_gt hz'
  have hΩ : Ω ∈ cobounded ℂ := by
    have H := (isCompact_polynomial_norm_sublevel P hd v).isBounded
    change Bornology.IsCobounded Ω
    apply isBounded_compl_iff.mp
    convert H using 1
    ext z
    simp [Ω,not_lt]
  obtain ⟨⟨V,hV,hVsub,hVi⟩,hO⟩ :=
    exterior_eventually_one_sheet hΩ hG hdG hn
  have hc : Continuous (fun w : S => exteriorFiberCount P G w.val) :=
    continuous_exterior_fiber_count hm hd hv (fun z hz => (hdG z hz).continuousAt.continuousWithinAt) hp
  have hS : IsConnected S := by
    simpa [S,eval_pow,norm_pow] using polynomial_superlevel_connected ((X:ℂ[X])^P.natDegree)
      (by simpa [natDegree_X_pow] using hd) v
  have hdP : P.derivative ≠ 0 := derivative_ne_zero.mpr hd.ne'
  let Bad := Vᶜ ∪ {z : ℂ | P.derivative.eval z=0}
  have hbd : Bornology.IsBounded Bad := by
    apply ((isBounded_compl_iff).mpr hV).union
    exact (finite_setOf_isRoot hdP).isBounded
  obtain ⟨R,hR⟩ := hbd.subset_closedBall (0:ℂ)
  obtain ⟨Umax,hC⟩ := ((isCompact_closedBall (0:ℂ) R).image P.continuous).isBounded.exists_norm_le
  have Hfar : ∀ᶠ w : ℂ in cobounded ℂ, max Umax v<‖w‖^P.natDegree := by
    have Ht := ((X:ℂ[X])^P.natDegree).tendsto_norm_atTop
      (natDegree_pos_iff_degree_pos.mp (by simpa [natDegree_X_pow] using hd))
      (tendsto_norm_cobounded_atTop (E := ℂ))
    have HT := Ht.eventually (eventually_gt_atTop (max Umax v))
    simpa [eval_pow,norm_pow] using HT
  obtain ⟨w,hw,⟨z,hz,hGz⟩⟩ := (Hfar.and hO).exists
  have hwS : w∈S := (le_max_right Umax v).trans_lt hw
  have hzroot : P.eval z = w^P.natDegree := by rw [← hp z hz,hGz]
  have hgood (y : ℂ) (hy : P.eval y=w^P.natDegree) : y∈V ∧ P.derivative.eval y≠0 := by
    have hh : y∉Bad := by
      intro H
      have H' := hC _ ⟨y,hR H,rfl⟩
      change ‖P.eval y‖ ≤ Umax at H'
      rw [hy,norm_pow] at H'
      exact ((le_max_left Umax v).trans_lt hw).not_ge H'
    exact ⟨Classical.not_not.mp (fun H => hh (mem_union_left _ H)),
      fun H => hh (mem_union_right _ H)⟩
  let Q := P-C (w^P.natDegree)
  have hQ : Q ≠ 0 := by
    have hQd : Q.natDegree = P.natDegree := natDegree_sub_C
    intro H
    rw [H,natDegree_zero] at hQd
    exact hd.ne' hQd.symm
  have hzQ : Q.IsRoot z := by simp [Q,IsRoot.def,hzroot]
  have hzd : Q.derivative.eval z ≠ 0 := by
    simpa only [Q,derivative_sub,derivative_C,sub_zero] using (hgood z hzroot).2
  have hmult : Q.rootMultiplicity z = 1 := by
    have hle : Q.rootMultiplicity z ≤ 1 := by
      by_contra! H
      exact hzd ((one_lt_rootMultiplicity_iff_isRoot hQ).mp H).2
    exact le_antisymm hle (Nat.succ_le_of_lt (rootMultiplicity_pos'.mpr ⟨hQ,hzQ⟩))
  have hz₁ : exteriorFiberCount P G w=1 := by
    unfold exteriorFiberCount
    change (Q.roots.filter (fun y => G y=w)).card = 1
    have E : Q.roots.filter (fun y => G y=w) = Q.roots.filter (·=z) := by
      apply Multiset.filter_congr
      intro y hy
      have hyr : P.eval y = w^P.natDegree := by
        simpa [Q,IsRoot.def,sub_eq_zero] using (isRoot_of_mem_roots hy : Q.IsRoot y)
      exact ⟨fun H => hVi (hgood y hyr).1 (hgood z hzroot).1 (H.trans hGz.symm),
        fun h => h.symm ▸ hGz⟩
    rw [E,Multiset.filter_eq',Multiset.card_replicate,count_roots,hmult]
  letI : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS.isPreconnected
  intro w' hw'
  exact (PreconnectedSpace.constant (inferInstance : PreconnectedSpace S) hc (x := (⟨w',hw'⟩ : S)) (y := (⟨w,hwS⟩ : S))).trans hz₁
end
end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_fiber_count_one
