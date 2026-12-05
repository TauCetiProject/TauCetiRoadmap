# Roadmap: the transfer-matrix method

**Summary.** The transfer-matrix method counts words and walks by powers of a matrix. A
weighted digraph on a finite vertex set, with edge weights in a commutative ring `R`, is its matrix
`A`; the `(i, j)` entry of `Aⁿ` is the weighted sum of the walks of length `n` from `i` to `j`, so
the generating function of these walks is a rational function with denominator `det(1 − X A)`,
which pinned Tau Ceti records in coefficient form. This roadmap builds on it the counting
theorems for words over a finite alphabet with letter weights in `R`.

The headline theorems are these.
- *Words avoiding a set of factors.* Let `F` be a set of words whose lengths are at most `m + 1`.
  There is an explicit transfer matrix `A`, indexed by the words of length `m`, such that the
  generating function of the words avoiding every word of `F` as a block of consecutive letters,
  times `det(1 − X A)`, is a polynomial of degree less than `m + |alphabet|^m`. For every `n ≥ 1`,
  the weighted number of words of length `n` that avoid `F` when read around a circle is the
  trace of `Aⁿ`.
- *The Goulden–Jackson cluster theorem.* For any set `F` of nonempty words, the generating function
  `f` of the words avoiding `F` satisfies `f · (1 − (∑ₐ w(a)) X − C) = 1`, where `C` is a signed
  generating function of clusters of overlapping occurrences of words of `F`. When no word of `F`
  is a factor of another and `F` is finite, `C` solves a linear system with one equation per word
  of `F`, whose coefficients are overlap polynomials.
- *Free submonoids.* If a set `B` of words generates `B*` freely, the generating function of `B*`
  is `1/(1 − B(X))`. If moreover `B*` has unique circular factorisation (is very pure), the
  generating function `B̃` of the nonempty cyclic shifts of the words of `B*` satisfies
  `B̃ = X · B* · B′`. Counted by number of factors, `n f_k(n) = k g_k(n)`, where `f_k(n)` and
  `g_k(n)` weight the words of length `n` that are products of `k` words of `B` and their cyclic
  shifts. For freely generated `B*`, very purity is equivalent to: `uv ∈ B*` and `vu ∈ B*` imply
  `u ∈ B*` and `v ∈ B*`.

Everything is stated over an arbitrary commutative ring of weights; generating functions are
Mathlib's formal power series, `det(1 − X A)` is Mathlib's reverse characteristic polynomial, and
"freely generates" is Mathlib's unique decodability. CombinatoricsOfWords,
EntropyAndSourceCoding and PeriodicNonnegativeMatrices are neighbours.

Layer 1 recalls the walk generating function from Tau Ceti and defines the generating function
of a set of words. Layer 2
treats words avoiding a set of factors, Layer 3 the cluster method, Layer 4 free submonoids and
circular factorisation. Layers 2 and 4 depend only on Layer 1; Layer 3 also uses the definition
of avoidance from Layer 2.

## Conventions

- `R` is a commutative ring. The alphabet `α` is a finite type with decidable equality; words are
  lists `List α`, and `|u|` is the length of `u`. A weight `w : α → R` gives the word `u` the
  weight `w(u)`, the product of the weights of its letters; the empty word has weight `1`.
- A weighted digraph with vertex set a finite type `ι`, possibly with loops and several edges
  between two vertices, is recorded by its matrix `A : Matrix ι ι R`, where `A i j` is the sum of
  the weights of the edges from `i` to `j`. Expanding the matrix product, `(Aⁿ) i j` is the sum,
  over the walks of length `n` from `i` to `j`, of the product of their edge weights, with
  `A⁰ = 1` for every `A`. No statement below needs the digraph itself.
- `[Xⁿ] f` is `PowerSeries.coeff n f`. A polynomial is read as a power series through Mathlib's
  coercion. `det(1 − X A)` is Mathlib's `Matrix.charpolyRev A`, the determinant of
  `1 − X • A.map C` over `R[X]`; its constant coefficient is `1` (`Matrix.eval_charpolyRev`), and
  for a matrix indexed by an empty type it is `1`.
- `wordSeries C w` is the generating function of a set `C` of words:
  `[Xⁿ] wordSeries C w` is the sum of `w(u)` over the words `u ∈ C` with `|u| = n`.
- A factor of `u` is a block of consecutive letters, Mathlib's `v <:+: u`; the empty word is a
  factor of every word. A word avoids `F` when no word of `F` is a factor of it; if the empty word
  lies in `F`, no word avoids `F`, the empty word included.
- `v` is a cyclic factor of `u` when `u` is nonempty and, for some position `i < |u|`, the letters
  of `v` are the letters of `u` at positions `i, i + 1, …, i + |v| − 1` read modulo `|u|`; `v` may
  be longer than `u`. The empty word is a cyclic factor of every nonempty word and of no other
  word. A word avoids `F` cyclically when no word of `F` is a cyclic factor of it; the empty word
  avoids every set cyclically.
- "Proved here" means that the proof is written out in full in the route. It claims no novelty.

## Layer 1: walk generating functions and word series

### 1.1 The walk generating function (not a target)

For a finite type `ι`, `A : Matrix ι ι R` and indices `i`, `j`, write `c_k` for the coefficient of
`X^k` in `det(1 − X A)`. Tau Ceti's `Matrix.coeff_adjugate_one_sub_X_smul_apply` says that the
coefficient of `Xᵐ` in the polynomial `adj(1 − X A)ᵢⱼ`, the adjugate taken over `R[X]`, is
`∑_{k ≤ m} c_k (A^(m−k))ᵢⱼ`, which is the coefficient of `Xᵐ` in
`(∑ₙ (Aⁿ)ᵢⱼ Xⁿ) · det(1 − X A)`. So

```
(∑ₙ (Aⁿ)ᵢⱼ Xⁿ) · det(1 − X A) = adj(1 − X A)ᵢⱼ
```

in `R⟦X⟧`, which is Stanley's Theorem 4.7.2 (p. 574, with the cofactor written as
`(−1)^{i+j} det(1 − λA : j, i)`), and `det(1 − X A)` has degree at most `|ι|` (Tau Ceti's
`Matrix.natDegree_charpolyRev_le`). This step is a few lines from these declarations and is not a
target here. The route of 2.3 needs only the degree bound and the Cayley–Hamilton theorem.

