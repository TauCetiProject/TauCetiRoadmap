# Roadmap: primes and powers of two

**Summary.** This roadmap studies the integers that are sums of one or two primes and a given number
of powers of a fixed base, above all of powers of two. For a set of integers, positive lower density
means that it has at least `c N` elements up to every large `N`, for some `c > 0`.

The headline theorems are these.

- *Romanov's theorem.* For every integer `a ≥ 2`, the integers `p + a^k` with `p` prime and `k ≥ 1`
  have positive lower density.
- *Erdős's theorem.* No member of the arithmetic progression `7629217 + 11184810 t`, `t ≥ 0`, is the
  sum of a prime and a power of two, and all its members are odd. Hence the odd integers that are not
  of this form have positive lower density.
- *Gallagher's theorem.* Let `L` be the integer part of the logarithm of `N` to the base `2`. For
  every `k ≥ 1` the number of representations of an odd `n ≤ N` as a prime plus `k` powers of two is
  close to `2 L^k / log N` in mean square, with a relative error `O((log 2k)² / k)` for large `N`. In
  particular the proportion of odd integers that are not a prime plus `k` powers of two tends to `0`
  as `k` tends to infinity.
- *Linnik's theorem.* There is a `K` such that for every `k ≥ K` every large even integer is the sum
  of two primes and exactly `k` powers of two. For `k ≥ 2` and large even `N` the number of such
  representations is `(2 N L^k / (log N)²) (1 + O((log k)² / k))`, with an absolute implied constant.

The theorems are unconditional; the constants and thresholds are existential, and no value of `K`
is asserted.

Tau Ceti's library supplies Selberg's upper bound for the number of primes `p ≤ x` with `p + h` prime,
uniform in `h`, which is the only sieve input; it also supplies the exponential sum over primes and the
arcs. CircleMethodThreePrimes supplies the bound for that sum on the minor arcs.
AnalyticNumberTheoryPartI and RieszSumsOverPrimesAndExceptionalZeros supply the log-free zero-density
estimate and the explicit formula, which are what makes arcs up to a fixed power of `N` possible.

Layer 0 bounds, on average over `q`, the reciprocal of the multiplicative order of `a` modulo `q`.
Layer 1 proves Romanov's theorem. Layer 2 treats covering congruences and Erdős's progression. Layer 3
studies the exponential sum over the powers of two and the differences of sums of powers of two.
Layer 4 evaluates the major arcs for the squared absolute value of the prime sum. Layer 5 proves the
theorems of Gallagher and Linnik.

## Conventions

- **Powers.** Exponents start at `1`, so the powers of two are `2, 4, 8, …`. The statements of
  Layer 2 that exclude representations also exclude the exponent `0`, which makes them stronger.
- **Order.** `e_a(d)`, or `e(d)` when `a = 2`, is the least `k ≥ 1` with `a^k ≡ 1` modulo `d`, for
  `d ≥ 1` prime to `a`. It is Mathlib's `orderOf (a : ZMod d)`. In particular `e(1) = 1`. For `d` not
  prime to `a`, `orderOf` is `0`, and every statement assumes coprimality.
- **Logarithms.** `log` is `Real.log`. `L = Nat.log 2 N` is the largest integer with `2^L ≤ N`.
- **Counting.** Representations are ordered: `6 = 2 + 2 + 2` is one representation as two primes and
  one power of two, and the exponents `(1, 2)` and `(2, 1)` count separately.
- **Weights.** `Λ` is Mathlib's `ArithmeticFunction.vonMangoldt`. Layers 4 and 5 work with
  `S(α) = ∑_{1 ≤ n ≤ N} Λ(n) e(nα)`, Tau Ceti's `TauCeti.primeExpSum`, and not with the sum of `e(pα)`
  over primes `p ≤ N` used in the source. With this weight the expected number of pairs with difference
  `n` is exactly `N − |n|`. The passage to the number of primes is made in §5.2.
- **Additive character and arcs.** `e(α) = exp(2πiα)` is Tau Ceti's `TauCeti.expTwoPiI`. For `P ≥ 1`
  the major arcs `𝔐` are `TauCeti.majorArcs N P`, the points of `[P/N, 1 + P/N]` at distance at most
  `P/N` from a fraction `b/q` with `1 ≤ b ≤ q ≤ P` and `gcd(b, q) = 1`. The minor arcs are
  `TauCeti.minorArcs N P`, the rest of that interval. The source takes arcs of half-width `P/(qN)`;
  the wider arcs change none of the bounds below.
- **Characters.** `φ` is `Nat.totient`, `μ` the Möbius function, `τ(n)` the number of divisors. A
  character modulo `q` is a `DirichletCharacter ℂ q`; the primitive character modulo `1` counts as a
  primitive character.
- **Constants.** An unspecified constant is an existential quantified before every variable in which
  the bound is uniform. In Layer 5 the constants are independent of `k`, and only the threshold `N₀`
  depends on `k`.

## Layer 0: the order of a base, and Romanov's series

### 0.1 The order of a base modulo `d`

Let `a ≥ 1` and `d ≥ 1`. Prove:

- `dvd_pow_sub_one_iff_orderOf_dvd`: `d ∣ a^k − 1` if and only if `e_a(d) ∣ k`;
- `lt_pow_orderOf`: if `a ≥ 2` and `gcd(a, d) = 1`, then `d < a^(e_a(d))`;
- `card_filter_pow_modEq_le`: if `gcd(a, d) = 1`, then for every `b` at most `K/e_a(d) + 1` of the
  exponents `1 ≤ k ≤ K` satisfy `a^k ≡ b` modulo `d`.

The first is a sanity check: it is Mathlib's `orderOf_dvd_iff_pow_eq_one`, rewritten for natural
numbers. The second holds because `d` divides the positive integer `a^(e_a(d)) − 1`. For the third, two
such exponents differ by a multiple of `e_a(d)`.

*Needs:* Mathlib `orderOf_dvd_iff_pow_eq_one`.

**Checks.**

- `e_2(7) = 3`, and `7 < 8`: the second statement is sharp. `e_a(1) = 1`, and `1 < a`.
- `a = 2`, `d = 4`: no positive power of `2` is `1` modulo `4`, `orderOf` is `0`, and `4 < 2^0`
  fails. Coprimality cannot be dropped.

### 0.2 Romanov's series

Fix `a ≥ 2`. Prove `sum_div_totient_sq_le`: there is `C`, depending on `a`, such that for every real
`x ≥ 2` the sum of `q/φ(q)²` over the squarefree `q` prime to `a` with `e_a(q) ≤ x` is at most
`C log x`. Such a `q` divides `D = ∏_{e ≤ x} (a^e − 1) ≤ a^(x²)`, so the sum is at most
`∏_{p ∣ D} (1 + p/(p − 1)²)`, which is at most a constant times `D/φ(D)`, and this is
`O(log log D)`.

