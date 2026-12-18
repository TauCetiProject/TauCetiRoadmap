# Roadmap: Rank selection, P-partitions, binomial posets, promotion and evacuation

**Summary.** This roadmap builds the enumerative theory of finite and locally finite partially
ordered sets in the second half of Chapter 3 of Stanley's *Enumerative Combinatorics*, volume 1:
the zeta polynomial of an arbitrary finite poset, rank selection and the flag vectors of graded
posets, the generating functions of P-partitions in one variable per element, binomial posets
with their reduced incidence algebras, and promotion and evacuation of linear extensions.

The first main theorem is the reciprocity theorem for P-partitions. Let `P` be a finite poset with
`p` elements and `γ` an injective labelling of its elements by natural numbers. A
`(P, γ)`-partition is an order-preserving map `f : P → ℕ` with `f(s) < f(t)` whenever `s < t` and
`γ(s) > γ(t)`. The power series `F_(P,γ) = Σ_f ∏_t x_t^(f(t))` in variables indexed by `P` is the
expansion of a rational function, the sum over the linear extensions of `P` of explicit fractions
with denominators `∏ (1 − monomial)`, and if `γ̄` is the labelling with the reverse relative
order, then `x_P · F_(P,γ̄)(x) = (−1)^p F_(P,γ)(1/x)` as rational functions, with
`x_P = ∏_t x_t`. Specialized, it gives `Ω_(P,γ̄)(m) = (−1)^p Ω_(P,γ)(−m)` for the order
polynomial `Ω_(P,γ)(m)`, the number of `(P, γ)`-partitions with values below `m`. For the natural
labelling, `Ω_P(−m)` vanishes for `1 ≤ m ≤ ℓ(P)`, and `Ω_P(−ℓ − m) = (−1)^p Ω_P(m)` for all `m`
exactly when all maximal chains of `P` have the same length.

The second is the generating-function calculus of binomial posets. A binomial poset is a locally
finite graded poset with a least element and an infinite chain in which any two intervals of the
same length `n` have the same number `B(n)` of maximal chains. Its incidence functions whose value
on `[s, t]` depends only on the length form a subalgebra, and over any commutative `ℚ`-algebra
`K` the map `f ↦ Σ_n f(n) xⁿ / B(n)` is an isomorphism of this subalgebra onto `K⟦x⟧`. The
natural numbers, the finite subsets of an infinite set and the finite-dimensional subspaces of an
infinite-dimensional vector space over `F_q` give ordinary, exponential and Eulerian generating
functions, with `B(n) = 1`, `n!` and `[n]_q!`. As an application, the number `f_(n,k)(q)` of
permutations of `n` letters whose descents are exactly the multiples of `k`, counted by `q` to the
number of inversions, satisfies
`Σ_(n≥1) (−1)^(⌊(n−1)/k⌋) f_(n,k)(q) xⁿ/[n]_q! = (Σ_(n≥1) xⁿ/[n]_q!) (Σ_(n≥0) x^(kn)/[kn]_q!)⁻¹`
with `q` an indeterminate.

The third is Schützenberger's theorem on promotion `∂` and evacuation `ε` of the linear
extensions of a `p`-element poset: `ε² = 1`, `∂^p = ε ε*` with `ε*` the dual evacuation, and
`∂ ε = ε ∂⁻¹`. Evacuation of standard Young tableaux is the case of the poset of cells of a
diagram.

The roadmap builds on EulerianPosetsAndCdIndex, which supplies the chain counts and the zeta
polynomial of a pair of elements, the flag vectors, and the Eulerian theory; on
SymmetricFunctions §5.2, which supplies `(P, γ)`-partitions, linear extensions and the fundamental
lemma; on MobiusFunctionsOfLattices, which supplies the flag h-vector of a distributive lattice;
on PermutationStatistics, which supplies descents, inversions and q-multinomial coefficients; on
GradedPosetsAndGeometricLattices and MatricesOverFiniteFields, which supply gradings, the
dimension grading of subspace lattices and the counts of chains of subspaces over a finite field;
and on QuasipolynomialsAndEhrhartTheory, which supplies the inversion of the variables and the
polynomial-generating-function lemma. Its evacuation is compared with that of
RepresentationTheory/SchurWeyl §7.2.

Layer 1 defines Stanley's zeta polynomial, rank-selected subposets with the maximal-chain and
Möbius descriptions of the flag vectors, label words of linear extensions, and the flag vectors
of the subspace lattice. Layer 2 builds the multivariate generating function of
`(P, γ)`-partitions, its specializations, reciprocity, and the chain conditions read off the order
polynomial. Layer 3 builds binomial posets, their examples, the reduced incidence algebra, the
enumeration of chains, and rank-selected Möbius functions with the permutation counts they give.
Layer 4 builds the operators `τ_i`, promotion and evacuation, and the comparison with tableau
evacuation.

## Conventions

- *Posets and incidence algebras.* Mathlib's `IncidenceAlgebra`, with `IncidenceAlgebra.zeta`
  and `IncidenceAlgebra.mu`, on a partial order with a `LocallyFiniteOrder` instance; `[s, t]` is
  `Set.Icc s t`. `c_k(a, b)` is the number of chains of length `k` from `a` to `b` of
  EulerianPosetsAndCdIndex §1.1 and `Z(a, b; x)` its zeta polynomial of a pair. For a finite poset
  `P`, `P̂ = WithBot (WithTop P)` adjoins a new least element `0̂` and a new greatest element `1̂`.
  A *maximal chain* of a poset `Q` is an element of Mathlib's `Flag Q`, and `ℓ(Q)` is the length of
  `Q`, Mathlib's `Order.krullDim Q`.
- *Gradings.* A graded poset carries a `GradeMinOrder ℕ` instance, `ρ = grade ℕ`, as in
  GradedPosetsAndGeometricLattices §1.1: `ρ` rises by one along each cover and vanishes on minimal
  elements. In Layers 1 and 2 a finite poset in which *all maximal chains have the same length* is
  called *uniformly graded*; no instance is assumed for it. The lattice `Submodule F V` of a
  finite-dimensional vector space is graded by `Module.finrank` as in
  GradedPosetsAndGeometricLattices §1.4.
- *Flag vectors.* `α(S)` and `β(S)` are the flag f- and h-vectors of a finite bounded graded poset
  of EulerianPosetsAndCdIndex §1.2: `α(S)` counts the chains whose set of grades is exactly `S`.
  `[n − 1] = {1, …, n − 1}` and sets of ranks are read in Stanley's indexing.
- *Words and descents.* A word of length `n` is `u : Fin n → α` over a linear order. Its descent
  set `Des(u)`, `des(u)` and `maj(u)` are those of PermutationStatistics §1.1: zero-indexed, `j` is
  a descent when `j + 1 < n` and `u(j + 1) < u(j)`; Stanley's descent set `D(u) ⊆ [n − 1]` is the
  image of `Des(u)` under `j ↦ j + 1`. The *comajor index* is
  `comaj(u) = Σ_(j ∈ Des(u)) (n − 1 − j)`. Inversions `inv` are those of PermutationStatistics §1.2,
  and `β_n(S)` is the number of permutations of `Fin n` with Stanley descent set `S`
  (PermutationStatistics §2.1).
- *q-analogues.* `[n]_q! = [1]_q [2]_q ⋯ [n]_q` with `[m]_q = 1 + q + ⋯ + q^(m−1)` is Tau Ceti's
  `TauCeti.qFactorial`, the Gaussian binomial coefficient `[n k]_q` is Tau Ceti's
  `TauCeti.gaussianBinomial`, and the q-multinomial coefficient is that of PermutationStatistics
  §5.1. For `S = {a_1 < ⋯ < a_k} ⊆ [n − 1]`,
  `c(n, S)` is the composition `(a_1, a_2 − a_1, …, n − a_k)`.
- *Linear extensions.* A linear extension of a finite poset `P` with `p` elements is a bijection
  `w : Fin p → P` with `w(i) < w(j)` only if `i < j`, as in SymmetricFunctions §5.2; `LinExt P` is
  the finite type of them and `e(P)` its cardinality. The elements of Mathlib's open PR #46603
  (`Fintype.linearExtensions`, bijections `σ : P ≃ Fin p` with `a < b → σ a < σ b`) are the
  inverses `w⁻¹`.
