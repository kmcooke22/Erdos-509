import PolynomialMergerHeight
import PaperLib.Analysis.Complex.LogarithmicCapacity.Basic

namespace Lemniscate22
open Set Complex Polynomial
open scoped Polynomial

/-- A disconnected unit lemniscate reaches a full continuum at its
first connected logarithmic level, with capacity exactly exponential. -/
theorem polynomial_last_merger_full_continuum (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) (hbase : ¬ IsConnected {z : ℂ | ‖P.eval z‖ ≤ 1}) :
    ∃ t : ℝ, 0<t ∧ polynomialMergerConnectedHeights P P.natDegree = Ici t ∧
      let K := {z : ℂ | ‖P.eval z‖ ≤ Real.exp ((P.natDegree:ℝ)*t)}
      IsCompact K ∧ IsConnected K ∧ IsConnected Kᶜ ∧ Complex.logCapacity K = Real.exp t := by
  have hn : (0:ℝ)<P.natDegree := by exact_mod_cast hd
  have hb : 0 ∉ polynomialMergerConnectedHeights P P.natDegree := by
    simpa [polynomialMergerConnectedHeights] using hbase
  obtain ⟨t,ht,h⟩ := polynomial_last_merger_height hd hn hb
  have htc : t ∈ polynomialMergerConnectedHeights P P.natDegree :=
    h.symm ▸ (mem_Ici.mpr (le_refl t))
  refine ⟨t,ht,h,isCompact_polynomial_norm_sublevel P hd _,htc,?_,?_⟩
  · simpa only [compl_setOf,not_le] using polynomial_superlevel_connected P hd
      (Real.exp ((P.natDegree:ℝ)*t))
  · rw [show Real.exp ((P.natDegree:ℝ)*t) = (Real.exp t)^P.natDegree by
      rw [← Real.exp_nat_mul]]
    exact Complex.logCapacity_lemniscate hm hd (Real.exp_pos t).le

end Lemniscate22
#print axioms Lemniscate22.polynomial_last_merger_full_continuum
