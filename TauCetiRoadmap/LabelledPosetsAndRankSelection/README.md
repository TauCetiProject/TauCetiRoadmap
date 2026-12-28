# Roadmap: Labelled posets, (P, γ)-partitions and rank selection

**Summary.** A labelled poset is a finite poset `P` with `p` elements and an injective labelling
`γ : P → ℕ`. A `(P, γ)`-partition is a map `f : P → ℕ` with `f(s) ≤ f(t)` whenever `s < t`, and
`f(s) < f(t)` when moreover `γ(s) > γ(t)`. SymmetricFunctions defines these notions and decomposes
the set of `(P, γ)`-partitions by linear extensions; this roadmap builds the enumerative theory of
these maps and the companion theory of flag vectors of graded posets, in which permutations counted
by their descent sets play the same role.

The first main theorem counts with that decomposition. A linear extension lists the
elements of `P` as `w(0), …, w(p − 1)` with smaller elements first. Every `(P, γ)`-partition lies
in exactly one cone: there is a unique linear extension `w` along which `f` weakly increases,
strictly at the positions where the label word `γ(w(0)) ⋯ γ(w(p − 1))` descends, and each cone is
a copy of `ℕ^p`. Consequently the series `F_(P,γ) = Σ_f ∏_t x_t^(f(t))` in variables indexed by
the elements of `P` is a sum, over the linear extensions, of explicit fractions with denominators
`∏_i (1 − monomial)`; its principal specialization counts `(P, γ)`-partitions of `n` with the
comajor index of label words in the numerator; and the number `Ω_(P,γ)(m)` of `(P, γ)`-partitions
with values in `{0, …, m − 1}` is a polynomial in `m` whose series has the descent numbers of the
label words in its numerator.

The second is reciprocity. Let `γ̄` be the labelling with the reverse relative order. Then
`x_P · F_(P,γ̄)(x) = (−1)^p F_(P,γ)(1/x)` as rational functions, with `x_P = ∏_t x_t`, and for
every natural `m` the number of `(P, γ̄)`-partitions with values in `{0, …, m − 1}` is
`(−1)^p Ω_(P,γ)(−m)`: the same chain of `m` values on both sides. For a natural labelling (`γ`
increasing), the weakly increasing maps are counted by `Ω_P` and the strictly increasing ones by
`(−1)^p Ω_P(−m)`; `Ω_P(−m)` vanishes for `1 ≤ m ≤ ℓ(P)`, and `Ω_P(−ℓ − m) = (−1)^p Ω_P(m)` for
all `m` exactly when all maximal chains of `P` have the same length.

The third is the description of flag vectors by rank selection. For a finite bounded graded poset
and a set `S` of ranks, the flag f-vector `α(S)` counts the maximal chains of the subposet of
elements with ranks in `S`, the flag h-vector `β(S)` is its subset transform, and
`β(S) = −(−1)^(#S) μ(0̂, 1̂)` for the Möbius function of that subposet with new bounds adjoined.
In the Boolean lattice `β(S)` is the number of permutations of `n` letters with descent set `S`,
and in the lattice of subspaces of `F_Q^n` it is `Σ Q^(inv w)` over the same permutations.

The roadmap builds on WordAndPermutationStatistics, which supplies descents and inversions of
words and permutations; on EulerianPosetsAndCdIndex, which supplies the flag vectors and Hall's
theorem; on MatricesOverFiniteFields, which counts partial flags of subspaces; and on
SymbolicMethodAndCombinatorialClasses, which supplies the substitution `x ↦ 1/x` and the
reciprocity of polynomial generating functions. It feeds
IncidenceAlgebrasAndBinomialPosets, whose permutation enumeration in the Boolean and q-analogue
binomial posets rests on Layer 3.

Layer 1 takes labelled posets, linear extensions and `(P, γ)`-partitions from SymmetricFunctions,
pins the translation from the order-reversing convention, and parametrizes the cone of a linear
extension. Layer 2 builds the
generating functions, their specializations, reciprocity and the chain criteria for natural
labellings. Layer 3 builds rank-selected subposets and the flag vectors of the Boolean and
subspace lattices.

## Conventions

- *Labelled posets.* `P` is a finite partial order (`[PartialOrder P] [Fintype P]`) with
  `p = #P` elements. A *labelling* is an injective `γ : P → ℕ`. It is *natural* when `γ` is
  strictly monotone and *dual natural* when it is strictly antitone. The *complementary labelling*
  is `γ̄(t) = #{s : γ(s) > γ(t)}`; it takes the values `0, …, p − 1` in the reverse of the order of
  `γ`. Every statement depends on `γ` only through its relative order unless it says otherwise.
- *`(P, γ)`-partitions* are those of SymmetricFunctions §5.2, order-preserving: `f : P → ℕ` with
  `f(s) ≤ f(t)` for `s < t`, and `f(s) < f(t)` if moreover `γ(s) > γ(t)`. Natural numbers start at
  `0`, and "values below `m`" means values in `{0, …, m − 1}`, the chain `Fin m` of `m` elements.
- *Translation from the order-reversing convention.* [EC1, §3.15], [Stanley 1972] and
  [Gessel 2016] use a bijective labelling `ω : P → [p]` and order-reversing maps, strict on
  `s < t` with `ω(s) > ω(t)`. To translate, replace the labels by their ranks, pass to the opposite
  poset `Pᵒᵈ` and complement the ranks: Stanley's `(P, ω)`-partitions are exactly the
  `(Pᵒᵈ, ω̄)`-partitions here (§1.1). Passing to `Pᵒᵈ` alone exchanges the strict and weak
  inequalities, already on a two-element chain (Check of §1.1). Under the translation, Stanley's
  linear extensions of `P` are the reversed words of linear extensions of `Pᵒᵈ`, his label word
  becomes the reverse-complement of the label word here, his descent set `D(w) ⊆ [p − 1]` becomes
  `{p − d : d ∈ D(w)}` read with the shift below, so his `des` is `des` here and his `maj` is
  `comaj` here; his `δ(t)`, the longest chain upward from `t`, is `Order.height t` here; his maps
  into `[m] = {1, …, m}` are maps into `Fin m` here. [Gessel 1984] uses the order-preserving
  convention of this roadmap.
