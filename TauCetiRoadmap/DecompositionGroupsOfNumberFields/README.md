# Roadmap: decomposition groups of number fields

**Summary.** Let `k` be a number field and `Ω/k` a Galois extension that is *solvably closed*: it
has no nontrivial abelian extension. `Ω = ℚ̄` and `Ω = ℚ^sol`, the maximal solvable extension of
`ℚ`, are the two main examples. A prime `P` of `Ω` has a decomposition group `G_P ≤ G(Ω/k)`, and
`G_P` is isomorphic to the absolute Galois group `G_{k_v}` of the completion of `k` at
`v = P.under k`. The theme of this roadmap is that the decomposition groups can be recognised inside
the bare topological group `G(Ω/k)`, together with the arithmetic they carry.

- **F. K. Schmidt's theorem.** A proper subfield of `Ω` has at most one prime that does not split in
  `Ω`. Hence distinct primes of `Ω` have decomposition groups meeting trivially, every `G_P` is its
  own normalizer, and `G(Ω/k)` has trivial centre.
- **Neukirch's theorem.** A closed subgroup `H ≤ G(Ω/k)` isomorphic to `G_κ` for a finite extension
  `κ` of some `ℚ_p` lies in the decomposition group of exactly one prime `P` of `Ω`. That prime lies
  over `p`, and `H` has finite index in `G_P`. So the decomposition groups of finite primes are
  exactly the maximal closed subgroups isomorphic to the absolute Galois group of a `p`-adic field.
- **The local correspondence.** An isomorphism of topological groups `σ : G(Ω₁/k₁) ≅ G(Ω₂/k₂)`
  therefore induces a bijection `P ↦ σ_*P` of the primes of `Ω₁` and `Ω₂` with `σ(G_P) = G_{σ_*P}`.
  It preserves the residue characteristic, the local degree, the ramification index, the residue
  degree, inertia and the Frobenius lifts. Corresponding finite subextensions of `Ω₁/k₁` and `Ω₂/k₂`
  therefore have the same Dedekind zeta function.

This is the local half of the Neukirch–Uchida theorem; the global half is out of scope. The roadmap
builds on ArithmeticGaloisRepresentations §2.1, whose places and decomposition groups it uses for
algebraic extensions of `ℚ` of any degree. It uses ClassFieldTheory, whose local invariant, local
duality and global Brauer sequence give the Galois cohomology of algebraic extensions of `ℚ` and
`ℚ_p` (Layer 2), and LocalAnabelianGeometry, whose unfiltered comparisons give the invariants of a
full local Galois group (Layer 4). Completed/Chebotarev supplies the primes that separate field
automorphisms. ProfiniteCohomology and ArithmeticGaloisDuality supply the cohomology of profinite
groups, inflation and restriction.

Layer 0 builds solvably closed fields, local degrees and decomposition fields in infinite
extensions, and shows that over a solvably closed `Ω` a decomposition group is a full local Galois
group. Layer 1 proves F. K. Schmidt's theorem and the group theory it implies. Layer 2 computes the
Galois cohomology of algebraic extensions of `ℚ_p` and `ℚ` with `μ_ℓ` coefficients. Layer 3 proves
Neukirch's recognition theorem. Layer 4 builds the local correspondence.

## Conventions

- **Number fields and `Ω`.** `k` is a number field and `Ω` a field with
  `[Algebra k Ω] [IsGalois k Ω]`; `Ω/k` may be infinite. `G(Ω/K) = Ω ≃ₐ[K] Ω` for an intermediate
  field `k ⊆ K ⊆ Ω`, with Mathlib's Krull topology, under which it is a profinite group. From Layer
  1 on `Ω` is solvably closed (§0.1). An *isomorphism* of such groups is a continuous group
  isomorphism `G(Ω₁/k₁) ≃ₜ* G(Ω₂/k₂)` (Mathlib `ContinuousMulEquiv`); no common ambient field is
  assumed. The case `Ω = ℚ̄` is stated through `IsSepClosure k Ω`.
- **Solvably closed.** A field `F` is solvably closed (`IsSolvablyClosed F`) when every separable
  polynomial over `F` whose Galois group is solvable (Mathlib `Group.IsSolvable p.Gal`) splits in
  `F`.
- **Primes.** A *prime* of a field `L` algebraic over `ℚ`, of finite or infinite degree, is a finite
  place of `L` in the sense of ArithmeticGaloisRepresentations §2.1 (*Absolute-value places*), which
  Tau Ceti implements as `AbsoluteValue.Place L`: an absolute value `w : AbsoluteValue L ℝ` with
  `(w.under ℚ).IsStandard` and `IsNonarchimedean w.val`. `Primes L` is notation for the subtype
  `{w : AbsoluteValue.Place L // IsNonarchimedean w.val}`; no new type or predicate is introduced. A
  prime is determined by its valuation subring `A_P`
  (`AbsoluteValue.Place.finitePlaceEquivValuationSubring`), and for a number field `L`, `Primes L`
  is Mathlib's `NumberField.FinitePlace L` (`AbsoluteValue.Place.finitePlaceEquiv`), hence the
  maximal ideals of `𝓞 L`. The restriction of `P` to a subfield `K` is `P.under K`
  (`AbsoluteValue.Place.under`); `P` *lies over* `𝔭 ∈ Primes K` when `P.under K = 𝔭`, and over the
  rational prime `p` when `P.under ℚ` is the `p`-adic absolute value. Archimedean places are not
  primes; they enter only through the hypothesis "`ℓ` odd or `L` totally imaginary" in §2.4.
- **Decomposition groups.** For `P ∈ Primes Ω` and `k ⊆ K ⊆ Ω`, `G_P(Ω/K)` is
  `MulAction.stabilizer (Ω ≃ₐ[K] Ω) P` for the action of ArithmeticGaloisRepresentations §2.1 (Tau
  Ceti `AbsoluteValue.Place.instMulAction`, `(σ • w) x = w (σ⁻¹ x)`). By that section it is
  Mathlib's `A_P.decompositionSubgroup K`. Through Mathlib's
  `IntermediateField.fixingSubgroupEquiv`, `G(Ω/K)` is the subgroup `K.fixingSubgroup` of `G(Ω/k)`,
  and `G_P(Ω/K)` is `G_P(Ω/k) ⊓ K.fixingSubgroup`.
- **Indecomposable.** A prime `𝔭` of `K` is *indecomposable* in `Ω` if exactly one prime of `Ω` lies
  over it, equivalently `G_P(Ω/K) = G(Ω/K)` for a prime `P` over it.
- **Local fields.** A `p`-adic field is a finite extension `κ` of `ℚ_p`, with the binders of
  LocalAnabelianGeometry: `[Field κ] [ValuativeRel κ] [TopologicalSpace κ]`
  `[IsNonarchimedeanLocalField κ]` `[FinitePadicExtension κ p]`.
  `G_κ = Field.absoluteGaloisGroup κ`. `q_κ` is the cardinality of the residue field, `e_κ`, `f_κ`
  the absolute ramification index and residue degree, and
  `I_κ = TauCeti.inertiaSubgroup κ ⊇ W_κ = TauCeti.wildInertiaSubgroup κ` inertia and wild inertia
  (Completed/LocalFieldsRamification).
- **Frobenius lifts.** An element `σ ∈ G_κ` is a *Frobenius lift* if
  `TauCeti.IsArithFrobeniusLift κ σ` (Completed/LocalFieldsRamification). An element `σ ∈ G(Ω/K)`,
  `K` a number field, is a Frobenius lift at `P ∈ Primes Ω` if it satisfies the two hypotheses of
  ArithmeticGaloisRepresentations §2.1 with `q` the residue cardinality of `P.under K`:
  `σ ∈ G_P(Ω/K)` and `P (σ x − x^q) < 1` whenever `P x ≤ 1`. No predicate is introduced for it.
- **Supernatural numbers.** `Supernatural = Nat.Primes → ℕ∞` is Tau Ceti's `TauCeti.Supernatural`.
  For a subgroup `H` of a profinite group `G`, `(G : H)` is Tau Ceti's `Subgroup.profiniteIndex H`,
  whose exponent at `ℓ` is the supremum over the open normal `N` of the `ℓ`-adic valuation of
  `(G/N : HN/N)`. `ℓ^∞ ∣ (G : H)` means that this exponent is `⊤`.
