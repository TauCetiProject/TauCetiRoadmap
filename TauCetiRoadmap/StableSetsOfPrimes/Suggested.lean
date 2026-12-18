module

public import Mathlib
public import TauCeti.NumberTheory.Chebotarev.Density.Chebotarev
public import TauCeti.NumberTheory.NumberField.DirichletDensityBounds
public import TauCeti.RingTheory.DedekindDomain.PrimesAbove

/-!
# Stable sets of primes in number fields: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for headline milestones; discharging them finishes neither a
layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti: almost-inclusion of sets of primes (0.1),
the density of a Chebotarev set pulled back to a finite extension (0.4), the predicates of
Layer 1 for an algebraic extension `𝓛/K` inside a fixed field `Ω` (stabilizing and persisting
fields, stable, persistent and sharply `p`-stable sets), Proposition 2.8 and Corollary 3.4 of
Ivanov (1.4, 1.5), and Ivanov's Lemma 4.4 on cyclic `p`-subgroups of a finite Galois group (2.2).

A finite subextension `L` of `𝓛/K` is an intermediate field of `Ω/K` with `L ≤ 𝓛` and
`[FiniteDimensional K L]`; it is a number field through `NumberField.of_module_finite`, which is
a theorem rather than an instance and is installed with `letI` where a statement needs it. The
pull-back of a set `S` of primes of `K` to `L` is Tau Ceti's
`IsDedekindDomain.HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L) S`.

Not stated here: the Galois cohomology of Layers 2–4, the fields `K_S^R` and the groups
`G_{K,S}^R` of Layer 3, and the free pro-`p` products of Layer 4. They rest on
ArithmeticGaloisDuality's `RestrictedRamification.maxUnramifiedOutside` and on the decomposition
groups of ArithmeticGaloisRepresentations §2.1, neither declared at the Tau Ceti pin.

Suggested home: `TauCeti/NumberTheory/NumberField/StableSets/`.
-/

@[expose] public section

open IsDedekindDomain NumberField
open scoped Pointwise

namespace TauCetiRoadmap.StableSetsOfPrimes

/-! ## Layer 0: densities in finite extensions -/

section Layer0

variable {K : Type*} [Field K] [NumberField K]

/-- `S ⊂~ T`: the primes of `S` outside `T` have Dirichlet density zero
[NSW, Def. 9.1.2]. -/
def AlmostSubset (S T : Set (HeightOneSpectrum (𝓞 K))) : Prop :=
  (S \ T).HasDirichletDensity 0

/-- `S ≃~ T`: each is almost contained in the other. -/
def AlmostEq (S T : Set (HeightOneSpectrum (𝓞 K))) : Prop :=
  AlmostSubset S T ∧ AlmostSubset T S

/-- Almost-inclusion is reflexive. -/
theorem almostSubset_refl (S : Set (HeightOneSpectrum (𝓞 K))) : AlmostSubset S S :=
  sorry

/-- Almost-inclusion is transitive. -/
theorem AlmostSubset.trans {S T U : Set (HeightOneSpectrum (𝓞 K))}
    (hST : AlmostSubset S T) (hTU : AlmostSubset T U) : AlmostSubset S U :=
  sorry

variable {Ω : Type*} [Field Ω] [Algebra K Ω]

