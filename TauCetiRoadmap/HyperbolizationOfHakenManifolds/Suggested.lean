import Mathlib
import TauCeti.LowDimTopology.JSJDecomposition
import TauCeti.LowDimTopology.SeifertFibration
import TauCeti.Geometry.Manifold.Haken
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume
import TauCeti.Geometry.Manifold.Instances.OnePoint.ContinuousSMul
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine

/-!
# Hyperbolization of Haken manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need, which have real bodies.

Closed 3-manifolds are given as in Tau Ceti's `TauCeti.GeometrizationConjecture` and in
GeometrizationAndItsConsequences: a compact connected metric space with a smooth atlas modelled on
`ℝ³` and an orientation. The Haken hypothesis is Tau Ceti's
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (irreducible, with a closed bicollared
incompressible surface of infinite fundamental group), atoroidality is `TauCeti.IsAtoroidal`
(embedded tori) and the conclusions are `TauCeti.IsHyperbolic` and
`TauCeti.IsFiniteVolumeHyperbolic`. The statements have the same shape as the Ricci-flow
statements of GeometrizationAndItsConsequences §§3.5 and 4.2; README §§11.5 and 11.6 prove them
for Haken manifolds by Kleinian deformation theory, without Ricci flow.

The other headlines are not stated here, because a carrier they need is in neither Tau Ceti nor
Mathlib at the pin; their statements are in the README only:

- the hyperbolization theorem for pared manifolds (README §11.4): pared manifolds (incompressible
  annuli and tori in the boundary) and the Kleinian manifold `(ℍ³ ∪ Ω(Γ))/Γ` of a geometrically
  finite group as a manifold with boundary;
- the totally geodesic boundary theorem (README §11.7): pared acylindrical manifolds, and
  hyperbolic metrics with totally geodesic boundary on manifolds with boundary;
- the hyperbolization of mapping tori (README §7.4): pseudo-Anosov homeomorphisms of surfaces;
- Thurston's compactness theorem (README §6.2): the deformation space `AH(M, P)` of a pared
  manifold with its topology;
- the double limit theorem (README §7.1): Teichmüller spaces of finite-type surfaces, Thurston's
  compactification by projective measured laminations, and the quasi-Fuchsian groups `qf(X, Y)`;
- the bounded image theorem and McMullen's contraction theorem (README §§6.3 and 8.3): Teichmüller
  spaces of finite-type surfaces with the Teichmüller metric, and the skinning map.

Three definitions are copied from supplier roadmaps, in marked sections naming the owner:
`HasTorusEnds` from GeometrizationAndItsConsequences, and `limitSet` and `IsConicalLimitPoint`
from GeometricallyFiniteKleinianGroups.
-/

noncomputable section

open Set Function Filter Topology MeasureTheory TauCeti
open scoped Manifold ContDiff NNReal MatrixGroups

universe u

namespace TauCetiRoadmap.HyperbolizationOfHakenManifolds

/-! ## Copied from GeometrizationAndItsConsequences

The owner is GeometrizationAndItsConsequences, §1.3 and Convention 5; this is a verbatim copy of
its declaration, whose section numbers are the owner's. -/

/-- 1.3 A space is **torus-ended** when it has finitely many pairwise disjoint closed embeddings of
`T² × [0, ∞)` whose open parts `T² × (0, ∞)` have compact complement. With no ends this says that
the space is compact. The interior of a compact 3-manifold whose boundary is a union of tori is
torus-ended, and every torus-ended 3-manifold is such an interior (README §1.3). -/
def HasTorusEnds (N : Type*) [TopologicalSpace N] : Prop :=
  ∃ (k : ℕ) (e : Fin k → C((Circle × Circle) × ℝ≥0, N)),
    (∀ i, IsClosedEmbedding (e i)) ∧ Pairwise (Disjoint on fun i ↦ range (e i)) ∧
      IsCompact (⋃ i, e i '' {p | 0 < p.2})ᶜ

/-! ## Copied from GeometricallyFiniteKleinianGroups

The owner is GeometricallyFiniteKleinianGroups, §§2.1 and 4.1; these are verbatim copies of its
declarations, with the notation `Ĉ` unfolded to `OnePoint ℂ`, and their section numbers are the
owner's. -/