- *Labellings and P-partitions.* A labelling is an injective `γ : P → ℕ`. A `(P, γ)`-partition is
  that of SymmetricFunctions §5.2: `f : P → ℕ` with `f(s) ≤ f(t)` for `s < t`, and `f(s) < f(t)`
  if moreover `γ(s) > γ(t)`. The labelling is *natural* when `γ` is strictly monotone (then the
  `(P, γ)`-partitions are the monotone maps) and *dual natural* when `γ` is strictly antitone
  (then they are the strictly monotone maps). The *complementary labelling* is
  `γ̄(t) = #{s : γ(s) > γ(t)}`. **Dictionary with [EC1, §3.15].** Stanley's `(P, ω)`-partitions are
  order-reversing. They are exactly the `(Pᵒᵈ, ω̄)`-partitions here, and every statement of
  [EC1, §3.15] about `(P, ω)` is read as the statement here about `(Pᵒᵈ, ω̄)`. Under this
  dictionary `ω` is natural (dual natural) on `P` exactly when `ω̄` is natural (dual natural) on
  `Pᵒᵈ`, his linear extensions `w` of `P` are the reversed words of the linear extensions of `Pᵒᵈ`,
  his label
  word `ω ∘ w` becomes the reverse-complement of the label word here, and his `maj` becomes
  `comaj`; his `des` and his `δ(t)` (longest chain upward from `t`) become `des` and
  `Order.height t` here. Natural numbers start at `0`: Stanley's counts of maps into
  `[m] = {1, …, m}` are counts of maps into `{0, …, m − 1}` here.
- *Inversion of the variables.* `F(1/x)` for a rational function `F` in variables indexed by a
  finite type is the involution `invVars` (`x_t ↦ x_t⁻¹`) of QuasipolynomialsAndEhrhartTheory §1.1
  on the field `FractionRing (MvPolynomial P ℚ)`; `reflect` is Mathlib's `Polynomial.reflect`.
- *Operators on linear extensions* are composed as functions, `(φ ∘ ψ)(w) = φ(ψ(w))`. Stanley
  writes them on the right, so his `∂ε` is `ε ∘ ∂` here.

## Layer 1: zeta polynomials, rank selection and label words

### 1.1 Stanley's zeta polynomial

For a finite poset `P` with `p` elements let `b_i = c_i(0̂, 1̂)` computed in `P̂`, and define
Stanley's zeta polynomial
`Z(P, x) = Σ_(k < p) b_(k+2) ((x − 2) choose k)` in `ℚ[x]`, with `(y choose k)` the binomial
polynomial `Ring.choose`. Prove that `b_(k+2)` is the number of chains of `P` with `k + 1`
elements, and that `Z(P, x) = 0` exactly when `P` is empty. Prove [EC1, Prop. 3.12.1]:

- for every natural `n ≥ 2`, `Z(P, n)` is the number of multichains `t_1 ≤ ⋯ ≤ t_(n−1)` of `P`,
  that is, of monotone maps `Fin (n − 1) → P` (3.51);
- the forward differences satisfy `(Δ^i Z(P, ·))(2) = b_(i+2)` for every `i` (Mathlib `fwdDiff`
  with step `1`);
- for nonempty `P`, `Z(P, x)` has degree `ℓ(P)` and leading coefficient `b_(ℓ+2) / ℓ!`;
- `Z(P, 2) = p`;
- `Z(P, 1) = 1 + μ_(P̂)(0̂, 1̂)`, and `Z(P, 1) = Σ_C (−1)^(#C − 1)` over the nonempty chains `C`
  of `P`, the Euler characteristic of the order complex of `P`;
- if `P` has a least and a greatest element, then `Z(P, x) = Z(⊥, ⊤; x)` of
  EulerianPosetsAndCdIndex §1.1; consequently, with `ζ` regarded as a unit of the incidence algebra
  over `ℚ` with inverse `μ`, `Z(P, n) = ζ^n(⊥, ⊤)` for every integer `n`, `Z(P, −1) = μ(⊥, ⊤)`,
  `Z(P, 1) = 1`, and `Z(P, 0) = 0` when `⊥ ≠ ⊤`;
- `Z(B_d, x) = x^d` for the boolean algebra `B_d = Finset (Fin d)` [EC1, Example 3.12.2];
- if `P` is simplicial in the sense of EulerianPosetsAndCdIndex §2.6, with `W_i` the number of
  `t` such that `[⊥, t]` is a boolean algebra of rank `i`, then `Z(P, x) = Σ_i W_i (x − 1)^i`
  and `Z(P, x + 1) = Σ_i W_i x^i` [EC1, Prop. 3.16.2].

*Route.* For `n ≥ 2`, a multichain of `n − 1` elements is a chain `C` of `P` with multiplicities;
with `#C = k + 1` there are `(n − 2 choose k)` of them. The value at `1` evaluates
`((x − 2) choose k)` at `x = 1` as `(−1)^k`, and Hall's theorem (EulerianPosetsAndCdIndex §1.1,
`m = 1`) in `P̂` gives the Möbius form. For bounded `P`, both polynomials take the value
`ζ^n(⊥, ⊤)` at every natural `n ≥ 2` (for `Z(⊥, ⊤; ·)` by EulerianPosetsAndCdIndex §1.1), and
`Polynomial.eq_of_infinite_eval_eq` identifies them. The simplicial forms are the count of
EulerianPosetsAndCdIndex §2.6 for every natural `m` and the same identity principle.

*Source:* EC1 §3.12, Prop. 3.12.1, Example 3.12.2, Prop. 3.16.2; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/ZetaPolynomial.lean`.

*Needs:* EulerianPosetsAndCdIndex §1.1, §2.6; Mathlib `Ring.choose`, `fwdDiff`, `WithBot`,
`WithTop`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_mul_zeta`, `IncidenceAlgebra.zeta_mul_mu`,
`Polynomial.eq_of_infinite_eval_eq`, `Order.krullDim`.

**Checks.**

- `P` a point: `Z(P, x) = 1`. The pair polynomial `Z(0̂, 1̂; x) = x + (x choose 2)` of `P̂` is the
  plausible wrong object: its value at `2` is `3 ≠ #P = 1`.
- `P` a two-element antichain: `Z(P, x) = 2`, and `Z(P, 1) = 2 = 1 + μ_(P̂)(0̂, 1̂)`, while the
  number of monotone maps `Fin 0 → P` is `1`: (3.51) fails at `n = 1`.
- `P` empty: `Z(P, x) = 0`.
- `Z(B_3, x) = x³`. The chain `a < b < c` has `b_2 = 3`, `b_3 = 3`, `b_4 = 1`, so
  `Z = 3 + 3(x − 2) + ((x − 2) choose 2)`, with `Z(2) = 3`, `Z(3) = 6` (multichains of two
  elements), degree `2 = ℓ`, and `Z(1) = 1 = 1 + μ_(P̂)(0̂, 1̂)` (`P̂` is a chain of five elements).
- The digon complex (`0̂`, two atoms, two elements above both atoms) is simplicial with
  `W = (1, 2, 2)`: `Z = 2x² − 2x + 1` and `Z(2) = 5 = #P`.

### 1.2 Rank-selected subposets and the flag vectors

Let `P` be finite, bounded and graded of rank `n`. For a finite set `S` of naturals, the
rank-selected subposet `P_S` is the subtype `{t : P // ρ(t) ∈ S}` with the induced order. Prove:

- for `S ⊆ {0, …, n}`, `α(S)` is the number of maximal chains of `P_S`, Stanley's definition of the
  flag f-vector; and `α(S) = 0` when `S` has an element larger than `n`;
- `α(S) = Σ_(T ⊆ S) β(T)` for every finite `S` (3.53), and uniqueness: if `γ` is any integer
  function on finite sets with `α(T) = Σ_(U ⊆ T) γ(U)` for every `T ⊆ S`, then `γ(S) = β(S)`;
- for `S ⊆ {0, …, n}`, `α(S) = α(S ∩ [n − 1])`, and `β(S) = 0` unless `S ⊆ [n − 1]`;
- for `S ⊆ [n − 1]`, `β(S) = −(−1)^(#S) μ(0̂, 1̂)`, the Möbius function computed in
  `\widehat{P_S}` (3.54); the case `S = [n − 1]` is the computation in the route of
  MobiusFunctionsOfLattices §6.2.