Prove `summable_div_totient_sq_mul_orderOf_rpow`: for every real `s > 0` the sum of
`q/(φ(q)² e_a(q)^s)` over the squarefree `q` prime to `a` converges, by partial summation in the
value of `e_a(q)`. Since `φ(q) ≤ q`, the case `s = 1` contains the convergence of the sum of
`1/(q e_a(q))`, which is Romanov's. Source: Gallagher, Lemma 4, p. 133; Nathanson, Lemma 7.8,
p. 200, for the sum of `1/(q e_a(q))`.

*Needs:* §0.1; Tau Ceti `exists_div_totient_le_mul_log_log`.

**Checks.**

- `a = 2`, `x = 2`: the integers `q` are `1` and `3`, and the sum is `1 + 3/4`.
- Without the order in the denominator the sum of `1/q` over squarefree `q` diverges. The condition
  `s > 0` is needed.

### Dependencies

Mathlib and Tau Ceti's bound for `n/φ(n)`.

## Layer 1: Romanov's theorem

### 1.1 The second moment

Fix `a ≥ 2`. Prove `card_prime_add_pow_eq_le`: there is `C`, depending on `a`, such that for all
natural `X ≥ 2` and `K` the number of solutions of `p + a^k = q + a^l` in primes `p, q ≤ X` and
exponents `1 ≤ k, l ≤ K` is at most `C (X K/log X + X K²/(log X)²)`.

The solutions with `k = l` number `π(X) K`. For `k ≠ l` the difference `h = a^l − a^k` is not `0`,
and Selberg's bound gives at most `C X/(log X)² · ∏_{p ∣ h, p > 2} (p − 1)/(p − 2)` pairs of primes.
The product is at most a constant times `∑ 1/d` over the squarefree `d` that divide
`a^|k − l| − 1`; the primes dividing `a` contribute a bounded factor. The integers `j ≤ K` with
`d ∣ a^j − 1` number at most `K/e_a(d)`, so the sum over `k ≠ l` is at most `2K²` times the
convergent sum of `1/(d e_a(d))`.

Let `r_a(n) = primeAddPowCount a n` be the number of `k ≥ 1` with `n − a^k` prime. Deduce
`sum_primeAddPowCount_sq_le`: `∑_{n ≤ N} r_a(n)² ≤ C N` for every natural `N`, by the first statement
at `X = N` and `K = ⌊log N/log a⌋`. Source: Nathanson, Lemma 7.9, p. 201.

*Needs:* §§0.1, 0.2; Tau Ceti `exists_card_filter_prime_and_prime_sub_le_mul_div_log_sq`; Mathlib
`Chebyshev.eventually_primeCounting_le`.

**Checks.**

- `r_2(4) = 1`, from `2 + 2`; `r_2(5) = 1`, from `3 + 2`; `r_2(21) = 4`, from `19 + 2`, `17 + 4`,
  `13 + 8` and `5 + 16`; `r_2(127) = 0`.
- `K = 1`: the solutions are the pairs with `p = q`, and their number is `π(X)`.

### 1.2 The first moment

Prove `exists_mul_le_sum_primeAddPowCount`: there are `c > 0` and `N₀`, depending on `a`, with
`∑_{n ≤ N} r_a(n) ≥ c N` for `N ≥ N₀`. The pairs with `p ≤ N/2` and `a^k ≤ N/2` suffice, by
Chebyshev's lower bound. Source: Nathanson, Lemma 7.10, p. 204.

*Needs:* Mathlib `Chebyshev.pi_ge_of_four_le`.

**Checks.**

- `N = 3`, `a = 2`: the sum is `0`, so a threshold `N₀` is needed.

### 1.3 Romanov's theorem

Prove `romanov`: for every `a ≥ 2` there are `c > 0` and `N₀` such that for `N ≥ N₀` at least `c N`
integers `n ≤ N` are of the form `p + a^k` with `p` prime and `k ≥ 1`. By Cauchy-Schwarz the square of
the sum in 1.2 is at most the number of these integers times the sum in 1.1. Source: Nathanson,
Theorem 7.11, p. 204; the theorem is Romanov's.

*Needs:* §§1.1, 1.2; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

**Checks.**

- The first moment alone does not suffice: it would be compatible with `N/log N` integers having
  about `log N` representations each.
- For `a = 2` the constant is less than `1/2`, by 2.4.

### Dependencies

Layer 0, Mathlib and Tau Ceti's bound for prime pairs.

## Layer 2: covering congruences and Erdős's progression

### 2.1 Systems of covering congruences

Define `IsCoveringSystem s r m`, for a finite set `s` of indices and `r, m : ι → ℕ`: the moduli `m i`,
`i ∈ s`, are greater than `1` and pairwise distinct, and every integer `k` satisfies `k ≡ r i` modulo
`m i` for some `i ∈ s`. Prove:

- `isCoveringSystem_iff_forall_lt`: if every `m i` divides `M > 0`, it is enough to test the integers
  `0 ≤ k < M`;
- `IsCoveringSystem.one_le_sum_inv`: the sum of `1/m i` is at least `1`, by counting in
  `{0, …, M − 1}`;
- `isCoveringSystem_erdos`: the classes `0 mod 2`, `0 mod 3`, `1 mod 4`, `3 mod 8`, `7 mod 12` and
  `23 mod 24` form a covering system.

Source: Nathanson, §7.7, pp. 204-206, with Lemma 7.11, p. 205, and Exercise 6, p. 209.

*Needs:* Mathlib `Int.ModEq`, `Finset.lcm`.

**Checks.**

- For Erdős's system the reciprocals add up to `4/3`. Without the class `23 mod 24` the integer `23`
  is not covered.
- The classes `0 mod 2` and `1 mod 2` cover the integers and are not a covering system, because the
  moduli are equal. The empty system is not one, and neither is the class `0 mod 1`.

### 2.2 The obstruction

Let `r i mod m i`, `i ∈ s`, be a covering system. Prove `IsCoveringSystem.exists_dvd_sub_pow`: if
`a^(m i) ≡ 1` modulo `p i` for every `i ∈ s`, and `n` is an integer with `n ≡ a^(r i)` modulo `p i`
for every `i ∈ s`, then for every `k ≥ 0` some `p i` divides `n − a^k`.

Prove `IsCoveringSystem.exists_progression`: if the `p i` are distinct primes and `p i` divides
`2^(m i) − 1`, then there are an odd `b` and an even `M > 0` such that no `b + M t`, `t ≥ 0`, is
`q + 2^k` with `q` prime and `k ≥ 0`. Impose in addition `n ≡ 1` modulo a power `2^(l+1)` larger than
every `p i`, and take `b` larger than `2^l + max p i`. By the first statement some `p i` divides
`n − 2^k`. For `k ≤ l` the difference exceeds `p i` by size; for `k > l` it is `1` modulo `2^(l+1)`,
hence it is not `p i`, since `1 < p i < 2^(l+1)`. Source: Nathanson, Theorem 7.12, pp. 206-207, for
Erdős's system.

*Needs:* §2.1; Mathlib `Nat.chineseRemainderOfFinset`, `Nat.ModEq.pow`.

**Checks.**

- Divisibility alone does not exclude a prime: `n − 2^k` may equal `p i`. The extra congruence, or
  the finite check of 2.3, rules this out.
