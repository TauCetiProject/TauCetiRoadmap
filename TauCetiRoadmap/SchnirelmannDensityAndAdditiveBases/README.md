# Roadmap: Schnirelmann density, additive bases and sums of boundedly many primes

**Summary.** The Schnirelmann density `σ(A)` of a set `A` of natural numbers is the infimum over
`n ≥ 1` of `A(n)/n`, where `A(n)` is the number of elements of `A` in `{1, …, n}`. The sumset
`A + B` is the set of all `a + b` with `a ∈ A` and `b ∈ B`, and `h • A` is the set of sums of `h`
elements of `A`. When `h • A` is all of `ℕ`, the set `A` is a basis of order `h`. This roadmap
proves lower bounds for the density of sumsets, deduces that dense sets are bases, and applies this
to the primes.

The headline theorems are these.

- *Schnirelmann's inequality.* If `0 ∈ A` and `0 ∈ B`, then
  `σ(A + B) ≥ σ(A) + σ(B) − σ(A) σ(B)`.
- *Schnirelmann's basis theorem.* If `0 ∈ A` and `σ(A) > 0`, then `A` is a basis of some finite
  order. If `σ(A) ≥ 1/2`, the order `2` suffices.
- *Mann's theorem.* If `0 ∈ A` and `0 ∈ B`, then `σ(A + B) ≥ min(1, σ(A) + σ(B))`. Hence a set that
  contains `0` and satisfies `h σ(A) ≥ 1` is a basis of order `h`, and for every `m ≥ 1` this order
  is best possible at density `1/m`.
- *Sums of elements of a dense set of primes.* Let `Q` be a set of primes with at least
  `c x / log x` elements up to every large `x`, for some `c > 0`. Then there is an `h` such that
  every large integer is a sum of at most `h` elements of `Q`.
- *Schnirelmann's theorem on primes.* There is an `H` such that every integer `n ≥ 2` is a sum of
  at most `H` primes.

Mathlib defines the density and proves its elementary properties, and it proves that `A + B = ℕ`
when both sets contain `0` and the densities add up to at least `1`. SieveMethodsAndPrimePatterns
supplies the one sieve input, the upper bound for the number of ways to write an even integer as a
sum of two primes. CircleMethodThreePrimes proves Vinogradov's three-primes theorem for large odd
integers by exponential sums; the present roadmap shares no statement with it and uses neither
exponential sums nor zeros of L-functions.

Layer 0 collects the algebra of sumsets on `ℕ` and characterises positive density. Layer 1 proves
Schnirelmann's inequality and his basis theorem. Layer 2 passes from lower asymptotic density to
sets `h • A` that contain every large integer. Layer 3 proves Dyson's counting theorem, Mann's
theorem and the sharp orders. Layer 4 bounds the second moment of the number of representations as
a sum of two primes and deduces the two theorems on primes.

## Conventions

- **Density.** `σ(A)` is Mathlib's `schnirelmannDensity A`, the infimum of
  `#{a ∈ Ioc 0 n | a ∈ A} / n` over natural `n ≥ 1`. The index `n = 0` is excluded, and whether
  `0 ∈ A` has no influence on the value. No second density is defined.
- **Counting function.** `A(n)` abbreviates `#{a ∈ Ioc 0 n | a ∈ A}` in this text. It counts
  elements from `1` to `n` and never counts `0`; `A(0) = 0`. In Lean the displayed expression is
  written out, as Mathlib does.
- **Sumsets.** `A + B`, `h • A` and `∑ i ∈ s, A i` are Mathlib's operations on `Set ℕ` under
  `open scoped Pointwise`. Thus `h • A` is the set of sums of `h` elements of `A`, repetitions
  allowed; it is not `{h a : a ∈ A}`. In particular `0 • A = {0}` for every `A`, also for `A = ∅`,
  and the sum of an empty family is `{0}`.
- **Omitted summands.** Some authors build the choice of a zero summand into `A + B`. Here it is
  a hypothesis `0 ∈ A`, or the set `insert 0 A`. Every theorem below that needs `0` in a set says
  so.
- **Bases.** "`A` is a basis of order `h`" means `h • A = Set.univ`. No predicate is introduced.
- **Positive lower density.** "`A` has positive lower asymptotic density" means that there are
  `c > 0` and `N₀` with `c n ≤ A(n)` for every `n ≥ N₀`. It is always written out in this form.
