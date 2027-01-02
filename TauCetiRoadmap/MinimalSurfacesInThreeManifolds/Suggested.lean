import Mathlib
import TauCeti.Geometry.Manifold.Basic
import TauCeti.Geometry.Manifold.LocallyFlat.Basic
import TauCeti.Geometry.Manifold.Orientation.Atlas
import TauCeti.Geometry.Manifold.Riemannian.Boundary.Weingarten.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume
import TauCeti.Geometry.Manifold.Riemannian.Immersion.Minimal
import TauCeti.Geometry.Manifold.Riemannian.Pullback.Basic
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
import TauCeti.Geometry.Manifold.SmoothIsotopy.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

/-!
# Minimal surfaces in three-manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states, against the
pinned Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the README whose
objects exist at the pins, together with the definitions they need, each with a real body.

Three definitions are stated.

* `IsWeaklyMeanConvex`, weak mean convexity of the boundary of a Riemannian manifold with
  boundary, through Tau Ceti's averaged boundary mean curvature `TauCeti.boundaryMeanCurvature`.
  README §1.1 owns this Lean predicate. MeanCurvatureFlowDictionary §6.1 defines the strict
  notion `IsMeanConvex` and names the weak notion only in prose; the predicate here agrees with
  that prose.
* `IsClosedEmbeddedMinimalSurface`, a closed embedded minimal surface: a compact nonempty
  surface with a Riemannian metric and a closed embedding that is a minimal immersion in the
  sense of Tau Ceti's `TauCeti.IsMinimalImmersion` (isometric for the given source metric, with
  vanishing mean curvature vector).
* `immersionArea`, the area of a smooth immersion of a surface into a Riemannian three-manifold:
  the Riemannian volume `TauCeti.riemannianVolume` of the source for the pulled-back metric
  `Bundle.ContMDiffRiemannianMetric.pullback` (README, Conventions).

The theorems stated are the positive scalar curvature obstruction of Schoen and Yau (README
§5.4), the equivariant Dehn's lemma and loop theorem (README §6.4), the equivariant sphere
theorem (README §6.6), the isotopy of a non-separating incompressible surface to an embedded
least-area minimal surface in a closed hyperbolic manifold (README §8.5 item 3) and in an
orientable cusped hyperbolic manifold of finite volume (Collin–Hauswirth–Mazet–Rosenberg,
Theorem B; README §9.2), the theorem of Collin, Hauswirth, Mazet and Rosenberg that an orientable
cusped hyperbolic manifold of finite volume contains a compact embedded minimal surface (README
§9.5), the Simon–Smith existence theorem (README §10.2) and its sphere case (README §10.3).

