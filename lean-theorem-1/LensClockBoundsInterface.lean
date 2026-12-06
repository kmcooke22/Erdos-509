import RationalLensArea
import ExactClockRational
namespace Lemniscate22
noncomputable section

structure LensClockBounds (Y : ℝ → ℝ) (T : ℝ) : Prop where
  mono : Monotone Y
  nonneg : ∀ u, 0≤u → 0≤Y u
  lens : ∀ θ, 0<θ → θ<Real.pi/2 → lensAreaRatio θ ≤ Y (angularClock θ)
  tail : ∀ u, T≤u → Y u = Real.exp (2*(u-T))

theorem lens_lookup_lower {Y T} (h : LensClockBounds Y T) {x u a : ℝ}
    (hx : 0<x) (hπ : x < Real.pi/2)
    (hclock : angularClock x≤u) (harea : a≤lensAreaRatio x) : a≤Y u :=
  harea.trans ((h.lens x hx hπ).trans (h.mono hclock))

theorem tail_lookup_lower {Y T} (h : LensClockBounds Y T) {u Tup a : ℚ}
    (hT : T≤Tup) (hu : Tup≤u) (hfuel : |2*(u-Tup)|≤2048)
    (ha : a≤(expBounds 12 (2*(u-Tup))).1) : (a:ℝ)≤Y u := by
  have HU : (Tup:ℝ)≤(u:ℝ) := by exact_mod_cast hu
  rw [h.tail _ (hT.trans HU)]
  exact exponential_tail_from_rational hT hfuel ha

end
end Lemniscate22
#print axioms Lemniscate22.lens_lookup_lower
#print axioms Lemniscate22.tail_lookup_lower