- `a = 2` and even `p i` are incompatible: `2^(m i) ≡ 1` modulo `2` fails for `m i ≥ 1`.

### 2.3 Erdős's progression

Prove `erdos_progression`: for every `t ≥ 0` the integer `n = 7629217 + 11184810 t` is odd, and
`n ≠ p + 2^k` for every prime `p` and every `k ≥ 0`. Here `11184810 = 2 · 3 · 5 · 7 · 13 · 17 · 241`.
In the order of the classes of 2.1 the primes are `3, 7, 5, 17, 13, 241`, which divide `2^m − 1` for
`m = 2, 3, 4, 8, 12, 24`, and `n` is `1, 1, 2, 8, 11, 121` modulo these primes, that is
`2^0, 2^0, 2^1, 2^3, 2^7, 2^23`. By 2.2 one of the six primes divides `n − 2^k`. The difference is
never equal to one of them: `n ≡ p + 2^k` modulo `11184810/2` fails for each of the six primes `p` and
each residue of `k` modulo `24`. Source: Erdős, Theorem 3, p. 113, with its proof, p. 119, for the
covering system, the primes and the residues, of which that modulo `3` is not printed there; the On-Line
Encyclopedia of Integer Sequences, A080340, for the two numbers `7629217` and `11184810`.

*Needs:* §§2.1, 2.2.

**Checks.**

- `t = 0`: `7629217 − 2 = 7629215` is divisible by `5`, as `k = 1` lies in the class `1 mod 4`.
- The integers `127`, `149` and `251` are odd and not of the form `p + 2^k`, and are not in the
  progression. The theorem does not describe all exceptions.

### 2.4 Densities

Prove `div_sub_one_le_card_odd_ne_prime_add_two_pow`: for every natural `N` at least
`N/11184810 − 1` odd integers `n ≤ N` are not `p + 2^k` for any prime `p` and any `k ≥ 0`. Prove
`card_prime_add_two_pow_le`: for every `ε > 0` and all large `N`, at most
`(1/2 − 1/11184810 + ε) N` integers `n ≤ N` are `p + 2^k` with `p` prime and `k ≥ 1`. For the second,
an even `n = p + 2^k` with `k ≥ 1` has `p = 2`, and there are at most `log N/log 2` such `n`.

*Needs:* §2.3.

**Checks.**

- For `N < 11184810` the first bound is negative and claims nothing.
- With 1.3 at `a = 2`, both the integers `p + 2^k` and the odd integers not of this form have positive
  lower density.

### Dependencies

Mathlib only.

## Layer 3: sums of powers of two

Throughout, `G(α) = ∑_{1 ≤ ν ≤ L} e(2^ν α)`, and `r_{k,k}(n)` is the number of pairs of `k`-tuples
`(ν₁, …, ν_k)`, `(μ₁, …, μ_k)` of integers between `1` and `L` with
`2^(ν₁) + ⋯ + 2^(ν_k) − 2^(μ₁) − ⋯ − 2^(μ_k) = n`.

### 3.1 Large values of the exponential sum

Define `powTwoExpSum L α = G(α)`. Prove `card_digit_changes_le`: there is `C` such that for all `L`,
all `0 ≤ η ≤ 1` and all real `α` with `|G(α)| ≥ (1 − η) L`, at most `C η L` integers `ν` with
`2 ≤ ν ≤ L` have `⌊2^ν α⌋` and `⌊2^(ν+1) α⌋` of different parity. These parities are the binary digits
of `α` in the places `ν` and `ν + 1`.

If `e(−β) G(α) = |G(α)|`, the sum of `2 sin²(π(2^ν α − β))` over `ν ≤ L` is at most `η L`. Hence
`2^(ν−1) α` and `2^ν α` are both within `1/8` of `β` modulo `1` for all `ν` with `2 ≤ ν ≤ L` except
`O(η L)`. For those `ν` the distance of `2^(ν−1) α` to the nearest integer is less than `1/4`, so its
first two binary digits are equal.

Prove `volume_large_powTwoExpSum_le`: there is `C > 0` such that for all `L` and `0 ≤ η ≤ 1` the set of
`α` in `[0, 1]` with `|G(α)| ≥ (1 − η) L` has measure at most `C 2^((ε − 1) L)`, where
`ε = C η log(e/η)` and `ε = 0` at `η = 0`. Count the strings of `L + 1` digits with at most `C η L`
changes. Source: Gallagher, Lemma 1, p. 132, and Lemma 2, pp. 132-133, where they are attributed to
Linnik for the base `2`.

*Needs:* Tau Ceti `expTwoPiI`; Mathlib `MeasureTheory.volume`, `Int.floor`.

**Checks.**

- `α = 0` and `α = 1/2` have `|G(α)| = L`, so `η = 0` is allowed. The digits of `1/2` in the places
  `1` and `2` are `1` and `0`; the count starts at `ν = 2` for this reason.
- `L = 1`: `|G(α)| = 1` for every `α`, and the measure is `1`.
- For `η` close to `1` the exponent is positive and the bound for the measure is trivial.

### 3.2 Rational points

Prove `norm_powTwoExpSum_div_le`: there is `c > 0` such that for every odd `q > 1`, every `b` prime to
`q` and every `L ≥ e(q)`, `|G(b/q)| ≤ (1 − c/e(q)) L`. The binary digits of `b/q` have period `e(q)`
and are not constant, so at least a constant times `L/e(q)` changes occur up to `L`; apply 3.1. Source:
Gallagher, Lemma 3, p. 133.

*Needs:* §§0.1, 3.1.

**Checks.**

- `q = 3`: `G(1/3) = −L/2` for even `L`.
- `q = 2`: `|G(1/2)| = L`, so `q` must be odd. `q = 1`: `|G(0)| = L`, so `q > 1`.

### 3.3 Differences of sums of powers of two

Define `powTuples k L`, `powTwoSum ν` and `powTwoDiffCount k L n = r_{k,k}(n)`. Prove:

- `norm_powTwoExpSum_pow_eq_sum`: `|G(α)|^(2k) = ∑_n r_{k,k}(n) e(nα)`, written as a sum over pairs of
  tuples;
- `powTwoDiffCount_zero_le`: `r_{k,k}(0) ≤ 2 L^(2k−2)` for `k ≥ 2`;
- `card_dvd_powTwoSum_sub_le`: for `k ≥ 1` and odd `q`,
  `∑_{q ∣ n} r_{k,k}(n) ≤ L^(2k)/e(q) + L^(2k−1)`, the term `n = 0` included.

For the second choose all the exponents but two of the `μ`'s; an integer is `2^x + 2^y` for at most
two ordered pairs `(x, y)`. For the third choose all the exponents but one and use 0.1. The constants
do not depend on `k`. Source: Gallagher, Lemma 5, p. 134.

*Needs:* §§0.1, 3.1; Mathlib `Fintype.piFinset`.

**Checks.**

- `L = 3`: `r_{2,2}(0) = 15 ≤ 18` and `r_{1,1}(6) = 1`, from `8 − 2`. For `k = 1`, `r_{1,1}(0) = L`, so
  the second statement needs `k ≥ 2`.
