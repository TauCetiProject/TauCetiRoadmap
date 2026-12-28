/-
Copyright (c) 2026 Kim Morrison. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib
import TauCeti.Analysis.VonNeumannAlgebra.Factor
import TauCeti.Analysis.VonNeumannAlgebra.Finite
import TauCeti.Analysis.VonNeumannAlgebra.Group.Basic
import TauCeti.Analysis.VonNeumannAlgebra.SpatialTensor
import TauCeti.GroupTheory.HaagerupProperty.DirectedUnion
import TauCeti.GroupTheory.HaagerupProperty.FreeGroup

/-!
# Approximation, deformation and rigidity of finite factors: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, each with `sorry`, the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti and that the
pinned Tau Ceti does not prove.

Stated here: the Haagerup property of the free group of every rank (Layer 4), for Tau Ceti's
`TauCeti.HasHaagerupProperty`, and primeness of `L(F_n)` for `2 ≤ n ≤ ∞` (Layer 10), for Tau
Ceti's `TauCeti.groupVonNeumannAlgebra` and `VonNeumannAlgebra.spatialTensor`.

Proved in the pinned Tau Ceti, and therefore not restated (Layer 3): relative property (T) of the
pair `(ℤ² ⋊ SL₂(ℤ), ℤ²)`, as `TauCeti.relativePropertyT_inl_slTwo`, and of `(ℤ² ⋊ G, ℤ²)` for
every nonamenable subgroup `G ≤ SL₂(ℤ)`, as `Subgroup.relativePropertyT_inl_of_not_amenable`.

Not statable at the pins, and therefore not stated:

* `F(L(ℤ² ⋊ F_n)) = {1}` for a finite-index free subgroup `F_n ≤ SL₂(ℤ)` (Layer 7): the pins have
  the group von Neumann algebra `L(Γ)` with its trace but no amplification `M^t` of a II₁ factor
  for real `t > 0`;
* Bernoulli strong rigidity (Layer 9): the pins have no group-measure-space crossed product
  `L∞(X) ⋊ Γ` and no amplification;
* solidity of `L(F_n)` (Layer 10): the pins have no amenability of finite von Neumann algebras.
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

/-! ## Layer 10: Solidity and primeness of free group factors -/

/-- Primeness of the free group factors: for a countable set `α` of at least two generators, so
for `L(F_n)` with `2 ≤ n ≤ ∞`, the group von Neumann algebra `L(F_α)` on `ℓ²(F_α)` is not
`*`-isomorphic to the spatial tensor product `M₁ ⊗̄ M₂` of two diffuse finite factors. A finite
factor is diffuse exactly when it is infinite-dimensional. Route: solidity of `L(F_n)` makes both
tensor factors amenable, hence `L(F_n)` amenable, which it is not. -/
theorem isEmpty_starAlgEquiv_spatialTensor_freeGroup (α : Type*) [Countable α] [Nontrivial α]
    [MeasurableSpace (FreeGroup α)] [DiscreteMeasurableSpace (FreeGroup α)]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F] [CompleteSpace F]
    (M₁ : VonNeumannAlgebra E) (M₂ : VonNeumannAlgebra F)
    (hM₁ : M₁.IsFactor) (hM₂ : M₂.IsFactor) (hM₁f : M₁.IsFinite) (hM₂f : M₂.IsFinite)
    (hM₁d : ¬ FiniteDimensional ℂ M₁) (hM₂d : ¬ FiniteDimensional ℂ M₂) :
    IsEmpty (TauCeti.groupVonNeumannAlgebra (FreeGroup α) ≃⋆ₐ[ℂ]
      VonNeumannAlgebra.spatialTensor (M₁ : Set (E →L[ℂ] E)) (M₂ : Set (F →L[ℂ] F))) := by
  sorry

end TauCetiRoadmap.FactorRigidity
