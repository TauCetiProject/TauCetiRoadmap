# Roadmap: stable sets of primes in number fields

**Summary.** Many theorems about the Galois group `G_{K,S}` of the maximal extension `K_S` of a
number field `K` unramified outside a set `S` of primes need `S` to be large. Poitou–Tate duality
needs `S` to contain the primes above `p`; the classical Hasse principles, the Grunwald–Wang
theorem, the realization of local extensions and Riemann's existence theorem of Neukirch–Schmidt–
Wingberg need `S` to have Dirichlet density one, or at least more than `1/p`. Ivanov's stable sets
[Ivanov 2016] replace these density conditions with a condition that survives finite extensions
inside `K_S`, and they can have density as small as one likes and contain no `S_p` at all. This
roadmap builds stable sets and proves Ivanov's arithmetic theorems for them.

A finite subextension `L₀` of an algebraic extension `𝓛/K` is `λ`-stabilizing for `S`, for a real
`λ > 1`, if some `S₀ ⊆ S` and `a > 0` satisfy `a ≤ δ_L(S₀) < λa` for every finite `L` between `L₀`
and `𝓛`, where `δ_L` is the Dirichlet density of the primes of `L` above `S₀`. It is persisting if
the density `δ_L(S₀)` is positive and constant in that range. Then `S` is `λ`-stable, stable or
persistent for `𝓛/K` if it has a `λ`-stabilizing field, a `λ`-stabilizing field for some `λ`, or a
persisting field. It is sharply `p`-stable if it is `p`-stable for `𝓛/K` when `μ_p ⊆ 𝓛`, and stable
for `𝓛(μ_p)/K` otherwise. Every set of density one is persistent; so is every set that contains
the primes completely split in a finite Galois extension, whatever its density.

The headline theorems are these. For sets of primes `S ⊇ R` with `R` finite, `K_S^R` is the
maximal extension of `K` unramified outside `S` in which the primes of `R` split completely.

- **Hasse principle** [Ivanov 2016, Thm. 4.1]: if `𝓛/K` is Galois, `A` is a finite `Gal(𝓛/K)`-module
  and `T` is `p`-stable for `𝓛/K` for the smallest prime `p` dividing `#A`, then over a
  `p`-stabilizing field `L` every class of `H¹(𝓛/L, A)` that vanishes at all primes of `T` comes
  from the subgroup `H¹_*` of the trivializing extension `L(A)/L` cut out by its cyclic subgroups.
- **Grunwald–Wang** [Ivanov 2016, Thm. 5.3]: for `T ⊆ S`, if `S ∖ T` is `p`-stable for `K_{S∪S_p}/K` with a
  stabilizing field inside `K_S`, then outside the special case `H¹(K_S/L, ℤ/pʳ)` maps onto the
  product of the local groups at finitely many primes of `S`.
- **Realization of local extensions** [Ivanov 2016, Thm. 5.1(A)]: if `S` is sharply `p`-stable for
  `K_S^R/K`, the completion of `K_S^R` at a prime of `S ∖ R` contains the maximal pro-`p` extension
  of `K_𝔭`, and at a prime outside `S` it contains the maximal unramified pro-`p` extension. When
  `S` contains the primes completely split in a finite Galois extension, the decomposition groups
  of `G_{K,S}^R` at the primes of `S ∖ R` are therefore the full local Galois groups.
- **Riemann's existence theorem** [Ivanov 2016, Thm. 5.1(B)]: for `T ⊇ S`, if `S` is sharply
  `p`-stable for `K_S^R/K`, the Galois group of the maximal pro-`p` extension of `K_S^R` inside
  `K_T` is the free pro-`p` product of the local groups at the
  primes above `R` and the inertia groups at the primes above `T ∖ S`.
- **Cohomological dimension** [Ivanov 2016, Thm. 5.1(C)]: if `S` is sharply `p`-stable for
  `K_S^R/K` and `p` is odd or `K` is totally imaginary, then `cd_p G_{K,S}^R = scd_p G_{K,S}^R = 2`.

The roadmap builds on the Chebotarev density theorem implemented in Tau Ceti, which supplies the
densities of Frobenius sets that every example rests on; on ArithmeticGaloisDuality, which
supplies `G_{K,S}`, its Shafarevich–Tate groups, Poitou–Tate duality and the localization defect
for possibly infinite `S`, spaces of primes and Neumann's theorem; on ProfiniteCohomology, which
supplies free products of profinite groups over a profinite space and their cohomology;
on ArithmeticGaloisRepresentations, which supplies decomposition and inertia groups of `G_K` at
primes of `K̄`; and on ClassFieldTheory, for local Brauer groups, ray class fields and the
principal ideal theorem. It feeds the anabelian geometry of `G_{K,S}` for stable `S` [Ivanov
2017; Shimizu 2022], which needs the realization and Riemann existence theorems to recognize
decomposition groups inside `G_{K,S}`.

Layer 0 computes the densities of pull-backs of sets of primes to finite extensions, in
particular of Chebotarev sets. Layer 1 defines stable, persistent and sharply stable sets and
proves their basic properties and examples. Layer 2 proves the Hasse principles for `Ш¹` and `Ш²`
and the uniform bounds on `Ш¹` along towers. Layer 3 proves the Grunwald–Wang theorems, both for a
single field and in the limit along a tower, and the realization of local extensions. Layer 4
proves Riemann's existence theorem, the cohomological dimension and the Hasse principle for `Ш²`
with constant coefficients outside `S_p`.

## Conventions

- **Fields.** `K` is a number field, `[Field K] [NumberField K]`, inside a fixed algebraically
  closed field `Ω` with `[Algebra K Ω]`, for instance `AlgebraicClosure K`. An algebraic extension
  `𝓛/K` is an `IntermediateField K Ω`. Finite subextensions `L` of `𝓛/K` are intermediate fields
  with `L ≤ 𝓛` and `[FiniteDimensional K L]`; such an `L` is a number field through
  `NumberField.of_module_finite`, a theorem and not an instance, installed with `letI` where a
  statement needs it. "For all finite `L` between `L₀` and `𝓛`" quantifies over these.
- **`S` always contains the archimedean places.** Every set of places in this roadmap contains
  `S_∞`. Ivanov's statements for sets that omit archimedean places, and the `K(π,1)` results of
  [Ivanov 2016, §6], are outside this roadmap.
- **Sets of primes are sets of finite primes.** A set of primes of `K` is a
  `Set (IsDedekindDomain.HeightOneSpectrum (𝓞 K))`. Archimedean places are always allowed to
  ramify: `K_S` is ArithmeticGaloisDuality's `RestrictedRamification.maxUnramifiedOutside` for the
  set of places consisting of `S` and all archimedean places, and `G_{K,S} = Gal(K_S/K)`. In
  Ivanov's notation `K_S` here is `K_{S∪S_∞}`. With this convention Ivanov's strong `∞`-stability is stability for `K_S/K`. `S_p` is the set of primes
  above the rational prime `p`.
- **Pull-backs.** For a finite extension `L/K`, `S_L` is the set of primes of `L` above `S`, Tau
  Ceti's `IsDedekindDomain.HeightOneSpectrum.primesAbove (𝓞 K) (𝓞 L) S`. `δ_L(S)` means a density
  of `S_L`.
- **Densities are read through bounds.** `δ_K(S) = d` is Mathlib's
  `NumberField.Set.HasDirichletDensity S d`. Where Ivanov writes an inequality for a density whose
  existence is not known, this roadmap writes Tau Ceti's lower and upper density bounds
  `NumberField.Set.IsLowerDirichletDensityBound` and `IsUpperDirichletDensityBound` (the
  `liminf` and `limsup` of the normalized prime sum). Ivanov's Convention 2.1, that all the
  densities he uses exist, is not imposed: every statement here holds as written for arbitrary
  sets. `S ⊂~ T` means `δ_K(S ∖ T) = 0`, and `S ≃~ T` means both inclusions [NSW, Def. 9.1.2].
- **Chebotarev sets.** For `M/K` finite Galois and `σ ∈ Gal(M/K)`, `P_{M/K}(σ)` is Tau Ceti's
  `NumberField.Chebotarev.frobeniusPrimeSet K M (ConjClasses.mk σ)`, the unramified primes whose
  Frobenius class is that of `σ`, and `cs(M/K) = P_{M/K}(1)`. For an arbitrary finite `L/K`,
  `cs(L/K)` is the set of primes of `K` unramified in `L` with `[L : K]` primes of degree one above
  them.
- **Decomposition groups.** For a Galois `𝓛/K` and a prime `𝔓` of `𝓛`, `D_𝔓 ⊆ Gal(𝓛/K)` is the
  image of ArithmeticGaloisRepresentations' `GaloisRep.decompositionGroup Q` for a maximal ideal
  `Q` of the integral closure of `𝓞_K` in `Ω` above `𝔓`, and `I_𝔓` the image of
  `GaloisRep.inertiaGroup Q`. By ArithmeticGaloisRepresentations §2.1, `D_Q` is the absolute Galois
  group of `K_𝔭`; the completion `𝓛_𝔓` is the fixed field in `K̄_𝔭` of `D_Q ∩ Gal(Ω/𝓛)`.
- **Shafarevich–Tate groups.** For a Galois `𝓛/K`, a finite subextension `L`, a finite discrete
  `Gal(𝓛/L)`-module `A` and a set `T` of primes of `K`,
  `Шⁱ(𝓛/L, T; A) = ker(Hⁱ(Gal(𝓛/L), A) → ∏_{𝔓 ∈ T_L} Hⁱ(G_{L_𝔓}, A))`. For `𝓛 = K_S` and
  `T = S`, `Шⁱ(K_S/L; A)` is in addition the kernel at the archimedean places, and is
  ArithmeticGaloisDuality's `Шⁱ_S(L, A)` of §R02.4.2. ⚠ ArithmeticGaloisDuality §R02.4.5b writes
  `Ш¹_T(K, μ_m)` for the classes that are trivial at the places **outside** `T`; here, as in
  [NSW] and [Ivanov 2016], `T` is the set of places where triviality is imposed.
