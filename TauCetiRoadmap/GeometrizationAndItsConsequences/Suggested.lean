import Mathlib
import TauCeti.LowDimTopology.Geometrization
import TauCeti.LowDimTopology.JSJDecomposition
import TauCeti.LowDimTopology.SeifertFibration
import TauCeti.AlgebraicTopology.EilenbergMacLane.Basic
import TauCeti.AlgebraicTopology.UniversalCover.LensSpace.Basic
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
import TauCeti.Geometry.Manifold.ConnectedSum.Prime
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume
import TauCeti.Geometry.Manifold.Riemannian.GeometricStructure.Basic
import TauCeti.Geometry.Manifold.Riemannian.ModelGeometry.Basic

/-!
# Geometrization and its consequences: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the one
definition they need, which has a real body.

Closed 3-manifolds are given as in Tau Ceti's `TauCeti.GeometrizationConjecture`: a compact
connected metric space with a smooth atlas modelled on `ℝ³` and an orientation. Irreducibility is
`TauCeti.IsSphereBoundsBall`, atoroidality is `TauCeti.IsAtoroidal` (embedded tori), and the
hyperbolic and Seifert conclusions are `TauCeti.IsHyperbolic`, `TauCeti.IsFiniteVolumeHyperbolic`
and `TauCeti.IsSeifertFibered`. Prime decompositions are `TauCeti.IsIteratedConnectedSum` into
`TauCeti.IsPrimeManifold` summands. Manifolds with boundary are modelled on
`EuclideanHalfSpace 3`.

The new definition is `HasTorusEnds` (README Convention 5): a boundaryless space with finitely many
disjoint closed product ends `T² × [0, ∞)` whose complement, after removing the open ends, is
compact. It is the setting of the torus-boundary theorems of Layer 4: the interior of a compact
3-manifold whose boundary is a union of tori.

Not statable at the pin, and so not stated: the headline hyperbolization of acylindrical
manifolds with totally geodesic boundary, closed and pared (README §§5.2–5.3), whose hypotheses
need the notion of an essential annulus (an incompressible annulus not parallel into the
boundary), from which acylindricity and pared manifolds are defined, and Tau Ceti has none; and the
analytic statement on the thin part of a late slice (README §3.2), which needs Ricci flow with
surgery, a carrier Tau Ceti does not have. No supplier roadmap that is an open pull request is
imported, and no definition is copied from one.
-/

noncomputable section

open Set Function Topology TauCeti
open scoped Manifold ContDiff NNReal

universe u

namespace TauCetiRoadmap.GeometrizationAndItsConsequences

/-! ## Layer 1: torus-ended manifolds -/

/-- 1.3 A space is **torus-ended** when it has finitely many pairwise disjoint closed embeddings of
`T² × [0, ∞)` whose open parts `T² × (0, ∞)` have compact complement. With no ends this says that
the space is compact. The interior of a compact 3-manifold whose boundary is a union of tori is
torus-ended, and every torus-ended 3-manifold is such an interior (README §1.3). -/
def HasTorusEnds (N : Type*) [TopologicalSpace N] : Prop :=
  ∃ (k : ℕ) (e : Fin k → C((Circle × Circle) × ℝ≥0, N)),
    (∀ i, IsClosedEmbedding (e i)) ∧ Pairwise (Disjoint on fun i ↦ range (e i)) ∧
      IsCompact (⋃ i, e i '' {p | 0 < p.2})ᶜ

/-! ## Layer 2: extinction and elliptization -/

/-- 2.1 **Connected sums from extinction** (Perelman; Morgan–Tian, Theorem 0.1 in the orientable
case): a closed connected orientable 3-manifold whose prime decompositions have no aspherical
summand is diffeomorphic to a connected sum of spherical space forms and copies of `S² × S¹`. -/
theorem exists_isIteratedConnectedSum_of_forall_not_isAspherical (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hM : ∀ (k : ℕ) (P : Fin k → Type u) [∀ i, TopologicalSpace (P i)] [∀ i, T2Space (P i)]
      [∀ i, CompactSpace (P i)] [∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 3)) (P i)]
      [∀ i, IsManifold (𝓡 3) ∞ (P i)], (∀ i, IsPrimeManifold 3 (P i)) →
        IsIteratedConnectedSum 3 P M → ∀ i (x : P i), ¬ IsAspherical (P i) x) :
    ∃ (k : ℕ) (P : Fin k → Type u) (_ : ∀ i, TopologicalSpace (P i)) (_ : ∀ i, T2Space (P i))
      (_ : ∀ i, CompactSpace (P i)) (_ : ∀ i, ChartedSpace (EuclideanSpace ℝ (Fin 3)) (P i))
      (_ : ∀ i, IsManifold (𝓡 3) ∞ (P i)),
      (∀ i, HasGeometricStructure (P i) .spherical ∨
        Nonempty (P i ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 × Circle)) ∧
      IsIteratedConnectedSum 3 P M :=
  sorry