### 1.2 The generating function of a set of words

Define `wordSeries C w`: for a set `C` of words over the finite alphabet `α` and `w : α → R`,
`[Xⁿ] wordSeries C w = ∑ w(u)` over the words `u ∈ C` of length `n`. The sum is finite because
`α` is. Its constant coefficient is `1` if the empty word lies in `C` and `0` otherwise.

### Examples

- `A = (1 1; 1 0)` over `ℤ`: `det(1 − X A) = 1 − X − X²`, and `adj(1 − X A)₁₁ = 1`, so
  `∑ₙ (Aⁿ)₁₁ Xⁿ = 1/(1 − X − X²)`, the Fibonacci numbers `1, 1, 2, 3, 5, 8` for `n = 0, …, 5`.
- For `C` the set of all words, `wordSeries C w = 1/(1 − (∑ₐ w(a)) X)`; over two letters of
  weight `1` its coefficients are `2ⁿ`.

### Dependencies

Mathlib and Tau Ceti only.

## Layer 2: words avoiding a set of factors

### 2.1 Cyclic words and closed walks

Define `Avoids F u`, `IsCyclicFactor v u` and `CyclicAvoids F u` as in the Conventions, and the
transfer matrix `factorMatrix F w m`, indexed by the words of length `m` (`Fin m → α`): its entry
at `(u, v)` is the sum of `w(b)` over the letters `b` such that `u b` avoids `F` and `v` is `u b`
with its first letter removed. For `m = 0` there is one index, the empty word, and the single
entry is the sum of `w(b)` over the letters `b` such that the one-letter word `b` avoids `F`.

Prove `cyclicAvoidSeries_coeff_eq_trace`. If every word of `F` has length at most `m + 1`, then for
every `n ≥ 1` the weighted number of words of length `n` that avoid `F` cyclically is
`tr(Aⁿ)`, with `A = factorMatrix F w m`.

This is the cyclic half of Stanley's Proposition 4.7.8 (p. 578), stated there for counts and
"suitably interpreted for small n", with the construction of Example 4.7.7 (p. 578) and the
closed-walk count of Corollary 4.7.3 (p. 574). With cyclic factors read modulo `n` as in the
Conventions, the identity holds for every `n ≥ 1`. Under the hypothesis `F` has finitely many
words, all of length at most `m + 1`.

*Route* (proved here).
1. Expanding the matrix product, `tr(Aⁿ)` is the sum, over the sequences of indices
   `s₀, s₁, …, sₙ = s₀` and letters `b₁, …, bₙ` with `s_(t−1) b_t` avoiding `F` and `s_t` equal to
   `s_(t−1) b_t` without its first letter for every `1 ≤ t ≤ n`, of `w(b₁) ⋯ w(bₙ)`. Call these
   closed walks with letters. Map such a walk to the word `b = b₁ ⋯ bₙ`; it has the same weight.
2. Case `m = 0`. Every `s_t` is the empty word, and the conditions say that each one-letter word
   `b_t` avoids `F`. Under the hypothesis the words of `F` have length `0` or `1`. For `n ≥ 1` the
   cyclic factors of `b` of length at most `1` are the empty word and the letters of `b`, so `b`
   avoids `F` cyclically if and only if every letter of `b` avoids `F` as a one-letter word, which
   holds exactly when the walk exists; the walk is determined by `b`.
3. Case `m ≥ 1`. Extend `t ↦ s_t` and `t ↦ b_t` periodically with period `n`, which is consistent
   because `sₙ = s₀`. The last letter of `s_t` is `b_t`, and letter `j` of `s_t` (for `j < m − 1`)
   is letter `j + 1` of `s_(t−1)`. By induction on `m − 1 − j`, letter `j` of `s_t` is
   `b_(t−m+1+j)`. So `s_t` is the cyclic window of `b` of length `m` ending at position `t`, and
   `s_(t−1) b_t` is the cyclic window of length `m + 1` ending at `t`. Hence the walk is determined
   by `b`, and its conditions say that every cyclic window of `b` of length `m + 1` avoids `F`.
   Conversely, for any word `b` of length `n` whose cyclic windows of length `m + 1` avoid `F`,
   these windows define a closed walk with letters `b`.
4. For a word `b` of length `n ≥ 1`, every cyclic factor of length `ℓ ≤ m + 1` starting at position
   `i` is a prefix of the cyclic window of length `m + 1` starting at `i`, and every factor of
   such a window is a cyclic factor of `b`. The words of `F` have length at most `m + 1`, so `b`
   avoids `F` cyclically if and only if all its cyclic windows of length `m + 1` avoid `F`.
5. Steps 2–4 give a weight-preserving bijection between the closed walks with letters of length
   `n` and the words of length `n` avoiding `F` cyclically.

*Needs:* Mathlib `Matrix.trace`, `Matrix.mul_apply`, `List.IsInfix`, `List.IsPrefix`.

**Checks.**
- Stanley's Example 4.7.6 (p. 577): alphabet `{1, 2, 3}`, `F = {11, 23}`, all weights `1`, `m = 1`.
  The transfer matrix is `(0 1 1; 1 1 0; 1 1 1)`, `det(1 − X A) = 1 − 2X − X² + X³`, and
  `tr(Aⁿ) = 2, 6, 11, 26, 57` for `n = 1, …, 5`, and these are the numbers of words in `{1, 2, 3}ⁿ`
  avoiding `F` cyclically; for `n = 1` the word `1` is excluded because it has the cyclic factor
  `11`.
- Binary words with no cyclic factor `11`, `m = 1`: `tr(Aⁿ) = 1, 3, 4, 7, 11, 18` for
  `n = 1, …, 6`, the Lucas numbers.
- The hypothesis on lengths is needed: for `F = {101}` over `{0, 1}` with all weights `1` and
  `m = 1`, the transfer matrix ignores `F` and `tr(A³) = 8`, while five binary words of length `3`
  (`000, 001, 010, 100, 111`) avoid `101` cyclically.
- The hypothesis `n ≥ 1` is needed: at `n = 0` the trace of `A⁰` is the number `|α|^m` of indices,
  while the only word of length `0` contributes `1`.
- `F` containing the empty word: every one-letter word and every `u b` contain it, so `A = 0`, and
  no nonempty word avoids `F` cyclically: both sides are `0`.

