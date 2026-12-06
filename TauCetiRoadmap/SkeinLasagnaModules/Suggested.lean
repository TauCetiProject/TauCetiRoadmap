module

import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Order.WithBot
import TauCeti.Geometry.Manifold.Instances.ClosedBall.Basic
import TauCeti.Geometry.Manifold.SmoothEmbedding.Basic
import TauCeti.Geometry.Manifold.Orientation.Preserving
import TauCeti.KnotTheory.SmoothLink.Basic

/-!
# Skein lasagna modules: target signatures

This file is not the roadmap and is not exhaustive. The definitive document is `README.md`. This
file states some of the roadmap's headline objects and theorems against the pinned Mathlib and
Tau Ceti, each with `sorry`.

Four-manifolds are compact Hausdorff smooth manifolds modelled on a model with corners `I` on
`EuclideanSpace ℝ (Fin 4)`, with an orientation `TauCeti.Manifold.Orientation I W (Fin 4)` as data.
Links in the boundary are framed smooth links `TauCeti.SmoothLinkEmbedding` with a framing tube
for each component, lying in `I.boundary W`.

Stated here: framed links in a manifold and in the boundary of a four-manifold (README,
Conventions 3), and lasagna `s`-type invariants (`LasagnaSInvariant`): invariants of compact
oriented four-manifolds with the two properties of the Ren–Willis lasagna `s`-invariant used for
`s(X; 0) ≤ 0`, monotonicity along embeddings (Ren–Willis, Corollary 4.18; README §7.4) and the
value on the four-ball (their Theorem 4.11 (1); README §7.3), together with `s(X; 0) ≤ 0` for any
such invariant (their Corollary 4.19; README §7.4).

Not statable at the pins, and nothing is stated in their place: functorial link homologies in
3-spheres (README §1.2), which need links in abstract 3-spheres and surfaces in abstract
`S³ × [0, 1]` as carriers, and hence the module `S₀^𝓗` of a general theory; the framed gl(N)
homology `KhR_N` and its Lee specialization (Layer 1, from GlNLinkHomologyFunctoriality §§7, 8.3),
which are the labels of lasagna fillings. Without these carriers there is no gl(N) skein lasagna
module `S₀^N(W; L; R)` with its bigrading and empty-filling class (§§3.2, 3.3, 4.3), no blob
complex (§8.2), and no gl(2) Lee skein lasagna module with its canonical generators (§7.2); so
the README targets about them (invariance under diffeomorphisms of pairs, §3.4; the four-sphere,
§4.3; the connected-sum formula, §4.4; the Ren–Willis basis theorem, §7.2; the construction of the
lasagna `s`-invariant and its monotonicity, §§7.3, 7.4; `H₀` of the blob complex, §8.3) are
stated only in prose. Also missing: the ball isomorphism `S₀^N(B⁴; L) ≅ KhR_N(L)` (§4.1) and the
handle formulas (Layer 5); embedded surfaces (from SurfacesInFourManifolds), and hence gluing
along surfaces in three-manifolds (§3.4) and the genus bounds (§7.4); the complement of an open
ball as a manifold with boundary (GeometricTopology §1.2), needed for
`S₀^N(X) ≅ S₀^N(X ∖ int B⁴)` (§4.2); an orientation on a disjoint union, needed for the
disjoint-union formula (§3.4); and the products `S¹ × S³` and `S² × D²` as manifolds modelled on
`EuclideanSpace ℝ (Fin 4)` (§§4.5, 6.2).
-/

noncomputable section

open scoped Manifold ContDiff
open Set CategoryTheory

namespace TauCetiRoadmap.SkeinLasagnaModules

/-- A framed link with `n` components in a manifold `Y`: a smooth link together with, for each
component, an embedded tube `S¹ × ℝ² → Y` whose core is the component (README, Conventions 3). -/
structure FramedLink {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) (Y : Type*) [TopologicalSpace Y] [ChartedSpace H Y] (n : ℕ) where
  /-- The underlying link. -/
  link : TauCeti.SmoothLinkEmbedding I Y n
  /-- The framing tube of each component. -/
  tube : Fin n → TauCeti.SmoothEmbedding ((𝓡 1).prod (𝓡 2)) I ∞
    (Circle × EuclideanSpace ℝ (Fin 2)) Y
  tube_zero : ∀ i z, tube i (z, 0) = link i z
  pairwiseDisjoint_tube : Pairwise fun i j ↦ Disjoint (range (tube i)) (range (tube j))

