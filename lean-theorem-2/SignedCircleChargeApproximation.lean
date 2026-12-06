import SignedCircleChargeCrossBound
import PolynomialBaseChargeEnergy

namespace Lemniscate22
open Set Complex Polynomial Finset
open scoped Polynomial

noncomputable section

def finiteCircleCross {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι → ℂ) (b : κ → ℂ) (r : ℝ) : ℝ :=
  (∑ i, ∑ j, circleChargeInteraction (a i) (b j) r) /
    ((Fintype.card ι:ℝ)*(Fintype.card κ:ℝ))

def finiteSignedCircleEnergy {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι → ℂ) (b : κ → ℂ) (r : ℝ) : ℝ :=
  finiteCircleChargeEnergy a r+finiteCircleChargeEnergy b r+2*finiteCircleCross a b r

/-- The discrete regularized signed charges achieve the energy upper bound
arbitrarily closely, with arbitrarily small fixed radius. This uses no
equilibrium-measure existence theorem. -/
theorem exists_signed_circle_charge_energy_near_cap {P : ℂ[X]} (hm : P.Monic)
    (hd : 0<P.natDegree) (hreg : ∀ z, ‖P.eval z‖=1 → P.derivative.eval z ≠ 0)
    {K : Set ℂ} (hK : IsCompact K) (hKD : K ⊆ {z : ℂ | ‖P.eval z‖ ≤ 1})
    (hcap : 0<Complex.logCapacity K) {ε R : ℝ} (hε : 0<ε) (hR : 0<R) :
    ∃ (n k : ℕ) (a : Fin (n+1) → ℂ) (b : Fin (P.natDegree*k) → ℂ) (r : ℝ),
      0<n ∧ 0<k ∧ 0<r ∧ r≤R ∧ Function.Injective a ∧ Function.Injective b ∧
      (∀ i, a i ∈ K) ∧ (∀ j, ‖P.eval (b j)‖=1) ∧
      polynomialUnitCharge P k = ∏ j, (X-C (b j)) ∧
      finiteSignedCircleEnergy a b r ≤ -Real.log (Complex.logCapacity K)+ε := by
  let C := Complex.logCapacity K
  have hnD : (1:ℝ) ≤ P.natDegree := by exact_mod_cast hd
  let δ := ε/8
  have hδ : 0<δ := by dsimp [δ]; positivity
  obtain ⟨ρ,hρ,hρa⟩ := exists_circle_charge_cross_radius P hd hδ
  let r := min ρ R
  have hr : 0<r := lt_min hρ hR
  have hrρ : r≤ρ := min_le_left _ _
  have hrR : r≤R := min_le_right _ _
  obtain ⟨n₀,hn₀⟩ := exists_nat_ge ((|Real.log C-Real.log r|+1)/(ε/4))
  let n := max 1 n₀
  have hn : 0<n := Nat.zero_lt_one.trans_le (le_max_left _ _)
  have hni : ((|Real.log C-Real.log r|+1)/(ε/4)) ≤ (n:ℝ) :=
    hn₀.trans (by exact_mod_cast le_max_right 1 n₀)
  have hKN : K.Infinite := by
    intro hFin
    exact hcap.ne' (Complex.logCapacity_of_finite hFin)
  let e := hKN.natEmbedding _
  let a₀ (i : Fin (n+1)) : ℂ := e i.val
  have ha₀ (i : Fin (n+1)) : a₀ i ∈ K := (e i.val).property
  have hia₀ : Function.Injective a₀ :=
    fun i j h => Fin.ext (e.injective (Subtype.ext h))
  obtain ⟨a,ha,hia,hamax⟩ := exists_max_feketeTotal hK ha₀ hia₀
  obtain ⟨k₀,hk₀⟩ := exists_nat_ge ((|Real.log r|+2*Real.log 2+1)/(ε/4))
  obtain ⟨k,b,hk₀k,hk,hib,hb,hQ,hbE⟩ := exists_poly_base_charge_with_energy_bound hm hd hreg k₀
  refine ⟨n,k,a,b,r,hn,hk,hr,hrR,hia,hib,ha,hb,hQ,?_⟩
  have EA := finiteCircleChargeEnergy_fekete_bound hn hK ha hia hcap hamax hr
  change finiteCircleChargeEnergy a r ≤ -(Real.log r + n*Real.log C)/(n+1:ℝ) at EA
  have EA' : finiteCircleChargeEnergy a r ≤ -Real.log C+ε/4 := by
    have H := (div_le_iff₀ (by positivity : 0<ε/4)).mp hni
    apply EA.trans
    apply (div_le_iff₀ (by positivity : 0<(n:ℝ)+1)).mpr
    nlinarith [le_abs_self (Real.log C-Real.log r),hε]
  have EB := hbE r hr
  letI : Nonempty (Fin (P.natDegree*k)) := ⟨⟨0,Nat.mul_pos hd hk⟩⟩
  have HC := average_circleCharge_cross_le a b hQ hr hδ.le
    (fun i w hw z hz => hρa r hr hrρ (a i) (hKD (ha i)) w hw z hz)
  rw [Fintype.card_fin] at HC
  have HM : ((|Real.log r|+2*Real.log 2+1)/(ε/4)) ≤ (k:ℝ) :=
    hk₀.trans (by exact_mod_cast hk₀k)
  have hkpos : 0 < (k:ℝ) := by exact_mod_cast hk
  have hDp : (0:ℝ)<((P.natDegree*k:ℕ):ℝ) := by exact_mod_cast Nat.mul_pos hd hk
  have HC' : (-Real.log r+2*Real.log 2+2*(k:ℝ)*δ)/((P.natDegree*k:ℕ):ℝ) ≤ ε/2 := by
    apply (div_le_iff₀ hDp).mpr
    push_cast
    have H := (div_le_iff₀ (by positivity : 0<ε/4)).mp HM
    have H' : (ε/2)*(k:ℝ) ≤ (ε/2)*((P.natDegree:ℝ)*(k:ℝ)) :=
      mul_le_mul_of_nonneg_left (by nlinarith [hnD,hkpos]) (by positivity)
    dsimp [δ]
    nlinarith [neg_le_abs (Real.log r),H,H']
  have HCross : finiteCircleCross a b r ≤ (Real.log 2+(k:ℝ)*δ)/((P.natDegree*k:ℕ):ℝ) := by
    unfold finiteCircleCross
    simpa only [Fintype.card_fin] using HC
  have EBC : finiteCircleChargeEnergy b r + 2*finiteCircleCross a b r ≤ ε/2 := by
    calc
      _ ≤ -Real.log r/((P.natDegree*k:ℕ):ℝ) +
          2*((Real.log 2+(k:ℝ)*δ)/((P.natDegree*k:ℕ):ℝ)) :=
        add_le_add EB (mul_le_mul_of_nonneg_left HCross (by norm_num))
      _ = (-Real.log r+2*Real.log 2+2*(k:ℝ)*δ)/((P.natDegree*k:ℕ):ℝ) := by ring
      _ ≤ _ := HC'
  unfold finiteSignedCircleEnergy
  linarith only [EA',EBC,hε]

end
end Lemniscate22
#print axioms Lemniscate22.exists_signed_circle_charge_energy_near_cap
