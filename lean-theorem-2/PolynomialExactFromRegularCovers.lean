import FixedCoverCompression
import PolynomialRegularComponentMeasures
import LemniscateCompactTransfer

namespace Lemniscate22
open Set Metric Complex Polynomial
open scoped Polynomial

/-- A uniform bound on regular sublevels gives exact attainment on the
unit level, including at a critical value. -/
theorem polynomial_exact_from_regular_covers {B : ℝ} (hB : 0<B)
    (hReg : ∀ (P : ℂ[X]) (v : ℝ), P.Monic → 0<P.natDegree → 0<v →
      v ∉ criticalNormValues P →
      CoveredAtCost {z : ℂ | ‖P.eval z‖≤v} (B*Complex.logCapacity {z : ℂ | ‖P.eval z‖≤v}))
    (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree) :
    CoveredAtCost (unitLemniscate P) B := by
  classical
  let W := polynomialOpenComponents P 1
  letI : Fintype W := (polynomialOpenComponents_finite P hd 1).fintype
  let E (w : W) := closure (w : Set ℂ)
  have hE : (⋃ i, E i) = unitLemniscate P := polynomialOpenComponents_closure_union P hd zero_lt_one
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
  let c := (1+R/B)/2
  have hcp : 1<c := by
    dsimp [c]
    linarith [(lt_div_iff₀ hB).mpr (by simpa using hR : 1*B<R)]
  have hcr : B*c<R := by
    dsimp [c]
    field_simp
    nlinarith
  have hbnd : 1<c^P.natDegree := one_lt_pow₀ hcp hd.ne'
  have hfin := finite_criticalNormValues P hd
  obtain ⟨v,hv,hvc⟩ := ((Set.Ioo_infinite hbnd).diff hfin).nonempty
  have hv_pos : 0<v := zero_lt_one.trans hv.1
  let s := v^((P.natDegree:ℝ)⁻¹)
  have hs : 0<s := Real.rpow_pos_of_pos hv_pos _
  have hsp : s^P.natDegree=v := Real.rpow_inv_natCast_pow hv_pos.le hd.ne'
  have hs_c : s<c := (pow_lt_pow_iff_left₀ hs.le (zero_lt_one.trans hcp).le hd.ne').mp
    (hsp.symm ▸ hv.2)
  have hCv := hReg P v hm hd hv_pos hvc
  have cap : Complex.logCapacity {z : ℂ | ‖P.eval z‖≤v} = s := by
    rw [← hsp]
    exact Complex.logCapacity_lemniscate hm hd hs.le
  rw [cap] at hCv
  have hGoal : CoveredAtCost (unitLemniscate P) R := by
    obtain ⟨n,a,r,hr,hcov,hsum⟩ := hCv
    refine ⟨n,a,r,hr,?_,hsum.trans ?_⟩
    · intro z hz
      exact hcov ((show ‖P.eval z‖≤1 from hz).trans hv.1.le)
    · exact (mul_le_mul_of_nonneg_left hs_c.le hB.le).trans hcr.le
  change FixedCoverAtCost (unitLemniscate P) (Fintype.card W) R
  rw [← hE] at hGoal ⊢
  exact fixed_cover_compress_connected E hConn (fun _ => isClosed_closure) hGoal

end Lemniscate22
#print axioms Lemniscate22.polynomial_exact_from_regular_covers