- `q = 1`: the third sum is `L^(2k)`, the number of all pairs.

### 3.4 The mean value of `|n|/φ(|n|)`

Prove `sum_natAbs_div_totient_le`: there is `C` such that for `1 ≤ k ≤ 2^L`,
`∑_{n ≠ 0} r_{k,k}(n) |n|/φ(|n|) ≤ C L^(2k)`.

Prove `sum_natAbs_div_totient_mul_gcd_le`: there is `C` such that for `1 ≤ k ≤ 2^L` and for
`r = r₀`, `4r₀` or `8r₀` with `r₀` odd and squarefree and `1 < r ≤ 2^L`,
`∑_{n ≠ 0} r_{k,k}(n) (|n|/φ(|n|)) · r φ(gcd(r, |n|))/φ(r)² ≤ C L^(2k)/(log r)^(1/3)`.

For the first, `n/φ(n)` is at most a constant times the sum of `1/φ(q)` over the odd squarefree
divisors `q` of `n` that are at most a fixed power of `log(3n)`. Exchange the sums, use 3.3, and use
the convergence of the sum of `1/(φ(q) e(q))` from 0.2. For the second, bound `φ(gcd(r, |n|))` by a
constant times the sum of `φ(f)` over the common odd divisors `f` of `r` and `n`; use that the order
modulo the least common multiple of `f` and `q` is at least the geometric mean of `e(f)` and `e(q)`,
that `e(f)` is at least a constant times `log f` by 0.1, and 0.2 at `s = 1/2`; split the sum over `f`
at the square root of the odd part of `r`. Source: Gallagher, Lemmas 7 and 8, pp. 135-136, and
Lemma 10, pp. 136-137.

*Needs:* §§0.1, 0.2, 3.3; Tau Ceti `exists_div_totient_le_mul_log_log`.

**Checks.**

- `L = 1`: every difference is `0`, and both sums are empty.
- `|n|/φ(|n|)` is not bounded; the trivial bound for the first sum has an extra factor `log L`.

### 3.5 The singular series for a difference of two primes

Define `twinSingularSeries n = 𝔖₂(n) = ∑_{q ≥ 1} μ(q)² c_q(n)/φ(q)²`, with `c_q(n)` the Ramanujan sum
`TauCeti.ramanujanSum`. For an integer `n ≠ 0` prove:

- the series converges absolutely, and `𝔖₂(n)` is the product of `1 + 1/(p − 1)` over the primes
  `p ∣ n` and of `1 − 1/(p − 1)²` over the primes `p ∤ n`: `summable_twinSingularSeries` and
  `hasProd_twinSingularSeries`;
- `twinSingularSeries_eq_zero_of_odd` and `twinSingularSeries_nonneg_and_le`: `𝔖₂(n) = 0` for odd
  `n`, and `0 ≤ 𝔖₂(n) ≤ |n|/φ(|n|)`; moreover `𝔖₂(−n) = 𝔖₂(n)`;
- `abs_sum_sub_twinSingularSeries_le`: there is an absolute `C` such that for every natural `R ≥ 1`
  the partial sum over `q ≤ R` differs from `𝔖₂(n)` by at most
  `C (|n|/φ(|n|)) τ(|n|) (1 + log R)/R`.

For squarefree `q`, `c_q(n) = μ(q/(q, n)) φ((q, n))`; write `q = d m` with `d = (q, n)` and `m` prime
to `n`. Source: Gallagher, p. 125 for the product, p. 130 and p. 134 for the truncation; Montgomery and
Vaughan, (6.14) and (6.16), p. 363.

*Needs:* Tau Ceti `ramanujanSum`, `ramanujanSum_mul`; Mathlib `HasProd`, `Nat.Primes`.

**Checks.**

- `𝔖₂(2) ≈ 1.3203`, `𝔖₂(6) = 2 𝔖₂(2)` and `𝔖₂(30) = (8/3) 𝔖₂(2)`. For even `n ≠ 0` one has
  `𝔖₂(n) = 𝔖₂(2) ∏_{p ∣ n, p > 2} (p − 1)/(p − 2)`.
- At `n = 0` the series is the divergent sum of `μ(q)²/φ(q)`, so `n ≠ 0` is needed.
- The singular series of the three-primes problem has `φ(q)³` in the denominator and vanishes at even
  integers; it is a different function.

### 3.6 The mean value of the singular series

Prove `abs_sum_twinSingularSeries_sub_le`: there is an absolute `C` such that for every `k ≥ 2` there is
`L₀` with
`|∑_{n ≠ 0} r_{k,k}(n) 𝔖₂(n) − 2 L^(2k)| ≤ C ((log k)²/k) L^(2k)` for `L ≥ L₀`.

Every `n` in the sum is even, so `𝔖₂(n) = 2 ∑ μ(q)² c_q(n)/φ(q)²` over odd `q`. Truncate at
`R = 2^(L/k)` by 3.5 and the bound `τ(n) ≤ C_ε n^ε` at `ε = 1/(2k)`, and insert the term `n = 0`. The
sum becomes `2 ∑_{q ≤ R, q odd} (μ(q)²/φ(q)²) ∑_{b mod q, (b, q) = 1} |G(b/q)|^(2k)`. The term `q = 1`
is `2 L^(2k)`. The terms with `1 < e(q) ≤ E` are bounded by 3.2 and 0.2, those with `e(q) > E` by 3.3
and 0.2, and `E` is a small constant times `k/log k`. Source: Gallagher, Lemma 6, pp. 134-135.

*Needs:* §§0.2, 3.2, 3.3, 3.5; Tau Ceti `exists_pos_card_divisors_le_rpow`; Mathlib `Nat.divisors`.

**Checks.**

- `k = 2`, `L = 10`: the sum divided by `2 L⁴` is `0.9997` to four places; for `L = 6` it is `0.9235`.
- The factor `2` is `1/(1 − 1/2)`, the local factor at the prime `2`: sums of powers of two are even.
- Without the average over `n` nothing of the kind holds, since `𝔖₂(n)` is not constant on the even
  integers.

### Dependencies

Layer 0, Mathlib, and Tau Ceti's additive character, Ramanujan sums and bound for `n/φ(n)`.

## Layer 4: major arcs for the square of the prime sum

### 4.1 The exceptional character

For `κ > 0` and `P ≥ 2`, `IsExceptionalAt κ P χ β` means that `χ` is a primitive real nonprincipal
character of conductor `q ≤ P` and that `β` is a real zero of `L(s, χ)` with
`1 − κ/log P ≤ β < 1`. Nothing asserts that such a pair exists. Since `log q ≤ log P`, such a `β`
satisfies `1 − c/log q < β` for every `c > κ`, so it is a `c`-exceptional zero in the sense of
AnalyticNumberTheoryPartI §0.1; that section compares its predicate, at small widths, with
*IsExceptionalZero* of ZerosOfLFunctions §6.3. Prove:

- `exists_isExceptionalAt_unique`: there is `κ₀ > 0` such that for `0 < κ ≤ κ₀` and every `P ≥ 2` at
  most one character and one zero are exceptional;