- **Cohomology.** `Hⁿ(G, A)` is ProfiniteCohomology's carrier for a profinite group `G` and a
  discrete `G`-module `A`, with its inflation, restriction and corestriction. The coefficients are
  `𝔽_ℓ` with trivial action and `μ_ℓ ⊆ Ω` with the Galois action. When `μ_ℓ ⊆ K`, the two are
  identified as `G(Ω/K)`-modules by a choice of primitive `ℓ`-th root of unity, and every statement
  below is independent of that choice.

Suggested home: `TauCeti/NumberTheory/NumberField/Anabelian/`.

## Layer 0: solvably closed fields, primes and decomposition groups

ArithmeticGaloisRepresentations §2.1 owns the places of a field of characteristic `0`, their
restriction to subfields, their existence and transitivity over an algebraic Galois extension of any
degree, decomposition groups as stabilizers with their closedness and conjugation, and, for a number
field `F` and its algebraic closure `F̄`, the identification of a decomposition group with
`G_{F_v}`. Tau Ceti implements the first part (`AbsoluteValue.Place`,
`AbsoluteValue.Place.exists_under_eq`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`). This layer
adds solvably closed fields, decomposition fields and local degrees in infinite extensions, the
decomposition groups of a Galois extension `Ω ⊊ K̄`, and the fullness of decomposition groups over a
solvably closed `Ω`.

### 0.1 Solvably closed fields

- **Definition and characterisations.** `IsSolvablyClosed F` as in the Conventions. For a field `F`
  of characteristic `0`, the following are equivalent: `F` is solvably closed; `F` has no Galois
  extension of prime degree; `F` has no nontrivial finite abelian Galois extension. A solvably
  closed field of characteristic `0` contains all roots of unity, and every element has an `n`-th
  root for every `n ≥ 1`.
- **Solvable closure.** For a Galois extension `E/F`, the solvable closure, proposed name
  `solvableClosure F E : IntermediateField F E`, is the compositum of the finite Galois
  subextensions of `E/F` with solvable Galois group. It is Galois over `F`, and when `E` is
  separably closed it is solvably closed and is the smallest solvably closed intermediate field.
- **Subfields of a solvably closed field.** If `Ω` is solvably closed of characteristic `0` and
  `F ⊆ Ω` is a subfield, then every finite Galois extension of `F` with solvable group embeds in `Ω`
  over `F`. In particular every root of unity lies in `Ω`, `ℚ^ab ⊆ Ω` when `Ω` is algebraic over
  `ℚ`, and such an `Ω` is totally imaginary.

**Checks.**

- `ℚ̄` is solvably closed, and so is the solvable closure `ℚ^sol` of `ℚ` in `ℚ̄`.
- `ℚ^ab` is not solvably closed: `ℚ^ab(∛2)` is a cubic extension, `∛2 ∉ ℚ^ab` because `ℚ(∛2)` is not
  Galois over `ℚ`.
- `ℚ^sol ≠ ℚ̄`: the roots of `x⁵ − x − 1`, whose Galois group over `ℚ` is `S₅`, are not in `ℚ^sol`.

*Needs:* Mathlib `Polynomial.Gal`, `Group.IsSolvable`, `IntermediateField`, `IsGalois`,
`IsCyclotomicExtension`, `isSplittingField_X_pow_sub_C_of_root_adjoin_eq_top`.

### 0.2 Primes and local degrees

Let `F/ℚ` be algebraic, possibly infinite. The primes of `F`, their restriction, extension to
algebraic extensions (`AbsoluteValue.Place.exists_under_eq`) and their valuation subrings are
ArithmeticGaloisRepresentations §2.1. This section adds:

- **Residue characteristic.** Every `P ∈ Primes F` lies over exactly one rational prime `p` (Tau
  Ceti `AbsoluteValue.Place.exists_prime_apply_natCast_lt_one`), its residue characteristic, and
  `P.under E` lies over `p` for every subfield `E`.
- **Local degree.** For a number field `E` and `P ∈ Primes E`, `n_P(E)` is the local degree over `ℚ`
  of the finite place `finitePlaceEquiv P`, Tau Ceti's `NumberField.FinitePlace.localDegree ℚ`,
  which is `e·f = [E_P : ℚ_p]`. For general `F`, `n_P(F) : Supernatural` is the least common
  multiple of the `n_{P.under E}(E)` over the number fields `E ⊆ F`: its exponent at `ℓ` is the
  supremum of their `ℓ`-adic valuations. `F` has *finite local degree at `P`* if `n_P(F)` is finite,
  and then it is attained by every large enough `E`.

**Checks.**

- `F = ℚ̄`: `n_P(ℚ̄)` is `ℓ^∞` at every prime `ℓ`.
- `F = ℚ(μ_{p^∞})`: there is exactly one prime over `p`, and `n_P(F) = (p − 1)·p^∞`; at a prime
  `P` over `ℓ ≠ p`, `n_P(F)` is the supernatural order of `ℓ` in `ℤ_p^×`, which is infinite but
  not `ℓ^∞`.

*Needs:* ArithmeticGaloisRepresentations §2.1 (*Absolute-value places*); Tau Ceti
`AbsoluteValue.Place`, `AbsoluteValue.Place.finitePlaceEquiv`,
`AbsoluteValue.Place.exists_prime_apply_natCast_lt_one`, `NumberField.FinitePlace.localDegree`,
`TauCeti.Supernatural`.

### 0.3 Decomposition groups in infinite Galois extensions

Let `Ω/k` be Galois, possibly infinite, and `P ∈ Primes Ω`. Closedness of `G_P(Ω/K)`,
`G_{gP}(Ω/K) = g G_P(Ω/K) g⁻¹`, the comparison with `A_P.decompositionSubgroup K`, and the
transitivity of `G(Ω/K)` on the primes over a prime of `K` are ArithmeticGaloisRepresentations §2.1.
This section adds:

- **Decomposition fields.** The fixed field `Z_P` of `G_P(Ω/k)` is the smallest intermediate
  field `K` such that `P.under K` is indecomposable in `Ω`. A prime `𝔭` of `K` is indecomposable in
  `Ω` if and only if `G_P(Ω/K) = G(Ω/K)` for one, equivalently every, `P` over `𝔭`; for `K = Ω^H`,
  with `H` a closed subgroup, `G_P(Ω/K) = H ⊓ G_P(Ω/k)` (Mathlib
  `InfiniteGalois.fixingSubgroup_fixedField`).
- **Finite levels.** For `k ⊆ N ⊆ Ω` with `N/k` finite Galois, restriction maps `G_P(Ω/k)` onto
  `MulAction.stabilizer (N ≃ₐ[k] N) (P.under N)`, and `G_P(Ω/k)` is the intersection of the
  preimages of these stabilizers. Surjectivity is the transitivity of `G(Ω/N)` on the primes of `Ω`
  over `P.under N`.
- **Local degree as an index.** For `k ⊆ K ⊆ Ω`, `n_P(K) = (G_P(Ω/k) : G_P(Ω/K)) · n_P(k)` as
  supernatural numbers, the index being `profiniteIndex` of `G_P(Ω/K)` in `G_P(Ω/k)`. For `K` and
  `Ω` number fields, both sides are orders of finite stabilizers (Mathlib
  `Ideal.card_stabilizer_eq`), and the general case is the supremum over finite levels, with Tau
  Ceti's `Subgroup.profiniteIndex_subgroupOf_mul_profiniteIndex` for the tower.

**Checks.**

- In `ℚ(ζ₈)/ℚ` the prime `7` splits into two primes with the same decomposition group `⟨σ₇⟩`,
  `σ₇(ζ₈) = ζ₈⁷`. So distinct primes can share a finite-level decomposition group; the trivial
  intersection of §1.2 is a statement at infinite level.
- `Ω = ℚ̄`, `K = ℚ(√2)`: `2` is a square mod `7` and not mod `3`, so at primes over `7` the index
  `(G_P(ℚ̄/ℚ) : G_P(ℚ̄/K))` is `1`, and at primes over `3` it is `2`.
- `G_P(ℚ̄/ℚ)` has infinite index in `G_ℚ`, since its fixed field, the algebraic numbers in `ℚ_p` for
  an embedding cutting out `P`, has infinite degree over `ℚ`.

*Needs:* §0.2; ArithmeticGaloisRepresentations §2.1 (*Absolute-value places*); Mathlib
`MulAction.stabilizer`, `IntermediateField.fixingSubgroupEquiv`,
`InfiniteGalois.fixingSubgroup_fixedField`, `Ideal.card_stabilizer_eq`; Tau Ceti
`AbsoluteValue.Place.exists_smul_eq_of_under_eq`, `Subgroup.profiniteIndex`,
`Subgroup.profiniteIndex_subgroupOf_mul_profiniteIndex`.

### 0.4 Decomposition groups are local Galois groups

Let `K` be a number field, `K̄` an algebraic closure, `P ∈ Primes K̄` and `v = P.under K`, with
completion `K_v`.

- **Over an algebraic closure.** `G_P(K̄/K) ≃ₜ* G_{K_v}`. This is ArithmeticGaloisRepresentations
  §2.1: *The local embedding* `GaloisRep.localEmbeddingMap K K_v` is a closed embedding onto the
  decomposition group of the prime cut out by the chosen embedding `ι : K̄ → K̄_v`, which is
  `MulAction.stabilizer G_K P` by the comparison in *Absolute-value places*; by transitivity every
  `P` over `v` is cut out by some `ι`. For a `K̄` other than `AlgebraicClosure K`, transport along
  Mathlib's `IsAlgClosure.equiv`.
- **The completion of `Ω`.** For `K ⊆ Ω ⊆ K̄` with `Ω/K` Galois and `P' = P.under Ω`, restriction
  `G_P(K̄/K) → G_{P'}(Ω/K)` is surjective with kernel `G_P(K̄/Ω)`: a lift `τ ∈ G(K̄/K)` of
  `σ ∈ G_{P'}(Ω/K)` carries `P` to a prime over `P'`, and composing with an element of `G(K̄/Ω)`
  (transitivity) brings it back to `P`. Hence `G_{P'}(Ω/K)` is the Galois group over `K_v` of the
  compositum `Ω_{P'} = ι(Ω) · K_v ⊆ K̄_v`.
- **Infinite `K`.** Let `Ω/k` be Galois, `k ⊆ K ⊆ Ω` of any degree, `P' ∈ Primes Ω` over `v`, and
  `ι` an embedding of `Ω` into an algebraic closure of `k_v` cutting out `P'`. Then `G_{P'}(Ω/K)` is
  the intersection of the `G_{P'}(Ω/E)` over the number fields `k ⊆ E ⊆ K`, hence the Galois group
  of `ι(Ω) · k_v` over the compositum `K_{P'} = ι(K) · k_v`.

**Checks.**

- `K = ℚ`, `P` over `p`: `G_P(ℚ̄/ℚ) ≃ₜ* G_{ℚ_p}`, and its abelianization is `ℤ_p^× × Ẑ` by local
  class field theory.
- `Ω = ℚ^ab`, `K = ℚ`: `G_{P'}(ℚ^ab/ℚ) ≅ Gal(ℚ_p^ab/ℚ_p)`, which is abelian, while `G_{ℚ_p}` is not:
  over a non-solvably-closed `Ω` the decomposition groups are proper quotients of `G_{K_v}`.

*Needs:* §0.3; ArithmeticGaloisRepresentations §2.1 (*Global closure in the local closure*,
*Absolute-value places*, *The local embedding*); Mathlib `IsAlgClosure.equiv`.

### 0.5 Over a solvably closed field the decomposition groups are full

- **Completions are algebraically closed** [Neukirch 1969b, Lemma 5]. Let `Ω` be solvably closed and
  algebraic over `ℚ`, `P ∈ Primes Ω` over `p`, and `ι : Ω → ℚ̄_p` an embedding cutting out `P`. Then
  the compositum `Ω_P = ι(Ω) · ℚ_p` is algebraically closed. Proof: a finite Galois extension
  `M = Ω_P(α)` of `Ω_P` is contained in `Ω_P · M₀` for `M₀` the Galois closure of `ℚ_p(α)`
  (ArithmeticGaloisRepresentations §2.1, *Global closure in the local closure*), so `Gal(M/Ω_P)` is
  a quotient of `Gal(Ω_P · M₀/Ω_P)`, a subgroup of `Gal(M₀/ℚ_p)`, which is solvable (Tau Ceti
  `TauCeti.LocalFieldsRamification.isSolvable_algEquiv`). If `Ω_P` were not algebraically
  closed it would therefore have a cyclic extension `L` of some prime degree `n`. `Ω_P` contains
  `μ_n` (§0.1), so `L = Ω_P(a^{1/n})` with `a ∈ E_w` for a number field `E ⊆ Ω` and `w = P.under E`,
  `E_w = ι(E) · ℚ_p`. The `n`-th powers are open in `E_w^×`, so some `b ∈ E` has `a/b ∈ E_w^{×n}`;
  then `L = Ω_P(b^{1/n})`, and `b^{1/n} ∈ Ω` by §0.1, so `L = Ω_P`.
- **Corollary.** Let `Ω` be moreover Galois over the number field `k`, `k ⊆ K ⊆ Ω` of any degree,
  and `K̄ ⊇ Ω` an algebraic closure. Restriction `G_P(K̄/K) → G_{P.under Ω}(Ω/K)` is an isomorphism
  of topological groups: by §0.4 (*Infinite `K`*) its kernel `G_P(K̄/Ω)` is the Galois group of an
  algebraic closure of `k_v` over `Ω_P`, which is trivial by the first item. For a number field `K`,
  `G_P(Ω/K) ≃ₜ* G_{K_v}` by §0.4. For a solvably closed `K`, `G_P(Ω/K) = 1`, by the first item for
  `K`.

**Checks.**

- `Ω = ℚ^sol`: `G_P(ℚ^sol/ℚ) ≃ₜ* G_{ℚ_p}` although `G(ℚ^sol/ℚ) ≠ G_ℚ`.
- The hypothesis is needed: for `Ω = ℚ^ab` the Check of §0.4 is a proper quotient.

*Needs:* §§0.1, 0.4; ArithmeticGaloisRepresentations §2.1 (*Global closure in the local closure*);
Mathlib `isSplittingField_X_pow_sub_C_of_root_adjoin_eq_top`,
`IsDedekindDomain.HeightOneSpectrum.adicCompletion` (density of `E` in `E_w`); Tau Ceti
`TauCeti.LocalFieldsRamification.isSolvable_algEquiv`.

### 0.6 Field isomorphisms are determined by their action on primes

[Saïdi–Tamagawa 2022, Lemma 1.8, p. 163.] Let `E, F` be algebraic over `ℚ`. A field isomorphism
`τ : E ≃+* F` induces the bijection `Primes F ≃ Primes E`, `w ↦ w.comap τ` (Tau Ceti
`AbsoluteValue.Place.comap`). Two isomorphisms `τ, τ'` that induce the same bijection are equal.
Proof, as in the source: `ρ = τ'⁻¹ ∘ τ ∈ Aut(E)` fixes every prime of `E`. Let `E₀` be its fixed
field; `E/E₀` is Galois, as every orbit of `ρ` is finite, and `ρ` generates a dense subgroup of
`G(E/E₀)`. A finite subextension `E₁/E₀` is cyclic, generated by `ρ|E₁`, and descends to a cyclic
extension `N₁/N₀` of number fields with `N₀ ⊆ E₀`, `N₁ ⊆ E₁`, `E₁ = N₁ · E₀` and
`G(N₁/N₀) ≅ G(E₁/E₀)`. By Chebotarev's theorem some prime of `N₀` splits completely in `N₁`, so
`G(N₁/N₀)` acts simply transitively on the primes above it. These primes are restrictions of
primes of `E`, which `ρ` fixes, so the action is trivial and `N₁ = N₀`. Hence `E₁ = E₀` for every
`E₁`, so `E = E₀` and `ρ = 1`.

**Check.** The hypothesis cannot be weakened to "the same bijection on rational primes": complex
conjugation on `ℚ(i)` fixes every rational prime but exchanges `(2 + i)` and `(2 − i)`.

*Needs:* §0.2; Completed/Chebotarev Layer 10 (`NumberField.Chebotarev.infinite_frobeniusPrimeSet`);
Tau Ceti `AbsoluteValue.Place.comap`, `AbsoluteValue.Place.exists_under_eq`.

## Layer 1: F. K. Schmidt's theorem and the group theory of decomposition groups

From here on `Ω` is solvably closed and Galois over the number field `k`.

### 1.1 F. K. Schmidt's theorem

- **For the solvable closure** [Neukirch 1969b, Lemma 8]. Let `K` be algebraic over `ℚ` and not
  solvably closed, and `K̃` its solvable closure. Then at most one prime of `K` is indecomposable in
  `K̃`. Proof, as in the source: replacing `K` by the fixed field of a Sylow subgroup, assume
  `G(K̃/K)` is a nontrivial pro-`p` group; then `μ_p ⊆ K`, the `p`-th powers of `K^×` are closed in
  the topology of each of the two primes, and the approximation theorem forces `K^× = K^{×p}`,
  contradicting the existence of a cyclic extension of degree `p`.
- **For `Ω`.** An intermediate field `k ⊆ K ⊊ Ω` has at most one prime indecomposable in `Ω`. Proof:
  if `K` is solvably closed, every prime of `K` splits completely in `Ω`, as `G_P(Ω/K) = 1` (§0.5),
  so none is indecomposable; otherwise `K̃ ⊆ Ω` (§0.1) and the first item applies.

**Checks.**

- "Proper" cannot be dropped: every prime of `Ω` is indecomposable in `Ω`.
- `ℚ̄ ∩ ℚ_p` has exactly one prime indecomposable in `ℚ̄`, the one fixed by the embedding.
- In `ℚ(i)`, a field with two primes over `5`, neither prime is indecomposable in `ℚ̄`.

*Needs:* §§0.1, 0.3, 0.5; ProfiniteCohomology §9.6 (`TauCeti.kummerIso`); Completed/
ProfiniteProPGroups Layer 2 (`TauCeti.exists_isProPSylow`); Tau Ceti
`TauCeti.exists_forall_apply_sub_lt` (approximation for finitely many inequivalent absolute values),
`AbsoluteValue.Place.eq_of_isEquiv`.

### 1.2 Distinct primes have independent decomposition groups

- `G_{P₁}(Ω/k) ∩ G_{P₂}(Ω/k) = 1` for `P₁ ≠ P₂` [NSW 12.1.3]. Proof: the fixed field of the
  intersection has two primes indecomposable in `Ω` (§0.3), so it is `Ω` by §1.1.
- `G_P(Ω/k)` is its own normalizer in `G(Ω/k)` [NSW 12.1.4].
- Every decomposition group of a prime of `Ω` is infinite and not procyclic, by §0.5.

**Check.** Without solvable closedness the first statement fails: in the abelian group `G(ℚ^ab/ℚ)`
all primes over `p` have the same nontrivial decomposition group.

*Needs:* §§0.3, 0.5, 1.1.

### 1.3 Centre-freeness

- For `k ⊆ K ⊆ Ω` with `K/k` finite Galois, the map `G(Ω/k) → Aut(G(Ω/K))`, `g ↦ (h ↦ ghg⁻¹)`, is
  injective [NSW 12.1.5]. Proof: an element `g` of the kernel centralizes the open subgroup
  `G_P(Ω/K)` of every `G_P(Ω/k)`; it is infinite (§1.2), so `G_{gP} ∩ G_P ≠ 1` and `gP = P` for
  every `P`; then `g` lies in every decomposition group, and two of them meet trivially.
- In particular `G(Ω/k)` has trivial centre [NSW 12.1.6]. The case `Ω = k̄`, `Z(G_k) = 1`, is also
  AnabelianGeometryAndNonabelianChabauty §3.9, obtained there by another route; here it comes from
  F. K. Schmidt's theorem.

**Check.** For `Ω = ℚ^ab` the centre is everything: solvable closedness is needed.

*Needs:* §1.2.

### 1.4 Subgroups commensurable with a decomposition group

Let `H ≤ G(Ω/k)` be an infinite closed subgroup and `P ∈ Primes Ω` with `(H : H ∩ G_P(Ω/k))` finite.
Then `H ≤ G_P(Ω/k)` [NSW 12.1.10]. Proof as in the source: with `K = Ω^H` and `L` the fixed field of
an open subgroup of `H ∩ G_P` normal in `H`, the extensions of `P.under K` to `L` are conjugate and
all indecomposable in `Ω`; `L ≠ Ω` as `H` is infinite, so by §1.1 there is only one.

**Check.** "Infinite" is needed: for `Ω = ℚ̄`, `k = ℚ` and `H` generated by a complex conjugation,
`H ∩ G_P(Ω/k) = 1` for every finite prime `P`: `G_P(Ω/k) ≅ G_{ℚ_ℓ}`, and by Artin–Schreier an
element of order `2` would fix a real closed field containing `ℚ_ℓ`, in which `−1` is a sum of
squares. So the index is `2`, but `H ≰ G_P(Ω/k)`.

*Needs:* §§0.3, 1.1.

## Layer 2: Galois cohomology of algebraic extensions

`ℓ` is a prime. Every group in this layer is profinite and every coefficient module is `𝔽_ℓ` or
`μ_ℓ`.

### 2.1 Continuity of cohomology

For a profinite group `G`, a closed subgroup `H` and a discrete `G`-module `A`, restriction induces
an isomorphism `colim_{U ⊇ H open} Hⁿ(U, A) ≅ Hⁿ(H, A)` [NSW 1.5.1]. Both halves are in Tau Ceti:
injectivity is ProfiniteCohomology §10.6
(`TauCeti.ContinuousCohomology.exists_openSubgroup_le_res_eq_zero`), and surjectivity is
`TauCeti.ContinuousCohomology.exists_openSubgroup_le_resLE_eq`, which no roadmap states. The target
here is the colimit isomorphism assembled from them, in the form §§2.3 and 2.4 use.

**Check.** For `H = 1` it says `colim_U Hⁿ(U, A) = 0` for `n ≥ 1`: every class dies on a small
enough open subgroup.

*Needs:* ProfiniteCohomology §§10.1, 10.6; Tau Ceti
`TauCeti.ContinuousCohomology.exists_openSubgroup_le_resLE_eq`.

### 2.2 The local `H²` at finite level

Let `κ` be a `p`-adic field. This section is a summary of the inputs from ClassFieldTheory §5.1, in
the finite-level form that Layer 3 uses; each formula below is a specialization of a result there.

- **`H²` (Kummer theory and the invariant).** `H²(G_κ, μ_ℓ) ≅ ℤ/ℓ`. Kummer theory identifies
  `H²(G_κ, μ_ℓ)` with `Br(κ)[ℓ]` (Tau Ceti `TauCeti.h2KummerToUnits_injective`,
  `TauCeti.h2KummerToUnits_range`), and the local invariant `invMap` carries `Br(κ)[ℓ]` onto
  `ℓ⁻¹ℤ/ℤ`; ClassFieldTheory §5.1 records the composite as
  `TauCeti.ClassFieldTheory.h2MuEquivZMod_mixed`.
- **Restriction (the invariant and the degree).** For an open subgroup `U = G_{κ'}`, restriction
  `H²(G_κ, μ_ℓ) → H²(U, μ_ℓ)` is multiplication by `[κ' : κ] = (G_κ : U)` under these
  identifications, because restriction commutes with the Kummer maps and multiplies the invariant
  on Brauer groups by the degree (`TauCeti.ClassFieldTheory.invMap_brRes`).
- **`H¹` (local duality and the Euler characteristic, constant coefficients).**
  `dim H¹(G_κ, 𝔽_ℓ) = 1 + δ + [κ : ℚ_p]·[ℓ = p]`, with `δ = 1` if `μ_ℓ ⊆ κ` and `0` otherwise, and
  `χ_ℓ(G_κ) = −[κ : ℚ_p]·[ℓ = p]`. This is the specialization of the two results of §5.1 to the
  trivial module `𝔽_ℓ`: `H⁰(G_κ, 𝔽_ℓ) = 𝔽_ℓ`; local duality
  (`TauCeti.ClassFieldTheory.dualityMap2_kummerCoeff_bijective`) makes `H²(G_κ, 𝔽_ℓ)` dual to
  `H⁰(G_κ, μ_ℓ) = μ_ℓ(κ)`, of dimension `δ`; and the Euler characteristic formula
  (`TauCeti.ClassFieldTheory.localEulerCharacteristic_eq_localCardNorm`, in the form
  `TauCeti.ClassFieldTheory.eulerCharacteristic_mixed`) gives
  `#H¹ = ℓ · ℓ^δ · p^{[κ : ℚ_p]·[ℓ = p]}`.

**Checks.**

- `χ_p(G_{ℚ_p}) = −1`: for odd `p` it is `1 − 2 + 0`, for `p = 2` it is `1 − 3 + 1`.
- For the unramified `U` of index `ℓ`, restriction `H²(G_κ, μ_ℓ) → H²(U, μ_ℓ)` is zero although both
  sides are `ℤ/ℓ`.

*Needs:* ClassFieldTheory §5.1; Tau Ceti `TauCeti.h2KummerToUnits_injective`,
`TauCeti.h2KummerToUnits_range`, `TauCeti.ClassFieldTheory.h2MuEquivZMod_mixed`,
`TauCeti.ClassFieldTheory.invMap_brRes`,
`TauCeti.ClassFieldTheory.dualityMap2_kummerCoeff_bijective`,
`TauCeti.ClassFieldTheory.localEulerCharacteristic_eq_localCardNorm`,
`TauCeti.ClassFieldTheory.eulerCharacteristic_mixed`.

### 2.3 Closed subgroups of local Galois groups

Let `κ` be a `p`-adic field and `H ≤ G_κ` closed [Neukirch 1977, Lemma 1; Neukirch 1969b, Lemma 1;
NSW 7.1.8].

- **`ℓ^∞` divides the index.** If `ℓ^∞ ∣ (G_κ : H)`, then `H²(H, μ_ℓ) = 0` and `cd_ℓ H ≤ 1`. Proof:
  by §2.1, `H²(H, μ_ℓ)` is the colimit of the groups `ℤ/ℓ` of §2.2 along multiplication by indices,
  which are eventually divisible by `ℓ`. An `ℓ`-Sylow subgroup `S` of `H` fixes `μ_ℓ` and has
  `ℓ^∞ ∣ (G_κ : S)`, so `H²(S, 𝔽_ℓ) = 0`, whence `cd_ℓ S ≤ 1`
  (`TauCeti.IsProP.cohomologicalDimensionAt_le_iff_subsingleton_cohomFp`) and `cd_ℓ H = cd_ℓ S`
  (`TauCeti.IsProPSylow.cohomologicalDimensionAt_eq`).
- **Otherwise.** If `ℓ^∞ ∤ (G_κ : H)`, then `H²(H, μ_ℓ) ≅ ℤ/ℓ`, and `H²(V, μ_ℓ) ≅ ℤ/ℓ` for every
  open `V ≤ H`. The groups `Hⁱ(H, 𝔽_ℓ)` are finite for `ℓ ≠ p`; for `ℓ = p` they are finite
  exactly when `(G_κ : H)` is finite, and then §2.2 computes them.
- **Restriction from overgroups prime to `ℓ`.** If `H ≤ V ≤ G_κ` with `V` closed and `(V : H)` prime
  to `ℓ`, then restriction `Hⁱ(V, 𝔽_ℓ) → Hⁱ(H, 𝔽_ℓ)` is injective. Proof: for `H` open in `V` this
  is `cor ∘ res = (V : H)`; the general case is the colimit of §2.1.

**Checks.**

- `H = G_{ℚ_p^ur}`, the inertia group: `ℓ^∞ ∣ (G_{ℚ_p} : I)` for every `ℓ`, and `H²(I, μ_ℓ) = 0`.
- `H = G_{ℚ_p(μ_{ℓ^∞})}` for `ℓ ≠ p`: `ℓ^∞` divides the index, so `cd_ℓ H ≤ 1`, whereas
  `cd_ℓ G_{ℚ_p} = 2`.

*Needs:* §§2.1, 2.2; ProfiniteCohomology Layer 11; Completed/ProfiniteProPGroups Layers 1, 2 and 6;
Tau Ceti `Subgroup.profiniteIndex`, `TauCeti.exists_isProPSylow`,
`TauCeti.IsProP.cohomologicalDimensionAt_le_iff_subsingleton_cohomFp`,
`TauCeti.IsProPSylow.cohomologicalDimensionAt_eq`.

### 2.4 The Hasse principle for `H²(−, μ_ℓ)` over algebraic extensions of `ℚ`

Let `L/ℚ` be algebraic, possibly infinite, with a separable closure `L̄`, and assume `ℓ` odd or `L`
totally imaginary [Neukirch 1977, Lemma 2; Neukirch 1969b, Lemmas 2–3; NSW 9.1.10 in the limit].

- **Injectivity.** `H²(G_L, μ_ℓ) → ∏_{P ∈ Primes L̄} H²(G_P(L̄/L), μ_ℓ)` is injective. A product
  over the primes of `L` suffices, one `P` over each.
- **Surjectivity onto finitely many primes.** For every finite set `S` of primes of `L`, the map to
  `∏_{𝔭 ∈ S} H²(G_{P_𝔭}(L̄/L), μ_ℓ)` is surjective, `P_𝔭` over `𝔭`.
- Proof: `H²(G_L, μ_ℓ) = Br(L)[ℓ]` by Hilbert 90 and Kummer theory (Tau Ceti
  `TauCeti.h2KummerToUnits_injective`, `TauCeti.h2KummerToUnits_range`). For a number field use the
  global Brauer sequence (ClassFieldTheory §10.1:
  `TauCeti.ClassFieldTheory.brLocalization_injective`,
  `TauCeti.ClassFieldTheory.range_brLocalization`,
  `TauCeti.ClassFieldTheory.sumLocalInv_surjective`); the real places carry `Br(ℝ) = ℤ/2`, which is
  invisible to odd `ℓ` and absent when `L` is totally imaginary. For surjectivity, add one prime
  outside `S` to make the invariants sum to `0`, and note that a class whose localizations are
  `ℓ`-torsion is `ℓ`-torsion by injectivity. Then pass to the colimit over the number fields `E ⊆ L`
  with §2.1.

**Check.** The hypothesis is needed: over `ℚ(√2)` the quaternion algebra `(−1, −1)` is ramified
exactly at the two real places, so its class in `H²(G_L, μ₂)` is nonzero and vanishes at every
prime.

*Needs:* §§0.4, 2.1; ClassFieldTheory §10.1; ProfiniteCohomology §§9.5, 9.6; Tau Ceti
`TauCeti.h2KummerToUnits_injective`, `TauCeti.h2KummerToUnits_range`,
`TauCeti.ClassFieldTheory.brLocalization_injective`,
`TauCeti.ClassFieldTheory.range_brLocalization`, `TauCeti.ClassFieldTheory.sumLocalInv_surjective`.

### 2.5 The relative form over a solvably closed field

Let `Ω` be solvably closed, `k ⊆ K ⊆ Ω` with `K` algebraic over `ℚ`, and `ℓ` any prime.

- `H¹(G_Ω, μ_ℓ) = 0`, since `Ω` has no cyclic extension of degree `ℓ`; and `H²(G_Ω, μ_ℓ) = 0`, by
  §2.4 for `Ω`, which is totally imaginary, and §0.5, by which every local term vanishes.
- Hence inflation `H²(G(Ω/K), μ_ℓ) → H²(G_K, μ_ℓ)` is an isomorphism (ArithmeticGaloisDuality
  §R02.2.2 with `n = 3`), and for each `P` inflation `H²(G_P(Ω/K), μ_ℓ) → H²(G_{P̄}(K̄/K), μ_ℓ)` is
  an isomorphism by §0.5.
- Therefore, for `ℓ` odd or `K` totally imaginary, §2.4 holds for `G(Ω/K)` and its decomposition
  groups: `H²(G(Ω/K), μ_ℓ) → ∏_P H²(G_P(Ω/K), μ_ℓ)` is injective, and surjective onto every finite
  set of primes of `K`.

**Check.** For `Ω = ℚ^ab`, which is not solvably closed, `H¹(G_Ω, μ_ℓ) ≠ 0`.

*Needs:* §§0.1, 0.5, 2.4; ArithmeticGaloisDuality §R02.2.2; ProfiniteCohomology Layer 5 (inflation).

## Layer 3: recognition of decomposition groups

`Ω` is solvably closed and Galois over the number field `k`.

### 3.1 Pro-`p` subgroups away from `p`

Let `κ` be an `ℓ'`-adic field and `p ≠ ℓ'`. Every closed pro-`p` subgroup `S ≤ G_κ` has
`dim H¹(S, 𝔽_p) ≤ 2`. Proof: wild inertia is pro-`ℓ'` (`TauCeti.isProP_wildInertiaSubgroup`), so `S`
meets it trivially and embeds in the tame quotient, which is Iwasawa's group `Ẑ^{(ℓ')}(1) ⋊ Ẑ`
(`TauCeti.tameQuotientEquiv`). A pro-`p` subgroup of it is an extension of a procyclic group by a
procyclic group, and the five-term sequence bounds `dim H¹` by `1 + 1`.

**Check.** For `p = ℓ'` it fails: for a `p`-Sylow subgroup `S` of `G_κ`, `κ = ℚ_p(μ_p)`, restriction
`H¹(G_κ, 𝔽_p) → H¹(S, 𝔽_p)` is injective (§2.3), so `dim H¹(S, 𝔽_p) ≥ p + 1 ≥ 3` (§2.2).

