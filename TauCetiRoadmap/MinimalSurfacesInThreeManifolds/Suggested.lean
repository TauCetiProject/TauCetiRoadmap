import Mathlib
import TauCeti.Geometry.Manifold.Basic
import TauCeti.Geometry.Manifold.LocallyFlat.Basic
import TauCeti.Geometry.Manifold.Orientation.Atlas
import TauCeti.Geometry.Manifold.Riemannian.Boundary.Weingarten.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

/-!
# Minimal surfaces in three-manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the README whose
objects exist at the pins, together with the one definition they need, which has a real body.

One definition is stated: `IsWeaklyMeanConvex`, weak mean convexity of the boundary of a
Riemannian manifold with boundary, through Tau Ceti's averaged boundary mean curvature
`TauCeti.boundaryMeanCurvature`. Its owner is the roadmap MeanCurvatureFlowDictionary (open,
pull request #6329, §6.1); it is copied here with that attribution and is not a new definition.

The theorems stated are the positive scalar curvature obstruction of Schoen and Yau (README §5.4)
and the equivariant sphere theorem of Meeks, Simon and Yau (README §6.6), whose hypotheses and
conclusions are topological and curvature conditions available at the pins. The remaining
headline theorems are about finite-energy maps of Riemann surfaces, branched minimal immersions
and least-area representatives, whose carriers the README builds in Layer 2 and consumes from the
MinimalSurfaces sub-roadmap of RiemannianGeometry (§6.3b); they are not stated here.
-/

noncomputable section

open Bundle
open scoped Manifold ContDiff Pointwise

namespace TauCetiRoadmap.MinimalSurfacesInThreeManifolds

universe u

/-- The boundary of a Riemannian `(n + 1)`-manifold with boundary is **weakly mean convex** if its
mean curvature with respect to the inward unit normal is nonnegative at every boundary point
(README §1.1). The definition is MeanCurvatureFlowDictionary §6.1's (open, pull request #6329),
stated with Tau Ceti's averaged `TauCeti.boundaryMeanCurvature`, which is `1/n` times the
unaveraged mean curvature `H` of the README's Conventions. -/
def IsWeaklyMeanConvex (n : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [IsManifold (𝓡∂ (n + 1)) 2 M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
      (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)] : Prop :=
  ∀ q : (𝓡∂ (n + 1)).boundary M, 0 ≤ TauCeti.boundaryMeanCurvature q

/-- **Schoen–Yau** (README §5.4): a closed connected Riemannian three-manifold of positive scalar
curvature admits no map from a closed connected surface with infinite fundamental group (a closed
surface of nonpositive Euler characteristic) that is injective on fundamental groups. The proof
minimizes area among maps inducing the given homomorphism (README §5.3) and tests stability of the
least-area surface with the constant function. -/
theorem not_injective_fundamentalGroupMap_of_scalarCurvature_pos
    (M : Type*) [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    (hM : TauCeti.IsClosedConnectedThreeManifold M)
    (g : Bundle.ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hg : ∀ x, 0 < g.scalarCurvature x)
    (S : Type*) [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
    (hS : TauCeti.IsClosedConnectedSurface S) (s : S) (hπ : Infinite (FundamentalGroup S s))
    (f : C(S, M)) :
    ¬ Function.Injective (FundamentalGroup.map f s) := by
  sorry

/-- **The equivariant sphere theorem** (Meeks–Simon–Yau; README §6.6): if a finite group acts
smoothly on an orientable three-manifold without boundary with nontrivial `π₂`, there is an
essential locally flat embedded two-sphere each of whose translates is equal to it or disjoint
from it. With the trivial group this is GeometricTopology's `sphere_theorem`, whose hypotheses
are copied. -/
theorem exists_equivariant_essential_sphere (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [T2Space M]
    [SecondCountableTopology M]
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (G : Type*) [Group G] [Finite G] [MulAction G M]
    (hG : ∀ γ : G, ContMDiff (𝓡 3) (𝓡 3) ∞ (fun x : M ↦ γ • x))
    (x : M) (h : Nontrivial (HomotopyGroup.Pi 2 M x)) :
    ∃ f : C((TopCat.sphere 2 : TopCat.{u}), M), Topology.IsClosedEmbedding f ∧
      TauCeti.IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ f ∧
      (∀ y : M, ¬ f.Homotopic (ContinuousMap.const _ y)) ∧
      ∀ γ : G, γ • Set.range f = Set.range f ∨ Disjoint (γ • Set.range f) (Set.range f) := by
  sorry

end TauCetiRoadmap.MinimalSurfacesInThreeManifolds
