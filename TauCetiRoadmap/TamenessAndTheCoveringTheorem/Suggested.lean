import Mathlib
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Covolume
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.Distance
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.ProperAction
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine
import TauCeti.Geometry.Manifold.Instances.OnePoint.ContinuousSMul
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.FinTwo
import TauCeti.GroupTheory.Coprod.FreelyIndecomposable.Basic
import TauCeti.GroupTheory.SurfaceGroup.Basic

/-!
# Tameness and the covering theorem: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`,
and these declarations are suggested forms, not a checklist. They pin topological tameness, the
hyperbolic quotient `ℍ³/Γ` and virtual fibre subgroups, and state with `sorry` the tameness
theorem (§7.5), the subgroup dichotomy (§8.2) and its form for surface subgroups of cocompact
groups (§8.3), the theorem on subgroups of geometrically finite groups of infinite covolume
(§8.4), the Ahlfors measure conjecture with ergodicity (§9.3), and the Kleinian embedding with its
Grushko form (§§10.3–10.4), using Tau Ceti's `TauCeti.SurfaceGroup.Orientable`,
`TauCeti.IsFreelyIndecomposable` and `TauCeti.GrushkoDecomposition`. The existence of Grushko
decompositions is FreeGroupsAndLimitGroups' theorem (§4.11) and is not restated here.

Every definition has a real body. Hyperbolic space `ℍ³` is Tau Ceti's `TauCeti.UpperHalfSpace ℂ`
with its Möbius action, and the sphere at infinity `Ĉ = OnePoint ℂ` carries Tau Ceti's
`OnePoint.instMulActionPSL`.

Not represented here, because their carriers are not in Tau Ceti or Mathlib: ends of manifolds and
compact cores (Layer 1), end reductions (Layer 2), CAT(−1), pleated and simplicial hyperbolic
surfaces (Layer 3), the neutered space and the geometric types of ends (Layer 4), shrinkwrapping
(Layer 5), covering maps between hyperbolic manifolds (§8.1), visual harmonic functions and the
minimum principle (§§9.1–9.2), and the caps `N_g` (§10.1).
-/

namespace TauCetiRoadmap.TamenessAndTheCoveringTheorem

open Set Filter Topology MeasureTheory Matrix TauCeti
open scoped MatrixGroups Pointwise Manifold

noncomputable section

/-- The Riemann sphere `Ĉ = ℂ ∪ {∞}`. -/
scoped notation "Ĉ" => OnePoint ℂ

/-- Hyperbolic `3`-space, Tau Ceti's upper half-space model over `ℂ`. -/
scoped notation "ℍ³" => TauCeti.UpperHalfSpace ℂ

/-! ## Copied from GeometricallyFiniteKleinianGroups

The following five definitions are copied from `Suggested.lean` of GeometricallyFiniteKleinianGroups
(its §§2.1, 4.1–4.3 and 10.1), which owns them. In `IsQuasiFuchsian` the domain of discontinuity
of that file is written out as the complement of the limit set. -/

section GeometricallyFiniteKleinianGroups

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: the points of `Ĉ` that are accumulation points of some orbit
of `Γ` in `Ĉ`. This is CoarseGeometryOfGroupsDictionary §5.1's limit set, for the restricted
action of `Γ` on `Ĉ`. -/
def limitSet : Set Ĉ := {x | ∃ y : Ĉ, AccPt x (𝓟 (MulAction.orbit Γ y))}

/-- 4.1 A *conical limit point*, in the convergence-group form. -/
def IsConicalLimitPoint (ξ : Ĉ) : Prop :=
  ∃ (γ : ℕ → Γ) (a b : Ĉ), a ≠ b ∧ Tendsto (fun n => γ n • ξ) atTop (𝓝 a) ∧
    ∀ y, y ≠ ξ → Tendsto (fun n => γ n • y) atTop (𝓝 b)

/-- 4.2 A *bounded parabolic point*. -/
def IsBoundedParabolicPoint (ξ : Ĉ) : Prop :=
  ξ ∈ limitSet Γ ∧ (∃ g ∈ Γ, ProjectiveSpecialLinearGroup.IsParabolic g ∧ g • ξ = ξ) ∧
    ∃ K : Set Ĉ, IsCompact K ∧ K ⊆ limitSet Γ \ {ξ} ∧
      limitSet Γ \ {ξ} ⊆ ⋃ g ∈ MulAction.stabilizer Γ ξ, (g • ·) '' K

/-- 4.3 *Geometric finiteness* (Beardon–Maskit): `Γ` is discrete and every limit point is conical
or bounded parabolic. -/
def IsGeometricallyFinite : Prop :=
  DiscreteTopology Γ ∧ ∀ ξ ∈ limitSet Γ, IsConicalLimitPoint Γ ξ ∨ IsBoundedParabolicPoint Γ ξ