- **`N(S)` and duals.** A finite `G_{K,S}`-module `A` has `#A ∈ N(S)` when every prime dividing
  `#A` is a unit in the ring of `S`-integers, that is `S_ℓ ⊆ S` for each such `ℓ`; likewise
  `n ∈ N(S)` for a natural number `n`. Its dual is
  `A' = Hom(A, μ)`, ArithmeticGaloisDuality's `A^D`.
- **Special cases.** For a field `k` and `m = 2ʳm₀`, `m₀` odd, the special case `(k, m)` holds when
  `r ≥ 2` and `−1` is in the image of the cyclotomic character `Gal(k(μ_{2ʳ})/k) → (ℤ/2ʳ)^×`
  [NSW, Def. 9.1.5]; the special case `(k, m, T)` holds when moreover every place of `T`
  decomposes in `k(μ_{2ʳ})/k` [NSW, Def. 9.1.7]. In [NSW] `T` is a set of places. For a set `T` of
  primes, `(k, m, T)` means `T` read as a set of finite primes; for `Ш(K_S/L; −)`, which is also
  trivial at the archimedean places, the special case is `(L, m, S ∪ S_∞)`. A place decomposes
  when its decomposition group in `Gal(L(μ_{2ʳ})/L)` is a proper subgroup. A real place, with
  decomposition group `{1, c}`, decomposes unless `Gal(L(μ_{2ʳ})/L) = {±1}`; so `(L, m, S ∪ S_∞)`
  holds exactly when `(L, m, S)` holds and either `L` is totally imaginary or
  `Gal(L(μ_{2ʳ})/L)` has order greater than `2`.
- **Degrees and free products.** `p^∞ | [𝓛 : K]` is divisibility of the supernatural degree.
  "Free pro-`p`" for an infinitely generated group is replaced by `cd_p ≤ 1` wherever only that
  is used.

## Layer 0: densities in finite extensions

### 0.1 Almost inclusion and pull-backs

`S ⊂~ T` is a preorder, and `S ≃~ T` an equivalence relation, on sets of primes of `K`. Lower and
upper density bounds and densities are invariant under `≃~`, and monotone: if `S ⊂~ T`, an upper
bound for `T` is one for `S`, and a lower bound for `S` is one for `T`. A finite set has density
`0`. Pull-back to a finite extension is monotone and commutes with unions, intersections and
differences, and pulling back along `K ⊆ L ⊆ L'` in two steps is pulling back once.

*Needs:* ArithmeticDirichletSeries Layer 7; Mathlib `NumberField.Set.HasDirichletDensity`;
Tau Ceti `IsDedekindDomain.HeightOneSpectrum.primesAbove`, `under_under`,
`NumberField.Set.IsLowerDirichletDensityBound`.

### 0.2 Splitting counts and the transfer formula

Let `L/K` be finite of degree `n`, and `N/K` finite Galois containing `L`, with `G = Gal(N/K)`,
`H = Gal(N/L)`, and `m_H` the character of `Ind_H^G 1`, `m_H(σ) = #{gH : ⟨σ⟩^g ⊆ H}`. For
`0 ≤ m ≤ n` let `P_m(L/K)` be the primes of `K` unramified in `L` with exactly `m` primes of
degree one above them.

- [Ivanov 2016, Lemma 2.2] `P_m(L/K) ≃~ ⊔_{C(σ) : m_H(σ) = m} P_{N/K}(σ)`, the union over
  conjugacy classes of `G`, and `δ_K(P_m(L/K)) = #G⁻¹ Σ_{m_H(σ) = m} #C(σ)`. The double-coset
  description of the primes of `L` above an unramified `𝔭` gives the decomposition.
- [Ivanov 2016, Lemma 2.3], as an identity of prime sums: for every set `S` of primes of `K`,
  `Σ_{𝔓 ∈ S_L} N𝔓^{−s} = Σ_{m=1}^{n} m · Σ_{𝔭 ∈ S ∩ P_m(L/K)} N𝔭^{−s} + O(1)` as `s → 1⁺`.
  Consequently, if each `S ∩ P_{N/K}(σ)` has lower bound `a_σ` and upper bound `b_σ`, then `S_L`
  has lower bound `Σ m_H(σ) a_σ` and upper bound `Σ m_H(σ) b_σ`, the sums over conjugacy classes;
  and if each has a density `d_σ`, then `δ_L(S) = Σ m_H(σ) d_σ`.

The error term collects the primes of `L` of degree greater than one over `K` and the finitely many
ramified primes.

*Needs:* §0.1; Chebotarev Layer 10; NumberFieldArithmetic Layer 1; Tau Ceti
`NumberField.Set.primeIdealZetaSum_eq_mul_of_card_fiber`,
`TauCeti.hasDirichletDensity_higherDegreePrimes`.

### 0.3 The Galois case and degree bounds

For `L/K` finite Galois, `S_L` has the bounds `[L : K]` times those of `S ∩ cs(L/K)`, so
`δ_L(S) = [L : K] δ_K(S ∩ cs(L/K))` [Ivanov 2016, Lemma 2.3]. For `L/K` finite and arbitrary, an
upper bound `b` for `S` gives the upper bound `[L : K] b` for `S_L`; if `S ⊆ cs(L/K)` up to a set of
density zero, the lower and upper bounds of `S_L` are exactly `[L : K]` times those of `S` [Shimizu
2022, Lemma 4.1]. The prime-sum inequality behind the first bound,
`Σ_{𝔓 ∈ S_L} N𝔓^{−s} ≤ [L : K] Σ_{𝔭 ∈ S} N𝔭^{−s} + O(1)`, also bounds lower densities:
`liminf` of the left side is at most `[L : K]` times the `liminf` on the right. A set of density `0`
(resp. `1`) over `K` has density `0` (resp. `1`) over every finite `L`.

*Needs:* §0.2.

**Checks.**

- For `L/K` Galois of degree `n > 1`, the set `Σ_K ∖ cs(L/K)` has density `1 − 1/n` over `K`
  and density `0` over `L`: a set of positive density need not keep it in a finite extension.
- `L = ℚ(i)`, `S` the primes `≡ 1 mod 4`: `δ_ℚ(S) = 1/2` and `δ_{ℚ(i)}(S) = 1`.

### 0.4 Pull-backs of Chebotarev sets

[Ivanov 2016, Prop. 3.3] Let `M/K` be finite Galois, `σ ∈ Gal(M/K)`, `L/K` finite inside `Ω`, and
`L₀ = L ∩ M`. Then `δ_L(P_{M/K}(σ)) = #(C(σ) ∩ Gal(M/L₀)) / #Gal(M/L₀)`. In particular the density
is positive if and only if `C(σ)` meets `Gal(M/L₀)`, which holds when `L₀ = K` or `σ = 1`.

The proof takes `N ⊇ ML` Galois over `K`, writes `P_{M/K}(σ)` up to finitely many primes as the
disjoint union of the `P_{N/K}(g)` over the classes of `Gal(N/K)` lying over `C(σ)` (Frobenius of a
restriction is the restriction of Frobenius), applies §0.2, and finishes with Frobenius
reciprocity and the surjection `Gal(N/L) ↠ Gal(M/L₀)`. Ivanov cites [Wingberg 2006, Prop. 2.1] for
the first step; it is the elementary decomposition just described.

*Needs:* §0.2; Chebotarev Layers 2 and 10; NumberFieldArithmetic Layer 2; Mathlib
`IsConj`, `MonoidHom.restrictNormal`.

**Checks.**

- `M = ℚ(i)`, `σ` complex conjugation, `L = ℚ(√2)`: `L₀ = ℚ`, so the primes `≡ 3 mod 4` keep
  density `1/2` over `ℚ(√2)`. With `L = ℚ(i)` instead, `L₀ = M`, `Gal(M/L₀) = 1` and the density
  is `0`.

### 0.5 Almost Chebotarev sets

[Ivanov 2016, Def. 3.1] `S` is a Chebotarev set if `S = P_{M/K}(σ)`, and an almost Chebotarev set if
`S ≃~ P_{M/K}(σ)`, for some finite Galois `M/K` and `σ ∈ Gal(M/K)`. The pair `(M, C(σ))` is not
determined by `S` [Ivanov 2016, Rem. 3.2]; statements about almost Chebotarev sets here hold for
every choice. A set `S` with `cs(M/K) ⊂~ S` is said to almost contain `cs(M/K)`.

*Needs:* §0.1; Chebotarev Layer 2.

**Checks.**

- `cs(ℚ(i)/ℚ) = P_{ℚ(ζ₈)/ℚ}(1) ∪ P_{ℚ(ζ₈)/ℚ}(σ₅)`, the primes `≡ 1` and `≡ 5 mod 8`: a
  Chebotarev set for `ℚ(i)` is a union of two for `ℚ(ζ₈)`.

## Layer 1: stable and persistent sets

### 1.1 Stabilizing and persisting fields

[Ivanov 2016, Def. 2.4] Let `𝓛/K` be an algebraic extension inside `Ω`, `S` a set of primes of `K`
and `λ > 1` real. A finite subextension `L₀` of `𝓛/K` is

- **`λ`-stabilizing** for `S` for `𝓛/K` if there are `S₀ ⊆ S` and `a ∈ (0, 1]` such that, for every
  finite `L` between `L₀` and `𝓛`, `a` is a lower bound and some `b < λa` an upper bound for the
  density of `S₀` over `L` (`IsStabilizing 𝓛 L₀ S λ`);
