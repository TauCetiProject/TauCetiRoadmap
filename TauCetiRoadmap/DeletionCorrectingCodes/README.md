# Roadmap: deletion-correcting codes

**Summary.** This roadmap develops the combinatorics of codes that correct deletions of letters,
the error model of a channel that loses symbols without saying where. Its objects are words over
a finite alphabet with `q` letters; the number of runs `r(x)` of a word (maximal blocks of equal
consecutive letters); the deletion ball `D_s(x)`, the words obtained from `x` by deleting `s`
letters, and the insertion ball `I_s(x)`; codes, which correct `s` deletions when the deletion
balls of distinct codewords are disjoint; the binary Varshamov–Tenengolts codes `VT_a(n)`, the
binary words `x₁ … xₙ` with `∑ i xᵢ ≡ a (mod n + 1)`; and Tenengolts' codes over `q` letters.

The headline theorems are these.

- Levenshtein's equivalence: for words of a common length `n` and `s ≤ n`, a code corrects `s`
  deletions exactly when it corrects `s` insertions. The insertion ball of every word of length
  `n` over a nonempty alphabet has `∑_{i ≤ s} C(n + s, i) (q − 1)^i` words, independently of the
  word, while the deletion ball of one letter has exactly `r(x)` words.
- Every Varshamov–Tenengolts code is a perfect single-deletion-correcting code: each binary word of
  length `n − 1` arises by one deletion from exactly one word of `VT_a(n)`.
- Their sizes: `2(n + 1) |VT_a(n)|` is the sum of `c_d(a) 2^{(n+1)/d}` over the odd divisors `d`
  of `n + 1`, with `c_d` the Ramanujan sum; so `VT_0(n)` is the largest of them and
  `2^n ≤ (n + 1) |VT_0(n)|`. Against this, every single-deletion-correcting code of words of
  length `n ≥ 2` over `q ≥ 2` letters has `(q − 1)(n − 1) |C| ≤ q^n − q`
  (Kulkarni–Kiyavash), so the largest binary code has between `2^n/(n + 1)` and
  `(2^n − 2)/(n − 1)` words.
- Tenengolts' code over `q` letters, defined through the ascent pattern of a word and the sum of its
  letters, corrects one deletion.

The roadmap is self-contained over Mathlib's lists, sublists and finite sets. It copies the
Ramanujan sums from CircleMethodThreePrimes (Layer 0) and uses their divisor formula. It is the
deletion-metric counterpart of BoundsOnCodes, which treats the Hamming metric.

Layer 1 counts deletion and insertion balls and proves Levenshtein's equivalence. Layer 2 treats
the binary Varshamov–Tenengolts codes: perfection, the exact size, the maximality of `VT_0(n)` and
the upper bound for all codes. Layer 3 proves that Tenengolts' codes over `q` letters correct one
deletion, reducing to Layer 2 through the ascent word.

## Conventions

1. A word over an alphabet `α` is a list; `|x|` is its length and `xᵢ` its `i`-th letter, counted
   from `1` in the README. For a finite alphabet, `words n` is the finite set of words of length
   `n` and `q` is the number of letters.
2. `r(x)`, the number of runs, is the length of `x` with each block of equal consecutive letters
   collapsed to one letter (`List.destutter (· ≠ ·)`); `r([]) = 0`.
3. `D_s(x)` is the set of subsequences (Mathlib `List.Sublist`) of `x` of length `|x| − s`; it is
   empty when `s > |x|`. `I_s(x)` is the set of words of length `|x| + s` that contain `x` as a
   subsequence. Thus `y ∈ D_s(x)` exactly when `x ∈ I_s(y)`.
4. A code is a set `C` of words. It corrects `s` deletions when `D_s(x) ∩ D_s(y) = ∅` for all
   distinct `x, y ∈ C`, and `s` insertions when the same holds for `I_s`.
5. Binary words are lists of `Bool`, read as `0` (`false`) and `1` (`true`). The checksum of a
   binary word is `σ(x) = ∑_{i=1}^{|x|} i xᵢ`, and `VT_a(n)` is the set of binary words of length
   `n` with `σ(x) ≡ a (mod n + 1)`, for every natural `a` (Mathlib `Nat.ModEq`).
