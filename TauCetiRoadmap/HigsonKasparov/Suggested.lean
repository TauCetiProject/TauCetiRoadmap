/-
Copyright (c) 2026 Alex Gu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Topology.Bases
import TauCeti.GroupTheory.HaagerupProperty.Basic
import TauCeti.GroupTheory.Amenable.Basic

/-!
# The Higson–Kasparov theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry`, the headline
theorems of the README that are statable against the pinned Mathlib and Tau Ceti, together with the
two definitions they need: metric properness of an affine isometric action and a-T-menability of a
topological group (README, Conventions 2). Stated here: a countable discrete group is a-T-menable
exactly when it has the Haagerup property `TauCeti.HasHaagerupProperty` (README §1.2), and a
countable amenable discrete group is a-T-menable (README §1.3).

Headline theorems of the README that are not statable at the pins, and the carrier each lacks:

* γ = 1 (README §9.3): for a continuous metrically proper affine isometric action on a separable
  real Hilbert space H, b ⊗ d = 1 in KK^G(ℂ, ℂ) for the dual-Dirac and Dirac classes of the
  C*-algebra A(H), which is a proper G-C*-algebra (README §5.3). There are no equivariant Kasparov
  groups, no spatial graded tensor product of C*-algebras, and no C*-algebra A(H).
* K-amenability of a-T-menable groups (README §10.2), and the KK-equivalence of the full and the
  reduced crossed product it gives (README §10.1): there are no Kasparov groups and no K-groups of
  C*-algebras.
* The Baum–Connes isomorphism with coefficients for countable discrete a-T-menable groups (README
  §11.5): there are no K-groups of C*-algebras, no equivariant Kasparov groups, and no topological
  K-theory RK^Γ(EΓ; B) of a universal proper Γ-space.
-/

namespace TauCetiRoadmap.HigsonKasparov

open Filter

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

/-- **Countable amenable groups are a-T-menable** (README §1.3; Higson–Kasparov, Corollary 9.2,
after Bekka, Cherix and Valette): square roots of Reiter functions give a metrically proper cocycle
for the regular representation on `ℓ²(ℕ × Γ, ℝ)`. -/
theorem IsATMenable.of_amenable (Γ : Type*) [Group Γ] [TopologicalSpace Γ] [IsTopologicalGroup Γ]
    [DiscreteTopology Γ] [Countable Γ] [TauCeti.Amenable Γ] :
    IsATMenable Γ := by
  sorry

end TauCetiRoadmap.HigsonKasparov
