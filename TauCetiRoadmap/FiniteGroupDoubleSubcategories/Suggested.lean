import Mathlib

/-!
Suggested scalar interfaces only. `README.md` specifies the full categorical targets.

None of the roadmap's headline theorems is stated here, and the statements below are not its
acceptance test. At the pins, Tau Ceti has projective representations and twisted group algebras
but no twisted double, no braided category `Rep(D^κ(G))` and no fusion-subcategory or
de-equivariantization carrier, so each headline lacks a carrier:

* the classification of README 1.4 lacks the embedded fusion subcategories of `Rep(D^κ(G))` and
  the scalar-action subcategory `S(K, H, B)` itself;
* the nondegeneracy and prime criterion of README 3.2 lacks the modular category `Rep(D^κ(G))`,
  its categorical centralizers and the tensor factorization;
* the recognition theorem of README 5.3 lacks Tannakian subcategories, de-equivariantization and
  the pointed Morita witnesses;
* the nilpotency statement of README 6.4 lacks the upper and lower central series of a fusion
  category.

What is stated is the scalar and group-theoretic part of README 1.1 and 3.2, at the pins: the
transgression of a 3-cocycle parameter `κ`, the three displayed laws of a `G`-invariant
κ-bicharacter with its inverse transpose, and the centrality of `K ⊓ H` under `K ⊔ H = ⊤`.
-/

namespace TauCetiRoadmap.FiniteGroupDoubleSubcategories

variable {G : Type*} [Group G]

/-- The transgression `β_a(x, y) = κ(a, x, y) κ(x, y, (xy)⁻¹ a (xy)) / κ(x, x⁻¹ a x, y)` of the
source double parameter `κ = Ω⁻¹`, as displayed in the Conventions of `README.md`. For a normalized
3-cocycle `κ`, this is a 2-cocycle on `C_G(a)`, not on the whole group in general. -/
def beta (κ : G → G → G → ℂˣ) (a x y : G) : ℂˣ :=
  κ a x y * κ x y ((x * y)⁻¹ * a * (x * y)) * (κ x (x⁻¹ * a * x) y)⁻¹

/-- The three displayed laws of a `G`-invariant κ-bicharacter `B` on a subgroup pair `(K, H)`, as
in the Conventions of `README.md`. Normality and elementwise centralization are separate theorem
hypotheses. The twisting is by
`beta κ`, so this is not an ordinary bicharacter: the first two laws carry a `β` factor, and the
third is invariance under twisted conjugation rather than plain conjugation invariance. -/
structure IsInvariantBicharacter (κ : G → G → G → ℂˣ) (K H : Subgroup G) (B : G → G → ℂˣ) :
    Prop where
  /-- `B(a, h h') = β_a(h, h')⁻¹ B(a, h) B(a, h')`. -/
  map_mul_right : ∀ a ∈ K, ∀ h ∈ H, ∀ h' ∈ H,
    B a (h * h') = (beta κ a h h')⁻¹ * B a h * B a h'
  /-- `B(a a', h) = β_h(a, a') B(a, h) B(a', h)`. -/
  map_mul_left : ∀ a ∈ K, ∀ a' ∈ K, ∀ h ∈ H,
    B (a * a') h = beta κ h a a' * B a h * B a' h
  /-- `B(x⁻¹ a x, h) = β_a(x, h) β_a(x h, x⁻¹) β_a(x, x⁻¹)⁻¹ B(a, x h x⁻¹)`. -/
  conj_invariant : ∀ a ∈ K, ∀ h ∈ H, ∀ x : G,
    B (x⁻¹ * a * x) h =
      beta κ a x h * beta κ a (x * h) x⁻¹ * (beta κ a x x⁻¹)⁻¹ * B a (x * h * x⁻¹)

/-- The inverse transpose of a `G`-invariant κ-bicharacter on `(K, H)` is a `G`-invariant
κ-bicharacter on `(H, K)`; the transpose alone has parameter `κ⁻¹`. This is the pairing of the
centralizer `S(H, K, (Bᵒᵖ)⁻¹)` in README 1.2. The cocycle and normalization assumptions are on
`κ`, and the normal subgroups `K` and `H` must centralize each other. -/
theorem isInvariantBicharacter_inverseTranspose {κ : G → G → G → ℂˣ} {K H : Subgroup G}
    (hκ : ∀ g₁ g₂ g₃ g₄ : G,
      κ g₂ g₃ g₄ * κ g₁ (g₂ * g₃) g₄ * κ g₁ g₂ g₃ =
        κ (g₁ * g₂) g₃ g₄ * κ g₁ g₂ (g₃ * g₄))
    (hκ1 : ∀ g l : G, κ g 1 l = 1) [K.Normal] [H.Normal]
    (hcomm : ∀ a ∈ K, ∀ b ∈ H, a * b = b * a)
    {B : G → G → ℂˣ} (hB : IsInvariantBicharacter κ K H B) :
    IsInvariantBicharacter κ H K fun h a ↦ (B a h)⁻¹ := by
  sorry

/-- Centralization and generation make the intersection central in the whole group. -/
theorem intersection_central_of_join_top (K H : Subgroup G)
    (hcomm : ∀ a ∈ K, ∀ b ∈ H, a * b = b * a)
    (hjoin : K ⊔ H = ⊤) :
    ∀ a ∈ K ⊓ H, ∀ g : G, a * g = g * a := by
  sorry

end TauCetiRoadmap.FiniteGroupDoubleSubcategories