*Needs:* Completed/LocalFieldsRamification (the tame frame); Completed/ProfiniteProPGroups Layer 3;
ProfiniteCohomology Layer 5; Tau Ceti `TauCeti.isProP_wildInertiaSubgroup`,
`TauCeti.tameQuotientEquiv`.

### 3.2 Neukirch's theorem

[NSW 12.1.9; Neukirch 1969, Thm. 1; Neukirch 1977, Lemma 3.] Let `H ≤ G(Ω/k)` be a closed
subgroup with `H ≃ₜ* G_κ` for a `p`-adic field `κ`, and `K = Ω^H`. Then there is a unique
`P ∈ Primes Ω` with `H ≤ G_P(Ω/k)`. Moreover `P` lies over `p`, `(G_P(Ω/k) : H)` is finite,
`H = G_P(Ω/K)`, and `[κ : ℚ_p] = n_P(K) ≥ n_P(k)`.

Proof, as in NSW with the inputs of this roadmap:

1. Uniqueness: §1.2, since `H ≠ 1`.
2. Existence. By §1.4 it suffices to treat an open subgroup of `H`, so fix an odd prime `ℓ ≠ p` and
   assume `μ_ℓ ⊆ K` and `μ_ℓ ⊆ κ`. Then `H²(U, μ_ℓ) ≅ ℤ/ℓ` for every open `U ≤ H` (§2.2). By §2.5
   some prime `𝔭` of `K` has `H²(G_P(Ω/K), μ_ℓ) ≠ 0`, `P` over `𝔭`. If `𝔭` split in a finite `L/K`
   inside `Ω`, §2.5 would give a surjection from `H²(G(Ω/L), μ_ℓ) ≅ ℤ/ℓ` onto at least two nonzero
   local factors, which are nonzero by §2.3. So `𝔭` is indecomposable in `Ω`, and
   `H = G(Ω/K) = G_P(Ω/K) ≤ G_P(Ω/k)`.
