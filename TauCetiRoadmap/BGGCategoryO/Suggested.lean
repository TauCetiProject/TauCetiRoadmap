/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.Algebra.Lie.HighestWeight.Verma
import TauCeti.Algebra.Lie.CategoryO.HighestWeight
import TauCeti.Algebra.Category.LieModuleCat.Basic
import TauCeti.LinearAlgebra.RootSystem.Weyl.DotAction
import TauCeti.Algebra.Lie.KacMoody.Irreducible
import TauCeti.Algebra.Lie.KacMoody.RootSpace
import TauCeti.LinearAlgebra.Matrix.Cartan.Realization.InvariantForm.Dual

/-!
# The BGG category O: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file states
the roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti, each
with `sorry`, with only the definitions their statements need. It is read as suggested forms,
never as an exhaustive checklist.

Stated here:

* finite type (README Layers 1 and 2), for a finite-dimensional Lie algebra `L` with
  nondegenerate Killing form over a field `K` of characteristic zero and a splitting Cartan
  subalgebra `H` with a base `b` of its root system: Verma maps are injective and unique up to
  scalar, `M(λ)` is simple exactly when `λ` is antidominant, the Verma embedding
  `M(s_α · λ) ⊆ M(λ)`, and the Bernstein–Gelfand–Gelfand theorem (`L(μ)` is a subquotient of
  `M(λ)` exactly when `μ` is strongly linked to `λ`), with its Harish-Chandra corollary that
  composition factors of `M(λ)` have highest weights in `W · λ`; and, for `O` as a full
  subcategory of Tau Ceti's category `TauCeti.LieModuleCat` of Lie modules, that `O` has enough
  projectives and that `M(λ)` is projective in `O` when `λ` is dominant;
* symmetrizable Kac–Moody type (README Layer 1), for Tau Ceti's presented Kac–Moody algebra on a
  finite-dimensional realization over a field of characteristic zero: the Gabber–Kac theorem (an
  ideal meeting the Cartan subalgebra trivially is zero), the Kac–Kazhdan simplicity criterion and
  the Kac–Kazhdan composition-factor theorem.

Not statable at the pins:

* the rest of the categorical theory of README Layers 2–7: the pins give `O` as a full
  subcategory of `TauCeti.LieModuleCat`, which is preadditive with biproducts, but no abelian
  structure on it, no multiplicities `(M : M(μ))` of standard filtrations and no decomposition by
  generalized central characters, so BGG reciprocity, the block decomposition as an equivalence,
  the highest weight category structure, translation and projective functors (built from the
  projections onto blocks), twisting functors and the Bernstein–Gelfand classification have no
  carrier;
* Soergel's Endomorphismensatz, Struktursatz and the Kazhdan–Lusztig conjecture (README
  Layers 4 and 5): the pins have neither the coinvariant algebra of a Weyl group action nor
  Kazhdan–Lusztig polynomials;
* Koszul duality (README Layer 6): the pins have no graded category `O` and no Koszul rings;
* parabolic category `O` (README Layer 7): its projectives, reciprocity and resolutions need the
  carriers missing in the first item.

The finite length of Verma modules (README §1.2) is not stated here: every object of `O` has
finite length by LocallyAnalyticRepresentationsOfLocalGroups §4.2, which this roadmap cites.
-/

namespace TauCetiRoadmap.BGGCategoryO

open LieAlgebra LieModule Module TauCeti CategoryTheory

universe u v w w'

section Subquotient

