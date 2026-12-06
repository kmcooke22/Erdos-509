import ConvexCauchyWidth
import PolynomialFavardAssembly

namespace Lemniscate22
open scoped Polynomial

/-- Theorem 1(a): a finite cover attained at the stated infinite product. -/
theorem theorem1a_exact_product (P : ℂ[X]) (hm : P.Monic)
    (hd : 0 < P.natDegree) :
    CoveredAtCost (unitLemniscate P) (∏' m : ℕ, statedLensConstantFactor m) :=
  polynomial_cover_at_stated_constant_of_favard P hm hd
    (fun t _ hreg => polynomial_level_favard_of_cauchy convex_cauchy_width_law P hd t hreg)

/-- Theorem 1(c): strict comparison with 2.4. -/
theorem theorem1c_exact_product_lt_24 :
    (∏' m : ℕ, statedLensConstantFactor m) < (12:ℝ)/5 :=
  lens_exact_stated_product_lt_24

end Lemniscate22
#print axioms Lemniscate22.theorem1a_exact_product
#print axioms Lemniscate22.theorem1c_exact_product_lt_24