*Route.* A maximal chain of `P_S` meets every rank in `S ∩ {0, …, n}`: between two consecutive
elements, or above the largest, a saturated chain of `P` passes through each intermediate rank.
(3.53) and uniqueness are Möbius inversion on the boolean lattice of subsets of `S`
(`Finset.sum_powerset_neg_one_pow_card`). The elements `⊥` and `⊤` are the only ones of grades `0`
and `n`, which gives the restriction. For (3.54), the chains of `\widehat{P_S}` from `0̂` to `1̂`
are the chains of `P` with grade set inside `S` with `0̂`, `1̂` added; Hall's theorem
(EulerianPosetsAndCdIndex §1.1 at `m = 1`) gives `μ(0̂, 1̂) = Σ_(T ⊆ S) (−1)^(#T + 1) α(T)`.

*Source:* EC1 §3.13, (3.52)–(3.54); Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/RankSelection.lean`.

*Needs:* EulerianPosetsAndCdIndex §1.1, §1.2; GradedPosetsAndGeometricLattices §1.1; Mathlib
`Flag`, `GradeMinOrder`, `Finset.sum_powerset_neg_one_pow_card`, `IncidenceAlgebra.mu`.

**Checks.**

- `B_3`: `β({1}) = 2`, `β({1, 2}) = 1`. At `S = {1, 2}`, `\widehat{P_S}` is the face poset of a
  hexagon, with `μ(0̂, 1̂) = −1 + 6 − 6 = −1` by Hall's theorem, and `−(−1)² · (−1) = 1`.
- The three-element chain (rank `2`): `β({1}) = 0`, and `P_({1})` has one maximal chain, `α = 1`.
- The two-element chain (rank `1`) and `S = {2}`: `α(S) = 0` and `β(S) = −1`; the vanishing of `β`
  outside `[n − 1]` needs `S ⊆ {0, …, n}`, because the definition counts chains with grade set
  exactly `S`.

### 1.3 Label words of linear extensions

For a finite poset `P` with `p` elements and a labelling `γ`, the label word of `w ∈ LinExt P`
is `γ ∘ w`. For `γ : P ≃ Fin p` define the Jordan–Hölder set `L(P, γ)` as the finite set of
permutations `γ ∘ w` of `Fin p`, `w ∈ LinExt P`. Prove `#L(P, γ) = e(P)`; that
`Des(γ̄ ∘ w) = {0, …, p − 2} \ Des(γ ∘ w)` for every injective `γ`; that `γ̄` is dual natural
when `γ` is natural; that `L(P, γ̄)` is the image of `L(P, γ)` under `u ↦ (p − 1 − u(·))` when
`γ : P ≃ Fin p`; and [EC1, Cor. 3.13.2]: for the boolean algebra `B_n = Finset (Fin n)` graded by
cardinality and `S ⊆ [n − 1]`, `β(S) = β_n(S)`.

*Route.* The last statement is MobiusFunctionsOfLattices §6.3 for the antichain on `Fin n`, whose
lower sets are all subsets: the order isomorphism `LowerSet (Fin n) ≃o Finset (Fin n)` (antichain
order) preserves grades, hence flag vectors, and the linear extensions of an antichain are all
permutations.

*Source:* EC1 §3.13 p. 336, §3.15 p. 346; Axiom `EnumerativeCombinatorics/Poset/JordanHolderSet.lean`,
`EnumerativeCombinatorics/PPartition/Reciprocity.lean`.

*Needs:* SymmetricFunctions §5.2; MobiusFunctionsOfLattices §6.3; PermutationStatistics §1.1,
§2.1; EulerianPosetsAndCdIndex §1.2; Mathlib `LowerSet`, `Equiv.Perm`.

**Checks.**

- The chain `s < t` with `γ(s) = 0`, `γ(t) = 1`: one linear extension, word `0 1`, no descent;
  with `γ̄` the word is `1 0`, descent set `{0}`.
- The three-element antichain: `#L = 6`; `β_(B_3)({1}) = 2`, from the permutations `1 0 2` and
  `2 0 1` (zero-indexed one-line notation) with descent set `{0}`.

### 1.4 The flag vectors of the subspace lattice

Let `F` be a finite field with `Q` elements and grade `Submodule F (Fin n → F)` by dimension
(GradedPosetsAndGeometricLattices §1.4). Prove, for `S ⊆ [n − 1]`:

- `α(S)` is the number of partial flags of `F^n` of type `c(n, S)`, hence the q-multinomial
  coefficient of `c(n, S)` at `q = Q` (MatricesOverFiniteFields §1.3); in particular `α([n − 1])`,
  the number of maximal chains, is `[n]_Q!` (MatricesOverFiniteFields §1.2);
- [EC1, Thm. 3.13.3]: `β(S) = Σ Q^(inv w)` over the permutations of `Fin n` with Stanley descent
  set `S`.

*Route.* A chain with grade set exactly `S = {a_1 < ⋯ < a_k}` is a strictly increasing chain of
subspaces of dimensions `a_1, …, a_k`, which is a partial flag of type `c(n, S)` (all parts
positive). Theorem 3.13.3 follows from (2.20) of SieveMethodsAndRookTheory §1.4,
`Σ_(D(w) ⊆ T) q^(inv w) = [n; c(n, T)]_q`, evaluated at `q = Q`, by inclusion–exclusion over
`T ⊆ S` (§1.2).

*Source:* EC1 Thm. 3.13.3; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/RankSelection.lean`.

*Needs:* §1.2; GradedPosetsAndGeometricLattices §1.4; MatricesOverFiniteFields §§1.2–1.3;
SieveMethodsAndRookTheory §1.4; PermutationStatistics §1.1, §1.2, §5.1;
EulerianPosetsAndCdIndex §1.2.

**Checks.**

- `n = 2`, `S = {1}`: `α = Q + 1`, `β = Q` (the permutation `1 0`).
- `n = 3`, `S = {1}`: `β = Q + Q²` (permutations `1 0 2`, `2 0 1`); at `Q = 1` this is
  `β_(B_3)({1}) = 2`.

## Layer 2: `(P, γ)`-partitions in variables indexed by `P`

Throughout this layer `P` is finite with `p` elements and `γ` is a labelling.

### 2.1 The generating function and its expansion

Define `F_(P,γ) = Σ_f x^f` in `MvPowerSeries P R` over a commutative semiring `R`, the sum over the
`(P, γ)`-partitions, by its coefficients (`1` at a `(P, γ)`-partition, `0` elsewhere). For
`w ∈ LinExt P` let `s_i = x_(w(i)) x_(w(i+1)) ⋯ x_(w(p−1))` (so `s_0 = x_P`, `s_p = 1`), and set
`N_w = ∏_(j ∈ Des(γ ∘ w)) s_(j+1)` and `D_w = ∏_(i < p) (1 − s_i)`. Let `F_w` be the generating
function of the `(w, γ)`-partitions of the chain `w(0) < ⋯ < w(p − 1)` (SymmetricFunctions
§5.2). Prove Lemma 3.15.4, `F_w · D_w = N_w`, over every commutative ring `R`, and Theorem 3.15.5:
`D_w` is a unit and `F_(P,γ) = Σ_(w ∈ LinExt P) N_w D_w⁻¹`, equivalently, with denominators
cleared, `F_(P,γ) ∏_w D_w = Σ_w N_w ∏_(w′ ≠ w) D_(w′)`. Prove that `F_(P,γ)` depends on `γ` only
through its relative order, that for natural `γ` it is the generating function of the monotone
maps and for dual natural `γ` that of the strictly monotone maps.

*Route.* The `(w, γ)`-partitions are `f(w(k)) = #{j ∈ Des(γ ∘ w) : j < k} + Σ_(i ≤ k) a_i` with
`a_i ≥ 0`, so `x^f = N_w ∏_i s_i^(a_i)`. Sum with the fundamental lemma of SymmetricFunctions
§5.2.

*Source:* EC1 Def. 3.15.1, Lemmas 3.15.3–3.15.4, Thm. 3.15.5; Axiom
`EnumerativeCombinatorics/PPartition/GeneratingFunction.lean`.

*Needs:* SymmetricFunctions §5.2; Mathlib `MvPowerSeries`, `MvPowerSeries.invOfUnit`,
`MvPolynomial`.

**Checks.**

- The chain `s < t`, natural: `F = 1/((1 − x_t)(1 − x_s x_t))`. With `γ(s) > γ(t)`:
  `F = x_t/((1 − x_t)(1 − x_s x_t))`.
- The antichain `{s, t}`: `F = 1/((1 − x_s)(1 − x_t))`, the sum of the two terms
  `1/((1 − x_t)(1 − x_s x_t))` and `x_s/((1 − x_s)(1 − x_s x_t))` of its linear extensions (for
  `γ(s) < γ(t)`).

### 2.2 Specializations: comajor index, order polynomial, Eulerian polynomial