### 2.2 The transfer-matrix count

Prove `avoidSeries_coeff_eq_sum_pow`. If every word of `F` has length at most `m + 1`, then for
every `n ≥ m`, the weighted number of words of length `n` avoiding `F` is

```
∑_{u, v} [u avoids F] · w(u) · (A^(n−m))_(u, v),
```

the sum over all pairs of words `u`, `v` of length `m`, with `A = factorMatrix F w m`. This is the
count displayed in Stanley's Example 4.7.7 (p. 578) for `m = 2`, and the linear half of
Proposition 4.7.8, here with weights.

*Route* (proved here).
1. A word `a₁ ⋯ aₙ` with `n ≥ m` avoids `F` if and only if its prefix `a₁ ⋯ a_m` avoids `F` and each
   window `a_(t−m) ⋯ a_t` with `m < t ≤ n` avoids `F`. Indeed a factor of length at most `m + 1`
   that ends at position `t` lies in the prefix if `t ≤ m`, and is a suffix of the window ending
   at `t` if `t > m`; the words of `F` have length at most `m + 1`.
2. Fix the prefix `u`. Expanding the matrix product, `∑_v (A^(n−m))_(u, v)` is the sum, over the
   letters `b_(m+1), …, bₙ` such that each window formed by the previous `m` letters and `b_t`
   avoids `F`, of `w(b_(m+1)) ⋯ w(bₙ)`: the index after step `t` is the word of the last `m`
   letters, determined by the letters. With step 1 this is the weighted sum of the words avoiding
   `F` with prefix `u`, divided by `w(u)`, when `u` avoids `F`.
3. Multiply by `w(u)` and sum over `u`. For `n = m`, `A⁰ = 1` and the sum is the weighted number of
   words of length `m` avoiding `F`.

*Needs:* Mathlib `Matrix.mul_apply`, `List.IsInfix`.

**Checks.**
- Example 4.7.7 of Stanley (p. 578): alphabet `{1, 2, 3}`, `F = {12, 213, 222, 231, 313}`,
  weights `1`, `m = 2`. Both sides are `1, 3, 8, 17, 37, 81, 177, 388, 849` for
  `n = 0, …, 8` (the right side for `n ≥ 2`).
- `n < m` is excluded because `n − m` is truncated subtraction: for `F = ∅`, two letters of weight
  `1`, `m = 2`, `n = 1`, the left side is `2` and the right side is the sum of all entries of
  `A⁰` weighted by `w(u)`, which is `4`.

### 2.3 Rationality

Prove `avoidSeries_mul_charpolyRev`. If every word of `F` has length at most `m + 1`, there is a
polynomial `P` with `deg P < m + |α|^m` such that

```
(∑ₙ f(n) Xⁿ) · det(1 − X A) = P,     f(n) = weighted number of words of length n avoiding F,
```

with `A = factorMatrix F w m`. Every finite set `F` has such an `m` (`m = 0` if `F` has no word of
length at least `2`, and otherwise one less than its longest length), so the generating function
is a quotient of polynomials with denominator of constant coefficient `1`. This is the
rationality statement of Stanley's Proposition 4.7.8 (p. 578), there for counts and with no
degree bound.

*Route* (proved here). Write `Q = det(1 − X A) = ∑_k c_k X^k`, `p = |α|^m` for the number of
indices, and `e_u = [u avoids F] w(u)`.
1. By Tau Ceti's `Matrix.natDegree_charpolyRev_le`, `c_k = 0` for `k > p`. By
   `Matrix.charpolyRev_eq_reflect` and `Polynomial.coeff_reflect`, `c_k` is the coefficient of
   `X^(p−k)` in the characteristic polynomial `χ_A` for `k ≤ p`, so `∑_{k ≤ p} c_k A^(p−k) = χ_A(A)`,
   which is `0` by the Cayley–Hamilton theorem (`Matrix.aeval_self_charpoly`).
2. Let `N ≥ m + p`. Then `[X^N] (∑ₙ f(n) Xⁿ) · Q = ∑_{k ≤ p} c_k f(N − k)` by step 1, and
   `N − k ≥ m` for `k ≤ p`, so 2.2 gives
   `∑_{u, v} e_u (A^(N−m−p) · ∑_{k ≤ p} c_k A^(p−k))_(u, v)`, which is `0` by step 1.
3. Hence the product is the polynomial `P` of its coefficients below `m + p`
   (`PowerSeries.trunc`), and `deg P < m + p` because `m + p ≥ 1` (`p = 1` when `m = 0`).

*Needs:* 2.2, Tau Ceti `Matrix.natDegree_charpolyRev_le`, `Matrix.charpolyRev_eq_reflect`, Mathlib
`Polynomial.coeff_reflect`, `Matrix.aeval_self_charpoly`, `PowerSeries.coeff_mul`,
`PowerSeries.trunc`.

**Checks.**
- Binary words with no factor `11`, weights `1`, `m = 1`: `det(1 − X A) = 1 − X − X²` and
  `P = 1 + X`, so `∑ f(n) Xⁿ = (1 + X)/(1 − X − X²)`, with `f(n) = 1, 2, 3, 5, 8` for
  `n = 0, …, 4`.
- Stanley's Example 4.7.6, `m = 1`: `P = 1 + X` and `det(1 − X A) = 1 − 2X − X² + X³` (the
  display after his (4.37)).
- Empty alphabet, `m = 1`: there are no indices and `det(1 − X A) = 1`; `P` is `1` if the empty
  word is not in `F` and `0` if it is, of degree `0 < 1` either way.

### Examples

- Cyclic and linear counts with weights: binary words with no factor `11`, `w(0) = 2`,
  `w(1) = 3`, `m = 1`. The transfer matrix is `(2 3; 2 0)`, `det(1 − X A) = 1 − 2X − 6X²`, and
  the linear counts are `1, 5, 16, 62, 220` for `n = 0, …, 4`.

### Dependencies

Layer 1.

## Layer 3: the Goulden–Jackson cluster method

### 3.1 The cluster theorem

Define `wordBlock u i j`, the block of `u` from position `i` to position `j` (positions from `0`).
Define `IsCluster F u M` for a word `u` of length `n` and a finite set `M` of pairs of positions:
`M` is nonempty; each `(i, j) ∈ M` has `i ≤ j` and its block in `F`; some pair starts at `0`; some
pair ends at `n − 1`; and for every `0 < k < n` some `(i, j) ∈ M` has `i < k ≤ j`. Define
`clusterSeries F w`, whose coefficient of `Xⁿ` is the sum over the clusters `(u, M)` with `|u| = n`
of `(−1)^|M| w(u)`. There is no cluster of length `0`.

