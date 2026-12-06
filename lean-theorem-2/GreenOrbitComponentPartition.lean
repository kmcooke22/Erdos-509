import GreenOrbitPartitionIntegral
import GreenSheetVerticalPath
open scoped Polynomial
namespace Lemniscate22
open Set Complex Polynomial Function
noncomputable section

theorem green_sheet_range_eq_iff_same_cycle {P : ℂ[X]} {a b n : ℝ} {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s)) (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (t : Ioo a b) (i j : ι) :
    range (fun θ => F i (t,θ)) = range (fun θ => F j (t,θ)) ↔ σ.SameCycle i j := by
  have H (u v : ι) {θ φ : ℝ} (hle : φ≤θ) (e : F u (t,θ)=F v (t,φ)) :
      σ.SameCycle u v := by
    have E : greenLevelTarget n t.val θ = greenLevelTarget n t.val φ := by
      have V := congrArg P.eval e
      rw [he,he] at V
      exact V
    obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn E
    have K₀ : (0:ℝ) ≤ (k:ℝ) := by
      by_contra! H
      have E := mul_neg_of_neg_of_pos H (by positivity : 0<2*Real.pi)
      linarith
    have Hk : 0≤k := by exact_mod_cast K₀
    have K : θ=φ+(k.toNat:ℝ)*(2*Real.pi) := by
      rw [← Int.cast_natCast,Int.toNat_of_nonneg Hk]
      exact hk
    rw [K,green_sheet_shift_nat F σ hσ] at e
    rw [← hi (t,φ) e]
    exact Equiv.Perm.SameCycle.rfl.pow_right
  constructor
  · intro h
    have hm : F j (t,0) ∈ range (fun θ => F i (t,θ)) := h.symm ▸ mem_range_self 0
    obtain ⟨θ,hθ⟩ := hm
    rcases le_total 0 θ with hl | hl
    · exact H i j hl hθ
    · exact (H j i hl hθ.symm).symm
  · intro h
    obtain ⟨k,hk⟩ := h.exists_nat_pow_eq
    have E : F i (t,0+(k:ℝ)*(2*Real.pi)) = F j (t,0) := by
      rw [green_sheet_shift_nat F σ hσ,hk]
    exact green_sheet_ranges_eq_of_intersection F he hi σ hσ t i j E

theorem green_component_frontier_of_vertical_sheet {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P) (i : ι) :
    frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} (F i (s,0))) =
      range (fun θ => F i (t,θ)) := by
  have hx : ‖P.eval (F i (s,0))‖ < Real.exp (n*t.val) := by
    rw [green_sheet_point_norm F he]
    exact Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left hst hn)
  obtain ⟨j,hj⟩ := regular_sublevel_component_frontier_is_sheet_range hd hn F he hi hf σ hσ t ht hx
  have H := green_sheet_vertical_path_hits_upper_frontier hn F he s t hst i 0
  rw [hj] at H
  obtain ⟨θ,hθ⟩ := H
  exact hj.trans (green_sheet_ranges_eq_of_intersection F he hi σ hσ t j i hθ)

def greenCycleComponent {P : ℂ[X]} {a b n : ℝ} {ι : Type*}
    (F : ι → C(GreenStrip a b,ℂ)) {σ : Equiv.Perm ι}
    (s t : Ioo a b) (c : GreenCycles σ) : Set ℂ :=
  connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} (F (greenCycleRep c) (s,0))

/-- One whole open sublevel component per cycle, with no repetitions. -/
theorem green_cycle_components_partition {P : ℂ[X]} (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P) :
    let U := greenCycleComponent (P := P) (n := n) F (σ := σ) s t
    Pairwise (Disjoint on U) ∧ (⋃ c, U c) = {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} := by
  let T := {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)}
  let U := greenCycleComponent (P := P) (n := n) F (σ := σ) s t
  have hfront (c : GreenCycles σ) : frontier (U c) =
      range (fun θ => F (greenCycleRep c) (t,θ)) :=
    green_component_frontier_of_vertical_sheet hd hn F he hi hf σ hσ s t hst ht _
  have hrep (c : GreenCycles σ) :
      Quotient.mk (Equiv.Perm.SameCycle.setoid σ) (greenCycleRep c) = c :=
    Quotient.out_eq c
  refine ⟨?_,?_⟩
  · intro c d hne
    apply Set.disjoint_left.mpr
    intro z hz hw
    have eq : U c = U d := (connectedComponentIn_eq hz).trans ((connectedComponentIn_eq hw).symm)
    have hf' := congrArg frontier eq
    rw [hfront,hfront] at hf'
    have hh := (green_sheet_range_eq_iff_same_cycle F he hi σ hσ t _ _).mp hf'
    exact hne ((hrep c).symm.trans ((Quotient.sound hh).trans (hrep d)))
  · apply Set.Subset.antisymm
    · exact iUnion_subset (fun c => connectedComponentIn_subset _ _)
    · intro x hx
      obtain ⟨i,hiF⟩ := regular_sublevel_component_frontier_is_sheet_range hd hn F he hi hf σ hσ t ht hx
      let c : GreenCycles σ := Quotient.mk (Equiv.Perm.SameCycle.setoid σ) i
      have H : σ.SameCycle (greenCycleRep c) i := Quotient.exact (hrep c)
      have E := (green_sheet_range_eq_iff_same_cycle F he hi σ hσ t _ _).mpr H
      have eq : frontier (U c) = frontier (connectedComponentIn T x) := by
        rw [hfront,E,hiF]
      let z := F (greenCycleRep c) (t,0)
      have hz : z ∈ frontier (U c) := (hfront c).symm ▸ mem_range_self 0
      have hreg : P.derivative.eval z ≠ 0 :=
        fun hh => ht ⟨z,hh,green_sheet_point_norm F he (greenCycleRep c) t 0⟩
      have heq := polynomial_sublevel_components_eq_of_regular_common_closure P _ hreg
        (frontier_subset_closure hz) (frontier_subset_closure (eq ▸ hz))
      change U c = connectedComponentIn T x at heq
      apply mem_iUnion.mpr
      refine ⟨c,?_⟩
      change x ∈ U c
      rw [heq]
      exact mem_connectedComponentIn hx

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_range_eq_iff_same_cycle
#print axioms Lemniscate22.green_component_frontier_of_vertical_sheet

#print axioms Lemniscate22.green_cycle_components_partition
