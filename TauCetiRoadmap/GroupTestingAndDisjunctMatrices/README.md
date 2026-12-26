# Roadmap: group testing and disjunct matrices

**Summary.** In group testing a few defective items hide among `n` items, and a test of a pool of
items is positive exactly when the pool contains a defective. A nonadaptive design fixes `t`
pools in advance; it is the `t × n` zero-one matrix whose column `i` lists the tests that contain
item `i`. The design is `d`-disjunct when no column is covered by the union of at most `d` other
columns, and `d̄`-separable when distinct sets of at most `d` items give distinct sets of
positive tests. Disjunct designs are exactly the ones in which every item that occurs only in
positive tests is defective, for every defective set of at most `d` items. This roadmap states
the classical theory of these designs: what they force, how to build them, and Dorfman's original
two-stage scheme.

Headline theorems:

- *Bassalygo's bound.* Every `d`-disjunct design with `n` items and `t` tests has
  `t ≥ min(n, (d + 1)(d + 2)/2)`; for `d = 1` and `t ≥ 1` the largest possible `n` is
  `t choose ⌊t/2⌋` (Sperner).
- *Kautz–Singleton.* If any two distinct words of a code of length `m` agree in at most `λ`
  places and `dλ < m`, replacing each letter by its indicator vector gives a `d`-disjunct design.
  With Reed–Solomon codes: for every prime power `q` and `d(k − 1) < q` there is a `d`-disjunct
  design with `q^k` items and `q²` tests.
- *Random designs.* For every `d` and `n`, a `d`-disjunct design with `t` tests exists as soon as
  `t > e (d + 1)² log n`; more precisely, for `0 ≤ p ≤ 1` and `d + 1 ≤ n` one exists whenever
  `n (n − 1 choose d)(1 − p(1 − p)^d)^t < 1`.
- *Dorfman pooling.* Test pools of `k` items once and retest the items of positive pools
  individually, the items being defective independently with probability `p` in `[0, 1]`. Some
  pool size `k ≥ 2` beats individual testing in expectation if and only if `p < 1 − 3^(−1/3)`.
  Every pool size uses at least `2√p − p` expected tests per item, and for `p > 0` some pool size
  uses at most `2√p + p`.

The roadmap rests on Mathlib only: finite sets, Sperner's theorem, Galois fields, polynomial
interpolation, and elementary real analysis. Layer 1 defines the designs and relates separable
to disjunct; Layer 2 proves the lower bounds; Layer 3 the Kautz–Singleton construction; Layer 4
the random construction; Layer 5 Dorfman's scheme.

## Conventions

- A design on a type `ι` of items and a type `τ` of tests is a family `S : ι → Finset τ`; `S i` is
  the support of column `i`. For a set `L` of items, `S(L) = L.biUnion S` is the union of their
  supports, the set of positive tests when `L` is the defective set (`S(∅) = ∅`). A `t × n`
  design is a family `Fin n → Finset (Fin t)`.
- `d`-disjunct quantifies over sets `L` with `|L| ≤ d`, and `d̄`-separable over pairs of sets of
  size at most `d`. Aldridge–Johnson–Scarlett (Definition 1.11) quantify over `|L| = d` exactly.
  The two readings of disjunct agree when `n ≥ d + 1` (a smaller `L` can be enlarged without
  meeting `i`) and also for `n = 0`, where both hold vacuously. They differ for `1 ≤ n ≤ d`: with
  the exact-size reading every such design is `d`-disjunct, because no `d`-set of items avoids an
  item, while a design with an item in no test is not `d`-disjunct here. For instance a single
  item in no test is `1`-disjunct under the exact-size reading, and for that design the bound of
  2.1 fails (`t = 0 < 1 = min(1, 3)`).
- With `L = ∅`, `d`-disjunct includes that every item lies in at least one test.
- `log` is the natural logarithm (`Real.log`, with `log 0 = 0`), `e = Real.exp 1`, and
  `3^(−1/3)` is `(3 : ℝ) ^ (-(1 / 3 : ℝ))`.
- In Layer 5, `x : Fin k → Bool` is the defect pattern of a pool (`x i = true` when item `i` is
  defective) and carries the product weight `w_p(x) = ∏_i (p if x i else 1 − p)`; for
  `0 ≤ p ≤ 1` this is the law of `k` independent Bernoulli(`p`) items.

## Layer 1: disjunct and separable designs

