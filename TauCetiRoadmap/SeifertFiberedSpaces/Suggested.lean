import Mathlib
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType
import TauCeti.AlgebraicTopology.EilenbergMacLane.Basic
import TauCeti.Geometry.Manifold.Basic
import TauCeti.Geometry.Manifold.BranchedCover
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.Orientation.OrientedAtlas
import TauCeti.Geometry.Manifold.Riemannian.GeometricStructure.Basic
import TauCeti.Geometry.Manifold.Riemannian.ModelGeometry.Basic
import TauCeti.LowDimTopology.SeifertFibration

/-!
# Seifert fibred spaces: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states suggested forms of some
of the roadmap's definitions and theorems against the pinned Mathlib and Tau Ceti, each with
`sorry`. It is not an exhaustive checklist; the markdown is definitive.

The carriers are Tau Ceti's Seifert fibrations `TauCeti.IsSeifertFibration` and
`TauCeti.IsSeifertFibered`, branched covers of surfaces `TauCeti.IsBranchedCover`, compact
connected manifolds `TauCeti.IsCompactConnectedSurface` and
`TauCeti.IsCompactConnectedThreeManifold`, and the Euler characteristic `TauCeti.eulerChar` of a
space of finite CW type.

Stated here: signatures and cone orbifolds with their orbifold Euler characteristic (§1.1),
orbifold covers and the multiplicativity of `χ°` (§1.2), the arithmetic of the `χ° = −1/42` check
(§1.1), the badness of the teardrop and the spindles (§1.5, for orbifold covers, which have
finite degree by the README's convention), the infinite cyclic normal fibre
subgroup of an aspherical Seifert fibred space (§2.2), the six geometries of closed orientable
Seifert fibred spaces (§4.2), the Seifert fibre space theorem for closed manifolds (§6.2), virtual
positive first Betti number (§7.2), and residual finiteness (§7.3).

The following headline theorems are not stated here, each for the reason given.
- Statements about the base orbifold of a Seifert fibration (§2.1 onwards: `χ°` of the base, the
  fibre exact sequence with its quotient `π₁ᵒʳᵇ(Q)`, the table of §4.2 indexed by `χ°(Q)` and
  `e(M)`, Lemma 4.12, the big centre theorem with its exceptional bases): they need the quotient
  `M/r` with its cone orbifold structure, whose construction is §2.1, and the orbifold fundamental
  group of §1.4. The six-geometry statement below records the conclusion without the table.
- The boundary action, fibre slips with the local and global forms of Calegari–Freedman–Walker's
  Lemma 6.16, and the gluing number (§§5.3–5.5): they need the oriented boundary tori of a Seifert
  piece with their fibre classes, which GraphManifolds §§1.2 and 2.1 construct, and the regluing of
  a manifold along tori.
- Scott's Theorems 3.8 and 3.9 and the uniqueness of fibrations (§§2.4, 4.4), and the
  Dehn–Nielsen–Baer theorem for cone orbifolds (§2.4): they compare fibrations through their base
  orbifolds and `π₁ᵒʳᵇ`, as in the first item.
- LERF (§7.3): neither Mathlib nor Tau Ceti has a carrier for subgroup separability; residual
  finiteness is stated instead.
-/

open scoped Manifold ContDiff
open Set

universe u

namespace TauCetiRoadmap.SeifertFiberedSpaces

/-! ## Layer 1: cone orbifolds -/

/-- The **signature** `(ε, g, b; m₁, …, mₖ)` of a cone orbifold: orientability of the underlying
surface, its genus (handles if orientable, cross-caps otherwise), its number of boundary circles,
and the multiset of cone orders. -/
structure OrbifoldSignature where
  /-- Whether the underlying surface is orientable. -/
  orientable : Bool
  /-- The genus of the underlying surface. -/
  genus : ℕ
  /-- The number of boundary circles. -/
  boundary : ℕ
  /-- The orders of the cone points. -/
  orders : Multiset ℕ
  /-- A nonorientable surface has at least one cross-cap. -/
  genus_pos : orientable = false → 0 < genus
  /-- Cone points have order at least `2`. -/
  two_le_orders : ∀ m ∈ orders, 2 ≤ m

namespace OrbifoldSignature

/-- The **orbifold Euler characteristic** `χ° = χ(|Q|) − Σᵢ (1 − 1/mᵢ)` of a signature. -/
def eulerChar (σ : OrbifoldSignature) : ℚ :=
  ((if σ.orientable then 2 - 2 * (σ.genus : ℚ) else 2 - (σ.genus : ℚ)) - σ.boundary) -
    (σ.orders.map fun m : ℕ => (1 - 1 / (m : ℚ))).sum

/-- The **bad** signatures with cone points only (Scott, Theorem 2.3): the teardrop `S²(p)`,
`p ≥ 2`, and the spindles `S²(p, q)`, `2 ≤ p < q`. -/
def IsBad (σ : OrbifoldSignature) : Prop :=
  σ.orientable = true ∧ σ.genus = 0 ∧ σ.boundary = 0 ∧
    ((∃ p, 2 ≤ p ∧ σ.orders = {p}) ∨ ∃ p q, 2 ≤ p ∧ p < q ∧ σ.orders = {p, q})

/-- The `(2, 3, 7)` triangle orbifold has `χ° = −1/42` (§1.1, Checks). -/
theorem eulerChar_two_three_seven :
    (⟨true, 0, 0, {2, 3, 7}, by simp, by simp⟩ : OrbifoldSignature).eulerChar = -1 / 42 := by
  simp [eulerChar]
  norm_num

end OrbifoldSignature

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace (EuclideanHalfSpace 2) X]
  [TopologicalSpace Y] [ChartedSpace (EuclideanHalfSpace 2) Y]

