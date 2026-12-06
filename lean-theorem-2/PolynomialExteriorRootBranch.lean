import ExteriorRelativeLog
import PolynomialRootTuples
import Mathlib.Topology.MetricSpace.Thickening
open scoped Topology Polynomial BigOperators
namespace Lemniscate22
open Set Complex Metric Filter Bornology Polynomial
noncomputable section

/-- Construct a holomorphic nth root of the monic polynomial on any
exterior above a connected lower sublevel. Its leading term is z. -/
theorem polynomial_exterior_root_branch {P : ℂ[X]} (hm : P.Monic)
    (hd : 0<P.natDegree) {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u}) :
    let Ω := {z : ℂ | v<‖P.eval z‖}
    ∃ G : ℂ → ℂ, (∀ z∈Ω, DifferentiableAt ℂ G z) ∧
      (∀ z∈Ω, G z ^ P.natDegree = P.eval z) ∧
      Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1) := by
  classical
  intro Ω
  let K := {w : ℂ | ‖P.eval w‖≤u}
  let U := {w : ℂ | ‖P.eval w‖<v}
  have hU : IsOpen U := isOpen_lt P.continuous.norm continuous_const
  have hsub : K ⊆ U := fun w hw => (show ‖P.eval w‖≤u from hw).trans_lt huv
  obtain ⟨δ,hδ,hth⟩ := (isCompact_polynomial_norm_sublevel P hd u).exists_cthickening_subset_open hU hsub
  have hdist (z : ℂ) (hz : z∈Ω) (c : ℂ) (hc : c∈K) : δ ≤ ‖z-c‖ := by
    by_contra! H
    have h := hth (mem_cthickening_of_dist_le z c δ K hc
      (by rw [dist_eq_norm]; exact H.le))
    exact (not_le_of_gt (show ‖P.eval z‖<v from h)) (show v≤‖P.eval z‖ from hz.le)
  obtain ⟨b,hb⟩ := polynomial_exists_root_tuple hm hd (0:ℂ)
  have hfac : P = ∏ i,(X-C (b i)) := by
    simpa only [map_zero,sub_zero] using polynomial_root_tuple_factor hm hd hb
  have hroot (i : Fin P.natDegree) : P.eval (b i) = 0 :=
    polynomial_root_tuple_eval (by simpa only [map_zero,sub_zero] using hfac) i
  let bK (i : Fin P.natDegree) : K := ⟨b i,by change ‖P.eval (b i)‖≤u; rw [hroot,norm_zero]; exact hu⟩
  let a : K := bK ⟨0,hd⟩
  choose L hL using fun i : Fin P.natDegree =>
    exists_exterior_relative_log hK.isPreconnected hδ hdist a (bK i)
  let S (z : ℂ) := (∑ i, L i z) / (P.natDegree:ℂ)
  let G (z : ℂ) := (z-(a:ℂ))*Complex.exp (S z)
  have hn : (P.natDegree:ℂ) ≠ 0 := by exact_mod_cast hd.ne'
  refine ⟨G,?_,?_,?_⟩
  · intro z hz
    have hS : DifferentiableAt ℂ S z := by
      apply DifferentiableAt.div_const
      exact DifferentiableAt.fun_sum (fun i hi => (hL i).1 z hz)
    exact (differentiableAt_id.sub_const _).mul (Complex.differentiableAt_exp.comp z hS)
  · intro z hz
    have hza : z-(a:ℂ) ≠ 0 := norm_pos_iff.mp (hδ.trans_le (hdist z hz a a.property))
    have hE : (P.natDegree:ℂ)*S z = ∑ i, L i z := by
      dsimp [S]
      field_simp
    unfold G
    rw [mul_pow,← Complex.exp_nat_mul,hE,Complex.exp_sum]
    simp_rw [fun i => (hL i).2.1 z hz]
    change (z-(a:ℂ))^P.natDegree * (∏ i, (z-b i)/(z-(a:ℂ))) = _
    rw [Finset.prod_div_distrib,Finset.prod_const,Finset.card_univ,Fintype.card_fin,mul_div_cancel₀ _ (pow_ne_zero _ hza)]
    rw [congrArg (Polynomial.eval z) hfac,eval_prod]
    simp
  · have hS : Tendsto S (cobounded ℂ) (𝓝 0) := by
      have H := tendsto_finsetSum Finset.univ fun i _ => (hL i).2.2
      simpa [S] using (H.div_const (P.natDegree:ℂ))
    have he : Tendsto (fun z => Complex.exp (S z)) (cobounded ℂ) (𝓝 1) := by
      have H := Complex.continuous_exp.continuousAt.tendsto.comp hS
      simpa [Function.comp_def] using H
    have hnorm : Tendsto (fun z : ℂ => (z-(a:ℂ))/z) (cobounded ℂ) (𝓝 1) := by
      have H := (((tendsto_inv₀_cobounded (α := ℂ)).const_mul (a:ℂ)).const_sub (1:ℂ))
      have H' : Tendsto (fun z : ℂ => 1-(a:ℂ)*z⁻¹) (cobounded ℂ) (𝓝 1) := by simpa using H
      apply H'.congr'
      filter_upwards [eventually_ne_cobounded (0:ℂ)] with z hz
      have hz' : z ≠ 0 := hz
      field_simp [hz']
    simpa [G,div_eq_mul_inv,mul_left_comm,mul_comm,mul_assoc] using hnorm.mul he

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_root_branch