- **Constants.** An unspecified constant is an existential quantified before every variable in
  which the bound is uniform. `log` is `Real.log`.
- **Representations.** `r(n)` is the number of primes `p` with `2 ≤ p ≤ n − 2` and `n − p` prime.
  It counts ordered pairs: `r(10) = 3`, from `3 + 7`, `5 + 5` and `7 + 3`. It is the count of
  `SieveApplications.twin_goldbach_upper`. For `n < 4` the range is empty in natural-number
  subtraction, and `r(n) = 0`.

## Layer 0: sumsets and counting on the natural numbers

### 0.1 Sums with omitted summands, and bases

Prove the following for sets of natural numbers and natural `h`, `k`.

- `mem_nsmul_insert_zero_iff`: `n ∈ h • (insert 0 A)` if and only if `n` is the sum of a multiset
  of at most `h` elements of `A`.
- `zero_mem_and_one_mem_of_nsmul_eq_univ`: if `h • A = ℕ`, then `0 ∈ A` and `1 ∈ A`.
- `nsmul_eq_univ_of_le`: if `h • A = ℕ` and `h ≤ k`, then `k • A = ℕ`.

The second holds because `0` and `1` are sums of `h` natural numbers only in the trivial ways, and
because `0 • A = {0}` is not `ℕ`. The third follows from the second, since `0 ∈ A` gives
`h • A ⊆ k • A`.

*Needs:* Mathlib `Set.mem_nsmul`, `Set.nsmul_subset_nsmul_right`.

**Checks.**

- `2 • {0, 1} = {0, 1, 2}`; the set of multiples `{0, 2}` is a different set.
- The first statement at `h = 0`: both sides say `n = 0`.
- The odd numbers with no `0` adjoined: `h • A` lies in one parity class for every `h`, so `A` is a
  basis of no order, although `σ(A) = 1/2`.

### 0.2 Positive Schnirelmann density

Prove `schnirelmannDensity_pos_iff`: `σ(A) > 0` if and only if `1 ∈ A` and `A` has positive lower
asymptotic density. If `σ(A) > 0`, take `c = σ(A)` and `N₀ = 0`. Conversely, for `n < N₀` the
element `1` gives `A(n)/n ≥ 1/N₀` when `n ≥ 1`, so `σ(A) ≥ min(c, 1/(N₀ + 1))`.

*Needs:* Mathlib `schnirelmannDensity`, `le_schnirelmannDensity_iff`,
`schnirelmannDensity_mul_le_card_filter`, `schnirelmannDensity_eq_zero_of_one_notMem`.

**Checks.**

- `A = ℕ ∖ {1}` satisfies `A(n) ≥ n/2` for `n ≥ 2` and has `σ(A) = 0`; the condition `1 ∈ A` cannot
  be dropped.
- `A = {0, 1}` contains `1` and has `σ(A) = 0`, since `A(n)/n = 1/n`.

### Dependencies

Mathlib only.

## Layer 1: Schnirelmann's inequality and Schnirelmann's basis theorem

### 1.1 Counting in the gaps

Prove `card_add_density_mul_gaps_le`: if `0 ∈ A` and `0 ∈ B`, then for every `n ≥ 0`
`(A + B)(n) ≥ A(n) + σ(B) (n − A(n))`.
Let `0 = a₀ < a₁ < ⋯ < a_k` be the elements of `A` up to `n`, and put `a_(k+1) = n + 1`. For each
`i` the integers `a_i + b` with `b ∈ B` and `1 ≤ b ≤ a_(i+1) − a_i − 1` lie in `A + B`, lie strictly
between `a_i` and `a_(i+1)`, and number at least `σ(B) (a_(i+1) − a_i − 1)`. The gap lengths add up
to `n − A(n)`, and `A ⊆ A + B` because `0 ∈ B`. The hypothesis `0 ∈ A` provides the gap before `a₁`.

*Needs:* Mathlib `schnirelmannDensity_mul_le_card_filter`.

**Checks.**

- `n = 0`: both sides are `0`. `A = {0}`: the statement is `B(n) ≥ σ(B) n`.

### 1.2 Schnirelmann's inequality

