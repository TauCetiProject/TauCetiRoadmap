import Mathlib
import TauCeti.LowDimTopology.Geometrization
import TauCeti.LowDimTopology.JSJDecomposition
import TauCeti.LowDimTopology.SeifertFibration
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
and `TauCeti.IsSeifertFibered`.

The new definition is `HasTorusEnds` (README Convention 5): a boundaryless space with finitely many
disjoint closed product ends `T² × [0, ∞)` whose complement, after removing the open ends, is
compact. It is the setting of the torus-boundary theorems of Layer 4: the interior of a compact
3-manifold whose boundary is a union of tori.

The other statements (§2.1 on connected sums, §2.4 on spherical space forms, §3.2 on Ricci flow
slices, Layer 5 on totally geodesic boundary, Layer 8 beyond torsion-freeness, and Laudenbach's
theorem of Layer 9) need carriers for manifolds with boundary, connected sums, surgery flows and
isotopy of spheres that Tau Ceti does not provide at the pin in the needed form; they are stated
in the README only. No supplier roadmap that is an
open pull request is imported, and no definition is copied from one.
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

/-- 1.3 A compact space is torus-ended, with no ends. -/
theorem hasTorusEnds_of_compactSpace (N : Type*) [TopologicalSpace N] [CompactSpace N] :
    HasTorusEnds N :=
  ⟨0, finZeroElim, fun i ↦ i.elim0, fun i ↦ i.elim0, by simpa using isCompact_univ⟩

/-! ## Layer 2: elliptization -/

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

/-! ## Layer 6: the Seifert fibre space theorem -/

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

end TauCetiRoadmap.GeometrizationAndItsConsequences
