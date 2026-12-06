import PolynomialExteriorDegreeOne
open scoped Topology Polynomial
namespace Lemniscate22
open Set Complex Polynomial Filter Metric Bornology
noncomputable section

theorem polynomial_exterior_bijective_of_count {P : ℂ[X]} (hd : 0<P.natDegree)
    {v : ℝ} {G : ℂ → ℂ}
    (hp : ∀ z : ℂ, v<‖P.eval z‖ → G z ^ P.natDegree = P.eval z)
    (hc : ∀ w : ℂ, v<‖w‖^P.natDegree → exteriorFiberCount P G w=1) :
    let Ω := {z : ℂ | v<‖P.eval z‖}
    let S := {w : ℂ | v<‖w‖^P.natDegree}
    BijOn G Ω S ∧ ∀ z∈Ω, P.derivative.eval z ≠ 0 := by
  classical
  intro Ω S
  have hm : MapsTo G Ω S := by
    intro z hz
    change v<‖G z‖^P.natDegree
    rw [← norm_pow,hp z hz]
    exact hz
  have hQ (w : ℂ) : P-C (w^P.natDegree) ≠ 0 := by
    intro H
    have N := congrArg natDegree H
    rw [natDegree_sub_C,natDegree_zero] at N
    exact hd.ne' N
  have hF (w : ℂ) (hw : w∈S) :
      ∃ z ∈ Ω, G z=w ∧ ∀ y∈Ω, G y=w → y=z := by
    let Q := P-C (w^P.natDegree)
    let M := Q.roots.filter (fun z => G z=w)
    have hcard : M.card=1 := hc w hw
    obtain ⟨z,hz⟩ := Multiset.card_eq_one.mp hcard
    have hzM : z∈M := by rw [hz]; simp
    obtain ⟨hroot,hGz⟩ := Multiset.mem_filter.mp hzM
    have hPQ : P.eval z=w^P.natDegree := by
      simpa [Q,IsRoot.def,sub_eq_zero] using (isRoot_of_mem_roots hroot : Q.IsRoot z)
    have hzΩ : z∈Ω := by
      change v<‖P.eval z‖
      rw [hPQ,norm_pow]
      exact hw
    refine ⟨z,hzΩ,hGz,?_⟩
    intro y hy hGy
    have hyP : P.eval y=w^P.natDegree := by rw [← hp y hy,hGy]
    have hYr : Q.IsRoot y := by simp [Q,IsRoot.def,hyP]
    have hyM : y∈M := Multiset.mem_filter.mpr ⟨(mem_roots (hQ w)).mpr hYr,hGy⟩
    rw [hz,Multiset.mem_singleton] at hyM
    exact hyM
  refine ⟨⟨hm,?_,?_⟩,?_⟩
  · intro x hx y hy he
    obtain ⟨z,hz,hGz,huni⟩ := hF (G x) (hm hx)
    exact (huni x hx rfl).trans (huni y hy he.symm).symm
  · intro w hw
    obtain ⟨z,hz,hGz,_⟩ := hF w hw
    exact ⟨z,hz,hGz⟩
  · intro z hz hdz
    let w := G z
    let Q := P-C (w^P.natDegree)
    let M := Q.roots.filter (fun z => G z=w)
    have hCount : M.card=1 := hc w (hm hz)
    have hPQ : P.eval z=w^P.natDegree := (hp z hz).symm
    have hYr : Q.IsRoot z := by simp [Q,IsRoot.def,hPQ]
    have hQd : Q.derivative.IsRoot z := by
      simpa only [Q,IsRoot.def,derivative_sub,derivative_C,sub_zero] using hdz
    have H : 1 < Q.rootMultiplicity z :=
      (one_lt_rootMultiplicity_iff_isRoot (hQ w)).mpr ⟨hYr,hQd⟩
    have H' := Multiset.count_le_card z M
    rw [hCount,show M.count z=Q.roots.count z from Multiset.count_filter_of_pos rfl,count_roots] at H'
    exact H.not_ge H'

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_bijective_of_count