Not statable at the pins:
* the Plateau problem (README §§3.1–3.3), the minimal spheres generating `π₂` (README §4.3), the
  existence of incompressible branched minimal surfaces (README §5.3), the embeddedness of
  least-area discs and spheres (README §§6.2, 6.3, 6.5) and the Freedman–Hass–Scott theorem
  (README §8.1): they concern maps of Riemann surfaces that minimize energy or area among Sobolev
  maps, and branched minimal immersions, and the pins have neither the Sobolev maps of a Riemann
  surface into a manifold with their energy and area (README Layer 2) nor a branched minimal
  immersion (Tau Ceti's `TauCeti.IsMinimalImmersion` is an immersion);
* isotopy minimization in a general mean-convex ambient (README §§7.3, 7.4, 8.3): its conclusions
  are stated through the boundary of a regular neighbourhood of a surface, with parallel sheets
  over two-sided and double sheets over one-sided components, and the pins have no such boundary
  surface (Tau Ceti's `TauCeti.IsTubularNeighborhood` gives the neighbourhood only); the
  hyperbolic cases, in which the surface is isotopic to an embedded least-area minimal surface,
  are stated;
* the properly embedded case of README §9.3, for noncompact surfaces of finite topology: least
  area on compact subsets compares each compact subdomain with every compact surface having the
  same boundary and homotopic to it relative to that boundary, for which the pins have no carrier;
* the finite total curvature and the asymptotics of the ends (README §9.4): the ends are described
  in the cusp coordinates of GeometricTopology §7.3.1, which the pins do not provide;
* the realisation of the width (README §§10.1, 10.2): the pins have no generalized families of
  surfaces with finitely many singular points, nor their saturations; the existence of a closed
  embedded minimal surface is stated.
-/

noncomputable section

open Bundle
open scoped Manifold ContDiff Pointwise ENNReal

namespace TauCetiRoadmap.MinimalSurfacesInThreeManifolds

universe u

/-! ## Layer 1: the ambient: mean-convex boundary and barriers -/

/-- The boundary of a Riemannian `(n + 1)`-manifold with boundary is **weakly mean convex** if its
mean curvature with respect to the inward unit normal is nonnegative at every boundary point
(README §1.1, which owns this predicate). It agrees with the weak mean convexity that
MeanCurvatureFlowDictionary §6.1 defines in prose, and is implied by
that roadmap's strict `IsMeanConvex`. Tau Ceti's `TauCeti.boundaryMeanCurvature` is averaged:
it is `1/n` times the unaveraged mean curvature `H` of the README's Conventions. -/
def IsWeaklyMeanConvex (n : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [IsManifold (𝓡∂ (n + 1)) 2 M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)]
    [IsContMDiffRiemannianBundle (𝓡∂ (n + 1)) 1 (EuclideanSpace ℝ (Fin (n + 1)))
      (fun x : M ↦ TangentSpace (𝓡∂ (n + 1)) x)] : Prop :=
  ∀ q : (𝓡∂ (n + 1)).boundary M, 0 ≤ TauCeti.boundaryMeanCurvature q

/-! ## Surfaces in a Riemannian three-manifold (README, Conventions) -/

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

/-- The **area** of a smooth immersion `f` of a surface `S` into a three-manifold with a smooth
Riemannian metric `g`: the Riemannian volume of `S` for the metric that `g` induces through `f`,
`(v, w) ↦ g(df v, df w)` (README, Conventions). -/
def immersionArea {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M]
    (g : Bundle.ContMDiffRiemannianMetric (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    {S : Type} [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
    [IsManifold (𝓡 2) ∞ S] [MeasurableSpace S] [BorelSpace S] [LindelofSpace S]
    (f : C^∞⟮𝓡 2, S; 𝓡 3, M⟯) (hinj : ∀ x, Function.Injective (mfderiv (𝓡 2) (𝓡 3) f x)) :
    ℝ≥0∞ :=
  letI : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x) :=
    ⟨(g.pullback f (f.contMDiff.of_le le_rfl) hinj).toRiemannianMetric⟩
  letI : IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin 2))
      (fun x : S ↦ TangentSpace (𝓡 2) x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := 𝓡 2) (n := ∞) (F := EuclideanSpace ℝ (Fin 2))
      (V := fun x : S ↦ TangentSpace (𝓡 2) x)
  TauCeti.riemannianVolume (𝓡 2) S Set.univ

/-! ## Layer 5: incompressible minimal surfaces of higher genus -/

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

/-! ## Layer 6: embeddedness: Dehn's lemma, the loop theorem and the sphere theorem -/

/-- **The equivariant Dehn's lemma and loop theorem** (Meeks–Yau; README §6.4): if a finite group
acts smoothly on a compact three-manifold with boundary, and the inclusion of the boundary is not
injective on fundamental groups at some boundary point, there is a properly embedded smooth disc
whose boundary circle is not nullhomotopic in the boundary (it does not extend over the disc as a
map into the boundary) and each of whose translates is equal to it or disjoint from it. -/
theorem exists_equivariant_essential_disc (M : Type u) [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanHalfSpace 3) M] [IsManifold (𝓡∂ 3) ∞ M] [CompactSpace M]
    (G : Type*) [Group G] [Finite G] [MulAction G M]
    (hG : ∀ γ : G, ContMDiff (𝓡∂ 3) (𝓡∂ 3) ∞ (fun x : M ↦ γ • x))
    (x : (𝓡∂ 3).boundary M)
    (hker : ¬ Function.Injective
      (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ x :
        FundamentalGroup ((𝓡∂ 3).boundary M) x → FundamentalGroup M x.1)) :
    ∃ (D : Type) (_ : TopologicalSpace D) (_ : ChartedSpace (EuclideanHalfSpace 2) D)
      (_ : IsManifold (𝓡∂ 2) ∞ D)
      (_ : Nonempty (D ≃ₜ Metric.closedBall (0 : EuclideanSpace ℝ (Fin 2)) 1)) (f : D → M),
      Manifold.IsSmoothEmbedding (𝓡∂ 2) (𝓡∂ 3) ∞ f ∧
        f ⁻¹' (𝓡∂ 3).boundary M = (𝓡∂ 2).boundary D ∧
        (¬ ∃ F : C(D, (𝓡∂ 3).boundary M), ∀ z ∈ (𝓡∂ 2).boundary D, (F z : M) = f z) ∧
        ∀ γ : G, γ • Set.range f = Set.range f ∨ Disjoint (γ • Set.range f) (Set.range f) := by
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

/-! ## Layer 8: least-area incompressible surfaces -/

/-- **Incompressible surfaces in closed hyperbolic manifolds** (Schoen–Yau, Freedman–Hass–Scott,
Meeks–Simon–Yau; README §8.5 item 3 with §7.4): in a closed hyperbolic three-manifold, a smoothly
embedded closed incompressible surface with infinite fundamental group and connected complement is
smoothly isotopic to an embedded minimal surface whose area (`immersionArea`) is least among the
smooth embeddings isotopic to it. The tangent bundle of `M` carries the metric of `g` (`hg`); the
`C¹` instance on it, which the smoothness of `g` implies, is listed for instance search. -/
theorem smoothIsotopic_minimalImmersion_of_incompressible
    (M : Type*) [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    (g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := M))
    (hg : RiemannianBundle.g = g.metric.toRiemannianMetric)
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hcov : cov.IsLeviCivitaConnection)
    (S : Type) [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
    [IsManifold (𝓡 2) ∞ S] [CompactSpace S] [ConnectedSpace S] [MeasurableSpace S] [BorelSpace S]
    (f₀ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯) (hemb : Manifold.IsSmoothEmbedding (𝓡 2) (𝓡 3) ∞ f₀)
    (hinc : ∀ s : S, Function.Injective (FundamentalGroup.map ⟨f₀, f₀.contMDiff.continuous⟩ s))
    (hπ : ∀ s : S, Infinite (FundamentalGroup S s))
    (hns : IsConnected (Set.range f₀)ᶜ) :
    ∃ (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x)) (f₁ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯),
      TauCeti.SmoothIsotopic f₀ f₁ ∧ TauCeti.IsMinimalImmersion (𝓡 2) cov f₁ ∧
      ∃ hinj₁ : ∀ x, Function.Injective (mfderiv (𝓡 2) (𝓡 3) f₁ x),
        ∀ (f₂ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯)
          (hinj₂ : ∀ x, Function.Injective (mfderiv (𝓡 2) (𝓡 3) f₂ x)),
          TauCeti.SmoothIsotopic f₀ f₂ →
            immersionArea g.metric f₁ hinj₁ ≤ immersionArea g.metric f₂ hinj₂ := by
  sorry

