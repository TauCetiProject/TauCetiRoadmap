import Mathlib
import TauCeti.Geometry.Manifold.Basic
import TauCeti.Geometry.Manifold.LocallyFlat.Basic
import TauCeti.Geometry.Manifold.Orientation.Atlas
import TauCeti.Geometry.Manifold.Riemannian.Boundary.Weingarten.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume
import TauCeti.Geometry.Manifold.Riemannian.Immersion.Minimal
import TauCeti.Geometry.Manifold.SmoothIsotopy.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

/-!
# Minimal surfaces in three-manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the README whose
objects exist at the pins, together with the definitions they need, each with a real body.

Two definitions are stated.

* `IsWeaklyMeanConvex`, weak mean convexity of the boundary of a Riemannian manifold with
  boundary, through Tau Ceti's averaged boundary mean curvature `TauCeti.boundaryMeanCurvature`.
  README §1.1 owns this Lean predicate. MeanCurvatureFlowDictionary (open, pull request #6329,
  §6.1) defines the strict notion `IsMeanConvex` and names the weak notion only in prose; the
  predicate here agrees with that prose.
* `IsClosedEmbeddedMinimalSurface`, a closed embedded minimal surface: a compact nonempty
  surface with a Riemannian metric and a closed embedding that is a minimal immersion in the
  sense of Tau Ceti's `TauCeti.IsMinimalImmersion` (isometric for the given source metric, with
  vanishing mean curvature vector).

The theorems stated are the positive scalar curvature obstruction of Schoen and Yau (README
§5.4), the equivariant sphere theorem (README §6.6), the Simon–Smith existence theorem (README
§10.2) and its sphere case (README §10.3), the theorem of Collin, Hauswirth, Mazet and Rosenberg
that a cusped hyperbolic manifold contains a compact embedded minimal surface (README §9.5), and
the isotopy of a non-separating incompressible surface in a closed hyperbolic manifold to an
embedded minimal surface (README §8.5 item 3). The least-area property and the theorems about
finite-energy maps of Riemann surfaces and branched minimal immersions need carriers that README
Layer 2 builds (Sobolev maps of Riemann surfaces, their energy and area) and are not stated here.
-/

noncomputable section

open Bundle
open scoped Manifold ContDiff Pointwise

namespace TauCetiRoadmap.MinimalSurfacesInThreeManifolds

universe u

/-- The boundary of a Riemannian `(n + 1)`-manifold with boundary is **weakly mean convex** if its
mean curvature with respect to the inward unit normal is nonnegative at every boundary point
(README §1.1, which owns this predicate). It agrees with the weak mean convexity that
MeanCurvatureFlowDictionary §6.1 (open, pull request #6329) defines in prose, and is implied by
that roadmap's strict `IsMeanConvex`. Tau Ceti's `TauCeti.boundaryMeanCurvature` is averaged:
it is `1/n` times the unaveraged mean curvature `H` of the README's Conventions. -/
def IsWeaklyMeanConvex (n : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [IsManifold (𝓡∂ (n + 1)) 2 M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
      (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)] : Prop :=
  ∀ q : (𝓡∂ (n + 1)).boundary M, 0 ≤ TauCeti.boundaryMeanCurvature q

section MinimalSurface

variable {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
  [IsManifold (𝓡 3) 2 M] [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
  [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
    (fun x : M ↦ TangentSpace (𝓡 3) x)]

/-- A **closed embedded minimal surface** in a Riemannian three-manifold, for an ambient
Levi-Civita connection `cov`: the source `S` is a compact nonempty surface with a Riemannian metric,
and `f` is a closed embedding that is a minimal immersion, isometric for that metric. -/
def IsClosedEmbeddedMinimalSurface
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (S : Type) [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
    [IsManifold (𝓡 2) 2 S] [RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x)]
    (f : S → M) : Prop :=
  CompactSpace S ∧ Nonempty S ∧ Topology.IsClosedEmbedding f ∧
    TauCeti.IsMinimalImmersion (𝓡 2) cov f

end MinimalSurface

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
smoothly on a closed orientable three-manifold with nontrivial `π₂`, there is an essential locally
flat embedded two-sphere each of whose translates is equal to it or disjoint from it. With the
trivial group this is GeometricTopology's `sphere_theorem` for closed manifolds, whose hypotheses
are copied. -/
theorem exists_equivariant_essential_sphere (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [T2Space M]
    [SecondCountableTopology M] [CompactSpace M]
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

/-- **Simon–Smith, Pitts** (README §10.2): every closed Riemannian three-manifold contains a
closed embedded minimal surface. -/
theorem exists_closedEmbeddedMinimalSurface
    (M : Type*) [TopologicalSpace M] [T2Space M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) 2 M] [CompactSpace M] [Nonempty M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hcov : cov.IsLeviCivitaConnection) :
    ∃ (S : Type) (_ : TopologicalSpace S) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 2)) S)
      (_ : IsManifold (𝓡 2) 2 S) (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x))
      (f : S → M), IsClosedEmbeddedMinimalSurface cov S f := by
  sorry

