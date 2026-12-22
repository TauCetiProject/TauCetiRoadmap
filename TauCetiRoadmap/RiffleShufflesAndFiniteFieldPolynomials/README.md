# Roadmap: riffle shuffles and finite-field polynomials

**Summary.** A `q`-shuffle of a deck of `n` cards, the model of Gilbert, Shannon and Reeds for
`q = 2` and of Bayer and Diaconis in general, has a description that needs no cards: write down a
uniformly random word of length `n` on the alphabet `{0, …, q − 1}` and replace its letters by
their ranks, equal letters being ranked from left to right. The resulting permutation, the
standardization of the word, has the law of the `q`-shuffle. This roadmap studies that law,
for every `q ≥ 1`, and compares its cycle structure with the factorization of polynomials over a
finite field.

The headline theorems are these.

- *The Bayer–Diaconis formula.* For `q ≥ 1`, a `q`-shuffle of `n` cards is the permutation `w`
  with probability `C(q + n − 1 − d, n) / qⁿ`, where `d` is the number of descents of `w⁻¹`; an
  `a`-shuffle followed by a `b`-shuffle is an `ab`-shuffle.
- *The Gessel–Reutenauer bijection.* For every alphabet size `q`, the words of length `n` are in
  bijection with the multisets of Lyndon words of total length `n`, so that the lengths of the
  Lyndon words are the cycle lengths of the standardization of the word, fixed points included,
  and every letter occurs equally often on both sides.
- *The Diaconis–McGrath–Pitman theorem.* If `F` is a finite field with `q` elements, the cycle
  type of a `q`-shuffle of `n` cards, fixed points included, has the same law as the multiset of
  degrees of the irreducible factors of a uniformly random monic polynomial of degree `n` over
  `F`. The bridge is that there are as many monic irreducible polynomials of degree `d` over `F`
  as Lyndon words of length `d` on `q` letters.
- *Consequences.* For `q ≥ 1`, a `q`-shuffle has on average `1 + 1/q + ⋯ + 1/q^(n−1)` fixed
  points, and after `k` shuffles its total variation distance to the uniform law is at most
  `n (n − 1) / (2 q^k)`.

The roadmap runs on four others. CombinatoricsOfWords supplies Lyndon words, the Chen–Fox–Lyndon
factorization and the count of Lyndon words; SymmetricFunctions supplies the fundamental
quasisymmetric polynomials, whose values give the law of a biased shuffle; RandomWalksOnFiniteGroups
supplies the convolution powers that repeated shuffling produces; MarkovChainMixing supplies the
comparison of total variation with separation distance.

Layer 1 below defines standardization and the shuffle and proves the formula and the composition
law. Layer 2 identifies the numbers of monic irreducible polynomials and of Lyndon words. Layer 3
builds the Gessel–Reutenauer bijection and proves the Diaconis–McGrath–Pitman theorem. Layer 4
draws the consequences for fixed points and for mixing.

## Conventions

- **Words and standardization.** A word of length `n` on a linearly ordered alphabet `α` is a
  function `i : Fin n → α`. Its standardization `standardize i` (WordAndPermutationStatistics §1.1)
  is the inverse of Mathlib's stable sort `Tuple.sort i`: it sends a position `j` to the rank of the
  pair `(i j, j)` in the lexicographic order, so positions holding equal letters are ranked from
  left to right. Thus `Tuple.sort i` sends a rank `r` to the position of the `r`-th smallest letter.
- **Permutations.** `S_n` is `Equiv.Perm (Fin n)` with `(σ * τ) x = σ (τ x)`, every set of
  permutations measurable (two instances copied from RandomWalksOnFiniteGroups). The descent set
  `descentSet u` of a permutation `u` is WordAndPermutationStatistics §1.1's descent set of the word
  `⇑u`: the set of `j` with `j + 1 < n` and `u (j + 1) < u j`, counted from `0` as in
  SymmetricFunctions; `des u` is its cardinality. The cycle type of `σ`, fixed points included, is
  the multiset `σ.partition.parts` (Mathlib's `Equiv.Perm.partition`; Mathlib's `cycleType` omits
  the fixed points).
- **The shuffle.** `riffleShuffle q n` is the image under standardization of the uniform law
  `Measure.uniformOfFinset univ` on the `qⁿ` words of length `n` on `Fin q`. For `q = 0` and
  `n ≥ 1` there is no word and this is the zero measure, so the statements that are about a
  probability measure assume `q ≥ 1`. Convolution is Mathlib's `Measure.mconv`, written `∗`, the
  image of `μ ⊗ ν` under multiplication, and `convPow μ k` is the `k`-th convolution power of
  RandomWalksOnFiniteGroups 1.1, with `convPow μ 0` the point mass at the identity. Total
  variation is Mathlib's `tvDist`, which takes values in `[0, 2]` on probability measures; the
  distance `max_A |μ A − ν A|` is `tvDist μ ν / 2`.
- **Lyndon words.** `IsLyndon` is the definition of CombinatoricsOfWords 2.1, on lists with the
  lexicographic order in which a proper prefix is smaller; a word `w : Fin d → Fin q` is Lyndon
  when `List.ofFn w` is. `L(q, d)` is the number of Lyndon words of length `d` on `Fin q`, and
  `L(q, 0) = 0` because the empty word is not a Lyndon word. A primitive necklace of length `d`
  (a cyclic word not equal to any of its nontrivial rotations) has exactly one rotation that is a
  Lyndon word, so multisets of Lyndon words stand for multisets of primitive necklaces.
