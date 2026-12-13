# Roadmap: induced incidences between consecutive layers of the Boolean cube

**Summary.** Choose `m` distinct `k`-sets and `n` distinct `(k + 1)`-sets. How many
inclusions can run from the first family to the second? Write `D(m,n)` for the
maximum over all finite ground sets and all `k`. As `N = m + n → ∞` with
`m/N → q` and `0 < q < 1`, prove the unconditional limit

    D(m,n) / (N log₂ N) → q(1 − q) / H₂(q),
    H₂(q) = −q log₂ q − (1 − q) log₂(1 − q).

A second target characterizes the finite bipartite graphs with specified
parts that occur as the **entire** incidence relation of two such families.
Every missing edge must correspond to a failed inclusion. An explicit bound
on the dimension makes this property decidable.

Mathlib's finite set families supply uniformity and complete levels. Its real
analysis library supplies binary entropy, concavity and limits. Tau Ceti's
binomial coefficient bounds control the sizes of the complete levels used in
the lower bound.

Layer 1 bounds the dimension of a representation. Layer 2 develops the
maximum, coordinate splits and packing. Layer 3 derives the entropy inequalities.
Layer 4 combines them to prove the sharp limit.

## Conventions

A cube vertex is a finite subset of the coordinate type. The lower part always
comes first. Either part may be empty and isolated vertices count toward its
size. For a finite family `A`, uniformity means `Set.Sized k (A : Set (Finset U))`.
The union of finitely many labels is finite, so we can rename its coordinates
to use `Fin d`. Write `C(d,k)` for the binomial coefficient.

Let `h` denote `Real.binEntropy` in nats. Set `H₂ = h / ln 2`,
`R(x) = x(1 − x) / h(x)` and `F(x) = (ln 2) R(x)`. The function `rate`
denotes `R` in [Suggested.lean](Suggested.lean). Both `R` and `F` take value
zero at the endpoints by Lean's division convention. Write `p = m/N` when
`N > 0`. All ratios and logarithms in estimates are real.

## Layer 1: induced incidence patterns

### 1.1 Representations and their invariants

For a relation `g` on parts `I` and `J`, let `Represents g k a b` mean that
`a` and `b` are injective labellings by sets of sizes `k` and `k + 1` on the
same ground set, with `g i j ↔ a i ⊆ b j` for every pair. Write `Layered g`
if such labels exist for some `k` and finite ground set. This is the induced
condition of [H, Theorem 1.1(2), p. 1], extended to allow empty parts.

Prove invariance under equivalences of each vertex type and injective renaming
of coordinates. Restricting either part gives a representation of the restricted
relation. Prove that two distinct lower vertices have at most one common upper
neighbour, since their union already has at least `k + 1` elements.

*Needs:* Mathlib finite sets, injections and finite equivalences.

*Check:* On two vertices per side, the complete relation fails. On three per
side, `i ≠ j` succeeds with singleton `{i}` and the complement of `{j}`.
A four-cycle therefore fails and a six-cycle succeeds.

### 1.2 Bounded witnesses and recognition

For finite parts put `s = 2^(|I| + |J|)`. Let `bounded g` mean that `g` admits
a representation at ranks `s` and `s + 1` on `2s + 1` coordinates. Prove
`Layered g ↔ bounded g` (`layered_iff_bounded`). The bound comes from
[L, `Cube.lean`, `layered_iff_bounded`]. The decision procedure in
[H, Corollary 2.1, p. 3] uses partitions of the edge set into colours.

Map each coordinate to its Boolean membership profile on the disjoint sum
of the two parts. Coordinates with the same profile belong to exactly the
same labels, so taking images both preserves and reflects inclusion. Along
an edge the upper label adds one coordinate whose profile cannot occur in
the lower label. Pad each image to its prescribed rank with an initial
segment of a separate ordered set of `s + 1` coordinates. The two
padding lengths coincide along every edge. Projection onto the profile
coordinates rules out new edges and preserves injectivity.

For finite parts with decidable equality and a decidable relation `g`, this
equivalence makes `Layered g` decidable. Only finitely many pairs of labellings
on the bounded cube need to be considered. The bound gives no efficiency guarantee.

*Needs:* §1.1, Mathlib finite function spaces, powersets and decidable quantification.

*Check:* The empty relation on any two finite parts succeeds. For one vertex
per side both the edge and the nonedge are possible.

