module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Geometry.Convex.Cone.DualFinite
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Activation of projected products, part II: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and Tau Ceti and with `sorry`, the headline theorems of the roadmap that are statable at
the pins.

Stated here:
* the sandwich for polyhedral cones (README 3.10(e)), `polyhedralCone_sandwich`.

Not statable at the pins, each for want of carriers that neither Mathlib nor Tau Ceti has:
* capacity (README 1.3(b), (d)): solo prices, types and the entropy `H_x` of a map on a station
  need reels, their prices at a flavour and stations (PressureLawsAndTaggedPacketsPartIV §2.2),
  configurations and costs (PressureLawsAndTaggedPacketsPartII §§1.2–1.3) and sectors with their
  angular measure (PressureLawsAndTaggedPacketsPartIV §5.10);
* the pivot (README 1.5(c)): booths and offers on a station, built on the same carriers;
* the sandwich for sectors (README 3.10(c)): sectors and their cones
  (PressureLawsAndTaggedPacketsPartIV §5.10); it is the case of `polyhedralCone_sandwich` for the
  cones of sectors with the vertical form;
* the angular projection and the resolution over an apart family (README 3.12(d), 3.13(c)):
  signals on the symbol space of an environment, charts and galleries
  (ActivationOfProjectedProducts §§1.1–1.2), realms and agreement;
* the activation inequality as a property of a studio (README 4.15(c)): traces, feet and the
  entropy at a foot (ActivationOfProjectedProducts §§3.6–3.8, 4.11), besides the carriers above.
-/

@[expose] public section

namespace TauCetiRoadmap.ActivationOfProjectedProductsPartII

/-! ## Layer 3: polyhedral cones, splits and the angular projection -/

/-- **The sandwich for polyhedral cones** (README 3.10(e)). Let `V` be a finite-dimensional real
vector space and `X`, `Y`, `Z` polyhedral cones of `V`, that is, cones of the form
`{x | ∀ φ ∈ s, 0 ≤ φ x}` for a finite set `s` of linear forms (Mathlib `PointedCone.DualFG` for
the pairing of `V` with its dual). Let `ℓ` be a linear form that is positive at every nonzero
point of `X` and of `Y`. If the linear forms `a`, `b`, `c` satisfy `c (p + q) ≤ a p + b q`
whenever `p ∈ X`, `q ∈ Y`, `p + q ∈ Z` and `ℓ (p + q) = 1`, then some linear form `f` lies below
`a` on `X`, below `b` on `Y` and above `c` on `Z`.

The route eliminates the existential quantifiers of the set of pairs `(m, h)` with
`a p + b q - c (p + q - m) ≤ h` for some `p ∈ X`, `q ∈ Y`, `p + q - m ∈ Z` (Fourier–Motzkin
elimination, ConvexAnalysisAndDuality §1.5), observes that `(0, -1)` lies outside that polyhedral
cone, and reads `f` off a form that separates it. -/
theorem polyhedralCone_sandwich {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
    {X Y Z : PointedCone ℝ V}
    (hX : X.DualFG (LinearMap.id : Module.Dual ℝ V →ₗ[ℝ] Module.Dual ℝ V))
    (hY : Y.DualFG (LinearMap.id : Module.Dual ℝ V →ₗ[ℝ] Module.Dual ℝ V))
    (hZ : Z.DualFG (LinearMap.id : Module.Dual ℝ V →ₗ[ℝ] Module.Dual ℝ V))
    (ℓ : Module.Dual ℝ V) (hℓX : ∀ p ∈ X, p ≠ 0 → 0 < ℓ p) (hℓY : ∀ q ∈ Y, q ≠ 0 → 0 < ℓ q)
    (a b c : Module.Dual ℝ V)
    (h : ∀ p ∈ X, ∀ q ∈ Y, p + q ∈ Z → ℓ (p + q) = 1 → c (p + q) ≤ a p + b q) :
    ∃ f : Module.Dual ℝ V,
      (∀ p ∈ X, f p ≤ a p) ∧ (∀ q ∈ Y, f q ≤ b q) ∧ ∀ r ∈ Z, c r ≤ f r := by
  sorry

end TauCetiRoadmap.ActivationOfProjectedProductsPartII

