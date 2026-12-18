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
import TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested

/-!
# Hyperbolization of Haken manifolds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need, which have real bodies.

Closed 3-manifolds are given as in Tau Ceti's `TauCeti.GeometrizationConjecture` and in
GeometrizationAndItsConsequences (pull request #7213): a compact connected metric space with a
smooth atlas modelled on `ℝ³` and an orientation. The Haken hypothesis is Tau Ceti's
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (irreducible, with a closed bicollared
incompressible surface of infinite fundamental group), atoroidality is `TauCeti.IsAtoroidal`
(embedded tori) and the conclusions are `TauCeti.IsHyperbolic` and
`TauCeti.IsFiniteVolumeHyperbolic`. The statements have the same shape as the Ricci-flow
statements of GeometrizationAndItsConsequences §§3.5 and 4.2; README §§11.3 and 11.4 prove them
for Haken manifolds by Kleinian deformation theory, without Ricci flow.

Not represented here, because their carriers are not in Tau Ceti or Mathlib at the pin:
Teichmüller spaces of finite-type surfaces and 2-orbifolds, measured laminations, real trees as
metric spaces with group actions and their length functions, quasiconformal maps, the deformation
spaces `AH(M, P)` and `GF(M, P)` of pared manifolds, the skinning map, boundary patterns and
reflection orbifolds. Those statements are in the README only.

Two definitions are copied verbatim from supplier roadmaps that are open pull requests, in marked
sections naming the owner; no unmerged roadmap is imported.
-/

noncomputable section

open Set Function Filter Topology MeasureTheory TauCeti
open scoped Manifold ContDiff NNReal MatrixGroups

universe u

namespace TauCetiRoadmap.HyperbolizationOfHakenManifolds

/-! ## Copied from GeometrizationAndItsConsequences (pull request #7213)

The owner is GeometrizationAndItsConsequences, §1.3 and Convention 5. This copy is verbatim and
is replaced by an import once that roadmap is merged. -/

/-- 1.3 A space is **torus-ended** when it has finitely many pairwise disjoint closed embeddings of
`T² × [0, ∞)` whose open parts `T² × (0, ∞)` have compact complement. With no ends this says that
the space is compact. The interior of a compact 3-manifold whose boundary is a union of tori is
torus-ended, and every torus-ended 3-manifold is such an interior (README §1.3). -/
def HasTorusEnds (N : Type*) [TopologicalSpace N] : Prop :=
  ∃ (k : ℕ) (e : Fin k → C((Circle × Circle) × ℝ≥0, N)),
    (∀ i, IsClosedEmbedding (e i)) ∧ Pairwise (Disjoint on fun i ↦ range (e i)) ∧
      IsCompact (⋃ i, e i '' {p | 0 < p.2})ᶜ

/-! ## Copied from GeometricallyFiniteKleinianGroups (pull request #7236)

The owner is GeometricallyFiniteKleinianGroups, §§2.1 and 4.1. These copies are verbatim (with
the notation `Ĉ` unfolded to `OnePoint ℂ`) and are replaced by an import once that roadmap is
merged. -/

section Kleinian

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: CoarseGeometryOfGroupsDictionary's `limitSet`, the
accumulation points in `Ĉ` of orbits in `Ĉ`, for the restricted action of `Γ`. -/
def limitSet : Set (OnePoint ℂ) := CoarseGeometryOfGroupsDictionary.limitSet Γ (OnePoint ℂ)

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

/-- 11.3 **Thurston's hyperbolization theorem for closed Haken manifolds**: a closed connected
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

/-- 11.3 A closed connected orientable Haken smooth 3-manifold is hyperbolic exactly when its
fundamental group contains no copy of `ℤ²`. -/
theorem isHyperbolic_iff_noZSq_of_isClosedHaken (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hH : IsPossiblyNonorientableClosedHakenThreeManifold M) (x : M) :
    IsHyperbolic (I := 𝓡 3) (M := M) ↔
      ∀ A : Subgroup (FundamentalGroup M x), IsEmpty (A ≃* Multiplicative (ℤ × ℤ)) :=
  sorry

/-- 11.4 **Thurston's hyperbolization theorem with torus boundary**: a noncompact torus-ended
connected orientable irreducible smooth 3-manifold that is atoroidal and not Seifert fibred
carries a complete hyperbolic metric of finite volume. Its compact core has nonempty torus
boundary and is Haken (README §11.4). -/
theorem isFiniteVolumeHyperbolic_of_hasTorusEnds (N : Type u) [MetricSpace N]
    [SecondCountableTopology N] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) N]
    [IsManifold (𝓡 3) ∞ N] [ConnectedSpace N] [Orientable (𝓡 3) N] (hE : HasTorusEnds N)
    (hnc : ¬ CompactSpace N) (hN : IsSphereBoundsBall N) (hT : IsAtoroidal N)
    (hS : ¬ IsSeifertFibered N) :
    IsFiniteVolumeHyperbolic (𝓡 3) N :=
  sorry

end TauCetiRoadmap.HyperbolizationOfHakenManifolds