- *Linear extensions.* As in SymmetricFunctions §5.2, a linear extension is a bijection
  `w : Fin p ≃ P` with `w(i) < w(j)` only if `i < j`; `LinExt P` is the finite type of them and
  `e(P)` its cardinality. The bijections `P ≃ Fin p` that are monotone are their inverses. The
  *label word* of `w` is `γ ∘ w`.
- *Words and descents.* A word of length `n` is `u : Fin n → α` over a linear order. `Des(u)`,
  `des(u)` and the inversions are those of WordAndPermutationStatistics §§1.1–1.2: zero-indexed,
  `j` is a descent when `j + 1 < n` and `u(j + 1) < u(j)`. The *Stanley descent set*
  `D(u) ⊆ [n − 1] = {1, …, n − 1}` is the image of `Des(u)` under `j ↦ j + 1`. The *comajor index*
  is `comaj(u) = Σ_(j ∈ Des(u)) (n − 1 − j)`.
- *Graded posets and flag vectors.* A graded poset carries a `GradeMinOrder ℕ` instance with
  `ρ = grade ℕ`, as in GradedPosetsAndGeometricLattices §1.1. `α(S)` and `β(S)` are the flag f-
  and h-vectors of a finite bounded graded poset of EulerianPosetsAndCdIndex §1.2: `α(S)` counts
  the chains whose set of grades is exactly `S` (a finite set of naturals), and
  `β(S) = Σ_(T ⊆ S) (−1)^(#(S \ T)) α(T)`. For a finite poset `Q`, `Q̂ = WithBot (WithTop Q)`
  adjoins a new least element `0̂` and a new greatest element `1̂`. A finite poset is *uniformly
  graded* when all its maximal chains (Mathlib `Flag`) have the same number of elements; no
  instance is assumed. `ℓ(P)` is the length of `P`, Mathlib's `Order.krullDim P`.
- *Rational functions.* `K_P = FractionRing (MvPolynomial P ℚ)`, and `F ↦ F(1/x)` is the
  involution `x_t ↦ x_t⁻¹` of SymbolicMethodAndCombinatorialClasses §2.4; `reflect` is Mathlib's
  `Polynomial.reflect`.
- *Counts* are natural numbers via `Finset.card` or `Nat.card`; identities of generating functions
  are identities of formal power series with denominators cleared where division would force a
  field.

## Layer 1: labelled posets and the decomposition by linear extensions

### 1.1 Labelled posets, linear extensions and `(P, γ)`-partitions

Labelled posets, linear extensions and `(P, γ)`-partitions are those of SymmetricFunctions §5.2;
`LinExt P` is the finite type of linear extensions of `P`. Define the complementary labelling `γ̄`.
Prove:

- *Translation.* For an injective `ω : P → ℕ` and `f : P → ℕ`, `f` is order-reversing with
  `f(s) > f(t)` whenever `s < t` and `ω(s) > ω(t)` if and only if `f`, read on `Pᵒᵈ`, is a
  `(Pᵒᵈ, ω̄)`-partition.
- *Label words.* For injective `γ`, `w ↦ γ ∘ w` is injective on `LinExt P`, so the label words
  number `e(P)`; for `γ : P ≃ Fin p` they are permutations of `Fin p` (Stanley's Jordan–Hölder set
  `L(P, γ)`). For every `w`, `Des(γ̄ ∘ w) = {0, …, p − 2} \ Des(γ ∘ w)`; for `γ : P ≃ Fin p`,
  `γ̄ = (p − 1 − ·) ∘ γ`, so the label words of `γ̄` are the complements `u ↦ p − 1 − u(·)` of
  those of `γ`. `γ̄` is dual natural when `γ` is natural and natural when `γ` is dual natural, and
  the complementary labelling of `γ̄` has the relative order of `γ`.
- *Dependence on the labelling.* For injective `γ`, `γ′`, the `(P, γ)`- and `(P, γ′)`-partitions
  coincide if and only if `γ(s) > γ(t) ⇔ γ′(s) > γ′(t)` for every cover `s ⋖ t`. In particular two
  labellings with the same relative order have the same `(P, γ)`-partitions.
- *Natural labellings.* For natural `γ` the `(P, γ)`-partitions are the monotone maps `P → ℕ`;
  for dual natural `γ` they are the strictly monotone maps.

*Source:* EC1 Def. 3.15.1 (p. 341), §3.15.3 (p. 346); Gessel 2016, §2 (p. 2) and p. 12
(equivalent labellings); Gessel 1984 (order-preserving convention); Axiom `IsPOmegaPartition`
(`Definitions.lean`), `isPOmegaPartition_iff` (`Characterizations.lean`).

*Needs:* SymmetricFunctions §5.2; WordAndPermutationStatistics §1.1; Mathlib `OrderDual`, `CovBy`,
`StrictMono`, `StrictAnti`, `Fintype`.

**Checks.**

- *The translation, on the two-element chain `a < b`*, with Stanley's natural labelling
  `ω(a) = 1`, `ω(b) = 2`, and two values. Stanley's `(P, ω)`-partitions are the `f` with
  `f(a) ≥ f(b)`: `(f(a), f(b)) = (0, 0), (1, 0), (1, 1)`. The ranks are `0` at `a` and `1` at `b`;
  in `Pᵒᵈ` the relation is `b < a`, and the complemented ranks are `ω̄(a) = 1`, `ω̄(b) = 0`. The
  pair `b < a` is strict iff `ω̄(b) > ω̄(a)`, which fails, so the `(Pᵒᵈ, ω̄)`-partitions are the
  `f` with `f(b) ≤ f(a)`: the same three maps. Passing to `Pᵒᵈ` without complementing (labels
  `0` at `a`, `1` at `b`) makes the pair strict and leaves only `(1, 0)`. Keeping `P` and the
  labels gives the increasing maps `(0, 0), (0, 1), (1, 1)`: the right count but the wrong set.
- The chain `s < t` with `γ(s) = 0`, `γ(t) = 1`: one linear extension, label word `0 1` with no
  descent; with `γ̄` the word is `1 0`, with descent set `{0}`.