- **Polynomials.** `F` is a finite field with `q = Nat.card F` elements. A monic polynomial of
  degree `n` is Tau Ceti's `TauCeti.Polynomial.monicOfCoeff c = Xⁿ + Σ_{i<n} c i Xⁱ` for a unique
  `c : Fin n → F`, so a uniformly random monic polynomial of degree `n` is `monicOfCoeff c` for a
  uniform `c`. Its factorization type is the multiset of degrees of its monic irreducible factors,
  counted with multiplicity: `(normalizedFactors f).map natDegree`, the normalized factors of a
  polynomial over a field being its monic irreducible factors. `I_q(d)` is the number of monic
  irreducible polynomials of degree `d`, the `ncard` of Tau Ceti's
  `Polynomial.monicIrreduciblesOfDegree F d`; `I_q(0) = 0`, since the only monic polynomial of
  degree `0` is the unit `1`.
- **Partitions.** For a multiset `μ` of positive integers, `m_d(μ)` is the number of its parts
  equal to `d`, and `multichoose(N, m) = C(N + m − 1, m)` is the number of multisets of size `m`
  drawn from `N` objects.

## Layer 1: standardization and the riffle shuffle

### 1.1 The generating polynomial of a standardization class

With `standardize` and `descentSet` of WordAndPermutationStatistics §1.1, prove
`sum_prod_X_filter_standardize_eq`: for all `d`, `n`, every commutative semiring `R` and every
permutation `w` of `Fin n`, the sum of the monomials `x_{i 0} ⋯ x_{i (n−1)}` in
`MvPolynomial (Fin d) R`, over the words `i : Fin n → Fin d` with `standardize i = w`, is
SymmetricFunctions' `fundamentalQuasisymmetric d n R (descentSet w⁻¹)`: the sum of
`x_{f 0} ⋯ x_{f (n−1)}` over the weakly increasing `f : Fin n → Fin d` with `f j < f (j + 1)`
whenever `j ∈ descentSet w⁻¹`. Evaluated at a probability vector `(p_0, …, p_{d−1})`, the left
side is the probability that the standardization of a random word with independent letters of
law `p` is `w`, which is Stanley's law of a biased riffle shuffle. (Stanley, Theorem 2.1, p. 4,
which states it at a probability vector; Fulman, §1, Description 4, p. 2, for the biased
shuffle.)