6. `e(t) = exp(2πit)` and the Ramanujan sum `c_d(a) = ∑ e(ba/d)` over `0 ≤ b < d` with
   `gcd(b, d) = 1` are the definitions `expTwoPiI` and `ramanujanSum` of CircleMethodThreePrimes
   §§0.1–0.2, copied verbatim.
7. Over the alphabet `Fin q = {0, …, q − 1}` with its order, the ascent word of `x` is the binary
   word of length `|x| − 1` whose `i`-th letter is `1` exactly when `xᵢ ≤ xᵢ₊₁`.

## Layer 1: deletion and insertion balls

### 1.0 Definitions

Define `runs`, `words`, `deletionBall`, `insertionBall`, `IsDeletionCorrecting` and
`IsInsertionCorrecting` as in Conventions 1–4. A word `x` of length `n` with `r` runs is
`x = a₁^{l₁} a₂^{l₂} … a_r^{l_r}` with `aⱼ ≠ aⱼ₊₁` and all `lⱼ ≥ 1`; the routes below use this
run decomposition.

**Checks.**

- `r(0010) = 3`, `r(0000) = 1`, `r(0101) = 4`, `r([]) = 0`.
- `D_1(0010) = {010, 000, 001}`: deleting either of the first two letters gives `010`.
- `D_2(0101) = {01, 00, 10, 11}` and `D_3(01) = ∅`.
- `I_1(01) = {001, 010, 011, 101}` over `{0, 1}`; also `|I_1(00)| = 4`.

### 1.1 One deletion

`card_deletionBall_one`: `|D_1(x)| = r(x)` for every word `x` over any alphabet with decidable
equality, including the empty word.

(Proved here; stated in Sloane, §2, "Optimality", and as equation (4) of Kulkarni–Kiyavash.)
Route: deleting any letter of the `j`-th run gives the same word `zⱼ`, in which `lⱼ` drops by one;
so `D_1(x) = {z₁, …, z_r}`. For `j < k` the words `zⱼ` and `zₖ` differ at position
`l₁ + ⋯ + lⱼ`: there `zⱼ` carries `aⱼ₊₁` (the run `j + 1` exists since `j < k ≤ r`) and `zₖ`
carries `aⱼ ≠ aⱼ₊₁`. Hence `|D_1(x)| = r`. For `x = []` both sides are `0`.

*Needs:* Mathlib `List.Sublist`, `List.destutter`.

### 1.2 The run bound

`card_deletionBall_le`: `|D_s(x)| ≤ C(r(x) + s − 1, s)` for every `s` and every word `x` (natural
subtraction; for `x = []` and `s = 0` both sides are `1`).

(Proved here.) Route: deleting `s` letters removes `tⱼ` letters from the `j`-th run with
`∑ tⱼ = s`, and the result depends only on `(t₁, …, t_r)`, since the letters of a run are
interchangeable. So `D_s(x)` is the image of a subset of the multisets of size `s` on `r` runs,
whose number is `C(r + s − 1, s)` (Mathlib `Sym.card_sym_eq_choose`). For `r = 0` and `s ≥ 1` the
deletion ball is empty and the bound is `C(s − 1, s) = 0`.

*Needs:* 1.0; Mathlib `Sym.card_sym_eq_choose`.

### 1.3 The largest binary deletion ball

`isGreatest_card_deletionBall`: for `k < n`, the largest value of `|D_k(u)|` over binary words `u`
of length `n` is `g(n, k) = ∑_{i=0}^{k} C(n − k, i)`, and the alternating word `0101…` of length
`n` attains it.