variable (X) in
/-- A **cone orbifold** structure on a surface `X`: an order function, positive, equal to `1` off
a finite set of interior points, the cone points. -/
structure ConeOrbifold where
  /-- The order of a point; `1` off the cone points. -/
  order : X → ℕ
  /-- Orders are positive. -/
  order_pos : ∀ x, 0 < order x
  /-- There are finitely many cone points. -/
  finite_conePoints : {x | order x ≠ 1}.Finite
  /-- Cone points are interior points. -/
  conePoints_interior : {x | order x ≠ 1} ⊆ (𝓡∂ 2).interior X

namespace ConeOrbifold

/-- The cone points of a cone orbifold. -/
def conePoints (Q : ConeOrbifold X) : Set X :=
  {x | Q.order x ≠ 1}

/-- The **orbifold Euler characteristic** `χ°(Q) = χ(|Q|) − Σ_{x cone} (1 − 1/m(x))`. -/
noncomputable def eulerChar (Q : ConeOrbifold X) [TauCeti.FiniteCWType X] : ℚ :=
  (TauCeti.eulerChar X : ℚ) - ∑ᶠ x : X, (1 - 1 / (Q.order x : ℚ))

/-- An **orbifold cover** `p : Q̃ → Q`: a branched cover of the underlying surfaces with marked
values `B` and exponents `e`, with `m̃(x) · e(x) = m(p x)` at every point. -/
def IsOrbifoldCover (Qt : ConeOrbifold X) (Q : ConeOrbifold Y) (p : X → Y) (B : Finset Y)
    (e : X → ℕ) : Prop :=
  TauCeti.IsBranchedCover p B e ∧ ∀ x, Qt.order x * e x = Q.order (p x)

