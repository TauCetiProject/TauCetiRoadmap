module

import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Order.WithBot
import TauCeti.Geometry.Manifold.Instances.ClosedBall.Basic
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

Stated here: the skein lasagna module and its bigrading (README §§3.2, 3.3), the class of the
empty filling, invariance under orientation-preserving diffeomorphisms (§3.4), the computation of
the module of the four-sphere (§4.3), and the lasagna `s`-invariant with `s(X; 0) ≤ 0` (§§7.3,
7.4).

Not statable at the pins, and nothing is stated in their place: the framed gl(2) homology `KhR₂`
(Layer 1, from Gl2LinkHomologyFunctoriality §8.3) and hence the ball isomorphism
`S₀²(B⁴; L) ≅ KhR₂(L)` (§4.1), embedded surfaces and two-handle attachment (Layer 5), and the blob
complex (Layer 8).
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

/-- The gl(2) skein lasagna module `S₀²(W; L; R)` of an oriented compact four-manifold `W` with a
framed link `L` in its boundary: lasagna fillings with labels in `KhR₂(−; R)` modulo the
replacement relation (Morrison–Walker–Wedrich, Definition 5.4; README §3.2). -/
def skeinLasagnaModule (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ}
    (L : BoundaryFramedLink I W n) : ModuleCat.{u} R :=
  sorry

/-- The bidegree `(h, q)` part of `S₀²(W; L; R)`, spanned by classes of fillings of that bidegree
(README §3.3). -/
def skeinLasagnaModuleBidegree (o : TauCeti.Manifold.Orientation I W (Fin 4)) {n : ℕ}
    (L : BoundaryFramedLink I W n) (h q : ℤ) : Submodule R (skeinLasagnaModule R I W o L) :=
  sorry

/-- The skein lasagna module is the internal direct sum of its bidegree parts (README §3.3). -/
theorem isInternal_skeinLasagnaModuleBidegree (o : TauCeti.Manifold.Orientation I W (Fin 4))
    {n : ℕ} (L : BoundaryFramedLink I W n) :
    DirectSum.IsInternal fun hq : ℤ × ℤ ↦ skeinLasagnaModuleBidegree R I W o L hq.1 hq.2 := by
  sorry

/-- The class `[∅]` of the empty filling: no input balls and the empty surface (README §4.3). -/
def emptyFillingClass (o : TauCeti.Manifold.Orientation I W (Fin 4)) :
    skeinLasagnaModule R I W o (BoundaryFramedLink.empty I W) :=
  sorry

/-- The empty filling has bidegree `(0, 0)` (README §4.3). -/
theorem emptyFillingClass_mem_bidegree (o : TauCeti.Manifold.Orientation I W (Fin 4)) :
    emptyFillingClass R I W o ∈
      skeinLasagnaModuleBidegree R I W o (BoundaryFramedLink.empty I W) 0 0 := by
  sorry

/-- An orientation-preserving diffeomorphism induces an isomorphism of skein lasagna modules
sending the empty filling to the empty filling (README §3.4). -/
theorem exists_iso_skeinLasagnaModule_of_diffeomorph
    (W' : Type) [TopologicalSpace W'] [ChartedSpace H W'] [IsManifold I ∞ W'] [CompactSpace W']
    [T2Space W'] (o : TauCeti.Manifold.Orientation I W (Fin 4))
    (o' : TauCeti.Manifold.Orientation I W' (Fin 4)) (f : W ≃ₘ⟮I, I⟯ W')
    (hf : ∀ x, o.IsOrientationPreservingAt o' f x) :
    ∃ e : skeinLasagnaModule R I W o (BoundaryFramedLink.empty I W) ≅
        skeinLasagnaModule R I W' o' (BoundaryFramedLink.empty I W'),
      e.hom (emptyFillingClass R I W o) = emptyFillingClass R I W' o' := by
  sorry

end Module

/-- `S₀²(S⁴; R)` is free of rank one on the class of the empty filling, for either orientation
(Manolescu–Neithalath, Proposition 1.6; Manolescu–Walker–Wedrich, Corollary 3.5; README §4.3). -/
theorem skeinLasagnaModule_sphere_basis (R : Type u) [CommRing R]
    (o : TauCeti.Manifold.Orientation (𝓡 4)
      (Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) (Fin 4)) :
    ∃ b : Module.Basis (Fin 1) R (skeinLasagnaModule R (𝓡 4)
          (Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) o (BoundaryFramedLink.empty _ _)),
      b 0 = emptyFillingClass R (𝓡 4) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1) o := by
  sorry

section LasagnaS

variable {H : Type} [TopologicalSpace H] (I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 4)) H)
variable (X : Type) [TopologicalSpace X] [ChartedSpace H X] [IsManifold I ∞ X] [CompactSpace X]
  [T2Space X]

/-- The integral singular homology `H₂(X; ℤ)`. -/
abbrev H₂ : ModuleCat.{0} ℤ :=
  ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 2).obj
    (ModuleCat.of ℤ ℤ)).obj (TopCat.of X)

/-- The lasagna `s`-invariant `s(X; α)` of a closed oriented four-manifold: the quantum filtration
degree of the canonical Lee lasagna generator `x_{α,0}`, `⊥` when it vanishes (Ren–Willis,
Definition 4.10; README §7.3). -/
def lasagnaSInvariant (o : TauCeti.Manifold.Orientation I X (Fin 4)) (α : H₂ X) : WithBot ℤ :=
  sorry

/-- `s(X; 0) ≤ 0` (Ren–Willis, Corollary 4.19; README §7.4). -/
theorem lasagnaSInvariant_zero_le (o : TauCeti.Manifold.Orientation I X (Fin 4)) :
    lasagnaSInvariant I X o 0 ≤ 0 := by
  sorry

end LasagnaS

end TauCetiRoadmap.SkeinLasagnaModules
