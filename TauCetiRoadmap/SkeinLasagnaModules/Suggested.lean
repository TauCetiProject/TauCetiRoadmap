module

import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Order.WithBot
import TauCeti.Geometry.Manifold.ConnectedSum.Orientation
import TauCeti.Geometry.Manifold.ConnectedSum.Topology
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

The modules are stated for the instance `𝓗 = KhR_N`, the framed gl(N) homology, with the rank `N`
as a parameter (README §1.3); the definitions are meant for `N ≥ 2`, and the theorems assume it.

Stated here: the gl(N) skein lasagna module and its bigrading (README §§3.2, 3.3), the class of the
empty filling, invariance under orientation-preserving diffeomorphisms of pairs (§3.4), the
computation of the module of the four-sphere (§4.3), the connected-sum formula over a field for
closed four-manifolds (§4.4), the basis of the gl(2) Lee skein lasagna module (§7.2), the lasagna
`s`-invariant with `s(X; 0) ≤ 0` and its monotonicity under embeddings (§§7.3, 7.4), and the blob
complex with `H₀ ≅ S₀^N` (§§8.2, 8.3).

Not statable at the pins, and nothing is stated in their place: functorial link homologies in
3-spheres (README §1.2), which need links in abstract 3-spheres and surfaces in abstract
`S³ × [0, 1]` as carriers, and hence the module `S₀^𝓗` of a general theory; the framed gl(N)
homology `KhR_N` (Layer 1, from GlNLinkHomologyFunctoriality §8.3) and hence the ball isomorphism
`S₀^N(B⁴; L) ≅ KhR_N(L)` (§4.1) and the handle formulas (Layer 5); embedded surfaces (from
SurfacesInFourManifolds), and hence gluing along surfaces in three-manifolds (§3.4) and the genus
bounds (§7.4); the complement of an open ball as a manifold with boundary (GeometricTopology §1.2),
needed for `S₀^N(X) ≅ S₀^N(X ∖ int B⁴)` (§4.2); an orientation on a disjoint union, needed for the
disjoint-union formula (§3.4); and the products `S¹ × S³` and `S² × D²` as manifolds modelled on
`EuclideanSpace ℝ (Fin 4)` (§§4.5, 6.2).
-/

noncomputable section

open scoped Manifold ContDiff
open Set CategoryTheory

namespace TauCetiRoadmap.SkeinLasagnaModules

universe u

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

section Module

variable (R : Type u) [CommRing R]
variable {H : Type} [TopologicalSpace H] (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H)
variable (W : Type) [TopologicalSpace W] [ChartedSpace H W] [IsManifold I ∞ W] [CompactSpace W]
  [T2Space W]

/-- The gl(N) skein lasagna module `S₀^N(W; L; R)` of an oriented compact four-manifold `W` with a
framed link `L` in its boundary: lasagna fillings with labels in `KhR_N(−; R)` modulo the
replacement relation (Morrison–Walker–Wedrich, Definition 5.4; README §3.2). For `N = 2` it is
`S₀²`. -/
def skeinLasagnaModule (N : ℕ) (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ}
    (L : BoundaryFramedLink I W n) : ModuleCat.{u} R :=
  sorry

/-- The bidegree `(h, q)` part of `S₀^N(W; L; R)`, spanned by classes of fillings of that bidegree
(README §3.3). -/
def skeinLasagnaModuleBidegree (N : ℕ) (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ}
    (L : BoundaryFramedLink I W n) (h q : ℤ) : Submodule R (skeinLasagnaModule R I W N o L) :=
  sorry

/-- The skein lasagna module is the internal direct sum of its bidegree parts (README §3.3). -/
theorem isInternal_skeinLasagnaModuleBidegree (N : ℕ) (hN : 2 ≤ N)
    (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ} (L : BoundaryFramedLink I W n) :
    DirectSum.IsInternal fun hq : ℤ × ℤ ↦ skeinLasagnaModuleBidegree R I W N o L hq.1 hq.2 := by
  sorry