Prove `schnirelmannDensity_add_sub_mul_le`: if `0 ∈ A` and `0 ∈ B`, then
`σ(A) + σ(B) − σ(A) σ(B) ≤ σ(A + B)`. Divide 1.1 by `n ≥ 1` and use `A(n) ≥ σ(A) n` and
`σ(B) ≤ 1`. Prove also the product form for a finite family, `one_sub_schnirelmannDensity_sum_le`:
for a finite set `s` of indices and sets `A i` with `0 ∈ A i` for `i ∈ s`,
`1 − σ(∑_{i ∈ s} A i) ≤ ∏_{i ∈ s} (1 − σ(A i))`. The induction uses that a sum of sets containing
`0` contains `0`. Source: Nathanson, *Additive number theory and the Dyson transform*, §2, p. 3;
Nathanson, *Additive Number Theory: The Classical Bases*, Theorems 7.5 and 7.6, pp. 193-195.

*Needs:* §1.1.

**Checks.**

- Empty family: the sum is `{0}`, of density `0`, and the statement is `1 ≤ 1`.
- `A = B` the set of odd numbers: `σ(A) + σ(B) − σ(A) σ(B) = 3/4`, while `A + B` consists of even
  numbers and has density `0`. The hypotheses on `0` cannot be dropped.
- `A = B = {0} ∪ {n : n ≡ 1 mod 3}`: `σ(A) = 1/3`, the inequality gives `5/9`, and
  `σ(A + B) = 2/3`.

### 1.3 Schnirelmann's basis theorem

Let `0 ∈ A`. Prove:

- `two_nsmul_eq_univ_of_half_le`: if `σ(A) ≥ 1/2`, then `2 • A = ℕ`. This is Mathlib's
  `add_eq_univ_of_one_le_schirelmannDensity_add_schnirelmannDensity` at `B = A`, kept as the base
  step of the next item and as a check that `2 • A` is `A + A`.
- `nsmul_eq_univ_of_one_sub_pow_le`: if `(1 − σ(A))^k ≤ 1/2` for a natural `k`, then
  `(2k) • A = ℕ`. By 1.2 the set `k • A` has density at least `1/2`; apply the first item to it.
- `exists_nsmul_eq_univ`: if `σ(A) > 0`, then `h • A = ℕ` for some natural `h`.

Source: Nathanson, *Additive number theory and the Dyson transform*, §2, pp. 3-4; Nathanson,
*Additive Number Theory: The Classical Bases*, Lemma 7.5, p. 193, and Theorem 7.7, p. 195.

*Needs:* §1.2; Mathlib `add_eq_univ_of_one_le_schirelmannDensity_add_schnirelmannDensity`,
`exists_pow_lt_of_lt_one`.

**Checks.**

- `A = ∅` or `A = {1}` has `0 ∉ A`, and `h • A` is never `ℕ`. `A = {0}` has `σ(A) = 0`.
- At `k = 0` the hypothesis of the second item is `1 ≤ 1/2`, which is false, as it must be since
  `0 • A ≠ ℕ`.
- The converse of the third item is false: the squares, with `0`, form a basis of order `4` by
  Mathlib's `Nat.sum_four_squares`, and their density is `0` because `A(n) ≤ √n`.

### Dependencies

Mathlib only.

## Layer 2: lower density and asymptotic bases

### 2.1 Consecutive elements

Prove `exists_consecutive_mem_nsmul`: if `0 ∈ A` and the only natural `d` dividing every element of
`A` is `1`, then there are natural `h` and `v` with `v ∈ h • A` and `v + 1 ∈ h • A`. The integers
`x − y` with `x, y ∈ h • A` for some common `h` form a subgroup of `ℤ`: for a sum of two such
differences add the two orders, and for a negative exchange `x` and `y`. It contains `A`, because
`0 ∈ A`, so its generator divides every element of `A`, and the subgroup is `ℤ`.

*Needs:* Mathlib `AddSubgroup.isAddCyclic`.

**Checks.**

- `A = {0, 2, 3}`: `h = 1`, `v = 2`. `A = {0, 2}`: every sum is even and the conclusion fails; here
  `d = 2` divides every element.
- `A = {0}`: every `d` divides `0`, the hypothesis fails, and so does the conclusion.

### 2.2 Sets that represent every large integer

Prove `exists_forall_ge_mem_nsmul`: let `0 ∈ A`, let `1` be the only natural number dividing every
element of `A`, and let some `k • A` have positive lower asymptotic density. Then there are `h` and
`N₁` such that every `n ≥ N₁` lies in `h • A`.

