# Roadmap: Stirling, Lah and Bell numbers

**Summary.** The Stirling numbers of the first kind `[n k]` count permutations of an `n`-element set
by number of cycles, the Stirling numbers of the second kind `S(n, k)` count set partitions by
number of blocks, the Lah numbers `L(n, k)` count set partitions into linearly ordered blocks, and
the Bell numbers `ϖₙ` count all set partitions. Mathlib defines `[n k]`, `S(n, k)` and `ϖₙ` by their
recurrences. This roadmap defines the signed Stirling numbers `s(n, k) = (-1)^(n-k) [n k]` in `ℤ`,
the Lah numbers in `ℕ` by their recurrence and partitions into linearly ordered blocks, and proves:
- the coefficients of the rising factorial are `[n k]` over every semiring and those of the falling
  factorial are `s(n, k)` over every ring; `Xⁿ = ∑ₖ S(n, k) X^(k↓)` and
  `Xⁿ = ∑ₖ (-1)^(n-k) S(n, k) X^(k↑)` over every ring; the orthogonality relations
  `∑ₖ S(n, k) s(k, m) = δₙₘ = ∑ₖ s(n, k) S(k, m)` and Stirling inversion over every commutative
  ring;
- the binomial recurrences `S(n + 1, m + 1) = ∑ₖ C(n, k) S(k, m)` and
  `[n + 1, m + 1] = ∑ₖ [n k] C(k, m)`, and `S(n + 1, 2) = 2ⁿ - 1`, `[n + 1, 2] = n! Hₙ`;
- for a finite type with `n` elements, the permutations with `k` cycles, fixed points counted as
  cycles, number `[n k]`, and the surjections onto a `k`-element type number `k! S(n, k)`;
- for finite sets `N` and `X` with `n` and `m` elements, the orbits of the maps `N → X` when `N`,
  `X` or both are relabelled correspond to the multisets of `n` elements of `X`, the partitions of
  `N` into at most `m` blocks, and the partitions of the integer `n` into at most `m` parts, which
  gives the twelvefold way for all maps, injections and surjections; the maps with given fibre sizes
  correspond to the pairs of a partition of `N` with these block sizes and an injection of its
  blocks into `X`; and `m(m - 1)⋯(m - k + 1) S(n, k)` maps have exactly `k` values;
- the words with prescribed letters, and the lattice paths in `ℤᵈ` with unit steps to a given
  endpoint, are counted by multinomial coefficients, and `C(n - 1, k - 1)` compositions of `n ≥ 1`
  have `k ≥ 1` parts;
- over a commutative `ℚ`-algebra: column exponential generating functions with zero constant term
  give the bivariate one, `k! ∑ₙ [n k] Xⁿ/n! = (log (1/(1 - X)))ᵏ`,
  `k! ∑ₙ s(n, k) Xⁿ/n! = (log (1 + X))ᵏ` and `k! ∑ₙ L(n, k) Xⁿ/n! = (X/(1 - X))ᵏ`; over every
  commutative ring, `(∑ₙ S(n, k) Xⁿ) (1 - X) ⋯ (1 - kX) = Xᵏ`;
- `[n, n - j]` is the elementary symmetric polynomial `e_j(0, …, n - 1)` and `S(n + k, k)` the
  complete homogeneous symmetric polynomial `h_n(1, …, k)`;
- with the Eulerian numbers `A(n, k)` (permutations by descents),
  `m! S(n, m) = ∑ₖ A(n, k) C(k, n - m)` for `m ≤ n`;
- `ϖₙ = ∑ₖ S(n, k)`, Dobiński's formula `∑ⱼ jⁿ/j! = e ϖₙ` with its Touchard-polynomial form at
  every real `r`, and `ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p)` for every prime `p`;
- `L(n + 1, k + 1) (k + 1)! = C(n, k) (n + 1)!` and the bridge to the complex Lah numbers of
  SpecialFunctionsGamma 4.3; the partitions of an `n`-element set into `k` linearly ordered blocks
  number `L(n, k)`; the matrices `((-1)^(n-k) L(n, k))` and `(L(n, k))` are mutually inverse; and
  `L(n, k) = ∑ⱼ [n j] S(j, k)`.

The roadmap rests on Mathlib's Stirling, Bell and Pochhammer vocabulary, its permutations, symmetric
polynomials, forward differences and formal power series, and on Tau Ceti's number of cycles of a
permutation with its sign formula (`TauCeti.orbitCount`, the cycle count of
[BelyiMaps](../BelyiMaps/README.md) 0.5), falling-factorial lemmas, complete homogeneous generating
function and formal logarithm. It consumes the set-partition count and the exponential generating
functions of the second kind and of the Bell numbers from
[ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md) 1.1,
2.1 and 2.2, the Eulerian numbers and Worpitzky's identity of
[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md) 2.18 and 2.39, and the
complex Lah numbers of [SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) 4.3. It supplies
words of given content to
[WordAndPermutationStatistics](../WordAndPermutationStatistics/README.md), and the fibre
decomposition of a map to
[BellPolynomialsAndRiordanArrays](../BellPolynomialsAndRiordanArrays/README.md).

Layer 1 treats the signed Stirling numbers and the factorial powers, with orthogonality and
inversion; Layer 2 the binomial recurrences and special values. Layer 3 counts permutations by
cycles and maps between finite sets: surjections, words and paths, compositions, orbits under
relabelling and fibre profiles. Layer 4 treats generating functions, symmetric-function forms and
Eulerian numbers, Layer 5 the Bell numbers, and Layer 6 the Lah numbers.

## Conventions

- **Stirling numbers.** `Nat.stirlingFirst n k` is the unsigned number `[n k]` and
  `Nat.stirlingSecond n k` is `S(n, k)` (Mathlib, by recurrence, with `[0 0] = S(0, 0) = 1`). The
  signed numbers are `signedStirlingFirst n k = (-1)^(n-k) [n k]` in `ℤ`. Charalambides and
  Stanley write `s(n, k)` for the signed numbers and `|s(n, k)|` or `c(n, k)` for the unsigned
  ones; Graham–Knuth–Patashnik write `[n k]` and `{n k}`. The exponent `n - k` is natural
  subtraction; it truncates only where `[n k] = 0`. Here `L(n, k) = Nat.lah n k` is nonnegative;
  the Lah numbers of Comtet and of Charalambides carry the sign `(-1)ⁿ`, and Charalambides writes
  `|L(n, k)|` for `L(n, k)`.
- **Factorial powers.** `X^(n↑) = ascPochhammer R n = X(X + 1)⋯(X + n - 1)` over a semiring and
  `X^(n↓) = descPochhammer R n = X(X - 1)⋯(X - n + 1)` over a ring.