/-- The class `[∅]` of the empty filling: no input balls and the empty surface (README §4.3). -/
def emptyFillingClass (N : ℕ) (o : TauCeti.Manifold.Orientation I W (Fin 4)) :
    skeinLasagnaModule R I W N o (BoundaryFramedLink.empty I W) :=
  sorry

/-- The empty filling has bidegree `(0, 0)` (README §4.3). -/
theorem emptyFillingClass_mem_bidegree (N : ℕ) (hN : 2 ≤ N)
    (o : TauCeti.Manifold.Orientation I W (Fin 4)) :
    emptyFillingClass R I W N o ∈
      skeinLasagnaModuleBidegree R I W N o (BoundaryFramedLink.empty I W) 0 0 := by
  sorry

/-- An orientation-preserving diffeomorphism induces an isomorphism of skein lasagna modules
sending the empty filling to the empty filling (README §3.4). -/
theorem exists_iso_skeinLasagnaModule_of_diffeomorph
    (W' : Type) [TopologicalSpace W'] [ChartedSpace H W'] [IsManifold I ∞ W'] [CompactSpace W']
    [T2Space W'] (N : ℕ) (hN : 2 ≤ N) (o : TauCeti.Manifold.Orientation I W (Fin 4))
    (o' : TauCeti.Manifold.Orientation I W' (Fin 4)) (f : W ≃ₘ⟮I, I⟯ W')
    (hf : ∀ x, o.IsOrientationPreservingAt o' f x) :
    ∃ e : skeinLasagnaModule R I W N o (BoundaryFramedLink.empty I W) ≅
        skeinLasagnaModule R I W' N o' (BoundaryFramedLink.empty I W'),
      e.hom (emptyFillingClass R I W N o) = emptyFillingClass R I W' N o' := by
  sorry

/-- An orientation-preserving diffeomorphism of pairs `(W, L) → (W', L')`, carrying each component
and each framing tube of `L` to the corresponding one of `L'`, induces an isomorphism of skein
lasagna modules preserving the bigrading (README §3.4). -/
theorem exists_iso_skeinLasagnaModule_of_diffeomorph_of_link
    (W' : Type) [TopologicalSpace W'] [ChartedSpace H W'] [IsManifold I ∞ W'] [CompactSpace W']
    [T2Space W'] (N : ℕ) (hN : 2 ≤ N) (o : TauCeti.Manifold.Orientation I W (Fin 4))
    (o' : TauCeti.Manifold.Orientation I W' (Fin 4)) (f : W ≃ₘ⟮I, I⟯ W')
    (hf : ∀ x, o.IsOrientationPreservingAt o' f x) {n : ℕ} (L : BoundaryFramedLink I W n)
    (L' : BoundaryFramedLink I W' n) (hlink : ∀ i z, f (L.link i z) = L'.link i z)
    (htube : ∀ i p, f (L.tube i p) = L'.tube i p) :
    ∃ e : skeinLasagnaModule R I W N o L ≅ skeinLasagnaModule R I W' N o' L',
      ∀ h q, (skeinLasagnaModuleBidegree R I W N o L h q).map e.hom.hom =
        skeinLasagnaModuleBidegree R I W' N o' L' h q := by
  sorry

/-- The blob complex `B_*(W; L)` of gl(N) lasagna fields (Morrison–Walker, Definition 3.1.6; README
§8.2). -/
def blobComplex (N : ℕ) (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ}
    (L : BoundaryFramedLink I W n) : ChainComplex (ModuleCat.{u} R) ℕ :=
  sorry

/-- The zeroth homology of the gl(N) blob complex is the skein lasagna module (Morrison–Walker,
Proposition 3.1.1; README §8.3). -/
def blobComplexHomologyZeroIso (N : ℕ) (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ}
    (L : BoundaryFramedLink I W n) :
    (blobComplex R I W N o L).homology 0 ≅ skeinLasagnaModule R I W N o L :=
  sorry

end Module

section ConnectedSum

open TauCeti Topology
open scoped TensorProduct

/-- Over a field `k`, the skein lasagna module of the connected sum of closed oriented
four-manifolds, along balls inducing opposite orientations and with the orientation
`TauCeti.ConnectedSum.orientation`, is the tensor product of those of the summands
(Manolescu–Neithalath, Corollary 7.3; README §4.4), for `KhR_N`. The balls are asked to be local
diffeomorphisms of class `C^∞`, for the smooth structure, and of class `C¹`, for the
orientation. -/
theorem nonempty_iso_skeinLasagnaModule_connectedSum (k : Type u) [Field k] (N : ℕ) (hN : 2 ≤ N)
    {X Y : Type} [TopologicalSpace X] [ChartedSpace (EuclideanSpace ℝ (Fin 4)) X]
    [IsManifold (𝓡 4) ∞ X] [CompactSpace X] [T2Space X]
    [TopologicalSpace Y] [ChartedSpace (EuclideanSpace ℝ (Fin 4)) Y]
    [IsManifold (𝓡 4) ∞ Y] [CompactSpace Y] [T2Space Y]
    {e₁ : EuclideanSpace ℝ (Fin 4) → X} {e₂ : EuclideanSpace ℝ (Fin 4) → Y}
    (h₁ : IsOpenEmbedding e₁) (h₂ : IsOpenEmbedding e₂)
    (d₁ : IsLocalDiffeomorph (𝓡 4) (𝓡 4) ∞ e₁) (d₂ : IsLocalDiffeomorph (𝓡 4) (𝓡 4) ∞ e₂)
    (d₁' : IsLocalDiffeomorph (𝓡 4) (𝓡 4) 1 e₁) (d₂' : IsLocalDiffeomorph (𝓡 4) (𝓡 4) 1 e₂)
    (oX : Manifold.Orientation (𝓡 4) X (Fin 4)) (oY : Manifold.Orientation (𝓡 4) Y (Fin 4))
    (oE : Manifold.Orientation (𝓡 4) (EuclideanSpace ℝ (Fin 4)) (Fin 4))
    (he₁ : ∀ v ≠ 0, oE.IsOrientationPreservingAt oX e₁ v)
    (he₂ : ∀ v ≠ 0, oE.IsOrientationReversingAt oY e₂ v) :
    letI := ConnectedSum.chartedSpace (H := EuclideanSpace ℝ (Fin 4)) h₁ h₂
    haveI := ConnectedSum.isManifold (I := 𝓡 4) h₁ h₂ d₁ d₂
    haveI := ConnectedSum.compactSpace h₁ h₂
    haveI := ConnectedSum.t2Space h₁ h₂
    Nonempty (skeinLasagnaModule k (𝓡 4) (ConnectedSum e₁ e₂) N
        (ConnectedSum.orientation h₁ h₂ d₁' d₂' oX oY oE he₁ he₂)
        (BoundaryFramedLink.empty _ _) ≅
      ModuleCat.of k (skeinLasagnaModule k (𝓡 4) X N oX (BoundaryFramedLink.empty _ _) ⊗[k]
        skeinLasagnaModule k (𝓡 4) Y N oY (BoundaryFramedLink.empty _ _))) := by
  sorry

end ConnectedSum

/-- `S₀^N(S⁴; R)` is free of rank one on the class of the empty filling, for either orientation
(Manolescu–Neithalath, Proposition 1.6; Manolescu–Walker–Wedrich, Corollary 3.5; README §4.3). -/
theorem skeinLasagnaModule_sphere_basis (R : Type u) [CommRing R] (N : ℕ) (hN : 2 ≤ N)
    (o : TauCeti.Manifold.Orientation (𝓡 4)
      (Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) (Fin 4)) :
    ∃ b : Module.Basis (Fin 1) R (skeinLasagnaModule R (𝓡 4)
          (Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) N o (BoundaryFramedLink.empty _ _)),
      b 0 = emptyFillingClass R (𝓡 4) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) N o := by
  sorry

section LasagnaS

variable {H : Type} [TopologicalSpace H] (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H)
variable (X : Type) [TopologicalSpace X] [ChartedSpace H X] [IsManifold I ∞ X] [CompactSpace X]
  [T2Space X]

/-- The integral singular homology `H₂(X; ℤ)`. -/
abbrev H₂ : ModuleCat.{0} ℤ :=
  ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 2).obj
    (ModuleCat.of ℤ ℤ)).obj (TopCat.of X)

/-- The gl(2) Lee skein lasagna module `S₀^{Lee}(X; ∅)` over `ℚ` (README §§3.2, 7.2). -/
def leeSkeinLasagnaModule (o : TauCeti.Manifold.Orientation I X (Fin 4)) : ModuleCat.{0} ℚ :=
  sorry

/-- The canonical Lee lasagna generator `x_{α₊,α₋}` of a double class (Ren–Willis,
Definition 4.7; README §7.2). -/
def leeCanonicalGenerator (o : TauCeti.Manifold.Orientation I X (Fin 4)) (αp αm : H₂ X) :
    leeSkeinLasagnaModule I X o :=
  sorry

/-- The canonical generators form a basis of the Lee skein lasagna module (Ren–Willis,
Theorem 4.1; README §7.2). -/
theorem exists_basis_leeSkeinLasagnaModule (o : TauCeti.Manifold.Orientation I X (Fin 4)) :
    ∃ b : Module.Basis (H₂ X × H₂ X) ℚ (leeSkeinLasagnaModule I X o),
      ∀ α : H₂ X × H₂ X, b α = leeCanonicalGenerator I X o α.1 α.2 := by
  sorry

/-- The lasagna `s`-invariant `s(X; α)` of a compact oriented four-manifold: the quantum
filtration degree of the canonical Lee lasagna generator `x_{α,0}`, `⊥` when it vanishes
(Ren–Willis, Definition 4.10; README §7.3). -/
def lasagnaSInvariant (o : TauCeti.Manifold.Orientation I X (Fin 4)) (α : H₂ X) : WithBot ℤ :=
  sorry

/-- `s(X; 0) ≤ 0` (Ren–Willis, Corollary 4.19; README §7.4). -/
theorem lasagnaSInvariant_zero_le (o : TauCeti.Manifold.Orientation I X (Fin 4)) :
    lasagnaSInvariant I X o 0 ≤ 0 := by
  sorry

/-- For an orientation-preserving smooth embedding `i : X → X'` of compact oriented
four-manifolds, `s(X'; i_*α) ≤ s(X; α)` (Ren–Willis, Corollary 4.18; README §7.4). -/
theorem lasagnaSInvariant_map_le {H' : Type} [TopologicalSpace H']
    (I' : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H')
    (X' : Type) [TopologicalSpace X'] [ChartedSpace H' X'] [IsManifold I' ∞ X'] [CompactSpace X']
    [T2Space X'] (o : TauCeti.Manifold.Orientation I X (Fin 4))
    (o' : TauCeti.Manifold.Orientation I' X' (Fin 4)) (i : TauCeti.SmoothEmbedding I I' ∞ X X')
    (hi : ∀ x, o.IsOrientationPreservingAt o' i x) (α : H₂ X) :
    lasagnaSInvariant I' X' o'
        ((((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 2).obj
          (ModuleCat.of ℤ ℤ)).map (TopCat.ofHom i.toContinuousMap)).hom α) ≤
      lasagnaSInvariant I X o α := by
  sorry

end LasagnaS

end TauCetiRoadmap.SkeinLasagnaModules
