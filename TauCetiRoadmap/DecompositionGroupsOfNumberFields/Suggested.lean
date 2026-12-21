module

public import Mathlib.FieldTheory.AbsoluteGaloisGroup
public import Mathlib.FieldTheory.Galois.Infinite
public import Mathlib.FieldTheory.PolynomialGaloisGroup
public import Mathlib.NumberTheory.NumberField.Basic
public import Mathlib.NumberTheory.Ostrowski
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import TauCeti.Analysis.AbsoluteValue.Place
public import TauCeti.NumberTheory.LocalField.AbsoluteRamificationIndex
public import TauCeti.NumberTheory.NumberField.PlacesOver.ValuationSubring

/-!
# Decomposition groups of number fields: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for headline milestones; discharging them finishes neither a
layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti: solvably closed fields (0.1), F. K. Schmidt's
theorem (1.1), the trivial intersection of decomposition groups (1.2), centre-freeness (1.3),
Neukirch's recognition theorem with existence, uniqueness and finite index (3.2),
the characterisation of decomposition groups as the maximal local subgroups (3.3) and the
bijection of primes (4.1).

Primes are the finite places of ArithmeticGaloisRepresentations §2.1, Tau Ceti's
`AbsoluteValue.Place` with `IsNonarchimedean`; the decomposition group of `P` in `Ω ≃ₐ[K] Ω` is
`MulAction.stabilizer (Ω ≃ₐ[K] Ω) P.1`. No new type or predicate is introduced for either.

Not stated here:

* local degrees (0.2, 0.3) and the identification of decomposition groups with local Galois groups
  (0.4, 0.5): they need the completion of a number field at a place and the local embedding of
  ArithmeticGaloisRepresentations §2.1, which has no declaration at the pin;
* the cohomological statements of Layer 2, which are inputs to 3.2 rather than headline results;
* the invariants and arithmetic equivalence of 4.2 and 4.3, which need the unfiltered comparisons
  of LocalAnabelianGeometry §§2.1–2.3, not declared at the pin.

Suggested home: `TauCeti/NumberTheory/NumberField/Anabelian/`.
-/

@[expose] public section

open AbsoluteValue TauCeti

universe u

namespace TauCetiRoadmap.DecompositionGroupsOfNumberFields

/-! ## 0.1 Solvably closed fields -/

/-- A field is **solvably closed** when every separable polynomial whose Galois group is solvable
splits. -/
def IsSolvablyClosed (F : Type*) [Field F] : Prop :=
  ∀ p : Polynomial F, p.Separable → Group.IsSolvable p.Gal → p.Splits

/-- In characteristic `0`, a field is solvably closed if and only if it has no Galois extension of
prime degree. The extensions `E` range over the universe of `F`, which contains a model of every
finite extension of `F`. -/
theorem isSolvablyClosed_iff_forall_finrank_ne_prime (F : Type u) [Field F] [CharZero F] :
    IsSolvablyClosed F ↔
      ∀ (E : Type u) [Field E] [Algebra F E] [FiniteDimensional F E] [IsGalois F E],
        ¬ (Module.finrank F E).Prime :=
  sorry

/-- An algebraic closure is solvably closed. A sanity check that the definition admits
algebraically closed fields, not a milestone, so it is proved here. -/
theorem isSolvablyClosed_of_isAlgClosed (F : Type*) [Field F] [IsAlgClosed F] :
    IsSolvablyClosed F :=
  fun p _ _ => IsAlgClosed.splits p

section Global

variable {k Ω : Type*} [Field k] [NumberField k] [Field Ω] [CharZero Ω] [Algebra k Ω]
  [IsGalois k Ω]

/-! ## Layer 1: F. K. Schmidt's theorem and its consequences -/