## Layer 2: extremal counting

### 2.1 Edges and the attained maximum

Define `edges A B` by filtering the Cartesian product `A × B` for pairs
`(a,b)` with `a ⊆ b`. Give its membership rule and both formulas summing
degrees. Relate this count to the number of true entries in any representation
by taking the images of its two labellings. Conversely use the family members
as their own labels.

Let `attainable m n` consist of the **exact** edge counts of uniform families
of sizes `m,n` on consecutive levels, varying both the dimension and the lower
rank. Prove that it contains zero, is bounded by `mn` and has greatest element
`D(m,n)` (`isGreatest_edges`). For zero edges take `m` singletons on one
support and `n` distinct pairs on a disjoint support. Derive the bound for
every pair of uniform families on consecutive levels and an attaining
witness at the dimension in §1.2. The maximum is defined in [H, §3, p. 3].
The attainment proof in [L, `Families.lean`, `maximal`] uses a predicate
for at least a given number of edges.

*Needs:* §§1.1–1.2, Mathlib uniform families, finite products and bounded natural maxima.

*Check:* `D(0,n) = D(m,0) = 0` and `D(2,2) = 3`. Three edges occur for lower
sets `{1}, {2}` and upper sets `{1,2}, {2,3}`.

### 2.2 Coordinate splits

Split each family by absence or presence of a fixed coordinate `x`, writing
`A₀, A₁, B₀, B₁` for the four subfamilies. There are no edges from `A₁`
to `B₀`. Edges from `A₀` to `B₁` form a matching because adjoining and
deleting `x` are inverse on those edges [AS, §2], [H, §3, p. 4].
Write `e(A,B)` for the edge count and `mᵢ = |Aᵢ|`, `nᵢ = |Bᵢ|`. Prove

    e(A,B) = e(A₀,B₀) + e(A₁,B₁) + e(A₀,B₁)
           ≤ D(m₀,n₀) + D(m₁,n₁) + min(m₀,n₁).

When the count is positive, choose `x` from the difference along an edge.
Its endpoints lie in different children, so each child has strictly fewer vertices.

*Needs:* §2.1, Mathlib finite set insertion, erasure and filtering.

### 2.3 Disjoint unions and full levels

Prove closure under disjoint unions by using disjoint coordinate copies,
equalizing lower ranks with padding and giving each copy one fresh marker
shared by all its vertices [H, proof of Theorem 1.1, p. 3]. No cross-copy
inclusion survives. Deduce superadditivity of `D` under addition of pairs
of part sizes and monotonicity in each size. If a block has sizes `u,v` and
`z` edges, then `jz ≤ D(m,n)` whenever `ju ≤ m` and `jv ≤ n`
[L, `Families.lean`, `Fits.add` and `packed`].

For `0 < k < d` take all sets of sizes `k − 1` and `k` on `d − 1` coordinates.
Count neighbours and apply Pascal's rule to prove the block identities
[H, proof of Theorem 3.1, pp. 4–5], [L, `Families.lean`, `full`].

    u = C(d − 1,k − 1),    v = C(d − 1,k),
    B = u + v = C(d,k),    u/B = k/d,    z = kv = (d − k)u.

*Needs:* §2.1, Mathlib disjoint sums of finite sets, fixed-cardinality powersets and binomial coefficients.

*Check:* `d = 4`, `k = 2` gives the six-cycle with three vertices on each side.

## Layer 3: entropy and splitting

### 3.1 The normalized coefficient

Prove continuity, symmetry under `x ↦ 1 − x`, nonnegativity and concavity
of `R` and `F` on `[0,1]`. The concavity of `F` (`concave_F`) and the
crossing inequality below are [H, Lemma 3.2, p. 4]. For continuity at zero
use `0 ≤ R(x) ≤ 1/(−ln x)` in the interior, then use symmetry at one.
For `a = −ln x` and `b = −ln(1 − x)` in the interior, prove
`R″(x) = (h(x) − 2ab) / h(x)³ ≤ 0` using `b > x` and `a > 1 − x`.

Prove `x(1 − x) ≤ h(x)` on `[0,1]`. For `t,q ∈ [0,1]` prove the crossing
inequality (`crossing`)

    min(tq, (1 − t)(1 − q)) ≤ h(t) R(q).