3. `P` lies over `p`. Otherwise `G_P(Ω/k) ≅ G_{k_v}` (§0.5) has residue characteristic `ℓ' ≠ p`. `H`
   has an open subgroup `U ≃ₜ* G_{κ'}` with `μ_p ⊆ κ'`, so `dim H¹(U, 𝔽_p) ≥ 3` (§2.2). The
   restriction to a `p`-Sylow subgroup of `U` is injective (§2.3), contradicting §3.1.
4. Finite index. `cd_p H = 2` (ClassFieldTheory §6.1,
   `TauCeti.ClassFieldTheory.cohomologicalDimensionAt_absoluteGaloisGroup_eq_two`), so
   `p^∞ ∤ (G_P : H)` by §2.3. Choose `V ⊇ H` open in `G_P` with `(V : H)` prime to `p`. For open
   `H ≤ W ≤ V`, `W` is the absolute Galois group of an extension of `k_v` of degree `(G_P : W)`,
   hence of degree `(G_P : W) · n_P(k)` over `ℚ_p` (§0.5), so
   `dim H¹(W, 𝔽_p) ≥ 1 + (G_P : W) · n_P(k)` (§2.2). Restriction
   `H¹(W, 𝔽_p) → H¹(H, 𝔽_p)` is injective (§2.3), and `dim H¹(H, 𝔽_p)` is finite (§2.2,
   `H ≃ₜ* G_κ`), so `(G_P : W)` is bounded and `(V : H)` is finite.