section Kleinian

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: the points of `Ĉ` that are accumulation points of some orbit
of `Γ` in `Ĉ`. This is CoarseGeometryOfGroupsDictionary §5.1's limit set, for the restricted
action of `Γ` on `Ĉ`. -/
def limitSet : Set (OnePoint ℂ) := {x | ∃ y : OnePoint ℂ, AccPt x (𝓟 (MulAction.orbit Γ y))}

/-- 4.1 A point `ξ` is a *conical limit point* if there are elements `γ_n` and points `a ≠ b`
with `γ_n ξ → a` and `γ_n y → b` for every `y ≠ ξ` (CoarseGeometryOfGroupsDictionary §5.2, for
the action on `Ĉ`). -/
def IsConicalLimitPoint (ξ : OnePoint ℂ) : Prop :=
  ∃ (γ : ℕ → Γ) (a b : OnePoint ℂ), a ≠ b ∧ Tendsto (fun n => γ n • ξ) atTop (𝓝 a) ∧
    ∀ y, y ≠ ξ → Tendsto (fun n => γ n • y) atTop (𝓝 b)

end Kleinian

/-! ## Layer 7: conical limit points -/

/-- 7.2 **Conical limit points have full measure** when the limit set is the whole sphere: for a
finitely generated discrete subgroup `Γ ≤ PSL(2, ℂ)` with `Λ(Γ) = Ĉ`, the points of `ℂ` that are
not conical limit points form a Lebesgue-null set. This is the input to Sullivan's rigidity
theorem (README §7.3) in the fibred case. -/
theorem volume_setOf_not_isConicalLimitPoint (Γ : Subgroup PSL(2, ℂ)) [DiscreteTopology Γ]
    (hΓ : Group.FG Γ) (hΛ : limitSet Γ = univ) :
    volume {z : ℂ | ¬ IsConicalLimitPoint Γ (z : OnePoint ℂ)} = 0 :=
  sorry

/-! ## Layer 11: hyperbolization of Haken manifolds -/

/-- 11.5 **Thurston's hyperbolization theorem for closed Haken manifolds**: a closed connected
orientable Haken smooth 3-manifold that is atoroidal and not Seifert fibred carries a hyperbolic
metric for its given smooth structure. The proof (README Layers 5–11) is Thurston's, by Kleinian
deformation theory along a Haken hierarchy, and does not use Ricci flow. -/
theorem isHyperbolic_of_isClosedHaken (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hH : IsPossiblyNonorientableClosedHakenThreeManifold M) (hT : IsAtoroidal M)
    (hS : ¬ IsSeifertFibered M) :
    IsHyperbolic (I := 𝓡 3) (M := M) :=
  sorry

/-- 11.5 A closed connected orientable Haken smooth 3-manifold is hyperbolic exactly when its
fundamental group contains no copy of `ℤ²`. -/
theorem isHyperbolic_iff_noZSq_of_isClosedHaken (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hH : IsPossiblyNonorientableClosedHakenThreeManifold M) (x : M) :
    IsHyperbolic (I := 𝓡 3) (M := M) ↔
      ∀ A : Subgroup (FundamentalGroup M x), IsEmpty (A ≃* Multiplicative (ℤ × ℤ)) :=
  sorry

/-- 11.6 **Thurston's hyperbolization theorem with torus boundary**: a noncompact torus-ended
connected orientable irreducible smooth 3-manifold that is atoroidal and not Seifert fibred
carries a complete hyperbolic metric of finite volume. Its compact core has nonempty torus
boundary and is Haken (README §11.6). -/
theorem isFiniteVolumeHyperbolic_of_hasTorusEnds (N : Type u) [MetricSpace N]
    [SecondCountableTopology N] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) N]
    [IsManifold (𝓡 3) ∞ N] [ConnectedSpace N] [Orientable (𝓡 3) N] (hE : HasTorusEnds N)
    (hnc : ¬ CompactSpace N) (hN : IsSphereBoundsBall N) (hT : IsAtoroidal N)
    (hS : ¬ IsSeifertFibered N) :
    IsFiniteVolumeHyperbolic (𝓡 3) N :=
  sorry

end TauCetiRoadmap.HyperbolizationOfHakenManifolds