Route. By Mathlib's `Tuple.eq_sort_iff`, `standardize i = w` holds exactly when
`Tuple.sort i = w⁻¹`, that is, when `f = i ∘ w⁻¹` is monotone and `w⁻¹` is stable for `i`
(Mathlib's `IsStable`: among positions of `f` with equal values, `w⁻¹` preserves the order). For
monotone `f`, stability is equivalent to `f j < f (j + 1)` for every `j ∈ descentSet w⁻¹`: if
`j` is a descent of `w⁻¹` and `f j = f (j + 1)`, stability gives `w⁻¹ j < w⁻¹ (j + 1)`, which is
false; conversely, if `r < r'` and `f r = f r'`, monotonicity makes `f` constant on `[r, r']`, so
no `j ∈ [r, r')` is a descent of `w⁻¹`, and `w⁻¹` increases on `[r, r']`. The map `i ↦ i ∘ w⁻¹`
is a bijection from the words with `standardize i = w` onto these `f`, with inverse `f ↦ f ∘ w`,
and it preserves the monomial, since `∏_j x_{i j} = ∏_r x_{f r}` after reindexing by `w`.
(Proved here.)

**Checks.**

- `n = 2`, `d = 2`, `w` the transposition: the only word with standardization `w` is `10`, the
  descent set of `w⁻¹ = w` is `{0}`, and the strictly increasing `f` on two letters give the one
  monomial `x_0 x_1`. For `w` the identity the words are `00`, `01`, `11`, giving
  `x_0² + x_0 x_1 + x_1²`; the sum of the two classes is `(x_0 + x_1)²`.
- The inverse matters: for words of length four on `{0, 1}` and `w = [2, 0, 3, 1]` (that is,
  `w 0 = 2`, …), `w` has two descents and `w⁻¹ = [1, 3, 0, 2]` has one. At `x_0 = x_1 = 1` the
  class of `w` has one word, as the polynomial of `descentSet w⁻¹` predicts (one forced strict
  step), while the polynomial of `descentSet w` vanishes there (two strict steps do not fit in two
  letters).

*Needs:* Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`, `IsStable`; SymmetricFunctions 5.1
(`fundamentalQuasisymmetric`); WordAndPermutationStatistics §1.1 (`standardize`, `descentSet`).

### 1.2 The Bayer–Diaconis formula

Define `riffleShuffle q n` as in the Conventions. Prove `riffleShuffle_real_singleton`: for
`q ≥ 1` and every permutation `w` of `Fin n`,
`(riffleShuffle q n).real {w} = C(q + n − 1 − des(w⁻¹), n) / qⁿ`. (Stanley, the display following
Theorem 2.1, p. 5, where it is identified with the `q`-shuffle of Bayer and Diaconis.)

Route. The mass of `w` is the number of words with standardization `w`, divided by `qⁿ`; this
uses that standardization is measurable, every subset of the finite set of words being
measurable. By 1.1 with `R = ℕ` evaluated at `x_j = 1`, that number is the number of weakly
increasing `f : Fin n → Fin q` that increase strictly at the `e = des(w⁻¹)` positions of
`descentSet w⁻¹`. Subtracting from `f r` the number of these positions below `r` is a bijection
onto the weakly increasing maps from `Fin n` to `Fin (q − e)` (none when `e ≥ q` and `n ≥ 1`),
and the weakly increasing maps from `Fin n` to `Fin m` are counted by
`multichoose(m, n) = C(m + n − 1, n)`: sending such a map to the multiset of its values is a
bijection onto the multisets of size `n` on `Fin m` (the inverse lists a multiset in increasing
order), which Mathlib's `Sym.card_sym_eq_multichoose` and `Nat.multichoose_eq` count. With `m = q − e` this is
`C(q + n − 1 − e, n)`, both sides being `0` when `e ≥ q` and `n ≥ 1`, since then
`q + n − 1 − e < n`. (Proved here.)

**Checks.**

- `q = 2`, `n = 3`: the identity has mass `C(4, 3)/8 = 1/2`, each of the four permutations `w`
  with one descent of `w⁻¹` has mass `C(3, 3)/8 = 1/8`, and the reversal has mass `C(2, 3) = 0`;
  the masses sum to `1`.
- `q = 1`: every permutation other than the identity has a descent in its inverse and mass
  `C(n − des(w⁻¹), n) = 0`; the `1`-shuffle is the point mass at the identity.
- Summed over `w`, the formula gives Worpitzky's identity
  `qⁿ = Σ_d A(n, d) C(q + n − 1 − d, n)`, with `A(n, d)` the number of permutations with `d`
  descents (ClassicalArithmeticCompletion 2.39 (d)): the law has total mass `1`.
- Writing `des(w)` in place of `des(w⁻¹)` gives a different function: for `q = 2`, `n = 4` and
  `w = [2, 0, 3, 1]`, the true mass is `C(4, 4)/16 = 1/16`, while `des(w) = 2` would give
  `C(3, 4) = 0`.
- After seven `2`-shuffles of `52` cards (a `128`-shuffle, by 1.3), grouping the permutations by
  the number of descents of their inverses gives the exact distance to the uniform law, a rational
  number between `0.334` and `0.335`; after six it lies between `0.613` and `0.614`.

*Needs:* 1.1; Mathlib `Measure.uniformOfFinset`, `Measure.map`, `measurable_of_countable`,
`Sym.card_sym_eq_multichoose`, `Nat.multichoose_eq`.

### 1.3 Shuffles compose by multiplying the number of piles

Prove `riffleShuffle_mconv`: for `a, b ≥ 1` and every `n`,
`riffleShuffle a n ∗ riffleShuffle b n = riffleShuffle (a b) n`. (Stanley, p. 2 and Theorem 2.4,
p. 8; Fulman, Proposition 1, p. 2, for biased shuffles.)

Route. The convolution is the law of `standardize i * standardize j` for independent uniform
words `i` on `Fin a` and `j` on `Fin b`. Put `m x = (i (standardize j x), j x)` in `Fin a × Fin b`
with the lexicographic order. Ordering the positions `x` by `standardize i (standardize j x)` is
ordering them by `(i (standardize j x), standardize j x)`, and `standardize j x` orders them by
`(j x, x)`; so the order is that of `(m x, x)`, and `standardize m = standardize i * standardize j`.
The map `(i, j) ↦ m` is a bijection onto the words on `Fin a × Fin b` (recover `j` as the second
coordinate, then `i` from the first coordinate and `standardize j`), so `m` is uniform; finally
`(u, v) ↦ b u + v` is an order isomorphism from the lexicographic `Fin a × Fin b` onto
`Fin (a b)`, and standardization depends only on the order of the letters. (Proved here; this is
Fulman's proof of his Proposition 1 written for standardizations.)

**Checks.**

- `n = 2`: the `2`-shuffle gives the identity `3/4` and the transposition `1/4`; the convolution
  of two of them gives the identity `9/16 + 1/16 = 5/8`, and the `4`-shuffle gives
  `C(5, 2)/16 = 5/8`.
- With `b = 1` the statement says that the `1`-shuffle is the identity of convolution, as in 1.2.
- The two convolutions `riffleShuffle a n ∗ riffleShuffle b n` and
  `riffleShuffle b n ∗ riffleShuffle a n` are equal, both being the `ab`-shuffle, although
  convolution on `S_n` is not commutative in general.

*Needs:* WordAndPermutationStatistics §1.1 (`standardize`); Mathlib `Measure.mconv`,
`Tuple.eq_sort_iff`.

### Examples

The laws of the `2`-shuffle of three cards and of the `4`-shuffle of two cards in the Checks
above.

### Dependencies

Layer 1 uses WordAndPermutationStatistics §1.1 for the standardization and the descent set of a
word, SymmetricFunctions 5.1 for the definition of the fundamental quasisymmetric polynomials, and
Mathlib's stable sort, uniform measures and convolution of measures.

## Layer 2: monic irreducible polynomials and Lyndon words

### 2.1 Monic irreducibles and Lyndon words are equinumerous

Prove `ncard_monicIrreduciblesOfDegree_eq_card_isLyndon`: for a finite field `F` with `q`
elements and every `d`, the number `I_q(d)` of monic irreducible polynomials of degree `d` over `F`
equals the number `L(q, d)` of Lyndon words of length `d` on `Fin q`. (Gauss's formula
`I_q(n) = (1/n) Σ_{d ∣ n} μ(n/d) q^d` for `n ≥ 1` is in Chebolu–Mináč, p. 1, with a proof on
p. 2, and is recalled in Fulman, *Affine shuffles*, proof of Corollary 2, p. 16; the same
Möbius sum counts the Lyndon words, CombinatoricsOfWords 4.1.)

Route. For `d = 0` both sides are `0` (Conventions). For `n ≥ 1` put `P = X^(qⁿ) − X`. It has
degree `qⁿ ≥ 2` and is separable by Mathlib's `galois_poly_separable`, the characteristic `p` of
`F` dividing `qⁿ`; so it is squarefree and is the product of its distinct monic irreducible
factors (Mathlib's `squarefree_iff_nodup_normalizedFactors` and `prod_normalizedFactors`, the
product and `P` being monic and associated, hence equal). A monic irreducible `f` divides `P`
exactly when its degree divides `n`, by Mathlib's
`Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`, and there are finitely many of each
degree (Tau Ceti's `Polynomial.finite_monicIrreduciblesOfDegree`). Comparing degrees,
`Σ_{d ∣ n} d I_q(d) = qⁿ` for every `n ≥ 1`. CombinatoricsOfWords 4.1 (the theorem that `d` times
the number of Lyndon words of length `d`, summed over the divisors `d` of `n`, is `kⁿ`, at
`k = q`) gives the same identity for `L(q, d)`. Strong induction on `n` then gives
`n I_q(n) = qⁿ − Σ_{d ∣ n, d < n} d I_q(d) = qⁿ − Σ_{d ∣ n, d < n} d L(q, d) = n L(q, n)`.
(Proved here.)

**Checks.**

- `F = 𝔽₂`: `I_2(d) = 2, 1, 2, 3` for `d = 1, 2, 3, 4` (`X`, `X + 1`; `X² + X + 1`; two cubics;
  three quartics), and the Lyndon words of these lengths on `{0, 1}` are `0, 1`; `01`; `001, 011`;
  `0001, 0011, 0111`.
- `F = 𝔽₃`: `I_3(d) = 3, 3, 8, 18` for `d = 1, …, 4`. `F = 𝔽₄`: `I_4(d) = 4, 6, 20` for
  `d = 1, 2, 3`, although `𝔽₄` is not `ZMod 4`: the statement depends only on the number of
  elements.
- `d = 0` needs no hypothesis: both sides are `0`. A variant counting the unit `1` as a monic
  polynomial of degree `0` on one side, or the empty word on the other, would give `1 ≠ 0`.

*Needs:* CombinatoricsOfWords 2.1 (`IsLyndon`) and 4.1; Tau Ceti
`Polynomial.monicIrreduciblesOfDegree`, `Polynomial.finite_monicIrreduciblesOfDegree`; Mathlib
`galois_poly_separable`, `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`,
`UniqueFactorizationMonoid.squarefree_iff_nodup_normalizedFactors`,
`UniqueFactorizationMonoid.prod_normalizedFactors`, `Polynomial.Monic.normalize_eq_self`.

### Examples

The counts over `𝔽₂`, `𝔽₃` and `𝔽₄` in the Checks above.

### Dependencies

Layer 2 uses CombinatoricsOfWords 2.1 and 4.1, Tau Ceti's monic irreducible polynomials of a fixed
degree, and Mathlib's finite fields and unique factorization.

## Layer 3: the Gessel–Reutenauer bijection and the Diaconis–McGrath–Pitman theorem

### 3.1 The Gessel–Reutenauer bijection

Prove `exists_equiv_lyndonMultiset`: for all `q` and `n` there is a bijection `e` from the words
of length `n` on `Fin q` onto the finite multisets of Lyndon words on `Fin q` whose lengths add up
to `n`, such that for every word `i` the multiset of lengths of the Lyndon words of `e i` is the
cycle type of `standardize i`, fixed points included, and every letter occurs as often in `i` as
in the Lyndon words of `e i` together. (Gessel and Reutenauer's bijection, as described in
Fulman, §3, p. 4, with his Theorem 2 for its restriction to words with prescribed letter counts.)

Route. Write `σ = standardize i` and `τ = σ⁻¹ = Tuple.sort i`, so that `σ (τ j) = j`. For a
position `j` let `R(j)` be the infinite word `i j, i (τ j), i (τ² j), …` read along `τ`.

- (a) If `i j = i k` and `σ j < σ k`, then `j < k`, that is `σ (τ j) < σ (τ k)`: equal letters
  are ranked from left to right. Iterating, if `σ j < σ k` then `R(j) ≤ R(k)` lexicographically,
  and if moreover `R(j) = R(k)` then `σ (τᵐ j) < σ (τᵐ k)` for every `m`.
- (b) Each cycle of `σ`, read along `τ`, is a primitive necklace. If the reading of a cycle of
  length `L` had a period `t < L` dividing `L`, the positions `j` and `τᵗ j` would have equal
  readings; by (a), applied to `j` and `τᵗ j` in the order of their ranks, the ranks
  `σ j, σ (τᵗ j), σ (τ^(2t) j), …` would be strictly monotone, which is impossible since
  `τ^L j = j`.
- (c) Define `e i` as the multiset of the Lyndon rotations of these necklaces, one for each cycle
  (Conventions). The lengths are the cycle lengths, and each position contributes its letter once.
- (d) Readings of a multiset. For a position, a Lyndon word `ℓ` and a place `t` in it, its reading
  is the infinite periodic word starting at place `t`. Two positions have equal readings only at
  the same place of equal Lyndon words: an infinite word with periods `a` and `b` has the period
  `g = gcd(a, b)` (write `g = u a − v b` with `u, v ≥ 0` and shift forward); if `g < |ℓ|`, the
  rotation of `ℓ` starting at `t` would equal its own rotation by `g`, so `ℓ` would equal a
  nontrivial rotation of itself, against CombinatoricsOfWords 2.1 (Lyndon words by rotations: a
  Lyndon word is strictly smaller than its nontrivial rotations); so both lengths equal `g`, the
  two rotations coincide, and the same theorem forces equal Lyndon words and equal places.
- (e) The inverse. Order the `n` positions of a multiset by their readings, and positions with
  equal readings by a fixed order of the copies of a repeated Lyndon word; call them
  `p_0 < ⋯ < p_(n−1)`, and let `prv r` be the index of the position just before `p_r` in its
  Lyndon word, cyclically. Put `w r` = the letter at `p_(prv r)`. The reading of `p_(prv r)` is
  that letter followed by the reading of `p_r`; so ordering the indices `r` by `(w r, r)` orders
  the positions `p_(prv r)` by their readings, the copy order being kept by `prv`. Hence
  `standardize w = prv`, its inverse is the successor map, and the cycles of `standardize w` read
  along its inverse are the Lyndon words of the multiset: `e w` is the multiset. Conversely, by
  (a) and (d), ordering the positions of `e i` by their readings orders the positions of `i` by
  rank, so the inverse applied to `e i` returns `i`.

(Proved here, following the description of the bijection in Fulman, §3.)

**Checks.**

- Fulman's example on the alphabet `a < b < c`: the word `bbaabcccbcbb` has standardization
  `3 4 1 2 5 9 10 11 6 12 7 8` (counting from `1`) and the multiset `(ab)(ab)(b)(bc)(bcbcc)`,
  with cycle type `1, 2, 2, 2, 5`.
- Reading the cycles along `σ` instead of `τ` reverses each necklace. For the word `bca`, whose
  standardization is `2 3 1`, the reading along `τ` gives the Lyndon word `acb` and the reading
  along `σ` gives `abc`. Both readings give bijections with the properties of 3.1 (the reversal of
  a primitive necklace is primitive, with the same length and letters), so the direction is part
  of the definition of `e`, not of the statement. In the example above the two readings agree,
  the five-letter necklace being its own reversal.
- `q = 2`, `n = 2`: `00`, `01`, `11` have standardization the identity and multisets
  `{0, 0}`, `{0, 1}`, `{1, 1}`; `10` has the transposition and the multiset `{01}`. Four words
  and four multisets.
- `q = 0`: for `n ≥ 1` both sides are empty, and for `n = 0` both are a single point (the empty
  word and the empty multiset).
- For `q ≤ 3` and `n ≤ 7`, for each vector of letter counts and each cycle type, the words and
  the multisets of Lyndon words with these data are equally many, and the map of (c) and the
  inverse of (e) are mutually inverse.

*Needs:* WordAndPermutationStatistics §1.1 (`standardize`); CombinatoricsOfWords 2.1 (`IsLyndon`,
and Lyndon words by rotations);
Mathlib `Equiv.Perm.partition`, `Equiv.Perm.parts_partition`, `Tuple.sort`.

### 3.2 Cycle type of a standardization and Chen–Fox–Lyndon lengths

Prove `card_partition_standardize_eq_card_cflLengths`: for every `q`, `n` and every multiset `μ`,
the number of words `i` of length `n` on `Fin q` whose standardization has cycle type `μ` (fixed
points included) equals the number of words whose Chen–Fox–Lyndon factorization
(CombinatoricsOfWords 3.1, `IsCFLFactorization`) has factor lengths `μ`. In other words, the
cycle type of a `q`-shuffle and the factor lengths of the Chen–Fox–Lyndon factorization of a
uniformly random word have the same law, for every `q ≥ 1`, prime power or not.

Route. By 3.1 the first number is the number of multisets of Lyndon words with length multiset
`μ`. By CombinatoricsOfWords 3.1 (every word has exactly one Chen–Fox–Lyndon factorization), the
map sending a word to the multiset of its Chen–Fox–Lyndon factors is a bijection onto the
multisets of Lyndon words of total length `n`: its inverse lists a multiset in nonincreasing
order and concatenates. It preserves the length multiset, so the second number is the same.
(Proved here; the statement is this roadmap's combination of the Gessel–Reutenauer bijection,
Fulman, §3, Theorem 2, p. 4, with the Chen–Fox–Lyndon theorem.)

**Checks.**

- `q = 2`, `n = 2`: three words have cycle type `1, 1` and one has `2`, and likewise for the
  factor lengths; but the words differ: `01` has standardization the identity and the single
  factor `01`, while `10` has the transposition and the factors `1 · 0`. The statement is an
  equality of numbers, not of the two maps.

*Needs:* 3.1; CombinatoricsOfWords 3.1 (`IsCFLFactorization`,
`existsUnique_isCFLFactorization`).

### 3.3 The Diaconis–McGrath–Pitman theorem

Prove `riffleShuffle_partition_eq_factorDegrees`: for a finite field `F` with `q` elements, every
`n` and every multiset `μ`, the probability that the cycle type of a `q`-shuffle of `n` cards,
fixed points included, is `μ` equals the number of `c : Fin n → F` for which the factorization type
of `monicOfCoeff c` is `μ`, divided by `qⁿ`. (Diaconis, McGrath and Pitman, as stated in Fulman,
*Affine shuffles*, §1, p. 3; Stanley, Theorem 3.1, p. 9, and the remark after it.)

Route. By the definition of the shuffle the left side is the number of words with standardization
of cycle type `μ`, divided by `qⁿ`. By 3.1 that number is the number of multisets of Lyndon words
with length multiset `μ`, which is `∏_d multichoose(L(q, d), m_d(μ))`, a multiset of Lyndon
words with `m_d` words of each length `d` being a choice of a multiset of size `m_d` among the
`L(q, d)` Lyndon words of length `d`, for each `d` (Mathlib's `Sym.card_sym_eq_multichoose`). On
the other side, `c ↦ monicOfCoeff c` is a bijection onto the monic polynomials of degree `n`
(Tau Ceti's `TauCeti.Polynomial.monicOfCoeff_inj` and `monicOfCoeff_coeff`), and by unique
factorization a monic polynomial is the product of its normalized factors, which are its monic
irreducible factors (Mathlib's `prod_normalizedFactors`, `normalizedFactors_prod_eq`,
`Polynomial.Monic.normalize_eq_self`); so the monic polynomials of factorization type `μ` are in
bijection with the multisets of monic irreducible polynomials with `m_d(μ)` of degree `d` for each
`d`, and there are `∏_d multichoose(I_q(d), m_d(μ))` of them. By 2.1, `I_q(d) = L(q, d)`.
(Proved here, following the bijective proof that Fulman, *Applications of the Brauer complex*,
§1, p. 4, attributes to Diaconis, McGrath and Pitman.)

**Checks.**

- `q = 2`, `n = 2`: the `2`-shuffle is the identity with probability `3/4` and the transposition
  with probability `1/4`; over `𝔽₂` the monic quadratics `X²`, `X² + 1 = (X + 1)²`,
  `X² + X = X (X + 1)` have type `1, 1` and `X² + X + 1` has type `2`.
- `q = 2`, `n = 3`: the `2`-shuffle has cycle type `1, 1, 1` with probability `1/2`, `1, 2` with
  `1/4` and `3` with `1/4`; of the eight monic cubics over `𝔽₂`, four split into linear factors,
  two have a linear and an irreducible quadratic factor, and two are irreducible.
- Fixed points must be counted: Mathlib's `cycleType` of the identity is empty, while the
  factorization type of `Xⁿ` has `n` parts equal to `1`.
- Over `𝔽₃` and `n = 2`: of the nine monic quadratics, six split into linear factors (`X²`,
  `(X + 1)²`, `(X + 2)²` and the three products of two distinct linear factors) and three are
  irreducible, and the `3`-shuffle of two cards is the identity with probability
  `C(4, 2)/9 = 6/9` and the transposition with probability `C(3, 2)/9 = 3/9`.

*Needs:* 2.1, 3.1, 1.2 (the definition of the shuffle); Tau Ceti
`TauCeti.Polynomial.monicOfCoeff`, `TauCeti.Polynomial.monicOfCoeff_inj`,
`TauCeti.Polynomial.monicOfCoeff_coeff`; Mathlib `UniqueFactorizationMonoid.normalizedFactors`,
`UniqueFactorizationMonoid.prod_normalizedFactors`,
`UniqueFactorizationMonoid.normalizedFactors_prod_eq`, `Polynomial.Monic.normalize_eq_self`,
`Sym.card_sym_eq_multichoose`.

### Examples

Fulman's word `bbaabcccbcbb`, and the two-card and three-card comparisons over `𝔽₂`, in the Checks
above.

### Dependencies

Layer 3 uses Layers 1 and 2, CombinatoricsOfWords 2.1 and 3.1, Tau Ceti's monic polynomials
of prescribed coefficients, and Mathlib's permutations, unique factorization and symmetric powers.

## Layer 4: consequences

### 4.1 Fixed points

Prove `sum_riffleShuffle_mul_card_fixed`: for `q ≥ 1` and every `n`, the expected number of fixed
points of a `q`-shuffle of `n` cards is `Σ_{j<n} q^(−j) = 1 + 1/q + ⋯ + 1/q^(n−1)`. (Fulman,
Corollary 2 and Remark 1 after it, p. 6, at `k = 1`, where the case of equal weights is attributed
to Diaconis, McGrath and Pitman; also recalled in Fulman, *Affine shuffles*, §4, p. 15.)

Route. By 3.1 the fixed points of `standardize i` are the Lyndon words of length `1` in `e i`,
that is, the single letters in it. So the sum, over the `qⁿ` words, of the number of fixed points
is the sum, over the multisets `s` of Lyndon words of total length `n`, of the number of single
letters in `s`, which is `Σ_a Σ_{m ≥ 1} #{s : s contains the letter a at least m times}`.
Removing `m` copies of the letter `a` is a bijection from these multisets onto the multisets of
total length `n − m`, of which there are `q^(n−m)` by 3.1 at length `n − m`. Hence the sum is
`q Σ_{m=1}^{n} q^(n−m)`, and dividing by `qⁿ` gives `Σ_{m=1}^{n} q^(1−m)`. (Proved here; this
holds for every `q ≥ 1`, prime power or not.)

**Checks.**

- `q = 2`, `n = 2`: `3/4 · 2 + 1/4 · 0 = 3/2 = 1 + 1/2`.
- `q = 1`: the `1`-shuffle is the identity, with `n` fixed points, and the sum is `n`.
- The hypothesis `q ≥ 1` is needed: for `q = 0` and `n = 1` the shuffle is the zero measure and
  the left side is `0`, while the right side is `1`.
- For `n ≥ 1`, as `q → ∞` the value tends to `1`, the expected number of fixed points of a
  uniform permutation.

*Needs:* 3.1, 1.2 (the definition of the shuffle); Mathlib `Finset.sum`.

### 4.2 Separation and total variation after `k` shuffles

Prove `convPow_riffleShuffle_bounds`: for `q ≥ 1` and all `n`, `k`, every permutation `w` of
`Fin n` has `n! · (convPow (riffleShuffle q n) k)(w) ≥ ∏_{i<n} (1 − i/q^k)`, with equality when `w`
is the reversal `Fin.revPerm`; and the distance from `convPow (riffleShuffle q n) k` to the uniform
law is at most `n (n − 1) / (2 q^k)`. (The total variation bound is Fulman, Theorem 1, p. 3, at
equal weights; the exact minimum is proved here.)

Route.

- By induction on `k`, `convPow (riffleShuffle q n) k = riffleShuffle (q^k) n`: at `k = 0` both are
  the point mass at the identity (1.2 with `q = 1`), and the step is 1.3 with `a = q^k`, `b = q`.
- Put `Q = q^k`. By 1.2, `n! · (riffleShuffle Q n)(w) = n! C(Q + n − 1 − d, n)/Qⁿ` with
  `d = des(w⁻¹) ≤ n − 1` (for `n ≥ 1`; for `n = 0` both sides are `1`). This decreases as `d`
  grows, so it is smallest at `d = n − 1`, where it equals
  `n! C(Q, n)/Qⁿ = ∏_{i<n} (Q − i)/Q = ∏_{i<n} (1 − i/Q)`, both sides being `0` when `Q < n`.
  The reversal is its own inverse and has `n − 1` descents.
- For the distance, apply MarkovChainMixing 5.1 (`tvDist_le_sepDist`, total variation is at most
  separation distance) to the constant Markov kernel `ProbabilityTheory.Kernel.const` with value
  `riffleShuffle Q n`, at time `1`, against the uniform law, which gives mass `1/n!` to each
  permutation: the separation distance is `max_w (1 − n! (riffleShuffle Q n)(w))`, which is
  `1 − ∏_{i<n} (1 − i/Q)` by the previous step. Finally `1 − ∏_{i<n} (1 − i/Q) ≤ Σ_{i<n} i/Q`
  when every `i/Q ≤ 1`, by induction on `n`; and when some `i < n` equals `Q` the product is `0`
  and `n ≥ Q + 1 ≥ 2`, so `n (n − 1)/(2Q) ≥ n/2 ≥ 1`. (Proved here.)

**Checks.**

- `k = 0`: the walk has not moved, the product is `0` for `n ≥ 2`, and the bound
  `n (n − 1)/2 ≥ 1 − 1/n!` holds.
- `n = 2`, `q = 2`, `k = 1`: at the transposition, the reversal of two cards,
  `2! · 1/4 = 1/2 = (1 − 0/2)(1 − 1/2)`; the distance is `|3/4 − 1/2| = 1/4 ≤ 1/2`.
- `n = 52`, `q = 2`: the separation `1 − ∏_{i<52} (1 − i/2^k)` lies between `0.47` and `0.48` at
  `k = 11` and between `0.27` and `0.28` at `k = 12`, while the bound `1326/2^k` exceeds `0.64` at
  `k = 11`; the exact distance at `k = 7` is about `0.334` (1.2), so the bound is far from sharp
  for small `k`.

*Needs:* 1.2, 1.3; RandomWalksOnFiniteGroups 1.1 (`convPow`); MarkovChainMixing 5.1
(`tvDist_le_sepDist`); Mathlib `ProbabilityTheory.Kernel.const`, `tvDist`, `Fin.revPerm`,
`Measure.uniformOfFinset`.

### Examples

The two-card computations of 4.1 and 4.2 and the `52`-card values of 4.2 above.

### Dependencies

Layer 4 uses Layers 1 and 3, RandomWalksOnFiniteGroups 1.1 (convolution powers) and
MarkovChainMixing 5.1.

## Scope and ownership

This roadmap owns the standardization of words as a random permutation, the law of the
`q`-shuffle and its composition law, the identification of the numbers of monic irreducible
polynomials and of Lyndon words, the Gessel–Reutenauer bijection, the Diaconis–McGrath–Pitman
theorem, the comparison with Chen–Fox–Lyndon factor lengths, and the two consequences of Layer 4.

- **Taken from other roadmaps.** Lyndon words, the Chen–Fox–Lyndon theorem and the count
  `Σ_{d ∣ n} d L(k, d) = kⁿ` are CombinatoricsOfWords 2.1, 3.1 and 4.1; the fundamental
  quasisymmetric polynomials are SymmetricFunctions 5.1; convolution powers are
  RandomWalksOnFiniteGroups 1.1; the comparison of total variation with separation distance is
  MarkovChainMixing 5.1; the standardization and the descent set of a word are
  WordAndPermutationStatistics §1.1. Their definitions used here are copied verbatim into
  `Suggested.lean` and none of their theorems is restated.
- **Related roadmaps.** RandomWalksOnFiniteGroups places riffle shuffles outside its scope;
  MarkovChainMixing 5.3 treats the top-to-random shuffle, a different walk.
  CharacterSumsOverFiniteFields 3.1 has the Euler product over monic irreducible polynomials
  and, as a Check, Gauss's identity `Σ_{deg P ∣ n} deg P = qⁿ`; the route of 2.1 proves that
  identity from Mathlib directly.
  ClassicalArithmeticCompletion 2.18 and 2.39 count permutations by descents and prove Worpitzky's
  identity, the total mass of the law of 1.2. SymmetricFunctions 5.3 states Gessel's expansion of
  Schur functions into fundamental quasisymmetric functions, not used here.
- **Not treated.** Stanley's theorem that the Robinson–Schensted–Knuth shape of a biased shuffle
  has the Schur measure (no Robinson–Schensted–Knuth correspondence is available at the pins);
  the cutoff of Bayer and Diaconis at `(3/2) log₂ n` two-shuffles; shuffles followed by a cut,
  whose cycle type Fulman (*Affine shuffles*, Theorem 8, p. 14) relates to monic polynomials with
  nonzero constant term, and affine shuffles; the generating function for the cycle structure of
  a biased shuffle (Fulman, Theorem 3); limit laws of cycle counts; and every algorithm.

Related formal work. In Lean, `facebookresearch/atlas-lean` (commit f99a5a5dc) proves the
counting form of the Bayer–Diaconis formula without `sorry`
(`MathlibExt.Probability.RiffleShuffle.card_sort_eq` in `MathlibExt/Probability/RiffleShuffle.lean`:
for every `n`, `a` and permutation `π`, the number of maps `f : Fin n → Fin a` with
`Tuple.sort f = π⁻¹` is `C(a + n − r, n)`, where `r` is the number of rising sequences of `π`, one
more than the number of descents of `π⁻¹`); 1.2 is its statement for the law `riffleShuffle`. The
Isabelle Archive of Formal Proofs entry *Finite Fields* by Emin Karayel
(2022, BSD licence) proves Gauss's formula for the number of monic irreducible polynomials over a
finite field, in Isabelle/HOL, in its theory `Card_Irreducible_Polynomials`; it has nothing on
Lyndon words or shuffles. The same Lean repository proves the
count `I_p(k) · k = p^k − p` over `ZMod p` for prime `k` (`ncard_monic_irreducible_mul_of_prime` in
`MathlibExt/FieldTheory/Finite/IrreducibleFingerprint.lean`), a special case of the identity in
the route of 2.1.

## Exact supplier contracts

### From Mathlib

- `Tuple.sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`): for `f : Fin n → α` over a linear order, a
  permutation with `f ∘ Tuple.sort f` monotone, sorting the pairs `(f i, i)` lexicographically;
  `Tuple.eq_sort_iff`: `σ = Tuple.sort f ↔ Monotone (f ∘ σ) ∧ IsStable f σ`.