- `exists_lt_of_isExceptionalAt`: for every `κ` and `R` there is `P₀` such that for `P ≥ P₀` an
  exceptional character has conductor greater than `R`;
- `exists_eq_mul_squarefree_of_isPrimitive`: the conductor of a real primitive character is `r₀`,
  `4r₀` or `8r₀` with `r₀` odd and squarefree.

The first combines the inequality for real zeros of two characters with the uniqueness of the zero for
one character. For the second, the finitely many real nonprincipal characters of conductor at most `R`
do not vanish at `1`, hence not in a neighbourhood of `1`. Source: Gallagher, p. 127 and Lemma 9,
p. 136; Montgomery and Vaughan, Lemma 4.1, pp. 356-357. Both sources use an effective lower bound for
the conductor, which is not needed here.

*Needs:* AnalyticNumberTheoryPartI §0.17; ZerosOfLFunctions §§6.3, 6.4; Mathlib
`DirichletCharacter.LFunction_apply_one_ne_zero`, `DirichletCharacter.IsPrimitive`.

**Checks.**

- The trivial character and the character modulo `1` are never exceptional.
- The definition depends on `P`: a fixed pair `(χ, β)` with `β < 1` is not exceptional for large `P`.

### 4.2 Primes in short intervals, on average over all characters

For a primitive character `χ` let `m_χ(n)` be `1` if `χ` is the character modulo `1`, `−n^(β−1)` if `χ`
has an exceptional zero for `κ` and `P` and `β` is the largest one, and `0` otherwise. In Lean it is
`mainCoeff`. It is used only for `κ` at most the `κ₀` of 4.1, where the exceptional zero is unique.
Prove `sum_primitive_shortInterval_le`: there is `κ₀ > 0` such that for `0 < κ ≤ κ₀` there are
`b, c > 0` and `C` such that, whenever `exp(√(log N)) ≤ P ≤ N^b`,

`∑_{q ≤ P} ∑_{χ primitive mod q} max_{y ≤ N, h ≤ N} (h + N/P)^(−1) |∑_{y−h < n ≤ y} (χ(n) Λ(n) − m_χ(n))| ≤ C exp(−c log N/log P)`,

the inner sum being over `n ≥ 1`. The maximum is taken for each character separately. In Lean the
maximum is expressed by functions `y` and `h` of the character.

Route. For `y ≤ N/P⁴` the trivial bound suffices, since there are at most `P²` characters. Otherwise
apply the explicit formula at the height `T = P⁶`. A zero with real part `σ` contributes at most
`min(y, h) y^(σ−1)` times a constant to the inner sum, hence at most a constant times `(N/P)^(σ−1)`
to the term. The zeros with real part below `1/2` and the
remainder of the formula are negligible for small `b`. For the other zeros use the log-free density
estimate with `Q = P` and `T = P⁶`, integrated from `1/2` to the edge `1 − c'/log P` of the zero-free
region, which contains only the exceptional zero. Prime powers need no separate treatment, since the
weight is `Λ`. Source: Montgomery and Vaughan, Lemma 4.3, pp. 357-358, for sums of `χ(p) log p`; the
theorem is Gallagher's, *A large sieve density estimate near σ = 1*, Theorem 7, (29), p. 337. The
sources add that the bound improves by a factor when there is an exceptional zero; that is not used
and not a target.

*Needs:* §4.1; RieszSumsOverPrimesAndExceptionalZeros §1.4g; AnalyticNumberTheoryPartI §§1.4d, 1.7;
ZerosOfLFunctions §§6.3, 6.4, 8.3; Mathlib `Chebyshev.psi_le_const_mul_self`.

**Checks.**

- The density estimate must be log-free: a further factor `(log N)^A` is not absorbed by
  `exp(−c log N/log P)` when `P` is a fixed power of `N`.
- With `P = N^θ` the bound is `C exp(−c/θ)`. It does not tend to `0` with `N`; it is small when `θ` is
  small. The error in 5.3 is therefore `(log 2k)²/k` and not `o(1)`.

### 4.3 Character sums

For `χ` modulo `q` and an integer `m` put `c_χ(m) = ∑_{h mod q} χ(h) e(hm/q)`. In Lean it is `charSum`,
Mathlib's `gaussSum` with the additive character `ZMod.stdAddChar` shifted by `m`. Let `r` be the
conductor of `χ` and `q₁ = q/gcd(q, |m|)`. Prove:

- `charSum_eq_zero`: `c_χ(m) = 0` unless `r ∣ q₁` and `q₁/r` is squarefree and prime to `r`;
- `norm_charSum`: in that case `|c_χ(m)| = r^(1/2) φ(q)/φ(q₁)`.

For primitive characters `χ₁`, `χ₂` modulo `r₁`, `r₂` and a common multiple `q` of `r₁`, `r₂` let
`w(q)` be `φ(q)⁻² |c_{χ₁χ₂}(m) c_{χ̄₁}(1) c_{χ̄₂}(1)|`, all characters being read modulo `q`. In Lean it
is `pairWeight`. For `m ≠ 0` prove, with absolute constants:

- `sum_pairWeight_le`: `∑_q w(q) ≤ C |m|/φ(|m|)`;
- `sum_pairWeight_real_le`: if `χ₁ = χ` is real of conductor `r`, and `χ₂` is `χ` or the character
  modulo `1`, then `∑_q w(q) ≤ C (|m|/φ(|m|)) r φ(gcd(r, |m|))/φ(r)²`.

Source: Montgomery and Vaughan, Lemma 5.4, p. 358, and Lemma 5.5, p. 360; Gallagher, (5) to (7),
p. 129, and (17), pp. 131-132.

*Needs:* §4.1; Mathlib `gaussSum`, `ZMod.stdAddChar`, `DirichletCharacter.changeLevel`,
`gaussSum_mulShift_of_isPrimitive`, `DirichletCharacter.norm_gaussSum_stdAddChar`.

**Checks.**

- For the principal character modulo `q`, `c_χ(m)` is the Ramanujan sum, and the two statements give
  `|c_q(m)| = φ(q)/φ(q₁)` for squarefree `q₁` and `0` otherwise.
- At `m = 0` one has `q₁ = 1`, so `c_χ(0) = φ(q)` for the principal character and `0` for the others.
- At `r = 1` the last statement is the case of two characters modulo `1` of the one before.

### 4.4 The major arcs

Prove `norm_integral_majorArcs_sub_le`: there are `κ, c, θ₀ > 0` and `C` such that for `0 < θ ≤ θ₀`
there is `N₀` with the following property. For `N ≥ N₀`, `P = N^θ` and every integer `n ≠ 0`,

`|∫_𝔐 |S(α)|² e(nα) dα − max(N − |n|, 0) 𝔖₂(n)| ≤ C N (|n|/φ(|n|)) (τ(|n|) log N/N^θ + exp(−c/θ) + E)`,

where `E = 0` if there is no exceptional character for `κ` and `P`, and
`E = r φ(gcd(r, |n|))/φ(r)²` or `0` if there is one, of conductor `r`.