For fixed `q` the left side is affine on each side of `1 − q` and equality
holds at `0, 1 − q, 1`. Use concavity of `h` on each interval.

*Needs:* Mathlib real binary entropy, logarithms, derivatives and concavity.

*Check:* `F(1/2) = 1/4`. The same input gives `R(1/2) = 1/(4 ln 2)`.

### 3.2 A uniform bound for a split

For every `ε > 0` put `G(x) = R(x) + ε + εx(1 − x)` and
`P_c(N,x) = N G(x) ln N + cN`. Prove there exists `C > 0` such that for every
`c ∈ ℝ`, `X,Y > 0`, `a,b ∈ [0,1]` with `ln(X + Y) ≥ C`,

    P_c(X,a) + P_c(Y,b) + min(Xa, Y(1 − b))
      ≤ P_c(X + Y, (Xa + Yb) / (X + Y)).

Use `t = X/(X + Y)`, `p = ta + (1 − t)b` and `s = a − b`
[H, proof of Theorem 3.1, p. 4]. After division by `X + Y` the crossing term
equals `min(tp, (1 − t)(1 − p)) + t(1 − t)s`. Choose `0 < δ ≤ ε/2` by
uniform continuity so that `R` varies by at most `ε/2` over distances at
most `δ`. For `|s| ≤ δ` both `G(a)` and `G(b)` are at least `R(p) + ε/2`.
Expanding the child logarithms thus contributes at least `h(t)(R(p) + ε/2)`,
which covers the crossing term by §3.1. For `|s| > δ` take `C = 2/(εδ²)`.
The concavity gap `εt(1 − t)s² ln(X + Y)` then covers `2t(1 − t)`, which
is at least `min(t, 1 − t)`.

*Needs:* §3.1, Mathlib uniform continuity on compact intervals and logarithm identities.

## Layer 4: sharp density for prescribed part sizes

### 4.1 Uniform upper estimate

Write `size m n` for `N = m + n` as a real number and `propn m n` for
`m/N`, with value zero at `N = 0`. For every `ε > 0` prove there is `c > 0`
such that for all `m,n` with `N ≥ 1`,

    D(m,n) ≤ P_c(N,m/N).

Use strong induction on `N` at an attaining family [H, proof of Theorem 3.1,
p. 4]. The product bound handles `N < exp C` with `c = exp C`. Split a
positive count as in §2.2 and apply §3.2. A child with an empty part still
has a well-defined proportion.

*Needs:* §§2.1–2.2, §3.2, Mathlib strong induction on natural numbers.

### 4.2 Lower estimate by packing

For `N > 1`, `0 < k < d`, `a = k/d` and `L = ln N`, prove the finite estimate
of [L, `Lower.lean`, `pack_bound` and `lower_finite`].

    D(m,n) / (NL) ≥ (min(p/a, (1 − p)/(1 − a)) − exp(d h(a))/N) (1 − a) k/L.

Pack `⌊min(m/u, n/v)⌋` copies of the block in §2.3. Rounding loses at most
one block. The proof of [H, Theorem 3.1, pp. 4–5] estimates the block size
by Stirling's formula. Here use Tau Ceti's binomial bound `B ≤ exp(d h(a))`.
The error term `exp(d h(a))/N` equals `exp(L ((d/L) h(a) − 1))` in [L].

For fixed `0 < c < 1/h(q)` take `d = ⌊cL⌋` and `k = ⌊qd⌋`. As `N → ∞`
and `p → q ∈ (0,1)`, prove `0 < k < d` eventually, `a → q`, `k/L → qc`
and `exp(d h(a))/N → 0`. This gives an eventual lower bound by every real
number below `q(1 − q)c`.

*Needs:* §2.3, §3.1, Mathlib floor estimates and real limits, Tau Ceti binomial upper bound.

### 4.3 The limit and the square case

Prove the limit (`density`) along any indexing filter with `N → ∞` and
`p → q ∈ (0,1)` [H, Theorem 3.1, pp. 3–4].

    D(m,n) / (N log₂ N) → F(q).

Let `ε` decrease to zero in the upper estimate and let `c` approach
`1/h(q)` from below in the lower estimate. Convert from nats to bits.
Specialize to `m = n` and normalize by `m log₂ m` (`square`).

*Needs:* §§4.1–4.2, §3.1, Mathlib filter limits and change of logarithm base.