5. Degrees. The isomorphism `G_P(Ω/k) ≃ₜ* G_{k_v}` of §0.5 carries `H` to an open subgroup of index
   `m = (G_P(Ω/k) : H)`, the absolute Galois group of an extension of `k_v` of degree `m`.
   LocalAnabelianGeometry §2.1 (`eq_of_continuousMulEquiv_abelianization`), applied to `H ≃ₜ* G_κ`,
   gives `[κ : ℚ_p] = m · n_P(k)`, which is `n_P(K)` by §0.3.

**Checks.**

- `G_{ℚ_5} ≇ G_{ℚ_7}` as topological groups: their decomposition groups in `G_ℚ` lie over different
  primes. (This also follows from LocalAnabelianGeometry §2.1.)
- `H = G_P(Ω/K)` for `K = Ω ∩ ℚ_p(√p)` (`p` odd, `P` fixed by the embedding) is isomorphic to an
  index-two subgroup of `G_{ℚ_p}` and has index two in `G_P(Ω/ℚ)`: local degree `2`.

*Needs:* §§0.3, 0.5, 1.2, 1.4, 2.2, 2.3, 2.5, 3.1; ClassFieldTheory §6.1; LocalAnabelianGeometry
§2.1; Tau Ceti `TauCeti.ClassFieldTheory.cohomologicalDimensionAt_absoluteGaloisGroup_eq_two`.