- **persisting** for `S` for `𝓛/K` if there are `S₀ ⊆ S` and `d > 0` with `δ_L(S₀) = d` for every
  finite `L` between `L₀` and `𝓛` (`IsPersisting 𝓛 L₀ S`).

`S` is **`λ`-stable** (resp. **persistent**) for `𝓛/K` if it has a `λ`-stabilizing (resp. persisting)
field, and **stable** if it is `λ`-stable for some `λ > 1`. For a rational prime `p`, `S` is
**sharply `p`-stable** for `𝓛/K` if either `𝓛` contains a primitive `p`-th root of unity and `S` is
`p`-stable for `𝓛/K`, or it does not and `S` is stable for `𝓛(μ_p)/K`, the compositum of `𝓛` with
the `p`-th roots of unity in `Ω`. A persisting field is `λ`-stabilizing for every `λ > 1`.

*Needs:* §0.1; ArithmeticDirichletSeries Layer 7; Mathlib `IsPrimitiveRoot`,
`IntermediateField.adjoin`.

**Checks.**

- A set of density one is persistent for every `𝓛/K`, with persisting field `K`.
- For `𝓛 = K` the only finite subextension is `K`, and `S` is stable for `K/K` if and only if it
  has a positive lower density bound; `S = ∅` is never stable.

### 1.2 Stability relative to `K_S`

[Ivanov 2016, Def. 2.5] `S` is `λ`-stable, stable or persistent if it is so for `K_S/K`, and sharply
`p`-stable if it is sharply `p`-stable for `K_S/K`. `E_sharp(S)` is the set of rational primes `p`
for which `S` is not sharply `p`-stable. `S` is **strongly `p`-stable** if it is `p`-stable for
`K_{S∪S_p}/K` with a `p`-stabilizing field contained in `K_S`, and `E_strong(S)` is the set of `p`
for which it is not. Strongly `p`-stable implies `p`-stable and sharply `p`-stable, so
`E_sharp(S) ⊆ E_strong(S)`; neither `p`-stable nor sharply `p`-stable implies the other in
general.

*Needs:* §1.1; ArithmeticGaloisDuality §R02.3.1.

### 1.3 Monotonicity and descent

- [Ivanov 2016, Lemma 2.6] (i) For `λ ≥ μ > 1`, a `μ`-stabilizing field is `λ`-stabilizing.
  (ii) A finite subextension of `𝓛/L₀` containing a `λ`-stabilizing (resp. persisting) field `L₀`
  is again one. (iii) If `S ⊂~ S'` and `S` is `λ`-stable (resp. persistent) for `𝓛/K`, so is `S'`,
  with the same fields. (iv) For `K ⊆ M ⊆ N ⊆ 𝓛`, if `S` is `λ`-stable (resp. persistent) for
  `𝓛/K` with a field `L₀ ⊆ N`, then `S_M` is `λ`-stable (resp. persistent) for `N/M`.
- [Ivanov 2016, Lemma 2.7] If `S` is sharply `p`-stable for `𝓛/K`, there is a finite subextension
  `L₀` of `𝓛/K` such that `S_L` is sharply `p`-stable for `N/L` for all `L₀ ⊆ L ⊆ N ⊆ 𝓛` with
  `L/L₀` finite.

*Needs:* §1.1; §0.1.

### 1.4 Stability as a uniform lower bound

[Ivanov 2016, Prop. 2.8] For `S` and `𝓛/K` the following are equivalent: (i) `S` is stable for
`𝓛/K`; (ii) `S` is `λ`-stable for `𝓛/K` with `λ`-stabilizing field `K`, for some `λ > 1`; (iii)
there is `ε > 0` that is a lower density bound for `S_L` for every finite subextension `L` of
`𝓛/K` (`isStable_iff_exists_isLowerDirichletDensityBound`).

For (i) ⇒ (iii): if the lower densities of `S₀` over finite `M_i ⊆ 𝓛` tend to `0`, then by §0.3
those over `L₀M_i` are at most `[L₀ : K]` times as large and tend to `0`, against stability above
`L₀`. For (iii) ⇒ (ii) take `S₀ = S`, `a = ε` and `λ = 1 + 1/ε`, using the upper bound `1`.

A stable set has `δ_L(S) > 0` for every finite subextension `L`; the converse fails in general
[Ivanov 2016, Rem. 3.7, citing Ivanov 2013, §3.5.4], because (iii) asks for one `ε` for all `L`.

*Needs:* §1.1; §0.3.

**Checks.**

- For `L/K` Galois of degree `n > 1`, `Σ_K ∖ cs(L/K)` is not stable for any `𝓛 ⊇ L`, although it
  has density `1 − 1/n` over `K` (§0.3, first Check).

### 1.5 Persistent Chebotarev sets

- [Ivanov 2016, Cor. 3.4] Let `S ≃~ P_{M/K}(σ)` and `L₀ = M ∩ 𝓛`. `S` is persistent for `𝓛/K` if
  and only if `C(σ)` meets `Gal(M/L₀)`, and then `L₀` is a persisting field. In particular
  (i) a set that almost contains `cs(M/K)` is persistent for every algebraic `𝓛/K`
  (`isPersistent_of_almostSubset_frobeniusPrimeSet_one`), and (ii) a set `≃~ P_{M/K}(σ)` is
  persistent for every `𝓛/K` with `𝓛 ∩ M = K`.
- [Ivanov 2016, Ex. 3.5] If `M/K` is totally ramified at a prime `𝔭`, `S ≃~ P_{M/K}(σ)` and
  `𝔭 ∉ S`, then `K_S ∩ M = K` and `S` is persistent with persisting field `K`.
- [Ivanov 2016, Cor. 3.6] For an almost Chebotarev set `S` and any `𝓛/K`, stable, persistent, and
  `δ_L(S) > 0` for every finite `L ⊆ 𝓛`, are equivalent.
- [Ivanov 2016, Rem. 3.9] For `S ≃~ P_{M/K}(σ)`: `p ∉ E_sharp(S)` if and only if `S` is stable for
  `K_S(μ_p)/K`, if and only if `C(σ)` meets `Gal(M/M ∩ K_S(μ_p))`.

*Needs:* §§0.4–0.5; §§1.2–1.4.

**Checks.**

- `cs(ℚ(i)/ℚ)` has density `1/2` and is persistent for every algebraic `𝓛/ℚ`.
- For an odd prime `p` and `σ ≠ 1` in `Gal(ℚ(μ_p)/ℚ)`, `S = P_{ℚ(μ_p)/ℚ}(σ)` is persistent for
  `ℚ_S/ℚ` with persisting field `ℚ`, because every subfield of `ℚ(μ_p)` other than `ℚ` is ramified
  at `p ∉ S`. It has density `0` over `ℚ(μ_p)`, so it is not sharply `p`-stable: `p ∈ E_sharp(S)`.

### 1.6 Exceptional sets of almost Chebotarev sets

[Ivanov 2016, Prop. 3.8] Let `S ≃~ P_{M/K}(σ)`. (i) If `S` is not stable, `E_strong(S)` contains
every rational prime; if `S` is stable, `E_strong(S)` is finite. (ii) If `S` is stable and either
`μ_p ⊆ K_S` or `M/K` is unramified at the primes of `S_p ∖ S`, then `S` is sharply `p`-stable; in
particular `E_sharp(S)` is finite. The proof of (i) shows that `M ∩ K_{S∪S_p} = M ∩ K_S` for all
but finitely many `p`, and that then `K` is a `p`-stabilizing field for `K_{S∪S_p}/K` once
`p > [M ∩ K_S : K] / d`, `d` the density of `S` over `M ∩ K_S`.

[Ivanov 2016, §3D] There is a stable almost Chebotarev set `S` with `N(S) = {1}`, that is
`S_ℓ ⊄ S` for every rational `ℓ`: take `M ⊇ K ⊇ ℚ` with `M/ℚ` and `K/ℚ` finite Galois and `M/K`
totally ramified at some prime, `σ ∈ Gal(M/K)` whose conjugacy class is not fixed by the outer
action of `Gal(K/ℚ)`, and `S = cs(K/ℚ)_K ∩ P_{M/K}(σ)`. Then `S ≃~ P_{M/K}(σ)` and `K_S ∩ M = K`,
so `S` is stable with stabilizing field `K`.

*Needs:* §1.5; §0.3; ArithmeticGaloisDuality §R02.3.1.

**Checks.** In each, `K` is totally imaginary.

- [Ivanov 2016, Ex. 3.10] `M/K` Galois of degree `d > p`, totally ramified at a prime `𝔭 | p`, and
  `S ≃~ P_{M/K}(σ)` with `Ram(M/K) ∖ S = {𝔭}`: `S` is persistent with `δ_L(S) = #C(σ)/d` for
  every finite `L ⊆ K_S`, `C(σ)` the conjugacy class of `σ` (Ivanov writes `1/d`, which is the
  value for central `σ` only), yet `p ∈ E_strong(S)`, so `E_strong(S)` is finite and nonempty.
- [Ivanov 2016, Ex. 3.11] `M/K` totally ramified at two primes of different residue
  characteristics, both outside `S ≃~ P_{M/K}(σ)`: `E_strong(S) = ∅`.

## Layer 2: Hasse principles for stable sets

### 2.1 Shafarevich–Tate groups along Galois extensions

