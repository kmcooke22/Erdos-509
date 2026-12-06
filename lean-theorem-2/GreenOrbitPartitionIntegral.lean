import GreenOrbitAngularIntegral
import Mathlib.GroupTheory.Perm.Cycle.Basic
open scoped BigOperators
namespace Lemniscate22
open Set Real Function MeasureTheory
noncomputable section

abbrev GreenCycles {ι : Type*} (σ : Equiv.Perm ι) := Quotient (Equiv.Perm.SameCycle.setoid σ)

def greenCycleRep {ι : Type*} {σ : Equiv.Perm ι} (c : GreenCycles σ) : ι := c.out

/-- Reindex sheet labels by their cycle representative and turn number. -/
def greenCycleEnumerate {ι : Type*} [Finite ι] (σ : Equiv.Perm ι) :
    (Σ c : GreenCycles σ, Fin (minimalPeriod σ (greenCycleRep c))) ≃ ι := by
  classical
  apply Equiv.ofBijective (fun p => (σ^p.2.val) (greenCycleRep p.1))
  have qrep (c : GreenCycles σ) (j : ℕ) :
      (Quotient.mk (Equiv.Perm.SameCycle.setoid σ) ((σ^j) (greenCycleRep c))) = c := by
    have H : σ.SameCycle (greenCycleRep c) ((σ^j) (greenCycleRep c)) :=
      Equiv.Perm.SameCycle.rfl.pow_right
    exact (Quotient.sound H.symm).trans (Quotient.out_eq c)
  refine ⟨?_,?_⟩
  · rintro ⟨c,k⟩ ⟨d,l⟩ h
    have E : c=d := (qrep c k.val).symm.trans
      ((congrArg (Quotient.mk (Equiv.Perm.SameCycle.setoid σ)) h).trans (qrep d l.val))
    subst d
    have K : k=l := by
      apply Fin.ext
      apply (iterate_eq_iterate_iff_of_lt_minimalPeriod k.isLt l.isLt).mp
      simpa only [Equiv.Perm.coe_pow] using h
    cases K
    rfl
  · intro j
    let c : GreenCycles σ := Quotient.mk (Equiv.Perm.SameCycle.setoid σ) j
    let a := greenCycleRep c
    have E : σ.SameCycle a j := Quotient.exact (Quotient.out_eq c)
    obtain ⟨k,_,hk⟩ := E.exists_pow_eq'
    let m := minimalPeriod σ a
    have hm : 0 < m := minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts a)
    refine ⟨⟨c,⟨k%m,Nat.mod_lt _ hm⟩⟩,?_⟩
    change (σ^(k%m)) a=j
    rw [Equiv.Perm.coe_pow,iterate_mod_minimalPeriod_eq,← Equiv.Perm.coe_pow]
    exact hk

/-- The sum of full contour integrals, one per cycle, equals the sum
over all the one-turn angular sheets used in the area formula. -/
theorem green_all_cycles_angular_integral {ι : Type*} [Fintype ι]
    (σ : Equiv.Perm ι) [Fintype (GreenCycles σ)]
    (f : ι → ℝ → ℝ) (hc : ∀ i, Continuous (f i))
    (hstep : ∀ i θ, f i (θ+2*π) = f (σ i) θ) :
    (∑ c : GreenCycles σ,
      ∫ θ in 0..(minimalPeriod σ (greenCycleRep c):ℝ)*(2*π), f (greenCycleRep c) θ) =
        ∑ i : ι, ∫ θ in Ioc (-π) π, f i θ := by
  classical
  let g (i : ι) := ∫ θ in Ioc (-π) π, f i θ
  calc
    _ = ∑ c : GreenCycles σ, ∑ k : Fin (minimalPeriod σ (greenCycleRep c)),
        g ((σ^k.val) (greenCycleRep c)) := by
      refine Finset.sum_congr rfl fun c hc' => ?_
      rw [green_orbit_angular_integral σ f hc hstep]
      exact (Fin.sum_univ_eq_sum_range (fun k => g ((σ^k) (greenCycleRep c))) _).symm
    _ = ∑ p : (Σ c : GreenCycles σ, Fin (minimalPeriod σ (greenCycleRep c))),
        g ((greenCycleEnumerate σ) p) := by
      rw [Fintype.sum_sigma]
      rfl
    _ = _ := Equiv.sum_comp (greenCycleEnumerate σ) g

end
end Lemniscate22
#print axioms Lemniscate22.green_all_cycles_angular_integral