- **Bell numbers.** `ϖₙ = Nat.bell n` (Mathlib, by `ϖ(n + 1) = ∑ᵢ C(n, i) ϖ(n - i)`).
- **Permutations and partitions.** Types are finite with decidable equality, possibly empty. The
  number of cycles of a permutation `σ` is Tau Ceti's `TauCeti.orbitCount σ`, the number of classes
  of `Equiv.Perm.SameCycle σ`, which is the cycle count of BelyiMaps 0.5. It counts fixed points as
  cycles of length one (Mathlib's `Equiv.Perm.cycleType` omits them), and it is the number of parts
  of Mathlib's `Equiv.Perm.partition σ` (`Equiv.Perm.orbitCount_eq_card_parts_partition`). Counts
  are `Nat.card` of subtypes. A partition of a finset `s` into linearly ordered blocks is an element
  of `Finpartition.WithBlockOrders s`: a `Finpartition s` with an enumeration `B ≃ Fin #B` of each
  block.
- **Maps between finite sets.** In 3.3–3.6, `N` and `X` are finite types with `n` and `m`
  elements. The fibres of `f : N → X` are the sets `f⁻¹(b)`, and the occupancy vector of `f` is
  `b ↦ #f⁻¹(b)`, with its zeros. The fibre partition and the fibre sizes of `f` are formed from the
  nonempty fibres only. `m(m - 1)⋯(m - k + 1)` is Mathlib's `Nat.descFactorial m k`, which is `0`
  for `k > m`, and `multichoose(m, n) = C(m + n - 1, n)` is `Nat.multichoose m n`. A composition of
  `n` is Mathlib's `Composition n`, with positive parts; a partition of the integer `n` is
  `Nat.Partition n`.
- **Eulerian numbers.** The descent count of `σ : Equiv.Perm (Fin n)` is the number of `i` with
  `i + 1 < n` and `σ(i + 1) < σ(i)`, and `A(n, q)` is the number of `σ` with `q` descents, as in
  ClassicalArithmeticCompletion 2.18; `Suggested.lean` carries a local copy.
- **Generating functions.** Formal power series over a commutative `ℚ`-algebra `A` for exponential
  generating functions, over a commutative ring for ordinary ones. The exponential generating
  function of `a : ℕ → A` is `∑ₙ aₙ Xⁿ/n!`, the definition of
  ExponentialFormulaAndLabelledStructures 1.1, of which `Suggested.lean` carries a verbatim copy.
  The exponential of a series `C` with constant coefficient `0` is `(PowerSeries.exp A).subst C`;
  `log (1 + X)` is Mathlib's `PowerSeries.log A`, and `log (1/(1 - X))` is
  `PowerSeries.logOf (PowerSeries.mk 1)`, where `PowerSeries.mk 1` is `1/(1 - X)` and
  `PowerSeries.logOf f` is `log` composed with `f - 1`. `Hₙ` is Mathlib's `harmonic n` in `ℚ`.
- **Powers and junk values.** `0⁰ = 1` throughout, in `jⁿ` at `j = 0` and in Dobiński's formula.
  Natural subtraction appears in `n - m` for `m ≤ n` (a hypothesis), in `n - j` for `j ≤ n` (a
  hypothesis), and in sign exponents, where it is harmless as above.

## Layer 1: signed Stirling numbers and factorial powers

The definition is `signedStirlingFirst`. Mathlib's recurrences for `[n k]` and `S(n, k)` and its
Pochhammer recurrences are the starting point; nothing in this layer uses a supplier roadmap.

### 1.1 Signed Stirling numbers of the first kind

*Needs:* Mathlib `Nat.stirlingFirst` with `Nat.stirlingFirst_succ_succ`,
`Nat.stirlingFirst_eq_zero_of_lt` and `Nat.stirlingFirst_self`.

- **Definition** (`signedStirlingFirst`). `s(n, k) = (-1)^(n-k) [n k]` in `ℤ`.
- **Boundary values and recurrence** (`signedStirlingFirst_zero`, `signedStirlingFirst_zero_succ`,
  `signedStirlingFirst_succ_zero`, `signedStirlingFirst_succ_succ`). `s(0, 0) = 1`,
  `s(0, k + 1) = 0`, `s(n + 1, 0) = 0` and `s(n + 1, k + 1) = s(n, k) - n s(n, k + 1)`
  [Ch, Theorem 8.7(a), (8.26), p. 293].
- **Triangle and absolute values** (`signedStirlingFirst_eq_zero_of_lt`, `signedStirlingFirst_self`,
  `natAbs_signedStirlingFirst`). `s(n, k) = 0` for `n < k`, `s(n, n) = 1` and `|s(n, k)| = [n k]`.

These seven statements are the API of the definition. `Suggested.lean` proves them (no `sorry`);
they are not targets.

**Proof** (as in `Suggested.lean`): unfold, and for the recurrence use `Nat.stirlingFirst_succ_succ`
with `(-1)^(n-k) = -(-1)^(n-(k+1))` for `k < n`; the cases `k ≥ n` are the triangle.

**Checks.**
- `s(3, ·) = (0, 2, -3, 1)` and `s(4, ·) = (0, -6, 11, -6, 1)`.
- `∑ₖ s(n, k) = 1, 1, 0, 0, 0, 0` for `n = 0, …, 5` (the falling factorial at `1`).
- Negative control: the convention `(-1)ᵏ [n k]` gives `-2` at `(3, 1)`, while `s(3, 1) = 2`.

### 1.2 Coefficients of the factorial powers

*Needs:* 1.1; Mathlib `ascPochhammer_succ_right`, `descPochhammer_succ_right`; for the prose
corollaries `Polynomial.as_sum_range'`, `Polynomial.eval_eq_sum_range`.

- **Rising factorial** (`coeff_ascPochhammer`). Over every semiring, the coefficient of `Xᵏ` in
  `X^(n↑)` is `[n k]` [GKP, (6.11), p. 263; St, Proposition 1.3.7, (1.28), p. 27].
- **Falling factorial** (`coeff_descPochhammer`). Over every ring, the coefficient of `Xᵏ` in
  `X^(n↓)` is `s(n, k)` [GKP, (6.13), p. 263; St, p. 76].

The expansions `X^(n↑) = ∑ₖ [n k] Xᵏ` and `X^(n↓) = ∑ₖ s(n, k) Xᵏ` as polynomial identities, and
their evaluations at every element, are read off from these by `Polynomial.as_sum_range'` and
`Polynomial.eval_eq_sum_range`; they are prose corollaries.

**Suggested proof:** induction on `n`: `X^((n+1)↑) = X^(n↑) (X + n)`, and the coefficient of
`X^(k+1)` of the product is `n [n, k+1] + [n k]`, which is `Nat.stirlingFirst_succ_succ`; the
falling case uses `X^((n+1)↓) = X^(n↓) (X - n)` and the recurrence of 1.1.

**Checks.**
- `X^(3↑) = X³ + 3X² + 2X` and `X^(4↓) = X⁴ - 6X³ + 11X² - 6X`.
- Over `ℤ`, every coefficient of `X^(n↑)` and `X^(n↓)` for `n ≤ 8` agrees with `[n k]` and
  `s(n, k)` (script).
- Negative control: the coefficient of `X` in `X^(3↑)` is `[3 1] = 2`, not `[3 2] = 3`; the index
  is not reversed.

### 1.3 Powers in factorial powers

*Needs:* Mathlib `Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`,
`descPochhammer_eval_eq_descFactorial`, `Polynomial.eq_of_infinite_eval_eq`, `descPochhammer_map`;
for the rising form `ascPochhammer_eval_neg_eq_descPochhammer`, `ascPochhammer_map`; for the prose
corollary `Polynomial.eval_finsetSum`.

- **Powers in falling factorials** (`X_pow_eq_sum_stirlingSecond_mul_descPochhammer`). Over every
  ring, `Xⁿ = ∑_{k ≤ n} S(n, k) X^(k↓)` [GKP, (6.10), p. 262; St, (1.94d), p. 74].
- **Powers in rising factorials** (`X_pow_eq_sum_stirlingSecond_mul_ascPochhammer`). Over every
  ring, `Xⁿ = ∑_{k ≤ n} (-1)^(n-k) S(n, k) X^(k↑)` [GKP, (6.12), p. 263].

Mathlib has only the evaluation of the falling form at natural numbers
(`Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`); the polynomial identities over every ring are
not in Mathlib or Tau Ceti, and Tau Ceti's Mahler-basis form on `ℤ_p` (Nearby, not here) does not
give it.

Evaluated at an element `x` of a ring (`Polynomial.eval_finsetSum`), the falling form gives
`xⁿ = ∑ₖ S(n, k) x^(k↓)`; this is a prose corollary, and it is the form used in the routes below.

**Suggested proof:** for the falling form work over `ℤ`: at every natural number `m` the two sides
evaluate to `mⁿ` and `∑ₖ S(n, k) m(m - 1)⋯(m - k + 1)`, which agree by
`Nat.pow_eq_sum_stirlingSecond_mul_descFactorial` and `descPochhammer_eval_eq_descFactorial`, so the
polynomials are equal by `Polynomial.eq_of_infinite_eval_eq`; map to `R` along `ℤ → R` with
`descPochhammer_map`. The rising form is the falling form with `X` negated, as in GKP: compose it
with `-X`, rewrite each `(X^(k↓)).comp (-X)` as `(-1)ᵏ X^(k↑)` by
`ascPochhammer_eval_neg_eq_descPochhammer` over `R[X]` at `-X` (with `ascPochhammer_map` and
`descPochhammer_map` along `C`), multiply by `(-1)ⁿ`, and use `(-1)^(n-k) (-1)ᵏ = (-1)ⁿ` for
`k ≤ n`.

**Checks.**
- `n = 3`: `X^(1↓) + 3 X^(2↓) + X^(3↓) = X + 3X² - 3X + X³ - 3X² + 2X = X³`.
- `n = 2`: `X^(2↑) - X^(1↑) = X² + X - X = X²`.
- Over `ℤ`, both forms hold for every `n ≤ 8` (script).
- Negative control: with the rising factorials in the falling form, `n = 2` gives
  `X^(1↑) + X^(2↑) = X² + 2X`; the rising form needs the signs.
- Negative control: `n = 0`: `X⁰ = 1 = S(0, 0) X^(0↓)`; a sum over `1 ≤ k ≤ n` gives `0`.

### 1.4 Orthogonality and inversion

*Needs:* 1.2, 1.3; Mathlib `mul_eq_one_comm`.

- **Orthogonality** (`sum_stirlingSecond_mul_signedStirlingFirst`,
  `sum_signedStirlingFirst_mul_stirlingSecond`). For all `n, m`,
  `∑_{k ≤ n} S(n, k) s(k, m) = δₙₘ` and `∑_{k ≤ n} s(n, k) S(k, m) = δₙₘ`
  [St, Proposition 1.9.1(a), p. 76; GKP, (6.31), p. 266].
- **Falling-factorial coordinates** (`eq_sum_coeff_mul_stirlingSecond`). Over a commutative ring,
  if `f = ∑_{k ≤ N} c_k X^(k↓)` then `c_m = ∑_{j ≤ N} [Xʲ] f · S(j, m)` for `m ≤ N`.
- **Stirling inversion** (`forall_eq_sum_stirlingSecond_iff`). For sequences `a, b` in a
  commutative ring, `bₙ = ∑ₖ S(n, k) aₖ` for all `n` if and only if `aₙ = ∑ₖ s(n, k) bₖ` for all
  `n` [St, Proposition 1.9.1(b), p. 76, there over a field; the proof works over every
  commutative ring].

Since the right side of the coordinate formula depends only on `f`, the coordinates of a
polynomial in falling factorials are unique; this is how 2.1, 4.5 and 6.3 use it. The statement
that the lower triangular matrices `(S(n, k))` and `(s(n, k))` indexed by
`Fin (N + 1)` are mutually inverse is a restatement of the two orthogonality sums.

**Suggested proof:** for the first relation, expand `Xⁿ` by 1.3 in `ℤ[X]` and
each `X^(k↓)` by 1.2, and compare coefficients of `Xᵐ`. The second follows from the first for the
truncated matrices over `Fin (N + 1)`, which are square, by `mul_eq_one_comm`. The coordinate
formula substitutes 1.2 into `f` and applies the second relation; inversion substitutes one side
into the other and applies the two relations, the sums being triangular.

**Checks.**
- `n = 3`, `m = 1`: `∑ₖ S(3, k) s(k, 1) = 1·1 + 3·(-1) + 1·2 = 0`.
- With `aₖ = 1`, `bₙ = ϖₙ`, inversion gives `∑ₖ s(n, k) ϖₖ = 1` for `n = 0, …, 7` (script).
- `X² + 1 = 1 + X^(1↓) + X^(2↓)`, and the coordinate formula returns `(1, 1, 1)`.
- Negative control: the unsigned sum `∑ₖ S(3, k) [k 1]` is `6`, not `0`.

### Dependencies

Layer 1 uses Mathlib and Tau Ceti only.

## Layer 2: further identities

### 2.1 Binomial recurrences

*Needs:* 1.2, 1.3, 1.4; Mathlib `descPochhammer_succ_left`, `ascPochhammer_succ_left`, `add_pow`.

- **Second kind** (`stirlingSecond_succ_succ_eq_sum_choose`).
  `S(n + 1, m + 1) = ∑_{k ≤ n} C(n, k) S(k, m)` [GKP, (6.15), p. 265].
- **First kind** (`stirlingFirst_succ_succ_eq_sum_choose`).
  `[n + 1, m + 1] = ∑_{k ≤ n} [n k] C(k, m)` [GKP, (6.16), p. 265].

**Suggested proof:** for the second kind, write `X^(n+1) = X ((X - 1) + 1)ⁿ`, expand by `add_pow`
and each `(X - 1)ᵏ` by 1.3 in `ℤ[X]` composed with `X - 1`, and use `X · (X - 1)^(m↓) = X^((m+1)↓)`
(`descPochhammer_succ_left`); comparing with the expansion 1.3 of `X^(n+1)` by the uniqueness of
coordinates in 1.4 gives the identity. For the first kind, `X^((n+1)↑) = X · (X + 1)^(n↑)`
(`ascPochhammer_succ_left`), expand `(X + 1)^(n↑)` by 1.2 and `add_pow`, and compare coefficients of
`X^(m+1)`.

**Checks.**
- `S(4, 2) = C(3, 1) S(1, 1) + C(3, 2) S(2, 1) + C(3, 3) S(3, 1) = 3 + 3 + 1 = 7`.
- `[4 2] = 11 = [3 1]·1 + [3 2]·2 + [3 3]·3 = 2 + 6 + 3`.
- Negative control: without the shift, `∑ₖ C(3, k) S(k, 1) = 7`, not `S(3, 1) = 1`.

### 2.2 Special values

*Needs:* Mathlib `Nat.stirlingSecond_one_right`, `Nat.stirlingFirst_one_right`, `harmonic_succ`.

- **`S(n + 1, 2)`** (`Nat.stirlingSecond_succ_two`). `S(n + 1, 2) = 2ⁿ - 1` [GKP, Table 264,
  p. 264].
- **`[n + 1, 2]`** (`Nat.stirlingFirst_succ_two`). In `ℚ`, `[n + 1, 2] = n! Hₙ` [GKP, Table 264,
  p. 264].

**Suggested proof:** induction on `n` with the recurrences and the values at `k = 1`.

**Checks.**
- `S(n + 1, 2) = 0, 1, 3, 7, 15, 31, 63` for `n = 0, …, 6`.
- `[n + 1, 2] = 0, 1, 3, 11, 50, 274, 1764` for `n = 0, …, 6`, and `3! H₃ = 11`.
- Negative control: GKP's printed form `2^(n-1) - 1` holds for `S(n, 2)` with `n ≥ 1`; read at
  `n + 1` without the shift it gives `S(3, 2) = 1` instead of `3`.

### 2.3 Power sums

*Needs:* 1.3; Tau Ceti `TauCeti.sum_Ico_descPochhammer_eval`.

`∑_{k<n} kᵐ = ∑ⱼ S(m, j) n^((j+1)↓)/(j + 1)` over a field of characteristic zero, and its
cleared form over every ring, is a prose corollary: expand `kᵐ` by 1.3 evaluated at `k` and sum
each falling factorial over `[0, n)` by `TauCeti.sum_Ico_descPochhammer_eval`.

**Checks.**
- `m = 2`, `n = 4`: `0 + 1 + 4 + 9 = 14 = S(2, 1)·4·3/2 + S(2, 2)·4·3·2/3`.
- The formula holds for `m < 7`, `n < 9` (script).
- Negative control: summing over `k ≤ n` instead of `k < n` at `m = 2`, `n = 4` gives `30`.

### Dependencies

Layer 2 uses Layer 1, Mathlib and Tau Ceti.

## Layer 3: permutations by cycles and maps between finite sets

The number of cycles of a permutation is Tau Ceti's `TauCeti.orbitCount` (Conventions); it is not
defined here. The definitions of this layer are `wordsOfContent` and `unitStepPaths` (3.3), and
`fibrePartition`, `fibreSizes`, `relabelAction` and `orbitsMeeting` (3.5).

### 3.1 Cycles of permutations

*Needs:* [BelyiMaps](../BelyiMaps/README.md) 0.5 (the cycle count with fixed points, its invariance
under transport and the sign identity); Tau Ceti `TauCeti.orbitCount`, `Equiv.orbitCount_permCongr`,
`Equiv.Perm.orbitCount_pos`, `TauCeti.orbitCount_add_one_eq_of_semiconj`,
`TauCeti.orbitCount_mul_swap_add_one`, `TauCeti.orbitCount_mul_comm`; Mathlib
`Equiv.Perm.decomposeOption`, `Equiv.Perm.decomposeOption_symm_apply`, `Fintype.equivFin`,
`Nat.stirlingFirst_succ_succ`; for the prose corollaries 1.1, 1.2 and Tau Ceti
`Equiv.Perm.sign_eq_neg_one_pow_card_sub_orbitCount`.

- **Count** (`card_orbitCount_eq_stirlingFirst`). The permutations of an `n`-element type with `k`
  cycles number `[n k]` [St, Lemma 1.3.6, p. 26; GKP, (6.8), p. 261].

The number of cycles and its API are not owned here. Tau Ceti
(`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`), realising BelyiMaps 0.5, has the definition
`TauCeti.orbitCount`, its comparison `Equiv.Perm.orbitCount_eq_card_parts_partition` with the number
of parts of Mathlib's `Equiv.Perm.partition`, the value `TauCeti.orbitCount_one` at the identity,
the invariance under conjugation `TauCeti.orbitCount_conj` and under relabelling
`Equiv.orbitCount_permCongr`, the bound `Equiv.Perm.orbitCount_le_card` by the number of points, and
the sign formula `Equiv.Perm.sign_eq_neg_one_pow_card_sub_orbitCount`: a permutation of an
`n`-element type with `c` cycles has sign `(-1)^(n-c)`. The decomposition of the number of cycles
into the cycles of length at least two and the fixed points is also BelyiMaps 0.5. None of these is
restated; the count is stated on `TauCeti.orbitCount`.

Write `c(σ)` for the number of cycles. The counting forms `∑_σ y^(c(σ)) = y^(n↑)` and
`∑_{c(σ) = k} sign σ = s(n, k)` are prose corollaries: the first of the count and 1.2, the second of
the count, the sign formula above and the definition in 1.1.

**Suggested proof:** induction on the number of points. Relabelling keeps the number of cycles
(`Equiv.orbitCount_permCongr`), so with `Fintype.equivFin` it suffices to pass from a finite type
`α` with `n` elements to `Option α`. The inverse of
`Equiv.Perm.decomposeOption : Perm (Option α) ≃ Option α × Perm α` sends `(i, τ)` to
`swap none i * optionCongr τ` (`Equiv.Perm.decomposeOption_symm_apply`). The permutation
`optionCongr τ` has one cycle more than `τ`, by `TauCeti.orbitCount_add_one_eq_of_semiconj` along
`some`, which misses exactly `none`; this is the case `i = none`. For `i = some a`, the product
`swap none (some a) * optionCongr τ` has as many cycles as `optionCongr τ * swap (some a) none`
(`TauCeti.orbitCount_mul_comm`), which has one cycle fewer than `optionCongr τ`
(`TauCeti.orbitCount_mul_swap_add_one`, since `optionCongr τ` fixes `none`), so it has as many
cycles as `τ`. Hence the permutations of `Option α` with `k + 1` cycles number
`[n k] + n [n, k + 1]`, which is `Nat.stirlingFirst_succ_succ`; none has `0` cycles
(`Equiv.Perm.orbitCount_pos`), and the only permutation of an empty type has `0` cycles.

**Checks.**
- On `Fin 3`: the identity has `3` cycles, a transposition `2`, a `3`-cycle `1`; the counts
  `(0, 2, 3, 1)` are `[3 ·]`.
- On `Fin 0`: the unique permutation has `0` cycles, and `[0 0] = 1`.
- Signed counts on `Fin 4` by number of cycles are `(0, -6, 11, -6, 1) = s(4, ·)`.
- Negative control: counting by `Multiset.card σ.cycleType` (fixed points omitted) on `Fin 3`
  gives `(1, 5, 0, 0)`, not `[3 ·]`.

### 3.2 Surjections

*Needs:* Mathlib `Nat.stirlingSecond_succ_succ`, `Fintype.equivFin`; for the prose corollaries,
Mathlib `Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`,
`Nat.descFactorial_eq_factorial_mul_choose`, `Finset.sum_comm`, `fwdDiff_iter_eq_sum_shift`,
`fwdDiff_iter_choose_zero`, and ExponentialFormulaAndLabelledStructures 2.1.

- **Surjections** (`card_surjective_eq_factorial_mul_stirlingSecond`). The surjections from an
  `n`-element type onto a `k`-element type number `k! S(n, k)` [St, §1.9, Twelvefold Way, entry 3,
  p. 75].

The explicit formula `k! S(n, k) = ∑ⱼ (-1)^(k-j) C(k, j) jⁿ` in `ℤ` [GKP, (6.19), p. 265; St,
(1.94a), p. 74] is a prose corollary: as functions of `j : ℕ`, `jⁿ = ∑ₘ m! S(n, m) C(j, m)` by
`Nat.pow_eq_sum_stirlingSecond_mul_descFactorial` and `Nat.descFactorial_eq_factorial_mul_choose`.
Substitute this into the alternating sum and exchange the two finite sums (`Finset.sum_comm`); for
each `m` the inner sum `∑ⱼ (-1)^(k-j) C(k, j) C(j, m)` is the `k`-th forward difference of
`j ↦ C(j, m)` at `0` (`fwdDiff_iter_eq_sum_shift`), which is `δₖₘ` (`fwdDiff_iter_choose_zero`).
That `S(n, k)` counts the set partitions of an `n`-element set into `k` blocks is
ExponentialFormulaAndLabelledStructures 2.1, and is not restated.

**Suggested proof:** transport to `Fin n → Fin k`. A surjection `Fin (n + 1) → Fin (k + 1)`
either restricts to a surjection on the first `n` points (`k + 1` choices of the last value) or
its restriction misses exactly the last value and is a surjection onto the other `k` values
(`k + 1` choices of the missed value); this gives
`(k + 1)! S(n + 1, k + 1) = (k + 1) (k + 1)! S(n, k + 1) + (k + 1) k! S(n, k)`, which is the
recurrence times `(k + 1)!`.

**Checks.**
- `n = 3`, `k = 2`: `6 = 2! S(3, 2)`.
- `n = k = 0`: one surjection (the empty map), `0! S(0, 0) = 1`; `n = 2`, `k = 0`: none.
- Negative control: the explicit formula with `0⁰ = 0` gives `0` at `n = k = 0` instead of `1`.

### 3.3 Words of given content and unit-step paths

*Needs:* Mathlib `Multiset.countPerms`, `Multiset.countPerms_filter_ne`, `Nat.multinomial`,
`Nat.multinomial_spec`, `Nat.multinomial_insert`, `Finset.card_powersetCard`.

- **Definition** (`wordsOfContent`). For a multiset `M` on a type `α`, the finite set of words
  `w : Fin n → α` whose multiset of letters is `M`. Membership is `mem_wordsOfContent`, proved in
  `Suggested.lean`.
- **Count of words** (`card_wordsOfContent`). If `M` has `n` elements, there are
  `Multiset.countPerms M` words of length `n` with content `M`
  [StA, (1.22), p. 27; Ai, p. 34 <!-- UNVERIFIED -->].
- **Maps with prescribed fibre sizes** (`card_fibres_eq_multinomial`). Let `N` have `n` elements
  and let `v : X → ℕ` have sum `n`. The maps `f : N → X` with `#f⁻¹(b) = v(b)` for every `b` number
  the multinomial coefficient `n!/∏_b v(b)!` [StA, §1.2, (1.23), p. 27; Ch, pp. 340–343
  <!-- UNVERIFIED -->].
- **Unit-step paths** (`unitStepPaths`, `exists_equiv_unitStepPaths`, `card_unitStepPaths`). A
  unit-step path of length `L` from `0` to `v ∈ ℕᵈ` is a sequence `p₀ = 0, p₁, …, p_L = v` in `ℤᵈ`
  whose steps `p_{i+1} - pᵢ` are coordinate vectors. Sending a path to the directions of its steps
  is a bijection onto the words of length `L` with `vᵢ` letters `i`. Hence every such path has
  length `∑ᵢ vᵢ`, and `(∑ᵢ vᵢ)!/∏ᵢ vᵢ!` of them have that length
  [StA, Proposition 1.2.1, p. 28].

The first count is the second one at `N = Fin n` with `v` the multiplicities of `M`. The recursion
`(n; v) = C(n, v(a)) (n - v(a); v without a)` of multinomial coefficients is Mathlib's
`Nat.multinomial_insert`.

**Suggested proof:** for the fibres, induct on the target: choose the `v(a)` points over one
element `a` (`Finset.card_powersetCard`) and map the others to the remaining elements;
`Nat.multinomial_insert` is the same recursion. The count of words is this with
`Multiset.countPerms_filter_ne`. For the paths, the inverse map sends a word to its partial sums
`pᵢ = ∑_{j < i} e_{w(j)}`; the last one is `v` exactly when `w` has `vᵢ` letters `i`, and the
direction of a step is determined because the coordinate vectors are distinct.

**Checks.**
- Content `{0, 0, 1}`: the words `001`, `010`, `100`, and `3!/(2! 1!) = 3`.
- `v = (2, 2)`: `6` paths; `v = 0`: one path, of length `0`, also in dimension `0`.
- The fibre count holds for `n ≤ 6` and `#X ≤ 4` (brute force), and the path count for `d ≤ 3` and
  `L ≤ 5`.
- Negative control: for `n ≠ card M` there is no word of length `n` with content `M`, although
  `Multiset.countPerms M ≥ 1`; the length must be the size of the content.
- Negative control: with the steps `-eᵢ` also allowed, paths from `0` to `0` of length `2` exist,
  and the length is no longer determined by `v`.

### 3.4 Compositions and occupancy vectors

*Needs:* Mathlib `Composition`, `Composition.card_boundaries_eq_succ_length`, `compositionEquiv`,
`compositionAsSetEquiv`, `Finset.card_powersetCard`.

- **Separators** (`exists_equiv_composition_powersetCard`). For `n, k ≥ 1`, sending a composition
  `n = a₁ + ⋯ + aₖ` into positive parts to its partial sums `{a₁, a₁ + a₂, …, a₁ + ⋯ + aₖ₋₁}` is a
  bijection onto the `(k - 1)`-element subsets of `{1, …, n - 1}` [StA, §1.2, p. 25; Ai,
  Exercise 3.64, p. 132 <!-- UNVERIFIED -->].
- **Count** (`card_composition_length`). For `n, k ≥ 1` there are `C(n - 1, k - 1)` compositions of
  `n` with `k` parts [StA, §1.2, p. 25].

With zero parts allowed, a composition of `n` into parts indexed by `X` is an occupancy vector
`v : X → ℕ` with sum `n`, the list of fibre sizes of a map from an `n`-element set to `X`. The
occupancy vectors of sum `n` number `multichoose(#X, n)`, which is Mathlib's
`Finset.card_finsuppAntidiag_nat_eq_multichoose`. Those bounded by the multiplicities of a multiset
`M` are the submultisets of `M` with `n` elements, and the submultisets of `M` of all sizes number
`∏_a (count a M + 1)`, which is Mathlib's `Multiset.card_Iic`. Neither count is restated as a
target.

**Suggested proof:** Mathlib's `compositionEquiv` and `compositionAsSetEquiv` identify the
compositions of `n` with the subsets of an `(n - 1)`-element set of separators, shifted to start at
`0`. The composition has `k` parts exactly when its boundaries, with `0` and `n`, number `k + 1`
(`Composition.card_boundaries_eq_succ_length`). Count with `Finset.card_powersetCard`.

**Checks.**
- `n = 4`, `k = 2`: the compositions `(1, 3), (2, 2), (3, 1)` have the separators `1, 2, 3`.
- The bijection holds for `1 ≤ n ≤ 8`, `1 ≤ k ≤ 9` (brute force); for `k > n` both sides are empty.
- Negative control: `n = 0`, `k = 1`: there is no composition, but `C(0 - 1, 1 - 1) = 1` with
  natural subtraction; `n = 1`, `k = 0`: none, but `C(0, 0) = 1`.
- `M = {0, 0, 1}` has `(2 + 1)(1 + 1) = 6` submultisets, of which `2` have two elements.

### 3.5 Orbits of maps under relabelling

*Needs:* §3.2, §3.4; ExponentialFormulaAndLabelledStructures §2.1; Mathlib `DomMulAct`,
`MulAction.orbitRel`, `MulAction.prodOfSMulCommClass`, `Finpartition.ofSetoid`,
`Finpartition.mem_part_ofSetoid_iff_rel`, `Setoid.ker`, `Sym.card_sym_eq_multichoose`,
`Finset.card_powersetCard`, `Nat.Partition`, `Nat.stirlingSecond_succ_succ`,
`Nat.stirlingSecond_succ_self_left`.

Let `N` and `X` be finite types with `n` and `m` elements. The permutations of `N` act on the maps
`N → X` by precomposition (Mathlib's action of `(Equiv.Perm N)ᵈᵐᵃ`), those of `X` by
postcomposition, and the two actions commute, so their product acts (`relabelAction`). Being
injective and being surjective are constant on the orbits of all three.

- **Definitions** (`fibrePartition`, `fibreSizes`, `orbitsMeeting`). The fibre partition of `f` is
  the partition of `N` into the nonempty fibres `f⁻¹(b)`. The fibre sizes of `f` are the multiset of
  the numbers `#f⁻¹(b) ≠ 0`. `orbitsMeeting G P` is the number of orbits of `G` with an element
  satisfying `P`.
- **Source relabelled** (`exists_equiv_orbits_source`). `f ↦` its multiset of values is a bijection
  from the orbits of `Perm N` onto the multisets of `n` elements of `X`; equivalently
  `f ↦ (#f⁻¹(b))_b` is one onto the occupancy vectors of sum `n`. The injections correspond to the
  `n`-element subsets of `X`, and the surjections to the vectors without a zero entry.
- **Target relabelled** (`exists_equiv_orbits_target`). `f ↦` its fibre partition is a bijection
  from the orbits of `Perm X` onto the partitions of `N` into at most `m` blocks. The injections
  correspond to the partition into singletons, and the surjections to the partitions with `m`
  blocks.
- **Both relabelled** (`exists_equiv_orbits_both`). `f ↦` its fibre sizes is a bijection from the
  orbits of the product onto the partitions of the integer `n` into at most `m` parts. The
  injections correspond to `1 + ⋯ + 1`, and the surjections to the partitions with exactly `m`
  parts.
- **The twelvefold way** (`orbitsMeeting_source`, `orbitsMeeting_target`, `orbitsMeeting_both`). The
  numbers of maps up to relabelling are the following [StA, §1.9, pp. 79–88, table p. 81; Ai, p. 34
  <!-- UNVERIFIED -->], with `p_k(n)` the number of partitions of `n` with `k` parts and `[n ≤ m]`
  equal to `1` if `n ≤ m` and to `0` otherwise.

| Relabelled | All maps | Injections | Surjections |
|---|---|---|---|
| neither | `mⁿ` | `m(m - 1)⋯(m - n + 1)` | `m! S(n, m)` |
| source | `multichoose(m, n)` | `C(m, n)` | `multichoose(m, n - m)` if `m ≤ n`, else `0` |
| target | `S(n, 0) + ⋯ + S(n, m)` | `[n ≤ m]` | `S(n, m)` |
| both | `p₀(n) + ⋯ + p_m(n)` | `[n ≤ m]` | `p_m(n)` |

- **Two fewer blocks than points** (`Nat.stirlingSecond_add_two_left`).
  `S(n + 2, n) = C(n + 2, 3) + 3 C(n + 2, 4)` [StA, §1.9, pp. 81–82].

The targets are the last three rows. In the first row, the first two entries are Mathlib's
`Fintype.card_fun` and `Fintype.card_embedding_eq`, and the third is §3.2. For `n, m ≥ 1` the number
of surjections with the source relabelled is also `C(n - 1, m - 1)`, the count of §3.4: enumerate
`X`, and the fibre sizes of a surjection are a composition of `n` with `m` parts.

**Suggested proof:** two maps with equal occupancy vectors differ by a permutation of `N` assembled
from bijections of the fibres; two maps with the same fibre partition differ by a bijection between
their images, which extends to a permutation of `X`. If the fibre sizes agree as multisets, a
permutation of `X` makes the occupancy vectors agree. For surjectivity of the three bijections, map
the points according to the vector, or inject the at most `m` blocks into `X`. The counts follow
from `Sym.card_sym_eq_multichoose` and `Finset.card_powersetCard`; for entry 6 by removing one point
from each fibre; for entries 7 and 9 from the count of partitions into `k` blocks of
ExponentialFormulaAndLabelledStructures §2.1. The value of `S(n + 2, n)` is an induction on `n` with
`Nat.stirlingSecond_succ_succ` and `Nat.stirlingSecond_succ_self_left`.

**Checks.**
- `n = 3`, `m = 2`: the three rows are `4, 0, 2`, then `4, 0, 3`, then `2, 0, 1`.
- `n = m = 0`: there is one map, injective and surjective, and every entry is `1`.
- The bijections and all nine entries hold for `n ≤ 6`, `m ≤ 4` (brute force over orbits).
- Negative control: `n = 1`, `m = 2`: no map is surjective, but `multichoose(2, 1 - 2)` is `1` with
  natural subtraction; the condition `m ≤ n` is needed.
- Negative control: `n = m = 2`: the orbits under both relabellings are `2`, while the occupancy
  vectors are `3`; the fibre sizes must be taken without their order.
- `S(4, 2) = 7 = C(4, 3) + 3 C(4, 4)`.

### 3.6 Fibre profiles

*Needs:* §3.2, §3.5; Mathlib `Finpartition`, `Finset.card_powersetCard`,
`Nat.descFactorial_eq_factorial_mul_choose`.

The **profile** of a map `f : N → X` records, for each `j ≥ 1`, the number `a_j` of elements of `X`
with exactly `j` preimages. It is the multiplicity function of the multiset `fibreSizes f` of §3.5,
so `∑_j j a_j = n`, and `k = ∑_j a_j` is the number of values of `f`.

- **Fibre sizes are block sizes** (`map_card_parts_fibrePartition`). The block sizes of the fibre
  partition of `f` are the fibre sizes of `f`.
- **Fibre decomposition** (`exists_equiv_finpartition_embedding`). The maps `N → X` correspond to
  the pairs `(P, ι)` of a partition `P` of `N` and an injection `ι` of the blocks of `P` into `X`:
  the map `f` goes to its fibre partition with the injection `B ↦` the value of `f` on `B`.
- **Profile refinement** (`exists_equiv_fibreSizes`). For every multiset `μ`, this restricts to a
  bijection from the maps with fibre sizes `μ` onto the pairs `(P, ι)` in which `P` has block sizes
  `μ` [StA, §1.9, pp. 83, 87–88; Ch, pp. 340–343 <!-- UNVERIFIED -->].
- **Maps by number of values** (`card_ncard_range_eq_descFactorial_mul_stirlingSecond`). The maps
  `N → X` with exactly `k` values number `m(m - 1)⋯(m - k + 1) S(n, k)` [StA, (1.96), p. 83].

A map with a given profile is thus built by forming the blocks first and injecting them into the
target second. The number of injections, `m(m - 1)⋯(m - k + 1)`, depends only on `k`, so the number
of maps with profile `(a_j)` is this factor times the number of partitions of `N` with `a_j` blocks
of size `j`. [BellPolynomialsAndRiordanArrays](../BellPolynomialsAndRiordanArrays/README.md) 4.2
counts those partitions and evaluates the product as
`m(m - 1)⋯(m - k + 1) n!/∏_j ((j!)^{a_j} a_j!)`. Nothing in this section uses that evaluation. At
`k = m` the last target is the count of surjections of §3.2, the onto case; summed over `k` it is
Mathlib's `Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`.

**Suggested proof:** the inverse of the decomposition sends `(P, ι)` to the map `a ↦ ι(B)` for the
block `B` containing `a`; its nonempty fibres are the blocks of `P` because `ι` is injective. The
refinement restricts the bijection along `map_card_parts_fibrePartition`. For the last target,
factor a map through its image: there are `C(m, k)` images with `k` elements
(`Finset.card_powersetCard`) and `k! S(n, k)` surjections onto each (§3.2), and
`C(m, k) k! = m(m - 1)⋯(m - k + 1)` (`Nat.descFactorial_eq_factorial_mul_choose`).

**Checks.**
- `n = m = 0`: the one map has the empty profile and corresponds to the empty partition with the
  empty injection; at `k = 0` the count is `1 · S(0, 0) = 1`.
- `n = 4`, `m = 3`: the fibre sizes `{4}`, `{3, 1}`, `{2, 2}`, `{2, 1, 1}` occur for
  `3, 24, 18, 36` maps, with sum `3⁴ = 81`.
- The same case by number of values: `3 · S(4, 1) = 3`, `6 · S(4, 2) = 42 = 24 + 18` and
  `6 · S(4, 3) = 36`.
- `n = 5`, `m = 2`: the `30 = 2! S(5, 2)` surjections are `10` with fibre sizes `{4, 1}` and `20`
  with `{3, 2}`.
- The decomposition, the count for each profile and the count for each `k` hold for `n ≤ 6`,
  `m ≤ 4` (brute force).
- Negative control: pairing a partition with an arbitrary map of its blocks, not an injection, gives
  `4 + 2 = 6` pairs at `n = m = 2`, not `2² = 4`.

### Dependencies

Sections 3.1 and 3.2 use Mathlib and Tau Ceti's number of cycles of a permutation (BelyiMaps 0.5);
their prose corollaries use Layer 1 (1.1 and 1.2 in the counting forms) and
ExponentialFormulaAndLabelledStructures 2.1. Sections 3.3 and 3.4 use Mathlib only. Section 3.5 uses
§§3.2 and 3.4 and ExponentialFormulaAndLabelledStructures 2.1, and §3.6 uses §§3.2 and 3.5.

## Layer 4: generating functions

### 4.1 From columns to the bivariate generating function

*Needs:* Mathlib `PowerSeries.exp`, `PowerSeries.coeff_exp`, `PowerSeries.coeff_subst'`,
`PowerSeries.HasSubst.of_constantCoeff_zero'`; for the prose corollaries 1.2, 4.2, 6.4.

- **Column to bivariate** (`egf_sum_mul_pow_eq_exp`). Let `a : ℕ → ℕ → A` and let `L` be a power
  series with constant coefficient `0` such that `k! ∑ₙ a(n, k) Xⁿ/n! = Lᵏ` for every `k`. Then for
  every `y : A`, `∑ₙ (∑_{k ≤ n} a(n, k) yᵏ) Xⁿ/n! = exp (y L)`.

No vanishing hypothesis on `a` is needed: the hypothesis forces `a(n, k) = 0` for `k > n`, since
`Lᵏ` has order at least `k` and `A` is a `ℚ`-algebra. The bivariate generating functions
`∑ₙ (∑ₖ [n k] yᵏ) Xⁿ/n! = exp (y log (1/(1 - X)))`, which is `∑ₙ y^(n↑) Xⁿ/n!` by 1.2 and the series
`(1 - X)^(-y)` [GKP, (7.55), p. 352], and `∑ₙ (∑ₖ L(n, k) yᵏ) Xⁿ/n! = exp (yX/(1 - X))` [Co, Theorem
3.3B, [3j], p. 135] are one-step corollaries: this headline applied to 4.2 and 6.4. The second-kind
form `∑ₙ (∑ₖ S(n, k) yᵏ) Xⁿ/n! = exp (y (eˣ - 1))` [GKP, (7.54), p. 352] is not a target here: it is
the exponential formula of ExponentialFormulaAndLabelledStructures 1.1, with the weights
`(0, y, y, …)`, together with its 2.1.

**Suggested proof:** by `PowerSeries.coeff_subst'` the coefficient of `Xⁿ` in `exp (y L)` is
`∑ₖ (yᵏ/k!) [Xⁿ] Lᵏ`, a finite sum since `[Xⁿ] Lᵏ = 0` for `k > n`; substitute the hypothesis.

**Checks.**
- `a(n, k) = S(n, k)`, `L = eˣ - 1` (the column generating functions of
  ExponentialFormulaAndLabelledStructures 2.2): the coefficients of `exp (y (eˣ - 1))` are the row
  polynomials of `S` up to `X⁸` (script).
- `a(n, k) = [n k]`, `L = log (1/(1 - X))`, `y = -1`: `n!`-scaled coefficients `1, -1, 0, 0, …`,
  which are those of `1 - X`.
- Negative control: with `L = 1`, `a(0, k) = 1/k!` and `a(n, k) = 0` for `n ≥ 1` satisfy the
  column hypothesis, the left side is `1` for every `y`, and `exp (y · 1)` is not a formal
  substitution (its analytic value is `eʸ`); `constantCoeff L = 0` is needed.

### 4.2 Exponential generating functions of the first kind

*Needs:* 1.1; Mathlib `PowerSeries.log`, `PowerSeries.logOf`, `PowerSeries.derivative_log`,
`PowerSeries.derivative_pow`, `PowerSeries.derivative.ext`, `HasUniqueDiv.of_module_rat`,
`PowerSeries.mk_one_pow_eq_mk_choose_add`; Tau Ceti `PowerSeries.logOf_eq_mk_iff`,
`PowerSeries.derivative_mk_inv_smul`.

- **First kind** (`egf_stirlingFirst`). Over a commutative `ℚ`-algebra, for every `k`,
  `k! ∑ₙ [n k] Xⁿ/n! = (log (1/(1 - X)))ᵏ` and `k! ∑ₙ s(n, k) Xⁿ/n! = (log (1 + X))ᵏ`
  [GKP, (7.50), p. 352; Ch, Corollary 8.1, (8.18), p. 283, for `[n k]`; Ch, Theorem 8.3, (8.16),
  p. 282, for `s(n, k)`].

The second-kind analogue `k! ∑ₙ S(n, k) Xⁿ/n! = (eˣ - 1)ᵏ` is
ExponentialFormulaAndLabelledStructures 2.2, and is not restated.

**Suggested proof:** induction on `k`. Write `G = log (1/(1 - X)) = ∑_{n≥1} Xⁿ/n`: since
`mk 1 · mk 1 = mk (n ↦ n + 1)` (`PowerSeries.mk_one_pow_eq_mk_choose_add` at `d = 1`) is the
derivative of `mk 1`, and `constantCoeff (mk 1) = 1`, `PowerSeries.logOf_eq_mk_iff` with `s = 1`
gives the coefficients `1/n` of `G`, so by `PowerSeries.derivative_mk_inv_smul` its
derivative is `PowerSeries.mk 1`. With `Fₖ = ∑ₙ [n k] Xⁿ/n!` the recurrence gives
`(1 - X) F'ₖ₊₁ = Fₖ`, and `(Gᵏ⁺¹/(k + 1)!)' = (Gᵏ/k!) · PowerSeries.mk 1` by
`PowerSeries.derivative_pow`; both sides of the claim have constant coefficient `0` for
`k + 1 ≥ 1`, so they are equal by `PowerSeries.derivative.ext`, whose hypothesis `HasUniqueDiv A`
holds for a `ℚ`-algebra by `HasUniqueDiv.of_module_rat`. The signed case is the same with
`log (1 + X)`, whose derivative `∑ₙ (-1)ⁿ Xⁿ = (1 + X)⁻¹` is `PowerSeries.derivative_log`, and
the recurrence of 1.1.

**Checks.**
- `k = 0`: both sides are `1`.
- `log (1/(1 - X))` has coefficients `0, 1, 1/2, 1/3, …`; `k = 2`, `n = 3`:
  `2 · [3 2]/3! = 1 = [X³] (X + X²/2 + X³/3)²`.
- The identities hold for `k ≤ 4` up to `X⁸` (script).
- Negative control: `[X²] log (1 + X) = -1/2`, while `[2 1]/2! = 1/2`; the unsigned numbers do not
  go with `log (1 + X)`.

### 4.3 Ordinary generating function of the second kind

*Needs:* Mathlib `Nat.stirlingSecond_succ_succ`.

- **Rational generating function** (`mk_stirlingSecond_mul_prod`). Over every commutative ring,
  `(∑ₙ S(n, k) Xⁿ) (1 - X)(1 - 2X) ⋯ (1 - kX) = Xᵏ` [St, (1.94c), p. 74; Co, Theorem 5.2C, [2d],
  p. 207; GKP, (7.47), p. 352].

**Suggested proof:** induction on `k`: the recurrence gives
`(∑ₙ S(n, k + 1) Xⁿ) (1 - (k + 1) X) = X ∑ₙ S(n, k) Xⁿ`.

**Checks.**
- `k = 0`: `∑ₙ S(n, 0) Xⁿ = 1` and the empty product is `1`.
- The identity holds for `k ≤ 4` up to `X⁸` (script).
- Negative control: at `k = 1` without the factor `(1 - X)` the left side is `X + X² + X³ + ⋯`,
  not `X`.

### 4.4 Symmetric-function forms

*Needs:* 1.2, 4.3; Mathlib `ascPochhammer_succ_right`, `MvPolynomial.esymm`, `MvPolynomial.hsymm`,
`MvPolynomial.aeval_esymm_eq_multiset_esymm`, `Multiset.prod_X_add_C_coeff`; Tau Ceti
`TauCeti.mk_aeval_hsymm_eq_prod_mk_pow`.

- **First kind** (`stirlingFirst_eq_aeval_esymm`). For `j ≤ n`, `[n, n - j] = e_j(0, 1, …, n - 1)`
  [St, (1.29), p. 27; Ch, Theorem 8.1, (8.11), p. 280].
- **Second kind** (`stirlingSecond_add_eq_aeval_hsymm`). `S(n + k, k) = h_n(1, 2, …, k)`
  [Co, Theorem 5.2D, [2e], pp. 207–208; Ch, Theorem 8.11, p. 298].

**Suggested proof:** `X^(n↑) = ∏_{i<n} (X + i)` (induction with `ascPochhammer_succ_right`); by
Vieta, `Multiset.prod_X_add_C_coeff`, its coefficient of `X^(n-j)` is `e_j` of the multiset
`{0, …, n - 1}`, which is the `MvPolynomial.aeval` of `MvPolynomial.esymm` by
`MvPolynomial.aeval_esymm_eq_multiset_esymm`; conclude with 1.2. For the second kind,
`TauCeti.mk_aeval_hsymm_eq_prod_mk_pow` at `ψ i = i + 1` gives `∑ₙ h_n(1, …, k) Xⁿ = ∏ⱼ (1 - jX)⁻¹`,
which is `X⁻ᵏ ∑ₙ S(n, k) Xⁿ` by 4.3; this proves both forms over `ℤ`. Over a commutative semiring
both sides are casts of natural numbers: the first by 1.2, which holds over every semiring, the
second because `MvPolynomial.hsymm` is a sum of monomials with coefficient `1`, so its evaluation at
natural numbers is a natural number; the identity in `ℤ` therefore descends to `ℕ` and casts to `R`.

**Checks.**
- `[4 2] = e_2(0, 1, 2, 3) = 11` and `S(4, 2) = h_2(1, 2) = 1 + 2 + 4 = 7`.
- `j = 0`: `[n n] = 1 = e_0`; `n = 0`: `S(k, k) = 1 = h_0`.
- Negative control: `e_2(1, 2, 3, 4) = 35 = [5 3]`, not `[4 2]`; the variables start at `0`.
- Negative control: at `n = 0`, `j = 1` (dropping `j ≤ n`), `n - j` truncates to `0` and the left
  side is `[0 0] = 1`, while `e_1` of no variables is `0`.

### 4.5 Eulerian numbers and Stirling numbers

*Needs:* 1.3, 1.4; ClassicalArithmeticCompletion 2.18 (the definition) and 2.39(b), (d); Mathlib
`Nat.add_choose_eq`, `Nat.descFactorial_eq_factorial_mul_choose`,
`Polynomial.eq_of_infinite_eval_eq`, `PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one`.

- **Eulerian to Stirling** (`factorial_mul_stirlingSecond_eq_sum_eulerianNumber`). For `m ≤ n`,
  `m! S(n, m) = ∑ₖ A(n, k) C(k, n - m)` [GKP, (6.39), p. 269].

The power series of `mᵈ`: for `d ≥ 1`, over every commutative ring,
`(1 - X)^(d+1) ∑ₘ mᵈ Xᵐ = ∑_{k<d} A(d, k) X^(k+1)` [St, Proposition 1.4.4, (1.37), p. 33], is a
prose corollary of ClassicalArithmeticCompletion 2.39(d): multiplying by
`∑ⱼ C(d + j, d) Xʲ = (1 - X)^(-(d+1))` (`PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one`), the
coefficient of `X^(q+1)` of the right side is `∑_{k ≤ q} A(d, k) C(d + q - k, d)`, which is
`(q + 1)ᵈ` by 2.39(d), and the coefficient of `X⁰` is `0ᵈ = 0` for `d ≥ 1`.

Worpitzky's identity `xⁿ = ∑ₖ A(n, k) C(x + k, n)` as a polynomial identity over `ℚ` is
ClassicalArithmeticCompletion 2.39(d), stated at natural arguments, together with its symmetry
2.39(b) and `Polynomial.eq_of_infinite_eval_eq`; it is a prose corollary.

**Suggested proof:** by ClassicalArithmeticCompletion 2.39(b), (d), `xⁿ = ∑ₖ A(n, k) C(x + k, n)`
at every natural `x`, hence over `ℚ[X]`. Vandermonde (`Nat.add_choose_eq`) gives
`C(x + k, n) = ∑ⱼ C(k, n - j) C(x, j)` and `C(x, j) = x^(j↓)/j!`; comparing with the expansion
1.3 by the uniqueness of coordinates (1.4) gives `j! S(n, j) = ∑ₖ A(n, k) C(k, n - j)`.

**Checks.**
- `A(3, ·) = (1, 4, 1)`, `A(4, ·) = (1, 11, 11, 1)` (brute force over permutations).
- `n = 3`, `m = 2`: `2! S(3, 2) = 6 = A(3, 0)·0 + A(3, 1)·1 + A(3, 2)·2`.
- Series of `mᵈ`, `d = 2`: `(1 - X)³ ∑ m² Xᵐ = X + X²`; at `d = 0` the left side is `1` and the
  right side the empty sum `0`, so `d ≥ 1` is needed.
- Negative control: `n = 1`, `m = 2` (dropping `m ≤ n`): the left side is `0`, the right side
  with `n - m` truncated to `0` is `1`.

### Dependencies

Layer 4 uses Layer 1 (4.4 through 1.2, 4.5 through 1.3 and 1.4), Mathlib, Tau Ceti and
ClassicalArithmeticCompletion 2.18 and 2.39. The prose corollaries of 4.1 use 6.4 (Layer 6 does
not use Layer 4, so there is no cycle).

## Layer 5: Bell numbers

### 5.1 Bell numbers as row sums

*Needs:* 1.4, 2.1; Mathlib `Nat.bell_succ`; for the prose corollary,
ExponentialFormulaAndLabelledStructures 2.1.

- **Row sums** (`bell_eq_sum_stirlingSecond`). `ϖₙ = ∑ₖ S(n, k)` [Co, §5.4, [4a],
  p. 210].

That `ϖₙ` counts the set partitions of an `n`-element set follows from this headline and
ExponentialFormulaAndLabelledStructures 2.1, and `∑ⱼ s(n, j) ϖⱼ = 1` is inversion (1.4) with
`aₖ = 1`; these two are prose corollaries. The exponential generating function `exp (eˣ - 1)` of the
Bell numbers is that roadmap's 2.2 and is not a target here.

**Suggested proof:** induction on `n`: `ϖ(n + 1) = ∑ᵢ C(n, i) ϖᵢ = ∑ᵢ C(n, i) ∑ₘ S(i, m)`, which
is `∑ₘ S(n + 1, m + 1)` by 2.1.

**Checks.**
- `ϖ₀, …, ϖ₁₀ = 1, 1, 2, 5, 15, 52, 203, 877, 4140, 21147, 115975`.
- `ϖ₄ = 0 + 1 + 7 + 6 + 1 = 15`.
- `∑ⱼ s(3, j) ϖⱼ = 2·1 - 3·2 + 1·5 = 1`.

### 5.2 Dobiński's formula

*Needs:* 5.1; Mathlib `Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`, `hasSum_nat_add_iff'`,
`hasSum_sum`, `NormedSpace.expSeries_div_hasSum_exp`, `Real.exp_eq_exp_ℝ`.

- **Dobiński** (`hasSum_pow_mul_pow_div_factorial`). For every real `r`,
  `∑ⱼ jⁿ rʲ/j! = eʳ ∑ₖ S(n, k) rᵏ`, and `∑ⱼ jⁿ/j! = e ϖₙ`, with `0⁰ = 1` [MS, Theorem 3.29(4), p.
  63; MS, Theorem 3.20, (3.19), p. 60, and Co, Theorem 5.4A, [4d], p. 210, both there for `n ≥ 1`].

The `tsum` form `ϖₙ = e⁻¹ ∑ⱼ jⁿ/j!` is a prose corollary.

**Suggested proof:** expand `jⁿ = ∑ₖ S(n, k) j^(k↓)` by
`Nat.pow_eq_sum_stirlingSecond_mul_descFactorial`. For each `k`, the terms with `j < k` vanish, and
after the shift `j = i + k` (`hasSum_nat_add_iff'`) the series is `rᵏ ∑ᵢ rⁱ/i! = rᵏ eʳ`
(`NormedSpace.expSeries_div_hasSum_exp` with `Real.exp_eq_exp_ℝ`). Sum the finitely many series by
`hasSum_sum`; at `r = 1` apply 5.1.

**Checks.**
- `n = 0`: `∑ 1/j! = e = e ϖ₀`; `n = 2`: `∑ j²/j! = 2e` (to 30 digits, script).
- `n = 3`, `r = 2`: `e² (2 + 3·4 + 8) = 22 e² = 162.5592341764743…`.
- `n = 2`, `r = -1`: `∑ⱼ j² (-1)ʲ/j! = e⁻¹ (-1 + 1) = 0`.
- Negative control: with `0⁰ = 0`, `n = 0` gives `e - 1` instead of `e`.

### 5.3 Touchard's congruence

*Needs:* 1.2, 1.4, 5.1; Mathlib `Polynomial.lsum`, `descPochhammer_mul`, `monic_descPochhammer`,
`descPochhammer_natDegree`, `descPochhammer_eval_eq_descFactorial`,
`Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero`, `ZMod.pow_card`, `add_pow_char_pow`,
`ZMod.natCast_eq_natCast_iff`.

- **Touchard's congruence for prime powers** (`bell_add_prime_pow_modEq`). For every prime `p`
  and all `m, n`, `ϖ(n + pᵐ) ≡ m ϖₙ + ϖ(n + 1) (mod p)` [Co, Chapter V, Exercise 11, p. 225].

Touchard's congruence `ϖ(n + p) ≡ ϖₙ + ϖ(n + 1) (mod p)` is the case `m = 1`.

**Suggested proof:** let `φ : (ZMod p)[X] → ZMod p` be the linear map with `φ(Xⁿ) = ϖₙ`
(`Polynomial.lsum`). By 1.2 and `∑ⱼ s(k, j) ϖⱼ = 1` (5.1, 1.4), `φ(X^(k↓)) = 1` for every `k`.
Since `X^(k↓) · (X^(j↓)).comp (X - k) = X^((k+j)↓)` (`descPochhammer_mul`),
`φ(X^(k↓) · q.comp (X - k)) = φ(q)` for every `q`. In `ZMod p`, `X^(p↓) = X^p - X` (both are
monic, by `monic_descPochhammer` over the field `ZMod p`, of degree `p`, by
`descPochhammer_natDegree`, and vanish on all of `ZMod p`, by
`descPochhammer_eval_eq_descFactorial` and `ZMod.pow_card`; apply
`Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero` to the difference) and
`q.comp (X - p) = q`, so `φ(X^p q) = φ((X + 1) q)` for every `q`, hence
`φ(f(X^p) q) = φ(f(X + 1) q)` for every polynomial `f`. By induction on `m`, with
`(X + 1)^(p^m) = X^(p^m) + 1` (`add_pow_char_pow`), `φ(X^(p^m) q) = φ(X q) + m φ(q)`; take
`q = Xⁿ` and lift to `ℕ` by `ZMod.natCast_eq_natCast_iff`.

**Checks.**
- `p = 2`, `m = 1`, `n = 0`: `ϖ₂ = 2 ≡ ϖ₀ + ϖ₁ = 2 (mod 2)`.
- `p = 3`, `m = 2`, `n = 0`: `ϖ₉ = 21147 ≡ 0 ≡ 2ϖ₀ + ϖ₁ = 3 (mod 3)`.
- `m = 0`: `ϖ(n + 1) ≡ ϖ(n + 1)`.
- The congruence holds for `p ∈ {2, 3, 5, 7, 11}`, `m < 4`, `n < 40` (script).
- Negative control: the reading `ϖ(pm + n)` gives at `p = 3`, `m = 2`, `n = 0`
  `ϖ₆ = 203 ≡ 2`, not `0 (mod 3)`.
- Negative control: for the composite modulus `4`, `ϖ₄ = 15 ≡ 3`, while `ϖ₀ + ϖ₁ = 2`.

### Dependencies

Layer 5 uses Layers 1 and 2 and Mathlib; its prose corollaries use
ExponentialFormulaAndLabelledStructures 2.1 and 2.2.

## Layer 6: Lah numbers

The definitions are `Nat.lah` and `Finpartition.WithBlockOrders`.

### 6.1 Lah numbers

*Needs:* Mathlib binomial coefficients and factorials; SpecialFunctionsGamma 4.3 (the definition
of the complex Lah numbers).

- **Definition** (`Nat.lah`). `L(0, 0) = 1`, `L(0, k + 1) = L(n + 1, 0) = 0` and
  `L(n + 1, k + 1) = (n + k + 1) L(n, k + 1) + L(n, k)`.
- **Defining equations** (`Nat.lah_zero`, `Nat.lah_zero_succ`, `Nat.lah_succ_zero`,
  `Nat.lah_succ_succ`).
- **Recurrence** (`Nat.lah_succ_left`). For `k ≥ 1`, `L(n + 1, k) = (n + k) L(n, k) + L(n, k - 1)`
  [Ch, Theorem 8.19, (8.54), p. 309, at `s = -1`; Ai, Exercise 2.41, p. 76].
- **Values** (`Nat.lah_eq_zero_of_lt`, `Nat.lah_self`, `Nat.lah_one_right`,
  `Nat.lah_succ_self_left`). `L(n, k) = 0` for `n < k`, `L(n, n) = 1`, `L(n + 1, 1) = (n + 1)!`,
  `L(n + 1, n) = n(n + 1)`.
- **Closed form** (`Nat.lah_succ_succ_mul_factorial`).
  `L(n + 1, k + 1) (k + 1)! = C(n, k) (n + 1)!` [Ch, (8.44), p. 303; GKP, Exercise 6.31, p. 312].
- **Bridge** (`Complex.lah_eq_natCast`). The complex Lah numbers of SpecialFunctionsGamma 4.3 are
  the casts of `Nat.lah`.

The defining equations, the recurrence and the values are the API of the definition.
`Suggested.lean` proves them (no `sorry`); they are not targets. The closed form and the bridge are
the targets of this section. The division form `L(n, k) = C(n - 1, k - 1) n!/k!` for `1 ≤ k ≤ n` is
a prose corollary of the closed form.

`Nat.lah` is defined here alongside `Complex.lah` rather than consuming it, because the counting
statement of 6.2 and the integer sums of 6.3 need values in `ℕ` and `ℤ`, and because
SpecialFunctionsGamma 4.3 defines its numbers in `ℂ` by the division form and states neither the
recurrence nor the closed form as a target (it uses the recurrence only in a route); both are
here, and the bridge joins the two definitions.

**Suggested proof:** the recurrence is the defining equation at `k = j + 1`, and the values follow
by induction with it (as in `Suggested.lean`); the closed form by induction with the recurrence and
Pascal's rule; the bridge by cases on `k = 0`, `n < k` and the closed form.

**Checks.**
- `L(3, ·) = (0, 6, 6, 1)`, `L(4, ·) = (0, 24, 36, 12, 1)`.
- `L(n + 1, k + 1) (k + 1)! = C(n, k) (n + 1)!` for `n, k < 10`, and `Complex.lah n k` equals the
  cast for `n, k < 11` (script).
- Negative control: the division form read without its range at `n = 1`, `k = 0` gives
  `C(0, 0) 1!/0! = 1`, while `L(1, 0) = 0`; it needs `k ≥ 1`.
- Negative control: Comtet's signed numbers `(-1)ⁿ L(n, k)` are `(-6, -6, -1)` at `n = 3`; the
  sign is not part of `Nat.lah`.

### 6.2 Partitions into linearly ordered blocks

*Needs:* 6.1; Mathlib `Finpartition`, `Fintype.equivFin`.

- **Partitions with ordered blocks** (`Finpartition.WithBlockOrders`). A `Finpartition s`
  together with an enumeration `B ≃ Fin #B` of each block.
- **Count** (`card_withBlockOrders_eq_lah`). The partitions of an `n`-element finset into `k`
  linearly ordered blocks number `L(n, k)` [Ai, Exercise 2.46, p. 77].

**Suggested proof:** induction on `s` by inserting a new element `a`: either `a` forms a block of
its own (`L(n, k - 1)` ways) or it is inserted into one of the `n + k` positions of the existing
`k` ordered blocks, which gives `Nat.lah_succ_left`.

**Checks.**
- `n = 3`, `k = 2`: `6` (`12|3, 21|3, 13|2, 31|2, 23|1, 32|1`), and the totals for `n ≤ 6` are
  `1, 1, 3, 13, 73, 501, 4051` (brute force).
- `s = ∅`: one partition, with `0` blocks, and `L(0, 0) = 1`.
- Negative control: forgetting the orders gives `S(3, 2) = 3`, and also ordering the blocks gives
  `2! L(3, 2) = 12`.

### 6.3 Inverse relations

*Needs:* 1.2, 1.3, 1.4, 6.1; SpecialFunctionsGamma 4.3 (the two Lah expansions over `ℂ`); Mathlib
`Polynomial.eq_of_infinite_eval_eq`, `ascPochhammer_map`, `descPochhammer_map`, `mul_eq_one_comm`.

- **Inverse matrices** (`sum_neg_one_pow_mul_lah_mul_lah`). For all `n, m`,
  `∑_{k ≤ n} (-1)^(n-k) L(n, k) L(k, m) = δₙₘ` and `∑_{k ≤ n} L(n, k) (-1)^(k-m) L(k, m) = δₙₘ`
  [Co, Chapter III, Exercise 2(3), p. 156; Ch, Theorem 8.18, (8.53), p. 308, at `s = -1`; Ai,
  Exercise 2.41, p. 76].
- **Stirling product** (`lah_eq_sum_stirlingFirst_mul_stirlingSecond`).
  `L(n, k) = ∑ⱼ [n j] S(j, k)` [Ch, Remark 8.6, pp. 304–305; Co, Chapter III, Exercise 2(4),
  p. 156, in signed form].

The expansions `X^(n↑) = ∑ₖ L(n, k) X^(k↓)` and `X^(n↓) = ∑ₖ (-1)^(n-k) L(n, k) X^(k↑)` over every
commutative ring are SpecialFunctionsGamma 4.3, stated over `ℂ`, transported by
`Complex.lah_eq_natCast`, `Polynomial.eq_of_infinite_eval_eq` over `ℤ` and the maps
`ascPochhammer_map`, `descPochhammer_map`; that `((-1)ⁿ L(n, k))` is an involution is the first
relation with the sign split as `(-1)ⁿ (-1)ᵏ`. Both are prose corollaries.

**Suggested proof:** expand `X^(n↓)` in rising factorials and each `X^(k↑)` in falling factorials
by the expansions above (over `ℤ`); this gives
`X^(n↓) = ∑ₘ (∑ₖ (-1)^(n-k) L(n, k) L(k, m)) X^(m↓)`, and the uniqueness of falling-factorial
coordinates (`eq_sum_coeff_mul_stirlingSecond`, 1.4) gives the first relation. The second
follows from it for the truncated square matrices over `Fin (N + 1)`, which are lower
triangular, by `mul_eq_one_comm`. For the Stirling product expand `X^(n↑)` by 1.2 and each
`Xʲ` by 1.3, and compare with the first Lah expansion by the uniqueness of
coordinates in 1.4.

**Checks.**
- `n = 2`, `m = 1`: the terms of the first sum are `0, -2, 2`.
- `n = 5`, `k = 2`: `∑ⱼ [5 j] S(j, 2) = 240 = L(5, 2)`.
- Both relations hold for `n, m < 10` (script).
- Negative control: the unsigned sum `∑ₖ L(2, k) L(k, 1)` is `4`, not `0`.
- Negative control: the reversed product `∑ⱼ S(5, j) [j 2]` is `250`, not `240`.

### 6.4 Exponential generating function

*Needs:* 6.1; Mathlib `PowerSeries.mk_one_pow_eq_mk_choose_add`.

- **Columns** (`egf_lah`). Over a commutative `ℚ`-algebra, `k! ∑ₙ L(n, k) Xⁿ/n! = (X/(1 - X))ᵏ`,
  with `1/(1 - X)` written `PowerSeries.mk 1` [Ch, Theorem 8.14, (8.47), p. 305, at `s = -1`].

**Suggested proof:** for `k ≥ 1`, `(X · PowerSeries.mk 1)ᵏ = Xᵏ ∑ₙ C(k - 1 + n, k - 1) Xⁿ` by
`PowerSeries.mk_one_pow_eq_mk_choose_add`, and the coefficient `C(n - 1, k - 1)` of `Xⁿ` is
`k! L(n, k)/n!` by `Nat.lah_succ_succ_mul_factorial`; `k = 0` is `L(n, 0) = δₙ₀`.

**Checks.**
- `k = 1`: `∑ₙ n! Xⁿ/n! = X/(1 - X)` (from `n = 1`).
- `k = 2`, `n = 3`: `2 · 6/3! = 2 = [X³] X²(1 + 2X + ⋯)`.
- The identity holds for `k ≤ 4` up to `X⁸` (script).
- Negative control: without the factor `k!`, at `k = 2`, `n = 2` the left side has coefficient
  `L(2, 2)/2! = 1/2`, while `[X²] (X/(1 - X))² = 1`.

### Dependencies

Layer 6 uses Layer 1 (1.2, 1.3, 1.4), Mathlib and SpecialFunctionsGamma 4.3.

## Downstream consumers

- WordAndPermutationStatistics 1.3, 2.1 and 2.3: the words of given content and their count (3.3).
- BellPolynomialsAndRiordanArrays 4.2: the profile refinement (3.6), from which it evaluates the
  number of maps with prescribed fibre sizes.
- BellPolynomialsAndRiordanArrays 5.4 and 6.4 (the special values of the partial Bell polynomials,
  and the Stirling and Lah arrays as exponential Riordan arrays): the signed Stirling numbers (1.1),
  orthogonality (1.4), the column generating functions of the first kind (4.2), the Lah numbers
  (6.1) and their column generating function (6.4).
- EulerAndNorlundPolynomials 5.3, 7.1 and 7.3: the signed Stirling numbers (1.1), the coefficients
  of the factorial powers (1.2), powers in falling factorials (1.3) and `[n + 1, 2] = n! Hₙ` (2.2),
  each in a route.
- FiniteOperatorCalculus 6.5 names the expansions of 1.2, 1.3 and 6.3 and the inverse relations of
  1.4 and 6.3 as instances of its connection constants; no route there rests on them.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every target above. `Suggested.lean` states the
headlines that carry a Lean name, each with every conclusion the README attaches to it; every
statement of the Summary is among them. It proves the API of the two recursive definitions (the
seven statements of 1.1, and the defining equations, the recurrence and the values of 6.1), which
are not targets. It is not an exhaustive acceptance test, and the other headlines are targets of the
same standing, stated in prose.

Owned here:
- the signed Stirling numbers of the first kind with their API, the coefficients of both factorial
  powers, powers in falling and rising factorials, orthogonality, falling-factorial coordinates and
  Stirling inversion (Layer 1);
- the binomial recurrences, the values at `k = 2` and the power-sum formula (Layer 2);
- the count of permutations by number of cycles with its two counting forms, the count of
  surjections and the explicit formula, the words of given content, the maps with prescribed
  occupancy vector and the unit-step paths with their multinomial counts, the compositions with a
  given number of parts, the orbits of maps under relabelling with the twelvefold way, and the
  decomposition of a map into its fibre partition and an injection of the blocks, by profile and by
  number of values (Layer 3);
- the column-to-bivariate step, the exponential generating functions of the first kind (signed and
  unsigned), the bivariate generating functions of the first kind and of the Lah numbers, the
  ordinary generating function of the second kind, the symmetric-function forms, the relation
  `m! S(n, m) = ∑ₖ A(n, k) C(k, n - m)` and the series of `mᵈ` as a corollary of Worpitzky's
  identity (Layer 4);
- `ϖₙ = ∑ₖ S(n, k)`, Dobiński's formula and Touchard's congruence for prime powers (Layer 5);
- the Lah numbers in `ℕ`, their recurrence, closed form and bridge to the complex Lah numbers,
  partitions into linearly ordered blocks and their count, the inverse relations and the Stirling
  product, and the Lah expansions over every commutative ring and the Lah involution (prose)
  (Layer 6).

Consumed, not restated:
- BelyiMaps 0.5, realised in Tau Ceti (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`): the number
  of cycles of a permutation with fixed points counted, its comparison with Mathlib's partition, its
  value at the identity, its invariance under conjugation and relabelling, the bound by the number
  of points and the sign formula. This roadmap defines no cycle count and restates none of these; it
  owns the count of the permutations with `k` cycles, which BelyiMaps does not state.
- ExponentialFormulaAndLabelledStructures: its exponential generating function and the exponential
  formula (1.1; the definition copied verbatim), the count of set partitions of an `n`-element set
  into `k` blocks as `S(n, k)` (2.1), the exponential generating functions `(eˣ - 1)ᵏ/k!` of the
  columns of `S` and `exp (eˣ - 1)` of the Bell numbers (2.2), and the bivariate generating function
  `exp (y (eˣ - 1))` of the second kind (1.1 with 2.1). This roadmap does not restate them; it uses
  2.1 in the twelvefold way (3.5) and in prose corollaries (3.2, 5.1). Its 2.3, the exponential
  generating function of permutations whose cycle lengths satisfy a predicate, is the nearest result
  to 3.1 and 4.2; the count of permutations by number of cycles and the first-kind generating
  functions are here.
- ClassicalArithmeticCompletion 2.18 and 2.39: the descent count and the Eulerian numbers, their
  symmetry and Worpitzky's identity at natural arguments. The polynomial form of Worpitzky's
  identity is a prose corollary in 4.5. The relation between Eulerian and Stirling numbers stays in
  4.5; that the descents of a permutation read as a word are counted by these Eulerian numbers is
  WordAndPermutationStatistics 1.1.
- Mathlib: the numbers of all maps and of injections (`Fintype.card_fun`,
  `Fintype.card_embedding_eq`), the number of occupancy vectors of given sum
  (`Finset.card_finsuppAntidiag_nat_eq_multichoose`) and the number of submultisets
  (`Multiset.card_Iic`).
- SpecialFunctionsGamma 4.3: the complex Lah numbers `Complex.lah` (copied verbatim) and the Lah
  expansions over `ℂ`. This roadmap owns the natural-number Lah numbers, the bridge, the inverse
  relations, the Stirling product, the counting interpretation and the generating function, and,
  as prose corollaries in 6.3, the Lah expansions over every commutative ring and the Lah
  involution.

Owned by the consumers:
- BellPolynomialsAndRiordanArrays 4.2: the number of set partitions with prescribed block sizes, and
  with it the closed form of the number of maps with a given profile.
- WordAndPermutationStatistics: descents, inversions and the major index of the words of 3.3, and
  the `q`-analogue of their count.
- PartitionProductsAndShapes: recurrences and generating functions of the numbers `p_k(n)` of 3.5;
  here they are only the numbers of elements of sets of partitions.

Nearby, not here: random allocations, the largest load and the number of empty boxes
([BallsIntoBinsAndTwoChoices](../BallsIntoBinsAndTwoChoices/README.md), whose 2.1 uses the
multinomial count of allocations in a route, and
[PoissonApproximation](../PoissonApproximation/README.md)).
[SpecialFunctionsGeneralizedHypergeometric](../SpecialFunctionsGeneralizedHypergeometric/README.md)
3.4 expands the powers of the Euler operator `z d/dz` with the coefficients `S(k, j)` inside the
statement of its differential equation, and SpecialFunctionsGamma 4.3 uses the recurrence of the Lah
numbers in the route of its expansions; neither states a Stirling or Lah identity that is a target
here. Likewise PadicDifferentialEquationsAndRigidCohomology RD.1.11 uses the Lah closed form in the
Checks of the Dwork exponential module, and ClassicalArithmeticCompletion 2.2 uses
`nʲ = ∑ₖ k! S(j, k) C(n, k)` in a route; neither states a target here. Tau Ceti's Mahler-basis
expansion of the monomials (`TauCeti/NumberTheory/Padics/MahlerBasis/Polynomial.lean`), cited by
[PadicFunctionalAnalysis](../PadicFunctionalAnalysis/README.md), states `xᵏ = ∑ₙ n! S(k, n) C(x, n)`
as continuous maps `ℤ_p → ℤ_p`: the evaluated form of 1.3 in another setting, which does not give
the polynomial identity over every ring. Tau Ceti's factorial moments of the Poisson law
(`TauCeti/Probability/Distributions/Poisson/Basic.lean`) give, for a rate `r ≥ 0` only, the series
`∑ⱼ j^(k↓) rʲ/j! = rᵏ eʳ` that the route of 5.2 sums for every real `r`; 5.2 does not use them.

Boundary in one sentence: a statement whose subject is the signed Stirling numbers, the Lah numbers
in `ℕ`, the number of permutations with a given number of cycles, maps between finite sets counted
by their fibres or up to relabelling, words of given content, partitions into ordered blocks, an
identity between the Stirling, Lah, Bell and Eulerian arrays, or Dobiński's formula is here; the
number of cycles of a permutation with its sign formula, set partitions counted by `S(n, k)`, the
exponential formula, the second-kind and Bell generating functions, Worpitzky's identity at natural
arguments and the complex Lah numbers are with the suppliers above.

## Exact supplier contracts

### From Mathlib

- Stirling, Bell and factorial powers: `Nat.stirlingFirst`, `Nat.stirlingSecond` with
  `Nat.stirlingFirst_succ_succ`, `Nat.stirlingSecond_succ_succ`, `Nat.stirlingFirst_one_right`,
  `Nat.stirlingSecond_one_right`, `Nat.stirlingFirst_eq_zero_of_lt`, `Nat.stirlingFirst_self`,
  `Nat.pow_eq_sum_stirlingSecond_mul_descFactorial` (at natural numbers); `Nat.bell` with
  `Nat.bell_succ`; `ascPochhammer` (semiring) and `descPochhammer` (ring) with
  `ascPochhammer_succ_right`, `descPochhammer_succ_right`, `ascPochhammer_succ_left`,
  `descPochhammer_succ_left`, `ascPochhammer_eval_neg_eq_descPochhammer`, `descPochhammer_mul`,
  `descPochhammer_eval_eq_descFactorial`, `monic_descPochhammer`, `descPochhammer_natDegree`,
  `ascPochhammer_map`, `descPochhammer_map`; used in Layers 1–6.
- Polynomials and sums: `Polynomial.eq_of_infinite_eval_eq`, `Polynomial.lsum`,
  `Polynomial.as_sum_range'`, `Polynomial.eval_eq_sum_range`, `Polynomial.eval_finsetSum`,
  `Polynomial.eq_zero_of_natDegree_lt_card_of_eval_eq_zero`, `add_pow`, `Nat.add_choose_eq`,
  `Nat.descFactorial_eq_factorial_mul_choose`, `harmonic` with `harmonic_succ`,
  `mul_eq_one_comm` (square matrices are Dedekind-finite); used in 1.2–1.4, 2.1–2.2, 3.2, 4.5,
  5.3, 6.3.
- Forward differences and sums: `fwdDiff_iter_eq_sum_shift`, `fwdDiff_iter_choose_zero`,
  `Finset.sum_comm`; used in 3.2.
- Permutations and partitions: `Equiv.Perm.decomposeOption` with
  `Equiv.Perm.decomposeOption_symm_apply`, `Fintype.equivFin`, `Finpartition`;
  `Equiv.Perm.SameCycle`, `Equiv.Perm.partition` and `Equiv.Perm.cycleType`, named in Conventions
  and in the Checks of 3.1; used in 3.1, 3.2, 6.2.
- Words, compositions and orbits: `Multiset.countPerms` with `Multiset.countPerms_filter_ne`,
  `Nat.multinomial` with `Nat.multinomial_spec` and `Nat.multinomial_insert`; `Composition` with
  `Composition.card_boundaries_eq_succ_length`, `compositionEquiv` and `compositionAsSetEquiv`;
  `Finset.card_powersetCard`, `Finset.card_finsuppAntidiag_nat_eq_multichoose`,
  `Multiset.card_Iic`; `DomMulAct` (permutations of the source acting on maps),
  `MulAction.orbitRel`, `MulAction.prodOfSMulCommClass` (the product of two commuting actions);
  `Finpartition.ofSetoid` with `Finpartition.mem_part_ofSetoid_iff_rel`, `Setoid.ker`,
  `Nat.Partition`, `Sym` with `Sym.card_sym_eq_multichoose`, `Fintype.card_fun`,
  `Fintype.card_embedding_eq`, and `Nat.stirlingSecond_succ_self_left`
  (`S(n + 1, n) = C(n + 1, 2)`); used in 3.3–3.6.
- Symmetric polynomials: `MvPolynomial.esymm`, `MvPolynomial.hsymm`,
  `MvPolynomial.aeval_esymm_eq_multiset_esymm`, `Multiset.prod_X_add_C_coeff`; used in 4.4.
- Formal power series: `PowerSeries.exp`, `PowerSeries.coeff_exp`, `PowerSeries.log`
  (`log (1 + X)`) with `PowerSeries.derivative_log`, `PowerSeries.logOf`, `PowerSeries.subst`,
  `PowerSeries.coeff_subst'`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
  `PowerSeries.derivative_pow`, `PowerSeries.derivative.ext` with `HasUniqueDiv.of_module_rat`,
  `PowerSeries.mk_one_pow_eq_mk_choose_add`, `PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one`;
  used in Layer 4 and 6.4.
- Analysis and arithmetic: `NormedSpace.expSeries_div_hasSum_exp`, `Real.exp_eq_exp_ℝ`,
  `hasSum_nat_add_iff'`, `hasSum_sum`, `ZMod.pow_card`, `add_pow_char_pow`,
  `ZMod.natCast_eq_natCast_iff`; used in 5.2, 5.3.

### From Tau Ceti

- The number of cycles of a permutation, in `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`, which
  realises BelyiMaps 0.5: `TauCeti.orbitCount` with `Equiv.Perm.orbitCount_eq_card_parts_partition`,
  `TauCeti.orbitCount_one`, `TauCeti.orbitCount_conj`, `Equiv.orbitCount_permCongr`,
  `Equiv.Perm.orbitCount_le_card`, `Equiv.Perm.orbitCount_pos`, `TauCeti.orbitCount_mul_comm`,
  `TauCeti.orbitCount_add_one_eq_of_semiconj` (adjoining a fixed point adds a cycle),
  `TauCeti.orbitCount_mul_swap_add_one` (splicing a fixed point into another cycle removes a cycle)
  and the sign formula `Equiv.Perm.sign_eq_neg_one_pow_card_sub_orbitCount`; used in 3.1.
- `TauCeti.sum_Ico_descPochhammer_eval`: the sum of `x^(m↓)` over an integer interval; used in 2.3.
- `TauCeti.mk_aeval_hsymm_eq_prod_mk_pow`: the generating function of the complete homogeneous
  symmetric polynomials as a product of geometric series; used in 4.4.
- The formal logarithm: `PowerSeries.logOf_eq_mk_iff` (the characterisation of `logOf f` by its
  coefficients) and `PowerSeries.derivative_mk_inv_smul`; used in 4.2.

### From BelyiMaps

[BelyiMaps](../BelyiMaps/README.md) 0.5 (Cycle data): the cycle count of a permutation with fixed
points counted, its comparison with Mathlib's `Equiv.Perm.partition`, its invariance under
conjugation and under transport, and the sign identity `sign σ = (-1)^(n-c)` for a permutation of
`n` points with `c` cycles. Tau Ceti realises it by `TauCeti.orbitCount` and the lemmas listed
above; used in 3.1.

### From ExponentialFormulaAndLabelledStructures

[ExponentialFormulaAndLabelledStructures](../ExponentialFormulaAndLabelledStructures/README.md):
- 1.1: the exponential generating function `∑ₙ aₙ Xⁿ/n!` over a commutative `ℚ`-algebra `R`, of
  which `Suggested.lean` carries a verbatim copy, used in 4.1, 4.2, 6.4; and the exponential
  formula over `R`: for weights `c` with `c₀ = 0`, the sum over the set partitions of `Fin n` of
  the products of `c` over the blocks has exponential generating function `exp` of that of `c`,
  and its part over the partitions with `k` blocks is `n!/k!` times the coefficient of `Xⁿ` in
  the `k`-th power of that of `c`; with 2.1, used for the second-kind bivariate form in 4.1.
- 2.1: for a finset of size `n`, the finite partitions with `k` parts number `S(n, k)`; used in
  3.5 and in the prose corollaries of 3.2 and 5.1.
- 2.2: `k! ∑ₙ S(n, k) Xⁿ/n! = (eˣ - 1)ᵏ` and `∑ₙ ϖₙ Xⁿ/n! = exp (eˣ - 1)` over `ℚ`; over a
  commutative `ℚ`-algebra the column form follows from 1.1 with the weights `(0, 1, 1, …)` and
  2.1. Cited in 4.1 (Checks) and 5.1; not used in a route.

### From ClassicalArithmeticCompletion

[ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md):
- 2.18: the descent count of a permutation of `Fin n` and the Eulerian numbers `A(n, q)`, of which
  `Suggested.lean` carries a local copy written from the prose definition; used in 4.5.
- 2.39(b), (d): the symmetry `A(n, q) = A(n, n - 1 - q)` for `q < n`, and Worpitzky's identity
  `(q + 1)ⁿ = ∑_{j ≤ q} A(n, j) C(n + q - j, n)` at natural `q`; used in 4.5.

### From SpecialFunctionsGamma

[SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md) 4.3: the complex Lah numbers
`Complex.lah n k`, equal to `C(n - 1, k - 1) n!/k!` for `1 ≤ k ≤ n`, `1` at `(0, 0)` and `0`
otherwise, copied verbatim in `Suggested.lean`, and the expansions of the rising factorial in
falling factorials and conversely over `ℂ` with these coefficients; used in 6.1 and 6.3.

## Beyond this roadmap

- **Duality of the Stirling numbers.** The extension of `[n k]` and `S(n, k)` to negative
  arguments, under which the two kinds are exchanged (Graham–Knuth–Patashnik, *Concrete
  Mathematics*, Chapter 6).
- **Generalized factorial coefficients.** The numbers `C(n, k; s)` of factorial powers with
  increment `s`, of which `S`, `s` and `L` are limits or special cases [Ch, Definition 8.2, (8.39),
  p. 302].
- **Further Bell congruences.** Congruences modulo `p²`, and the period of `ϖₙ` modulo `p`.
- **Asymptotics.** Asymptotic formulas for `ϖₙ`, `S(n, k)` and `[n k]` from the saddle point
  method.

## Prior formalization

- [lean-COMB](https://github.com/bjbraams/lean-COMB) (Apache-2.0), by the author of this roadmap, at
  commit 8341dcc, proves without `sorry` most of the identities of Layers 1 and 3–6 and the
  second-kind binomial recurrence of Layer 2, as a source and not as the specification. The modules
  are COMB/Stirling/Basic.lean (signedStirlingFirst, defined there with the exponent n + k, which
  has the parity of n - k; coeff_ascPochhammer, coeff_descPochhammer,
  X_pow_eq_sum_stirlingSecond_mul_descPochhammer, X_pow_eq_sum_stirlingSecond_mul_ascPochhammer,
  both orthogonality relations, their matrix forms, eq_sum_coeff_mul_stirlingSecond and the
  explicit formula factorial_mul_stirlingSecond_eq_sum), COMB/Stirling/Counting.lean
  (card_perm_eq_stirlingFirst, a Finset filter count by the number of parts of Equiv.Perm.partition;
  card_finpartition_eq_stirlingSecond; card_surjective_eq for maps Fin n → Fin k;
  card_finpartition_eq_bell), COMB/Stirling/GeneratingFunction.lean (the ordinary generating
  function of the second kind, the exponential generating functions of both kinds and the bivariate
  forms, the first kind written with rescale (-1), and stirlingSecond_succ_succ_eq_sum_choose),
  COMB/Stirling/Eulerian.lean (eulerian, defined by its recurrence, with card_descents_eq_eulerian,
  Worpitzky's identity pow_eq_sum_eulerian_mul_choose in a binomial ring,
  factorial_mul_stirlingSecond_eq_sum_eulerian and one_sub_X_pow_mul_mk_pow), COMB/Bell/Basic.lean
  (bell_eq_sum_stirlingSecond, mk_bell, Dobiński's formula at r = 1 as bell_eq_exp_neg_one_mul_tsum,
  and Touchard's congruence for p only, bell_add_prime_modEq), COMB/Lah/Basic.lean (lahNumber by
  recurrence, lahNumber_eq, both Lah expansions, the inverse relations and
  lahNumber_eq_sum_stirlingFirst_mul_stirlingSecond) and COMB/Lah/Counting.lean
  (PowerSeries.mk_lahNumber_eq and card_orderedFinpartition_eq_lahNumber, a Fintype.card of a Σ-type
  of partitions with k parts and block enumerations). It has no number of cycles as a definition, no
  sign formula, no symmetric-function forms, no congruence for prime powers, no Dobiński formula at
  real r and no bridge to the complex Lah numbers.
- AxiomMath, *EnumerativeCombinatorics*
  (https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0), under
  EnumerativeCombinatorics/: Counting/Multiset.lean and LatticePath/UnitStep.lean for 3.3
  (ncard_latticePaths), Counting/Composition.lean for 3.4, Counting/TwelvefoldWay.lean for 3.5
  (card_quot_ballsEquiv) and Counting/SetPartition.lean for 3.5 and 3.6. Its equivalences of maps
  are relations, not orbits of group actions. This map is a reading aid; the definitions there are
  not prescriptive.
- atlas-lean, at commit f99a5a5dc, proves that the finite partitions of a finset are counted by the
  Bell numbers (Finpartition.card_eq_bell), as cited by ExponentialFormulaAndLabelledStructures.

## References

- [Ai] M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007:
  Exercises 2.41, 2.46, pp. 76–77; p. 34 and Exercise 3.64, p. 132 <!-- UNVERIFIED: the last
  two -->.
- [Ch] Ch. A. Charalambides, *Enumerative Combinatorics*, Chapman & Hall/CRC, 2002: Theorems 8.1,
  8.3, Corollary 8.1, pp. 280–283; Theorem 8.7, (8.26), p. 293; Theorem 8.11, p. 298;
  Definition 8.2, (8.39), p. 302; (8.44), Remark 8.6, Theorems 8.14, 8.18, 8.19, pp. 302–309;
  pp. 340–343 (occupancy) <!-- UNVERIFIED -->.
- [Co] L. Comtet, *Advanced Combinatorics*, revised and enlarged ed., Reidel, 1974: Theorem 3.3B,
  [3j], p. 135; Chapter III, Exercise 2, p. 156; Theorems 5.2C–D, [2d]–[2e], pp. 207–208;
  §5.4, [4a], and Theorem 5.4A, [4d], p. 210; Chapter V, Exercise 11, p. 225.
- [GKP] R. L. Graham, D. E. Knuth, O. Patashnik, *Concrete Mathematics*, 2nd ed., Addison-Wesley,
  1994: (6.8), p. 261; (6.10), p. 262; (6.11)–(6.13), p. 263; Tables 264–265, (6.15), (6.16),
  (6.19), pp. 264–265; (6.31), p. 266; (6.39), p. 269; Exercise 6.31, p. 312; Table 352, (7.47),
  (7.50), (7.54), (7.55), p. 352. Page and table numbers are those of the first printing of the
  second edition (1994, ISBN 0-201-55802-5), whose tables carry the number of their page.
- [MS] T. Mansour, M. Schork, *Commutation Relations, Normal Ordering, and Stirling Numbers*,
  CRC Press, 2016: Theorem 3.20, (3.19), p. 60; Theorem 3.29, p. 63.
- [St] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, 2nd ed., Cambridge University Press,
  2012: Lemma 1.3.6, Proposition 1.3.7, (1.28), (1.29), pp. 26–27; Proposition 1.4.4, (1.37), p. 33;
  (1.94a), (1.94c), (1.94d), p. 74; §1.9, p. 75; Proposition 1.9.1, p. 76. Page numbers are those of
  the printed book.
- [StA] The author's version of [St], dated 15 July 2011 (https://math.mit.edu/~rstan/ec/), with the
  same theorem and equation numbers and its own page numbers, used in 3.3–3.6: §1.2, p. 25; (1.22),
  (1.23), p. 27; Proposition 1.2.1, p. 28; §1.9, (1.96), pp. 79–88.