/-! ## Layer 9: cusped hyperbolic three-manifolds -/

/-- **Collin–Hauswirth–Mazet–Rosenberg, Theorem B** (README §9.2): in an orientable noncompact
complete hyperbolic three-manifold of finite volume, a smoothly embedded closed orientable
incompressible surface with nonabelian fundamental group (neither a sphere nor a torus) and
connected complement is smoothly isotopic to an embedded minimal surface whose area
(`immersionArea`) is least among the smooth embeddings isotopic to it. The tangent bundle of `M`
carries the metric of `g` (`hg`); the `C¹` instance on it, which the smoothness of `g` implies, is
listed for instance search. -/
theorem smoothIsotopic_minimalImmersion_of_incompressible_of_finiteVolume
    (M : Type*) [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (hnc : ¬ CompactSpace M)
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    (g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := M)) (hfin : g.HasFiniteVolume)
    (hg : RiemannianBundle.g = g.metric.toRiemannianMetric)
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hcov : cov.IsLeviCivitaConnection)
    (S : Type) [TopologicalSpace S] [ChartedSpace (EuclideanSpace ℝ (Fin 2)) S]
    [IsManifold (𝓡 2) ∞ S] [CompactSpace S] [ConnectedSpace S] [MeasurableSpace S] [BorelSpace S]
    (hSor : ∃ A : Set (OpenPartialHomeomorph S (EuclideanSpace ℝ (Fin 2))),
      TauCeti.IsOrientedAtlas (𝓡 2) ∞ A)
    (f₀ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯) (hemb : Manifold.IsSmoothEmbedding (𝓡 2) (𝓡 3) ∞ f₀)
    (hinc : ∀ s : S, Function.Injective (FundamentalGroup.map ⟨f₀, f₀.contMDiff.continuous⟩ s))
    (hπ : ∀ s : S, ¬ ∀ a b : FundamentalGroup S s, a * b = b * a)
    (hns : IsConnected (Set.range f₀)ᶜ) :
    ∃ (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x)) (f₁ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯),
      TauCeti.SmoothIsotopic f₀ f₁ ∧ TauCeti.IsMinimalImmersion (𝓡 2) cov f₁ ∧
      ∃ hinj₁ : ∀ x, Function.Injective (mfderiv (𝓡 2) (𝓡 3) f₁ x),
        ∀ (f₂ : C^∞⟮𝓡 2, S; 𝓡 3, M⟯)
          (hinj₂ : ∀ x, Function.Injective (mfderiv (𝓡 2) (𝓡 3) f₂ x)),
          TauCeti.SmoothIsotopic f₀ f₂ →
            immersionArea g.metric f₁ hinj₁ ≤ immersionArea g.metric f₂ hinj₂ := by
  sorry

