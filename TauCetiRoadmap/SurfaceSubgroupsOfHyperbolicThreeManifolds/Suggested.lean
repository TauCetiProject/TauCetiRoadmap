import Mathlib
import TauCeti.GroupTheory.SurfaceGroup.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Kleinian.Covolume
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.Distance
import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.UpperHalfSpace.Mobius.ProperAction
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine
import TauCeti.Geometry.Manifold.Instances.OnePoint.ContinuousSMul
import TauCeti.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup.FinTwo
import TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested

/-!
# Surface subgroups of hyperbolic 3-manifolds: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`,
and these declarations are suggested forms, not a checklist. They state, with `sorry`, the
surface subgroup theorem of Kahn–Markovic (closed manifolds) and Kahn–Wright (cusped
finite-volume manifolds), ubiquity in its circle form and in its separation form, and the
Kahn–Markovic count of surface subgroups by genus, and the quasi-Fuchsian surfaces with cusps of
Layer 11.

Every definition has a real body. Lattices are Tau Ceti's `Subgroup.IsCofiniteKleinian`, which
includes discreteness; closed manifolds are the lattices without parabolic elements, Tau Ceti's
`Matrix.ProjectiveSpecialLinearGroup.IsParabolic`, and manifolds rather than orbifolds are the
torsion-free ones, Tau Ceti's `Subgroup.IsTorsionFreeKleinian`. Surface groups are Tau Ceti's
`TauCeti.SurfaceGroup.Orientable g 0`.

Not represented here, because their carriers are not in Tau Ceti or Mathlib: quasiconformal maps
of the sphere (TeichmullerGeometry §7.4), hence `K`-quasi-Fuchsian groups and the Ehrenpreis
conjecture; complex Fenchel–Nielsen coordinates; convex hulls in `ℍ³` (the geometric walls of
§7.3); pleated surfaces. The nearness of the constructed groups to Fuchsian groups appears here
only through the circle form of ubiquity, which needs no quasiconformal maps.
-/

namespace TauCetiRoadmap.SurfaceSubgroupsOfHyperbolicThreeManifolds

open Set Topology Matrix TauCeti
open scoped MatrixGroups Pointwise

noncomputable section

/-! ## Copied from GeometricallyFiniteKleinianGroups

The following notation and definitions are copied verbatim from the roadmap
GeometricallyFiniteKleinianGroups (TauCetiRoadmap pull request 7236, §2.1 and §10.1), which owns
them; they are not imported because that roadmap is not merged. -/

/-- The Riemann sphere `Ĉ = ℂ ∪ {∞}`. -/
scoped notation "Ĉ" => OnePoint ℂ

/-- Hyperbolic `3`-space, Tau Ceti's upper half-space model over `ℂ`. -/
scoped notation "ℍ³" => TauCeti.UpperHalfSpace ℂ

variable (Γ : Subgroup PSL(2, ℂ))

/-- 2.1 The limit set `Λ(Γ) ⊆ Ĉ`: CoarseGeometryOfGroupsDictionary's `limitSet`, the
accumulation points in `Ĉ` of orbits in `Ĉ`, for the restricted action of `Γ`. -/
def limitSet : Set Ĉ := CoarseGeometryOfGroupsDictionary.limitSet Γ Ĉ

/-- 2.1 The domain of discontinuity `Ω(Γ) = Ĉ ∖ Λ(Γ)`. -/
def domainOfDiscontinuity : Set Ĉ := (limitSet Γ)ᶜ

/-- 10.1 A *quasi-Fuchsian group*: a finitely generated discrete group whose limit set is a
Jordan curve, each of whose two complementary components is preserved by every element. -/
def IsQuasiFuchsian : Prop :=
  DiscreteTopology Γ ∧ Group.FG Γ ∧
    (∃ e : Circle → Ĉ, Continuous e ∧ Function.Injective e ∧ range e = limitSet Γ) ∧
    ∀ g ∈ Γ, ∀ z ∈ domainOfDiscontinuity Γ,
      connectedComponentIn (domainOfDiscontinuity Γ) (g • z) =
        connectedComponentIn (domainOfDiscontinuity Γ) z

/-! ## Conventions -/

/-- The extended real line `ℝ̂ = ℝ ∪ {∞} ⊆ Ĉ`, the boundary circle of the upper half-plane. -/
def realCircle : Set Ĉ := ((↑) : ℂ → Ĉ) '' range ((↑) : ℝ → ℂ) ∪ {OnePoint.infty}