*Remark, not a target.* Characteristic `0` is needed for the finite index. Wintenberger's field of
norms (FieldOfNorms) gives `G_{κ_∞} ≅ G_{κ'}` with `κ'` of characteristic `p` for a ramified
`ℤ_p`-extension `κ_∞` of a `p`-adic field [NSW XII §1, p. 788]: a closed subgroup of infinite index
in a decomposition group, isomorphic to the absolute Galois group of a local field.

### 3.3 Decomposition groups are the maximal local subgroups

[NSW 12.1.11.] A closed subgroup of `G(Ω/k)` is the decomposition group of a prime of `Ω` if and
only if it is maximal among the closed subgroups isomorphic to `G_κ` for some prime `p` and some
`p`-adic field `κ`. Hence every isomorphism `σ : G(Ω₁/k₁) ≃ₜ* G(Ω₂/k₂)` carries decomposition groups
onto decomposition groups.

**Check.** Maximality cannot be dropped: a proper open subgroup of `G_P(Ω/k)` is again isomorphic to
the absolute Galois group of a `p`-adic field.

*Needs:* §§0.5, 3.2.

### 3.4 Fields whose Galois group is local

[Neukirch 1969, Thm. 1 (i)⇔(ii); Neukirch 1977, Lemma 3.] For `k ⊆ K ⊆ Ω`, `G(Ω/K)` is isomorphic to
an open subgroup of `G_{ℚ_p}` if and only if `K` has a prime `𝔭` over `p` that is indecomposable in
`Ω` and at which `K` has finite local degree. Then `𝔭` is unique, and the index of the open subgroup
is `n_𝔭(K)`. In particular `G(Ω/K) ≃ₜ* G_{ℚ_p}` if and only if `K` is the decomposition field of a
prime of `Ω` over `p` in `Ω/ℚ`, when `Ω/ℚ` is Galois.

**Check.** `K = ℚ̄ ∩ ℚ_p`: `G_K ≃ₜ* G_{ℚ_p}`.

*Needs:* §§0.3, 0.5, 1.1, 3.2; LocalAnabelianGeometry §2.1.

## Layer 4: the local correspondence

### 4.1 The bijection of primes

[NSW 12.2.4.] For `σ : G(Ω₁/k₁) ≃ₜ* G(Ω₂/k₂)`, with `Ω_i` solvably closed and Galois over the number
field `k_i`, there is a unique bijection `σ_* : Primes Ω₁ → Primes Ω₂` with
`σ(G_P(Ω₁/k₁)) = G_{σ_*P}(Ω₂/k₂)`. It satisfies `σ_*(gP) = σ(g)·σ_*P`. For intermediate fields `K_i`
with `σ(G(Ω₁/K₁)) = G(Ω₂/K₂)` it descends to a bijection `Primes K₁ → Primes K₂`, and
`σ(G_P(Ω₁/K₁)) = G_{σ_*P}(Ω₂/K₂)`.

**Checks.**

- `σ` the conjugation by `g ∈ G(Ω/ℚ)` on `G(Ω/k)` for `k ⊆ Ω` Galois over `ℚ`: `σ_*P = gP`.
- `k₁ = k₂ = ℚ(i)` and `σ` the conjugation by a complex conjugation in `G_ℚ`: `σ_*` exchanges the
  primes of `ℚ̄` over `(2 + i)` with those over `(2 − i)`.

*Needs:* §§1.2, 3.3.

### 4.2 Invariants of a full local Galois group