Take `θ₀ < 1/3`, so that `2P³ < N` for large `N` and the arcs are disjoint. On the arc at `b/q` expand
`S(b/q + β)` in characters modulo `q` and replace each by the primitive character that induces it; the
`n ≤ N` not prime to `q` contribute `O((log N)²)` to `S`. The terms with two characters different from
the exceptional one and from the character modulo `1` are bounded by 4.3 and the sum over `χ` of the
`L²` norm of `∑_{n ≤ N} (χ(n) Λ(n) − m_χ(n)) e(nβ)` over `|β| ≤ P/N`. By Gallagher's lemma this norm is
at most a constant times `N^(1/2)` times the maximum in 4.2. The character modulo `1` gives the main
term through `∑_{m ≤ N} e(mβ)` and 3.5. The terms that contain the exceptional character and either
itself or the character modulo `1` are bounded by the last statement of 4.3. Source: Gallagher,
Theorem 3, p. 127, with its proof, pp. 128-132, for sums over primes; Montgomery and Vaughan, §§6 and
7, pp. 361-366, for the corresponding integral in Goldbach's problem.

*Needs:* §§3.5, 4.1, 4.2, 4.3; ExplicitZetaBounds §6.3; Tau Ceti `primeExpSum`, `majorArcs`,
`pairwiseDisjoint_majorArc`; Mathlib `DirichletCharacter.sum_char_inv_mul_char_eq`.

**Checks.**

- For odd `n` the main term is `0`, and the integral over the whole period counts pairs of prime
  powers one of which is even.
- `n = 0` is excluded: the series for `𝔖₂(0)` diverges. In 5.1 the term `n = 0` is bounded by
  Parseval's identity.
- Arcs with `P` a power of `log N` are not enough in 5.1, where the saving on the minor arcs has to
  beat a power of `N`.

### Dependencies

Layer 3 through §3.5, and the suppliers named in the sections.

## Layer 5: the theorems of Gallagher and Linnik

### 5.1 The mean square of `S G^k`

Prove `integral_norm_primeExpSum_mul_powTwoExpSum_sq_le`: there is `C` with
`∫₀¹ |S(α) G(α)|² dα ≤ C N L²` for every natural `N`. Expand; the prime powers that are not primes
contribute `O(N^(1/2) L⁴)`, and the primes are bounded by 1.1 with the weights at most `log N`.

Prove `integral_norm_primeExpSum_mul_powTwoExpSum_pow_sq_le`: there is `C` such that for every `k ≥ 1`
there is `N₀` with `∫₀¹ |S(α)|² |G(α)|^(2k) dα ≤ 2 N L^(2k) (1 + C (log 2k)²/k)` for `N ≥ N₀`.

For `k` below an absolute bound the first statement and `|G| ≤ L` suffice. For the others put
`η = (log k)/k`, `ε = C₁ η log(e/η)` as in 3.1, `θ = 2ε`, which is `O((log k)²/k)`, and `P = N^θ`.

- *Major arcs.* By 3.3 the integral is `∑_n r_{k,k}(n) ∫_𝔐 |S(α)|² e(nα) dα`. The term `n = 0` is
  `O(L^(2k−2) N log N)`. For the others use 4.4; 3.6 bounds the main term, and 3.4 the errors, with
  `τ(|n|) ≤ C_ε |n|^ε` at `ε = θ/2`. When there is an exceptional character, its conductor tends to
  infinity with `N` by 4.1, so the contribution of `E` is `o(N L^(2k))`.
- *Minor arcs, `|G(α)| ≥ (1 − η) L`.* A minor arc point has an approximation with denominator between
  `P` and `N/P`, so `|S(α)|` is at most a constant times `N P^(−1/2) (log N)⁴`. By 3.1 the set has
  measure at most a constant times `N^(ε−1)`. The product is `N^(1+ε−θ)` up to logarithms.
- *Minor arcs, `|G(α)| < (1 − η) L`.* The integral is at most `((1 − η) L)^(2k−2)` times the first
  statement, that is `O(N L^(2k)/k²)`.

Source: Gallagher, Lemma 12, p. 138, and Lemma 13, pp. 138-139, for sums over primes.

*Needs:* §§1.1, 3.1, 3.3, 3.4, 3.6, 4.1, 4.4; CircleMethodThreePrimes §2.1; Tau Ceti
`exists_abs_sub_div_le_of_mem_minorArcs`, `integral_norm_sq_primeExpSum`,
`exists_pos_card_divisors_le_rpow`.

**Checks.**

- `N = 1`: `L = 0`, `G = 0`, and the first statement is `0 ≤ 0`.
- The bound `|G| ≤ L` and Parseval's identity for `S` give only `O(N L^(2k) log N)`.

### 5.2 The moments of the number of representations by one prime

Define `primePowCount k L n = r'_k(n)`, the number of `(p, ν₁, …, ν_k)` with `p` prime,
`1 ≤ ν_i ≤ L` and `n = p + 2^(ν₁) + ⋯ + 2^(ν_k)`. With `L = Nat.log 2 N` prove:

- `tendsto_sum_primePowCount`: for every `k`, `∑_{n ≤ N} r'_k(n)` is asymptotic to `N L^k/log N`;
- `sum_primePowCount_sq_le`: there is `C` such that for every `k ≥ 1` there is `N₀` with
  `∑_{n ≤ N} r'_k(n)² ≤ (2 N L^(2k)/(log N)²) (1 + C (log 2k)²/k)` for `N ≥ N₀`.

The first follows from the prime number theorem, since the tuples with a sum at most `N/L` are already
asymptotic to `L^k` in number. For the second, the representations with `p > N/L` have weight
`log p ≥ log N − log L` and are controlled by 5.1. Those with `p ≤ N/L` contribute at most
`L^(2k−2)` times the count of 1.1 at `X = ⌊N/L⌋` and `K = L`, which is `O(N L^(2k−3))`. Source:
Gallagher, Lemma 14, p. 139, and Lemma 13, p. 138.

*Needs:* §§1.1, 5.1; Mathlib `Nat.isEquivalent_primeCounting`.

**Checks.**

- `r'_1(21) = 4` and `r'_2(8) = 2`, the latter from `2 + 2 + 4` and `2 + 4 + 2`.
- At `k = 0`, `r'_0` is the indicator of the primes, and the first statement is the prime number
  theorem.
- Every `n ≤ N` that is a prime plus `k` powers of two with exponents at least `1` has all exponents at
  most `L`; the bound on the exponents loses nothing for `n ≤ N`.

### 5.3 Gallagher's mean square theorem

Prove `sum_odd_primePowCount_sub_sq_le`: there is `C` such that for every `k ≥ 1` there is `N₀` with
`∑_{n ≤ N, n odd} (r'_k(n) − 2 L^k/log N)² ≤ C ((log 2k)²/k) N L^(2k−2)` for `N ≥ N₀`. Expand the square
and use both parts of 5.2; the even `n` have `p = 2` and contribute at most `L^k` to the first moment.
Source: Gallagher, Theorem 1, (3), p. 125, and its proof, pp. 139-140, at the base `2`.

*Needs:* §5.2.

**Checks.**

- The mean value is `2 L^k/log N`, twice the average of 5.2 over all `n`, because only odd `n` are
  counted.