/-- A *round circle* of `Ĉ`: the image of `ℝ̂` under a Möbius transformation. -/
def IsRoundCircle (C : Set Ĉ) : Prop := ∃ c : PSL(2, ℂ), C = c • realCircle

/-- A subgroup `H ≤ PSL(2, ℂ)` is a *surface group of genus `g`* if it is isomorphic to the
fundamental group of the closed orientable surface of genus `g`. -/
def IsSurfaceGroup (H : Subgroup PSL(2, ℂ)) (g : ℕ) : Prop :=
  Nonempty (H ≃* SurfaceGroup.Orientable g 0)

/-- A *quasi-Fuchsian surface subgroup* of `Γ`: a subgroup of `Γ` that is quasi-Fuchsian and a
surface group of genus at least `2`. -/
def IsQuasiFuchsianSurfaceSubgroup (H : Subgroup PSL(2, ℂ)) : Prop :=
  H ≤ Γ ∧ IsQuasiFuchsian H ∧ ∃ g, 2 ≤ g ∧ IsSurfaceGroup H g

/-! ## Layers 5 and 6: the surface subgroup theorem -/

/-- 5.4 **Kahn–Markovic** (closed manifolds; their Theorems 1.1 and 1.2) and 6.5
**Kahn–Wright** (cusped finite-volume manifolds; their Theorem 1.1): every lattice of
`PSL(2, ℂ)` contains a quasi-Fuchsian surface subgroup. The README proves the stronger statement
that for every `K > 1` the subgroup can be taken `K`-quasi-Fuchsian. Torsion is allowed: the
proof passes to a torsion-free subgroup of finite index. -/
theorem exists_isQuasiFuchsianSurfaceSubgroup (hΓ : Γ.IsCofiniteKleinian) :
    ∃ H : Subgroup PSL(2, ℂ), IsQuasiFuchsianSurfaceSubgroup Γ H := by
  sorry

/-! ## Layer 7: ubiquity -/

/-- 7.1 **Ubiquity, circle form** (Bergeron–Wise, Proposition 5.1, for closed manifolds;
Kahn–Wright, Theorem 1.1, for cusped ones). For every round circle `C` and every open `U ⊇ C`
there is a quasi-Fuchsian surface subgroup whose limit set lies in `U` and which divides the
points outside `U` exactly as `C` does. -/
theorem ubiquity (hΓ : Γ.IsCofiniteKleinian) (C U : Set Ĉ) (hC : IsRoundCircle C)
    (hU : IsOpen U) (hCU : C ⊆ U) :
    ∃ H : Subgroup PSL(2, ℂ), IsQuasiFuchsianSurfaceSubgroup Γ H ∧ limitSet H ⊆ U ∧
      ∀ z ∉ U, ∀ w ∉ U,
        (connectedComponentIn Cᶜ z = connectedComponentIn Cᶜ w ↔
          connectedComponentIn (domainOfDiscontinuity H) z =
            connectedComponentIn (domainOfDiscontinuity H) w) := by
  sorry

/-- 7.2 **Separation** (Bergeron–Wise, Corollary 5.2, for closed manifolds; the same for cusped
ones). Any two distinct points of `Ĉ` lie in different components of the domain of discontinuity
of some quasi-Fuchsian surface subgroup. -/
theorem exists_separating (hΓ : Γ.IsCofiniteKleinian) {z w : Ĉ} (hzw : z ≠ w) :
    ∃ H : Subgroup PSL(2, ℂ), IsQuasiFuchsianSurfaceSubgroup Γ H ∧
      z ∈ domainOfDiscontinuity H ∧ w ∈ domainOfDiscontinuity H ∧
      connectedComponentIn (domainOfDiscontinuity H) z ≠
        connectedComponentIn (domainOfDiscontinuity H) w := by
  sorry

/-! ## Layer 8: counting surface subgroups -/

/-- 8.2 The surface subgroups of `Γ` of genus between `2` and `g`. -/
def surfaceSubgroupsUpTo (g : ℕ) : Set (Subgroup PSL(2, ℂ)) :=
  {H | H ≤ Γ ∧ ∃ k, 2 ≤ k ∧ k ≤ g ∧ IsSurfaceGroup H k}

/-- 8.2 Conjugacy by an element of `Γ`. -/
def ConjInΓ (H₁ H₂ : Subgroup PSL(2, ℂ)) : Prop :=
  ∃ γ ∈ Γ, H₂ = ConjAct.toConjAct γ • H₁