Take `h₀` and `v` from 2.1, and replace `h₀` by `max(h₀, k)`, which is allowed because `0 ∈ A` makes
`h • A` increase with `h`. The set `B = {b : b + v ∈ h₀ • A}` contains `0` and `1`, and its lower
asymptotic density is positive, since `B(n) ≥ (k • A)(n) − v`. By 0.2 and 1.3, `m • B = ℕ` for some
`m`. Hence every `n ≥ m v` lies in `(m h₀) • A`.

*Needs:* §§0.2, 1.3, 2.1.

**Checks.**

- The even numbers satisfy every hypothesis except the one on divisors, and the conclusion fails.
- The odd numbers satisfy every hypothesis except `0 ∈ A`, and `h • A` misses a parity class.
- `A = {0, 2, 3}` satisfies the hypotheses on `0` and on divisors. Every `k • A` is finite, and so
  the conclusion fails.
- The conclusion does not make `A` a basis: `A = ℕ ∖ {1}` gives `N₁ = 2`, and `1 ∉ h • A` for
  every `h`.

### Dependencies

Layers 0 and 1; Mathlib.

## Layer 3: Mann's theorem

### 3.1 Dyson's counting theorem

Prove `mul_le_card_sum_of_forall_le`: let `s` be a finite set of indices, `A i` sets with `0 ∈ A i`
for `i ∈ s`, `n` a natural number and `γ ≤ 1` a real number. If `∑_{i ∈ s} A i (m) ≥ γ m` for every
`m` with `1 ≤ m ≤ n`, then `(∑_{i ∈ s} A i)(n) ≥ γ n`.

The proof replaces two sets `A ℓ`, `A j` of the family by `A ℓ ∪ (T + a)` and `A j ∖ T`, with
`a ∈ A ℓ` and `T` the set of those `c ∈ A j` with `c ≤ n` for which `c + a ≤ n` implies
`c + a ∉ A ℓ`. The total
sumset up to `n` does not grow; for a suitable choice of `a` with `T` nonempty the hypothesis is
preserved; and `A j (n)` decreases, which gives an induction. Source: Nathanson, *Additive number
theory and the Dyson transform*, Theorem 4, p. 5, at `r = h`, proved in the sections that follow
it; the theorem is due to Dyson.

*Needs:* Mathlib `Finset.Ioc`, `Set.mem_finsetSum`.

**Checks.**

- `n = 0`: the conclusion is `0 ≥ 0`. Empty family and `n ≥ 1`: the hypothesis forces `γ ≤ 0`, and
  the conclusion is `0 ≥ γ n`.
- The bound `γ ≤ 1` cannot be dropped: for `A 1 = A 2 = ℕ` the hypothesis holds with `γ = 2`, and
  the sumset has only `n` elements in `{1, …, n}`.
- The hypothesis at the single point `m = n` does not suffice. For `A 1 = A 2 = {0, 2}` and `n = 2`
  it holds with `γ = 1`, and the sumset `{0, 2, 4}` has one element in `{1, 2}`.

### 3.2 Mann's `α + β` theorem

Prove `min_one_schnirelmannDensity_add_le`: if `0 ∈ A` and `0 ∈ B`, then
`min(1, σ(A) + σ(B)) ≤ σ(A + B)`. Prove the same for finite families,
`min_one_sum_schnirelmannDensity_le`: if `0 ∈ A i` for every `i` in a finite set `s`, then
`min(1, ∑_{i ∈ s} σ(A i)) ≤ σ(∑_{i ∈ s} A i)`. Apply 3.1 for each `n ≥ 1` with `γ` the minimum on
the left. Source: Nathanson, *Additive number theory and the Dyson transform*, Theorem 2, p. 4, for
two sets; the theorem is Mann's.

*Needs:* §3.1; Mathlib `schnirelmannDensity_mul_le_card_filter`, `le_schnirelmannDensity_iff`.

**Checks.**

- Empty family: the left side is `min(1, 0) = 0`, and the sumset `{0}` has density `0`.
- `A = B` the odd numbers: the left side is `1` and the right side is `0`.
- Equality: `A = B = {0} ∪ {n : n ≡ 1 mod 3}` has `σ(A) + σ(B) = 2/3 = σ(A + B)`.