- The trivial bound for the left side is of the size `N L^(2k−2)`, so for bounded `k` the statement
  adds nothing to 5.2.

### 5.4 Almost all odd integers

Prove `card_odd_ne_prime_add_powTwoSum_le`: there is `C` such that for every `k ≥ 1` there is `N₀` such
that for `N ≥ N₀` at most `C ((log 2k)²/k) N` odd integers `n ≤ N` are not of the form
`p + 2^(ν₁) + ⋯ + 2^(ν_k)` with `p` prime and all `ν_i ≥ 1`. Each such `n` contributes
`(2 L^k/log N)²` to 5.3. Source: Gallagher, p. 125.

*Needs:* §5.3.

**Checks.**

- At `k = 1` the exceptional integers have positive lower density, by 2.4. The bound tends to `0` only
  when `k` tends to infinity.

### 5.5 Two primes and `k` powers of two

Define `twoPrimesPowCount k N = r''_k(N)`, the number of `(p₁, p₂, ν₁, …, ν_k)` with `p₁`, `p₂` prime,
`1 ≤ ν_i ≤ L` and `N = p₁ + p₂ + 2^(ν₁) + ⋯ + 2^(ν_k)`. Prove `abs_twoPrimesPowCount_sub_le`: there is
an absolute `C` such that for every `k ≥ 2` there is `N₀` such that for even `N ≥ N₀`

`|r''_k(N) − 2 N L^k/(log N)²| ≤ C ((log k)²/k) · 2 N L^k/(log N)²`.

Write `k = i + j` with `i = j` or `i = j + 1`; then `r''_k(N)` is the sum of `r'_i(m) r'_j(n)` over
`m + n = N`. The pairs with `m` and `n` even contribute `o(N L^(k−2))`. For odd `m`, `n` write each factor
as its mean value plus a remainder, and use 5.3 and Cauchy-Schwarz for the product of the remainders and
5.2 for the linear terms. Source: Gallagher, Theorem 2, (4), p. 125, and its proof, pp. 140-141, at the
base `2`.

*Needs:* §§5.2, 5.3; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

**Checks.**

- `r''_1(6) = 1` and `r''_2(8) = 1`, from `2 + 2 + 2` and `2 + 2 + 2 + 2`; `r''_1(11) = 4`.
- For odd `N` one of the two primes is `2`, so `r''_k(N) ≤ 2 L^k`. The formula is false there, and `N`
  is assumed even.

### 5.6 Linnik's theorem

Prove `linnik_two_primes_powTwo`: there is `K` such that for every `k ≥ K` there is `N₀` such that every
even `N ≥ N₀` is `p₁ + p₂ + 2^(ν₁) + ⋯ + 2^(ν_k)` with `p₁`, `p₂` prime and all `ν_i ≥ 1`. Take `K` so
large that `C (log k)²/k < 1` for `k ≥ K` in 5.5. Source: Gallagher, p. 125, where the theorem is
attributed to Linnik.

*Needs:* §5.5.

**Checks.**

- The number of powers is exactly `k`. Taking `k = K` gives the form in which every large even integer
  is the sum of two primes and a bounded number of powers of two.
- The statement at `k = 0` would be the binary Goldbach problem for large even integers. That problem
  is open; the theorem says nothing about it.

### Dependencies

Layers 1, 3 and 4, and the suppliers named in the sections.

## Downstream consumers

None at present.

## Scope and ownership

This roadmap owns the statements above: the average bounds for the order of a base; Romanov's theorem
for every base; systems of covering congruences and Erdős's progression; the exponential sum over the
powers of two and the counts of differences of sums of powers of two; the singular series for the
difference of two primes and its mean value over these differences; Gallagher's prime number theorem on
average over all primitive characters, in the form with a maximum; the character sums of 4.3; the major
arcs of 4.4; and the theorems of Layer 5.

Already in Mathlib or Tau Ceti and therefore not targets: `orderOf` and its elementary theory, Gauss
sums of primitive characters, the prime number theorem, Selberg's upper bound for prime pairs, the
additive character, Ramanujan sums, the exponential sum over primes `TauCeti.primeExpSum` with
Parseval's identity, the divisor bound `τ(n) ≤ C_ε n^ε`, and the major and minor arcs as sets.

Left to other roadmaps:

- SieveMethodsAndPrimePatterns owns every sieve.
- CircleMethodThreePrimes owns the bound for the exponential sum over primes on the minor arcs and the
  three-primes theorem. Its major arcs have denominators up to a power of `log N` and rest on
  Siegel-Walfisz; the arcs here go up to a power of `N` and rest on zero-density estimates. Neither
  implies the other.
- AnalyticNumberTheoryPartI, ZerosOfLFunctions and RieszSumsOverPrimesAndExceptionalZeros own zeros of
  Dirichlet L-functions, density estimates and explicit formulas. Section 4.2 is not in them: they state
  prime sums for one character or one modulus.
- AnalyticNumberTheoryPartI and RieszSumsOverPrimesAndExceptionalZeros also own Linnik's theorem on the
  least prime in an arithmetic progression, which is a different theorem from 5.6.
- SchnirelmannDensityAndAdditiveBases owns sums of boundedly many primes and shares no statement with
  this roadmap.

The statements and routes allow for an exceptional zero, as the sources do.

Not treated here: explicit values or bounds for the density in Romanov's theorem, for `K` in Linnik's
theorem, or for any threshold; Gallagher's theorems for a general base, of which Layers 3 to 5 treat the
base `2`; results conditional on the Riemann hypothesis for Dirichlet L-functions; the exceptional set in
Goldbach's problem; and other questions on covering systems, such as the size of the least modulus. Two
problems are recorded as open by Gallagher, p. 141, and are not targets: whether every large odd integer
is a prime plus a bounded number of powers of two, and whether every large odd integer is a power of two
plus an almost prime.

## Exact supplier contracts

### From Mathlib

- `orderOf` on `ZMod d`, with `orderOf_dvd_iff_pow_eq_one`: used in 0.1.
- `Chebyshev.pi_ge_of_four_le` (`n log 2/log n ≤ π(n)` for `n ≥ 4`): used in 1.2;
  `Chebyshev.eventually_primeCounting_le` (`π(⌊x⌋) ≤ (log 4 + ε) x/log x` for large `x`): used in 1.1;
  `Chebyshev.psi_le_const_mul_self`: used in 4.2.
- `Nat.isEquivalent_primeCounting` (the prime number theorem, `π(x) ∼ x/log x`): used in 5.2.
- `Finset.sum_mul_sq_le_sq_mul_sq` (the Cauchy-Schwarz inequality): used in 1.3 and 5.5.
- `Nat.chineseRemainderOfFinset`, `Int.ModEq`, `Nat.ModEq.pow`, `Finset.lcm`: used in Layer 2.
- `DirichletCharacter` with `IsPrimitive`, `conductor`, `changeLevel`, `LFunction`,
  `LFunction_apply_one_ne_zero` and `sum_char_inv_mul_char_eq`; `gaussSum`,
  `gaussSum_mulShift_of_isPrimitive`, `DirichletCharacter.norm_gaussSum_stdAddChar` (the absolute value
  `√q` for a primitive character) and `ZMod.stdAddChar`: used in Layer 4.