/-- **Ivanov 2016, Proposition 3.3.** Let `M/K` be finite Galois and `L/K` finite inside `Ω`, and
`σ ∈ Gal(M/K)`. The pull-back to `L` of the Chebotarev set `P_{M/K}(σ)` has Dirichlet density
`|C(σ) ∩ H| / |H|`, where `H = Gal(M/L ∩ M)` is the subgroup of `Gal(M/K)` fixing `L ∩ M`. -/
theorem hasDirichletDensity_primesAbove_frobeniusPrimeSet
    (M L : IntermediateField K Ω) [FiniteDimensional K M] [IsGalois K M]
    [FiniteDimensional K L] (σ : M ≃ₐ[K] M) :
    letI := NumberField.of_module_finite K M
    letI := NumberField.of_module_finite K L
    (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L)
        (Chebotarev.frobeniusPrimeSet K M (ConjClasses.mk σ))).HasDirichletDensity
      ((Nat.card {τ : M ≃ₐ[K] M // IsConj σ τ ∧ ∀ x : M, (x : Ω) ∈ L → τ x = x} : ℝ) /
        (Nat.card {τ : M ≃ₐ[K] M // ∀ x : M, (x : Ω) ∈ L → τ x = x} : ℝ)) :=
  sorry

end Layer0

/-! ## Layer 1: stable and persistent sets -/

section Layer1

variable {K : Type*} [Field K] [NumberField K] {Ω : Type*} [Field Ω] [Algebra K Ω]

/-- **Ivanov 2016, Definition 2.4, stabilizing fields.** For `r > 1`, the finite subextension `L₀`
of `𝓛/K` is `r`-stabilizing for `S` when some `S₀ ⊆ S` and `a ∈ (0, 1]` satisfy
`a ≤ δ_L(S₀) < r·a` for every finite `L` between `L₀` and `𝓛`. Densities are read through lower
and upper bounds, so the definition does not presuppose that `δ_L(S₀)` exists. -/
def IsStabilizing (𝓛 L₀ : IntermediateField K Ω) (S : Set (HeightOneSpectrum (𝓞 K)))
    (r : ℝ) : Prop :=
  L₀ ≤ 𝓛 ∧ FiniteDimensional K L₀ ∧
    ∃ S₀ ⊆ S, ∃ a : ℝ, 0 < a ∧ a ≤ 1 ∧
      ∀ L : IntermediateField K Ω, L₀ ≤ L → L ≤ 𝓛 → ∀ (_ : FiniteDimensional K L),
        letI := NumberField.of_module_finite K L
        (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L) S₀).IsLowerDirichletDensityBound a ∧
          ∃ b < r * a,
            (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L) S₀).IsUpperDirichletDensityBound b

/-- **Ivanov 2016, Definition 2.4, persisting fields.** The finite subextension `L₀` of `𝓛/K` is
persisting for `S` when some `S₀ ⊆ S` has the same positive density over every finite `L`
between `L₀` and `𝓛`. -/
def IsPersisting (𝓛 L₀ : IntermediateField K Ω) (S : Set (HeightOneSpectrum (𝓞 K))) :
    Prop :=
  L₀ ≤ 𝓛 ∧ FiniteDimensional K L₀ ∧
    ∃ S₀ ⊆ S, ∃ d : ℝ, 0 < d ∧
      ∀ L : IntermediateField K Ω, L₀ ≤ L → L ≤ 𝓛 → ∀ (_ : FiniteDimensional K L),
        letI := NumberField.of_module_finite K L
        (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L) S₀).HasDirichletDensity d

/-- `S` is `r`-stable for `𝓛/K`: it has an `r`-stabilizing field. -/
def IsStableWith (𝓛 : IntermediateField K Ω) (S : Set (HeightOneSpectrum (𝓞 K))) (r : ℝ) :
    Prop :=
  ∃ L₀, IsStabilizing 𝓛 L₀ S r

/-- `S` is stable for `𝓛/K`: it is `r`-stable for some `r > 1`. -/
def IsStable (𝓛 : IntermediateField K Ω) (S : Set (HeightOneSpectrum (𝓞 K))) : Prop :=
  ∃ r > 1, IsStableWith 𝓛 S r

/-- `S` is persistent for `𝓛/K`: it has a persisting field. -/
def IsPersistent (𝓛 : IntermediateField K Ω) (S : Set (HeightOneSpectrum (𝓞 K))) : Prop :=
  ∃ L₀, IsPersisting 𝓛 L₀ S

/-- **Ivanov 2016, Definition 2.4(iii).** `S` is sharply `p`-stable for `𝓛/K` if either `𝓛`
contains a primitive `p`-th root of unity and `S` is `p`-stable for `𝓛/K`, or it does not and `S`
is stable for `𝓛(μ_p)/K`, the compositum of `𝓛` with the field generated by the `p`-th roots of
unity in `Ω`. -/
def IsSharplyStable (𝓛 : IntermediateField K Ω) (S : Set (HeightOneSpectrum (𝓞 K)))
    (p : ℕ) : Prop :=
  ((∃ ζ ∈ 𝓛, IsPrimitiveRoot ζ p) ∧ IsStableWith 𝓛 S p) ∨
    ((¬ ∃ ζ ∈ 𝓛, IsPrimitiveRoot ζ p) ∧
      IsStable (𝓛 ⊔ IntermediateField.adjoin K {ζ : Ω | ζ ^ p = 1}) S)

/-- **Ivanov 2016, Proposition 2.8.** `S` is stable for `𝓛/K` exactly when there is `ε > 0`
with `δ_L(S) > ε` for every finite subextension `L` of `𝓛/K`, read as a uniform lower bound. -/
theorem isStable_iff_exists_isLowerDirichletDensityBound (𝓛 : IntermediateField K Ω)
    (S : Set (HeightOneSpectrum (𝓞 K))) :
    IsStable 𝓛 S ↔
      ∃ ε > 0, ∀ L : IntermediateField K Ω, L ≤ 𝓛 → ∀ (_ : FiniteDimensional K L),
        letI := NumberField.of_module_finite K L
        (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L) S).IsLowerDirichletDensityBound ε :=
  sorry

/-- **Ivanov 2016, Corollary 3.4(i).** A set of primes almost containing the completely split
primes of a finite Galois extension `M/K` is persistent for every algebraic extension `𝓛/K`
inside `Ω`. -/
theorem isPersistent_of_almostSubset_frobeniusPrimeSet_one (M 𝓛 : IntermediateField K Ω)
    [FiniteDimensional K M] [IsGalois K M] {S : Set (HeightOneSpectrum (𝓞 K))}
    (hS : letI := NumberField.of_module_finite K M
      AlmostSubset (Chebotarev.frobeniusPrimeSet K M 1) S) :
    IsPersistent 𝓛 S :=
  sorry

end Layer1

/-! ## Layer 2: cyclic `p`-subgroups are decomposition groups -/

section Layer2

variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  [IsGalois K L]

/-- **Ivanov 2016, Lemma 4.4.** Let `L/K` be finite Galois and `T` a set of primes of `K` that is
`p`-stable for `L/K` with `p`-stabilizing field `K`, stated here through its consequence for the
subsets of `T`: some `T₀ ⊆ T` and `a > 0` have `a ≤ δ_E(T₀) < p·a` for every intermediate field
`E`. Then every cyclic `p`-subgroup of `Gal(L/K)` is the decomposition group of a prime of `L`
above `T`. -/
theorem exists_stabilizer_eq_of_isCyclic {p : ℕ} [Fact p.Prime]
    {T : Set (HeightOneSpectrum (𝓞 K))}
    (hT : ∃ T₀ ⊆ T, ∃ a : ℝ, 0 < a ∧ ∀ E : IntermediateField K L,
      (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 E) T₀).IsLowerDirichletDensityBound a ∧
        ∃ b < p * a,
          (HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 E) T₀).IsUpperDirichletDensityBound b)
    (H : Subgroup (L ≃ₐ[K] L)) [IsCyclic H] (hH : IsPGroup p H) :
    ∃ P : HeightOneSpectrum (𝓞 L), P.under (𝓞 K) ∈ T ∧
      MulAction.stabilizer (L ≃ₐ[K] L) P.asIdeal = H :=
  sorry

end Layer2

end TauCetiRoadmap.StableSetsOfPrimes