/-- **Simon–Smith** (README §10.3): every Riemannian three-sphere contains an embedded minimal
two-sphere. -/
theorem exists_embeddedMinimalSphere_of_homeomorph_sphere
    (M : Type*) [TopologicalSpace M] [T2Space M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) 2 M]
    (hM : Nonempty (M ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hcov : cov.IsLeviCivitaConnection) :
    ∃ (S : Type) (_ : TopologicalSpace S) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 2)) S)
      (_ : IsManifold (𝓡 2) 2 S) (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x))
      (f : S → M), IsClosedEmbeddedMinimalSurface cov S f ∧
        Nonempty (S ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  sorry

/-- **Collin–Hauswirth–Mazet–Rosenberg, Theorem A** (README §9.5): a noncompact complete hyperbolic
three-manifold of finite volume contains a compact embedded minimal surface. -/
theorem exists_closedEmbeddedMinimalSurface_of_finiteVolume_hyperbolic
    (M : Type*) [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := M)) (hfin : g.HasFiniteVolume)
    (hnc : ¬ CompactSpace M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x) := ⟨g.metric.toRiemannianMetric⟩
    ∀ cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
        (fun x : M ↦ TangentSpace (𝓡 3) x),
      cov.IsLeviCivitaConnection →
      ∃ (S : Type) (_ : TopologicalSpace S) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 2)) S)
        (_ : IsManifold (𝓡 2) 2 S) (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x))
        (f : S → M), IsClosedEmbeddedMinimalSurface cov S f := by
  sorry

/-- **Incompressible surfaces in closed hyperbolic manifolds** (Schoen–Yau, Freedman–Hass–Scott,
Meeks–Simon–Yau; README §8.5 item 3 with §7.4): in a closed hyperbolic three-manifold, a smoothly
embedded closed incompressible surface with infinite fundamental group and connected complement is
smoothly isotopic to an embedded minimal surface (indeed to a least-area one, which this file does
not state). -/
theorem smoothIsotopic_minimalImmersion_of_incompressible
    (M : Type*) [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    (g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := M))
    (S : Type) [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
    [IsManifold (𝓡 2) ∞ S] [CompactSpace S] [ConnectedSpace S]
    (f₀ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯) (hemb : Manifold.IsSmoothEmbedding (𝓡 2) (𝓡 3) ∞ f₀)
    (hinc : ∀ s : S, Function.Injective (FundamentalGroup.map ⟨f₀, f₀.contMDiff.continuous⟩ s))
    (hπ : ∀ s : S, Infinite (FundamentalGroup S s))
    (hns : IsConnected (Set.range f₀)ᶜ) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x) := ⟨g.metric.toRiemannianMetric⟩
    ∀ cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
        (fun x : M ↦ TangentSpace (𝓡 3) x),
      cov.IsLeviCivitaConnection →
      ∃ (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x)) (f₁ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯),
        TauCeti.SmoothIsotopic f₀ f₁ ∧ TauCeti.IsMinimalImmersion (𝓡 2) cov f₁ := by
  sorry

end TauCetiRoadmap.MinimalSurfacesInThreeManifolds