Define `a(n)`, the number of `(P, γ)`-partitions of `n` (sum of values `n`), the series
`G_(P,γ) = Σ_n a(n) xⁿ` in `ℤ⟦x⟧` and the polynomial `W_(P,γ) = Σ_(w ∈ LinExt P) x^(comaj(γ ∘ w))`.
Prove Theorem 3.15.7: `G_(P,γ) · ∏_(i=1)^p (1 − x^i) = W_(P,γ)`.

Define `Ω_(P,γ)(m)`, the number of `(P, γ)`-partitions with values below `m`, `e_(P,γ)(s)`, the
number of those with image exactly `{0, …, s − 1}`, and the order polynomial
`Ω_(P,γ)(x) = Σ_(s ≤ p) e_(P,γ)(s) (x choose s)` in `ℚ[x]`. Prove
`Ω_(P,γ)(m) = Σ_s e_(P,γ)(s) (m choose s)` for every natural `m`; that for natural `γ`,
`Ω_(P,γ)(m)` is the number of order-preserving maps `P → Fin m`, Mathlib `Nat.card (P →o Fin m)`,
so that `Ω_P := Ω_(P,γ)` for any natural `γ` is Stanley's order polynomial [EC1, §3.12] and does
not depend on `γ`. Define `A_(P,γ) = Σ_(w ∈ LinExt P) x^(1 + des(γ ∘ w))` and prove Theorem 3.15.8:
for `p ≥ 1`, `(Σ_(m ≥ 0) Ω_(P,γ)(m) x^m) (1 − x)^(p+1) = A_(P,γ)` in `ℤ⟦x⟧`.

The route of Theorem 3.15.7 is the specialization `x_t ↦ x` of §2.1: it sends `s_i` to
`x^(p−i)`, `D_w` to `∏_(i=1)^p (1 − x^i)` and `N_w` to `x^(comaj(γ ∘ w))`. For Theorem 3.15.8 the
`(w, γ)`-partitions below `m` are counted by `(m − 1 − des + p choose p)`, whose series is
`x^(1 + des)/(1 − x)^(p+1)`. For natural `γ` the identity is the lattice-point series of
OrderAndChainPolytopes §2.1 (with `Ω(P, 0) = 0`); that roadmap does not treat other labellings.

*Source:* EC1 §3.15.2, Thms. 3.15.7–3.15.8, (3.62)–(3.65); Axiom
`EnumerativeCombinatorics/PPartition/GeneratingFunction.lean`.

*Needs:* §2.1; PermutationStatistics §1.1; Mathlib `PowerSeries`, `MvPowerSeries`,
`Ring.choose`, `OrderHom`.

**Checks.**

- The chain `s < t`, natural: `a(n) = ⌊n/2⌋ + 1`, `W = 1`, `Ω(m) = (m + 1 choose 2)`.
- The two-element antichain: `Ω(m) = m²`, `A = x + x²`, and `Σ m² x^m = (x + x²)/(1 − x)³`.
- Dual natural chain `s < t`: `Ω(m) = (m choose 2)`.
- maj versus comaj: the chain `a < b < c` with `γ = (1, 2, 0)` has the single word `1 2 0`,
  descent set `{1}`, `maj = 2`, `comaj = 1`. Its partitions satisfy `f(a) ≤ f(b) < f(c)`, so the
  least size is `1` and `W = x`, not `x²`.
- `p = 0`: `Ω(m) = 1` for all `m`, `A = x`, and `(1 − x)^1 Σ x^m = 1 ≠ x`: Theorem 3.15.8 needs
  `p ≥ 1`.

### 2.3 Reciprocity

Define `R_(P,γ) = Σ_w N_w / D_w` in the field `K_P = FractionRing (MvPolynomial P ℚ)`. Prove:

- `F_(P,γ)` (over `ℚ`) is rational in the sense of HadamardProductsAndDFiniteSeries §2.3 and its
  value `F_(P,γ).frac` (QuasipolynomialsAndEhrhartTheory §1.1) is `R_(P,γ)`; in particular
  `R_(P,γ) = N/D` for any polynomials `N, D` with `D ≠ 0` and `F_(P,γ) D = N`;
- Lemma 3.15.9: for each `w ∈ LinExt P`, `x_P · N^(γ̄)_w / D_w = (−1)^p N^(γ)_w(1/x) / D_w(1/x)`,
  where `N^(γ)_w` is `N_w` for the labelling `γ`;
- Theorem 3.15.10: `x_P · R_(P,γ̄) = (−1)^p R_(P,γ)(1/x)`;
- (3.67): `W_(P,γ̄) = x^(p choose 2) W_(P,γ)(1/x)`, that is `reflect (p choose 2) W_(P,γ)`, and for
  `p ≥ 1`, `A_(P,γ̄) = reflect (p + 1) A_(P,γ)`;
- Corollary 3.15.12: `Ω_(P,γ̄)(x) = (−1)^p Ω_(P,γ)(−x)`; in particular the number of strictly
  monotone maps `P → Fin m` is `(−1)^p Ω_P(−m)`.

*Route.* The linear extensions are the same for `γ` and `γ̄`, and §1.3 complements their descent
sets; Lemma 3.15.9 is the computation `D_w(1/x) = (−1)^p D_w / ∏_i s_i` with
`∏_(i<p) s_i = x_P ∏_(j < p−1) s_(j+1)`. Corollary 3.15.12 combines Theorem 3.15.8 for `γ` and
`γ̄`, (3.67) and the polynomial-generating-function lemma of QuasipolynomialsAndEhrhartTheory
§1.1 ([EC1, Lemma 3.15.11]): `Σ_(m≥1) Ω_(P,γ)(−m) x^m (1 − x)^(p+1) = (−1)^p x reflect p
A_(P,γ)`, which is `(−1)^p A_(P,γ̄)`; and `Ω_(P,γ̄)(0) = 0` for `p ≥ 1`.

*Source:* EC1 §3.15.3, Lemma 3.15.9, Thm. 3.15.10, (3.67), Cor. 3.15.12; Axiom
`EnumerativeCombinatorics/PPartition/Reciprocity.lean`.

*Needs:* §§1.3, 2.1–2.2; QuasipolynomialsAndEhrhartTheory §1.1;
HadamardProductsAndDFiniteSeries §2.3; Mathlib `FractionRing`, `Polynomial.reflect`,
`Polynomial.eq_of_infinite_eval_eq`.

**Checks.**

- The chain `s < t`, natural: `x_s x_t · x_t/((1 − x_t)(1 − x_s x_t))` equals
  `F(1/x) = x_s x_t²/((1 − x_t)(1 − x_s x_t))`. `Ω_P(m) = (m + 1 choose 2)` and
  `Ω_(P,γ̄)(m) = (m choose 2) = Ω_P(−m)`.
- One point: `x · 1/(1 − x) = −1/(1 − 1/x)`; without the sign, `Ω(m) = m` and `Ω(−m) = −m` would
  disagree with the strict count `m`.
- Empty `P`: `R = 1` and both sides of Theorem 3.15.10 are `1`.

### 2.4 Natural labellings: δ- and λ-chain conditions

Let `γ` be natural, `δ(P) = Σ_t height(t)` (Mathlib `Order.height`, finite here), and
`W_P = W_(P,γ)`. Say that `P` satisfies the *δ-chain condition* when every principal lower set
`Set.Iic t` is uniformly graded, and the *λ-chain condition* when every element lies on a chain of
`ℓ + 1` elements. Prove:

- Corollary 3.15.13: `W_P` is monic of degree `(p choose 2) − δ(P)`;
- the δ-chain condition holds iff `height(t) = height(s) + 1` for every cover `s ⋖ t`, that is
  (GradedPosetsAndGeometricLattices §1.1) iff `P` admits a `GradeMinOrder ℕ` grading;
- Lemma 3.15.15: `f ↦ f + height` maps monotone maps `P → ℕ` injectively into strictly monotone
  maps, and is a bijection onto them iff the δ-chain condition holds;
- Theorem 3.15.16: the δ-chain condition holds iff `reflect ((p choose 2) − δ(P)) W_P = W_P`;
In the remaining statements `P` is nonempty and `ℓ = ℓ(P)`, a natural number.

- uniformly graded posets satisfy the λ-chain condition;
- Lemma 3.15.17: `f ↦ f + height` maps the monotone maps `P → Fin i` injectively into the
  strictly monotone maps `P → Fin (ℓ + i)`; it is onto for `i = 1` iff the λ-chain condition
  holds; it is onto for `i = 1` and `i = 2` iff `P` is uniformly graded; and if
  `P` is uniformly graded it is onto for every `i ≥ 1`;
