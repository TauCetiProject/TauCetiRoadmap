/-
Copyright (c) 2026 Kim Morrison. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import TauCeti.GroupTheory.HaagerupProperty.DirectedUnion
import TauCeti.GroupTheory.HaagerupProperty.FreeGroup

/-!
# Approximation, deformation and rigidity of finite factors: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry`, the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti and that the
pinned Tau Ceti does not prove.

Stated here: the Haagerup property of the free group of every rank (Layer 4), for Tau Ceti's
`TauCeti.HasHaagerupProperty`.

Proved in the pinned Tau Ceti, and therefore not restated (Layer 3): relative property (T) of the
pair `(ℤ² ⋊ SL₂(ℤ), ℤ²)`, as `TauCeti.relativePropertyT_inl_slTwo`, and of `(ℤ² ⋊ G, ℤ²)` for
every nonamenable subgroup `G ≤ SL₂(ℤ)`, as `Subgroup.relativePropertyT_inl_of_not_amenable`.

Not statable at the pins, and therefore not stated:

* `F(L(ℤ² ⋊ F_n)) = {1}` for a finite-index free subgroup `F_n ≤ SL₂(ℤ)` (Layer 7): the pins have
  no group von Neumann algebra `L(Γ)` with its trace and no amplification `M^t` of a II₁ factor;
* Bernoulli strong rigidity (Layer 9): the pins have no group-measure-space crossed product
  `L∞(X) ⋊ Γ` and no amplification;
* solidity and primeness of `L(F_n)` (Layer 10): the pins have no group von Neumann algebra, no
  relative commutant notion for von Neumann subalgebras with amenability of finite von Neumann
  algebras, and no spatial tensor product of von Neumann algebras.
-/

noncomputable section

namespace TauCetiRoadmap.FactorRigidity

/-! ## Layer 4: Haagerup approximation -/

/-- Haagerup: the free group on any set of generators, in particular `F_n` for `2 ≤ n ≤ ∞`, has
the Haagerup property (Anantharaman–Popa, Examples 16.1.2, for finite rank; for any rank, extend
`exp(−t|·|)` by zero from the free subgroup on the generators that occur in a given finite set).
Tau Ceti proves the countable rank as `TauCeti.hasHaagerupProperty_freeGroup`, and
`TauCeti.HasHaagerupProperty.of_forall_finset_subset` is the zero-extension step. -/
theorem hasHaagerupProperty_freeGroup (ι : Type*) :
    TauCeti.HasHaagerupProperty (FreeGroup ι) := by
  sorry

end TauCetiRoadmap.FactorRigidity