### 3.3 The order of a basis

Prove `nsmul_eq_univ_of_one_le_mul`: if `0 ∈ A` and `h σ(A) ≥ 1` for a natural `h`, then
`h • A = ℕ`. Prove that this is sharp, `modEq_one_basis_sharp`: for `m ≥ 1` the set
`A = {0} ∪ {n : n ≡ 1 mod m}` has `σ(A) = 1/m` and `m • A = ℕ`, and `m ∉ h • A` for every `h < m`.
For the last claim, a sum of `h` elements of which `j ≤ h < m` are not `0` is congruent to `j`
modulo `m`. It can equal `m` only if `j = 0`, and then it is `0`.

*Needs:* §3.2; Mathlib `schnirelmannDensity_setOfPred_modeq_one`, `schnirelmannDensity_insert_zero`,
`schnirelmannDensity_eq_one_iff_of_zero_mem`.

**Checks.**

- `h = 0`: the hypothesis `0 ≥ 1` is false.
- `m = 1`: `A = ℕ`, and the last claim is `1 ∉ 0 • A = {0}`.
- For `σ(A) = 1/3` the second item of 1.3 needs `(2/3)^k ≤ 1/2`, so `k = 2` and order `4`; 3.3 gives
  order `3`.

### 3.4 Mann's fundamental theorem

Prove `mul_le_card_add_of_forall_notMem`: let `0 ∈ A`, `0 ∈ B`, `C = A + B`, `n` a natural number
and `γ ≤ 1` real. If `A(m) + B(m) ≥ γ m` for every `m` with `1 ≤ m ≤ n` and `m ∉ C`, then
`C(n) ≥ γ n`. This is the statement that either `C(n) = n`, or `C(n)/n` is at least the minimum of
`(A(m) + B(m))/m` over the integers `m ≤ n` missing from `C`: at a missing `m` one has
`A(m) + B(m) ≤ m − 1`, so that minimum is below `1`. Source: Nathanson, *Additive number theory and
the Dyson transform*, Theorem 1, p. 4; the original is Mann's paper, and a simplified proof is in the
paper of Artin and Scherk.

*Needs:* Mathlib `Finset.Ioc`, `Set.mem_add`.

**Checks.**

- `A = {0, 1}`, `B = {0, 1, 4}`, `n = 5`: `C` contains `0, 1, 2, 4, 5`, and `3` is the only missing
  integer. The theorem gives `C(5)/5 ≥ 2/3`, and the value is `4/5`. At `m = 5` the quotient
  `(A(m) + B(m))/m` is `3/5`, so 3.1 gives only `3/5`.
- If no integer up to `n` is missing, the hypothesis is empty, `C(n) = n`, and the conclusion is
  `n ≥ γ n`.
- `A = B = {0}`: the hypothesis at `m = 1` forces `γ ≤ 0` when `n ≥ 1`.

### Dependencies

Mathlib only.

## Layer 4: sums of boundedly many primes

### 4.1 The number of representations as a sum of two primes

Define `primePairCount n = r(n)` as in the Conventions. Basic facts: `r(n) = 0` for `n < 4`;
`r(n) > 0` if and only if `n` is a sum of two primes; and `r(n) ≤ 2` for odd `n`, because one of the
two primes is then `2`. Prove `primePairCount_le`: there is `C` such that for all natural `N ≥ 2`
and `n ≤ N`,

`r(n) ≤ C · N / (log N)² · ∏_{p ∣ n, p ≠ 2} (p − 1)/(p − 2)`,

the product over the odd primes dividing `n`, empty for `n = 0`. For even `n ≥ 4` this is the second
part of `SieveApplications.twin_goldbach_upper`, together with the fact that `n/(log n)²` is at most
a constant times `N/(log N)²` for `4 ≤ n ≤ N`. For the remaining `n` the left side is at most `2`,
the product is at least `1`, and `N/(log N)²` is bounded below by a positive constant on `N ≥ 2`.

*Needs:* SieveMethodsAndPrimePatterns §1.6.

**Checks.**

- `r(4) = 1`, `r(5) = 2`, `r(6) = 1`, `r(8) = 2`, `r(10) = 3`, `r(11) = 0`.
- At `n = 0` Mathlib's `Nat.primeFactors 0` is empty, the product is `1`, and the statement is
  `0 ≤ C · N/(log N)²`. At `N = 1` the factor `log N` vanishes, which is why `N ≥ 2` is assumed.