Prove `avoidSeries_mul_sub_clusterSeries`. If the empty word is not in `F`, then

```
(∑ₙ f(n) Xⁿ) · (1 − (∑ₐ w(a)) X − C(X)) = 1,
```

with `f(n)` the weighted number of words of length `n` avoiding `F` and `C = clusterSeries F w`.

This is the theorem of Goulden and Jackson as presented by Noonan and Zeilberger (pp. 4–7), who
take a finite set of nonempty words none of which is a factor of another, and the weight
`s^(length)`. Here `F` is any set of nonempty words and the letters carry weights in `R`; the
route below is theirs, with the peeling step written for nested occurrences.

*Route* (proved here).
1. Call a pair `(u, M)` with `M` a set of pairs `(i, j)`, `i ≤ j`, whose blocks lie in `F`, a marked
   word, of weight `(−1)^|M| w(u) X^|u|`. For a word `u` let `O(u)` be the set of all such pairs.
   Since `[] ∉ F`, `u` avoids `F` if and only if `O(u)` is empty, and
   `∑_{M ⊆ O(u)} (−1)^|M|` is `1` if `O(u)` is empty and `0` otherwise
   (`Finset.sum_powerset_neg_one_pow_card`). So `∑ₙ f(n) Xⁿ` is the total weight of all marked
   words.
2. Let `(u, M)` be a marked word with `n = |u| ≥ 1`. If no pair of `M` ends at `n − 1`, it is the
   marked word `(u without its last letter, M)` followed by a letter.
3. Otherwise call a chain a sequence of pairs of `M`, each sharing a position with the next, the
   last one ending at `n − 1`; let `i*` be the least start of the first pair of a chain. Every
   pair `(a, b)` of `M` lies either in `[0, i* − 1]` or in `[i*, n − 1]`: if `a < i* ≤ b`, it
   contains position `i*`, shares it with the first pair of a chain starting at `i*`, and gives a
   chain starting at `a`, against the choice of `i*`. The pairs in `[i*, n − 1]`, shifted by `i*`,
   form a cluster on the block from `i*` to `n − 1`: the chain covers that block, and a boundary
   `k` with `i* < k < n` not inside any pair of the chain would split the chain into pairs before
   and after `k`, two consecutive of which could not share a position. The other pairs form a
   marked word on the first `i*` letters.
4. Conversely, a marked word `(u′, M′)` and a cluster `(c, K)` give the marked word `(u′c, M′ ∪ K
   shifted by |u′|)`, whose `i*` is `|u′|`: `K` contains a chain from a pair starting at `0` to
   one ending at `|c| − 1` (follow the pairs across each boundary), and no pair of `M′` shares a
   position with `c`. Steps 3 and 4 are inverse to each other, and weights multiply.
5. Writing `Φ` for the total weight of marked words, steps 2–4 give
   `Φ = 1 + Φ · (∑ₐ w(a)) X + Φ · C`, which is the claim.

*Needs:* Mathlib `Finset.sum_powerset_neg_one_pow_card`, `List.IsInfix`, `PowerSeries.coeff_mul`.

**Checks.**
- Binary words with no factor `11`, weights `1`: the clusters are `1ᵏ⁺¹` with the `k` marks at
  every pair of consecutive positions, `k ≥ 1`, so `C = −X²/(1 + X)` and
  `f = 1/(1 − 2X + X²/(1 + X)) = (1 + X)/(1 − X − X²)`, as in 2.3.
- Noonan–Zeilberger's example (p. 4): alphabet `{E, S, X}`, `F = {SEX, XE}`, weights `1`. The
  clusters are `XE`, `SEX` and `SEXE` (marks `SEX` and `XE`), so `C = −X² − X³ + X⁴`, and
  `f = 1/(1 − 3X + X² + X³ − X⁴)`, with `f(n) = 1, 3, 8, 20, 50` for `n = 0, …, 4`.
- A set with nested words is allowed: `F = {a, aa}` over `{a, b}`, weights `1`. Only the powers of
  `b` avoid `F`, so `f = 1/(1 − X)` and 3.1 says `C = −X`. The only cluster of length `1` is `a`
  with one mark, of sign `−1`; the clusters of length `2` are `aa` with the mark `(0, 1)` together
  with any subset of `{(0, 0), (1, 1)}`, of signs `−1, +1, +1, −1`, adding up to `0`.
- `[] ∉ F` is needed: for `F = {[]}` no word avoids `F`, so the left side is `0`, not `1`.

### 3.2 The cluster linear system

Define `clusterSeriesEnding F w v`, the part of `clusterSeries F w` from the clusters with a pair
ending at the last position whose block is `v`, and the overlap polynomial `overlapPoly w u v`:
the sum, over the lengths `0 < L` with `L < |u|`, `L < |v|` and the last `L` letters of `u` equal
to the first `L` letters of `v`, of `w(v′) X^|v′|`, where `v′` is `v` without its first `L`
letters.

Prove `clusterSeries_linear_system`. Let `F` be a finite set of nonempty words none of which is a
factor of another word of `F`. Then `C = ∑_{v ∈ F} C[v]` and, for every `v ∈ F`,

```
C[v] = −w(v) X^|v| − ∑_{u ∈ F} (u : v) · C[u],
```

with `C[v] = clusterSeriesEnding F w v` and `(u : v) = overlapPoly w u v`. This is Noonan and
Zeilberger's set equations and linear equations (pp. 7–9).

*Route* (proved here, after Noonan–Zeilberger).
1. In a cluster, two pairs ending at the same position have blocks one of which is a suffix of the
   other, hence equal words of equal length: they are the same pair. So exactly one pair ends at
   the last position, and `C = ∑_v C[v]`. Likewise no pair lies inside another, so ordering the
   pairs by their ends orders them by their starts.
2. A cluster in `C[v]` with one pair is `v` itself with the pair `(0, |v| − 1)`: weight
   `−w(v) X^|v|`.