- `IsStable` (`Mathlib/Order/Monotone/Defs.lean`).
- `Equiv.Perm.partition`, `Equiv.Perm.parts_partition` (`Mathlib/GroupTheory/Perm/Cycle/Type.lean`):
  the cycle type with fixed points, `σ.cycleType` plus `card − support.card` ones.
- `Fin.revPerm`; `Measure.uniformOfFinset` (`Mathlib/Probability/Distributions/Uniform.lean`);
  `Measure.mconv`; `tvDist`; `ProbabilityTheory.Kernel.const`; `measurable_of_countable`.
- `galois_poly_separable`: `X^q − X` is separable over a ring of characteristic `p` when
  `p ∣ q`; `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X`
  (`Mathlib/FieldTheory/Finite/Extension.lean`): for irreducible `f` over a finite field `k`,
  `f.natDegree ∣ n ↔ f ∣ X ^ Nat.card k ^ n − X`.
- `UniqueFactorizationMonoid.normalizedFactors`, `UniqueFactorizationMonoid.prod_normalizedFactors`
  (the product is associated to the element, for a nonzero element),
  `UniqueFactorizationMonoid.normalizedFactors_prod_eq`,
  `UniqueFactorizationMonoid.squarefree_iff_nodup_normalizedFactors`;
  `Polynomial.Monic.normalize_eq_self`.