- The two-element antichain: two linear extensions, and both labellings of it are natural.

### 1.2 Cones indexed by linear extensions

For `w ∈ LinExt P`, the `(w, γ)`-partitions are the `(P, γ)`-partitions of the chain
`w(0) < ⋯ < w(p − 1)` carrying the labelling `γ`, and the set of `(P, γ)`-partitions is their
disjoint union over `LinExt P`: the fundamental theorem of P-partitions, SymmetricFunctions §5.2.
The set of `(w, γ)`-partitions is the *cone of `w`*. Prove, for every labelling `γ`:

- *consecutive positions:* `f : P → ℕ` is a `(w, γ)`-partition if and only if
  `f(w(i)) ≤ f(w(i + 1))` for `i + 1 < p`, strictly when `i ∈ Des(γ ∘ w)`;
- *parametrization:* `a ↦ f` with `f(w(k)) = #{j ∈ Des(γ ∘ w) : j < k} + Σ_(i ≤ k) a_i` is a
  bijection from `Fin p → ℕ` onto the `(w, γ)`-partitions; under it
  `Σ_t f(t) = comaj(γ ∘ w) + Σ_i (p − i) a_i`, and, if `p ≥ 1` or `m ≥ 1`, `f` has values below `m`
  exactly when `Σ_i a_i + des(γ ∘ w) + 1 ≤ m`.

The quasisymmetric generating function of a labelled poset and its expansion in fundamental
quasisymmetric functions are SymmetricFunctions §5.2.

*Route.* For `i < k` with `γ(w(i)) > γ(w(k))` the label word descends somewhere between `i` and `k`,
where `f ∘ w` increases strictly; this gives the first statement. For the second, `a_0 = f(w(0))`
and `a_k = f(w(k)) − f(w(k − 1)) − [k − 1 ∈ Des(γ ∘ w)]`; the largest value of `f` is
`f(w(p − 1)) = des(γ ∘ w) + Σ_i a_i`.

*Source:* EC1 Lemma 3.15.3 (p. 342) and Lemma 3.15.4 (p. 343); Stanley 1972, Lemma 6.1; Gessel
2016, §2 (p. 2); Axiom `PPartition/GeneratingFunction.lean`.

*Needs:* §1.1; SymmetricFunctions §5.2; WordAndPermutationStatistics §1.1.

**Checks.**

- `P = {r < s, r < t}` with `γ(r) = 1`, `γ(s) = 0`, `γ(t) = 2`: the linear extensions `r s t` and
  `r t s` have label words `1 0 2` and `1 2 0`, and their cones are `f(r) < f(s) ≤ f(t)` and
  `f(r) ≤ f(t) < f(s)`; in the first, `a` goes to
  `(f(r), f(s), f(t)) = (a_0, a_0 + a_1 + 1, a_0 + a_1 + a_2 + 1)`.
- The cone of the identity extension of the chain `0 < 1 < 2` with labels `2, 1, 0` (all
  descents): `a = 0` gives `f = (0, 1, 2)`, of size `3 = comaj(2 1 0) = 2 + 1`.
- `p = 0`: the one cone consists of the empty map, which has values below `0`, while
  `Σ_i a_i + des + 1 = 1 > 0`; hence the condition on `p` and `m`.

## Layer 2: generating functions

Throughout this layer `γ` is an injective labelling of `P`.

### 2.1 The series in variables indexed by the elements

Define `F_(P,γ) = Σ_f x^f` in `MvPowerSeries P R` over a commutative semiring `R`, the sum over
the `(P, γ)`-partitions, by its coefficients (`1` at a `(P, γ)`-partition, `0` elsewhere), and
`F_w` likewise for the `(w, γ)`-partitions. For `w ∈ LinExt P` let
`s_i = x_(w(i)) x_(w(i+1)) ⋯ x_(w(p−1))` for `i ≤ p` (so `s_0 = x_P`, `s_p = 1`),
`N_w = ∏_(j ∈ Des(γ ∘ w)) s_(j+1)` and `D_w = ∏_(i < p) (1 − s_i)`. Prove, over every commutative
ring `R`:

- `F_w · D_w = N_w` [EC1, Lemma 3.15.4];
- `F_(P,γ) = Σ_(w ∈ LinExt P) F_w`, and, with denominators cleared,
  `F_(P,γ) ∏_w D_w = Σ_w N_w ∏_(w′ ≠ w) D_(w′)`; `D_w` is a unit of `MvPowerSeries P R`, and
  `F_(P,γ) = Σ_w N_w D_w⁻¹` [EC1, Thm. 3.15.5];
- for natural `γ`, `F_(P,γ)` is the series of the monotone maps, and for dual natural `γ` that of
  the strictly monotone maps; `F_(P,γ)` depends on `γ` only through the cover pairs on which it
  descends (§1.1).

*Route.* The cone parametrization of §1.2 gives `x^f = N_w ∏_i s_i^(a_i)`; sum over `a` and over
`w` with the decomposition of SymmetricFunctions §5.2.