3. Let a cluster in `C[v]` have at least two pairs; remove the last pair `(i, n − 1)` and let
   `(i′, j′)` be the pair with the largest remaining end. Then `i > 0`, since otherwise the other
   pairs would lie inside the removed one; so the boundary `i` lies
   inside some other pair, so `i ≤ j′`; positions after `j′` are covered only by the removed pair.
   The remaining pairs form a cluster on the first `j′ + 1` letters, ending with `u`, the block of
   `(i′, j′)`: a boundary `k ≤ j′` inside the removed pair is inside `(i′, j′)`, since
   `i′ < i < k`. The last `L = j′ − i + 1` letters of `u` are the first `L` letters of `v`, with
   `0 < L < |u|` (as `i′ < i`) and `L < |v|` (as `j′ < n − 1`); the removed letters are `v′`.
4. Conversely a cluster in `C[u]` and such an overlap length `L` give a cluster in `C[v]` by
   appending `v′` and the pair covering the last `|v|` letters; steps 3 and 4 are inverse.
   Removing one pair changes the sign; weights multiply.

*Needs:* 3.1 (definitions), Mathlib `List.IsInfix`, `List.IsSuffix`.

**Checks.**
- Single word `11` over `{0, 1}` with weights `w(0) = 2`, `w(1) = 3`: `(11 : 11) = 3X`, so
  `C[11] = −9X² − 3X · C[11]` and `C = −9X²/(1 + 3X)`. Then
  `f = (1 + 3X)/(1 − 2X − 6X²)`, coefficients `1, 5, 16, 62, 220`, agreeing with the transfer
  matrix of Layer 2.
- Noonan–Zeilberger's example (p. 9): for `F = {PIPI, CACA}` over 26 letters of weight `1`,
  `(PIPI : PIPI) = X²`, `C[PIPI] = C[CACA] = −X⁴/(1 + X²)` and
  `f = (1 + X²)/(1 − 26X + X² − 26X³ + 2X⁴)`.
- The hypothesis that no word is a factor of another is needed: for `F = {a, aa}` over `{a, b}`
  with weights `1`, `(a : aa) = 0` and `(aa : aa) = X`, so the equation for `C[aa]` reads
  `C[aa] = −X² − X · C[aa]` and forces the coefficient `−1` at `X²`. But the four clusters on `aa`
  with a mark `(0, 1)` (with or without `(0, 0)` and `(1, 1)`) have signs adding up to `0`, so
  `C[aa]` has coefficient `0` at `X²`.

### Examples

- For `F = ∅` there are no clusters, and 3.1 gives `f = 1/(1 − (∑ₐ w(a)) X)`.

### Dependencies

Layer 1 (`wordSeries`) and Layer 2 (the definition `Avoids`).

## Layer 4: free submonoids and circular factorisation

### 4.1 Free generation

Define `freeHull B`, the set `B*` of products of words of `B` (the empty word included).

Prove `wordSeries_freeHull_mul`. If `B` freely generates `B*`, that is, Mathlib's
`InformationTheory.IsUniquelyDecodable B` (distinct lists of words of `B` have distinct
concatenations), then `B*(X) · (1 − B(X)) = 1`, with `B*(X) = wordSeries (freeHull B) w` and
`B(X) = wordSeries B w`. `B` may be infinite. This is Stanley's Proposition 4.7.11 (p. 581).