- `HasProd` over `Nat.Primes`, `tsum`, interval integrals, `MeasureTheory.volume`.

### From Tau Ceti

- `TauCeti.exists_card_filter_prime_and_prime_sub_le_mul_div_log_sq`, in
  `TauCeti/NumberTheory/SelbergSieve/Prime/Pairs.lean`: there is an absolute `C > 0` such that for every
  integer `c ≠ 0` and real `x ≥ 0` the number of `n ≤ x` with `n` and `|n − c|` prime is at most
  `C x/(log x)² · ∏ (p − 1)/(p − 2)`, the product over the odd primes `p` dividing `c`. Used in 1.1.
- `TauCeti.exists_div_totient_le_mul_log_log`, in `TauCeti/NumberTheory/Mertens/Totient.lean`: there is
  `C > 0` with `n/φ(n) ≤ C log log n` for `n ≥ 3`. Used in 0.2 and 3.4.
- `TauCeti.exists_pos_card_divisors_le_rpow`, in
  `TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.lean`: for every `ε > 0` there is `C > 0` with
  `τ(n) ≤ C n^ε` for every natural `n`. Used in 3.6 and 5.1.
- `TauCeti.primeExpSum` (`S(α) = ∑_{1 ≤ n ≤ N} Λ(n) e(nα)`) and `TauCeti.integral_norm_sq_primeExpSum`
  (Parseval's identity for `S`), in `TauCeti/NumberTheory/CircleMethod/PrimeExpSum.lean`. Used in
  Layers 4 and 5.
- `TauCeti.expTwoPiI`, `TauCeti.integral_expTwoPiI_intCast`, `TauCeti.ramanujanSum`,
  `TauCeti.ramanujanSum_mul`, `TauCeti.majorArcs`, `TauCeti.minorArcs`,
  `TauCeti.pairwiseDisjoint_majorArc` (the arcs are disjoint when `2P³ < N`) and
  `TauCeti.exists_abs_sub_div_le_of_mem_minorArcs` (a point of the minor arcs has an approximation `b/q`
  with `P < q ≤ N/P` and error at most `1/q²`, when `P ≥ 1` and `2P² ≤ N`), for every real `P`, in
  `TauCeti/NumberTheory/CircleMethod/`.

### From TauCetiRoadmap.CircleMethodThreePrimes

- `norm_primeExpSum_le` (§2.1): for `|α − b/q| ≤ q⁻²` with `gcd(b, q) = 1`,
  `|S(α)| ≤ C (N q^(−1/2) + N^(4/5) + (Nq)^(1/2)) (log N)⁴`. Used in 5.1.

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

- §0.17: for distinct real primitive characters of conductors `N₁`, `N₂` with real zeros `β₁`, `β₂`,
  `min(β₁, β₂) < 1 − 3c/log(N₁N₂)` with an absolute `c > 0`. Used in 4.1.
- §1.4d: the sum of `min(1, 1/|ρ|)` over the nontrivial zeros up to the height `T` is
  `O((log(q(T + 2)))²)`. Used in 4.2.
- §1.7, `selberg_zero_density`: for `ε > 0` the number of zeros with real part at least `σ ≥ 1/2` and
  height at most `T` of all primitive characters of conductor at most `Q` is at most
  `C_ε (Q^(5+ε) T^(3+ε))^(1−σ)`. Used in 4.2.

### From TauCetiRoadmap.ZerosOfLFunctions

- §§6.3 and 6.4: the zero-free region for Dirichlet L-functions, with at most one real simple zero, for a
  real character only; and §8.3, the truncated explicit formula for the Chebyshev function. Used in 4.1
  and 4.2.

### From TauCetiRoadmap.RieszSumsOverPrimesAndExceptionalZeros

- §1.4g, part (a): the truncated explicit formula for `∑_{m ≤ X} χ(m) Λ(m)`, uniform in the conductor of a
  primitive nonprincipal `χ` and in the height `2 ≤ T ≤ X`. Used in 4.2.

### From TauCetiRoadmap.ExplicitZetaBounds

- §6.3, Gallagher's lemma: the mean square of an absolutely convergent exponential sum over `[−T, T]` is
  at most `π² T²` times the integral of the squared sums of its coefficients over intervals of length
  `1/(2T)`. Used in 4.4 with `T = P/N`.

## Prior work

- [github.com/sthubbar/goldbach-lean](https://github.com/sthubbar/goldbach-lean), under the Apache
  License 2.0, contains AI-written Lean 4 proofs of Romanov's theorem at the base `2` and of a
  progression of odd integers that are not a prime plus a power of two, in `entries/romanov1934`; of 5.3
  and 5.5, in `entries/gallagher1975`; and of Linnik's theorem under the Riemann hypothesis for Dirichlet
  L-functions, in `entries/linnik1951`. The progression proved there is `119477317 + 346729110 t` and not
  that of 2.3. The repository is a cited source, not the specification.

## References

- M. B. Nathanson, *Additive Number Theory: The Classical Bases*, Graduate Texts in Mathematics 164,
  Springer, 1996: Section 7.6, pp. 199-204 (Romanov's theorem), Section 7.7, pp. 204-207 (covering
  congruences), and Exercise 6, p. 209.
- P. X. Gallagher, *Primes and powers of 2*, Inventiones Mathematicae 29 (1975), 125-142: Theorems 1 and
  2, p. 125; Theorem 3, p. 127; Lemmas 1 to 10, pp. 132-137; Lemmas 11 to 14, pp. 137-139.
- P. X. Gallagher, *A large sieve density estimate near σ = 1*, Inventiones Mathematicae 11 (1970),
  329-339: Lemma 1, p. 330, and Theorem 7, p. 337.
- H. L. Montgomery and R. C. Vaughan, *The exceptional set in Goldbach's problem*, Acta Arithmetica 27
  (1975), 353-370: Lemmas 4.1 to 4.3, pp. 356-358, Lemmas 5.1 to 5.5, pp. 358-360, and Sections 6 and 7,
  pp. 361-366.
- N. P. Romanoff, *Über einige Sätze der additiven Zahlentheorie*, Mathematische Annalen 109 (1934),
  668-678: the origin of 1.3, cited through Nathanson's book.
- P. Erdős, *On integers of the form 2^k + p and some related problems*, Summa Brasiliensis Mathematicae
  2 (1950), 113-123: Theorem 3, p. 113, with its proof, p. 119, the origin of Layer 2.
- *The On-Line Encyclopedia of Integer Sequences*, A080340: the two numbers of the progression of 2.3.
- Yu. V. Linnik, *Prime numbers and powers of two*, Trudy Matematicheskogo Instituta imeni V. A. Steklova
  38 (1951), 152-169, and *Addition of prime numbers and powers of one and the same number*,
  Matematicheskii Sbornik 32 (1953), 3-60: the origin of 5.6, the first under the extended Riemann
  hypothesis and the second without it, cited through Gallagher's paper.