variable (K : Type u) (L : Type v) [CommRing K] [LieRing L] [LieAlgebra K L]
  (M : Type w) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
  (S : Type w') [AddCommGroup S] [Module K S] [LieRingModule L S] [LieModule K L S]

/-- `S` is a **subquotient** of the Lie module `M`: there are Lie submodules `N₁`, `N₂` of `M`
with `N₂ ⧸ (N₁ ∩ N₂) ≅ S`. For a simple `S` and a module of finite length this says that `S` is a
composition factor of `M` (README §0.3). -/
def IsLieSubquotient : Prop :=
  ∃ N₁ N₂ : LieSubmodule K L M,
    Nonempty ((↥N₂ ⧸ LieSubmodule.comap N₂.incl N₁) ≃ₗ⁅K,L⁆ S)

end Subquotient

section FiniteType

variable {K : Type u} {L : Type v} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
  [IsKilling K L] [FiniteDimensional K L]
  {H : LieSubalgebra K L} [H.IsCartanSubalgebra] [IsTriangularizable K H L]
  (b : (IsKilling.rootSystem H).Base)

/-- `λ` is **antidominant** (README Conventions, Humphreys §3.5): `⟨λ + ρ, α^∨⟩` is not a positive
integer for any positive root `α`. -/
def IsAntidominant (lam : Dual K H) : Prop :=
  ∀ i, b.IsPos i → ∀ n : ℕ, 0 < n → (lam + weylVector (IsKilling.rootSystem H) b) ((IsKilling.rootSystem H).coroot i) ≠ n

/-- `λ` is **dominant** (README Conventions, Humphreys §3.5): `⟨λ + ρ, α^∨⟩` is not a negative
integer for any positive root `α`. -/
def IsDominant (lam : Dual K H) : Prop :=
  ∀ i, b.IsPos i → ∀ n : ℕ, 0 < n →
    (lam + weylVector (IsKilling.rootSystem H) b) ((IsKilling.rootSystem H).coroot i) ≠ -(n : K)

/-- One **reflection step** below `λ` (README Conventions): `μ = s_α · λ = λ - n α` for a positive
root `α` with `n = ⟨λ + ρ, α^∨⟩` a positive integer. -/
def IsReflectionStep (mu lam : Dual K H) : Prop :=
  ∃ i, b.IsPos i ∧ ∃ n : ℕ, 0 < n ∧
    (lam + weylVector (IsKilling.rootSystem H) b) ((IsKilling.rootSystem H).coroot i) = n ∧ mu = lam - (n : K) • (IsKilling.rootSystem H).root i

/-- **Strong linkage** `μ ↑ λ` (Humphreys §5.1): `μ` is reached from `λ` by finitely many
reflection steps. -/
def StronglyLinked (mu lam : Dual K H) : Prop :=
  Relation.ReflTransGen (fun x y ↦ IsReflectionStep b y x) lam mu

/-- **Nonzero Verma maps are injective** (README §1.2, Humphreys Theorem 4.2(a)). -/
theorem injective_of_lieModuleHom_vermaModule {lam mu : Dual K H}
    (f : VermaModule b mu →ₗ⁅K,L⁆ VermaModule b lam) (hf : f ≠ 0) : Function.Injective f :=
  sorry

/-- **Verma maps are unique up to scalar** (README §1.2, Humphreys Theorem 4.2(b)): the space of
maps `M(μ) → M(λ)` has dimension at most one. -/
theorem rank_lieModuleHom_vermaModule_le_one (lam mu : Dual K H) :
    Module.rank K (VermaModule b mu →ₗ⁅K,L⁆ VermaModule b lam) ≤ 1 :=
  sorry

/-- **The Verma embedding** (README §1.4, Humphreys Theorem 4.6): a reflection step `μ = s_α · λ`
gives an injective map `M(μ) → M(λ)`. -/
theorem exists_injective_lieModuleHom_of_isReflectionStep {lam mu : Dual K H}
    (h : IsReflectionStep b mu lam) :
    ∃ f : VermaModule b mu →ₗ⁅K,L⁆ VermaModule b lam, Function.Injective f :=
  sorry

/-- **Simplicity of Verma modules** (README §1.5, Humphreys Theorem 4.8): `M(λ)` is simple exactly
when `λ` is antidominant. -/
theorem isIrreducible_vermaModule_iff (lam : Dual K H) :
    IsIrreducible K L (VermaModule b lam) ↔ IsAntidominant b lam :=
  sorry

/-- **The Bernstein–Gelfand–Gelfand theorem** (README §1.4, Humphreys Theorem 5.1 and §5.2):
`L(μ)` is a composition factor of `M(λ)` exactly when `μ ↑ λ`. -/
theorem isLieSubquotient_vermaModule_iff (lam mu : Dual K H) :
    IsLieSubquotient K L (VermaModule b lam) (irreducibleQuotient b mu) ↔
      StronglyLinked b mu lam :=
  sorry

/-- **Linkage** (README §2.1, Humphreys §1.12 and Theorem 5.1): the highest weights of the
composition factors of `M(λ)` lie in the dot orbit `W · λ`. -/
theorem exists_dotAction_eq_of_isLieSubquotient {lam mu : Dual K H}
    (h : IsLieSubquotient K L (VermaModule b lam) (irreducibleQuotient b mu)) :
    ∃ w, dotAction (IsKilling.rootSystem H) b w lam = mu :=
  sorry

/-- The **category `O`** (README Conventions): the full subcategory of Tau Ceti's category of Lie
modules over `L` on the modules `M` with `TauCeti.IsCategoryO H 𝔟 M`, `𝔟` the Borel subalgebra of
`b`. Since `O` is closed under quotients, its epimorphisms are the surjective maps, so projectivity
in it has its usual meaning. -/
abbrev CategoryO : Type _ :=
  ObjectProperty.FullSubcategory
    (fun M : LieModuleCat.{max u v} K L ↦ IsCategoryO H (borelSubalgebra H b) M)

/-- **`O` has enough projectives** (README §2.3, Humphreys Theorem 3.8): every object of `O` is a
quotient of a projective object of `O`. -/
theorem enoughProjectives_categoryO : EnoughProjectives (CategoryO b) :=
  sorry

/-- **Dominant Verma modules are projective** (README §1.5, Humphreys Proposition 3.8): if `λ` is
dominant, `M(λ)` is a projective object of `O`. -/
theorem projective_vermaModule_of_isDominant {lam : Dual K H} (h : IsDominant b lam) :
    Projective (⟨LieModuleCat.of K L (VermaModule b lam), isCategoryO_vermaModule b lam⟩ :
      CategoryO b) :=
  sorry

end FiniteType

section KacMoody

open TauCeti.KacMoody

variable {I : Type*} [Fintype I] {K : Type*} [Field K] [CharZero K]
  {H : Type*} [AddCommGroup H] [Module K H] [FiniteDimensional K H]
  {A : SymmetrizableDatum I} (R : CartanRealization (A.cartan.map (Int.cast : ℤ → K)) H)
  (B : CartanRealization.InvariantForm A R) (hB : B.form.Nondegenerate)
  (rho : Dual K H)

/-- **The Gabber–Kac theorem** (README §1.1; Kumar Corollary 3.2.10): for a symmetrizable
generalized Cartan matrix and a realization over a field of characteristic zero, an ideal of the Lie
algebra presented by the Chevalley and Serre relations that meets the Cartan subalgebra `H`
trivially is zero; that is, `𝔯 = 0`, and the Serre relations generate the kernel of the map from
the algebra presented by the Chevalley relations alone to `𝔤(A)/𝔯`. -/
theorem eq_bot_of_disjoint_cartanSubalgebra (J : LieIdeal K (PresentedLieAlgebra R))
    (hJ : Disjoint J.toSubmodule (cartanSubalgebra R).toSubmodule) : J = ⊥ :=
  sorry

/-- `β` is a **positive root** of the presented Kac–Moody algebra (README Conventions): a nonzero
element of `Q₊` with nonzero root space. -/
def IsPositiveRoot (β : Dual K H) : Prop :=
  β ∈ R.posRootCone ∧ β ≠ 0 ∧ rootSpace R β ≠ ⊥

/-- One **Kac–Kazhdan step** below `λ` (README §1.4): `μ = λ - n β` for a positive root `β` and a
positive integer `n` with `2 (λ + ρ, β) = n (β, β)`, the form being the dual of a nondegenerate
standard invariant form. -/
def IsKacKazhdanStep (mu lam : Dual K H) : Prop :=
  ∃ β, IsPositiveRoot R β ∧ ∃ n : ℕ, 0 < n ∧
    2 * B.form.dualForm hB (lam + rho) β = n * B.form.dualForm hB β β ∧ mu = lam - (n : K) • β

/-- **The Kac–Kazhdan simplicity criterion** (README §1.5; Kac–Kazhdan Proposition 3.1): for a
symmetrizable generalized Cartan matrix, `M(λ)` is simple exactly when no Kac–Kazhdan step leaves
`λ`. Here `ρ` is any weight with `ρ(hᵢ) = 1`. -/
theorem isIrreducible_vermaModule_iff_kacKazhdan (hrho : ∀ i, rho (R.coroot i) = 1)
    (lam : Dual K H) :
    IsIrreducible K (PresentedLieAlgebra R) (VermaModule R lam) ↔
      ∀ mu, ¬ IsKacKazhdanStep R B hB rho mu lam :=
  sorry

/-- **The Kac–Kazhdan theorem** (README §1.4; Kac–Kazhdan Theorem 2): `L(μ)` is a subquotient of
`M(λ)` exactly when `μ` is reached from `λ` by finitely many Kac–Kazhdan steps. -/
theorem isLieSubquotient_vermaModule_iff_kacKazhdan (hrho : ∀ i, rho (R.coroot i) = 1)
    (lam mu : Dual K H) :
    IsLieSubquotient K (PresentedLieAlgebra R) (VermaModule R lam) (IrreducibleModule R mu) ↔
      Relation.ReflTransGen (fun x y ↦ IsKacKazhdanStep R B hB rho y x) lam mu :=
  sorry

end KacMoody

end TauCetiRoadmap.BGGCategoryO