- The product is not bounded in `n`: at `n` the product of the odd primes up to `y` it is of the
  size of `log y`. This is why 4.3 needs 4.2.

### 4.2 A mean value of multiplicative functions

Prove `sum_prod_primeFactors_one_add_le`: let `a(p) ≥ 0` for every prime `p`, with `∑_p a(p)/p`
convergent. Then for every natural `N`,

`∑_{n = 1}^{N} ∏_{p ∣ n} (1 + a(p)) ≤ N · exp(∑_p a(p)/p)`.

Expand the product as the sum of `∏_{p ∣ d} a(p)` over the squarefree divisors `d` of `n`, exchange
the sums, bound the number of multiples of `d` up to `N` by `N/d`, and bound the resulting sum by
`∏_{p ≤ N} (1 + a(p)/p)`.

*Needs:* Mathlib `Nat.primeFactors`, `Finset.prod_one_add`, `Real.add_one_le_exp`.

**Checks.**

- `a = 0`: both sides are `N`. `N = 0`: both sides are `0`.
- `a(2) = 1` and `a(p) = 0` for `p > 2`, with `N = 2`: the left side is `3` and the right side
  is `2 √e ≈ 3.30`.

### 4.3 The second moment

Prove `sum_primePairCount_sq_le`: there is `C` with
`∑_{n = 1}^{N} r(n)² ≤ C N³/(log N)⁴` for every natural `N ≥ 2`. Square 4.1 and apply 4.2 with
`a(2) = 0` and `1 + a(p) = ((p − 1)/(p − 2))²` for `p > 2`, that is `a(p) = (2p − 3)/(p − 2)²`,
for which `∑_p a(p)/p` converges by comparison with `∑ 1/p²`. Source: Nathanson, *Additive Number
Theory: The Classical Bases*, Lemma 7.7, p. 196.

*Needs:* §§4.1, 4.2; Mathlib `Real.summable_one_div_nat_pow`.

**Checks.**

- `a(3) = 3`, matching `((3 − 1)/(3 − 2))² = 4`.
- The sum up to `N = 5` is `1 + 4 = 5`, from `r(4) = 1` and `r(5) = 2`.

### 4.4 Sums of two primes have positive lower density

Prove `exists_mul_le_card_add_self`: let `Q` be a set of primes, `c > 0` and `N₀` with
`Q(x) ≥ c x / log x` for every natural `x ≥ N₀`. Then `Q + Q` has positive lower asymptotic density.

Let `R(n)` be the number of `q ∈ Q` with `n − q ∈ Q`, so `R(n) ≤ r(n)`. The pairs of elements of `Q`
up to `N/2` give `∑_{n ≤ N} R(n) ≥ Q(⌊N/2⌋)² ≥ c' N²/(log N)²` for large `N`. By Cauchy-Schwarz
`(∑_{n ≤ N} R(n))²` is at most `(Q + Q)(N) · ∑_{n ≤ N} r(n)²`, and 4.3 gives the claim. Source:
Nathanson, *Additive Number Theory: The Classical Bases*, Theorem 7.8, p. 197, for all primes, and
the first step of the proof of Theorem 7.10, p. 198, for a dense set of primes.

*Needs:* §4.3; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

**Checks.**

- The set of all primes satisfies the hypothesis with `c = log 2` and `N₀ = 4`, by Mathlib's
  `Chebyshev.pi_ge_of_four_le`.
- A finite `Q`, for example `Q = {2}`, satisfies the hypothesis for no `c > 0`, and `Q + Q` is then
  finite.

### 4.5 Dense sets of primes

Prove `exists_forall_ge_mem_nsmul_insert_zero`: for `Q` as in 4.4 there are `h` and `N₁` such that
every `n ≥ N₁` lies in `h • (insert 0 Q)`, that is, is a sum of at most `h` elements of `Q`. Apply
2.2 to `A = insert 0 Q` with `k = 2`. The set `2 • A` contains `Q + Q`, and the hypothesis makes `Q`
infinite, so `A` contains two distinct primes and only `1` divides every element of `A`. Source:
Nathanson, *Additive Number Theory: The Classical Bases*, Theorem 7.10, p. 198, with the hypothesis
in the form `Q(x) > θ π(x)` for large `x`, equivalent to the one here by Chebyshev's bounds. The
notes to that chapter, p. 208, attribute the theorem to Nathanson's 1987 paper.