Let `α : G_κ ≃ₜ* G_{κ'}` for a `p`-adic field `κ` and a `p'`-adic field `κ'`. Then `p = p'`, and `α`
preserves `[κ : ℚ_p]`, `e_κ`, `f_κ`, `q_κ`, `#μ_{p^∞}(κ)`, inertia, wild inertia, the `ℓ`-adic
cyclotomic characters for every prime `ℓ`, and the set of Frobenius lifts.

- Everything but the Frobenius lifts is LocalAnabelianGeometry §§2.1–2.3
  (`eq_of_continuousMulEquiv_abelianization`, `localCyclotomicCharacter_comp_continuousMulEquiv`,
  `map_inertiaSubgroup`, `map_wildInertiaSubgroup`).
- **Frobenius lifts.** By LocalAnabelianGeometry §2.2
  (`isArithFrobeniusLift_iff_forall_localCyclotomicCharacter`), `g ∈ G_κ` is a Frobenius lift if
  and only if its `ℓ`-adic cyclotomic character (`TauCeti.localCyclotomicCharacter`) is `q_κ` for
  every prime `ℓ ≠ p`. Since `α` preserves `p`, `q_κ` and every `χ_ℓ` (LocalAnabelianGeometry
  §§2.1–2.2), it preserves Frobenius lifts, and their images in every quotient of `G_κ / I_κ`.
- Applied to `G_{κ_v} ≃ₜ* G_P(Ω₁/K₁) ≃ₜ* G_{σ_*P}(Ω₂/K₂) ≃ₜ* G_{κ'_{v'}}` for number fields `K_i`
  (§§0.5, 4.1): `σ_*` preserves the residue characteristic, the local degree, `e`, `f`, inertia and
  Frobenius lifts. The identification of local and global Frobenius lifts is
  ArithmeticGaloisRepresentations §2.1 (*The local embedding*).

**Checks.**

- `κ = ℚ_p`: the Frobenius lifts are the elements with `χ_ℓ = p` for every `ℓ ≠ p`; complex
  conjugation's local analogue does not occur, as `G_κ` has no element of order `2` (`cd_2 = 2`).
- An inner automorphism of `G_κ` preserves Frobenius lifts trivially; the content is for outer
  automorphisms, which exist for `p` odd and every quadratic `κ/ℚ_p` [Hoshi–Nishio 2022, Lemma 2.4,
  p. 8]. For `κ = ℚ_p` this Check makes no claim: [Ishii 2026] points out that the construction of
  an outer automorphism of `G_{ℚ_p}` in NSW VII §5, pp. 422–423, does not work. That construction
  starts from an automorphism of the free pro-`p` operator group `W` of NSW (7.5.14), which maps
  onto the wild inertia subgroup `V` of `G_{ℚ_p}`, and this automorphism does not preserve the
  kernel of `W/W³ → V/V³`, where `W^i` and `V^i` are the lower `p`-central series [Ishii 2026,
  Thm. 1.3]; the official errata record this [NSW errata].

*Needs:* §§0.5, 4.1; LocalAnabelianGeometry §§2.1–2.3; ArithmeticGaloisRepresentations §2.1 (*The
local embedding*); Completed/LocalGaloisGroups Layer 0 (`TauCeti.localCyclotomicCharacter`);
Completed/LocalFieldsRamification (`TauCeti.IsArithFrobeniusLift`).

*Remark, not a target.* The correspondence gives invariants, never an isomorphism of completions:
there are non-isomorphic `p`-adic fields with isomorphic absolute Galois groups [Jarden–Ritter
1979], as LocalAnabelianGeometry records.

### 4.3 Corresponding finite subextensions are arithmetically equivalent

[Neukirch 1969, Satz 11.] In the setting of §4.1 let `K_i` be number fields with `k_i ⊆ K_i ⊆ Ω_i`
and `σ(G(Ω₁/K₁)) = G(Ω₂/K₂)`. Then for every rational prime `p`, `σ_*` is a bijection from the
primes of `K₁` over `p` to the primes of `K₂` over `p` preserving `e` and `f` (§4.2). Hence the
ideal-counting functions of `K₁` and `K₂` agree, since by unique factorisation the number of ideals
of norm `pᵃ` depends only on the residue degrees of the primes over `p`, and `ζ_{K₁} = ζ_{K₂}`
(Mathlib `NumberField.dedekindZeta`, the L-series of that function). In particular `K₁` and `K₂`
have the same completely split primes and, by Bauer's theorem (FiniteGroupInvariants §7.4), the same
Galois closure in any algebraic closure of `ℚ` containing both.

**Check.** `[K₁ : ℚ] = [K₂ : ℚ]`: for `p` unramified in both, `Σ e f` over the primes above `p` is
the degree.

*Needs:* §§4.1, 4.2; FiniteGroupInvariants §7.4; Mathlib `NumberField.dedekindZeta`,
`Ideal.sum_ramification_inertia_eq_finrank`.

## Scope and ownership

This roadmap owns:

- solvably closed fields and the solvable closure (Layer 0);
- local degrees of primes of algebraic extensions of `ℚ` of any degree, decomposition fields, the
  finite levels of decomposition groups in an infinite Galois group, the decomposition groups of an
  intermediate Galois extension `K ⊆ Ω ⊆ K̄`, and their fullness over solvably closed fields (Layer
  0);
- the determination of field isomorphisms by their action on primes (§0.6);
- F. K. Schmidt's theorem and its consequences for decomposition groups, including the trivial
  centre of `G(Ω/k)` for solvably closed `Ω` (Layer 1);
- the cohomology with `μ_ℓ` coefficients of closed subgroups of local Galois groups, and the Hasse
  principle for `H²(−, μ_ℓ)` over algebraic extensions of `ℚ` and over solvably closed fields (Layer
  2);
- Neukirch's recognition of decomposition groups and the local correspondence (Layers 3–4).

It does not own:

- **Places and decomposition groups as such.** Places of fields of characteristic `0`, their
  restriction, extension and transitivity, decomposition groups as stabilizers, and the local
  embedding `G_{F_v} → G_F`: ArithmeticGaloisRepresentations §2.1.
- **The global theorem.** The Neukirch–Uchida theorem, Uchida's lemma and the normal-field step are
  out of scope; this roadmap supplies their local input.
- **Local class field theory and the Brauer groups of local and global fields**: ClassFieldTheory.
- **The invariants of a `p`-adic field read off from `G_κ`**: LocalAnabelianGeometry. Its filtered
  theorems (Mochizuki, Hyeon) are not used.
- **Centre-freeness for sub-`p`-adic fields** and the anabelian geometry of curves:
  AnabelianGeometryAndNonabelianChabauty. Its §3.9 proves the sub-`p`-adic case, number fields
  included, by another route, through the local case and punctured elliptic curves; §1.3 here
  proves the number-field case from F. K. Schmidt's theorem, with no curves.
- **Real places.** Artin's theorem that finite subgroups of `G_k` are decomposition groups of real
  places [NSW 12.1.7] is not stated; real places enter only through §2.4.
- **Function fields.** Uchida's theorem for global function fields [Uchida 1977] and the
  decomposition groups of global function fields are not here: Layer 2 uses the class field theory
  of number fields.
- **The cohomological characterisation of `p`-adic Galois groups** [Neukirch 1969, Thm. 1 (iii),
  Satz 8], which needs Neukirch's henselianity criterion for fields with solvable absolute Galois
  group, is not here.
- **The field of norms**: FieldOfNorms.

## Exact supplier contracts

### From ArithmeticGaloisRepresentations

[ArithmeticGaloisRepresentations](../ArithmeticGaloisRepresentations/README.md) §2.1:

- *Absolute-value places*, implemented in Tau Ceti for what Layer 0 uses: `AbsoluteValue.Place`,
  `AbsoluteValue.Place.under`, `AbsoluteValue.Place.comap`, `AbsoluteValue.Place.instMulAction`,
  `AbsoluteValue.Place.eq_of_isEquiv`, `AbsoluteValue.Place.exists_prime_apply_natCast_lt_one`,
  `AbsoluteValue.Place.finitePlaceEquivValuationSubring`, `AbsoluteValue.Place.finitePlaceEquiv`,
  `AbsoluteValue.Place.exists_under_eq`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`. The
  comparison `MulAction.stabilizer (L ≃ₐ[K] L) w = A_w.decompositionSubgroup K`, the closedness of
  decomposition groups, and the two-hypothesis form of Frobenius lifts are README targets there.
- *Global closure in the local closure* and *The local embedding* (`GaloisRep.localEmbeddingMap`, a
  closed embedding `G_{F_v} → G_F` onto the decomposition group, carrying Frobenius lifts to
  Frobenius lifts): README targets, used in §§0.4, 0.5 and 4.2.

### From ClassFieldTheory

[ClassFieldTheory](../ClassFieldTheory/README.md), implemented in Tau Ceti:

- §5.1, the Brauer invariant, local duality and the Euler characteristic: `Br F`,
  `TauCeti.ClassFieldTheory.invMap`, `TauCeti.ClassFieldTheory.invMap_brRes`
  (`inv_L(res x) = [L : K] · inv_K(x)`), `TauCeti.ClassFieldTheory.h2MuEquivZMod_mixed`,
  `TauCeti.ClassFieldTheory.dualityMap2_kummerCoeff_bijective`,
  `TauCeti.ClassFieldTheory.localEulerCharacteristic_eq_localCardNorm`,
  `TauCeti.ClassFieldTheory.eulerCharacteristic_mixed`.
- §6.1, the cohomological dimension:
  `TauCeti.ClassFieldTheory.cohomologicalDimensionAt_absoluteGaloisGroup_eq_two`.
- §10.1, for number fields with their infinite places:
  `TauCeti.ClassFieldTheory.brLocalization_injective`,
  `TauCeti.ClassFieldTheory.range_brLocalization`,
  `TauCeti.ClassFieldTheory.sumLocalInv_surjective`.

### From ProfiniteCohomology

[ProfiniteCohomology](../ProfiniteCohomology/README.md), implemented in Tau Ceti: Layer 5
(inflation, restriction and the five-term sequence), §9.5 (Hilbert 90), §9.6 (`TauCeti.kummerIso`),
§10.1 (cohomology as a colimit over finite quotients), §10.6
(`TauCeti.ContinuousCohomology.exists_openSubgroup_le_res_eq_zero`) and Layer 11
(`cohomologicalDimensionAt`, `TauCeti.IsProP.cohomologicalDimensionAt_le_iff_subsingleton_cohomFp`).
Tau Ceti also has `TauCeti.ContinuousCohomology.exists_openSubgroup_le_resLE_eq`, the surjective
half of §2.1, which no roadmap states, and `TauCeti.h2KummerToUnits_injective`,
`TauCeti.h2KummerToUnits_range` (`H²(G_F, μ_n) ≅ Br(F)[n]` for any field `F` with `n` invertible).

### From ArithmeticGaloisDuality

[ArithmeticGaloisDuality](../ArithmeticGaloisDuality/README.md) §R02.2.2: if `Hⁱ(H, A) = 0` for
`0 < i < n`, inflation `Hᵐ(G/H, A^H) → Hᵐ(G, A)` is an isomorphism for `m < n`. A README target,
used in §2.5 with `n = 3`.

### From LocalAnabelianGeometry

[LocalAnabelianGeometry](../LocalAnabelianGeometry/README.md) §§2.1–2.3, the unfiltered comparisons,
README targets: `eq_of_continuousMulEquiv_abelianization` (a continuous isomorphism of absolute
Galois groups of `p`-adic fields preserves `p`, the degree, `q`, `e` and `#μ_{p^∞}`),
`localCyclotomicCharacter_comp_continuousMulEquiv`,
`isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` (`g` is a Frobenius lift if and only if
`χ_ℓ(g) = q` for every prime `ℓ ≠ p`), `map_inertiaSubgroup`, `map_wildInertiaSubgroup`. The
filtered theorems are not used.

### From FiniteGroupInvariants

[FiniteGroupInvariants](../FiniteGroupInvariants/README.md) §7.4: Bauer's theorem
`normalClosure_eq_of_dedekindZeta_eq`. A README target, used only for the consequence in §4.3.

### From completed roadmaps

- [Chebotarev](../../Completed/Chebotarev/README.md) Layer 10:
  `NumberField.Chebotarev.infinite_frobeniusPrimeSet`.
- [LocalFieldsRamification](../../Completed/LocalFieldsRamification/README.md), the tame frame:
  `TauCeti.inertiaSubgroup`, `TauCeti.wildInertiaSubgroup`, `TauCeti.isProP_wildInertiaSubgroup`,
  `TauCeti.IsArithFrobeniusLift`, `TauCeti.tameQuotientEquiv`; and
  `TauCeti.LocalFieldsRamification.isSolvable_algEquiv`.
- [LocalGaloisGroups](../../Completed/LocalGaloisGroups/README.md) Layer 0:
  `TauCeti.localCyclotomicCharacter`.
- [ProfiniteProPGroups](../../Completed/ProfiniteProPGroups/README.md) Layers 1, 2, 3 and 6:
  `TauCeti.Supernatural`, `Subgroup.profiniteIndex`,
  `Subgroup.profiniteIndex_subgroupOf_mul_profiniteIndex`, `TauCeti.exists_isProPSylow`,
  `TauCeti.IsProPSylow.cohomologicalDimensionAt_eq`.

## Provenance

This section is secondary: nothing above follows from it.

A. Topaz's `adamtopaz/NeukirchUchida` (Apache-2.0) is a complete Lean 4 proof of the Neukirch–Uchida
theorem for `Ω = ℚ̄`, written against Lean and Mathlib `v4.36.0` as a solution of the lean-eval
problem `neukirch_uchida`. Its local part (`Submission/NU/LocalTheory/`, `Submission/NU/AEJ/`,
`NeukirchUchida/LocalInvariants.lean`) proves what Layers 3 and 4 prove here, by another route:
decomposition groups are detected by mod-`ℓ` cup products, the Arason–Elman–Jacob theorem on rigid
elements and compactness, with no Brauer groups or local duality, and the local invariants are read
through the global isomorphism. This roadmap follows Neukirch's cohomological route [NSW XII §1]
instead, because ClassFieldTheory already supplies the Brauer groups it needs and the recognition
theorem then holds for any solvably closed `Ω`. The overlap is in §1.2 (distinctness through F. K.
Schmidt's theorem), §§2.2 and 3.2 (the local degree from `dim H¹(−, 𝔽_p)`), §4.2 (Frobenius lifts
through cyclotomic characters, here LocalAnabelianGeometry §2.2) and §0.3 (passage from finite
levels to the limit).

Its author has agreed to its use here (**Coordinate first**), and the licence permits adaptation
with attribution.

## References

- [NSW] J. Neukirch, A. Schmidt, K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Grundlehren
  323, Springer (2008), Ch. XII §§1–2 (pp. 785–797), (1.5.1), (7.1.8), (9.1.10), (9.2.1).
- [Neukirch 1969] J. Neukirch, *Kennzeichnung der p-adischen und der endlichen algebraischen
  Zahlkörper*, Invent. Math. 6 (1969) 296–314.
- [Neukirch 1969b] J. Neukirch, *Kennzeichnung der endlich-algebraischen Zahlkörper durch die
  Galoisgruppe der maximal auflösbaren Erweiterungen*, J. reine angew. Math. 238 (1969) 135–147.
- [Neukirch 1977] J. Neukirch, *Über die absoluten Galoisgruppen algebraischer Zahlkörper*,
  Astérisque 41–42 (1977) 67–79.
- [Uchida 1977] K. Uchida, *Isomorphisms of Galois groups of algebraic function fields*, Ann. of
  Math. 106 (1977) 589–598.
- [Saïdi–Tamagawa 2022] M. Saïdi, A. Tamagawa, *The m-step solvable anabelian geometry of number
  fields*, J. reine angew. Math. 789 (2022) 153–186.
- [Hoshi–Nishio 2022] Y. Hoshi, Y. Nishio, *On the outer automorphism groups of the absolute Galois
  groups of mixed-characteristic local fields*, Res. Number Theory 8 (2022), Paper 56.
- [NSW errata] J. Neukirch, A. Schmidt, K. Wingberg, *Errata for Cohomology of Number Fields*
  (maintained by A. Schmidt), https://www.mathi.uni-heidelberg.de/~schmidt/papers/errata-nsw2e.pdf,
  entry "p. 422–423 (noticed by S. Ishii)".
- [Ishii 2026] S. Ishii, *Note on the last portion of Chapter 7 of Neukirch–Schmidt–Wingberg*
  (2026), https://sishii1214.github.io/notes/NSW7-5.pdf.
- [Jarden–Ritter 1979] M. Jarden, J. Ritter, *On the characterization of local fields by their
  absolute Galois groups*, J. Number Theory 11 (1979) 1–13.