### 1.1 Disjunct and separable designs

Define `IsDisjunct d S`: for every set `L` of items with `|L| ≤ d` and every item `i ∉ L`,
`S i ⊄ S(L)`. Define `IsSeparableUpTo d S` (`d̄`-separable): for all sets `L`, `L'` of at most `d`
items, `S(L) = S(L')` implies `L = L'`. These are Aldridge–Johnson–Scarlett, Definitions 1.10 and
1.11, pp. 19–20, with the convention above; in D'yachkov's terms the columns of a `d`-disjunct
design form a superimposed `(d, 1)`-code (§2.1, p. 4).

Two facts follow at once from the definitions and are used without further mention. First, a
`d`-disjunct design is `d̄`-separable: if `S(L) = S(L')` with `L ≠ L'`, an item of one set
outside the other is covered by the other set. Second, the items that occur in no negative test
are the `j` with `S j ⊆ S(K)` when `K` is defective (the output of the COMP decoder,
Aldridge–Johnson–Scarlett, Algorithm 2.2, p. 37); this set always contains `K`, and it equals
`K` for every `K` with `|K| ≤ d` exactly when the design is `d`-disjunct (Definition 1.11 and
the remark after it, p. 20).

**Checks.**
- The design of `n` items in which item `i` alone lies in test `i` (the identity matrix) is
  `d`-disjunct for every `d`, with `t = n`.

### 1.2 Separable designs are almost disjunct

`IsSeparableUpTo.isDisjunct_sub_one`: if `1 ≤ d` and `S` is `d̄`-separable, then `S` is
`(d − 1)`-disjunct. Together with the first fact of 1.1 this is the chain
`d`-disjunct ⇒ `d̄`-separable ⇒ `(d − 1)`-disjunct (D'yachkov, Proposition 5 for the corresponding
codes, §2.1, p. 5). (Proved here.)

*Proof route.* Suppose `|L| ≤ d − 1`, `i ∉ L` and `S i ⊆ S(L)`. Then `L ∪ {i}` has at most `d`
items and `S(L ∪ {i}) = S(L) ∪ S i = S(L)`, while `L ∪ {i} ≠ L`; this contradicts
`d̄`-separability.

**Checks.**
- `1 ≤ d` is needed: for `d = 0` every design is `0̄`-separable (the only set of at most `0` items
  is `∅`), while one item in no test is not `0`-disjunct.
- Exhaustively over all designs with `t ≤ 3`, `n ≤ 3` and `1 ≤ d ≤ 4`, every `d̄`-separable design
  is `(d − 1)`-disjunct, and every `d`-disjunct design is `d̄`-separable.

### Examples

- On 3 tests, the three 2-subsets of `{1, 2, 3}` as columns form a `1`-disjunct design that is
  not `2`-disjunct (each column is contained in the union of the other two).

### Dependencies

Finite sets (`Finset.biUnion`) from Mathlib.

## Layer 2: lower bounds on the number of tests

### 2.1 Bassalygo's bound

`min_card_choose_le_card_of_isDisjunct`: for finite `ι` and `τ`, if `S : ι → Finset τ` is
`d`-disjunct then `min(|ι|, (d + 2 choose 2)) ≤ |τ|`, that is
`t ≥ min(n, (d + 1)(d + 2)/2)`. Source: D'yachkov, Proposition 6 (attributed to Bassalygo) with
Lemmas 1 and 2, §2.1, pp. 5–6; Aldridge–Johnson–Scarlett, Theorem 1.5, p. 20.

*Needs:* 1.1.