- Corollary 3.15.18: `Ω_P(−m) = 0` for `1 ≤ m ≤ ℓ`; the λ-chain condition holds iff
  `Ω_P(−ℓ − 1) = (−1)^p`; and the following are equivalent: `P` is uniformly
  graded; `Ω_P(−ℓ − 1) = (−1)^p` and `Ω_P(−ℓ − 2) = (−1)^p Ω_P(2)`;
  `Ω_P(−ℓ − m) = (−1)^p Ω_P(m)` for every integer `m`.

*Source:* EC1 §3.15.4; Axiom `EnumerativeCombinatorics/PPartition/NaturalLabeling.lean`.

*Needs:* §§2.2–2.3; GradedPosetsAndGeometricLattices §1.1; Mathlib `Order.height`,
`Order.krullDim`, `Flag`, `Polynomial.reflect`.

**Checks.**

- The `p`-element chain: `Ω_P(m) = (m + p − 1 choose p)`, zeros at `−1, …, −(p − 1)`,
  `Ω_P(−p) = (−1)^p`, `W_P = 1 = x^((p choose 2) − (p choose 2))`.
- The two-element antichain: `W = 1 + x`, degree `1 = (2 choose 2) − 0`, palindromic.
- `{a < b} ⊔ {c}` fails the λ-chain condition: `ℓ = 1`, `Ω(m) = m (m + 1 choose 2)`,
  `Ω(−2) = −2 ≠ (−1)^3`.

### Dependencies

Layer 1 (§1.3) and SymmetricFunctions §5.2; QuasipolynomialsAndEhrhartTheory §1.1 for §2.3.

## Layer 3: binomial posets

Throughout this layer `P` has an `OrderBot`, a `LocallyFiniteOrder` and a `GradeMinOrder ℕ`
instance, and `ℓ(s, t) = ρ(t) − ρ(s)` for `s ≤ t`. An *n-interval* is an interval with
`ℓ(s, t) = n`.

### 3.1 Binomial posets

`P` is a *binomial poset with factorial function* `B : ℕ → ℕ` when it contains an infinite chain,
`Nonempty (ℕ ↪o P)`, and `Nat.card (Flag [s, t]) = B(ℓ(s, t))` for all `s ≤ t`. Prove:

- *the book's definition.* For a locally finite poset with a least element, the conditions of
  [EC1, Def. 3.18.2] (an infinite chain; every interval `[s, t]` has all maximal chains of
  `ℓ(s, t) + 1` elements; any two n-intervals have the same number of maximal chains) hold iff
  there is a `GradeMinOrder ℕ` structure making `P` binomial with the same `B`; by the uniqueness
  of GradedPosetsAndGeometricLattices §1.1 that grading is `Order.height`, so the notion does not
  depend on the instance;
- *flags of intervals.* For `s ≤ u ≤ t` in any poset, restriction and concatenation are inverse
  bijections between the maximal chains of `[s, t]` through `u` and pairs of maximal chains of
  `[s, u]` and `[u, t]`;
- n-intervals exist for every `n`; `B(0) = B(1) = 1`; `B(n) ≥ 1`; `B` is monotone;
- (3.89): for an n-interval `[s, t]` and `i ≤ n`,
  `#{u ∈ [s, t] : ℓ(s, u) = i} · B(i) · B(n − i) = B(n)`; hence the B-binomial coefficients
  `C_B(n, i) = B(n)/(B(i) B(n − i))` are natural numbers;
- `B(k)^n ∣ B(kn)` for all `k, n`.

*Source:* EC1 Def. 3.18.2, (3.89); Axiom `EnumerativeCombinatorics/IncidenceAlgebra/BinomialPoset.lean`.

*Needs:* GradedPosetsAndGeometricLattices §1.1; Mathlib `Flag`, `GradeMinOrder`,
`LocallyFiniteOrder`, `OrderEmbedding`, `Order.height`.

**Checks.**

- `ℕ × ℕ` with the product order is not binomial: `[(0,0), (1,1)]` and `[(0,0), (2,0)]` both have
  length `2`, with `2` and `1` maximal chains.
- `0̂` below disjoint chains `0̂ < (n, 1) < ⋯ < (n, n)`, one for each `n ≥ 1`, has elements of every
  grade and every interval a chain, but no infinite chain: it is not binomial, so "elements of
  every grade" cannot replace the infinite chain.
- `𝔹` (§3.2), `n = 2`, `i = 1`: `2 · 1 · 1 = 2 = B(2)`.

### 3.2 Examples

Prove that the following are binomial posets:

- (a) `ℕ`, with `B(n) = 1`;
- (b) `𝔹 = Finset α` for an infinite type `α`, graded by cardinality (Mathlib
  `Finset.instGradeMinOrder_nat`), with `B(n) = n!`;
- (c) `𝔹(q)`, the subtype of finite-dimensional subspaces of `ℕ →₀ F` for a finite field `F` with
  `q` elements, graded by `Module.finrank` (the instance is built with the construction from
  covers of GradedPosetsAndGeometricLattices §1.1; the grading of §1.4 there covers only
  finite-dimensional ambient spaces), with every n-interval `[W, U]` order-isomorphic to
  `Submodule F (U ⧸ W)` and hence to `Submodule F (Fin n → F)` (MatricesOverFiniteFields §1.1),
  and `B(n) = [n]_q!` (MatricesOverFiniteFields §1.2);
- (d) the *Segre product* of binomial posets `P_1` and `P_2`, the subtype of `P_1 × P_2` of the
  pairs with equal grades, graded by the common grade, with `B = B_1 B_2`; in particular
  `𝔹 ∗ 𝔹`, the pairs `(S, T)` of finite sets with `#S = #T`, has `B(n) = (n!)²`;
- (f) the *Veronese subposet* `P^(k) = {t : k ∣ ρ(t)}`, `k ≥ 1`, graded by `ρ/k`, with
  `B_k(n) = B(kn)/B(k)^n`; in `P^(k)`, `ℓ_P(s, t) = k ℓ_(P^(k))(s, t)`.

The graph poset of [EC1, Example 3.18.3(e)] is not treated.

*Source:* EC1 Example 3.18.3; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/BinomialPoset.lean`
((c) and (f) only).

*Needs:* §3.1; GradedPosetsAndGeometricLattices §1.1; MatricesOverFiniteFields §§1.1–1.2;
Mathlib `Finset.instGradeMinOrder_nat`, `Finset.instLocallyFiniteOrder`, `Finsupp`, `Submodule`,
`Module.finrank`.

**Checks.**

- Veronese of `𝔹`, `k = 2`: `B_2(1) = 2!/2 = 1`, `B_2(2) = 4!/4 = 6`.
- `𝔹(2)`, `n = 2`, `i = 1` in (3.89): three lines, `3 · 1 · 1 = 3 = [2]_2!`.
- The plain product `𝔹 × 𝔹` is not binomial (the non-example of §3.1 embeds in it); the equal-grade
  condition of the Segre product is needed.

### 3.3 The reduced incidence algebra

For a commutative semiring `K`, an incidence function `f` is *reduced* when `f(s, t) = f(s′, t′)`
whenever `ℓ(s, t) = ℓ(s′, t′)`; for binomial `P` write `f(n)` for its value on n-intervals. Prove
for binomial `P`:

- (3.90): for reduced `f`, `g` over a commutative semiring, `(fg)(n) = Σ_(i ≤ n) C_B(n, i) f(i) g(n − i)`;
- Theorem 3.18.4(a): the reduced functions form a subalgebra `R(P, K)` of the incidence algebra,
  over every commutative semiring; and `ζ` is reduced;
- Theorem 3.18.4(b): over a commutative `ℚ`-algebra `K`, the explicit map
  `φ(f) = Σ_n f(n) xⁿ / B(n)` is a `K`-algebra isomorphism `R(P, K) ≃ₐ[K] K⟦x⟧`;
- Proposition 3.18.5: over a commutative ring, the inverse of an invertible reduced function is
  reduced; in particular `μ` is reduced;
- Example 3.18.7: `Σ_(i ≤ n) C_B(n, i) μ(i) = [n = 0]` in `ℤ`, and over a `ℚ`-algebra
  `Σ_n μ(n) xⁿ/B(n) = (Σ_n xⁿ/B(n))⁻¹`.

*Source:* EC1 §3.18 pp. 367–369, (3.90), Thm. 3.18.4, Prop. 3.18.5, Example 3.18.7; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/BinomialPoset.lean`.