`Шⁱ(𝓛/L, T; A)` as in the Conventions, functorial in `A`, with restriction along `L ⊆ L'` and
inflation along `𝓛 ⊆ 𝓛'`. `Ш¹(𝓛/L, T; A) = Hom(Gal(𝓛^T/L), A)` for trivial `A`, where `𝓛^T` is
the maximal subextension of `𝓛/L` completely split at `T`. For a finite group `G` and a `G`-module
`A`, `H¹_*(G, A)` is the kernel of restriction to all cyclic subgroups [Serre 1964, §2; Jannsen
1982]; `L(A)` is the trivializing extension of `A` over `L`, finite Galois.

[Ivanov 2016, Lemma 4.2] For Galois extensions `𝓛 ⊇ L ⊇ K` of `K` and a `Gal(𝓛/K)`-module `A` with
`A^{Gal(𝓛/L)} = A^{D_𝔓 ∩ Gal(𝓛/L)}` for every `𝔓` above `T`, the sequence
`0 → Ш¹(L/K, T; A^{Gal(𝓛/L)}) → Ш¹(𝓛/K, T; A) → Ш¹(𝓛/L, T_L; A)` is exact.

*Needs:* ArithmeticGaloisRepresentations §2.1; ArithmeticGaloisDuality §R02.4.2;
ProfiniteCohomology Layers 5 and 6.

### 2.2 Cyclic `p`-subgroups are decomposition groups

- [Ivanov 2016, Lemma 4.4] Let `L/K` be finite Galois and `T` `p`-stable for `L/K` with
  `p`-stabilizing field `K`. Every cyclic `p`-subgroup of `Gal(L/K)` is the decomposition group of
  a prime of `L` above `T` (`exists_stabilizer_eq_of_isCyclic`), and of infinitely many
  [Ivanov 2016, Rem. 4.5(i)].
- [Ivanov 2016, Lemma 4.3] Under the same hypothesis, for a finite `Gal(L/K)`-module `A` whose
  order has smallest prime divisor `p`, `Ш¹(L/K, T; A) ⊆ H¹_*(Gal(L/K), A)`. Ivanov states it for
  every degree `i > 0`; it fails for `i = 2` (Checks), because inflation from a decomposition group
  to the absolute local group is injective on `H¹` only. Only `i = 1` is used, in §2.3.

For Lemma 4.4 with `H = 1`, `δ_L(T₀) = [L : K]·δ_K(T₀ ∩ cs(L/K))` and `δ_L(T₀) ≥ a > 0` give a
prime of `T₀` completely split in `L`. For `H ≠ 1`, if the cyclic `H` is no decomposition group
above `T`, no generator of `H` is a
Frobenius at `T`; with `pH` the subgroup of index `p`, the identity `m_{pH} = p·m_H` on `pH` and §0.2
make the prime sums of `T₀` over `L^H` and `L^{pH}` differ by the factor `p` up to `O(1)`, which
contradicts `a ≤ δ < pa` for lower and upper bounds alike.

*Needs:* §§0.2, 1.1, 2.1.

**Checks.**

- For `T` of density one this is the statement that every cyclic subgroup is a decomposition group
  above `T`, a consequence of Chebotarev [Ivanov 2016, Rem. 4.5(ii)].
- `T = cs(L/K)` for `L ≠ K` is persistent for `L/K` but not `p`-stable with stabilizing field `K`
  for `p ≤ [L : K]`: its density jumps from `1/[L : K]` to `1`. Its decomposition groups are
  trivial.
- Lemma 4.3 fails in degree `2`: for `K = ℚ`, `L = ℚ(√5)`, `T` all primes (density one, so
  `2`-stable with stabilizing field `ℚ`) and `A = ℤ/2`, the generator of `H²(ℤ/2, ℤ/2)` inflates
  to the class of the quaternion algebra `(5, 5) = (5, −1)`, which splits at every prime, so
  `Ш²(L/K, T; A) = ℤ/2`, while `H²_*(ℤ/2, ℤ/2) = 0`.

### 2.3 The Hasse principle for `Ш¹`

[Ivanov 2016, Thm. 4.1] Let `𝓛/K` be Galois, `A` a finite `Gal(𝓛/K)`-module, `p` the smallest prime
divisor of `#A`, and `T` `p`-stable for `𝓛/K` with `p`-stabilizing field `L`. Then
`Ш¹(𝓛/L, T; A)` is contained in the image under inflation of `H¹_*(L(A)/L, A)`; in particular it
vanishes when `H¹_*(L(A)/L, A) = 0`.

The proof reduces by Lemma 4.2 and Lemma 4.3 to trivial `A`, where a nonzero
`φ ∈ Hom(Gal(𝓛^T/L), A)` cuts out `M/L` of degree at least `p`, completely split at `T₀`, and §0.3
gives a density of `T₀` over `M` at least `p` times that over `L`.

*Needs:* §§0.3, 1.3, 2.1–2.2.

### 2.4 Special cases and `μ_n`

[Ivanov 2016, Cor. 4.6] Let `A` be a finite `G_{K,S}`-module, `p` the smallest prime divisor of
`#A`, and `T` `p`-stable for `K_S/K` with `p`-stabilizing field `L` such that
`H¹_*(L(A)/L, A) = 0`. Then `Ш¹(K_S/L, T; A) = 0`. In particular: (i) if `L₀` is a
`p`-stabilizing field trivializing `A`, then `Ш¹(K_S/L, T; A) = 0` for every finite `L` between
`L₀` and `K_S`; (ii) if `n ∈ N(S)`, `p` is the smallest prime divisor of `n` and `L₀` is a
`p`-stabilizing field, then for finite `L ⊆ K_S` containing `L₀`, `Ш¹(K_S/L, T; μ_n) = 0` outside the
special case `(L, n, T)`, and `ℤ/2` in it. The same holds for the maximal pro-`c` quotient of
`G_{K,S}` for a full class `c` of finite groups [NSW, Def. 3.5.2].

For (ii), outside the special case `(L, 2ʳ)`, `H¹(L(μ_{pʳ})/L, μ_{pʳ}) = 0` [NSW, Prop. 9.1.6]; in it,
Lemma 4.2 identifies `Ш¹(K_S/L, T; μ_{2ʳ})` with `Ш¹(L(μ_{2ʳ})/L, T; μ_{2ʳ})`, computed as in
[NSW, Thm. 9.1.9(ii)].

*Needs:* §2.3; ArithmeticGaloisDuality §R02.3.4.

### 2.5 The Hasse principle for `Ш²`

[Ivanov 2016, Cor. 4.7] Let `A` be a finite `G_{K,S}`-module with `#A ∈ N(S)`, `p` the smallest prime
divisor of `#A`, and `L` a `p`-stabilizing field for `S` for `K_S/K` with
`H¹_*(L(A')/L, A') = 0`. Then `Ш²(K_S/L; A) = 0`. In particular `Ш²(K_S/L; A) = 0` for every finite
`L ⊆ K_S` containing a `p`-stabilizing field that trivializes `A'`; and for `n ∈ N(S)` with
smallest prime divisor `p` and `L` `p`-stabilizing, `Ш²(K_S/L; ℤ/n)` is `0` outside the special case
`(L, n, S ∪ S_∞)` and `ℤ/2` in it. The archimedean places enter because Poitou–Tate duality pairs
`Ш²(K_S/L; ℤ/n)` with `Ш¹(K_S/L; μ_n)`, which is trivial at the archimedean places as well; by the
Conventions this is the special case `(L, n, S)` with `L` totally imaginary or
`[L(μ_{2ʳ}) : L] > 2`. Poitou–Tate duality identifies `Ш²(K_S/L; A)` with the dual of
`Ш¹(K_S/L; A')`, and §2.4 applies with `T = S`.

For constant coefficients the hypothesis `#A ∈ N(S)` is removed in §4.3.

*Needs:* §2.4; ArithmeticGaloisDuality §R02.4.3.

**Checks.**