(Sloane, Theorems 5.2 and 5.3, after Calabi, Levenshtein and Hirschberg; the upper bound is proved
here, the attainment is Sloane's proof of Theorem 5.3.) Route for the upper bound, by induction on
`n`, proving `|D_k(u)| ≤ g(n, k)` for all `k ≤ n` (at `k = n` both sides are `1`). Write
`u = a v` with `|v| = n − 1`, and let `m ≥ 1` be the length of the first run of `u`. A word
`y ∈ D_k(u)` starting with `a` is `a y'` with `y'` a subsequence of `v` (match the first letter of
`y` to `u₁`), so `y' ∈ D_k(v)`. A word `y ∈ D_k(u)` starting with `ā ≠ a` exists only if `m ≤ k`
and `m < n`; then the first `ā` of `u` is at position `m + 1` and `y = ā y'` with
`y' ∈ D_{k−m}(w)`, `w = u_{m+2} … u_n`, `|w| = n − m − 1 ≥ k − m`. So
`|D_k(u)| ≤ g(n − 1, k) + g(n − m − 1, k − m)`, the second term present only when `m ≤ k`. Since
`g(n − m − 1, k − m) = ∑_{i ≤ k−m} C(n − k − 1, i) ≤ ∑_{i ≤ k−1} C(n − k − 1, i)` and Pascal's rule
gives `∑_{i ≤ k} C(n − k − 1, i) + ∑_{i ≤ k−1} C(n − k − 1, i) = g(n, k)`, the bound follows; for
`k = 0` the second term is absent and `|D_0(u)| = 1`. Attainment (Sloane's proof of Theorem 5.3):
for the alternating word, `D_k(0101…)` is the disjoint union of the words of `D_k` that start with
`0` and those that start with `1`, and by (23) of Sloane their numbers are the sizes of the
corresponding sets for `(n − 1, k)` and `(n − 2, k − 1)`; so the sizes satisfy the recurrence
`g(n, k) = g(n − 1, k) + g(n − 2, k − 1)` of the upper bound, with the same initial values.

**Checks.**

- `n = 4, k = 2`: `g = C(2,0) + C(2,1) + C(2,2) = 4 = |D_2(0101)|`, while `|D_2(0011)| = 3`.
- The maximum over all binary words equals `g(n, k)` for every `k < n ≤ 10`.

*Needs:* 1.0; Mathlib `Nat.choose`, `Finset.sum_range_succ`.

### 1.4 The insertion ball

`card_insertionBall`: over a finite nonempty alphabet with `q` letters,
`|I_s(x)| = ∑_{i=0}^{s} C(|x| + s, i) (q − 1)^i` for every word `x` and every `s`.

(Kulkarni–Kiyavash, equation (5); proved here.) Route: let `n = |x|` and
`N = n + s`. A word `w` of length `N` contains `x` exactly when it has a leftmost embedding
`p₁ < ⋯ < pₙ`; this embedding is characterised by `w_{pⱼ} = xⱼ` and `w_i ≠ xⱼ` for
`pⱼ₋₁ < i < pⱼ` (`p₀ = 0`), the letters after `pₙ` being free. Hence `|I_s(x)|` is
`∑ (q − 1)^{pₙ − n} q^{N − pₙ}` over the position tuples, a number depending only on `n`, `N`
and `q` (for `n = 0` it is `q^N`). Evaluate at the constant word `x = cⁿ` (the alphabet is
nonempty): `w` contains `cⁿ` exactly when it has at least `n` letters `c`, and there are
`∑_{j=n}^{N} C(N, j) (q − 1)^{N−j} = ∑_{i=0}^{s} C(N, i) (q − 1)^i` such words.

**Checks.**

- `x = 01`, `q = 2`, `s = 1`: `C(3, 0) + C(3, 1) = 4` (see 1.0). `q = 3`, `x = 0`, `s = 1`:
  `1 + 2·2 = 5` words `00, 01, 02, 10, 20`.
- The hypothesis that the alphabet is nonempty is needed: over the empty alphabet with `x = []`
  and `s = 1` there is no word of length `1`, while the formula gives `C(1, 0) = 1`.

*Needs:* 1.0; Mathlib `Nat.choose`, `add_pow`.

### 1.5 Levenshtein's equivalence

`isDeletionCorrecting_iff_isInsertionCorrecting`: over a finite alphabet, a code all of whose
words have length `n` corrects `s` deletions if and only if it corrects `s` insertions, for every
`s ≤ n`.

(Kulkarni–Kiyavash, Lemma 2.1, citing Levenshtein (1966), stated there without proof; the proof is
given here.) Route: it suffices that for `|x| = |y| = n` and `s ≤ n`, `D_s(x) ∩ D_s(y) ≠ ∅` if and
only if `I_s(x) ∩ I_s(y) ≠ ∅`. If `z` is a common subsequence of length `n − s`, split
`x = x₀ z₁ x₁ z₂ ⋯ z_{n−s} x_{n−s}` and `y = y₀ z₁ y₁ ⋯ z_{n−s} y_{n−s}` along embeddings of `z`;
then `x₀ y₀ z₁ x₁ y₁ z₂ ⋯ z_{n−s} x_{n−s} y_{n−s}` contains both `x` and `y` and has length
`2n − (n − s) = n + s`. Conversely, if `w` of length `n + s` contains `x` and `y`, their sets of
positions in `w` have `n` elements each and so share at least `n − s`; the letters of `w` at any
`n − s` shared positions form a common subsequence of `x` and `y` of length `n − s`.

**Checks.**

- The hypothesis `s ≤ n` is needed: for `x = 0`, `y = 1` and `s = 2` both deletion balls are
  empty, so the code `{0, 1}` corrects two deletions, but `010 ∈ I_2(0) ∩ I_2(1)`.
- For `q ∈ {2, 3}`, `n ≤ 5` and `n ≤ 3` respectively, and all `s ≤ n`, the two intersections are
  nonempty for the same pairs.

*Needs:* 1.0; Mathlib `List.Sublist`.

### Examples

- `{000, 111}` corrects one deletion; `{0000, 0011, 1100, 1111}` corrects one deletion
  (Sloane, §2), as does `VT_0(4)` (Layer 2).

### Dependencies

Mathlib only: `List.Sublist`, `List.destutter`, `Finset`, `Sym.card_sym_eq_choose`, `Nat.choose`.

## Layer 2: Varshamov–Tenengolts codes

### 2.0 Definitions

Define `vtSyndrome x = σ(x)` and `vtCode n a = VT_a(n)` (Convention 5), and copy `expTwoPiI` and
`ramanujanSum` verbatim from CircleMethodThreePrimes §§0.1–0.2 (Convention 6).

**Checks.**

- `VT_0(4) = {0000, 1001, 0110, 1111}`; `VT_2(3) = {010, 111}`.
- The positions count from `1`: with weights `0, 1, …, n − 1` instead, the code for `n = 2` and
  `a = 0` would be `{00, 10}`, whose deletion balls `{0}` and `{0, 1}` meet.

### 2.1 Perfection

`vtCode_perfect`: for every `n`, every natural `a` and every binary word `y` of length `n − 1`,
exactly one `x ∈ VT_a(n)` has `y ∈ D_1(x)`. In particular `VT_a(n)` corrects one deletion
(Levenshtein 1965), and by 1.5 one insertion.

(Levenshtein (1992), cited in Sloane, §2, where the argument is not reproduced; proved here,
refining the decoding argument of Sloane, §2.) Route: let `w` be the number of ones of `y`. The
words `x` with `y ∈ D_1(x)` are the one-letter insertions into `y`. Inserting a `0` with `R` ones
to its right raises the checksum by `R ∈ {0, …, w}`, and the word obtained depends only on `R`
(the `0` goes between the `(w − R)`-th and `(w − R + 1)`-th one of `y`). Inserting a `1` with `L`
zeros to its left puts it at position `1 + L + L₁`, where `L₁` ones precede it, and shifts the
`R₁ = w − L₁` ones after it; it raises the checksum by `1 + L + w ∈ {w + 1, …, n}`, and the word
obtained depends only on `L ∈ {0, …, n − 1 − w}`. So `x ↦ σ(x) − σ(y)` is a bijection from the
one-letter insertions into `y` onto `{0, 1, …, n}`, a complete residue system modulo `n + 1`, and
exactly one insertion has checksum `≡ a`.

**Checks.**

- `n = 3`, `a = 2`, `y = 01`: the insertions are `001, 010, 011, 101` with checksums `3, 2, 5, 4`,
  and only `010 ∈ VT_2(3)`.
- For all `n ≤ 12` and `0 ≤ a ≤ n`, the balls `D_1(x)`, `x ∈ VT_a(n)`, partition the `2^{n−1}`
  words of length `n − 1`.

*Needs:* 1.0.

### 2.2 The size of `VT_a(n)`

`card_vtCode`: for all natural `n` and `a`, in `ℂ`,
`2(n + 1) |VT_a(n)| = ∑_{d ∣ n+1, d odd} c_d(a) 2^{(n+1)/d}`.

(Sloane, Theorem 2.2, with the Ramanujan sum in its exponential form, which is the sum Sloane's
proof arrives at before simplifying; the case `a = 0` is due to Varshamov, Sloane, Remark 2.4.)
Route (Sloane's proof): put `m = n + 1` and `ξ = e(1/m)`. By orthogonality of characters of `ℤ/m`,
`m |VT_a(n)| = ∑_{j=0}^{m−1} ξ^{−ja} ∏_{k=1}^{n} (1 + ξ^{jk})`. If `ξ^j` has order `d` (so
`d ∣ m`), the factors run `m/d` times through `1 + ζ` for the `d`-th roots of unity `ζ`, the
factor `k = 0` (value `2`) being omitted, and `∏_ζ (1 + ζ) = 1 − (−1)^d` (evaluate
`z^d − 1 = ∏_ζ (z − ζ)` at `z = −1`). So the product is `2^{m/d − 1}` for odd `d` and `0` for
even `d`. The `j` with `ξ^j` of order `d` are `j = bm/d` with `0 ≤ b < d`, `gcd(b, d) = 1`, and
`∑_b e(−ba/d) = c_d(−a) = c_d(a)` by CircleMethodThreePrimes 0.2
(`CircleMethodThreePrimes.ramanujanSum_eq_sum_divisors`, whose right side depends on `a`
only through which divisors of `d` divide `a`).

**Checks.**

- `n = 8`, `a = 3`: `c₁ = 1`, `c₃(3) = 2`, `c₉(3) = μ(9) + 3μ(3) = −3`, and
  `2⁹ + 2·2³ − 3·2 = 522 = 18 · 29`; Sloane's Table 1 gives `|VT_3(8)| = 29`.
- `n = 0`: `VT_a(0) = {[]}` and `2 = c₁(a) · 2`.
- The formula holds for all `n ≤ 14` and `a ≤ 2n + 3`, with `c_d` evaluated both by the
  exponential sum and by the divisor formula.

*Needs:* 2.0; CircleMethodThreePrimes 0.2
(`CircleMethodThreePrimes.ramanujanSum_eq_sum_divisors`); Mathlib `Nat.divisors`, roots of unity.

### 2.3 `VT_0(n)` is the largest

`card_vtCode_le_card_vtCode_zero`: `|VT_a(n)| ≤ |VT_0(n)|` for every `a`, and
`2^n ≤ (n + 1) |VT_0(n)|`.

(Sloane, Corollary 2.3(iii), left inequality, and (10); Varshamov (1965).) Route: each `c_d(a)`
is a sum of `φ(d)` numbers of modulus `1`, so `Re c_d(a) ≤ φ(d) = c_d(0)` (`Nat.totient` counts
the same residues). Taking real parts in 2.2 gives
`2(n + 1)|VT_a(n)| ≤ 2(n + 1)|VT_0(n)|`. The codes `VT_0(n), …, VT_n(n)` partition the `2^n`
binary words of length `n`, so `2^n ≤ (n + 1)|VT_0(n)|`.

**Checks.**

- `n = 8`: the sizes for `a = 0, …, 8` are `30, 28, 28, 29, 28, 28, 29, 28, 28`, summing to
  `256 = 2⁸ ≤ 9 · 30`.
- `|VT_0(n)|` for `n = 0, …, 12` is `1, 1, 2, 2, 4, 6, 10, 16, 30, 52, 94, 172, 316`.

*Needs:* 2.2; Mathlib `Nat.totient`.

### 2.4 An upper bound for all single-deletion-correcting codes

`card_mul_le_of_isDeletionCorrecting`: if `C` is a code of words of length `n ≥ 2` over an alphabet
with `q ≥ 2` letters and corrects one deletion, then `(q − 1)(n − 1)|C| ≤ q^n − q`.

(Kulkarni–Kiyavash, Theorem 3.1; the route is their fractional-transversal argument written
directly.) Route: for a word `z` of length `n − 1 ≥ 1` put `w(z) = 1/r(z)`. Deleting a letter
never increases the number of runs (a run loses a letter, or disappears and its neighbours may
merge), so for `x ∈ C`, `∑_{z ∈ D_1(x)} w(z) ≥ |D_1(x)|/r(x) = 1` by 1.1. The balls `D_1(x)`,
`x ∈ C`, are disjoint, hence `|C| ≤ ∑_z w(z)` over all words of length `n − 1`. A word of length
`ℓ = n − 1` with exactly `r` runs is fixed by its first letter, the `r − 1` later run letters and
the run lengths, so there are `q (q − 1)^{r−1} C(ℓ − 1, r − 1)` of them, and with
`C(ℓ − 1, r − 1)/r = C(ℓ, r)/ℓ`,
`∑_z w(z) = q/((q − 1)ℓ) ∑_{r=1}^{ℓ} C(ℓ, r)(q − 1)^r = (q^n − q)/((q − 1)(n − 1))`.

**Checks.**

- `n = 2`, `q = 2`: the bound `|C| ≤ 2` is attained by `{00, 11}`.
- For `q = 2` and `n = 2, …, 6` the largest single-deletion-correcting codes have
  `2, 2, 4, 6, 10` words (Sloane, (1)), against `(2^n − 2)/(n − 1) = 2, 3, 14/3, 15/2, 62/5`. For
  `q = 3` and `n = 2, 3`: `3, 5` words against `3, 6`.
- For `q ∈ {2, 3}`, the identity `∑_z 1/r(z) = (q^n − q)/((q − 1)(n − 1))` holds exactly for
  `n ≤ 10` and `n ≤ 6`.

*Needs:* 1.1; Mathlib `Nat.choose`, `add_pow`, `Finset.card_biUnion`.

### Examples

- With 2.3, the largest binary single-deletion-correcting code of length `n ≥ 2` has between
  `2^n/(n + 1)` and `(2^n − 2)/(n − 1)` words; Levenshtein's asymptotic `2^n/n` follows.

### Dependencies

Layer 1; CircleMethodThreePrimes 0.1–0.2 (definitions copied,
`CircleMethodThreePrimes.ramanujanSum_eq_sum_divisors`).

## Layer 3: Tenengolts' codes

### 3.0 Definitions

Define `ascents x` (Convention 7) and, for natural `q, n, a, b`, Tenengolts' code
`tenengoltsCode q n a b`: the words `x` of length `n` over `Fin q` with
`σ(ascents x) ≡ a (mod n)` and `x₁ + ⋯ + xₙ ≡ b (mod q)`. With letters `s₀ … s_{n−1}` this is the
code `VT_{a,b}(n)` of Abroshan, Venkataramanan and Guillén i Fàbregas, §II.B, equations (8)–(10).

**Checks.**

- `ascents (2, 0, 0, 1) = 011`.
- The sum condition is needed: for `q = 3`, `n = 2` and `a = 1`, the ascent condition alone
  admits `01` and `02`, which have the same ascent word `1`, and `0 ∈ D_1(01) ∩ D_1(02)`.

### 3.1 Tenengolts' theorem

`isDeletionCorrecting_tenengoltsCode`: for all natural `q, n, a, b`, Tenengolts' code corrects one
deletion.

(Tenengolts (1984), as restated by Abroshan, Venkataramanan and Guillén i Fàbregas, §II.B; the
proof is given here.) Route: let `x, x'` be codewords with a common word `y ∈ D_1(x) ∩ D_1(x')`;
then `n ≥ 1`.

1. The deleted letters agree: both are `v`, the residue of `b − ∑ yᵢ` modulo `q` in `{0, …, q − 1}`.
2. `ascents y ∈ D_1(ascents x)`: write `βᵢ = [xᵢ ≤ xᵢ₊₁]` and let `x_p` be deleted. For `p = 1`
   or `p = n`, `ascents y` drops `β₁` or `βₙ₋₁`. For `1 < p < n` the letters `β_{p−1}, β_p` are
   replaced by `[x_{p−1} ≤ x_{p+1}]`, which equals `1` if both are `1` (transitivity) and `0` if
   both are `0`, so it is one of them. Since `ascents x` and `ascents x'` lie in `VT_a(n − 1)`
   (length `n − 1`, checksum modulo `n`), 2.1 gives `ascents x = ascents x'` (for `n = 1`
   both are empty).
3. `x = x'`: both arise from `y` by inserting `v`, say before `y_p` and before `y_{p'}` with
   `p < p'`. Put `w = y_p … y_{p'−1}`, of length `L ≥ 1`. The blocks `v w₁ … w_L` of `x` and
   `w₁ … w_L v` of `x'` occupy the same positions, and the words agree elsewhere. Comparing the `L`
   ascent letters inside the block gives `[v ≤ w₁] = [w₁ ≤ w₂] = ⋯ = [w_{L−1} ≤ w_L] = [w_L ≤ v]`
   (for `L = 1`: `[v ≤ w₁] = [w₁ ≤ v]`). If all are `1`, then `v ≤ w₁ ≤ ⋯ ≤ w_L ≤ v` and the block
   is constant; they cannot all be `0`, since `v > w₁ > ⋯ > w_L > v` is impossible (and for
   `L = 1` one of `v ≤ w₁`, `w₁ ≤ v` holds). So the blocks coincide and `x = x'`.

**Checks.**

- For `q ≤ 4` and small `n` (`n ≤ 7`, `8`, `6`, `5` for `q = 1, 2, 3, 4`) and all `a ≤ n`,
  `b ≤ q`, the deletion balls of distinct codewords are disjoint.

*Needs:* 2.1; Mathlib `List.zipWith`, `Fin q`.

### Examples

- `q = 2`: Tenengolts' code is a binary single-deletion-correcting code different from `VT_a(n)`;
  for `n = 3`, `a = 0`, `b = 0` it is `{000, 011}`.

### Dependencies

Layer 2 (2.1).

## Scope and ownership

Owned here: runs, deletion and insertion balls of words over any alphabet, deletion- and
insertion-correcting codes, the binary Varshamov–Tenengolts codes and Tenengolts' codes over `q`
letters, with the theorems 1.1–1.5, 2.1–2.4 and 3.1.

Already in the libraries or on main, and therefore not targets:

- subsequences, `List.destutter`, multisets and binomial counts (Mathlib);
- the additive character, the Ramanujan sums and their divisor formula (CircleMethodThreePrimes,
  Layer 0); this roadmap copies the two definitions and cites the formula;
- codes in the Hamming metric and their bounds (BoundsOnCodes; Tau Ceti `InformationTheory/Coding`),
  a different metric.

Not treated: codes correcting several deletions (beyond the ball bounds of Layer 1), the exact
size of `D_2(x)`, Ginzburg's lower bound `|VT_a(n)| ≥ |VT_1(n)|`, Sloane's conjecture that `VT_0(n)`
is optimal, the edit distance with substitutions, and decoding procedures. The deletion distance
as half the least number of insertions and deletions, and its identity with
`|x| + |y| − 2 LCS(x, y)`, are formalised in the outside work described below.

**Prior formalization.** No public Lean development of deletion balls, Varshamov–Tenengolts codes
or Tenengolts' codes was found in Mathlib (including `Archive/` and `Counterexamples/`), Tau Ceti,
cslib-community/cslib-frontier, facebookresearch/atlas-lean, LeanPool/lean-pool, math-proof/lemma,
Arthur742Ramos/Math-Formalization, google-deepmind/formal-conjectures, leanprover-community/physlib,
leanprover/cslib, or4nge19/MCMC, or4nge19/SpinGlass, bjbraams/lean-CA, bjbraams/lean-CKMA,
bjbraams/lean-NASC, wurtylex/LeanECC or Axiomatic-AI/AxQMLib. Related work on edit distance and
on the deletion channel:

- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; read at commit
  be50374), `CslibFrontier/Algorithms/Lean/EditDistance/`, by Samuel Schlesinger: weighted edit
  distance on lists with edit scripts; `lcsLength` with `isGreatest_lcsLength`; and, for the
  insertion–deletion costs, `editDist_indel_add_two_mul` (`editDist + 2·lcsLength = |x| + |y|`)
  and `isLeast_editDist_indel`. These give the deletion distance; they state nothing about balls,
  codes or the equivalence 1.5, whose proof here uses common subsequences directly.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (licence in its `LICENSE` file; read
  at commit 62c8d8e), `CSLibExt/Algorithms/Lean/DynamicProgramming/`: a longest-common-subsequence
  algorithm with its correctness theorem and the metric properties of the edit distance
  (`editDistance_comm`, `editDistance_triangle`).
- [bdc](https://github.com/factoreminv/bdc) (MIT; read at commit 9268117), by Özgür Soysal,
  accompanying arXiv:2609.13351: an upper bound on the capacity of the binary deletion channel,
  in `upper_formal/BDCFormal/`, with the channel that deletes each bit independently as a
  probability law on output words and the bound reduced to a finite certificate checked by exact
  integer arithmetic. It treats neither deletion balls nor codes that correct deletions.

An implementer who wants the deletion distance may reuse the cslib-frontier development, subject to
its licence. Nothing here is taken from any of these.

## Exact supplier contracts

### From Mathlib

- `List.Sublist` (`Mathlib/Data/List/Basic.lean` and core): `l₁ <+ l₂`, decidable for decidable
  equality.
- `List.destutter` (`Mathlib/Data/List/Defs.lean`): `destutter R l` for a decidable relation.
- `Sym.card_sym_eq_choose` (`Mathlib/Data/Sym/Card.lean`): for a finite type,
  `Fintype.card (Sym α k) = (Fintype.card α + k - 1).choose k`.
- `Nat.totient` (`Mathlib/Data/Nat/Totient.lean`): `φ n = #{a ∈ range n | n.Coprime a}`.
- `Nat.ModEq`, `Nat.divisors`, `Nat.choose`, `add_pow`.

### From TauCetiRoadmap.CircleMethodThreePrimes

- `expTwoPiI` (0.1) and `ramanujanSum` (0.2): copied verbatim.
- `CircleMethodThreePrimes.ramanujanSum_eq_sum_divisors` (0.2, file
  `TauCetiRoadmap/CircleMethodThreePrimes/Suggested.lean`): for `q ≥ 1` and `n : ℤ`,
  `ramanujanSum q n` is the sum, over `d ∈ q.divisors` with `(d : ℤ) ∣ n`, of
  `(d : ℂ) * (moebius (q / d) : ℂ)`.

## References

- N. J. A. Sloane, *On single-deletion-correcting codes*, in: Codes and Designs (Ohio State Univ.
  Math. Res. Inst. Publ. 10), de Gruyter, 2002, 273–292; arXiv:math/0207197.
- A. A. Kulkarni and N. Kiyavash, *Nonasymptotic upper bounds for deletion correcting codes*,
  IEEE Trans. Inform. Theory 59 (2013), 5115–5130; arXiv:1211.3128.
- M. Abroshan, R. Venkataramanan and A. Guillén i Fàbregas, *Efficient systematic encoding of
  VT codes*, arXiv:1708.04071v1 (2017).
- V. I. Levenshtein, *Binary codes capable of correcting deletions, insertions, and reversals*,
  Soviet Physics Doklady 10 (1966), no. 8, 707–710 (cited through Sloane and Kulkarni–Kiyavash).
- G. M. Tenengolts, *Nonbinary codes, correcting single deletion or insertion*, IEEE Trans.
  Inform. Theory 30 (1984), 766–769 (cited through Abroshan–Venkataramanan–Guillén i Fàbregas).