/-- **Collin–Hauswirth–Mazet–Rosenberg, Theorem A** (README §9.5): an orientable noncompact
complete hyperbolic three-manifold of finite volume contains a compact embedded minimal
surface. The tangent bundle of `M` carries the metric of `g` (`hg`); the `C¹` instance on it, which
the smoothness of `g` implies, is listed for instance search. -/
theorem exists_closedEmbeddedMinimalSurface_of_finiteVolume_hyperbolic
    (M : Type*) [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (hnc : ¬ CompactSpace M)
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    (g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := M)) (hfin : g.HasFiniteVolume)
    (hg : RiemannianBundle.g = g.metric.toRiemannianMetric)
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hcov : cov.IsLeviCivitaConnection) :
    ∃ (S : Type) (_ : TopologicalSpace S) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 2)) S)
      (_ : IsManifold (𝓡 2) 2 S) (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x))
      (f : S → M), IsClosedEmbeddedMinimalSurface cov S f := by
  sorry

/-! ## Layer 10: min-max -/

/-- **Simon–Smith, Pitts** (README §10.2): every closed smooth Riemannian three-manifold contains
a closed embedded minimal surface. The `C¹` instance on the metric, which the smooth one implies,
is listed for instance search. -/
theorem exists_closedEmbeddedMinimalSurface
    (M : Type*) [TopologicalSpace M] [T2Space M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [Nonempty M]
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) 1 (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
    (cov : CovariantDerivative (𝓡 3) (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x))
    (hcov : cov.IsLeviCivitaConnection) :
    ∃ (S : Type) (_ : TopologicalSpace S) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 2)) S)
      (_ : IsManifold (𝓡 2) 2 S) (_ : RiemannianBundle (fun x : S ↦ TangentSpace (𝓡 2) x))
      (f : S → M), IsClosedEmbeddedMinimalSurface cov S f := by
  sorry

/-- **Simon–Smith** (README §10.3): every smooth Riemannian three-sphere contains an embedded
minimal two-sphere. The `C¹` instance on the metric, which the smooth one implies, is listed for
instance search. -/
theorem exists_embeddedMinimalSphere_of_homeomorph_sphere
    (M : Type*) [TopologicalSpace M] [T2Space M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M]
    (hM : Nonempty (M ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    [RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x)]
    [IsContMDiffRiemannianBundle (𝓡 3) ∞ (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x)]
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

end TauCetiRoadmap.MinimalSurfacesInThreeManifolds