- A totally real field can be in the special case: for `L = K = ℚ(√7)`, `n = 8` and `S` all primes
  (density one, so `2`-stable with stabilizing field `K`), `Gal(L(μ₈)/L) = (ℤ/8)^×` has order `4`.
  Odd primes have cyclic decomposition groups, the prime above `2` has `L_𝔭 = ℚ₂(√7) = ℚ₂(i)` and a
  decomposition group of order `2`, and so do the real places. So `(L, 8, S ∪ S_∞)` holds and
  `Ш²(K_S/L; ℤ/8) = ℤ/2`, dual to `Ш¹(K_S/L; μ₈) = ℤ/2`, which is generated by `16`: an eighth
  power at every place (`(√2)⁸` at the real places), but not in `ℚ(√7)` (Wang's example).

### 2.6 Finiteness and uniform bounds

- [Ivanov 2016, Prop. 4.9] If `𝓛/K` is Galois and `T` is `pᵐ`-stable for `𝓛/K` with `pᵐ`-stabilizing
  field `L₀`, then `#Ш¹(𝓛/L, T; ℤ/pʳ) < pᵐ` for every `r > 0` and every finite `L` between `L₀` and
  `𝓛`.
- [Ivanov 2016, Cor. 4.10] If `T` is stable for the Galois extension `𝓛/K`, then
  `Ш¹(𝓛/K, T; ℚ_p/ℤ_p)` is finite for every `p`, and `Ш¹(𝓛/K, T; ℚ/ℤ)` is finite.
- [Ivanov 2016, Prop. 4.11] For Galois extensions `𝓜 ⊇ 𝓛 ⊇ K` of `K`, a finite `Gal(𝓜/K)`-module
  `A`, and `S` stable for `𝓛(A)/K`, there is `C` with `#Ш¹(𝓜/L, S; A) < C` for every finite
  subextension `L` of `𝓛/K`.
- [Ivanov 2016, Cor. 4.12] Let `T` have density `0` and `𝓛 ⊆ K_S`. (i) If `S` is stable for `𝓛/K`,
  `#Ш¹(K_{S∪T}/L, S ∖ T; ℤ/n)` is bounded independently of the finite subextension `L` of `𝓛/K`.
  (ii) If `n ∈ N(S ∪ T)` and `S` is stable for `𝓛(μ_n)/K`, the
  same holds for `Ш¹(K_{S∪T}/L, S ∖ T; μ_n)`.

Whether (ii) holds when `S` is stable for `𝓛/K` but not for `𝓛(μ_p)/K` is open [Ivanov 2016, Rem.
4.13]; no statement here asks for it.

*Needs:* §§0.3, 1.3–1.4, 2.1.

## Layer 3: Grunwald–Wang and realization of local extensions

### 3.1 Restricted ramification with splitting conditions

For a finite set `R ⊆ S`, `K_S^R ⊆ K_S` is the maximal subextension in which every prime of `R`
splits completely (`maxUnramifiedOutsideSplitAt`), `G_{K,S}^R = Gal(K_S^R/K)`
(`galoisGroupSplitAt`), and `K_S^R(p)` is its maximal pro-`p` subextension.
`K_S^R/K` is Galois; for finite `L ⊆ K_S^R`, `L_{S_L}^{R_L} = K_S^R`. For a prime `𝔭` of `K` and a
prime of `K_S^R` above it, `K_{S,𝔭}^R` is the completion in the sense of the Conventions; it is
`K_𝔭` when `𝔭 ∈ R` and unramified over `K_𝔭` when `𝔭 ∉ S`. `K_𝔭(p)` and `K_𝔭^{nr}(p)` are the
maximal pro-`p` and maximal unramified pro-`p` extensions of `K_𝔭`.

*Needs:* ArithmeticGaloisDuality §R02.3.1; ArithmeticGaloisRepresentations §2.1;
ProfiniteProPGroups Layer 3.

### 3.2 The Grunwald–Wang cokernel

For a finite `G_{K,S}`-module `A`, a finite `L ⊆ K_S` and `T ⊆ S`,
`cokerⁱ(K_S/L, T; A)` is the cokernel of `Hⁱ(G_{L,S}, A) → ∏'_{𝔓 ∈ T_L} Hⁱ(G_{L_𝔓}, A)`, the
restricted product with respect to the unramified classes.

For `T ⊆ S` finite and `#A ∈ N(S)`, ArithmeticGaloisDuality §R02.4.5c gives [NSW, Lemma 9.2.2]
for possibly infinite `S`, over every finite `L ⊆ K_S`: the exact sequence
`0 → Ш¹(K_S/L; A') → Ш¹(K_S/L, S ∖ T; A') → coker¹(K_S/L, T; A)^∨ → 0`, natural in `L` for
restriction on `Ш¹` and corestriction on the cokernel. Here, as for `Ш¹(K_S/L; A')`, the middle
group is the kernel at the primes of `(S ∖ T)_L` **and at the archimedean places of `L`**, which is
ArithmeticGaloisDuality's `Ш¹_S(L, S ∖ T; A^D)` with `S ∖ T` containing the archimedean places;
the kernel at the finite primes alone is larger in general (Checks). Over a finite `T` the
restricted product is the product.

*Needs:* §2.1; ArithmeticGaloisDuality §R02.4.5c.

**Checks.**

- The archimedean places cannot be left out of the middle group: for `K = ℚ(√21)`,
  `S = cs(K(√−7)/K)` (which contains the prime `2`, inert in `K` and split in `K(√−7)`, so
  `2 ∈ N(S)`), `A = ℤ/2` and `T = ∅`, the extension `K(√−7)/K` is unramified at every finite
  prime, so the class of `−7` lies in `H¹(G_{K,S}, μ₂)`. It is trivial at every prime of `S` and
  nontrivial at both real places, while the cokernel for `T = ∅` is `0`.

### 3.3 Grunwald–Wang for stable sets

- [Ivanov 2016, Cor. 5.2] Let `T ⊆ S` be finite, `A` a finite `G_{K,S}`-module with `#A ∈ N(S)`, `p`
  the smallest prime divisor of `#A`, and `L` a `p`-stabilizing field for `S` for `K_S/K` with
  `H¹_*(L(A')/L, A') = 0`. Then `coker¹(K_S/L, T; A) = 0`.
- [Ivanov 2016, Thm. 5.3] Let `T₀, T ⊆ S` be disjoint with `T₀` finite, `r > 0`, and let `S ∖ T` be
  `p`-stable for `K_{S∪S_p}/K` with `p`-stabilizing field `L₀ ⊆ K_S`. For finite `L` between `L₀`
  and `K_S`, outside the special case `(L, pʳ, S ∖ (T₀ ∪ T))`, the map
  `H¹(K_S/L, ℤ/pʳ) → ⊕_{𝔓 ∈ T₀(L)} H¹(G_𝔓, ℤ/pʳ) ⊕ ⊕_{𝔓 ∈ T(L)} H¹(I_𝔓, ℤ/pʳ)^{G_𝔓}` is surjective;
  in the special case `p = 2` and its cokernel has order at most `2`. It is derived from §2.4(ii)
  as [NSW, Thm. 9.2.7] is from [NSW, Thm. 9.2.3(ii)].
- [Ivanov 2016, Rem. 5.4] If `δ_K(T) = 0`, the hypothesis of Thm. 5.3 says that `S` is strongly
  `p`-stable. If `δ_K(S) = 1` and `δ_K(T) = 0`, it holds with `L₀ = K`, and Thm. 5.3 is
  [NSW, Thm. 9.2.7]. It is more general: for `N ⊇ M ⊇ K` Galois and totally ramified at a prime
  `𝔩 | ℓ`, `σ̃ ∈ Gal(N/K)` over `σ ∈ Gal(M/K)`, `S ≃~ P_{M/K}(σ)` with `𝔩 ∉ S`, and
  `T ≃~ P_{M/K}(σ) ∖ P_{N/K}(σ̃)`, the hypothesis holds for every `p ≠ ℓ` with `L₀ = K`, and `T`
  is persistent for `K_{S∪S_p}/K` with persisting field `K` when the conjugacy class of `σ̃` is not
  the whole preimage of that of `σ` (Ivanov
  omits this proviso; otherwise `T ≃~ ∅`, which is never stable).
- [Ivanov 2016, Cor. 5.5] Let `T ⊆ S` with `T` finite, `A` a finite abelian group, and suppose that
  for each prime `p | #A`, `S` is `p`-stable for `K_{S∪S_p}/K` with stabilizing field `K`. For each
  `𝔭 ∈ T` let `L_𝔭/K_𝔭` be finite abelian with group embeddable in `A`. Outside the special case
  `(K, exp A, S ∖ T)` there is an abelian `L/K` with group `A`, unramified outside `S`, with
  completion `L_𝔭` at each `𝔭 ∈ T`. The proof is that of [NSW, Thm. 9.2.8].

*Needs:* §§2.4, 3.2; §1.5; ArithmeticGaloisDuality §R02.4.6.

**Checks.**

- [Ivanov 2016, Ex. 5.6] `p` odd, `K = ℚ(μ_p)`, `T ⊇ S_p(K)` finite, `M/K` cyclic of degree `p` with
  `∅ ≠ Ram(M/K) ⊆ T` (e.g. `M = ℚ(μ_{p²})`), and `S = cs(M/K)`. Then `S` is persistent with
  persisting field `K`, but `coker¹(K_{S∪T}/L, T; ℤ/p) ≠ 0` for every finite `L ⊆ K_S`: the
  hypothesis of Thm. 5.3 fails, and so does its conclusion.
- `S` all primes: `S` has density one, so it is `p`-stable for `K_{S∪S_p}/K = K_S/K` with
  stabilizing field `K` for every `p`, and Cor. 5.5 is the classical Grunwald–Wang theorem
  [NSW, Thm. 9.2.8], in the form of ArithmeticGaloisDuality §R02.4.6.

### 3.4 Embedding problems with kernel `𝔽_p[G]ⁿ`

- [Ivanov 2016, Cor. 5.7] Let `T ⊆ S` be finite, `L ⊆ K_S` finite Galois over `K` with group `G`,
  `A = 𝔽_p[G]ⁿ`, and `S` `p`-stable for `K_{S∪S_p}/K` with `p`-stabilizing field `L`. Then
  `H¹(K_S/K, A) → ⊕_{𝔭 ∈ T} H¹(G_𝔭, A)` is surjective. Shapiro's lemma reduces it to Thm. 5.3 over
  `L`.
- [Ivanov 2016, Cor. 5.8] Under the same hypothesis, every embedding problem for `G_{K,S} ↠ G` with
  kernel `A` is properly solvable, by the argument of [NSW, Prop. 9.2.9]. Ivanov states the
  hypothesis over `L`; the proof uses it over `K`, as stated here.

*Needs:* §3.3; ProfiniteProPGroups Layer 5; ProfiniteCohomology Layer 7.

### 3.5 Grunwald–Wang along a tower

Let `𝓛 ⊆ K_S` be normal over `K`, `S` sharply `p`-stable for `𝓛/K`, and `p^∞ | [𝓛 : K]`.

- [Ivanov 2016, Lemma 5.10] For finite `T ⊇ S_p ∖ S` there is a finite subextension `L₁` of `𝓛/K`
  such that restriction `Ш¹(K_{S∪T}/L, S ∖ T; μ_p) → Ш¹(K_{S∪T}/L', S ∖ T; μ_p)` is bijective for all
  finite `L₁ ⊆ L ⊆ L' ⊆ 𝓛`. Injectivity comes from `p`-stability when `μ_p ⊆ 𝓛`, and from Kummer
  theory and normality of `𝓛/K` when `μ_p ⊄ 𝓛`; the bound comes from §2.6.
- [Ivanov 2016, Thm. 5.9] For finite `T ⊇ S_p ∖ S`,
  `lim_{L} coker¹(K_{S∪T}/L, T; ℤ/p) = 0`, the colimit along restriction over the finite
  subextensions `L` of `𝓛/K`. By §3.2 it is dual to the limit of `Ш¹(K_{S∪T}/L, S ∖ T; μ_p)`
  along corestriction, which vanishes because `cor ∘ res` is multiplication by a degree divisible
  by `p` and `res` is eventually bijective.
- [Ivanov 2016, Prop. 5.11] For `T ⊇ S ∪ S_p`, `lim_{L} Ш²(K_T/L, T; ℤ/p) = 0`, by Poitou–Tate
  duality and the same argument.

*Needs:* §§2.6, 3.2; §1.3; ArithmeticGaloisDuality §R02.4.3; ProfiniteCohomology Layers 6 and 9.

### 3.6 Infinite `p`-towers with splitting conditions

[Ivanov 2016, Lemma 5.12] If `R ⊆ S` with `R` finite and `S ∩ cs(K(μ_p)/K)` infinite, then
`p^∞ | [K_S^R(p) : K]`.

Ivanov quotes [NSW, Cor. 10.7.7]; the route here is ray class fields. For a finite
`S' ⊆ S ∩ cs(K(μ_p)/K)` disjoint from `R` and from `S_p`, and `𝔪 = ∏_{𝔮 ∈ S'} 𝔮`, each `(𝓞/𝔮)^×`
has order divisible by `p` because `N𝔮 ≡ 1 mod p`, so the ray class group modulo `𝔪`, divided by the classes of the primes of `R`,
has `𝔽_p`-dimension at least `#S' − (r₁ + r₂) − #R` after `⊗ 𝔽_p`. Its ray class field is
unramified outside `S'` and the archimedean places and split at `R`, so `K_S^R(p)` has elementary
abelian quotients of unbounded rank.

*Needs:* §3.1; ClassFieldTheory §13.1; ProfiniteProPGroups Layer 1.

### 3.7 Realization of local extensions

[Ivanov 2016, Thm. 5.1(A_p), (A)] Let `R ⊆ S` with `R` finite and `𝔭 ∉ R`.

- (A_p) If `S` is sharply `p`-stable for `K_S^R(p)/K`, then `K_S^R(p)_𝔭 = K_𝔭(p)` for `𝔭 ∈ S` and
  `K_𝔭^{nr}(p)` for `𝔭 ∉ S`.
- (A) If `S` is sharply `p`-stable for `K_S^R/K`, then `K^R_{S,𝔭} ⊇ K_𝔭(p)` for `𝔭 ∈ S` and
  `K^R_{S,𝔭} ⊇ K_𝔭^{nr}(p)` for `𝔭 ∉ S`: `D_Q ∩ Gal(Ω/K_S^R)` lies in every open normal subgroup of
  `D_Q` of `p`-power index (`decompositionGroup_inf_fixingSubgroup_le_of_index_eq_pow`), resp. in
  every such subgroup containing `I_Q` (`decompositionGroup_inf_fixingSubgroup_le_of_notMem`).

Sharp `p`-stability gives `S` a positive lower density bound over `K(μ_p)` (§1.4), so `S ∩ cs(K(μ_p)/K)` is infinite and §3.6 gives
`p^∞ | [K_S^R(p) : K]`. Since `G_{K_𝔭}(p)` is solvable and the hypothesis passes to finite
`L ⊆ K_S^R(p)` (§1.3), it suffices to realize each class of `H¹(G_{K_𝔭}, ℤ/p)`, unramified if
`𝔭 ∉ S`, by a global class over some such `L`; Thm. 5.9 with `T = {𝔭} ∪ R ∪ (S_p ∖ S)` does this,
with the classes at `R` set to `0` and those at `T ∖ S` unramified.

*Needs:* §§3.1, 3.5–3.6; §1.3; §0.3.

**Checks.**

- `S` all primes, `R = ∅`: `S` is persistent for every extension, and (A_p) is
  `K_S(p)_𝔭 = K_𝔭(p)` [NSW, Thm. 9.4.3] for the class of `p`-groups.
- Sharpness cannot be weakened to persistence: for an odd prime `p` and `σ ≠ 1`,
  `S = P_{ℚ(μ_p)/ℚ}(σ)` is persistent for `ℚ_S/ℚ` (§1.5, second Check), but no prime of `S` is
  `≡ 1 mod p`, so `ℚ_S(p) = ℚ` [Ivanov 2019, §1] and `ℚ_S(p)_q = ℚ_q ≠ ℚ_q(p)` for `q ∈ S`.

### 3.8 Full local Galois groups

Let `M/K` be finite Galois, `S` a set of primes with `cs(M/K) ⊂~ S`, and `R ⊆ S` finite. For every
prime `𝔭` of `K` and every maximal ideal `Q` of the integral closure of `𝓞_K` in `Ω` above `𝔭`, with
`H = Gal(Ω/K_S^R)`:

- `GaloisRep.decompositionGroup Q ⊓ H = ⊥` when `𝔭 ∈ S ∖ R`, so `K^R_{S,𝔭} = K̄_𝔭` and the
  decomposition group of `G_{K,S}^R` at `𝔭` is `G_{K_𝔭}`
  (`decompositionGroup_inf_fixingSubgroup_eq_bot`);
- `GaloisRep.decompositionGroup Q ⊓ H = GaloisRep.inertiaGroup Q` when `𝔭 ∉ S`, so
  `K^R_{S,𝔭} = K_𝔭^{nr}` (`decompositionGroup_inf_fixingSubgroup_eq_inertiaGroup`);
- `GaloisRep.decompositionGroup Q ≤ H` when `𝔭 ∈ R`.

By §1.5, `S_L` is persistent, hence sharply `p`-stable, for `K_S^R/L` for every prime `p` and every
finite `L ⊆ K_S^R`, so by (A) the field `F = K^R_{S,𝔭}` has no cyclic extension of prime degree
(unramified, when `𝔭 ∉ S`). Its absolute Galois group is prosolvable, being a closed subgroup of
`G_{K_𝔭}`, so it is trivial (resp. equal to inertia). This is the full realization of [Ivanov
2017, Rem. 3.11(iii)] for sets almost containing `cs(M/K)`. Ivanov conjectures that `K_S` realizes
the full local Galois group at every prime of `S` for every stable `S` [Ivanov 2017, Rem. 3.11];
no target here asks for it.

*Needs:* §3.7; §1.5; ArithmeticGaloisRepresentations §2.1; Tau Ceti
`TauCeti.LocalFieldsRamification.isSolvable_algEquiv`.

**Checks.**

- `S = cs(ℚ(i)/ℚ)`, the primes `≡ 1 mod 4`, `R = ∅`: the decomposition group of `G_{ℚ,S}` at
  `5` is all of `G_{ℚ_5}`, and at `3` it is the procyclic unramified quotient.

## Layer 4: Riemann's existence theorem and cohomological dimension

### 4.1 Riemann's existence theorem

Let `T ⊇ S ⊇ R` with `R` finite.

- [Ivanov 2016, Thm. 5.1(B_p)] If `S` is sharply `p`-stable for `K_S^R(p)/K`, the natural map
  `(∗_{𝔭 ∈ R(K_S^R(p))} G_𝔭(p)) ∗ (∗_{𝔭 ∈ (T∖S)(K_S^R(p))} I_𝔭(p)) → Gal(K_T(p)/K_S^R(p))` is an
  isomorphism, where `G_𝔭(p) = Gal(K_𝔭(p)/K_𝔭)` and `I_𝔭(p) = Gal(K_𝔭(p)/K_𝔭^{nr}(p))`.
- [Ivanov 2016, Thm. 5.1(B)] If `S` is sharply `p`-stable for `K_S^R/K` and `K'_T(p)` is the
  maximal pro-`p` subextension of `K_T/K_S^R`, the natural map
  `(∗_{𝔭 ∈ R(K_S^R)} G_𝔭(p)) ∗ (∗_{𝔭 ∈ (T∖S)(K_S^R)} I'_𝔭(p)) → Gal(K'_T(p)/K_S^R)` is an
  isomorphism, where `I'_𝔭(p)` is the Galois group of the maximal pro-`p` extension of
  `K^R_{S,𝔭}`.

For (B_p), one first reduces to `T ⊇ S_p`: `Gal(K_T(p)/K_S^R(p))` is the quotient of
`Gal(K_{T∪S_p}(p)/K_S^R(p))` by the closed normal subgroup generated by the inertia groups above
`S_p ∖ T`, and the free product for `T` is the corresponding quotient of the one for `T ∪ S_p`
[Ivanov 2016, proof of Thm. 5.1(B_p)]. The free products are those of ProfiniteCohomology §14.1 over the spaces of primes of
ArithmeticGaloisDuality §R02.3.1a. By the isomorphism criterion of ProfiniteCohomology §14.3 it is
enough to show that the map is bijective on `H¹(−, ℤ/p)` and injective on `H²(−, ℤ/p)`; the
cohomology of the free product is computed by ProfiniteCohomology §14.2. On `H¹` it is injective because the map is surjective, and surjective by Thm. 5.9 in
the limit over finite `L ⊆ K_S^R(p)` and finite `T₁ ⊆ T ∖ S` containing `S_p ∖ S` (which lies in
`T` after the reduction), together with
(A_p), which identifies `H¹(I_{K_𝔭}, ℤ/p)^{Gal}` with `H¹(I_𝔭(p), ℤ/p)` for `𝔭 ∈ T ∖ S`. On `H²` it
is injective by Prop. 5.11 in the limit. (B) follows from (B_p) over the fields `L₀` of Lemma 2.7,
passing to the limit.

*Needs:* §§3.5, 3.7; §1.3; ArithmeticGaloisDuality §R02.3.1a; ProfiniteCohomology §§14.1–14.3;
ClassFieldTheory Layer 5.

**Checks.**

- `S` of density one: `S` is persistent for every extension with persisting field `K`, and
  (B_p) is [NSW, Thm. 10.5.8].

### 4.2 Cohomological dimension

[Ivanov 2016, Thm. 5.1(C_p), (C)] Let `R ⊆ S` with `R` finite, and suppose `p` odd or `K` totally
imaginary. If `S` is sharply `p`-stable for `K_S^R(p)/K`, then
`cd G_{K,S}^R(p) = scd G_{K,S}^R(p) = 2`; if `S` is sharply `p`-stable for `K_S^R/K`, then
`cd_p G_{K,S}^R = scd_p G_{K,S}^R = 2` (`cohomologicalDimensionAt_galoisGroupSplitAt`).

The bound `cd ≤ 2` for `R = ∅`: with `V = S_p ∖ S`, `cd G_{K,S∪V}(p) ≤ cd_p G_{K,S∪V} ≤ 2` by
Neumann's theorem (ArithmeticGaloisDuality §R02.4.4a) and ArithmeticGaloisDuality §R02.4.4;
`Gal(K_{S∪V}(p)/K_S(p))` is the free product of the inertia groups at `V` by §4.1, so the
Hochschild–Serre spectral sequence degenerates and, with Shapiro's lemma, the Poitou–Tate sequence for `S ∪ V` and the snake lemma, `H³(G_{K,S}(p), ℤ/p) = 0`. Unlike the
proof of [NSW, Thm. 10.5.10], `Ш²(K_{S∪V}/K, S ∪ V; ℤ/p)` need not vanish; one divides it out of
`H²(G_{K,S∪V}(p))`. The remaining statements follow [NSW, Thm. 10.5.10, Cor. 10.5.11].

*Needs:* §4.1; ArithmeticGaloisDuality §§R02.2.1, R02.4.3–R02.4.4, R02.4.4a; ProfiniteCohomology
Layers 7 and 11; ProfiniteProPGroups Layer 6.

**Checks.**

- `S` of density one: (C_p) and (C) are [NSW, Thm. 10.5.10, Cor. 10.5.11].
- For an odd prime `p`, `σ ≠ 1` and `S = P_{ℚ(μ_p)/ℚ}(σ)`, `G_{ℚ,S}(p) = 1` (§3.7, Checks): the
  sharpness hypothesis is not removable.

### 4.3 `Ш²` with constant coefficients outside `S_p`

[Ivanov 2016, Prop. 5.13] Let `p` be prime and `r > 0`.

- (i) [Ivanov 2013, Prop. 4.34] If `S` is strongly `p`-stable with `p`-stabilizing field `L₀` for
  `K_{S∪S_p}/K`, and `p` is odd or `L₀` totally imaginary, then `Ш²(K_S/L; ℤ/pʳ) = 0` for every
  finite `L` between `L₀` and `K_S` outside the special case `(L, pʳ, S ∪ S_∞)` (Conventions).
- (ii) If `p` is odd or `K_S` is totally imaginary, `𝓛 ⊆ K_S` is normal over `K`, `S` is sharply
  `p`-stable for `𝓛/K` and for `K_S/K`, and `p^∞ | [𝓛 : K]`, then `lim_{L} Ш²(K_S/L; ℤ/pʳ) = 0`
  over finite `L ⊆ 𝓛`. Ivanov assumes sharp `p`-stability for `𝓛/K` only, but the proof below
  applies §§3.7, 4.1 and 4.2 to `K_S`, which needs it for `K_S/K`; for `𝓛 = K_S` the two agree.

With `V = S_p ∖ S` and `K'_{S∪V}(p)` the maximal pro-`p` subextension of `K_{S∪V}/K_S`, Neumann's
theorem (ArithmeticGaloisDuality §R02.4.4a) identifies `Ш²` of `K_{S∪V}/L` with that of
`K'_{S∪V}(p)/L`, and the comparison with `Ш²(K_S/L)` uses two facts, stated here with proofs because their source [Ivanov 2013, Lemma 4.23,
Cor. 4.24] is a thesis:

- for `𝔭 ∈ V`, the decomposition group of `Gal(K'_{S∪V}(p)/K_S)` at a prime above `𝔭` is the Galois
  group `I'_𝔭(p)` of the maximal pro-`p` extension of `K_{S,𝔭}`, by §4.1(B) with `T = S ∪ V` and
  `R = ∅`: the factors `I'_𝔭(p)` of the free product inject, so they are the decomposition groups;
- `cd_p I'_𝔭(p) ≤ 1`, because `K_{S,𝔭} ⊇ K_𝔭^{nr}(p)` by Thm. 5.1(A), so `p^∞` divides the local
  degree and the `p`-part of the Brauer group of every finite extension of `K_{S,𝔭}` vanishes.

Then `Gal(K'_{S∪V}(p)/K_S)` has `cd_p ≤ 1` by §4.1 and ProfiniteCohomology §14.2, and the
Hochschild–Serre sequence over `G_{L,S}`, whose `cd_p` is `2` by §4.2, reduces (i) to §2.5 and (ii)
to Prop. 5.11. For `S` of density one, (ii) is not in [NSW].

*Needs:* §§2.5, 3.5, 3.7, 4.1–4.2; ArithmeticGaloisDuality §§R02.2.1, R02.4.4a; ClassFieldTheory
Layer 5; ProfiniteCohomology Layer 7 and ProfiniteCohomology §14.2.

## Downstream consumers

The anabelian geometry of `G_{K,S}` for stable `S` [Ivanov 2017; Shimizu 2022] consumes Layer 1
(stable, persistent and sharply stable sets and their exceptional sets), §3.7 and §3.8 (the local
fields of `K_S` at primes of `S`, which let the decomposition groups be recognized inside
`G_{K,S}`), §4.1 (Riemann's existence theorem, which controls the inertia groups outside `S`) and
§4.2 (the cohomological dimension used in the local recognition). Arithmetic consumers of
Grunwald–Wang or Riemann existence for sets of density less than one use Layers 3 and 4 in place of
the density-one statements of [NSW, Ch. IX–X].

## Scope and ownership

This roadmap owns:

- almost inclusion of sets of primes, the splitting counts `P_m(L/K)`, the transfer formula for
  densities of pull-backs as an identity of prime sums, and the densities of pull-backs of
  Chebotarev sets;
- stabilizing and persisting fields, stable, persistent, sharply `p`-stable and strongly `p`-stable
  sets, the exceptional sets `E_sharp` and `E_strong`, and the examples of Layer 1;
- Shafarevich–Tate groups `Шⁱ(𝓛/L, T; A)` along possibly infinite Galois extensions with possibly
  infinite `T`, `H¹_*`, and the Hasse principles, finiteness and uniform bounds of Layer 2;
- the Grunwald–Wang cokernel along a tower, the Grunwald–Wang theorems for stable sets, embedding
  problems with kernel `𝔽_p[G]ⁿ`, the fields `K_S^R`, the realization of local extensions and full
  local Galois groups of Layer 3;
- Riemann's existence theorem, the cohomological dimension of `G_{K,S}^R` and the `Ш²` theorem of
  Layer 4, for stable sets.

Nothing in Mathlib or Tau Ceti defines stable sets, Shafarevich–Tate groups for infinite sets of
places along infinite extensions, or `K_S^R`, and no other roadmap specifies them.

It does not own:

- **Dirichlet densities and their bounds**: Mathlib's `NumberField.Set.HasDirichletDensity` and
  the [ArithmeticDirichletSeries](../../Completed/ArithmeticDirichletSeries/README.md) roadmap,
  implemented in Tau Ceti.
- **The Chebotarev density theorem** and the densities of Frobenius sets: the
  [Chebotarev](../../Completed/Chebotarev/README.md) roadmap, implemented in Tau Ceti.
- **`G_{K,S}`, `Шⁱ_S`, Poitou–Tate duality for possibly infinite `S`, `cd_p G_{K,S} ≤ 2`, the
  power-kernel computation and the classical Grunwald–Wang theorem**:
  [ArithmeticGaloisDuality](../ArithmeticGaloisDuality/README.md) §§R02.3.1, R02.3.4,
  R02.4.2–R02.4.4 and R02.4.6.
- **Decomposition and inertia groups of `G_K`** at primes of `K̄`, and their identification with
  local Galois groups: [ArithmeticGaloisRepresentations](../ArithmeticGaloisRepresentations/README.md)
  §2.1.
- **Embedding problems** for profinite groups and their proper solutions: the
  [profinite pro-`p` groups roadmap](../../Completed/ProfiniteProPGroups/README.md), Layer 5.
- **The splitting of primes and Frobenius elements** in finite extensions: the
  [NumberFieldArithmetic](../../Completed/NumberFieldArithmetic/README.md) roadmap, Layers 1–2.
- **Local and global class field theory**, ray class fields and the principal ideal theorem:
  [ClassFieldTheory](../ClassFieldTheory/README.md).
- **Profinite cohomology**, cohomological dimension and pro-`p` groups:
  [ProfiniteCohomology](../ProfiniteCohomology/README.md) and the
  [profinite pro-`p` groups roadmap](../../Completed/ProfiniteProPGroups/README.md).
- **The recognition of decomposition groups** inside `G_{K,S}` and the anabelian theorems for
  stable sets: the anabelian roadmaps that consume this one.
- **General tools the proofs use**: the localization defect [NSW, Lemma 9.2.2] for possibly
  infinite `S`, spaces of primes of infinite extensions and free products of local groups over
  them, and Neumann's theorem: ArithmeticGaloisDuality §§R02.4.5c, R02.3.1a and R02.4.4a; free
  products of profinite groups over a profinite space, their cohomology and the `H¹`/`H²`
  isomorphism criterion for pro-`p` groups: ProfiniteCohomology Layer 14.
- **Ivanov's variants** with `S` not containing the archimedean places, the `K(π,1)` property
  [Ivanov 2016, §6], and the realization theorem of [Ivanov 2019, Thm. 1.1] for densities of
  Frobenius classes.

## Exact supplier contracts

### From ArithmeticDirichletSeries and Chebotarev, implemented in Tau Ceti

- `NumberField.Set.IsLowerDirichletDensityBound S δ`, `IsUpperDirichletDensityBound S δ`
  (`TauCeti/NumberTheory/NumberField/DirichletDensityBounds.lean`), `primeIdealZetaSum`,
  `primeIdealZetaSum_eq_mul_of_card_fiber`, `primeIdealZetaSum_le_mul_of_encard_fiber_le`,
  `HasDirichletDensity.zero_of_encard_fiber_le`, `hasDirichletDensity_contraction`,
  `TauCeti.hasDirichletDensity_higherDegreePrimes`.
- `NumberField.Chebotarev.frobeniusPrimeSet K L C` and `hasDirichletDensity_frobeniusPrimeSet`
  (density `#C / #Gal(L/K)`), `hasDirichletDensity_splitCompletely`,
  `hasDirichletDensity_setOf_ncard_primesOver_eq_finrank`.
- `IsDedekindDomain.HeightOneSpectrum.primesAbove R B S`, `under_surjective`, `under_under`
  (`TauCeti/RingTheory/DedekindDomain/PrimesAbove.lean`).

### From ArithmeticGaloisDuality

- §R02.3.1: `RestrictedRamification.maxUnramifiedOutside` and `galoisGroupS` for a possibly
  infinite set of places containing the archimedean ones; `K_S/K` Galois; `F_S = K_S` for finite
  `F ⊆ K_S`; monotonicity in `S`.
- §R02.3.4: `H¹(Gal(F(μ_{pʳ})/F), μ_{pʳ})` is `0` outside the dyadic case where `−1` acts, and `ℤ/2`
  in it [NSW, Prop. 9.1.6].
- §R02.4.2: `Pʳ_S(K, M)` and `Шʳ_S(K, M) = ker βʳ` for possibly infinite `S`.
- §R02.4.3: Poitou–Tate duality for possibly infinite `S` and finite `M` of order invertible in
  `R_{K,S}`: finiteness and perfect pairing of `Ш¹_S(K, M)` and `Ш²_S(K, M^D)`, and the nine-term
  sequence.
- §R02.3.1a: the profinite spaces of primes `T(𝓛)` of a Galois extension `𝓛/K` and of its
  one-point compactifications, continuous sections, the continuous families of decomposition and
  inertia groups, and the notion of `Gal(𝓜/𝓛)` being their free product [NSW, Defs. 10.1.8–10.1.9].
- §R02.4.4: `cd_p G_{K,S} ≤ 2` for `S ⊇ S_p` when `p` is odd or `K` is totally imaginary.
- §R02.4.4a: Neumann's theorem [NSW, Thm. 10.4.2 (i)–(ii)] and its consequences [NSW,
  Cors. 10.4.4, 10.4.8].
- §R02.4.5c: the exact sequence
  `0 → Ш¹_S(K, A^D) → Ш¹_S(K, S ∖ T; A^D) → coker(H¹(G_S, A) → ∏_{v∈T} H¹(K_v, A))^∨ → 0` for
  possibly infinite `S`, finite `T ⊆ S` and `#A` a unit in `R_{K,S}` [NSW, Lemma 9.2.2].
- §R02.4.6: Grunwald–Wang for finite `S` with its exact dyadic obstruction.
- §R02.2.1: the Hochschild–Serre spectral sequence for profinite groups and discrete modules.

### From ArithmeticGaloisRepresentations

- §2.1: `GaloisRep.decompositionGroup Q` and `GaloisRep.inertiaGroup Q` for maximal ideals `Q` of
  the integral closure of `𝓞_F` in `F̄`, conjugation, `I_Q ≤ D_Q`, `D_Q/I_Q ≅ Gal(k̄_Q/k_v)`, the
  identification of `D_Q` with `G_{F_v}` through `F̄_v = F_v · ι(F̄)`, and agreement with the
  finite-level decomposition groups.

### From NumberFieldArithmetic

- Layer 1: the splitting dictionary: for finite `L/K`, a prime of `K` has `[L : K]` primes above it
  exactly when `e = f = 1` at each of them, and for Galois `L/K` exactly when its decomposition
  groups are trivial (§0.2).
- Layer 2: Frobenius elements `IsArithFrobAt` at unramified primes of finite Galois extensions,
  their conjugacy across a fibre and their compatibility with restriction (§0.4).

### From ClassFieldTheory

- Layer 5: the local invariant `inv : Br(K_𝔭) ≅ ℚ/ℤ` and its multiplication by the local degree
  under restriction.
- §13.1: ray class fields with `Gal ≅` ray class group, and the principal ideal theorem
  `isPrincipal_map_hilbertClassField`.

### From ProfiniteCohomology and the profinite pro-`p` groups roadmap

- ProfiniteCohomology Layers 4–7, 9 and 11: colimits, long exact sequences, inflation, restriction
  and corestriction, Shapiro's lemma, Kummer theory, `cd_p` and `scd_p`
  (`TauCeti.cohomologicalDimensionAt`, `TauCeti.strictCohomologicalDimensionAt`).
- ProfiniteCohomology Layer 14: bundles of pro-`c` groups over a profinite space and their free
  pro-`c` products (§14.1); `Hⁿ(∗G_x, A) ≅ ⊕'_x Hⁿ(G_x, A)` for `n ≥ 2`, the exact sequence in
  degree one, and `cd_p`, `scd_p` of a free product (§14.2); a homomorphism of pro-`p` groups that
  is bijective on `H¹(−, ℤ/p)` and injective on `H²(−, ℤ/p)` is an isomorphism (§14.3).
- ProfiniteProPGroups Layers 1, 3, 5 and 6: supernatural orders, the maximal pro-`p` quotient,
  embedding problems for profinite groups with proper (surjective) solutions, and `cd_p` of
  pro-`p` groups tested on `𝔽_p` (`cd_p_le_iff_elementaryAbelian_of_isProP`).

### From Mathlib and the rest of Tau Ceti

- `NumberField.of_module_finite`, `IntermediateField`, `IsGalois`, `IsPrimitiveRoot`,
  `IsConj`, `ConjClasses`, `MulAction.stabilizer`, `Ideal.under`, the infinite Galois
  correspondence.
- Tau Ceti's `TauCeti.LocalFieldsRamification.isSolvable_algEquiv`: finite Galois extensions of
  nonarchimedean local fields have solvable Galois groups.

## References

- A. Ivanov, *Stable sets of primes in number fields*, Algebra Number Theory **10** (2016), no. 1,
  1–36 — Conv. 2.1, Lemmas 2.2–2.3, Defs. 2.4–2.5, Lemmas 2.6–2.7, Prop. 2.8, §3 (Def. 3.1–Ex. 3.12,
  §3D), §4 (Thm. 4.1–Rem. 4.13), §5 (Thm. 5.1–Prop. 5.13).
- A. Ivanov, *On a generalization of the Neukirch–Uchida theorem*, Mosc. Math. J. **17** (2017),
  no. 3, 371–383 — Rem. 3.11 (full local realization).
- A. Ivanov, *Densities of primes and realization of local extensions*, Trans. Amer. Math. Soc.
  **371** (2019), no. 1, 83–103 (read as arXiv:1309.7853v2) — §1 (the example
  `ℚ_S(p) = ℚ` for `S = P_{ℚ(μ_p)/ℚ}(σ)`).
- R. Shimizu, *The Neukirch–Uchida theorem with restricted ramification*, J. reine angew. Math.
  **785** (2022), 187–217 — Lemma 4.1 (densities of subsets of `cs(L/K)`).
- J. Neukirch, A. Schmidt, K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Grundlehren 323,
  Springer, 2008 — Prop. 1.6.15; Defs. 4.3.1–4.3.5, 4.3.13, Thm. 4.3.14, Cor. 4.3.15; Defs. 9.1.2, 9.1.5,
  9.1.7, Props. 9.1.6, 9.1.9; Lemma 9.2.2, Thms. 9.2.3, 9.2.7, 9.2.8, Prop. 9.2.9, Thm. 9.4.3;
  §10.1 (Defs. 10.1.8–10.1.9); Def. 10.4.1, Thm. 10.4.2, Cors. 10.4.4, 10.4.8; Thms. 10.5.1,
  10.5.8, 10.5.10, Cor. 10.5.11; Cor. 10.7.7.
- A. Ivanov, *Arithmetic and anabelian theorems for stable sets in number fields*, Ph.D. thesis,
  Universität Heidelberg, 2013 — Lemma 4.23, Cor. 4.24, Prop. 4.34, cited by [Ivanov 2016]; the statements used are proved in §4.3.
- K. Wingberg, *On Čebotarev sets*, Math. Res. Lett. **13** (2006), 179–197 — Prop. 2.1, cited by
  [Ivanov 2016, Prop. 3.3] and replaced in §0.4 by an elementary argument.
- J.-P. Serre, *Sur les groupes de congruence des variétés abéliennes*, Izv. Akad. Nauk SSSR Ser.
  Mat. **28** (1964), 3–20 — §2 (`H¹_*`).
- U. Jannsen, *Galoismoduln mit Hasse-Prinzip*, J. reine angew. Math. **337** (1982), 154–158.