/-- 10.1 A *quasi-Fuchsian group*: a finitely generated discrete group whose limit set is a
Jordan curve, each of whose two complementary components is preserved by every element. -/
def IsQuasiFuchsian : Prop :=
  DiscreteTopology Γ ∧ Group.FG Γ ∧
    (∃ e : Circle → Ĉ, Continuous e ∧ Function.Injective e ∧ range e = limitSet Γ) ∧
    ∀ g ∈ Γ, ∀ z ∈ (limitSet Γ)ᶜ,
      connectedComponentIn (limitSet Γ)ᶜ (g • z) = connectedComponentIn (limitSet Γ)ᶜ z

end GeometricallyFiniteKleinianGroups

/-! ## Layer 1 and Layer 7: topological tameness -/

/-- Conventions: a space is *topologically tame* when it is homeomorphic to the interior of a
compact Hausdorff topological `3`-manifold with boundary, modelled on the closed half-space
`EuclideanHalfSpace 3`. -/
def IsTopologicallyTame (N : Type) [TopologicalSpace N] : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M) (_ : ChartedSpace (EuclideanHalfSpace 3) M),
    CompactSpace M ∧ T2Space M ∧
      Nonempty (N ≃ₜ ModelWithCorners.interior (I := 𝓡∂ 3) M)

/-- Conventions: the hyperbolic `3`-manifold `N_Γ = ℍ³/Γ` of a torsion-free Kleinian group, as a
topological space (the orbit space with the quotient topology). -/
abbrev HyperbolicQuotient (Γ : Subgroup PSL(2, ℂ)) : Type :=
  MulAction.orbitRel.Quotient Γ ℍ³

/-- 7.5 **The tameness theorem** (Agol; Calegari–Gabai, Theorem 0.4): if `Γ` is a finitely
generated torsion-free Kleinian group, then `ℍ³/Γ` is homeomorphic to the interior of a compact
`3`-manifold. -/
theorem tameness {Γ : Subgroup PSL(2, ℂ)} (hΓ : Γ.IsTorsionFreeKleinian) (hfg : Γ.FG) :
    IsTopologicallyTame (HyperbolicQuotient Γ) := by
  sorry

/-! ## Layer 8: covering theorems and subgroups -/

/-- Conventions: `H` is a *virtual fibre subgroup* of `Γ` when some finite-index `Γ₀ ≤ Γ` has a
finitely generated normal subgroup `K` with `Γ₀ / K ≅ ℤ`, `K ≤ H`, and `K` of finite index in `H`.
Subgroups are taken in an ambient group `G`; `Subgroup.relIndex` is `0` for infinite index. The
normal subgroup with quotient `ℤ` is written as the kernel of a surjection `Γ₀ →* ℤ`. -/
def IsVirtualFibreSubgroup {G : Type*} [Group G] (Γ H : Subgroup G) : Prop :=
  ∃ Γ₀ K : Subgroup G, Γ₀ ≤ Γ ∧ Γ₀.relIndex Γ ≠ 0 ∧ K ≤ Γ₀ ∧ K.FG ∧
    (∃ φ : Γ₀ →* Multiplicative ℤ, Function.Surjective φ ∧ φ.ker = K.subgroupOf Γ₀) ∧
    K ≤ H ∧ K.relIndex H ≠ 0

