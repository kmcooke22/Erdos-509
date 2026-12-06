import TheoremTwoMergerStep
import PolynomialCoverNormalization
import PolynomialExactFromRegularCovers

namespace Lemniscate22
open Set Metric Complex MeasureTheory Polynomial
open scoped Polynomial

/-- Analytic-and-covering assembly of Theorem 2. The remaining inputs are
isolated as the sharp classical distortion statement and Proposition 15. -/
theorem theorem2a_from_distortion_and_certificate (hDist : ExteriorSharpDistortion)
    (hProp15 : LemniscateProp15) : Theorem2a := by
  classical
  let B : ℝ := bound22
  have hB : 0<B := by norm_num [B,bound22]
  have regularUnit : ∀ n : ℕ, ∀ (P : ℂ[X]), P.Monic → 0<P.natDegree →
      (1:ℝ) ∉ criticalNormValues P → (polynomialOpenComponents P 1).ncard=n →
      CoveredAtCost (unitLemniscate P) B := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro P hm hd hreg hn
      have hInd (Q : ℂ[X]) (v : ℝ) (hQ : Q.Monic) (hdQ : 0<Q.natDegree)
          (hv : 0<v) (hregQ : v ∉ criticalNormValues Q)
          (hcnt : (polynomialOpenComponents Q v).ncard < (polynomialOpenComponents P 1).ncard) :
          CoveredAtCost {z : ℂ | ‖Q.eval z‖≤v}
            (B*Complex.logCapacity {z : ℂ | ‖Q.eval z‖≤v}) := by
        obtain ⟨A,hAm,hAd,hAr,hCount,hCov⟩ := polynomial_cover_normalization Q hQ hdQ hv hregQ
        have H := hCov B (ih (polynomialOpenComponents A 1).ncard
          (by rwa [hCount,← hn]) A hAm (hAd.symm ▸ hdQ) hAr rfl)
        have hCp : Complex.logCapacity {z : ℂ | ‖Q.eval z‖≤v} =
            v ^ ((Q.natDegree:ℝ)⁻¹) := by
          conv_lhs => arg 1; ext z; rw [← Real.rpow_inv_natCast_pow hv.le hdQ.ne']
          exact Complex.logCapacity_lemniscate hQ hdQ (Real.rpow_nonneg hv.le _)
        rwa [← hCp] at H
      let W := polynomialOpenComponents P 1
      letI : Fintype W := (polynomialOpenComponents_finite P hd 1).fintype
      let E (w : W) := closure (w : Set ℂ)
      have hE : (⋃ i, E i) = unitLemniscate P :=
        polynomialOpenComponents_closure_union P hd zero_lt_one
      have hConn (w : W) : IsConnected (E w) := by
        obtain ⟨x,hx,he⟩ := w.property
        change IsConnected (closure (w : Set ℂ))
        rw [← he]
        apply IsConnected.closure
        apply isConnected_connectedComponentIn_iff.mpr
        change ‖P.eval x‖<1
        rw [hx.eq_zero,norm_zero]
        norm_num
      apply FixedCoverAtCost.toCoveredAtCost (N := Fintype.card W)
      apply fixedCoverAtCost_of_forall_gt hB.le
        (isCompact_polynomial_norm_sublevel P hd 1).isBounded
      intro R hR
      have H := theorem_two_merger_step hDist hProp15 P hm hd hreg hInd hR
      change FixedCoverAtCost (unitLemniscate P) (Fintype.card W) R
      rw [← hE] at H ⊢
      exact fixed_cover_compress_connected E hConn (fun _ => isClosed_closure) H
  have allRegular (P : ℂ[X]) (v : ℝ) (hm : P.Monic) (hd : 0<P.natDegree)
      (hv : 0<v) (hreg : v ∉ criticalNormValues P) :
      CoveredAtCost {z : ℂ | ‖P.eval z‖≤v}
        (B*Complex.logCapacity {z : ℂ | ‖P.eval z‖≤v}) := by
    obtain ⟨Q,hQm,hQd,hQr,_,hCov⟩ := polynomial_cover_normalization P hm hd hv hreg
    have H := hCov B (regularUnit _ Q hQm (hQd.symm ▸ hd) hQr rfl)
    have hCp : Complex.logCapacity {z : ℂ | ‖P.eval z‖≤v} =
        v ^ ((P.natDegree:ℝ)⁻¹) := by
      conv_lhs => arg 1; ext z; rw [← Real.rpow_inv_natCast_pow hv.le hd.ne']
      exact Complex.logCapacity_lemniscate hm hd (Real.rpow_nonneg hv.le _)
    rwa [← hCp] at H
  intro P hm hd
  have H := polynomial_exact_from_regular_covers hB allRegular P hm hd
  norm_num [B,bound22] at H ⊢
  exact H

theorem theorem2b_from_distortion_and_certificate (hDist : ExteriorSharpDistortion)
    (hProp15 : LemniscateProp15) {K : Set ℂ} (hK : IsCompact K) :
    diskCoverContent K ≤ (11/5:ℝ)*Complex.logCapacity K :=
  compact_diskCoverContent_le_capacity_of_monic_cover (by norm_num)
    (theorem2a_from_distortion_and_certificate hDist hProp15) hK

end Lemniscate22
#print axioms Lemniscate22.theorem2a_from_distortion_and_certificate
#print axioms Lemniscate22.theorem2b_from_distortion_and_certificate
