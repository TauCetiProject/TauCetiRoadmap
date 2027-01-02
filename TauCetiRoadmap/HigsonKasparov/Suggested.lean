/-
Copyright (c) 2026 Alex Gu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Topology.Bases
import TauCeti.Analysis.CStarAlgebra.Action.CrossedProduct.Regular
import TauCeti.Analysis.Matrix.GeneralLinearGroup.Unitization.Basic
import TauCeti.GroupTheory.HaagerupProperty.Basic
import TauCeti.LinearAlgebra.Matrix.ProjectionMonoid.Unitization.Basic

/-!
# The Higson–Kasparov theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry`, the headline
theorems of the README that are statable against the pinned Mathlib and Tau Ceti, together with the
two definitions they need: metric properness of an affine isometric action and a-T-menability of a
topological group (README, Conventions 2). Stated here:

* a countable discrete group is a-T-menable exactly when it has the Haagerup property
  `TauCeti.HasHaagerupProperty` (README §1.2). With `TauCeti.hasHaagerupProperty_of_amenable` this
  gives the a-T-menability of countable amenable groups, whose explicit action README §1.3
  constructs; that consequence is not restated here.
* for a second countable locally compact a-T-menable group acting on a separable C*-algebra, the
  quotient map `TauCeti.CStarAction.RegularCrossedProduct.fromFull` from the full crossed product
  `TauCeti.CStarAction.FullCrossedProduct` onto the regular crossed product
  `TauCeti.CStarAction.regularAlgebra` of a faithful representation, which is the reduced crossed
  product, induces bijections of the K-groups `TauCeti.UnitizationKZero` and
  `TauCeti.UnitizationKOne` (README §10.2): the K-theory consequence of K-amenability.

Headline theorems of the README that are not statable at the pins, and the carrier each lacks:

* γ = 1 (README §9.3): for a continuous metrically proper affine isometric action on a separable
  real Hilbert space H, b ⊗ d = 1 in KK^G(ℂ, ℂ) for the dual-Dirac and Dirac classes of the
  C*-algebra A(H), which is a proper G-C*-algebra (README §5.3). There are no equivariant Kasparov
  groups, no spatial graded tensor product of C*-algebras, and no C*-algebra A(H).
* K-amenability of a-T-menable groups itself (README §10.2), and the KK-equivalence of the full and
  the reduced crossed product it gives (README §10.1): there are no Kasparov groups, equivariant or
  not. Only the K-theory consequence of the KK-equivalence is statable, and is stated.
* The Baum–Connes isomorphism with coefficients for second countable locally compact a-T-menable
  groups (README §11.7): there are no equivariant Kasparov groups and no topological K-theory
  RK^G(EG; B) of a universal proper G-space.
-/

namespace TauCetiRoadmap.HigsonKasparov

universe u v

open Filter MeasureTheory

/-- An affine isometric action `ρ` of a topological group `G` on a real inner product space `H` is
**metrically proper** when the norm of its cocycle `g ↦ ρ g 0` tends to infinity as `g` leaves every
compact subset of `G` (README, Conventions 2; Higson–Kasparov, *E-theory and KK-theory for groups
which act properly and isometrically on Hilbert space*, Definition 4.8). For a compact group every
action is metrically proper, the cocompact filter being `⊥`. -/
def IsMetricallyProper {G H : Type*} [Group G] [TopologicalSpace G] [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] (ρ : G →* (H ≃ᵃⁱ[ℝ] H)) : Prop :=
  Tendsto (fun g => ‖ρ g 0‖) (cocompact G) atTop

/-- A topological group `G` is **a-T-menable** when it has a continuous, metrically proper action by
affine isometries on a separable real Hilbert space (README, Conventions 2; Higson–Kasparov, p. 24).
Continuity asks that every orbit map `g ↦ ρ g v` be continuous. -/
def IsATMenable (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℝ H) (_ : CompleteSpace H)
    (_ : TopologicalSpace.SeparableSpace H) (ρ : G →* (H ≃ᵃⁱ[ℝ] H)),
    (∀ v : H, Continuous fun g => ρ g v) ∧ IsMetricallyProper ρ

/-! ## Layer 1: affine isometric actions and a-T-menable groups -/

/-- **a-T-menability is the Haagerup property** for countable discrete groups: a countable discrete
group has a metrically proper affine isometric action on a separable real Hilbert space exactly
when the constant function `1` is a pointwise limit of normalized positive-definite functions
vanishing at infinity (README §1.2; Higson–Kasparov, p. 24). One direction applies Schoenberg's
theorem to `exp(−t‖κ(g)‖²)`; the other builds a proper conditionally negative definite function and
its Hilbert space. -/
theorem isATMenable_iff_hasHaagerupProperty (Γ : Type*) [Group Γ] [TopologicalSpace Γ]
    [DiscreteTopology Γ] [Countable Γ] :
    IsATMenable Γ ↔ TauCeti.HasHaagerupProperty Γ := by
  sorry

/-! ## Layer 10: K-amenability -/

/-- **The full and the reduced crossed product of an a-T-menable group have the same K-theory**
(README §10.2; Higson–Kasparov, Theorem 1.2 and the remark after it, p. 26). Let `G` be a second
countable locally compact a-T-menable group, `α` an action of `G` on a separable C*-algebra `A`,
`μ` a left Haar measure and `ρ` a faithful representation of `A`. The regular crossed product
`TauCeti.CStarAction.regularAlgebra α ρ μ`, the norm closure of the regular representation
induced from `ρ`, is the reduced crossed product, and the quotient map `λ_A` onto it,
`TauCeti.CStarAction.RegularCrossedProduct.fromFull α μ ρ`, induces bijections on `K₀` and `K₁`.
By README §10.2 `G` is K-amenable, so `λ_A` is a KK-equivalence (README §10.1), and a
KK-equivalence induces isomorphisms of K-groups. Faithfulness of `ρ` is needed: for `ρ = 0` the
regular crossed product is `0`. -/
theorem bijective_unitizationK_map_fromFull {G : Type u} {A : Type v} {H : Type v}
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G] [NonUnitalCStarAlgebra A]
    [TopologicalSpace.SeparableSpace A] [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (hG : IsATMenable G) (α : TauCeti.CStarAction G A)
    (ρ : A →⋆ₙₐ[ℂ] (H →L[ℂ] H)) (hρ : Function.Injective ρ) (μ : Measure G)
    [μ.IsHaarMeasure] [μ.InnerRegularCompactLTTop] :
    Function.Bijective (TauCeti.UnitizationKZero.map (R := ℂ)
        (TauCeti.CStarAction.RegularCrossedProduct.fromFull α μ ρ)) ∧
      Function.Bijective (TauCeti.UnitizationKOne.map
        (A := TauCeti.CStarAction.FullCrossedProduct α μ)
        (B := ↥(TauCeti.CStarAction.regularAlgebra α ρ μ))
        (TauCeti.CStarAction.RegularCrossedProduct.fromFull α μ ρ)) := by
  sorry

end TauCetiRoadmap.HigsonKasparov