/-- 2.2 **Elliptization** (Perelman): a closed connected orientable 3-manifold with finite
fundamental group is a spherical space form `S³/Γ`. -/
theorem hasGeometricStructure_spherical_of_finite_fundamentalGroup (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (x : M) [Finite (FundamentalGroup M x)] :
    HasGeometricStructure M .spherical :=
  sorry

/-! ## Layer 3: geometrization of closed manifolds -/

/-- 3.4 **Geometrization** (Perelman): every closed connected orientable irreducible smooth
3-manifold has a geometric torus decomposition. -/
theorem geometrizationConjecture : GeometrizationConjecture.{u} :=
  sorry

/-- 3.5 **Hyperbolization of closed manifolds**: a closed connected orientable irreducible smooth
3-manifold that is atoroidal and not Seifert fibred carries a hyperbolic metric for its given
smooth structure. -/
theorem isHyperbolic_of_isAtoroidal (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (hM : IsSphereBoundsBall M) (hT : IsAtoroidal M)
    (hS : ¬ IsSeifertFibered M) :
    IsHyperbolic (I := 𝓡 3) (M := M) :=
  sorry

/-- 3.5 A closed connected orientable smooth 3-manifold is hyperbolic exactly when it is
irreducible, its fundamental group is infinite and that group contains no copy of `ℤ²`. -/
theorem isHyperbolic_iff_isSphereBoundsBall_infinite_noZSq (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (x : M) :
    IsHyperbolic (I := 𝓡 3) (M := M) ↔
      IsSphereBoundsBall M ∧ Infinite (FundamentalGroup M x) ∧
        ∀ A : Subgroup (FundamentalGroup M x), IsEmpty (A ≃* Multiplicative (ℤ × ℤ)) :=
  sorry

/-! ## Layer 4: torus boundary -/

/-- 4.1 **Geometrization with torus boundary**: every torus-ended connected orientable irreducible
smooth 3-manifold, that is the interior of a compact connected orientable irreducible 3-manifold
whose boundary is a union of tori, has a geometric torus decomposition. -/
theorem exists_isGeometricTorusDecomposition_of_hasTorusEnds (N : Type u) [MetricSpace N]
    [SecondCountableTopology N] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) N]
    [IsManifold (𝓡 3) ∞ N] [ConnectedSpace N] [Orientable (𝓡 3) N] (hE : HasTorusEnds N)
    (hN : IsSphereBoundsBall N) :
    ∃ (n : ℕ) (T : Fin n → C(Circle × Circle, N)), IsGeometricTorusDecomposition T :=
  sorry

/-- 4.2 **Hyperbolization with cusps**: a torus-ended connected orientable irreducible smooth
3-manifold that is atoroidal and not Seifert fibred carries a complete hyperbolic metric of finite
volume. -/
theorem isFiniteVolumeHyperbolic_of_isAtoroidal (N : Type u) [MetricSpace N]
    [SecondCountableTopology N] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) N]
    [IsManifold (𝓡 3) ∞ N] [ConnectedSpace N] [Orientable (𝓡 3) N] (hE : HasTorusEnds N)
    (hN : IsSphereBoundsBall N) (hT : IsAtoroidal N) (hS : ¬ IsSeifertFibered N) :
    IsFiniteVolumeHyperbolic (𝓡 3) N :=
  sorry

/-! ## Layer 6: the Seifert fibre space theorem and the torus theorem -/