*Proof route.* Prove the statement for designs whose supports lie in a finite set `R` of tests,
with `|R|` in place of `|τ|`, by induction on `d`, for all `ι` and `R` at once.
(a) *Private tests* (D'yachkov, Lemma 1). If `S` is `d`-disjunct and `|S j| ≤ d`, some test of
`S j` contains no other item: otherwise choose, for each `r ∈ S j`, an item `i_r ≠ j` with
`r ∈ S i_r`; the set `L` of these items has `|L| ≤ |S j| ≤ d`, `j ∉ L` and `S j ⊆ S(L)`.
(b) *Removing a column* (Lemma 2). If `d ≥ 1`, `S` is `d`-disjunct and `j` is an item, the
design `i ↦ S i \ S j` on the items `i ≠ j`, with supports in `R \ S j`, is `(d − 1)`-disjunct:
if `S i \ S j ⊆ ⋃_{l ∈ L} (S l \ S j)` with `|L| ≤ d − 1` and `i ∉ L`, then
`S i ⊆ S(L ∪ {j})` with `|L ∪ {j}| ≤ d` and `i ∉ L ∪ {j}`.
(c) *Induction.* If every column has at most `d` tests, (a) gives each item a private test;
private tests of distinct items are distinct, so `|ι| ≤ |R|`. Otherwise some `j` has
`|S j| ≥ d + 1`. For `d = 0` this gives `|R| ≥ 1 = min(|ι|, 1)`. For `d ≥ 1`, apply the
induction hypothesis to the design of (b): `min(|ι| − 1, (d + 1 choose 2)) ≤ |R| − |S j|
≤ |R| − d − 1`, so `|R| ≥ min(|ι| + d, (d + 1 choose 2) + d + 1) ≥ min(|ι|, (d + 2 choose 2))`
by Pascal's rule `(d + 1 choose 2) + (d + 1) = (d + 2 choose 2)`. Finally take `R = univ`.

**Checks.**
- Exhaustively over all designs with `d ≤ 3` and `(t, n)` in `t ≤ 2, n ≤ 5`, `t = 3, n ≤ 6`,
  `t = 4, n ≤ 5`: every `d`-disjunct design satisfies `t ≥ min(n, (d + 2 choose 2))`.
- The identity design of 1.1 attains the bound whenever `n ≤ (d + 2 choose 2)`.

### 2.2 One defective: Sperner's bound is exact

`isGreatest_card_isDisjunct_one`: for `t ≥ 1`, the largest `n` for which a `1`-disjunct design
with `t` tests and `n` items exists is `t choose ⌊t/2⌋`. Source: D'yachkov, §2.1, p. 5, the
remark after Proposition 3 (the middle layer is a `(1, 1)`-code); the upper bound is Sperner's
theorem.

*Needs:* 1.1; Mathlib `IsAntichain.sperner`, `Finset.powersetCard`, `Finset.card_powersetCard`,
`Nat.choose_symm`.

*Proof route.* *Upper bound.* In a `1`-disjunct design every `S i` is nonempty (`L = ∅`) and
`S i ⊄ S j` for `i ≠ j` (`L = {j}`). So `S` is injective and its image is an antichain of subsets
of `Fin t` with `n` members, and `IsAntichain.sperner` gives `n ≤ t choose ⌊t/2⌋`.
*Attainment.* Let `m = t − ⌊t/2⌋`, so `m ≥ 1` because `t ≥ 1`. The `m`-subsets of `Fin t`
number `t choose m = t choose ⌊t/2⌋` (`Nat.choose_symm`); list them as `S : Fin (t choose ⌊t/2⌋)
→ Finset (Fin t)` through an enumeration of `powersetCard m univ`. They are nonempty, and
distinct sets of the same size are not contained in one another, so `S` is `1`-disjunct.

**Checks.**
- `t ≥ 1` is needed: for `t = 0` only `n = 0` is possible, while `0 choose 0 = 1`.
- Exhaustively, the largest `n` is `1, 2, 3` for `t = 1, 2, 3`; for `t = 4, 5, 6` the middle
  layers (6, 10 and 20 sets) are `1`-disjunct, and adding one more set of the layer below breaks
  `1`-disjunctness.

### Examples

- For `d = 1` the bound 2.1 reads `t ≥ min(n, 3)`, far weaker than 2.2 for large `n`; for
  `n ≤ (d + 2 choose 2)` it says that no design beats testing every item individually.

### Dependencies

Layer 1; Mathlib's Sperner theorem (`Mathlib/Combinatorics/SetFamily/LYM.lean`).

## Layer 3: the Kautz–Singleton construction

### 3.1 Concatenated designs from codes

Define `concatenatedDesign c` for a family of words `c : ι → κ → α` over a finite set `κ` of
coordinates: its tests are the pairs `(r, a) ∈ κ × α`, and item `i` lies in test `(r, a)` exactly
when `c i r = a`. Each column has `|κ|` tests.

`isDisjunct_concatenatedDesign`: if for all `i ≠ j` the words `c i` and `c j` agree in at most
`λ` coordinates and `d λ < |κ|`, then `concatenatedDesign c` is `d`-disjunct. Source:
D'yachkov, Theorem 4 (Kautz–Singleton), §2.3, p. 13, and the condition `sλ ≤ w − 1`, §3.3,
p. 19, for constant column weight `w = |κ|` and largest pairwise overlap `λ`; Aldridge–
Johnson–Scarlett, §5.7, pp. 114–115, describe the concatenation.

*Needs:* 1.1; Mathlib `Finset.card_biUnion_le`, `Finset.card_image_of_injective`.

*Proof route.* `|S i| = |κ|`, since `r ↦ (r, c i r)` is injective. For `l ≠ i`,
`S i ∩ S l = {(r, c i r) : c i r = c l r}` has at most `λ` elements. For `|L| ≤ d` and `i ∉ L`,
`S i ∩ S(L) = ⋃_{l ∈ L} (S i ∩ S l)` has at most `|L| λ ≤ d λ < |κ| = |S i|` elements, so
`S i ⊄ S(L)`. The case `d = 0` is the same computation: `0 < |κ|` makes every column nonempty.
Distinct items with equal words are allowed; for `d ≥ 1` the hypothesis excludes them.

### 3.2 Reed–Solomon codes

`exists_isDisjunct_of_isPrimePow`: if `q` is a prime power and `d (k − 1) < q`, there is a
`d`-disjunct design `Fin (q^k) → Finset (Fin (q²))`. Source: D'yachkov, §3.3, pp. 18–19, case
`r = 0` (there with the extended code of length `q + 1`); Aldridge–Johnson–Scarlett, §5.7,
p. 115.

*Needs:* 3.1; Mathlib `isPrimePow_nat_iff`, `GaloisField`, `GaloisField.card`,
`Polynomial.degreeLT`, `Polynomial.degreeLTEquiv`, `Polynomial.mem_degreeLT`,
`Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq`.

*Proof route.* Write `q = p^m` with `p` prime and `m ≥ 1` (`isPrimePow_nat_iff`) and let
`F = GaloisField p m`, a field with `q` elements (`GaloisField.card`). Take the items to be the
polynomials `P` of degree less than `k` (`Polynomial.degreeLT F k`), the coordinates and letters
to be `F`, and `c P a = P.eval a`: these are the codewords of the Reed–Solomon code evaluated at
every point of `F` (BoundsOnCodes 4.2 defines this code as `grsCode`). If `P ≠ P'` agree on a set
`A` of points with `|A| ≥ k`, then `deg(P − P') < k ≤ |A|` and
`Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq` gives `P = P'`; so distinct words agree in at
most `k − 1` coordinates (for `k = 0` there is a single item and nothing to check). By 3.1 with
`λ = k − 1` and `|κ| = q`, the design is `d`-disjunct. It has `q^k` items
(`Polynomial.degreeLTEquiv F k : degreeLT F k ≃ₗ[F] (Fin k → F)`) and `q²` tests. Transport it
along bijections `Fin (q^k) ≃ degreeLT F k` and `F × F ≃ Fin (q²)`: relabelling items by a
bijection and tests by an injection preserves `d`-disjunctness, since it preserves inclusions
and unions of supports.

**Checks.**
- Building the design over `F_q` exhaustively: for `(q, k) = (3, 2), (4, 2), (5, 3), (7, 2)`
  (with `F_4 = F_2[w]/(w² + w + 1)`) it is `d`-disjunct for the largest `d` with
  `d(k − 1) < q` (`d = 2, 3, 2, 6`) and not `(d + 1)`-disjunct, so the condition is sharp for
  these codes. For `(q, k) = (5, 3)` this is a `2`-disjunct design with 125 items and 25 tests.
- For `k = 0` the condition holds for every `d`, and the design has one item lying in `q` tests.

### Examples

- `q = 3`, `k = 2`: the nine lines `y = a x + b` of the affine plane over `F_3`, as sets of three
  points of `F_3 × F_3`, are a `2`-disjunct design with 9 items and 9 tests; two lines meet in at
  most one point.

### Dependencies

Layer 1; Mathlib (Galois fields, polynomial interpolation).

## Layer 4: random designs

### 4.1 The union bound for Bernoulli designs

`exists_isDisjunct_of_union_bound`: let `p ≤ 1` and `d + 1 ≤ n`. If
`n (n − 1 choose d) (1 − p(1 − p)^d)^t < 1`, there is a `d`-disjunct design
`Fin n → Finset (Fin t)`. Source: Aldridge–Johnson–Scarlett, §1.6, p. 21, state the resulting
existence result for `p = 1/(d + 1)` and refer to Du–Hwang. (Proved here.)

*Needs:* 1.1; Mathlib `Finset.prod_univ_sum`, `Finset.card_biUnion_le`.

*Proof route.* First, `p ≥ 0`: for `p < 0`, `p(1 − p)^d < 0`, so the base exceeds `1` and the
left side is at least `n (n − 1 choose d) ≥ 1`, because `1 ≤ d + 1 ≤ n`. Give each `t × n`
zero-one matrix `M` the weight
`w(M) = ∏_{r, i} (p if M r i = 1 else 1 − p) ≥ 0`; the weights sum to `∏ (p + (1 − p)) = 1`
(`Finset.prod_univ_sum`). For an item `i` and a set `L` of `d` items with `i ∉ L`, let `B(i, L)`
be the set of `M` with `S i ⊆ S(L)` for the supports `S` of the columns of `M`, that is, no row
`r` has `M r i = 1` and `M r l = 0` for all `l ∈ L`. Each row is good for `(i, L)` with weight
`p (1 − p)^d` (sum over the other entries of the row first), and rows are independent factors,
so `w(B(i, L)) = (1 − p(1 − p)^d)^t`. There are `n (n − 1 choose d)` pairs `(i, L)`. If `M` is
not `d`-disjunct there are `L₀` with `|L₀| ≤ d` and `i ∉ L₀` with `S i ⊆ S(L₀)`; since
`d ≤ n − 1`, enlarge `L₀` to a set `L` of exactly `d` items avoiding `i`, and `M ∈ B(i, L)`
because `S(L₀) ⊆ S(L)`. So the non-disjunct matrices have total weight at most
`n (n − 1 choose d)(1 − p(1 − p)^d)^t < 1`, and some matrix outside them has positive weight.

**Checks.**
- `p ≤ 1` is needed: for `p = 2`, `n = 3`, `d = 2`, `t = 1` the left side is
  `3 · 1 · (1 − 2 · 1) = −3 < 1`, but by 2.1 a `2`-disjunct design with 3 items needs 3 tests.
- `d + 1 ≤ n` is needed: for `n = 1`, `d = 1`, `t = 0` and any `p ≤ 1`, the left side is
  `1 · (0 choose 1) · 1 = 0 < 1`, but the only design, one item in no test, is not `1`-disjunct.

### 4.2 Order `d² log n` tests suffice

`exists_isDisjunct_of_exp_mul_log_lt`: for all `n`, `d` and `t`, if `t > e (d + 1)² log n`,
there is a `d`-disjunct design `Fin n → Finset (Fin t)`. Source: Aldridge–Johnson–Scarlett,
§1.6, p. 21, for `p = 1/(d + 1)`, with a different constant. (Proved here.)

*Needs:* 4.1; Mathlib `Real.add_one_le_exp`, `Real.exp_log`, `Nat.choose_le_pow`.

*Proof route.* *Case `d + 1 ≤ n`.* Take `p = 1/(d + 1)`. Then
`p(1 − p)^d = (1/(d + 1)) (d/(d + 1))^d ≥ 1/(e(d + 1))`, because `(1 + 1/d)^d ≤ e` for `d ≥ 1`
(raise `1 + 1/d ≤ exp(1/d)` to the power `d`) and `p(1 − p)^0 = 1` for `d = 0`. With
`0 ≤ 1 − x ≤ exp(−x)` this gives `(1 − p(1 − p)^d)^t ≤ exp(−t/(e(d + 1)))`, and
`n (n − 1 choose d) ≤ n · n^d = exp((d + 1) log n)` for `n ≥ 1`. The product is
`≤ exp((d + 1) log n − t/(e(d + 1))) < 1` because `t > e (d + 1)² log n`; apply 4.1.
*Case `d ≥ n`.* For `n = 0` the empty family is `d`-disjunct. For `n ≥ 1` put `d' = n − 1`, so
`d' + 1 ≤ n` and `e (d' + 1)² log n ≤ e (d + 1)² log n < t` since `log n ≥ 0`; the first case
gives a `d'`-disjunct design, which is `d`-disjunct because a set of items avoiding `i` has at
most `n − 1 = d'` members.

**Checks.**
- For `n = 1`, `log 1 = 0`, so every `t ≥ 1` qualifies, and one item in a single test is
  `d`-disjunct for every `d`; for `t = 0` the hypothesis fails, as it must.

### Examples

- With 2.1, for fixed `d` and large `n` the least number of tests of a `d`-disjunct design lies
  between `(d + 1)(d + 2)/2` and `⌊e (d + 1)² log n⌋ + 1`.

### Dependencies

Layer 1; Mathlib (finite products, the exponential and logarithm).

## Layer 5: Dorfman's two-stage pooling

### 5.1 When pooling pays

Define `dorfmanTests k x = 1` if no item of the pool is defective and `k + 1` otherwise (one
pooled test, then every item of a positive pool individually), and
`dorfmanExpectedTests p k = Σ_x w_p(x) · dorfmanTests k x`, the sum over `x : Fin k → Bool`.
This is Dorfman's scheme as described by Aldridge–Johnson–Scarlett, §1.5, p. 16.

`exists_dorfmanExpectedTests_lt_iff`: for `p ≤ 1`, in particular for every probability `p`,
there is `k ≥ 2` with
`dorfmanExpectedTests p k < k` if and only if `p < 1 − 3^(−1/3)` (about `0.3066`). (Proved here.)

*Needs:* Mathlib `Finset.prod_univ_sum`, `Real.rpow_natCast`, `Real.rpow_le_rpow_left_iff`.

*Proof route.* (a) *The expectation.* `Σ_x w_p(x) = ∏_i (p + (1 − p)) = 1`, and the pattern with
no defective has weight `(1 − p)^k`, so `dorfmanExpectedTests p k = 1 + k (1 − (1 − p)^k)` for
every `k`. Hence `dorfmanExpectedTests p k < k` if and only if `k (1 − p)^k > 1`.
(b) *`k³ ≤ 3^k` for every natural `k`*: check `k ≤ 3`; for `k ≥ 3`,
`(k + 1)³ ≤ (4/3)³ k³ < 3 k³ ≤ 3^(k+1)`.
(c) If `p < 1 − 3^(−1/3)`, then `u = 1 − p > 3^(−1/3) > 0`, so `u³ > 1/3` and `k = 3` works.
Conversely let `k ≥ 2` with `k u^k > 1`, where `u = 1 − p ∈ [0, 1]`. If `u ≤ 3^(−1/3)`, then
`u³ ≤ 1/3`, so `u^(3k) ≤ 3^(−k)`, while `u^(3k) = (u^k)³ > k^(−3)`; thus `3^k < k³`, against (b).
So `u > 3^(−1/3)`. (For `p < 0` the right side holds, since `1 − 3^(−1/3) > 0`; so only
`0 ≤ p ≤ 1`, where `u ∈ [0, 1]`, needs this argument.)

**Checks.**
- `p ≤ 1` is needed: for `p = 3`, `k = 2` the expectation is `1 + 2(1 − 4) = −5 < 2`, while
  `3 ≥ 1 − 3^(−1/3)`.
- For every `k ≤ 8` and `p ∈ {0, 1/3, 3/10, 1}`, the defining sum equals `1 + k(1 − (1 − p)^k)`
  (exact rationals).
- `p = 3/10`: `dorfmanExpectedTests (3/10) 3 = 2971/1000 < 3`. `p = 31/100`:
  `(69/100)³ = 328509/1000000 < 1/3`, and no `k` from 2 to 199 gives fewer than `k` tests.

### 5.2 Tests per item near `2√p`

`dorfman_tests_per_item_bounds`: let `0 ≤ p ≤ 1`. For every `k ≥ 1`,
`dorfmanExpectedTests p k / k ≥ 2√p − p`; and if `p > 0`, some `k ≥ 1` has
`dorfmanExpectedTests p k / k ≤ 2√p + p`. Hence the optimal number of tests per item is
`2√p + O(p)` as `p → 0`. (Proved here.)

*Needs:* 5.1 (the expectation of step (a)); Mathlib `one_add_mul_le_pow`, `Nat.ceil`,
`Real.sqrt`.

*Proof route.* By 5.1(a), `dorfmanExpectedTests p k / k = 1/k + 1 − (1 − p)^k` for `k ≥ 1`.
*Lower bound.* `(1 − p)^k (1 + p)^k = (1 − p²)^k ≤ 1` and `(1 + p)^k ≥ 1 + kp`
(`one_add_mul_le_pow`), so `(1 − p)^k ≤ 1/(1 + kp)` and the quotient is at least
`1/k + kp/(1 + kp)`. For `p = 0` this is `1/k ≥ 0`. For `p > 0` put `x = kp` and
`y = x/(1 + x) ∈ (0, 1)`; then `1/k + p = p(1 + x)/x = p/y`, so the quotient plus `p` is at least
`p/y + y = 2√p + (√p − y)²/y ≥ 2√p`.
*Upper bound.* Let `k = ⌈1/√p⌉ ≥ 1`. Then `1/k ≤ √p` and `k < 1/√p + 1`. Bernoulli's inequality
(`one_add_mul_le_pow` with `a = −p ≥ −2`) gives `1 − (1 − p)^k ≤ kp < √p + p`, so the quotient is
at most `√p + √p + p`.

**Checks.**
- `p > 0` is needed for the second clause: for `p = 0` the quotient is `1/k > 0 = 2√0 + 0`.
- `p = 1/100`: `k = 10` gives `0.19561…` (exact value `19561792499119550999/10^20`), between
  `0.19` and `0.21`; every `k ≤ 1000` gives at least `0.19`.

### Examples

- For `p = 1/100` pools of 10 or 11 items use about `0.196` tests per item, a fivefold saving.

### Dependencies

Mathlib (finite sums and products, real powers and square roots).

## Scope and ownership

Nothing in this roadmap is in the pinned Mathlib or Tau Ceti, or on main. Already in the library,
and therefore not a target: Sperner's theorem (`IsAntichain.sperner`), used in 2.2; polynomial
interpolation and Galois fields, used in 3.2. BoundsOnCodes 4.2 states the generalized
Reed–Solomon code (`grsCode`) and its maximum-distance-separable property; 3.2 uses only the
elementary agreement bound for polynomials, proved from Mathlib, and does not rest on that
roadmap. The concatenation of 3.1 is a binary constant-weight code; bounds on the size of such codes
are not treated here.

The two facts recorded at the start of 1.1 (disjunct implies separable; disjunct designs are
exactly those decoded by COMP) are definitional and are not separate targets.

Not treated here: adaptive group testing (decision trees of tests, the counting bound of
Aldridge–Johnson–Scarlett, Theorem 1.1, Hwang's generalized binary splitting), whose objects are
algorithms; the conversion of `2d`-separable into `d`-disjunct designs by one extra test
(Chen–Hwang, quoted as Theorem 1.4 by Aldridge–Johnson–Scarlett); the `d² log n / log d` lower
bounds of D'yachkov–Rykov, Ruszinkó and Füredi; small-error and noisy group testing, and decoders
other than COMP.

**Prior formalization.** Public Lean developments have union-free families of sets and a quantum
query model of group testing, but no disjunct or separable design, no bound on the number of
tests and no pooling scheme; none proves a target of this roadmap, and nothing is taken from them.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Apache-2.0, Lean 4.36.0; read at
  commit e192f96). `MathlibExt/Data/Finset/SubfamilyUnionFree.lean` defines
  `Finset.SubfamilyUnionFree` (no member of a family of finite sets is the union of a nonempty
  subfamily of the other members), with two examples and no theorem; math-proof/lemma mirrors
  that file. `MathlibExt/Combinatorics/SetFamily/UnionFreeVanishingDensity.lean` and
  `UnionFreeCentralBinomial.lean` prove, without `sorry`, Kleitman's bound for union-free families
  of subsets of `Fin n` (no three distinct members with `A ∪ B = C`): the largest such family has
  at most `(1 + ε)` times `n choose ⌊n/2⌋` members for large `n` (Erdős Problem 447). These are
  conditions on equality with unions, different from `d`-disjunctness, which forbids covering.
  `CSLibExt/Coding/ReedSolomon.lean` proves the minimum distance `n − k + 1` of Reed–Solomon
  codes over a field, a form of the agreement bound used in the route of 3.2.
- [formal-conjectures](https://github.com/google-deepmind/formal-conjectures) (Apache-2.0; read
  at commit 2ece089) defines union-free and subfamily-union-free families
  (`FormalConjecturesForMathlib/Combinatorics/SetFamily/UnionFree.lean`) and states Erdős
  Problems 447 and 1023 on their largest size, with `sorry`.
- [qatlib](https://github.com/quantum-atlas-ai/qatlib) (Apache-2.0, Lean 4.35.0; read at commit
  1b1363f) formalizes, in `Qatlib/Papers/WildcardSrch12`, a quantum query model of combinatorial
  group testing after Ambainis–Montanaro, with a sampling procedure verified by one classical
  group test (`MainResults/GroupTestingAttempt.lean`); it has nothing on nonadaptive designs.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SetFamily/LYM.lean`: `IsAntichain.sperner` (`[Fintype α]`, an antichain
  `𝒜 : Finset (Finset α)` for `⊆` has `#𝒜 ≤ (card α).choose (card α / 2)`); used in 2.2.
- `Mathlib/Data/Finset/Powerset.lean`: `Finset.powersetCard`; `Finset.card_powersetCard`;
  `Mathlib/Data/Nat/Choose/Basic.lean`: `Nat.choose_symm` (`k ≤ n`); used in 2.2.
- `Mathlib/Data/Finset/Card.lean`: `Finset.card_image_of_injective`;
  `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`: `Finset.card_biUnion_le`; used in 3.1
  and 4.1.
- `Mathlib/Algebra/IsPrimePow.lean`: `isPrimePow_nat_iff`
  (`IsPrimePow n ↔ ∃ p k, p.Prime ∧ 0 < k ∧ p ^ k = n`);
  `Mathlib/FieldTheory/Finite/GaloisField.lean`: `GaloisField p n`, `GaloisField.card`
  (`[Fact p.Prime]`, `n ≠ 0`: `Nat.card (GaloisField p n) = p ^ n`); used in 3.2.
- `Mathlib/RingTheory/Polynomial/Basic.lean`: `Polynomial.degreeLT`, `Polynomial.mem_degreeLT`,
  `Polynomial.degreeLTEquiv` (`degreeLT R n ≃ₗ[R] Fin n → R`);
  `Mathlib/LinearAlgebra/Lagrange.lean`: `Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq`
  (`[CommRing R] [IsDomain R]`, `(f - g).degree < #s`, equal values on `s`, then `f = g`); used
  in 3.2.
- `Mathlib/Algebra/BigOperators/Ring/Finset.lean`: `Finset.prod_univ_sum` (a product of sums
  over a finite type is a sum over functions); used in 4.1 and 5.1.
- `Mathlib/Algebra/Order/Ring/Pow.lean`: `one_add_mul_le_pow` (`-2 ≤ a`:
  `1 + n a ≤ (1 + a)^n`); used in 5.2.
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.add_one_le_exp` (`x + 1 ≤ exp x`);
  `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.exp_log` (`0 < x`);
  `Mathlib/Data/Nat/Choose/Bounds.lean`: `Nat.choose_le_pow` (`n.choose k ≤ n ^ k`); used in 4.2.
- `Mathlib/Analysis/SpecialFunctions/Pow/Real.lean`: `Real.rpow_natCast`,
  `Real.rpow_le_rpow_left_iff`; `Nat.ceil`, `Real.sqrt`; used in 5.1 and 5.2.

### From Tau Ceti

Nothing is used: the pinned Tau Ceti has no group testing, cover-free families or pooling.

## References

- M. Aldridge, O. Johnson and J. Scarlett, *Group testing: an information theory
  perspective*, Foundations and Trends in Communications and Information Theory 15 (2019),
  no. 3–4, 196–392; arXiv:1902.06002v3: §1.5 p. 16 (Dorfman's scheme), Definitions 1.9–1.11
  pp. 19–20, (1.14) and Theorem 1.5 p. 20, the Bernoulli-design remark p. 21, Algorithm 2.2
  p. 37, §5.7 pp. 113–115.
- A. G. D'yachkov, *Lectures on designing screening experiments*, arXiv:1401.7505: §2.1,
  the definition p. 4, Propositions 3, 5 and 6 and Lemma 1 p. 5, Lemma 2
  p. 6; §2.3, Theorem 4 p. 13; §3.3 pp. 18–19.
- R. Dorfman, *The detection of defective members of large populations*, Ann. Math. Statist. 14
  (1943), 436–440: the scheme of Layer 5, as described by Aldridge–Johnson–Scarlett.
- W. H. Kautz and R. C. Singleton, *Nonrandom binary superimposed codes*, IEEE Trans. Inform.
  Theory 10 (1964), 363–377: the construction of Layer 3, as presented by D'yachkov.