*Source:* EC1 Lemma 3.15.4, Thm. 3.15.5 (p. 343); Gessel 2016, §8.5 (p. 15; the series is
Stanley's `F(P, ω)`); Stanley 1972; Axiom `compatGF_mul_compatDen`
(`PPartition/GeneratingFunction.lean`).

*Needs:* §§1.1–1.2; SymmetricFunctions §5.2; WordAndPermutationStatistics §1.1; Mathlib
`MvPowerSeries`, `MvPowerSeries.invOfUnit`, `MvPolynomial`.

**Checks.**

- The chain `s < t`, natural: `F = 1/((1 − x_t)(1 − x_s x_t))`. With `γ(s) > γ(t)`:
  `F = x_t/((1 − x_t)(1 − x_s x_t))`.
- The antichain `{s, t}`: `F = 1/((1 − x_s)(1 − x_t))`, the sum of `1/((1 − x_t)(1 − x_s x_t))`
  and `x_s/((1 − x_s)(1 − x_s x_t))` from the extensions `s t` and `t s` (for `γ(s) < γ(t)`).
- The empty poset: one linear extension, `N = D = 1` and `F = 1`.

### 2.2 Principal specialization, the bounded order polynomial and the Eulerian polynomial

Let `a(n)` be the number of `(P, γ)`-partitions with `Σ_t f(t) = n`,
`W_(P,γ) = Σ_(w ∈ LinExt P) x^(comaj(γ ∘ w))` and `A_(P,γ) = Σ_w x^(1 + des(γ ∘ w))` in `ℤ[x]`.
Prove `(Σ_n a(n) xⁿ) · ∏_(i=1)^p (1 − x^i) = W_(P,γ)` in `ℤ⟦x⟧` [EC1, Thm. 3.15.7, with his
`maj` read as `comaj`].

Let `Ω_(P,γ)(m)` be the number of `(P, γ)`-partitions with values below `m`, `e_(P,γ)(s)` the
number with image exactly `{0, …, s − 1}`, and define the order polynomial
`Ω_(P,γ)(x) = Σ_(s ≤ p) e_(P,γ)(s) (x choose s)` in `ℚ[x]` (Mathlib `Ring.choose`). Prove:

- `Ω_(P,γ)(m)` is the value of the polynomial at every natural `m`; it has degree `p` and
  leading coefficient `e(P)/p!`, and `e_(P,γ)(p) = e(P)`;
- `Ω_(P,γ)(m) = Σ_w ((m − 1 − des(γ ∘ w) + p) choose p)` for every natural `m`, provided `p ≥ 1`
  or `m ≥ 1`, the binomial coefficient read as `0` when `m ≤ des(γ ∘ w)`;
- for natural `γ`, `Ω_(P,γ)(m)` is the number of order-preserving maps `P → Fin m`, Mathlib
  `Nat.card (P →o Fin m)`; this is the order polynomial `Ω_P` of the poset, independent of the
  natural labelling;
- for `p ≥ 1`, `(Σ_(m ≥ 0) Ω_(P,γ)(m) x^m) (1 − x)^(p+1) = A_(P,γ)` in `ℤ⟦x⟧` [EC1, Thm. 3.15.8].

*Route.* Specialize §2.1 at `x_t ↦ x`: `s_i ↦ x^(p−i)`, `D_w ↦ ∏_(i=1)^p (1 − x^i)`,
`N_w ↦ x^(comaj(γ ∘ w))`. For the order polynomial, count each cone with the bound of §1.2;
`Σ_m ((m − 1 − d + p) choose p) x^m = x^(1 + d)/(1 − x)^(p+1)` for `d < p`.

*Source:* EC1 §3.15.2, Thms. 3.15.7–3.15.8, (3.62)–(3.65) (pp. 344–345); Gessel 2016, (2.1)–(2.3)
(p. 3); for natural labellings Ardila, Handbook, §4.3 (arXiv:1409.2562v2, pp. 67–68); Axiom
`PPartition/GeneratingFunction.lean`.

*Needs:* §§1.2, 2.1; WordAndPermutationStatistics §1.1; Mathlib `PowerSeries`, `Ring.choose`,
`OrderHom`.

**Checks.**

- The chain `s < t`, natural: `a(n) = ⌊n/2⌋ + 1`, `W = 1`, `Ω(m) = ((m + 1) choose 2)`,
  `A = x`.
- The two-element antichain: `W = 1 + x`, `Ω(m) = m²`, `A = x + x²`, and
  `Σ m² x^m = (x + x²)/(1 − x)³`.
- `maj` against `comaj`: the chain `a < b < c` with `γ = (1, 2, 0)` has the single word `1 2 0`
  with descent set `{1}`, `maj = 2`, `comaj = 1`. Its partitions satisfy `f(a) ≤ f(b) < f(c)`, so
  the least size is `1` and `W = x`, not `x²`.
- `p = 0`: `Ω(m) = 1` for every `m`, also at `m = 0`, where the sum of binomial
  coefficients above reads `0`; `A = x`, and `(1 − x) Σ_m x^m = 1 ≠ x`: Thm. 3.15.8 needs
  `p ≥ 1`.

### 2.3 Reciprocity

Let `R_(P,γ) = Σ_w N_w / D_w` in `K_P`. Prove:

- `F_(P,γ)` over `ℚ` is rational (HadamardProductsAndDFiniteSeries §2.3), and its value as a
  rational function (SymbolicMethodAndCombinatorialClasses §2.4) is `R_(P,γ)`;
- [EC1, Lemma 3.15.9] for each `w ∈ LinExt P`, with `N_w`, `N̄_w` the numerators for `γ` and `γ̄`:
  `x_P N_w N̄_w = ∏_(i < p) s_i` in `MvPolynomial P ℤ`, and
  `x_P N̄_w / D_w = (−1)^p (N_w / D_w)(1/x)` in `K_P`;
- [EC1, Thm. 3.15.10] `x_P R_(P,γ̄) = (−1)^p R_(P,γ)(1/x)`;
- [EC1, (3.67)] `W_(P,γ̄) = reflect (p choose 2) W_(P,γ)`, and for `p ≥ 1`,
  `A_(P,γ̄) = reflect (p + 1) A_(P,γ)`;
- [EC1, Cor. 3.15.12] for every natural `m`, the number of `(P, γ̄)`-partitions with values below
  `m` is `(−1)^p Ω_(P,γ)(−m)`: both sides use the same chain `Fin m`. Equivalently
  `Ω_(P,γ̄)(x) = (−1)^p Ω_(P,γ)(−x)` in `ℚ[x]`. For natural `γ`: the strictly monotone maps
  `P → Fin m` number `(−1)^p Ω_P(−m)`.

*Route.* The linear extensions are the same for `γ` and `γ̄`, and §1.1 complements their descent
sets, which gives the polynomial identity for `N_w N̄_w` and the reflections of `W` and `A`;
`D_w(1/x) = (−1)^p D_w / ∏_i s_i`. For Cor. 3.15.12 with `p ≥ 1`, apply the polynomial
reciprocity of SymbolicMethodAndCombinatorialClasses §2.4 ([EC1, Lemma 3.15.11]) to `Ω_(P,γ)`, of
degree `p`, whose numerator is `A_(P,γ)` by §2.2:
`(Σ_(m ≥ 1) Ω_(P,γ)(−m) x^m)(1 − x)^(p+1) = (−1)^p x · reflect p A_(P,γ) = (−1)^p reflect (p + 1)
A_(P,γ) = (−1)^p A_(P,γ̄)`, which is `(−1)^p (Σ_(m ≥ 0) Ω_(P,γ̄)(m) x^m)(1 − x)^(p+1)`; the terms
at `m = 0` agree because `Ω_(P,γ̄)(0) = 0`. The case `p = 0` is direct.

*Source:* EC1 §3.15.3, Lemma 3.15.9, Thm. 3.15.10, (3.67) (pp. 346–347), Cor. 3.15.12 (p. 348);
Gessel 2016, §7.1, (7.1) (p. 10); Axiom `PPartition/Reciprocity.lean`.

*Needs:* §§1.1, 2.1–2.2; SymbolicMethodAndCombinatorialClasses §2.4;
HadamardProductsAndDFiniteSeries §2.3; Mathlib `FractionRing`, `Polynomial.reflect`,
`Polynomial.eq_of_infinite_eval_eq`.

**Checks.**

- *Weak against strict on a chain.* The chain `s < t`, natural: the weakly increasing maps into
  `Fin m` number `Ω_P(m) = ((m + 1) choose 2)`, the strictly increasing ones `(m choose 2)`, and
  `Ω_P(−m) = (−m + 1)(−m)/2 = (m choose 2)`. At `m = 2`: three weak maps, one strict map, and
  `Ω_P(−2) = 1`. Counting the strict maps into `Fin (m + 1)` instead would give
  `((m + 1) choose 2) ≠ Ω_P(−m)`.
- The chain `s < t`, natural: `x_s x_t · x_t/((1 − x_t)(1 − x_s x_t))` equals
  `F(1/x) = x_s x_t²/((1 − x_t)(1 − x_s x_t))`.
- One point: `x · 1/(1 − x) = −1/(1 − 1/x)`; without the sign, `Ω(m) = m` and `Ω(−m) = −m`
  would disagree with the strict count `m`.
- The `p`-element antichain: every labelling is natural and dual natural, `Ω(m) = m^p` and
  `(−1)^p Ω(−m) = m^p`.

### 2.4 Natural labellings: the δ- and λ-chain conditions

Let `γ` be natural, `W_P = W_(P,γ)`, `Ω_P = Ω_(P,γ)` and `δ(P) = Σ_t height(t)` (Mathlib
`Order.height`, finite here). `P` satisfies the *δ-chain condition* when every principal lower
set `Set.Iic t` is uniformly graded, and the *λ-chain condition* when every element lies on a
chain of `ℓ(P) + 1` elements. Prove:

- [EC1, Cor. 3.15.13] `W_P` is monic of degree `(p choose 2) − δ(P)`;
- the δ-chain condition holds iff `height(t) = height(s) + 1` for every cover `s ⋖ t`, that is
  (GradedPosetsAndGeometricLattices §1.1) iff `P` admits a `GradeMinOrder ℕ` structure;
- [EC1, Lemma 3.15.15] `f ↦ f + height` maps the monotone maps `P → ℕ` injectively into the
  strictly monotone maps, and onto them iff the δ-chain condition holds;
- [EC1, Thm. 3.15.16] the δ-chain condition holds iff `reflect ((p choose 2) − δ(P)) W_P = W_P`.

In the remaining statements `P` is nonempty and `ℓ = ℓ(P)`.

- Uniformly graded posets satisfy the λ-chain condition.
- [EC1, Lemma 3.15.17] `f ↦ f + height` maps the monotone maps `P → Fin i` injectively into the
  strictly monotone maps `P → Fin (ℓ + i)`; it is onto for `i = 1` iff the λ-chain condition
  holds; it is onto for both `i = 1` and `i = 2` iff `P` is uniformly graded; and if `P` is
  uniformly graded it is onto for every `i ≥ 1`.
- [EC1, Cor. 3.15.18] `Ω_P(−m) = 0` for `1 ≤ m ≤ ℓ`; the λ-chain condition holds iff
  `Ω_P(−ℓ − 1) = (−1)^p`; and the following are equivalent: `P` is uniformly graded;
  `Ω_P(−ℓ − 1) = (−1)^p` and `Ω_P(−ℓ − 2) = (−1)^p Ω_P(2)`; `Ω_P(−ℓ − m) = (−1)^p Ω_P(m)` for
  every integer `m`.

The polytope interpretation of `Ω_P` (order and chain polytopes), with the descent series of
`Ω_P(m + 1)` as a lattice-point series, is OrderAndChainPolytopes Layer 2.

*Source:* EC1 §3.15.4, Cor. 3.15.13–Cor. 3.15.18 (pp. 348–351); Stanley 1972, §§18–19 and
Prop. 19.3; Gessel 2016, §7.1 (p. 10, the uniformly graded case); Axiom
`PPartition/NaturalLabeling.lean`.

*Needs:* §§2.2–2.3; GradedPosetsAndGeometricLattices §1.1; Mathlib `Order.height`,
`Order.krullDim`, `Flag`, `Polynomial.reflect`.

**Checks.**
- Injectivity of `γ` is needed, monotonicity alone does not give it: on the two-element antichain
  the constant labelling `0` is vacuously strictly monotone, both linear extensions have comajor
  index `0`, and `W = 2`, which is neither monic nor of degree `C(2, 2) − 0 = 1`, and `reflect 1 W =
  2X ≠ W` although the δ-chain condition holds.

- The `p`-element chain: `Ω_P(m) = ((m + p − 1) choose p)`, zeros at `−1, …, −(p − 1)`,
  `Ω_P(−p) = (−1)^p`, `W_P = 1`, of degree `(p choose 2) − (p choose 2) = 0`.
- The two-element antichain: `W = 1 + x`, of degree `1 = (2 choose 2) − 0`, palindromic.
- `{a < b} ⊔ {c}` fails the λ-chain condition: `ℓ = 1`, `Ω(m) = m ((m + 1) choose 2)`,
  `Ω(−2) = −2 ≠ (−1)^3`.
- `{a < b < c, d < e < f, d < c}` satisfies the λ-chain condition but is not uniformly graded
  (its maximal chains `a < b < c`, `d < c`, `d < e < f`): `f ↦ f + height` is onto for `i = 1`
  and not for `i = 2`.

### Dependencies

Layer 1; SymmetricFunctions §5.2; WordAndPermutationStatistics §1.1;
SymbolicMethodAndCombinatorialClasses §2.4 and HadamardProductsAndDFiniteSeries §2.3 for §2.3;
GradedPosetsAndGeometricLattices §1.1 for §2.4.

## Layer 3: rank selection

Throughout this layer `P` is finite, bounded and graded of rank `n = ρ(⊤)`.

### 3.1 Rank-selected subposets and the subset transform

For a finite set `S` of naturals, the rank-selected subposet `P_S` is the subtype
`{t : P // ρ(t) ∈ S}` with the induced order. Prove:

- for `S ⊆ {0, …, n}`, `α(S)` is the number of maximal chains of `P_S` (Stanley's definition of the
  flag f-vector);
- (3.53): `α(S) = Σ_(T ⊆ S) β(T)` for every finite `S`, and uniqueness: if `g` is an integer
  function on finite sets with `α(T) = Σ_(U ⊆ T) g(U)` for every `T ⊆ S`, then `g(S) = β(S)`;
- for `S ⊆ {0, …, n}`, `α(S) = α(S ∩ [n − 1])`, and `β(S) = 0` unless `S ⊆ [n − 1]`;
- (3.54), for every finite `S`: `β(S) = −(−1)^(#S) μ(0̂, 1̂)`, the Möbius function computed in
  `P̂_S`, that is `P_S` with a new `0̂` and a new `1̂`.

*Route.* A maximal chain of `P_S` meets every rank in `S ∩ {0, …, n}`: between two consecutive
elements, or below the least or above the largest, a saturated chain of `P` passes through every
intermediate rank (GradedPosetsAndGeometricLattices §1.1). (3.53) and uniqueness are Möbius
inversion on the boolean lattice of subsets of `S` (`Finset.sum_powerset_neg_one_pow_card`). `⊥`
and `⊤` are the only elements of grades `0` and `n`. For (3.54), the chains of `P̂_S`
from `0̂` to `1̂` are the chains of `P` with grade set inside `S` with `0̂` and `1̂` added, and
Hall's theorem (EulerianPosetsAndCdIndex §1.1 at `m = 1`) gives
`μ(0̂, 1̂) = Σ_(T ⊆ S) (−1)^(#T + 1) α(T)`; no condition on `S` is used, since `α(T) = 0` when `T`
has an element above `n`.

*Source:* EC1 §3.13, (3.52)–(3.54) (p. 335); Wachs, §3.4 (p. 63; the rank-selected Möbius
invariant); Gessel 2016, §7.3 (p. 11) and §8.1 (p. 12); Axiom `IncidenceAlgebra/RankSelection.lean`.

*Needs:* EulerianPosetsAndCdIndex §§1.1–1.2; GradedPosetsAndGeometricLattices §1.1; Mathlib
`Flag`, `GradeMinOrder`, `Finset.sum_powerset_neg_one_pow_card`, `IncidenceAlgebra.mu`,
`WithBot`, `WithTop`.

**Checks.**

- `B_3`: `β({1}) = 2`, `β({1, 2}) = 1`. At `S = {1, 2}`, `P_S` consists of the three atoms and the
  three coatoms, and `P̂_S` is `B_3` again: Hall's theorem gives
  `μ(0̂, 1̂) = −1 + 6 − 6 = −1`, and `−(−1)² · (−1) = 1`.
- The three-element chain (rank `2`): `β({1}) = 0`, and `P_({1})` has one maximal chain, `α = 1`.
- Outside `[n − 1]`, on the two-element chain (rank `1`): `S = {0}` gives `β = 1 − 1 = 0` and
  `P̂_S` is a three-element chain with `μ(0̂, 1̂) = 0`; `S = {2}` gives `α(S) = 0`,
  `β(S) = −1`, `P_S = ∅` and `μ(0̂, 1̂) = −1`, with `−(−1)¹ · (−1) = −1`.

### 3.2 The Boolean lattice

Let `B_n = Finset (Fin n)`, graded by cardinality (Mathlib `Finset.instGradeMinOrder_nat`).
Prove [EC1, Cor. 3.13.2]: for `S ⊆ [n − 1]`, `β(S)` is the number `β_n(S)` of permutations of
`Fin n` with Stanley descent set `S` (WordAndPermutationStatistics §2.1); and, with §3.1, the
value `μ(0̂, 1̂)` in `(B_n)_S` with a new `0̂` and a new `1̂` is `−(−1)^(#S) β_n(S)`.

*Route.* MobiusFunctionsOfLattices §6.3 for the antichain on `Fin n`, whose lower sets are all
subsets: the order isomorphism of its lower sets with `B_n` preserves grades, hence flag vectors,
and the linear extensions of an antichain are all permutations, with label word the permutation
itself.

*Source:* EC1 Cor. 3.13.2 (p. 337); Wachs, Example 3.4.3 (p. 63); Axiom
`IncidenceAlgebra/RankSelection.lean`.

*Needs:* §3.1; MobiusFunctionsOfLattices §6.3; GradedPosetsAndGeometricLattices §1.4;
WordAndPermutationStatistics §§1.1, 2.1; Mathlib `LowerSet`, `Finset.instGradeMinOrder_nat`.

**Checks.**

- `n = 3`, `S = {1}`: `β = 2`, from the permutations `1 0 2` and `2 0 1` (zero-indexed one-line
  notation), whose zero-indexed descent set is `{0}`; `α({1}) = 3`, `α(∅) = 1`.
- `n = 3`, `S = {1, 2}`: `β = 1` (only `2 1 0`), matching §3.1's Check.

### 3.3 The subspace lattice

Let `F` be a finite field with `Q` elements and grade `Submodule F (Fin n → F)` by dimension
(GradedPosetsAndGeometricLattices §1.4). Prove, for `S = {a_1 < ⋯ < a_k} ⊆ [n − 1]` with
composition `c(n, S) = (a_1, a_2 − a_1, …, n − a_k)`:

- `α(S)` is the number of partial flags of `F^n` of type `c(n, S)`, hence the Q-multinomial
  coefficient of `c(n, S)` at `q = Q`; in particular `α([n − 1])`, the number of maximal chains,
  is `[n]_Q!`;
- [EC1, Thm. 3.13.3] `β(S) = Σ Q^(inv w)` over the permutations `w` of `Fin n` with Stanley
  descent set `S`, the value at `q = Q` of `β_n(S, q)` of SieveMethodsAndRookTheory §1.4.

*Route.* A chain with grade set exactly `S` is a strictly increasing chain of subspaces of
dimensions `a_1, …, a_k`, a partial flag of type `c(n, S)`; for `n > 0` all parts of `c(n, S)` are positive, and
MatricesOverFiniteFields §1.2 counts them. For `n = 0` the only set is `S = ∅`, the cut-difference
formula gives the composition `(0)`, and both sides are `1`: the one chain `{0}`, the empty
permutation, and `[0]_Q! / [0]_Q! = 1`. Theorem 3.13.3 follows from (2.20) of
SieveMethodsAndRookTheory §1.4, `Σ_(D(w) ⊆ T) q^(inv w) = [n; c(n, T)]_q`, evaluated at `q = Q`,
and inclusion–exclusion over `T ⊆ S` (§3.1).

*Source:* EC1 Thm. 3.13.3 (p. 337); Wachs, Exercise 3.4.7 (pp. 63–64); Axiom
`flagH_submodule_eq_sum` (`IncidenceAlgebra/RankSelection.lean`).

*Needs:* §3.1; GradedPosetsAndGeometricLattices §1.4; MatricesOverFiniteFields §§1.1–1.2;
SieveMethodsAndRookTheory §1.4; WordAndPermutationStatistics §§1.1–1.3.

**Checks.**

- `n = 2`, `S = {1}`: `α = Q + 1` lines, `β = Q` (the permutation `1 0`).
- `n = 3`, `Q = 2`: `α({1}) = 7`, `β({1}) = 6 = 2 + 2²` (permutations `1 0 2`, `2 0 1`, with one
  and two inversions); `α({1, 2}) = 21 = [3]_2!` and `β({1, 2}) = 21 − 7 − 7 + 1 = 8 = 2³` (`2 1 0`).
  At `Q = 1` the values are those of §3.2.

### Dependencies

EulerianPosetsAndCdIndex §§1.1–1.2; GradedPosetsAndGeometricLattices §§1.1, 1.4; §3.2 uses
MobiusFunctionsOfLattices §6.3; §3.3 uses MatricesOverFiniteFields §§1.1–1.2 and
SieveMethodsAndRookTheory §1.4.

## Worked examples

- **The two-element antichain `{s, t}`.** Two linear extensions (§1.1); the constant maps lie in
  the cone of the extension whose word increases (§1.2); `F = 1/((1 − x_s)(1 − x_t))`,
  `W = 1 + x`, `Ω(m) = m²`, `A = x + x²` (§§2.1–2.2); its complementary labelling gives the same
  counts and `Ω(−m) = m²` (§2.3); its lower sets form `B_2` with `β({1}) = 1`, the permutation
  `1 0` (§3.2).
- **Standard Young tableaux.** For a Young diagram `λ` with cells ordered componentwise, the
  standard Young tableaux are the inverses of the linear extensions of the cell poset (Adin and
  Roichman); for
  `λ = (2, 1)` there are two.

## Downstream consumers

- IncidenceAlgebrasAndBinomialPosets uses §§3.1–3.3 for the rank-selected Möbius functions of its
  Boolean and q-analogue binomial posets.

## Scope and ownership

This roadmap owns: the translation of `(P, γ)`-partitions from the order-reversing convention, the
complementary labelling, the dependence of the set of `(P, γ)`-partitions on the labelling, and the
parametrization of the cone of a linear extension (Layer 1); the series of `(P, γ)`-partitions
in variables indexed by the elements, its principal specialization, the order polynomial with
values bounded by a chain for every labelling, the Eulerian polynomial, reciprocity and the chain
criteria for natural labellings (Layer 2); rank-selected subposets, the subset transform of the
flag vectors with (3.54), and the flag vectors of the Boolean and subspace lattices (Layer 3).

Left to named roadmaps: labelled posets, linear extensions, `(P, γ)`-partitions, their
decomposition by linear extensions, the quasisymmetric generating function and its fundamental
expansion to SymmetricFunctions §§5.2–5.3; the order and chain polytopes and the lattice-point form
of the order polynomial, with its descent series, to OrderAndChainPolytopes; Stanley's zeta
polynomial, binomial posets and rank-selected Möbius functions of binomial posets to
IncidenceAlgebrasAndBinomialPosets; promotion and evacuation of linear extensions to
TableauAlgorithms; chain counts, Hall's theorem and the definitions of the flag vectors to
EulerianPosetsAndCdIndex §§1.1–1.2; R-labellings and the flag h-vector of a distributive lattice to
MobiusFunctionsOfLattices Layer 6; gradings and the dimension grading of subspace lattices to
GradedPosetsAndGeometricLattices §§1.1, 1.4; counts of flags of subspaces to
MatricesOverFiniteFields §§1.1–1.2; EC1 (2.20) and `β_n(S, q)` to SieveMethodsAndRookTheory §1.4;
descents, inversions, `β_n(S)` and q-multinomial coefficients to WordAndPermutationStatistics; the
involution `x ↦ 1/x` and the reciprocity of polynomial generating functions to
SymbolicMethodAndCombinatorialClasses §2.4.

## Exact supplier contracts

### From Mathlib

- `Fintype`, `OrderDual`, `CovBy`, `StrictMono`, `StrictAnti`, `OrderHom`: Layer 1, 2.2.
- `MvPowerSeries`, `MvPowerSeries.invOfUnit`, `MvPolynomial`, `PowerSeries`, `FractionRing`,
  `Ring.choose`, `Polynomial.reflect` (`Mathlib/Algebra/Polynomial/Reverse.lean`),
  `Polynomial.eq_of_infinite_eval_eq`: Layer 2.
- `Order.height`, `Order.krullDim`, `Flag` (`Mathlib/Order/Preorder/Chain.lean`): 2.4, 3.1.
- `GradeMinOrder`, `grade`, `Finset.instGradeMinOrder_nat` (`Mathlib/Data/Finset/Grade.lean`),
  `IncidenceAlgebra.mu` (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`), `WithBot`,
  `WithTop`, `LowerSet`, `Finset.sum_powerset_neg_one_pow_card`, `Submodule`, `Module.finrank`:
  Layer 3.

### From Tau Ceti

- `Finset.inversions` (`TauCeti/Data/Finset/Inversions.lean`): 3.3, in the suggested statement.

### From TauCetiRoadmap.SymmetricFunctions

Section 5.2 supplies labelled posets, `(P, γ)`-partitions in the order-preserving convention, linear
extensions as bijections `w : Fin p → P`, the `(w, γ)`-partitions and the fundamental theorem of
P-partitions, that the `(P, γ)`-partitions are the disjoint union of the sets of `(w, γ)`-partitions
over the linear extensions: Layers 1–2.

### From TauCetiRoadmap.WordAndPermutationStatistics

Section 1.1 supplies `Des`, `des` of words (zero-indexed) and the Stanley descent set: Layers 1–3.
Section 1.2 supplies inversions; §1.3 q-multinomial coefficients; §2.1 `β_n(S)`: 3.2, 3.3.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

Section 1.1 supplies Hall's theorem `μ(a, b) = Σ_k (−1)^k c_k(a, b)`; §1.2 supplies the flag
vectors `α`, `β` (`flagF`, `flagH`) of a finite bounded graded poset: 3.1–3.3.

### From TauCetiRoadmap.GradedPosetsAndGeometricLattices

Section 1.1 supplies gradings, uniqueness of the grade, saturated chains through every
intermediate rank, and the characterization of posets admitting a grading: 2.4, 3.1. Section 1.4
supplies the grading of `Submodule F V` by `Module.finrank` and of `LowerSet Q` by cardinality:
3.2, 3.3.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

Section 6.3 supplies the flag h-vector of the lattice of lower sets of a naturally labelled poset
by descent sets of linear extensions: 3.2.

### From TauCetiRoadmap.MatricesOverFiniteFields

Section 1.1 supplies the counts of subspaces; §1.2 the count of partial flags of a given type as a
q-multinomial coefficient and the count `[n]_q!` of complete flags of `F_q^n`: 3.3.

### From TauCetiRoadmap.SieveMethodsAndRookTheory

Section 1.4 supplies EC1 (2.20), `Σ_(D(w) ⊆ S) q^(inv w) = [n; c(n, S)]_q` in `ℤ[q]`, and
`β_n(S, q) = Σ_(D(w) = S) q^(inv w)`: 3.3.

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

Section 2.4 supplies the involution `x_t ↦ x_t⁻¹` of `FractionRing (MvPolynomial σ K)` for a field
`K`, the value of a rational multivariate series as a rational function, and EC1 Lemma 3.15.11 in
both parts: for a polynomial `f` of degree at most `p`, `(Σ_(m ≥ 0) f(m) x^m)(1 − x)^(p+1)` is a
polynomial `P` of degree at most `p`, and `(Σ_(m ≥ 1) f(−m) x^m)(1 − x)^(p+1) = (−1)^p x reflect p
P`: 2.3.

### From TauCetiRoadmap.HadamardProductsAndDFiniteSeries

Section 2.3 supplies `MvPowerSeries.IsRational`: 2.3.

## Provenance

The table is a reading aid pointing at the Lean 4 formalization by Axiom Math; its definitions are
not prescriptive, and several differ from this roadmap's conventions (order-reversing
`(P, ω)`-partitions, bijective labellings `ω : P ≃ Fin p`, linear extensions as permutations of
labels).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1 | `Definitions.lean` (`IsPOmegaPartition`), `Characterizations.lean` |
| 1.2–2.2 | `PPartition/GeneratingFunction.lean` |
| 2.3 | `PPartition/Reciprocity.lean` |
| 2.4 | `PPartition/NaturalLabeling.lean` |
| 3.1–3.3 | `IncidenceAlgebra/RankSelection.lean`; `Poset/JordanHolderSet.lean` |

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge Studies in
  Advanced Mathematics 49, Cambridge University Press, 2012: §3.13 ((3.52)–(3.54), Cor. 3.13.2,
  Thm. 3.13.3) and §3.15 (Def. 3.15.1–Cor. 3.15.18). Page numbers refer to the author's version of
  15 July 2011 (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with
  the printed second edition.
- [Stanley 1972] R. P. Stanley, *Ordered structures and partitions*, Mem. Amer. Math. Soc. 119
  (1972): Lemma 6.1, §§18–19, Prop. 19.3 (locators as cited in Gessel 2016).
- [Gessel 1984] I. M. Gessel, *Multipartite P-partitions and inner products of skew Schur
  functions*, in *Combinatorics and Algebra* (Boulder, 1983), Contemp. Math. 34, Amer. Math. Soc.,
  1984, 289–317.
- [Gessel 2016] I. M. Gessel, *A historical survey of P-partitions*, in *The Mathematical Legacy
  of Richard P. Stanley*, Amer. Math. Soc., 2016, 169–188;
  arXiv:1506.03508 (page numbers above refer to the arXiv version).
- [Ardila] F. Ardila, *Algebraic and geometric methods in enumerative combinatorics*, in
  M. Bóna (ed.), *Handbook of Enumerative Combinatorics*, CRC Press, 2015, 3–172; arXiv:1409.2562v2:
  §4.3.
- [Adin–Roichman] R. M. Adin and Y. Roichman, *Standard Young tableaux*, in M. Bóna (ed.),
  *Handbook of Enumerative Combinatorics*, CRC Press, 2015; arXiv:1408.4497.
- [Wachs] M. L. Wachs, *Poset topology: tools and applications*, in *Geometric Combinatorics*,
  IAS/Park City Math. Ser. 13, Amer. Math. Soc., 2007, 497–615; arXiv:math/0602226v2 (page
  numbers above refer to the arXiv version): §3.4, Example 3.4.3, Exercise 3.4.7.
- Axiom Math, R. Stanley's *Enumerative Combinatorics* formalized in Lean 4,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.