/-- 8.2 **The subgroup dichotomy** (Canary's survey, Corollary 8.1): a finitely generated subgroup
of a torsion-free Kleinian group of finite covolume is geometrically finite or a virtual fibre
subgroup. -/
theorem isGeometricallyFinite_or_isVirtualFibreSubgroup {Γ H : Subgroup PSL(2, ℂ)}
    (hΓ : Γ.IsTorsionFreeKleinian) (hcof : Γ.IsCofiniteKleinian) (hH : H ≤ Γ) (hfg : H.FG) :
    IsGeometricallyFinite H ∨ IsVirtualFibreSubgroup Γ H := by
  sorry

/-- 8.2 The two alternatives of the dichotomy are exclusive. -/
theorem not_isGeometricallyFinite_of_isVirtualFibreSubgroup {Γ H : Subgroup PSL(2, ℂ)}
    (hΓ : Γ.IsTorsionFreeKleinian) (hcof : Γ.IsCofiniteKleinian) (hH : H ≤ Γ)
    (hvf : IsVirtualFibreSubgroup Γ H) : ¬ IsGeometricallyFinite H := by
  sorry

/-- 8.3 **Surface subgroups of cocompact groups** (Thurston, Bonahon): let `Γ` be a torsion-free
Kleinian group of finite covolume without parabolic elements, that is, cocompact. A subgroup
`H ≤ Γ` isomorphic to the fundamental group `TauCeti.SurfaceGroup.Orientable g 0` of a closed
orientable surface of genus `g ≥ 2` is quasi-Fuchsian or a virtual fibre subgroup of `Γ`, and not
both. -/
theorem isQuasiFuchsian_xor_isVirtualFibreSubgroup {Γ H : Subgroup PSL(2, ℂ)} {g : ℕ}
    (hΓ : Γ.IsTorsionFreeKleinian) (hcof : Γ.IsCofiniteKleinian)
    (hpar : ∀ γ ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic γ) (hH : H ≤ Γ) (hg : 2 ≤ g)
    (hS : Nonempty (H ≃* TauCeti.SurfaceGroup.Orientable g 0)) :
    Xor (IsQuasiFuchsian H) (IsVirtualFibreSubgroup Γ H) := by
  sorry

/-- 8.4 (Thurston) A finitely generated subgroup of a geometrically finite torsion-free Kleinian
group of infinite covolume is geometrically finite. -/
theorem isGeometricallyFinite_of_le {Γ H : Subgroup PSL(2, ℂ)} (hΓ : Γ.IsTorsionFreeKleinian)
    (hgf : IsGeometricallyFinite Γ) (hinf : ¬ Γ.IsCofiniteKleinian) (hH : H ≤ Γ) (hfg : H.FG) :
    IsGeometricallyFinite H := by
  sorry

/-! ## Layer 9: the Ahlfors measure conjecture -/

/-- 9.3 **The Ahlfors measure conjecture** (Calegari–Gabai, Theorem 0.5): the limit set of a
finitely generated discrete subgroup of `PSL(2, ℂ)` is the whole sphere or Lebesgue null.
Lebesgue measure on `Ĉ` is read on `ℂ` through `OnePoint.some`. -/
theorem ahlfors_measure {Γ : Subgroup PSL(2, ℂ)} [DiscreteTopology Γ] (hfg : Γ.FG) :
    limitSet Γ = univ ∨ volume ((↑) ⁻¹' limitSet Γ : Set ℂ) = 0 := by
  sorry

/-- 9.3 Ergodicity (Calegari–Gabai, Theorem 0.5): if the limit set of a finitely generated discrete
group is the whole sphere, every measurable invariant subset of `Ĉ` is null or conull. -/
theorem ergodic_of_limitSet_eq_univ {Γ : Subgroup PSL(2, ℂ)} [DiscreteTopology Γ] (hfg : Γ.FG)
    (hΛ : limitSet Γ = univ) {A : Set Ĉ} (hA : MeasurableSet ((↑) ⁻¹' A : Set ℂ))
    (hinv : ∀ γ ∈ Γ, γ • A = A) :
    volume ((↑) ⁻¹' A : Set ℂ) = 0 ∨ volume ((↑) ⁻¹' Aᶜ : Set ℂ) = 0 := by
  sorry

/-! ## Layer 10: the Kleinian embedding

Free indecomposability and Grushko decompositions are Tau Ceti's `TauCeti.IsFreelyIndecomposable`
and `TauCeti.GrushkoDecomposition`. -/

/-- 10.3 **Kleinian embedding**: a finitely generated, torsion-free, freely indecomposable Kleinian
group is isomorphic to a subgroup of a torsion-free Kleinian group of finite covolume. The
isomorphism is abstract, not induced by conjugation in `PSL(2, ℂ)`. -/
theorem exists_injective_hom_cofinite {Γ : Subgroup PSL(2, ℂ)} (hΓ : Γ.IsTorsionFreeKleinian)
    (hfg : Γ.FG) (hind : TauCeti.IsFreelyIndecomposable Γ) :
    ∃ Δ : Subgroup PSL(2, ℂ), Δ.IsTorsionFreeKleinian ∧ Δ.IsCofiniteKleinian ∧
      ∃ f : Γ →* Δ, Function.Injective f := by
  sorry

/-- 10.4 For every Grushko decomposition of a finitely generated torsion-free Kleinian group, each
freely indecomposable factor and the free factor are isomorphic to subgroups of torsion-free
Kleinian groups of finite covolume. -/
theorem exists_grushkoDecomposition_cofinite {Γ : Subgroup PSL(2, ℂ)}
    (hΓ : Γ.IsTorsionFreeKleinian) (hfg : Γ.FG) (D : TauCeti.GrushkoDecomposition Γ) :
    (∀ i, ∃ Δ : Subgroup PSL(2, ℂ), Δ.IsTorsionFreeKleinian ∧ Δ.IsCofiniteKleinian ∧
      ∃ f : D.factor i →* Δ, Function.Injective f) ∧
    ∃ Δ : Subgroup PSL(2, ℂ), Δ.IsTorsionFreeKleinian ∧ Δ.IsCofiniteKleinian ∧
      ∃ f : FreeGroup (Fin D.q) →* Δ, Function.Injective f := by
  sorry

end

end TauCetiRoadmap.TamenessAndTheCoveringTheorem