*Check:* For equal parts the limit is `1/4` with denominator `2m log₂(2m)`
and `1/2` with denominator `m log₂ m`.

## Scope and ownership

This roadmap covers induced incidences with prescribed parts, including the
empty cases, and the leading asymptotic for interior limiting proportions.
[AMW] studies graph embeddings that can omit incidences. [AS] optimizes
over the split at fixed total size. The exponential-matrix applications in
[H] require separate logarithm hypotheses and lie outside these targets.

`SymmetricChainDecompositions` treats chains and antichains.
`EntropyAndSourceCoding` treats information in random variables and codes.
Neither supplies a target here.

## Exact supplier contracts

### From Mathlib

- `Set.Sized`, `Finset.powersetCard`, `Finset.mem_powersetCard`,
  `Finset.card_powersetCard` and `Finset.disjSum` supply uniform families,
  full levels and padding. Finite function spaces and decidable quantification
  give the decidability consequence in §1.2.
- `Nat.findGreatest`, `Nat.findGreatest_is_greatest` and
  `Nat.findGreatest_of_ne_zero` handle attainment. Use `Nat.choose_succ_succ`,
  `Nat.add_one_mul_choose_eq` and `Nat.choose_succ_right_eq` for the block counts.
- `Real.binEntropy_pos`, `Real.binEntropy_continuous`,
  `Real.strictConcave_binEntropy`, `Real.deriv_binEntropy` and
  `Real.deriv2_binEntropy` supply the entropy calculus. Use
  `tendsto_nat_floor_div_atTop`, `Real.tendsto_log_atTop`,
  `Real.tendsto_exp_atBot` and `Real.logb` in the limit arguments.

### From Tau Ceti

`TauCeti.Analysis.SpecialFunctions.BinaryEntropy` supplies
`TauCeti.choose_le_exp_mul_binEntropy`, the upper bound
`C(d,k) ≤ exp(d h(k/d))` in §4.2.

## References

- [H] Adam Henriksson, [*Algebraic entries of exponential matrices and consecutive layers of the cube*](https://zenodo.org/records/25137754),
  preprint v1, 12 December 2026, `Exponentials-v1.pdf`. Sections 1–2 specify
  the pattern problem. Theorem 3.1 and Lemma 3.2 give the extremal estimate
  and entropy inequalities. The preprint credits GPT-6.3 Astra for the main
  AI contributions to the proof.
- [L] Adam Henriksson, [`ExponentialsLean.zip`](https://zenodo.org/records/25138461),
  Lean v4.28.0, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  The file names refer to the `Exponentials/` directory. The author's
  [Lean v4.36.0 port](https://github.com/ad-he-nx/exponentials-lean/tree/86704d02fbdc908d0e513add9482495ef05b017b)
  also gives browsable proofs of the
  [profile bound](https://github.com/ad-he-nx/exponentials-lean/blob/86704d02fbdc908d0e513add9482495ef05b017b/Exponentials/Cube.lean#L42-L105),
  [attainment](https://github.com/ad-he-nx/exponentials-lean/blob/86704d02fbdc908d0e513add9482495ef05b017b/Exponentials/Families.lean#L23-L64),
  [block construction](https://github.com/ad-he-nx/exponentials-lean/blob/86704d02fbdc908d0e513add9482495ef05b017b/Exponentials/Families.lean#L77-L147),
  [finite packing estimate](https://github.com/ad-he-nx/exponentials-lean/blob/86704d02fbdc908d0e513add9482495ef05b017b/Exponentials/Lower.lean#L34-L109)
  and [both limits](https://github.com/ad-he-nx/exponentials-lean/blob/86704d02fbdc908d0e513add9482495ef05b017b/Exponentials/Density.lean#L15).
  The roadmap uses finite ground sets, Mathlib uniformity and exact edge
  counts for an independent implementation.
- [AS] Maria Axenovich and Arsenii Sagdeev,
  [*Largest density of a layered subgraph of a hypercube*](https://arxiv.org/abs/2607.16556),
  2026, §2, p. 2, the displayed inequality before (1).
- [AMW] Maria Axenovich, Ryan R. Martin and Christian Winter,
  [*On graphs embeddable in a layer of a hypercube and their extremal numbers*](https://arxiv.org/abs/2303.15529),
  *Annals of Combinatorics* 28 (2024), 1257–1283.