*Needs:* §3.1; Mathlib `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`,
`IncidenceAlgebra.mu_apply`, `Subalgebra`, `PowerSeries`.

**Checks.**

- `𝔹`: `μ(n) = (−1)ⁿ`, from `e^(−x)`; `ℕ`: `μ = 1, −1, 0, 0, …`, from `1 − x`.
- In `ℕ × ℕ` (not binomial) the reduced functions are not closed under multiplication: `ζ²` has
  value `4` on `[(0,0), (1,1)]` and `3` on `[(0,0), (2,0)]`.

### 3.4 Chain enumeration

Let `P` be binomial and `F(x) = Σ_n xⁿ/B(n)` over `ℚ`. For an n-interval, let `Z_n(λ)` be the zeta
polynomial `Z(s, t; λ)` of EulerianPosetsAndCdIndex §1.1 in the finite poset `[s, t]`, `c_k(n)`
its number of chains of length `k` from `s` to `t`, `c(n) = Σ_k c_k(n)`, and `d(n)` the number of
chains from `s` to `t` all of whose steps have length at least `2`. Prove:

- Example 3.18.6: `Σ_n #[s, t] xⁿ/B(n) = F²`;
- Example 3.18.9: `Σ_n c_k(n) xⁿ/B(n) = (F − 1)^k`; for `𝔹`, `c_k(n) = k! S(n, k)` with Mathlib
  `Nat.stirlingSecond`;
- Example 3.18.8: `Σ_n Z_n(λ) xⁿ/B(n) = F^λ` for every integer `λ` (a power of the unit `F`), and
  `Σ_n Z_n(λ) xⁿ/B(n) = Σ_k (λ choose k) (F − 1)^k` for every rational `λ`;
- Example 3.18.10: `Σ_n c(n) xⁿ/B(n) = (2 − F)⁻¹`;
- Example 3.18.11, (3.92): `Σ_n d(n) xⁿ/B(n) = (1 − Σ_(n≥2) xⁿ/B(n))⁻¹`.

*Route.* `c_k(n)` is the value of `(ζ − 1)^k`, `Z_n(λ)` of `ζ^λ` (EulerianPosetsAndCdIndex §1.1),
`c(n)` of `(2 − ζ)⁻¹` and `d(n)` of `(1 − (ζ − 1 − ζ_1))⁻¹` with `ζ_1` the reduced function
supported on 1-intervals; apply `φ` of §3.3.

*Source:* EC1 Examples 3.18.6, 3.18.8–3.18.11; not in Axiom.

*Needs:* §3.3; EulerianPosetsAndCdIndex §1.1; Mathlib `Nat.stirlingSecond`, `PowerSeries`,
`Ring.choose`.

**Checks.**

- `ℕ`: `#[s, t] = n + 1`; `c(n) = 2^(n−1)` for `n ≥ 1` (compositions); `d(n) = 1, 0, 1, 1, 2, 3`
  (Fibonacci `F_(n−1)`).
- `𝔹`: `#[s, t] = 2ⁿ`; `c(n) = 1, 1, 3, 13, 75` (ordered set partitions, `1/(2 − e^x)`);
  `d(n) = 1, 0, 1, 1, 7` (ordered set partitions without singleton blocks, `1/(2 + x − e^x)`).
- `𝔹`, `λ = −1`: `Z_n(−1) = μ(n) = (−1)ⁿ` and `F^(−1) = e^(−x)`.

### 3.5 Rank-selected Möbius functions and permutation enumeration

For `S ⊆ ℕ` and `s ≤ t` let `[s, t]_S = {u ∈ [s, t] : u = s, u = t, or ℓ(s, u) ∈ S}` with the
induced order and `μ_S(s, t)` its Möbius function at `(s, t)`. Prove, for binomial `P` and a
commutative `ℚ`-algebra `K`:

- `μ_S` depends only on `ℓ(s, t)`; write `μ_S(n)`;
- Lemma 3.19.1, (3.94):
  `−Σ_(n≥1) μ_S(n) xⁿ/B(n) = (Σ_(n≥1) xⁿ/B(n)) (1 + Σ_(n ∈ S) μ_S(n) xⁿ/B(n))`;
- for `k ≥ 1`, the Möbius function of the Veronese poset `P^(k)` is `μ_(kℙ)` computed in `P`, with
  `kℙ = {k, 2k, …}`; Lemma 3.19.2, (3.95): `1 + Σ_(n ∈ kℙ) μ_(kℙ)(n) xⁿ/B(n) = (Σ_n x^(kn)/B(kn))⁻¹`;
  Corollary 3.19.3: `−Σ_(n≥1) μ_(kℙ)(n) xⁿ/B(n) = (Σ_(n≥1) xⁿ/B(n)) (Σ_n x^(kn)/B(kn))⁻¹`;
- in `𝔹(q)`, for `n = ℓ(s, t) ≥ 1` and `T = S ∩ [n − 1]`,
  `(−1)^(#T + 1) μ_S(s, t) = Σ q^(inv w)` over the permutations of `Fin n` with Stanley descent set
  `T`;
- Proposition 3.19.4 with `q` an indeterminate: let `f_(n,k)(q) = Σ q^(inv w)` in `ℤ[q]` over the
  permutations of `Fin n` whose Stanley descent set is `{i ∈ [n − 1] : k ∣ i}`; for `k, n ≥ 1`,
  `Σ_(j ≥ 0, kj < n) (−1)^(⌊(n − kj − 1)/k⌋) [n kj]_q f_(n−kj,k)(q) = 1` in `ℤ[q]`; equivalently, in
  `(RatFunc ℚ)⟦x⟧`,
  `Σ_(n≥1) (−1)^(⌊(n−1)/k⌋) f_(n,k)(q) xⁿ/[n]_q! = (Σ_(n≥1) xⁿ/[n]_q!) (Σ_n x^(kn)/[kn]_q!)⁻¹`;
  and its specialization `q = 1`, with `n!` and `(n choose kj)`.

*Route.* The recursion `μ_S(s, t) = −Σ_(u ∈ [s,t]_S, u ≠ t) μ_S(s, u)` is reduced and becomes
(3.94) under `φ`. The `𝔹(q)` statement is §1.2 (3.54) and §1.4 on the interval
`[s, t] ≃o Submodule F (Fin n → F)` (§3.2). For each prime power `q`, Corollary 3.19.3 in `𝔹(q)`
over `GaloisField p e` gives the `ℤ[q]` identity evaluated at `q`; both sides are polynomials,
equal at infinitely many `q`.