/-- **F. K. Schmidt's theorem** [Neukirch 1969b, Lemma 8]: a proper subfield `K` of a solvably
closed `Ω` has at most one prime that is indecomposable in `Ω`, where `𝔭` is indecomposable when
any two primes of `Ω` above it are equal. -/
theorem eq_of_indecomposable (hΩ : IsSolvablyClosed Ω) (K : IntermediateField k Ω) (hK : K ≠ ⊤)
    (𝔭 𝔭' : {w : Place K // IsNonarchimedean w.val})
    (h𝔭 : ∀ P P' : {w : Place Ω // IsNonarchimedean w.val},
      P.1.under K = 𝔭.1 → P'.1.under K = 𝔭.1 → P = P')
    (h𝔭' : ∀ P P' : {w : Place Ω // IsNonarchimedean w.val},
      P.1.under K = 𝔭'.1 → P'.1.under K = 𝔭'.1 → P = P')
    (hP : ∃ P : {w : Place Ω // IsNonarchimedean w.val}, P.1.under K = 𝔭.1)
    (hP' : ∃ P : {w : Place Ω // IsNonarchimedean w.val}, P.1.under K = 𝔭'.1) :
    𝔭 = 𝔭' :=
  sorry

/-- **Decomposition groups of distinct primes meet trivially** [NSW 12.1.3]. -/
theorem stabilizer_inf_stabilizer_eq_bot (hΩ : IsSolvablyClosed Ω)
    {P P' : {w : Place Ω // IsNonarchimedean w.val}} (h : P ≠ P') :
    MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 ⊓ MulAction.stabilizer (Ω ≃ₐ[k] Ω) P'.1 = ⊥ :=
  sorry

/-- **A decomposition group is its own normalizer** [NSW 12.1.4]. -/
theorem normalizer_stabilizer_eq (hΩ : IsSolvablyClosed Ω)
    (P : {w : Place Ω // IsNonarchimedean w.val}) :
    Subgroup.normalizer (MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 : Set (Ω ≃ₐ[k] Ω)) =
      MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 :=
  sorry

/-- **Centre-freeness** [NSW 12.1.6]: the Galois group of a solvably closed Galois extension of a
number field has trivial centre. -/
theorem center_eq_bot (hΩ : IsSolvablyClosed Ω) : Subgroup.center (Ω ≃ₐ[k] Ω) = ⊥ :=
  sorry

/-! ## Layer 3: recognition of decomposition groups -/

/-- **Neukirch's theorem** [NSW 12.1.9]: a closed subgroup of `G(Ω/k)` isomorphic to the absolute
Galois group of a finite extension of `ℚ_p` lies in the decomposition group of exactly one prime of
`Ω`; that prime lies over `p`, and `H` has finite index in its decomposition group. Uniqueness is
among all primes whose decomposition group contains `H`, as in §3.2. -/
theorem existsUnique_le_stabilizer (hΩ : IsSolvablyClosed Ω) {p : ℕ} [Fact p.Prime]
    {κ : Type*} [Field κ] [ValuativeRel κ] [TopologicalSpace κ] [IsNonarchimedeanLocalField κ]
    [FinitePadicExtension κ p] (H : Subgroup (Ω ≃ₐ[k] Ω)) (hH : IsClosed (H : Set (Ω ≃ₐ[k] Ω)))
    (e : H ≃ₜ* Field.absoluteGaloisGroup κ) :
    ∃ P : {w : Place Ω // IsNonarchimedean w.val},
      (H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 ∧ P.1.val.under ℚ = Rat.AbsoluteValue.padic p ∧
        (H.subgroupOf (MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1)).FiniteIndex) ∧
      ∀ Q : {w : Place Ω // IsNonarchimedean w.val},
        H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) Q.1 → Q = P :=
  sorry

/-- **Decomposition groups are the maximal local subgroups** [NSW 12.1.11]: a closed subgroup is
the decomposition group of a prime of `Ω` if and only if it is maximal among the closed subgroups
isomorphic to the absolute Galois group of a finite extension of some `ℚ_p`. The class of such
groups is described by `IsLocal`. -/
theorem exists_eq_stabilizer_iff (hΩ : IsSolvablyClosed Ω)
    (IsLocal : Subgroup (Ω ≃ₐ[k] Ω) → Prop)
    (hIsLocal : ∀ H, IsLocal H ↔ IsClosed (H : Set (Ω ≃ₐ[k] Ω)) ∧
      ∃ (p : ℕ) (_ : Fact p.Prime) (κ : Type) (_ : Field κ) (_ : ValuativeRel κ)
        (_ : TopologicalSpace κ) (_ : IsNonarchimedeanLocalField κ) (_ : FinitePadicExtension κ p),
        Nonempty (H ≃ₜ* Field.absoluteGaloisGroup κ))
    (D : Subgroup (Ω ≃ₐ[k] Ω)) :
    (∃ P : {w : Place Ω // IsNonarchimedean w.val}, D = MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1) ↔
      IsLocal D ∧ ∀ H, IsLocal H → D ≤ H → H = D :=
  sorry

end Global

/-! ## 4.1 The local correspondence -/

/-- **The bijection of primes** [NSW 12.2.4]: an isomorphism of the Galois groups of two solvably
closed Galois extensions of number fields carries decomposition groups onto decomposition groups,
through a unique bijection of primes. -/
theorem existsUnique_equiv_map_stabilizer {k₁ Ω₁ k₂ Ω₂ : Type*} [Field k₁] [NumberField k₁]
    [Field Ω₁] [CharZero Ω₁] [Algebra k₁ Ω₁] [IsGalois k₁ Ω₁] [Field k₂] [NumberField k₂]
    [Field Ω₂] [CharZero Ω₂] [Algebra k₂ Ω₂] [IsGalois k₂ Ω₂] (hΩ₁ : IsSolvablyClosed Ω₁)
    (hΩ₂ : IsSolvablyClosed Ω₂)
    (σ : (Ω₁ ≃ₐ[k₁] Ω₁) ≃ₜ* (Ω₂ ≃ₐ[k₂] Ω₂)) :
    ∃! e : {w : Place Ω₁ // IsNonarchimedean w.val} ≃ {w : Place Ω₂ // IsNonarchimedean w.val},
      ∀ P, (MulAction.stabilizer (Ω₁ ≃ₐ[k₁] Ω₁) P.1).map σ.toMulEquiv.toMonoidHom =
        MulAction.stabilizer (Ω₂ ≃ₐ[k₂] Ω₂) (e P).1 :=
  sorry

end TauCetiRoadmap.DecompositionGroupsOfNumberFields