/-- 6.1 **The Seifert fibre space theorem**, closed case, without Haken hypothesis: a closed
connected orientable irreducible 3-manifold with infinite fundamental group is Seifert fibred
exactly when its fundamental group has an infinite cyclic normal subgroup. -/
theorem isSeifertFibered_iff_exists_normal_infiniteCyclic (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (hM : IsSphereBoundsBall M) (x : M)
    [Infinite (FundamentalGroup M x)] :
    IsSeifertFibered M ↔
      ∃ Z : Subgroup (FundamentalGroup M x), Z.Normal ∧ Nonempty (Z ≃* Multiplicative ℤ) :=
  sorry

/-- 6.2 **The torus theorem**, closed case: a closed connected orientable irreducible 3-manifold
whose fundamental group contains a copy of `ℤ²` contains a locally flat incompressible torus (it is
not atoroidal) or is Seifert fibred. -/
theorem not_isAtoroidal_or_isSeifertFibered (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (hM : IsSphereBoundsBall M) (x : M)
    (A : Subgroup (FundamentalGroup M x)) (hA : Nonempty (A ≃* Multiplicative (ℤ × ℤ))) :
    ¬ IsAtoroidal M ∨ IsSeifertFibered M :=
  sorry

/-! ## Layer 7: residual finiteness -/

/-- 7.4 **Residual finiteness** (Hempel, Thurston, Perelman): the fundamental group of every
compact 3-manifold, orientable or not, with or without boundary, is residually finite. -/
theorem residuallyFinite_fundamentalGroup (M : Type u) [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanHalfSpace 3) M] [IsManifold (𝓡∂ 3) ∞ M] [CompactSpace M] (x : M) :
    Group.ResiduallyFinite (FundamentalGroup M x) :=
  sorry

/-! ## Layer 8: 3-manifold groups -/

/-- 8.1 The fundamental group of a closed connected orientable irreducible 3-manifold with infinite
fundamental group is torsion-free. -/
theorem eq_one_of_isOfFinOrder (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (hM : IsSphereBoundsBall M) (x : M)
    [Infinite (FundamentalGroup M x)] (g : FundamentalGroup M x) (hg : IsOfFinOrder g) :
    g = 1 :=
  sorry

/-- 8.2 **Coherence** (Scott's compact core theorem): every finitely generated subgroup of the
fundamental group of a 3-manifold, orientable or not, possibly noncompact and with boundary, is
finitely presented. -/
theorem isFinitelyPresented_of_fg (M : Type u) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanHalfSpace 3) M]
    [IsManifold (𝓡∂ 3) ∞ M] (x : M) (H : Subgroup (FundamentalGroup M x)) (hH : H.FG) :
    Group.IsFinitelyPresented H :=
  sorry

/-- 8.5 **The fundamental group determines a closed prime 3-manifold** (Aschenbrenner–Friedl–Wilton,
Theorem 2.2 (1)): closed connected orientable prime 3-manifolds with isomorphic fundamental groups,
neither of them a lens space, are homeomorphic. -/
theorem nonempty_homeomorph_of_mulEquiv_fundamentalGroup (M N : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] [MetricSpace N]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) N] [IsManifold (𝓡 3) ∞ N] [CompactSpace N]
    [ConnectedSpace N] [Orientable (𝓡 3) N] (hM : IsPrimeManifold 3 M)
    (hN : IsPrimeManifold 3 N) (x : M) (y : N)
    (φ : FundamentalGroup M x ≃* FundamentalGroup N y)
    (hML : ∀ (m : ℕ) [NeZero m] (ℓ : Fin 2 → (ZMod m)ˣ), IsEmpty (M ≃ₜ LensSpace m ℓ))
    (hNL : ∀ (m : ℕ) [NeZero m] (ℓ : Fin 2 → (ZMod m)ˣ), IsEmpty (N ≃ₜ LensSpace m ℓ)) :
    Nonempty (M ≃ₜ N) :=
  sorry

/-! ## Layer 9: Laudenbach's theorem -/

/-- 9.2 **Laudenbach's theorem**: in a compact orientable 3-manifold, possibly with boundary, two
smoothly embedded 2-spheres in the interior that are homotopic as maps have isotopic images: a
diffeotopy carries the image of the first onto the image of the second. -/
theorem exists_diffeotopy_image_eq_of_homotopic (M : Type u) [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanHalfSpace 3) M] [IsManifold (𝓡∂ 3) ∞ M] [CompactSpace M]
    [Orientable (𝓡∂ 3) M] (f g : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1, M))
    (hf : Manifold.IsSmoothEmbedding (𝓡 2) (𝓡∂ 3) ∞ f)
    (hg : Manifold.IsSmoothEmbedding (𝓡 2) (𝓡∂ 3) ∞ g)
    (hfi : range f ⊆ (𝓡∂ 3).interior M) (hgi : range g ⊆ (𝓡∂ 3).interior M)
    (hfg : f.Homotopic g) :
    ∃ Φ : Diffeotopy (𝓡∂ 3) ∞ M, Φ.final '' range f = range g :=
  sorry

end TauCetiRoadmap.GeometrizationAndItsConsequences