*Route* (proved here, after Stanley's four-line proof).
1. The empty word is not in `B` (`InformationTheory.IsUniquelyDecodable.epsilon_notMem`), so
   `B(X)` has constant coefficient `0`, and `[Xⁿ] B(X)^k` is the sum, over the `k`-tuples of words
   of `B` with lengths adding up to `n`, of the products of their weights (`PowerSeries.coeff_mul`,
   by induction on `k`); it is `0` for `k > n`.
2. Concatenation is a bijection from the finite lists of words of `B` onto `B*`, by unique
   decodability, and preserves weight. So `[Xⁿ] B*(X) = ∑_{k ≤ n} [Xⁿ] B(X)^k`.
3. Hence `[Xⁿ] (B*(X) · (1 − B(X))) = ∑_{k ≤ n} [Xⁿ] B^k − ∑_{k ≤ n−1} [Xⁿ] B^(k+1)`, which is `1`
   for `n = 0` and `0` otherwise.

*Needs:* Mathlib `InformationTheory.IsUniquelyDecodable`,
`InformationTheory.IsUniquelyDecodable.epsilon_notMem`, `PowerSeries.coeff_mul`.

**Checks.**
- `B = {0, 10}` over `{0, 1}`, weights `1`: `B(X) = X + X²` and `B*(X) = 1/(1 − X − X²)`.
- `B = ∅`: `B* = {[]}` and both factors are `1`.
- Unique decodability is needed: `B = {a, aa}` over `{a}` has `B*` all words, `B*(X) = 1/(1 − X)`,
  while `1/(1 − X − X²)` has coefficient `2` at `X²`.

### 4.2 Very pure submonoids

Define `IsVeryPure B`: `B` freely generates `B*`, and `B*` has unique circular factorisation —
whenever `u = b₁ ⋯ b_k` with `bᵢ ∈ B` and the cyclic shift of `u` by `i < |u|` letters lies in `B*`,
`i` is one of the cut points `|b₁ ⋯ b_j|`, `0 ≤ j ≤ k`. This is Stanley's (UCF), pp. 581–582.

Prove `isVeryPure_iff`. If `B` freely generates `B*`, then `B*` is very pure if and only if, for
all words `u`, `v`, `uv ∈ B*` and `vu ∈ B*` imply `u ∈ B*` and `v ∈ B*`. This is Stanley's
Proposition 4.7.12 (pp. 582–583), whose proof is left to the reader there.

*Route* (proved here).
1. Suppose `B*` very pure and `uv`, `vu ∈ B*`. If `v` is empty, `u = uv ∈ B*` and `v ∈ B*`.
   Otherwise write `uv = b₁ ⋯ b_k`; its shift by `i = |u| < |uv|` is `vu ∈ B*`
   (`List.rotate_append_length_eq`), so `|u| = |b₁ ⋯ b_j|` for some `j`, hence `u = b₁ ⋯ b_j` and
   `v = b_(j+1) ⋯ b_k` lie in `B*`.
2. Conversely, let `u = b₁ ⋯ b_k` and let its shift by `i < |u|` lie in `B*`. Write `x` for the
   first `i` letters of `u` and `y` for the rest, so `xy = u ∈ B*` and `yx ∈ B*`. By hypothesis
   `x = c₁ ⋯ c_r` and `y = d₁ ⋯ d_s` with all factors in `B`. Then `b₁ ⋯ b_k = c₁ ⋯ c_r d₁ ⋯ d_s`,
   and unique decodability gives `(b₁, …, b_k) = (c₁, …, c_r, d₁, …, d_s)`, so `i = |b₁ ⋯ b_r|`.

*Needs:* 4.1 (definition), Mathlib `List.rotate_append_length_eq`,
`InformationTheory.IsUniquelyDecodable`.

**Checks.**
- `B = {aa}` over `{a}` is uniquely decodable (prefix-free) and not very pure: the word `aa`
  shifted by one letter is `aa ∈ B*`, but `1` is not a cut point; and `u = v = a` violate the
  second condition.
- `B = {abc, ca, b}` over `{a, b, c}` (Stanley, Figure 4.11) is prefix-free, hence uniquely
  decodable, and not very pure: `abc` shifted by two letters is `cab = ca · b`. With `u = ab` and
  `v = c`, `uv = abc` and `vu = cab` lie in `B*`, but `ab` does not.
- `B = {0, 10}` is prefix-free, hence uniquely decodable, and very pure by the second condition:
  `B*` is the set of binary words with no factor `11` that do not end in `1`; if `uv` and `vu` lie
  in `B*` with `u` nonempty, `u` has no factor `11`, and `u` does not end in `1`, since otherwise
  `vu` would; likewise for `v`.

### 4.3 Counting conjugates by number of factors

Define `conjugateHull C`, the set of cyclic shifts of the words of `C`, and `productsOf B k`, the
words that are products of exactly `k` words of `B`.

Prove `natCast_mul_coeff_productsOf`. If `B*` is very pure, then for all `k` and `n`,
`n f_k(n) = k g_k(n)`, where `f_k(n)` is the weighted number of words of length `n` in
`productsOf B k` and `g_k(n)` the weighted number of distinct words of length `n` that are cyclic
shifts of words of `productsOf B k`. This is Stanley's Lemma 4.7.14 (pp. 583–584).

*Route* (proved here, after Stanley's bijection).
1. Degenerate cases. For `n = 0` the left side is `0`; the right side is `0` because for `k ≥ 1`
   no product of `k` words of `B` is empty (`[] ∉ B`). For `k = 0` and `n ≥ 1` both counts are `0`.
2. Let `n, k ≥ 1` and let `v` be a cyclic shift of some `u ∈ productsOf B k` of length `n`. Let
   `R(v)` be the set of `r < n` with `v` shifted by `r` in `B*`. Take `r₀ ∈ R(v)` and the cut points
   `0 = c₀ < c₁ < ⋯ < c_(k′) = n` of `u₀ = v` shifted by `r₀`. Shifting `u₀` at a cut point gives a
   product of the same factors in cyclic order, and by (UCF) every shift of `u₀` lying in `B*` is at
   a cut point. So `R(v) = {r₀ + c_t mod n : t < k′}` has `k′` elements, and every word of `B*` that
   is a cyclic shift of `v` is a product of exactly `k′` words of `B`; taking it to be `u`,
   `k′ = k`. Write `R(v) = {ρ₀ < ⋯ < ρ_(k−1)}`.
3. The pairs `(u, i)` with `u ∈ productsOf B k` of length `n` and `i < n` have total weight
   `n f_k(n)`; the pairs `(v, j)` with `v` as in step 2 and `j < k` have total weight `k g_k(n)`.
   Send `(u, i)` to `(u shifted by i, j)` where position `i` of `u` lies in its `j`-th factor
   (counted from `0`); weights are preserved.
4. Bijectivity. Given `(v, j)`, a preimage is `(v shifted by ρ_s, (n − ρ_s) mod n)` for some `s`,
   since position `0` of `v` is position `(n − ρ_s) mod n` of `v` shifted by `ρ_s`. The factors of
   `v` shifted by `ρ_s` are the arcs `[ρ_s, ρ_(s+1)), [ρ_(s+1), ρ_(s+2)), …` read cyclically, and
   position `0` of `v` lies in the arc starting at `ρ_(k−1)` (or at `ρ₀ = 0`), whose index in that
   list is `k − 1 − s` (respectively `−s`) modulo `k`. As `s` runs over `0, …, k − 1` this index
   takes each value once, so `(v, j)` has exactly one preimage.

*Needs:* 4.1, 4.2 (definition), Mathlib `List.rotate_rotate`, `List.length_rotate`,
`InformationTheory.IsUniquelyDecodable.epsilon_notMem`.

**Checks.**
- `B = {0, 10}`, weights `1`, `n = 4`, `k = 3`: the products are `0·0·10`, `0·10·0`, `10·0·0`, so
  `f₃(4) = 3`; their cyclic shifts are `0010, 0100, 1000, 0001`, so `g₃(4) = 4`, and
  `4 · 3 = 3 · 4`.
  More generally `f_(m−k)(m) = (m − k choose k)`, and the lemma gives Stanley's Lemma 2.3.4 count
  `g_(m−k)(m) = (m/(m − k)) (m − k choose k)` for `0 ≤ k < m` (Example 4.7.15, p. 584).
- Very purity is needed: for `B = {aa}` over `{a}`, `n = 2`, `k = 1`: `f₁(2) = 1` and `g₁(2) = 1`,
  but `2 · 1 ≠ 1 · 1`.

### 4.4 Cyclic shifts of a very pure submonoid

Prove `conjugateSeries_eq`. If `B*` is very pure, let `B̃ = ∑_{n ≥ 1} g(n) Xⁿ`, where `g(n)` is
the weighted number of distinct words of length `n` that are cyclic shifts of words of `B*`;
in Lean, `B̃ = wordSeries (conjugateHull (freeHull B)) w − 1`. Then

```
B̃ = X · B* · B′     and     X · (B*)′ = B* · B̃,
```

where `′` is Mathlib's formal derivative `d⁄dX`. This is Stanley's Proposition 4.7.13 (p. 583).

*Route* (proved here, after Stanley's first proof, p. 583).
1. The constant coefficient of `wordSeries (conjugateHull (freeHull B)) w` is `1`, from the empty
   word, so `B̃` has coefficients `g(n)` for `n ≥ 1` and `0` at `n = 0`.
2. Let `v` be a cyclic shift of a word of `B*`, of length `n ≥ 1`. By step 2 of 4.3 its cut set
   `R(v)` is determined by `v`; let `b ∈ B` be the factor, read cyclically, whose arc contains
   position `0`, `o < |b|` the position of `v`'s first letter in `b`, and `y ∈ B*` the word read
   around the circle from the end of that arc to its start (the product of the other factors).
   Then `v` is `b y` shifted by `o`.
3. Conversely, for `b ∈ B`, `o < |b|` and `y ∈ B*` with `|b| + |y| = n`, the word `b y` shifted by
   `o` is a cyclic shift of `b y ∈ B*`, and step 2 recovers `(b, o, y)`: `R` of this word consists
   of the shifted cut points of `b y`, by (UCF), and position `0` lies in the arc of `b`. So
   `g(n) = ∑_{b ∈ B} |b| w(b) f(n − |b|)`, `f(i) = [Xⁱ] B*`, which is the first identity, since
   `X B′ = ∑ |b| w(b) X^|b|`.
4. By 4.1, `B*(1 − B) = 1`. Differentiating, `(B*)′(1 − B) = B* B′`; multiplying by `B*` gives
   `(B*)′ = B* B′ B*`, so `X (B*)′ = B* · (X B* B′) = B* B̃` by the first identity.

*Needs:* 4.1, 4.3 (step 2 of its route), Mathlib `PowerSeries.derivative`,
`PowerSeries.coeff_mul`.

Over a commutative `ℚ`-algebra, the second identity is equivalent to Stanley's (4.41),
`B* = exp ∑_{n ≥ 1} g(n) Xⁿ/n`, through Tau Ceti's `PowerSeries.logOf_eq_mk_iff`.

**Checks.**
- `B = {0, 10}`, weights `1`: `g(n) = 1, 3, 4, 7, 11, 18` for `n = 1, …, 6`, the Lucas numbers,
  and `X · B* · B′ = (X + 2X²)/(1 − X − X²)` (Stanley, p. 586, brick coverings of a circle).
- Stanley's example (p. 583): `B = {a, ab}`, `g(4) = w(a)⁴ + 4 w(a)³ w(b) + 2 w(a)² w(b)²`; with
  `w(a) = 2`, `w(b) = 3` this is `184`, also the coefficient of `X⁴` in `X · B* · B′`.
- Very purity is needed: for `B = {aa}` over `{a}`, `B* = 1/(1 − X²)` and `X B* B′` has
  coefficient `2` at `X²`, while `g(2) = 1`.

### Examples

- `B = α`, all one-letter words, and `s = ∑ₐ w(a)`: `B* = α*` is very pure, `B* = 1/(1 − sX)`,
  `B′ = s`, every word is a cyclic shift of a word of `B*`, and `g(n) = sⁿ`. So
  `B̃ = sX/(1 − sX) = X · B* · B′`, and `X (B*)′ = sX/(1 − sX)² = B* · B̃`.

### Dependencies

Layer 1 (`wordSeries`).

## Scope and ownership

Owned here: the transfer matrix of a set of forbidden factors, the cyclic trace formula, the transfer-matrix
count and rationality with a degree bound (Layer 2); clusters, the Goulden–Jackson theorem for
any set of nonempty words and the cluster linear system (Layer 3); the generating function of a
freely generated submonoid, very purity and its characterisation, Stanley's Lemma 4.7.14 and
Proposition 4.7.13 (Layer 4). All of these are over an arbitrary commutative ring of weights.

Not owned here:
- The walk generating function with its adjugate numerator (1.1): Tau Ceti's
  `Matrix.coeff_adjugate_one_sub_X_smul_apply` in coefficient form, with
  `Matrix.natDegree_charpolyRev_le`.
- Walks in simple graphs: Mathlib's `SimpleGraph.adjMatrix_pow_apply_eq_card_walk`. GraphSpectra
  1.3 notes the closed-walk count `tr Aʰ` and does not make it a target.
- Newton's identity `−X Q′/Q = ∑_{n ≥ 1} tr(Aⁿ) Xⁿ` for `Q = det(1 − X A)`, Stanley's Corollary
  4.7.3: DeligneWeightsAndPurity §0.10 (ii) states it for an endomorphism of a finite-dimensional
  vector space over a field, and IharaZetaFunction uses that item. Over every commutative ring it
  is proved in coefficient form in cslib-frontier (below). Combined with 2.1 it gives the
  generating function of the cyclic counts of Layer 2 as `−X Q′/Q`.
- PeriodicNonnegativeMatrices owns the period of a nonnegative matrix through closed walks of its
  graph; PeriodicPointsOfHyperbolicToralAutomorphisms owns the dynamical zeta function of toral
  automorphisms; DirectedMatrixTreeAndBEST counts de Bruijn sequences.
- CombinatoricsOfWords owns Lyndon words, the Chen–Fox–Lyndon factorisation and the count of
  necklaces. The free monoid `α*` with `B = α` is a very pure case of Layer 4; nothing there is
  restated.
- EntropyAndSourceCoding and Mathlib own prefix-free and uniquely decodable codes with the Kraft
  and Kraft–McMillan inequalities. 4.1 uses Mathlib's definition and is an identity of generating
  functions, not an inequality.
- Not treated: Stanley's Corollary 4.7.4 (spectral decomposition for symmetric matrices, a
  consequence of the spectral theorem); the degree bound `deg < n₀` of Theorem 4.7.2 in terms of
  the multiplicity of the eigenvalue `0`; the extensions of the cluster method in Noonan–Zeilberger
  beyond the basic version (counting occurrences, several weights per factor).

Related formal work:
- cslib-community/cslib-frontier (commit `2fa0fb67`),
  `CslibFrontier/Foundations/LinearAlgebra/Matrix/Charpoly/TraceExponential.lean`, proves
  `Matrix.charpolyRev_newton`, Newton's recurrence between the coefficients of
  `Matrix.charpolyRev M` and the traces of the powers of `M` over every commutative ring, and
  Jacobi's formula `Matrix.derivative_det_adjugate` for matrices of polynomials.
- facebookresearch/atlas-lean (commit `f99a5a5dc`), `MathlibExt/LinearAlgebra/TraceNewton.lean`,
  proves the same recurrence (`trace_cayley_hamilton_newton`) over every commutative ring.
- rwst/lean-code (commit `014ffa377d`), `unsorted/gf-cyc.lean`, defines `cycGF M = ∑ₖ tr(Mᵏ) Xᵏ`
  for a matrix `M` over a semiring and, over a commutative ring, proves `cycGF_eq_trace_inv` and
  `det_oneSubXSmul_mul_cycGF`, `det(1 − X M) · cycGF M = tr adj(1 − X M)`. Its link between
  closed walks and cyclic words is not proved there, and it has no forbidden factors; 2.1
  is that link for the transfer matrix of a set of factors.
- facebookresearch/atlas-lean (commit `d2b9adebff`),
  `CSLibExt/Bioinformatics/Motifs/PatternCount/Automaton.lean`, proves
  `sum_weight_mul_pow_countFrom`: for a deterministic automaton recognising the texts that end
  with a word of a finite set `W`, unambiguous on contexts of `d` letters, the sum of
  `wt(x) y^N(x)` over the words of length `ℓ ≥ d`, with `N(x)` the occurrences ending after
  position `d`, is a product of transfer matrices. Its matrices are indexed by automaton states
  and occurrences ending within the first `d` letters are not counted; 2.2 is the count of avoiders
  with the matrix on words of length `m`, and the rationality 2.3 and the cyclic count 2.1 are
  not there.
- facebookresearch/atlas-lean (commit `952c23a207`),
  `MathlibExt/Algebra/FreeMonoid/StableSubmonoid.lean`, proves
  `isFreeSubmonoid_iff_isStableSubmonoid` (a submonoid of a free monoid is free if and only if it
  is stable). Layer 4 takes freeness as Mathlib's unique decodability and treats generating
  functions and very purity, which that file does not.
- The ancillary Lean files of R. Chandelkar and S. S. Chadha, arXiv:2609.30817v2,
  `proof/Proof/AutomatonSeries.lean`, prove `root_series_identity`: for a finite set `C` of
  nonempty words, `(1 − ∑_{c ∈ C} X^|c|)` times a path series of the flower automaton of `C` over
  `ℚ` is a polynomial. It assumes no unique decodability and is not the identity
  `B*(X) (1 − B(X)) = 1` of 4.1.
- No Lean formalisation of the factor-avoiding counts, the cluster method or the free-monoid
  results of Layer 4 was found in Mathlib, Tau Ceti, cslib, cslib-frontier, atlas-lean, LeanPool,
  math-proof/lemma, Math-Formalization, formal-conjectures, physlib or the developments above.

## Exact supplier contracts

### From Mathlib

- `Matrix.charpolyRev` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean`): for a square matrix
  `M` over a commutative ring, `det (1 - (X : R[X]) • M.map C)`; `Matrix.eval_charpolyRev`: its
  value at `0` is `1`.
- `Matrix.aeval_self_charpoly` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`): the
  Cayley–Hamilton theorem `χ_A(A) = 0` over a commutative ring; `Polynomial.coeff_reflect`.
- `PowerSeries.coeff_mul`, `PowerSeries.trunc`, `PowerSeries.derivative` (notation `d⁄dX`).
- `InformationTheory.IsUniquelyDecodable` and `InformationTheory.IsUniquelyDecodable.epsilon_notMem`
  (`Mathlib/InformationTheory/Coding/UniquelyDecodable.lean`): distinct lists of words of `S` have
  distinct concatenations; then `[] ∉ S`.
- `List.IsInfix` (`<:+:`), `List.IsPrefix`, `List.IsSuffix`, `List.rotate`,
  `List.rotate_append_length_eq`, `List.rotate_rotate`, `List.length_rotate`.
- `Finset.sum_powerset_neg_one_pow_card`, `Matrix.trace`, `Matrix.mul_apply`.

### From Tau Ceti

- `Matrix.coeff_adjugate_one_sub_X_smul_apply`
  (`TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`): the coefficient of `Xᵐ` in the entry
  `(i, j)` of the adjugate of `1 − X • A.map C` is `(∑_{k ≤ m} c_k • A^(m−k)) i j`, with `c_k` the
  coefficients of `Matrix.charpolyRev A`. Cited in 1.1.
- `Matrix.natDegree_charpolyRev_le` and `Matrix.charpolyRev_eq_reflect` (same file): `det(1 − X A)`
  has degree at most `|ι|` and is the reflection of the characteristic polynomial at `|ι|`.
  Used in 2.3.
- `PowerSeries.logOf_eq_mk_iff` (`TauCeti/RingTheory/PowerSeries/Log.lean`): over a commutative
  `ℚ`-algebra, for `f` with constant coefficient `1`, `logOf f = mk (n ↦ n⁻¹ • s n)` if and only
  if `mk (n ↦ s (n + 1)) * f = d⁄dX f`. Used only in the remark after 4.4.

## References

- Richard P. Stanley, *Enumerative Combinatorics*, Volume 1, second edition, version of 15 July
  2011, https://math.mit.edu/~rstan/ec/ec1.pdf; page numbers are the printed ones. §4.7.1,
  Theorems 4.7.1 and 4.7.2, Corollary 4.7.3 (pp. 573–575); Examples 4.7.6 and 4.7.7 and
  Proposition 4.7.8 (pp. 577–578); §4.7.4: Proposition 4.7.11 (p. 581), unique circular
  factorisation (pp. 581–582), Proposition 4.7.12 (pp. 582–583), Proposition 4.7.13 with its two
  proofs and Lemma 4.7.14 (pp. 583–584), Examples 4.7.15 and 4.7.16 (pp. 584–586).
- John Noonan and Doron Zeilberger, *The Goulden–Jackson cluster method: extensions, applications
  and implementations*, Journal of Difference Equations and Applications 5 (1999), 355–377;
  arXiv:math/9806036v1, https://arxiv.org/abs/math/9806036v1. "The most basic version" (pp. 4–9):
  marked words and clusters (pp. 4–7), the cluster theorem (p. 7), set equations and linear
  equations (pp. 7–9), examples (pp. 4 and 9).
- I. P. Goulden and D. M. Jackson, *An inversion theorem for cluster decompositions of sequences
  with distinguished subsequences*, J. London Math. Soc. (2) 20 (1979), 567–576, the origin of the
  method, as cited by Noonan–Zeilberger.