- `Nat.multichoose_eq`, `Sym.card_sym_eq_multichoose`.

### From Tau Ceti

- `Polynomial.monicIrreduciblesOfDegree R d`
  (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`): the set of monic irreducible
  polynomials of degree `d` over a semiring `R`; `Polynomial.finite_monicIrreduciblesOfDegree`: it
  is finite when `R` is finite and nontrivial.
- `TauCeti.Polynomial.monicOfCoeff` (`TauCeti/RingTheory/Polynomial/Monic/OfCoeff/Basic.lean`):
  `Xⁿ + Σ_{i<n} c i Xⁱ` for `c : Fin n → R`; `TauCeti.Polynomial.monicOfCoeff_inj` (injective) and
  `TauCeti.Polynomial.monicOfCoeff_coeff` (every monic polynomial of degree `n` arises).

### From TauCetiRoadmap.CombinatoricsOfWords

- 2.1 `IsLyndon` (copied verbatim) and its theorem "Lyndon words by rotations" (a word is Lyndon
  exactly when it is nonempty and strictly smaller than its nontrivial rotations); 3.1
  `IsCFLFactorization` (copied verbatim) and `existsUnique_isCFLFactorization`; 4.1 `sum_divisors_mul_card_lyndon`, for
  `n ≥ 1`.

### From TauCetiRoadmap.WordAndPermutationStatistics

- 1.1 `standardize` and `descentSet` (copied verbatim), the descent set of a word `w : Fin n → α`,
  zero-indexed; a permutation `u` is read as the word `⇑u`.

### From TauCetiRoadmap.SymmetricFunctions

- 5.1 `fundamentalQuasisymmetric` (copied verbatim), with zero-indexed descent positions.

### From TauCetiRoadmap.RandomWalksOnFiniteGroups

- 1.1 `convPow` (copied verbatim) and the two measurability instances on `Equiv.Perm (Fin n)` of
  its Conventions (copied verbatim).

### From TauCetiRoadmap.MarkovChainMixing

- 5.1 `tvDist_le_sepDist`: for a Markov kernel `κ` on a finite nonempty space with measurable
  singletons and a probability measure `π`, `tvDist ((κ ^ t) x) π / 2 ≤ sepDist κ π x t`, where
  `sepDist κ π x t` is the maximum over `y` of `1 − κ^t(x, y)/π(y)`.

## References

- R. P. Stanley, *Generalized riffle shuffles and quasisymmetric functions*, arXiv:math/9912025v4;
  Annals of Combinatorics 5 (2001), 479–491. Theorem 2.1 and the display after it, Theorem 2.4,
  Theorem 3.1.
- J. Fulman, *The combinatorics of biased riffle shuffles*, arXiv:math/9712240v1; Combinatorica 18
  (1998), 173–184. Cited with the numbering of the arXiv version: Descriptions 1–4, Proposition 1,
  Theorem 1, §3 and Theorem 2, Corollary 2 with Remark 1.
- J. Fulman, *Affine shuffles, shuffles with cuts, the Whitehouse module, and patience sorting*,
  arXiv:math/9910087v3; Journal of Algebra 231 (2000), 614–639. §1 and Theorem 8.
- J. Fulman, *Applications of the Brauer complex: card shuffling, permutation statistics, and
  dynamical systems*, arXiv:math/0102105v2. §1.
- S. K. Chebolu and J. Mináč, *Counting irreducible polynomials over finite fields using the
  inclusion-exclusion principle*, arXiv:1001.0409v6; Mathematics Magazine 84 (2011), 369–371.
- P. Diaconis, M. McGrath and J. Pitman, *Riffle shuffles, cycles, and descents*, Combinatorica
  15 (1995), 11–29. Attributed through Fulman and Stanley.
- I. M. Gessel and C. Reutenauer, *Counting permutations with given cycle structure and descent
  set*, Journal of Combinatorial Theory, Series A 64 (1993), 189–215. Attributed through Fulman.
- D. Bayer and P. Diaconis, *Trailing the dovetail shuffle to its lair*, Annals of Applied
  Probability 2 (1992), 294–313. Attributed through Stanley and Fulman.
- E. Karayel, *Finite Fields*, Archive of Formal Proofs, 2022.