*Source:* EC1 §3.19, Lemmas 3.19.1–3.19.2, Cor. 3.19.3, Prop. 3.19.4; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/RankSelectedMoebius.lean`.

*Needs:* §§1.2, 1.4, 3.2–3.3; PermutationStatistics §1.1, §1.2, §5.1; Tau Ceti
`TauCeti.gaussianBinomial`, `TauCeti.qFactorial`; Mathlib `IncidenceAlgebra.mu`, `RatFunc`,
`PowerSeries`, `Polynomial.eq_of_infinite_eval_eq`, `GaloisField`, `GaloisField.card`.

**Checks.**

- `k = 1`: `f_(m,1) = q^(m choose 2)` and the identity is
  `Σ_(i=1)^n (−1)^(i−1) q^(i choose 2) [n i]_q = 1`, Gauss's alternating sum.
- `k = 2`, `n = 3`: `f_(1,2) = f_(2,2) = 1`, `f_(3,2) = q + q²` (`1 3 2`, `2 3 1` in one-line
  notation); `−(q + q²) + [3 2]_q · 1 = 1`.
- `q = 1`, `k = 2`: `f_(n,2)(1) = 1, 1, 2, 5` (alternating permutations), and the series is
  `tanh x + 1 − sech x = x + x²/2 − 2x³/6 − 5x⁴/24 + ⋯`.

### Dependencies

Layer 1 (§§1.2, 1.4); EulerianPosetsAndCdIndex §1.1; GradedPosetsAndGeometricLattices §1.1;
MatricesOverFiniteFields §§1.1–1.2; PermutationStatistics §1.1, §1.2, §5.1.

## Layer 4: promotion and evacuation

Throughout this layer `P` is finite with `p` elements.

### 4.1 The operators `τ_i` and the group `G_p`

For `i < p − 1` let `τ_i` on `LinExt P` exchange the letters in positions `i` and `i + 1` when
they are incomparable and fix the extension otherwise; for `i ≥ p − 1`, `τ_i` is the identity
(Stanley's `τ_(i+1)`). Let `M` be the Coxeter matrix on `Fin (p − 1)` with entry `0` (no
relation) between neighbours `i, i + 1` and `2` otherwise, and `G_p = M.Group` (Mathlib
`CoxeterMatrix.Group`). Prove that each `τ_i` is an involution preserving linear extensions, that
`τ_i` and `τ_j` commute for `|i − j| > 1`, and hence (Mathlib `CoxeterMatrix.IsLiftable`,
`CoxeterSystem.lift`) that `s_i ↦ τ_i` defines a group homomorphism
`G_p →* Equiv.Perm (LinExt P)`.

For elements `τ_0, τ_1, …` of any group define `δ_j = τ_0 τ_1 ⋯ τ_(j−1)`,
`γ_j = δ_j δ_(j−1) ⋯ δ_1` and `γ*_j = ∏_(k=0)^(j−1) τ_(j−1) τ_(j−2) ⋯ τ_k`. Prove Lemma 3.20.2: if
`τ_i² = 1` and `τ_i τ_j = τ_j τ_i` for `|i − j| > 1`, then `γ_j² = 1`, `(γ*_j)² = 1`,
`δ_j^(j+1) = γ_j γ*_j` and `δ_j γ_j = γ_j δ_j⁻¹`.

*Source:* EC1 §3.20, (3.101)–(3.102), Lemma 3.20.2; Axiom
`EnumerativeCombinatorics/Poset/Promotion/TauOperator.lean`, `PromotionEvacuation.lean`.

*Needs:* SymmetricFunctions §5.2; Mathlib `CoxeterMatrix`, `CoxeterMatrix.Group`,
`CoxeterMatrix.IsLiftable`, `CoxeterSystem.lift`.

**Checks.**

- A chain: every `τ_i` is the identity. The three-element antichain: `τ_0 τ_1` has order `3` on
  the six extensions.
- `j = 2`: `γ_2 = τ_0 τ_1 τ_0` and `γ*_2 = τ_1 τ_0 τ_1`; in `G_3` they differ (`τ_0 τ_1` has
  infinite order), so Lemma 3.20.2 is proved from the relations (3.101) alone, not the braid
  relation.

### 4.2 Promotion and evacuation

Define promotion `∂` on `LinExt P` by sliding [EC1, §3.20]: for `w` with position function
`f = w⁻¹`, let `t_0 = w(0)` and, while `t_k` is not maximal, `t_(k+1)` the element covering `t_k`
of least position; then `∂w` has position function `f(t_k) ↦` `f(t_(k+1)) − 1` along the chain,
`p − 1` at its last element, and `f(x) − 1` elsewhere. Define evacuation `ε` by promoting, freezing
the element in position `p − 1`, and promoting the remaining elements among themselves, until all
are frozen; and dual evacuation `ε* = (·)* ∘ ε_(Pᵒᵈ) ∘ (·)*`, where `w*` is the reversed word, a
linear extension of `Pᵒᵈ`. Prove:

- `∂` is the word `δ_(p−1)` applied left to right, that is `τ_(p−2) ∘ ⋯ ∘ τ_0`; `ε` is `γ_(p−1)`
  and `ε*` is `γ*_(p−1)`, read left to right; `∂` is a bijection;
- Theorem 3.20.1: `ε ∘ ε = id`, `∂^p = ε* ∘ ε` (Stanley's `∂^p = ε ε*`), and `∂ ∘ ε ∘ ∂ = ε`
  (Stanley's `∂ ε = ε ∂⁻¹`).

*Source:* EC1 §3.20, Thm. 3.20.1; Axiom `EnumerativeCombinatorics/Poset/Promotion/PromotionEvacuation.lean`.

*Needs:* §4.1.

**Checks.**

- The antichain on `p` elements: `∂` is the cyclic shift of the word, `ε` its reversal, and
  `∂^p = id = ε* ∘ ε`.
- `P = {a < c, b}`: the extensions `abc`, `acb`, `bac`; `∂` by sliding and as `τ_1 ∘ τ_0` is the
  3-cycle `abc ↦ bac ↦ acb ↦ abc`; `ε = τ_0 ∘ τ_1 ∘ τ_0` and `ε* = τ_1 ∘ τ_0 ∘ τ_1` both fix
  `abc`, and `∂³(abc) = abc`.

### 4.3 Evacuation of standard Young tableaux

For a Young diagram `λ` with `n` cells, order the cells componentwise (the order of `ℕ × ℕ`
restricted to `λ.cells`). Prove that `T ↦ T⁻¹` (the inverse of `T : λ.cells ≃ Fin n`) is a
bijection from `TauCeti.StandardYoungTableau λ` onto `LinExt λ.cells`, using Tau Ceti's
`TauCeti.StandardYoungTableau.strictMono_toTableau`; that under it promotion `∂` is
Schützenberger's promotion (remove the entry `0`, slide the empty cell outward by jeu de taquin,
enter `n − 1` in the vacated cell, subtract `1` from all entries); and that the evacuation of
standard tableaux of RepresentationTheory/SchurWeyl §7.2 is the poset evacuation `ε`. Deduce
from Theorem 3.20.1 that tableau evacuation is an involution.

*Source:* EC1 §3.20; EC2 Prop. A1.2.9; Axiom
`EnumerativeCombinatorics/YoungTableau/Evacuation/PosetEvacuation.lean`, `DeltaOperator.lean`.

*Needs:* §4.2; RepresentationTheory/SchurWeyl §7.2; Tau Ceti `TauCeti.StandardYoungTableau`,
`TauCeti.StandardYoungTableau.strictMono_toTableau`.

**Checks.**

- `λ = (2, 1)`: the cell poset has `(0,0)` below `(0,1)` and `(1,0)`; the tableaux `0 1 / 2` and
  `0 2 / 1` are the two extensions, `ε = τ_0 ∘ τ_1 ∘ τ_0 = τ_1` exchanges them, and the tableau
  evacuation of `0 1 / 2` is `0 2 / 1`.

## Worked examples

- **The two-element antichain `{s, t}`.** `Z = 2` (§1.1); its lower sets form `B_2` with
  `β({1}) = 1` (§1.3); `F = 1/((1 − x_s)(1 − x_t))`, `W = 1 + x`, `Ω(m) = m²`, `A = x + x²`
  (§§2.1–2.2); its complementary labelling gives the same counts, and `Ω(−m) = m²` (§2.3); `∂` swaps
  the two extensions, `ε` too, and `∂² = id` (§4.2).

## Scope and ownership

This roadmap owns: Stanley's zeta polynomial of an arbitrary finite poset; rank-selected
subposets with the maximal-chain and Möbius descriptions of the flag vectors; Jordan–Hölder sets
and Cor. 3.13.2; the flag vectors of the subspace lattice (EC1 Thm. 3.13.3);
`(P, γ)`-partitions in variables indexed by `P` with Thms. 3.15.5, 3.15.7, 3.15.8, the order
polynomial for arbitrary labellings, reciprocity and the δ- and λ-chain conditions (EC1 §3.15);
binomial posets, their examples, reduced incidence algebras, chain enumeration and permutation
enumeration (EC1 §§3.18–3.19); promotion and evacuation of linear extensions with the tableau
comparison (EC1 §3.20).

Left to named roadmaps: chain counts, the pair zeta polynomial, the flag-vector definitions,
Eulerian posets, simplicial posets, the cd-index and the span and affine span of flag h-vectors
belong to EulerianPosetsAndCdIndex (EC1 §§3.16–3.17). R-labelings, Thm. 3.13.1 and Example 3.14.3
belong to MobiusFunctionsOfLattices Layer 6; R-labelings of supersolvable and semimodular
lattices (EC1 Examples 3.14.4–3.14.5) are outside both. `(P, γ)`-partitions, linear extensions,
the fundamental lemma and the quasisymmetric generating function belong to SymmetricFunctions
§§5.2–5.3. The lattice-point form of Thm. 3.15.8 for natural labellings belongs to
OrderAndChainPolytopes §2.1. Gradings, maximal chains and rank-generating functions belong to
GradedPosetsAndGeometricLattices Layer 1, the dimension grading of subspace lattices to its §1.4.
Counts of partial and complete flags over `F_q` belong to MatricesOverFiniteFields §§1.2–1.3,
and EC1 (2.20) to SieveMethodsAndRookTheory §1.4. Descents, inversions, `β_n(S)` and
q-multinomials belong to PermutationStatistics. The inversion of variables and EC1 Lemma 3.15.11
belong to QuasipolynomialsAndEhrhartTheory §1.1. Gaussian coefficients and q-factorials are Tau
Ceti's. Evacuation of standard tableaux belongs to RepresentationTheory/SchurWeyl §7.2. Differential
posets, EC1 §3.21, belong to DifferentialPosets.

Not treated here: the graph poset of EC1 Example 3.18.3(e); EC1's exercises.

## Exact supplier contracts

### From Mathlib

- `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.mu_apply`,
  `IncidenceAlgebra.mu_mul_zeta`, `IncidenceAlgebra.zeta_mul_mu`, `IncidenceAlgebra.algebraRight`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`): 1.1, 1.2, 3.3–3.5.