/-- 8.2 The conjugacy classes in `Γ` of surface subgroups of genus between `2` and `g`
(Kahn–Markovic's `s₂(M, g)` counts them). -/
def SurfaceSubgroupClasses (g : ℕ) : Type :=
  Quot fun H₁ H₂ : surfaceSubgroupsUpTo Γ g => ConjInΓ Γ H₁ H₂

/-- 8.5 The classes of surface subgroups of genus between `2` and `g` under the equivalence
relation generated by conjugacy in `Γ` and commensurability (Kahn–Markovic's `s₁(M, g)` counts
them; commensurability alone would give infinitely many classes, since a quasi-Fuchsian surface
subgroup has infinitely many pairwise non-commensurable conjugates). -/
def CommensurabilityClasses (g : ℕ) : Type :=
  Quot fun H₁ H₂ : surfaceSubgroupsUpTo Γ g =>
    ∃ γ ∈ Γ, Subgroup.Commensurable (ConjAct.toConjAct γ • (H₁ : Subgroup PSL(2, ℂ))) H₂

/-- 8.5 **Kahn–Markovic, counting essential surfaces, Theorem 1.1.** For a closed hyperbolic
3-manifold, the numbers of classes of surface subgroups of genus at most `g`, up to conjugacy
and up to commensurability and conjugacy, are finite and lie between `(c₁ g)^{2g}` and
`(c₂ g)^{2g}` for large `g`. The finiteness is part of the statement: `Nat.card` of an infinite
type is `0`. -/
theorem surfaceSubgroup_count (hΓ : Γ.IsCofiniteKleinian) (htf : Γ.IsTorsionFreeKleinian)
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g) :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧ ∃ g₀ : ℕ, ∀ g ≥ g₀,
      Finite (SurfaceSubgroupClasses Γ g) ∧ Finite (CommensurabilityClasses Γ g) ∧
      (c₁ * g) ^ (2 * g) ≤ (Nat.card (CommensurabilityClasses Γ g) : ℝ) ∧
      Nat.card (CommensurabilityClasses Γ g) ≤ Nat.card (SurfaceSubgroupClasses Γ g) ∧
      (Nat.card (SurfaceSubgroupClasses Γ g) : ℝ) ≤ (c₂ * g) ^ (2 * g) := by
  sorry

/-! ## Layer 11: quasi-Fuchsian surfaces with cusps -/

/-- 11.6 **Quasi-Fuchsian surfaces with a prescribed cusp** (Cooper–Futer, Theorem 1.5, by the
route of their Remarks 4.10–4.12). For every parabolic `g` of a lattice `Γ` some quasi-Fuchsian
subgroup of `Γ` contains a nontrivial power of `g`, so has the slope of `g` at its cusp. Applied
to two non-commensurable parabolics of each cusp group, it gives the surfaces with two distinct
slopes at each cusp used by the peripheral walls of 11.7. -/
theorem exists_quasiFuchsian_pow_mem (hΓ : Γ.IsCofiniteKleinian) {g : PSL(2, ℂ)} (hg : g ∈ Γ)
    (hpar : ProjectiveSpecialLinearGroup.IsParabolic g) :
    ∃ H : Subgroup PSL(2, ℂ), H ≤ Γ ∧ IsQuasiFuchsian H ∧ ∃ n : ℕ, 0 < n ∧ g ^ n ∈ H := by
  sorry

/-- 11.8 **Quasi-Fuchsian surfaces with one immersed slope** (Cooper–Futer, Theorem 7.3, through
Baker–Cooper's prefabricated manifolds). For every parabolic `g` of a lattice `Γ` there is a
quasi-Fuchsian subgroup of `Γ` containing a nontrivial power of `g` all of whose parabolic elements
are, up to conjugacy in `Γ`, commensurable with `g`: every cusp of the surface goes to a multiple
of the slope of `g` on its one cusp. -/
theorem exists_quasiFuchsian_immersedSlope (hΓ : Γ.IsCofiniteKleinian) {g : PSL(2, ℂ)}
    (hg : g ∈ Γ) (hpar : ProjectiveSpecialLinearGroup.IsParabolic g) :
    ∃ H : Subgroup PSL(2, ℂ), H ≤ Γ ∧ IsQuasiFuchsian H ∧ (∃ n : ℕ, 0 < n ∧ g ^ n ∈ H) ∧
      ∀ h ∈ H, ProjectiveSpecialLinearGroup.IsParabolic h →
        ∃ γ ∈ Γ, ∃ m n : ℤ, n ≠ 0 ∧ (γ * h * γ⁻¹) ^ n = g ^ m := by
  sorry

end

end TauCetiRoadmap.SurfaceSubgroupsOfHyperbolicThreeManifolds