*Needs:* §§0.1, 2.2, 4.4.

**Checks.**

- Adjoining `0` cannot be avoided: for `Q` the odd primes, every element of `h • Q` has the parity
  of `h`.
- `N₁` cannot be replaced by a fixed integer valid for all `Q`: the primes above `y` satisfy the
  hypothesis for every `y`, and no integer `n` with `1 ≤ n ≤ y` is a sum of them.

### 4.6 Schnirelmann's theorem

Prove `schnirelmannDensity_zero_one_primes_add_primes_pos`: the set consisting of `0`, `1` and the
sums of two primes has positive Schnirelmann density. It contains `1`, so this is 4.4 for the set of
all primes together with 0.2.

Prove `exists_card_primes_sum_eq`: there is a natural `H` such that every natural `n ≥ 2` is the sum
of a multiset of at most `H` primes. For `n ≥ N₁` this is 4.5 for the set of all primes, read
through 0.1. For `2 ≤ n < N₁` write `n` as a sum of copies of `2` and at most one `3`, which uses at
most `n/2` primes; so `H = max(h, N₁)` works. The proof yields no useful value of `H`, and none is
asked for. Source: Nathanson, *Additive Number Theory: The Classical Bases*, Theorems 7.8 and 7.9,
p. 197; the theorem on primes is stated in Nathanson, *Additive number theory and the Dyson
transform*, §2, p. 2.

*Needs:* §§0.1, 0.2, 4.4, 4.5; Mathlib `Chebyshev.pi_ge_of_four_le`.

**Checks.**

- `n = 1` is a sum of no multiset of primes, and `n = 0` is the empty sum; the range `n ≥ 2` is
  exactly right for nonempty sums.
- The density in the first statement is at most `1/3`, because `2` and `3` are missing from the set.
- The set of primes itself, with or without `0`, has Schnirelmann density `0`, since `1` is not
  prime; 1.3 does not apply to it directly.

### Dependencies

§4.1 uses SieveMethodsAndPrimePatterns §1.6. §4.5 uses §§0.1 and 2.2, and §4.6 uses §§0.1 and 0.2.

## Downstream consumers

None at present.

## Scope and ownership

This roadmap owns the statements above: Schnirelmann's inequality and his basis theorem; the passage
from positive lower asymptotic density to `h • A` containing every large integer; Dyson's counting
theorem at full rank, Mann's `α + β` theorem, Mann's fundamental theorem and the sharp orders at
density `1/m`; the mean value 4.2; the second moment of `r(n)`; and the theorems 4.4 to 4.6 on
primes.

Already in Mathlib and therefore not targets: the density `schnirelmannDensity` with its elementary
properties, its values on finite sets and residue classes modulo `m` containing `1`, and
`A + B = ℕ` for sets containing `0` whose densities add up to at least `1`; the Cauchy-Davenport
theorem; Chebyshev's lower bound for the number of primes.

Left to other roadmaps:

- SieveMethodsAndPrimePatterns owns every sieve and the upper bound for `r(n)` at even `n`. Section
  4.1 only transfers that bound to a form uniform in `n ≤ N`.
- CircleMethodThreePrimes owns the three-primes theorem. Schnirelmann's theorem 4.6 also follows
  from it: a large even integer is `3` plus a large odd integer, and small integers are
  handled as in 4.6. The route here needs only an upper-bound sieve and Chebyshev's bound, and
  applies to every dense set `Q` of primes in 4.5, which the three-primes theorem does not cover.
- PolynomialMethodInCombinatorics owns sums of distinct elements modulo a prime, and
  AlmostPeriodicityAndBohrSets the structure of sets of small doubling. Neither concerns densities
  on `ℕ`.