- `GradeMinOrder`, `grade`, `Finset.instGradeMinOrder_nat` (`Mathlib/Order/Grade.lean`,
  `Mathlib/Data/Finset/Grade.lean`); `Flag` (`Mathlib/Order/Preorder/Chain.lean`);
  `Order.height`, `Order.krullDim`; `OrderEmbedding`; `LowerSet`: Layers 1–3.
- `Ring.choose`, `fwdDiff` (`Mathlib/Algebra/Group/ForwardDiff.lean`), `Polynomial.reflect`
  (`Mathlib/Algebra/Polynomial/Reverse.lean`), `Polynomial.eq_of_infinite_eval_eq`
  (`Mathlib/Algebra/Polynomial/Roots.lean`), `Finset.sum_powerset_neg_one_pow_card`: 1.1–2.4, 3.5.
- `MvPowerSeries`, `MvPowerSeries.invOfUnit`, `PowerSeries`, `MvPolynomial`, `FractionRing`,
  `IsFractionRing.lift`, `RatFunc`: Layers 2–3.
- `Submodule`, `Module.finrank`, `Finsupp`: 1.4, 3.2. `Nat.stirlingSecond`
  (`Mathlib/Combinatorics/Enumerative/Stirling.lean`): 3.4.
- `CoxeterMatrix`, `CoxeterMatrix.Group`, `CoxeterMatrix.IsLiftable`, `CoxeterSystem.lift`
  (`Mathlib/GroupTheory/Coxeter/Matrix.lean`, `Basic.lean`): 4.1.

Mathlib has no zeta polynomial, P-partitions, binomial posets or promotion; open PR #46603
(`Fintype.linearExtensions`) is bridged in the Conventions.

### From Tau Ceti

- `TauCeti.StandardYoungTableau`, `TauCeti.StandardYoungTableau.strictMono_toTableau`
  (`TauCeti/Combinatorics/Young/StandardTableau/Basic.lean`, `Order.lean`): 4.3.
- `TauCeti.gaussianBinomial` (`TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean`),
  `TauCeti.qFactorial` (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`): 3.5.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

Section 1.1 supplies `c_k(a, b)`, the pair zeta polynomial `Z(a, b; x)` with
`Z(a, b; m) = ζ^m(a, b)` and `Z(a, b; −m) = μ^m(a, b)`, and Hall's theorem: 1.1, 1.2, 3.4.
Section 1.2 supplies the flag vectors `α`, `β` of a finite bounded graded poset: 1.2–1.4. Section
2.6 supplies simplicial posets with the count of multichains `Σ_i W_i m^i`: 1.1.

### From TauCetiRoadmap.SymmetricFunctions

Section 5.2 supplies labelled posets, `(P, γ)`-partitions, linear extensions and the fundamental
lemma: 1.3, Layer 2, Layer 4.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

Section 6.3 supplies the flag h-vector of the lattice of lower sets by descent sets of linear
extensions: 1.3.

### From TauCetiRoadmap.GradedPosetsAndGeometricLattices

Section 1.1 supplies gradings, the construction from covers, uniqueness of the grade (as
`Order.height`), the characterization of posets admitting a grading and the length of maximal
chains of intervals in graded posets: 1.2, 2.4, 3.1, 3.2. Section 1.4 supplies the grading of
`Submodule F V` by `Module.finrank`: 1.4.

### From TauCetiRoadmap.MatricesOverFiniteFields

Section 1.1 supplies the order isomorphism of an interval of subspaces with the subspaces of the
quotient; §1.2 the count `[n]_q!` of complete flags of `F_q^n`; §1.3 the count of partial flags of
a given type as a q-multinomial coefficient: 1.4, 3.2, 3.5.

### From TauCetiRoadmap.SieveMethodsAndRookTheory

Section 1.4 supplies EC1 (2.20), `Σ_(D(w) ⊆ S) q^(inv w) = [n; c(n, S)]_q` in `ℤ[q]`: 1.4.

### From TauCetiRoadmap.PermutationStatistics

Section 1.1 supplies `Des`, `des`, `maj` of words; §1.2 inversions; §2.1 `β_n(S)`; §5.1
q-factorials and q-multinomial coefficients with the count of inversions of multiset words: 1.3,
1.4, 2.2, 3.5.

### From TauCetiRoadmap.QuasipolynomialsAndEhrhartTheory

Section 1.1 supplies the involution `invVars` (`x_t ↦ x_t⁻¹`) on
`FractionRing (MvPolynomial σ K)` for a field `K`, the value `frac` of a rational multivariate
series, and EC1 Lemma 3.15.11 in both parts: for a polynomial `f` of degree at most `p` over a
commutative ring, `(Σ_(m≥0) f(m) x^m)(1 − x)^(p+1)` is a polynomial `P` of degree at most `p`,
and `(Σ_(m≥1) f(−m) x^m)(1 − x)^(p+1) = (−1)^p x reflect p P`: 2.3.

### From TauCetiRoadmap.HadamardProductsAndDFiniteSeries

Section 2.3 supplies `MvPowerSeries.IsRational`: 2.3.

### From TauCetiRoadmap.RepresentationTheory.SchurWeyl

Section 7.2 supplies the evacuation of standard tableaux of a straight shape: 4.3.

## Provenance

The table is a reading aid pointing at the Lean 4 formalization by Axiom Math; its definitions
are not prescriptive, and several differ from this roadmap's conventions (order-reversing
P-partitions, bijective labellings, label functions in place of linear extensions, existential
isomorphisms).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `IncidenceAlgebra/ZetaPolynomial.lean`; `Poset/Eulerian/EulerianPoset.lean` (Prop. 3.16.2) |
| 1.2–1.4 | `IncidenceAlgebra/RankSelection.lean`; `Poset/JordanHolderSet.lean` |
| 2.1–2.2 | `PPartition/GeneratingFunction.lean` |
| 2.3 | `PPartition/Reciprocity.lean` |
| 2.4 | `PPartition/NaturalLabeling.lean` |
| 3.1–3.3 | `IncidenceAlgebra/BinomialPoset.lean` |
| 3.5 | `IncidenceAlgebra/RankSelectedMoebius.lean` |
| 4.1–4.2 | `Poset/Promotion/TauOperator.lean`, `Poset/Promotion/PromotionEvacuation.lean` |
| 4.3 | `YoungTableau/Evacuation/PosetEvacuation.lean`, `YoungTableau/Evacuation/DeltaOperator.lean` |

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge University
  Press, 2012: §§3.12–3.20, in particular Prop. 3.12.1, (3.51)–(3.54), Thm. 3.13.3, Cor. 3.13.2,
  Def. 3.15.1–Cor. 3.15.18, Def. 3.18.2–Example 3.18.11, Lemmas 3.19.1–3.19.2, Prop. 3.19.4,
  Thm. 3.20.1, Lemma 3.20.2; (2.20).
- [EC2] R. P. Stanley, *Enumerative Combinatorics, Volume 2*, Cambridge University Press, 1999:
  Prop. A1.2.9.
- R. P. Stanley, *Ordered structures and partitions*, Mem. Amer. Math. Soc. 119 (1972).
- R. P. Stanley, *Binomial posets, Möbius inversion, and permutation enumeration*, J. Combin.
  Theory Ser. A 20 (1976), 336–356.
- R. P. Stanley, *Promotion and evacuation*, Electron. J. Combin. 16(2) (2009), #R9.
- M.-P. Schützenberger, *Promotion des morphismes d'ensembles ordonnés*, Discrete Math. 2 (1972),
  73–94.
- Axiom Math, R. Stanley's *Enumerative Combinatorics* formalized in Lean 4,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
- Page numbers for EC1 refer to the author's version of 15 July 2011 (https://math.mit.edu/~rstan/ec/),
  whose theorem and equation numbers agree with the printed second edition; page numbers for EC2
  refer to the 1999 printing.