/-- The empty framed link. -/
def FramedLink.empty {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
    (I : ModelWithCorners ℝ E H) (Y : Type*) [TopologicalSpace Y] [ChartedSpace H Y] :
    FramedLink I Y 0 where
  link := ⟨Fin.elim0, fun i ↦ Fin.elim0 i⟩
  tube := Fin.elim0
  tube_zero i := Fin.elim0 i
  pairwiseDisjoint_tube i := Fin.elim0 i

/-- A framed link in the boundary of `W`: its framing tubes lie in `I.boundary W`
(README, Conventions 3). -/
structure BoundaryFramedLink {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] (I : ModelWithCorners ℝ E H) (W : Type*) [TopologicalSpace W]
    [ChartedSpace H W] (n : ℕ) extends FramedLink I W n where
  range_tube_subset : ∀ i, range (tube i) ⊆ I.boundary W

/-- The empty link in the boundary. -/
def BoundaryFramedLink.empty {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] (I : ModelWithCorners ℝ E H) (W : Type*) [TopologicalSpace W]
    [ChartedSpace H W] : BoundaryFramedLink I W 0 where
  toFramedLink := FramedLink.empty I W
  range_tube_subset i := Fin.elim0 i

/-- The integral singular homology `H₂(X; ℤ)`. -/
abbrev H₂ (X : Type) [TopologicalSpace X] : ModuleCat.{0} ℤ :=
  ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 2).obj
    (ModuleCat.of ℤ ℤ)).obj (TopCat.of X)

/-- The map `H₂(X; ℤ) → H₂(X'; ℤ)` induced by a continuous map. -/
abbrev H₂.map {X X' : Type} [TopologicalSpace X] [TopologicalSpace X'] (f : C(X, X')) :
    H₂ X ⟶ H₂ X' :=
  ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 2).obj
    (ModuleCat.of ℤ ℤ)).map (TopCat.ofHom f)

/-- A *lasagna `s`-type invariant*: an invariant `s(X; α) ∈ ℤ ∪ {−∞}` of compact oriented
four-manifolds `X` and classes `α ∈ H₂(X; ℤ)` that does not increase along orientation-preserving
smooth embeddings, `s(X'; i_*α) ≤ s(X; α)`, and vanishes on the closed four-ball at `α = 0`, for
either orientation.

The Ren–Willis lasagna `s`-invariant `s(X; α) := q(x_{α,0})` (Ren–Willis, Definition 4.10;
README §7.3) is such an invariant, by their Corollary 4.18 (`map_le`, README §7.4) and their
Theorem 4.11 (1) for `L = ∅` (`ball`, README §7.3). Constructing it needs the gl(2) Lee skein
lasagna module and its canonical generators, which are not available here (see the module
docstring). -/
structure LasagnaSInvariant where
  /-- The value `s(X; α)`. -/
  toFun : ∀ {H : Type} [TopologicalSpace H] (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H)
    (X : Type) [TopologicalSpace X] [ChartedSpace H X] [IsManifold I ∞ X] [CompactSpace X]
    [T2Space X], TauCeti.Manifold.Orientation I X (Fin 4) → H₂ X → WithBot ℤ
  /-- Monotonicity along orientation-preserving smooth embeddings (Ren–Willis, Corollary 4.18). -/
  map_le : ∀ {H : Type} [TopologicalSpace H]
    (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H)
    (X : Type) [TopologicalSpace X] [ChartedSpace H X] [IsManifold I ∞ X] [CompactSpace X]
    [T2Space X] {H' : Type} [TopologicalSpace H']
    (I' : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H')
    (X' : Type) [TopologicalSpace X'] [ChartedSpace H' X'] [IsManifold I' ∞ X'] [CompactSpace X']
    [T2Space X'] (o : TauCeti.Manifold.Orientation I X (Fin 4))
    (o' : TauCeti.Manifold.Orientation I' X' (Fin 4)) (i : TauCeti.SmoothEmbedding I I' ∞ X X'),
    (∀ x, o.IsOrientationPreservingAt o' i x) → ∀ α : H₂ X,
      toFun I' X' o' ((H₂.map i.toContinuousMap).hom α) ≤ toFun I X o α
  /-- The value on the closed four-ball at `α = 0` (Ren–Willis, Theorem 4.11 (1) with `L = ∅`). -/
  ball : ∀ o : TauCeti.Manifold.Orientation (𝓡∂ 4)
      (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 4)) 1) (Fin 4),
    toFun (𝓡∂ 4) (Metric.closedBall (0 : EuclideanSpace ℝ (Fin 4)) 1) o 0 = 0

/-- `s(X; 0) ≤ 0` for a nonempty compact oriented four-manifold and any lasagna `s`-type
invariant, in particular for the Ren–Willis lasagna `s`-invariant (Ren–Willis, Corollary 4.19;
README §7.4): embed a small closed ball in the interior of `X`. -/
theorem LasagnaSInvariant.toFun_zero_le (s : LasagnaSInvariant) {H : Type} [TopologicalSpace H]
    (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H) (X : Type) [TopologicalSpace X]
    [ChartedSpace H X] [IsManifold I ∞ X] [CompactSpace X] [T2Space X] [Nonempty X]
    (o : TauCeti.Manifold.Orientation I X (Fin 4)) :
    s.toFun I X o 0 ≤ 0 := by
  sorry

end TauCetiRoadmap.SkeinLasagnaModules