Not treated here: Dyson's theorem for sums of fewer sets than the family has; Kneser's theorems on
lower asymptotic density and on finite sets in abelian groups; essential components and the theorems
of Erdős and Plünnecke on adding a basis; Waring's problem; numerical values of `H`; and the binary
Goldbach problem.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/Schnirelmann.lean`: `schnirelmannDensity`, `le_schnirelmannDensity_iff`
  (`x ≤ σ(A)` if and only if `x ≤ A(n)/n` for every `n > 0`),
  `schnirelmannDensity_mul_le_card_filter` (`σ(A) n ≤ A(n)` for every `n`),
  `schnirelmannDensity_eq_zero_of_one_notMem`, `schnirelmannDensity_eq_one_iff_of_zero_mem` (for
  `0 ∈ A`, `σ(A) = 1` if and only if `A = ℕ`), `schnirelmannDensity_insert_zero`,
  `schnirelmannDensity_setOfPred_modeq_one` (`σ({n : n ≡ 1 mod m}) = 1/m`), and
  `add_eq_univ_of_one_le_schirelmannDensity_add_schnirelmannDensity`, spelled as here (if `0 ∈ A`,
  `0 ∈ B` and `σ(A) + σ(B) ≥ 1`, then `A + B = ℕ`).
- Pointwise operations on sets: `Set.mem_add`, `Set.mem_nsmul`, `Set.mem_finsetSum`,
  `Set.nsmul_subset_nsmul_right`.
- `AddSubgroup.isAddCyclic` (a subgroup of a cyclic additive group is cyclic, applied to `ℤ`), `exists_pow_lt_of_lt_one`,
  `Real.add_one_le_exp`, `Real.summable_one_div_nat_pow`, `Finset.prod_one_add`,
  `Finset.sum_mul_sq_le_sq_mul_sq` (the Cauchy-Schwarz inequality), `Nat.primeFactors`.
- `Mathlib/NumberTheory/Chebyshev.lean`: `Chebyshev.pi_ge_of_four_le`
  (`n log 2 / log n ≤ π(n)` for `n ≥ 4`).
- Cited in Checks only: `Nat.sum_four_squares`.

### From TauCetiRoadmap.SieveMethodsAndPrimePatterns

- `SieveApplications.twin_goldbach_upper` (§1.6), second part: there is an absolute `C > 0` such that
  for every even `N ≥ 4` the number of `p` with `2 ≤ p ≤ N − 2` and `p`, `N − p` prime is at most
  `C · N/(log N)² · ∏ (p − 1)/(p − 2)`, the product over the odd primes `p` dividing `N`. Used in
  4.1. The first part, on twin primes, is not used.

## Prior work

- [github.com/sthubbar/goldbach-lean](https://github.com/sthubbar/goldbach-lean), under the Apache
  License 2.0, contains AI-written Lean 4 proofs of Schnirelmann's theorem on primes, in
  `entries/schnirelmann1933`, and of Mann's theorem, in `entries/mann1942`. It is a cited source,
  not the specification.
- Mathlib pull request 38077, "feat(Combinatorics/Schnirelmann): prove Mann's theorem", proposes a
  proof of Mann's theorem. It is not a supplier: the targets are 3.2 and 3.3 as stated here. If it
  is merged, the names here will be aligned with Mathlib's.

## References

- M. B. Nathanson, *Additive number theory and the Dyson transform*, arXiv:2407.12253, version 4
  (theorem numbers and pages above are those of this version): §2, pp. 2-4 (the density, the order
  `2` at density `1/2`, Schnirelmann's inequality), Theorem 1, p. 4 (Mann's fundamental theorem),
  Theorem 2, p. 4 (Mann's theorem), Theorem 4, p. 5 (Dyson's theorem).
- M. B. Nathanson, *Additive Number Theory: The Classical Bases*, Graduate Texts in Mathematics 164,
  Springer, 1996: Section 7.4, pp. 191-195 (the density, Schnirelmann's inequality, the basis
  theorem), and Section 7.5, pp. 195-199 (sums of primes, dense sets of primes).
- L. Schnirelmann, *Über additive Eigenschaften von Zahlen*, Mathematische Annalen 107 (1933),
  649-690.
- H. B. Mann, *A proof of the fundamental theorem on the density of sums of sets of positive
  integers*, Annals of Mathematics 43 (1942), 523-527.
- E. Artin and P. Scherk, *On the sum of two sets of integers*, Annals of Mathematics 44 (1943),
  138-142.
- F. J. Dyson, *A theorem on the densities of sets of integers*, Journal of the London Mathematical
  Society 20 (1945), 8-14.
- M. B. Nathanson, *A generalization of the Goldbach-Shnirel'man theorem*, American Mathematical
  Monthly 94 (1987), 768-771: the origin of 4.5, cited through the book above.