/-- **Multiplicativity of `χ°`** (the orbifold Riemann–Hurwitz formula, §1.2): an orbifold cover
of degree `d` of compact surfaces satisfies `χ°(Q̃) = d · χ°(Q)`. -/
theorem eulerChar_eq_mul_of_isOrbifoldCover [TauCeti.FiniteCWType X] [TauCeti.FiniteCWType Y]
    (hX : TauCeti.IsCompactConnectedSurface X) (hY : TauCeti.IsCompactConnectedSurface Y)
    {Qt : ConeOrbifold X} {Q : ConeOrbifold Y} {p : X → Y} {B : Finset Y} {e : X → ℕ}
    (hp : IsOrbifoldCover Qt Q p B e) {d : ℕ} (hd : ∀ y ∉ B, (p ⁻¹' {y}).ncard = d) :
    Qt.eulerChar = d * Q.eulerChar := by
  sorry

/-- **The teardrop and the spindles are bad** (§1.5): a cone orbifold structure on the `2`-sphere
with one cone point, or with two cone points of distinct orders, is covered by no surface without
cone points. -/
theorem not_isOrbifoldCover_of_sphere (Q : ConeOrbifold Y)
    (hY : Nonempty (Y ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
    (hQ : (∃ y, Q.conePoints = {y}) ∨
      ∃ y z, Q.conePoints = {y, z} ∧ Q.order y ≠ Q.order z)
    (Z : Type u) [TopologicalSpace Z] [ChartedSpace (EuclideanHalfSpace 2) Z]
    (Qt : ConeOrbifold Z) (hQt : ∀ z, Qt.order z = 1) (p : Z → Y) (B : Finset Y) (e : Z → ℕ) :
    ¬ IsOrbifoldCover Qt Q p B e := by
  sorry

end ConeOrbifold

/-! ## Layer 2: the fibre subgroup -/

/-- **The fibre subgroup** (§2.2; Scott, Lemmas 3.1 and 3.2): the fundamental group of an
aspherical compact Seifert fibred space has an infinite cyclic normal subgroup, generated by a
regular fibre. -/
theorem exists_normal_zpowers_of_isAspherical {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace 3) M] (hM : TauCeti.IsCompactConnectedThreeManifold M)
    {r : Setoid M} (hr : TauCeti.IsSeifertFibration r) (x : M) (hx : TauCeti.IsAspherical M x) :
    ∃ g : FundamentalGroup M x, orderOf g = 0 ∧ (Subgroup.zpowers g).Normal := by
  sorry

/-! ## Closed orientable `3`-manifolds

As in GeometricTopology's `Suggested.lean`, a closed orientable `3`-manifold is a smooth compact
connected Hausdorff manifold modelled on `ℝ³` with an oriented smooth atlas
(`TauCeti.IsOrientedAtlas`). -/

section Closed

variable (M : Type u) [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
  [IsManifold (𝓡 3) ∞ M] [T2Space M] [CompactSpace M] [ConnectedSpace M]

/-! ## Layer 4: geometric structures -/

/-- **The six geometries** (§4.2; Scott, Theorem 5.3(ii)): a closed orientable Seifert fibred
space has a geometric structure modelled on `S³`, `E³`, `S² × ℝ`, `ℍ² × ℝ`, `Nil` or `SL₂~`. -/
theorem exists_hasGeometricStructure_of_isSeifertFibered
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (hM : TauCeti.IsSeifertFibered M) :
    ∃ G ∈ ({.spherical, .euclidean, .sphereProd, .hyperbolicProd, .nil, .sl2Tilde} :
      Set TauCeti.ModelGeometry), TauCeti.HasGeometricStructure M G := by
  sorry

/-! ## Layer 6: the Seifert fibre space theorem -/

/-- **The Seifert fibre space theorem** (§6.2; Waldhausen in the Haken case, §6.1): a closed
orientable irreducible `3`-manifold whose fundamental group has an infinite cyclic normal subgroup
is Seifert fibred. -/
theorem isSeifertFibered_of_normal_zpowers
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (hirr : TauCeti.IsSphereBoundsBall M) (x : M) (g : FundamentalGroup M x)
    (hg : orderOf g = 0) (hN : (Subgroup.zpowers g).Normal) :
    TauCeti.IsSeifertFibered M := by
  sorry

/-! ## Layer 7: finite covers and separability -/

/-- **Virtual positive first Betti number** (§7.2): a closed orientable Seifert fibred space with
infinite fundamental group has a finite cover whose fundamental group surjects onto `ℤ`. -/
theorem exists_finite_cover_surjective_int
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (hM : TauCeti.IsSeifertFibered M) (x : M) (hπ : Infinite (FundamentalGroup M x)) :
    ∃ (N : Type u) (_ : TopologicalSpace N) (_ : CompactSpace N) (p : N → M) (y : N),
      IsCoveringMap p ∧
        ∃ φ : FundamentalGroup N y →* Multiplicative ℤ, Function.Surjective φ := by
  sorry

end Closed

/-- **Residual finiteness** (§7.3; Scott): the fundamental group of a compact Seifert fibred space
is residually finite. -/
theorem residuallyFinite_fundamentalGroup {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace 3) M] (hM : TauCeti.IsCompactConnectedThreeManifold M)
    (hS : TauCeti.IsSeifertFibered M) (x : M) :
    Group.ResiduallyFinite (FundamentalGroup M x) := by
  sorry

end TauCetiRoadmap.SeifertFiberedSpaces
