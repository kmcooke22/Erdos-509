import PolynomialExteriorBiholomorph
open scoped Topology Polynomial
namespace Lemniscate22
open Set Complex Polynomial Filter Metric Bornology
noncomputable section

theorem polynomial_exterior_inverse {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {u v : ℝ} (hu : 0≤u) (huv : u<v)
    (hK : IsConnected {w : ℂ | ‖P.eval w‖≤u}) :
    let Ω := {z : ℂ | v<‖P.eval z‖}
    let S := {w : ℂ | v<‖w‖^P.natDegree}
    ∃ G F : ℂ → ℂ, BijOn G Ω S ∧ Set.InvOn F G Ω S ∧ MapsTo F S Ω ∧
      (∀ z∈Ω, AnalyticAt ℂ G z) ∧ (∀ w∈S, AnalyticAt ℂ F w) ∧
      (∀ w∈S, P.eval (F w)=w^P.natDegree) ∧
      Tendsto (fun z => G z/z) (cobounded ℂ) (𝓝 1) := by
  classical
  intro Ω S
  obtain ⟨G,hdG,hp,hInf⟩ := polynomial_exterior_root_branch hm hd hu huv hK
  have HC := polynomial_exterior_fiber_count_one hm hd (hu.trans huv.le) hdG hp hInf
  obtain ⟨hG,hn⟩ := polynomial_exterior_bijective_of_count hd hp HC
  let F := Function.invFunOn G Ω
  have hF : MapsTo F S Ω := hG.surjOn.mapsTo_invFunOn
  obtain ⟨hleft,hright⟩ := hG.invOn_invFunOn
  have hΩ : IsOpen Ω := isOpen_lt continuous_const P.continuous.norm
  have hnear (z : ℂ) (hz : z∈Ω) : ∀ᶠ w in 𝓝 z, w∈Ω := hΩ.mem_nhds hz
  have hGa (z : ℂ) (hz : z∈Ω) : AnalyticAt ℂ G z :=
    analyticAt_iff_eventually_differentiableAt.mpr <|
      (hnear z hz).mono (fun w hw => hdG w hw)
  refine ⟨G,F,hG,⟨hleft,hright⟩,hF,hGa,?_,?_,hInf⟩
  · intro w hw
    let z := F w
    have hz : z∈Ω := hF hw
    have hzG : G z = w := hright hw
    have hD := (hdG z hz).hasDerivAt
    have HP : HasDerivAt (fun z : ℂ => G z ^ P.natDegree) (P.derivative.eval z) z :=
      (P.hasDerivAt z).congr_of_eventuallyEq ((hnear z hz).mono (fun x hx => hp x hx))
    have hne : deriv G z ≠ 0 := by
      intro H
      have h := (hD.pow P.natDegree).unique HP
      simp [H] at h
      exact hn z hz h.symm
    have hflip : ∀ᶠ x in 𝓝 z, F (G x)=x :=
      (hnear z hz).mono (fun x hx => hleft hx)
    have hlocal : F =ᶠ[𝓝 (G z)] (hGa z hz).hasStrictDerivAt.localInverse G _ z hne := by
      let H := (hGa z hz).hasStrictDerivAt
      filter_upwards [H.eventually_right_inverse hne,
        (H.to_localInverse hne).hasDerivAt.continuousAt.tendsto.eventually
          (show {x | F (G x)=x} ∈ 𝓝 ((H.localInverse G _ z hne) (G z)) from by
            have H' := mem_of_mem_nhds (H.eventually_left_inverse hne)
            change H.localInverse G _ z hne (G z) = z at H'
            rwa [H'])] with w hw₁ hw₂
      change F (G ((H.localInverse G _ z hne) w)) = _ at hw₂
      rwa [hw₁] at hw₂
    rw [← hzG]
    exact ((hGa z hz).analyticAt_localInverse hne).congr hlocal.symm
  · intro w hw
    rw [← hp (F w) (hF hw), hright hw]

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_exterior_inverse
