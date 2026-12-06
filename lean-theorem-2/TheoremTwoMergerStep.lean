import TheoremTwoScalarInterface
import PolynomialMergerActualRadius
import PolynomialMergerLabelledCapacity
import PolynomialMergerSideArea
import MergerSideContentBound
import ConvexCauchyWidth

namespace Lemniscate22
open Set Metric Complex Polynomial MeasureTheory
open scoped Polynomial

theorem covered_by_one_closed_disk {K : Set ℂ} {x : ℂ} {r : ℝ} (hK : K.Nonempty)
    (h : K ⊆ closedBall x r) : CoveredAtCost K r := by
  obtain ⟨z,hz⟩ := hK
  have hr : 0≤r := dist_nonneg.trans (mem_closedBall.mp (h hz))
  exact ⟨1,(fun _ => x),(fun _ => r),(fun _ => hr),
    (fun z hz => mem_iUnion.mpr ⟨0,h hz⟩),by simp⟩

/-- The last-merger step uses only the checked scalar certificate and
the classical exterior distortion interface. -/
theorem theorem_two_merger_step (hDist : ExteriorSharpDistortion) (hProp15 : LemniscateProp15)
    (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree)
    (hreg : (1:ℝ) ∉ criticalNormValues P)
    (hInd : ∀ (Q : ℂ[X]) (v : ℝ), Q.Monic → 0<Q.natDegree → 0<v →
      v ∉ criticalNormValues Q → (polynomialOpenComponents Q v).ncard <
        (polynomialOpenComponents P 1).ncard →
      CoveredAtCost {z : ℂ | ‖Q.eval z‖≤v}
        ((bound22:ℝ)*Complex.logCapacity {z : ℂ | ‖Q.eval z‖≤v}))
    {R : ℝ} (hR : (bound22:ℝ)<R) :
    CoveredAtCost (unitLemniscate P) R := by
  classical
  let B : ℝ := bound22
  have hB : 0<B := by norm_num [B,bound22]
  have hB₂ : 2<B := by norm_num [B,bound22]
  have hK : IsCompact (unitLemniscate P) := isCompact_polynomial_norm_sublevel P hd 1
  have hNon : (unitLemniscate P).Nonempty := by
    obtain ⟨z,hz⟩ := Complex.exists_root (Polynomial.natDegree_pos_iff_degree_pos.mp hd)
    refine ⟨z,?_⟩
    change ‖P.eval z‖≤1
    rw [hz.eq_zero,norm_zero]
    norm_num
  by_cases hC : IsConnected (unitLemniscate P)
  · have H := polynomial_connected_level_radii hDist P hm hd 0 (by
      simpa [unitLemniscate] using hC)
    obtain ⟨a,ha,_⟩ := H
    have h : unitLemniscate P ⊆ closedBall a 2 := by
      simpa only [mul_zero,Real.exp_zero,mul_one,unitLemniscate] using ha
    exact coveredAtCost_mono (covered_by_one_closed_disk hNon h) (hB₂.le.trans hR.le)
  · by_contra hNo
    have hreg' (z : ℂ) (hz : ‖P.eval z‖=1) : P.derivative.eval z ≠ 0 :=
      fun h => hreg ⟨z,h,hz⟩
    obtain ⟨T,hT,hcut,hTcomp,hTconn,_,_⟩ := polynomial_last_merger_full_continuum P hm hd hC
    obtain ⟨K,J,M,hKc,hJc,hKn,hJn,hdis,hcover,hM,hMhalf,hcK,hcJ,hCapK,hCapJ,hMK,hMJ,hSep⟩ :=
      polynomial_merger_capacity_decay_with_labelled_open_sides hm hd hreg' hT hcut
    have hCover0 : K∪J=unitLemniscate P := by
      simpa only [polynomialClosedLogSublevel,unitLemniscate,mul_zero,Real.exp_zero] using hcover
    obtain ⟨ι,κ,iι,iκ,E,F,hCardK,hCardJ,hEK,hFJ,hEKU,hFJU⟩ :=
      polynomial_merger_sides_smaller_connected_covers hd hKc hJc hKn hJn hdis hcover
    letI := iι
    letI := iκ
    have HK : diskCoverContent K ≤ B*Complex.logCapacity K := by
      rw [← hEKU]
      exact merger_side_content_bound E hEK (hEKU.symm ▸ hKc) (hEKU.symm ▸ hcK) hCardK hB hInd
    have HJ : diskCoverContent J ≤ B*Complex.logCapacity J := by
      rw [← hFJU]
      exact merger_side_content_bound F hFJ (hFJU.symm ▸ hJc) (hFJU.symm ▸ hcJ) hCardJ hB hInd
    let u := diskCoverContent K/B
    let v := diskCoverContent J/B
    let A := polynomialLogSublevelArea P P.natDegree T/Real.pi
    have hu : u≤widthA T M := by
      apply (div_le_iff₀ hB).mpr
      have he : Real.exp (-T*(1-M)/M) = widthA T M := by unfold widthA; congr 1; ring
      rw [mul_comm,← he]
      exact HK.trans (mul_le_mul_of_nonneg_left hCapK hB.le)
    have hv : v≤widthB T M := by
      apply (div_le_iff₀ hB).mpr
      have he : Real.exp (-T*M/(1-M)) = widthB T M := by unfold widthB; congr 1; ring
      rw [mul_comm,← he]
      exact HJ.trans (mul_le_mul_of_nonneg_left hCapJ hB.le)
    have hSpan : 1<u+v := by
      have hC0 : R≤diskCoverContent (unitLemniscate P) :=
        le_of_not_gt (fun h => hNo (coveredAtCost_of_content_lt hK.isBounded h))
      have hSum := diskCoverContent_union_le hKc.isBounded hJc.isBounded
      rw [hCover0] at hSum
      change 1<diskCoverContent K/B+diskCoverContent J/B
      rw [← add_div,lt_div_iff₀ hB,one_mul]
      exact hR.trans_le (hC0.trans hSum)
    have hKmass : 0<rootCountIn P K 0 := by
      by_contra! H
      have H' : rootCountIn P K 0=0 := Nat.eq_zero_of_le_zero H
      rw [hMK,H',Nat.cast_zero,zero_div] at hM
      exact (lt_irrefl 0) hM
    have hJmass : 0<rootCountIn P J 0 := by
      by_contra! H
      have H' : rootCountIn P J 0=0 := Nat.eq_zero_of_le_zero H
      rw [H',Nat.cast_zero,zero_div] at hMJ
      linarith
    have hAreas (x : ℝ) (hx : 0<x) (hx1 : x<1) (hl : x<u) (hr : 1-x<v) :
        (bound22:ℝ)^2*branchCost (definedY (T/M)) (definedY (T/(1-M))) x ≤ A := by
      have hNoK : ¬ FixedCoverAtCost K P.natDegree (B*x) := by
        intro H
        have H' := diskCoverContent_le_of_covered H.toCoveredAtCost
        exact (lt_div_iff₀ hB).mp hl |>.not_ge (by simpa only [mul_comm] using H')
      have hNoJ : ¬ FixedCoverAtCost J P.natDegree (B*(1-x)) := by
        intro H
        have H' := diskCoverContent_le_of_covered H.toCoveredAtCost
        exact (lt_div_iff₀ hB).mp hr |>.not_ge (by simpa only [mul_comm] using H')
      have H := polynomial_merger_two_side_area hm hd hT
        (mul_pos hB hx) (mul_pos hB (sub_pos.mpr hx1)) hcover hSep hKmass hJmass hNoK hNoJ
        (fun t _ hreg => polynomial_level_favard_of_cauchy convex_cauchy_width_law P hd t hreg)
      rw [← hMK,← hMJ] at H
      apply (le_div_iff₀ Real.pi_pos).mpr
      unfold branchCost
      change B^2*(definedY (T/M)*x^2+definedY (T/(1-M))*(1-x)^2)*Real.pi ≤ _
      convert H using 1 <;> ring
    have hPolya : A ≤ (Real.exp T)^2 := by
      apply (div_le_iff₀ Real.pi_pos).mpr
      simpa only [mul_comm] using polynomial_polya_area_verified P hm hd T
    obtain ⟨a,ha,hRad⟩ := polynomial_connected_level_radii hDist P hm hd T hTconn
    have hSub : unitLemniscate P ⊆ {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*T)} :=
      fun z hz => (show ‖P.eval z‖≤1 from hz).trans
        (Real.one_le_exp (mul_nonneg (Nat.cast_nonneg _) hT.le))
    have hb₁ : B < 2*Real.exp T := by
      by_contra! hn
      exact hNo (coveredAtCost_mono (covered_by_one_closed_disk hNon (hSub.trans ha))
        (hn.trans hR.le))
    have hb₂ : B< Real.exp T*((2-Real.sqrt (3/4))+
        Real.sqrt ((Real.log 7/2)*(1-A/(Real.exp T)^2))) := by
      have H : Real.sqrt (3/4) = Real.sqrt 3/2 := by
        rw [Real.sqrt_div (by norm_num : (0:ℝ)≤3),show Real.sqrt 4 = 2 from by norm_num]
      rw [H]
      by_contra! hn
      exact hNo (coveredAtCost_mono (covered_by_one_closed_disk hNon (hSub.trans hRad))
        (hn.trans hR.le))
    exact theorem_two_scalar_interface hProp15 hT hM hMhalf hu hv hSpan hAreas hPolya hb₁ hb₂

end Lemniscate22
#print axioms Lemniscate22.theorem_two_merger_step
