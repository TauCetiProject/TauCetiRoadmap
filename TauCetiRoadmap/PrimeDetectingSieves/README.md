# Roadmap: prime-detecting sieves

**Summary.** This roadmap develops the sieve method that detects primes in a set `𝒜` of integers by
comparing it with a set `ℬ` whose primes are understood, using two kinds of arithmetic information:
sums over multiples with one free variable (Type I) and bilinear sums with both variables in a
prescribed range (Type II). Its objects are the sifted sum `S(w; d, z) = ∑ w(dn)` over the `n` all
of whose prime factors are at least `z`, for a finitely supported weight `w`; Buchstab's identity,
which moves the sifting level `z`; Heath-Brown's identity, which writes the von Mangoldt function
as a combination of convolutions with short Möbius factors; and the Buchstab function `ω`, the
continuous solution of `(uω(u))′ = ω(u − 1)` with `ω(u) = 1/u` on `[1, 2]`, which governs the number
of integers free of small prime factors.

The headline theorems are these. Heath-Brown's identity: for `K ≥ 1` and `1 ≤ n ≤ z^K`,
`Λ(n) = ∑_{j=1}^{K} (−1)^{j−1} C(K, j) ∑ μ(m₁)⋯μ(m_j) log n₁` over the factorisations
`n = m₁⋯m_j n₁⋯n_j` with every `m_i ≤ z`. De Bruijn's count of rough numbers: the number of
`n ≤ x` with no prime factor below `y` is `ω(log x/log y) x/log y − y/log y + O(x/(log y)²)`
uniformly for `2 ≤ y ≤ x`. Harman's fundamental theorem: if `w` satisfies a Type I bound `Y` for
moduli up to `U` and a Type II bound `Y` for one variable in `(U, V]`, with arbitrary bounded
coefficients, then `|∑_r c_r S(w; r, V/U)| ≤ K(4Y log(2x) + 5W)` for 1-bounded coefficients `c_r`
supported on `r ≤ U` such that every `m ≤ x` has at most `K` divisors in their support, where `W`
bounds `|w|` on its support `[1, x]`. The asymptotic comparison theorem: for a family of weights
`w = a − ρ·1` with a Type I estimate of level `X^γ` and Type II estimates for integers with a
prescribed pattern of prime factors having a subproduct in `[X^{θ₁}, X^{θ₂}]`, every Buchstab term
`S(w; p₁⋯p_ℓ, z)` whose variables lie in the ranges reached by these estimates is `o(M/log X)` on
average over prime tuples in a polytope; consequently the primes weighted by `a` have the expected
count when the Type II interval contains `[1/3, 1/2]` in its interior and `γ > 2/3`, and, for any
Buchstab decomposition of `S(w; 1, X^{1/2})` whose remaining terms enter with a positive sign and
are discarded, are bounded below by the expected count times one minus the sum of the integrals of
`ω` over the regions of the discarded terms.

SieveMethodsAndPrimePatterns supplies Brun's fundamental estimate, used for the small primes, and
owns Vaughan's identity. AnalyticNumberTheoryPartI supplies the prime number theorem with a
logarithmic saving and Mertens's theorems, used to count rough numbers and to evaluate sums over
prime tuples. DigitalFunctionsAndPrimes consumes the asymptotic comparison theorem and the Buchstab
integrals for the primes with a missing decimal digit. Mathlib supplies arithmetic functions and
Dirichlet convolution.

Layer 0 builds sifted sums, Buchstab's identity and Heath-Brown's identity. Layer 1 builds the
Buchstab function, counts rough numbers and evaluates sums over prime tuples as integrals. Layer 2
proves Harman's fundamental theorem for bilinear information. Layer 3 proves the asymptotic
comparison theorem for prime-factorisation patterns and its consequences for primes.

## Conventions

1. **Weights.** A weight is a function `w : ℕ → ℂ` (real-valued in Layer 3) with finite support and
   `w(0) = 0`; in Lean it is a `ℕ →₀ ℂ`. "Supported in `[1, x]`" means `w(n) = 0` unless
   `1 ≤ n ≤ x`. Every sum over `n` without a stated range is over the support and is finite.
2. **Rough numbers.** For a real `z`, a natural number `n` is *`z`-rough* (`IsRough z n`) if
   `n ≥ 1` and every prime `p` dividing `n` satisfies `p ≥ z`. The number `1` is `z`-rough for every
   `z`, and every `n ≥ 1` is `z`-rough for `z ≤ 2`. This is not Mathlib's `Nat.roughNumbersUpTo`,
   which collects the numbers that are not smooth, that is, that have at least one large prime
   factor (§0.1, Checks).
3. **Sifted sums.** `S(w; d, z) = ∑ w(dn)` over the `z`-rough `n`, for `d ≥ 1`. For a finite set
   `𝒜` of positive integers and `w = 1_𝒜` this is the number of `a ∈ 𝒜` divisible by `d` with `a/d`
   `z`-rough, written `S(𝒜_d, z)` in the literature. Sources that sift by `p > z` or by
   `gcd(n, ∏_{p≤z} p) = 1` differ from this convention only at `p = z`; the identities of Layer 0
   are exact in the convention here.
4. **Sequences.** A sequence `a : ℕ → ℂ` is *1-bounded* if `|a(n)| ≤ 1` for all `n`. Type I and
   Type II information is always a hypothesis written out as an inequality quantified over all
   1-bounded sequences; no predicate is introduced for it in Layer 2.
5. **Primes.** `p`, `q` and `p_j` denote primes. `Λ` is Mathlib's `ArithmeticFunction.vonMangoldt`,
   `μ` is `ArithmeticFunction.moebius`, `ζ` is `ArithmeticFunction.zeta`, and `log` is
   `ArithmeticFunction.log`; products of arithmetic functions are Dirichlet convolutions.
6. **Uniformity.** A bound uniform in parameters is stated with its constants quantified before
   those parameters. Layer 3 concerns families indexed by a type `ι` with a filter `𝓁`; `o(·)` and
   "eventually" there refer to `𝓁`, and a statement "`f = o(g)` for every polytope" allows the rate
   to depend on the polytope.
7. **Polytopes.** A *closed convex polytope* in `ℝ^ℓ` is a bounded set defined by finitely many
   non-strict affine inequalities. `𝒬_ℓ(η) = {e ∈ ℝ^ℓ : η ≤ e₁ ≤ ⋯ ≤ e_ℓ, e₁ + ⋯ + e_ℓ = 1}`.
8. **Names.** The declarations of [`Suggested.lean`](Suggested.lean) live in
   `TauCetiRoadmap.PrimeDetectingSieves`. That file declares the definitions and the headline
   theorems; the other targets are stated here in prose, without Lean names. The suggested home
   in Tau Ceti is `TauCeti/NumberTheory/PrimeDetectingSieve/`.

## Layer 0: sifted sums and combinatorial identities

### 0.1 Rough numbers and sifted sums

Define `siftedSum w d z = S(w; d, z)` as in Conventions 2 and 3: the sum of `w(m)` over the `m ≠ 0`
in the support of `w` with `d ∣ m` and `m/d` `z`-rough. Prove:

- `S(w; d, z)` is linear in `w`, and `S(w; d, z) = S(w_d; 1, z)` for `w_d(n) = w(dn)`.
- `S(w; d, z) = ∑_n w(dn)` for `z ≤ 2`, and `S(w; d, z) = w(d)` when `w` is supported in `[1, x]`
  and `dz > x`.
- Monotonicity: for `w ≥ 0` and `z₁ ≤ z₂`, `S(w; d, z₂) ≤ S(w; d, z₁)`.
- Legendre's identity (`siftedSum_eq_sum_moebius`): `S(w; d, z) = ∑_{e ∣ P(z)} μ(e) ∑_n w(den)`,
  where `P(z)` is the product of the primes `p < z`.
- Primes: if `w` is supported in `[1, x]` and `z > √x`, then
  `S(w; 1, z) = w(1) + ∑_{p ≥ z} w(p)`, the sum over primes.

*Needs:* Mathlib `Finsupp`, `Nat.Prime`, `ArithmeticFunction.moebius`, `Nat.primesBelow`.

**Checks.**

- For `w = 1_{[1,30]}`: `S(w; 1, 2) = 30`, `S(w; 1, 3) = 15`, `S(w; 1, 5) = 10`, and
  `S(w; 1, 6) = 8`, from `n = 1, 7, 11, 13, 17, 19, 23, 29`.
- The number `6` is not `3`-rough, since `2 ∣ 6`, but `6 ∈ Nat.roughNumbersUpTo 6 3`, since `6` is
  not `3`-smooth; and `1` is `3`-rough but `3`-smooth. So `Nat.roughNumbersUpTo 10 3` is
  `{3, 5, 6, 7, 9, 10}`, with `6` elements, while the `3`-rough `n ≤ 10` are `1, 3, 5, 7, 9`: a
  sifted sum defined with Mathlib's set would give `S(1_{[1,10]}; 1, 3) = 6` in place of `5`.
- `S(1_{[1,30]}; 5, 5) = 2`, from `5·1` and `5·5`; with the convention `p > z` it would be `1`.

### 0.2 Buchstab's identity

Prove `siftedSum_buchstab`: for `d ≥ 1` and reals `z₁ ≤ z₂`,
`S(w; d, z₂) = S(w; d, z₁) − ∑_{z₁ ≤ p < z₂} S(w; dp, p)`, the sum over primes. Route: a `z₁`-rough
`n` that is not `z₂`-rough has least prime factor `p ∈ [z₁, z₂)`, and `n/p` is `p`-rough.

Prove the iterated form: for `k ≥ 1`,
`S(w; d, z₂) = ∑_{j=0}^{k−1} (−1)^j ∑ S(w; dp₁⋯p_j, z₁) + (−1)^k ∑ S(w; dp₁⋯p_k, p_k)`, where the
`j`-th inner sum is over the primes `z₂ > p₁ > ⋯ > p_j ≥ z₁` and the last over
`z₂ > p₁ > ⋯ > p_k ≥ z₁`. Route: apply the one-step identity to `S(w; dp₁⋯p_i, p_i)` with the
levels `z₁ ≤ p_i`.

*Needs:* §0.1.

**Checks.**

- `w = 1_{[1,30]}`, `d = 1`, `z₁ = 2`, `z₂ = 6`: `8 = 30 − S(w; 2, 2) − S(w; 3, 3) − S(w; 5, 5)
  = 30 − 15 − 5 − 2`. Here `S(w; 3, 3)` counts `3n ≤ 30` with `n` odd, including `n = 3, 9`; an
  identity with `S(w; dp, p)` sifted by `q > p` would count `3` such `n` and fail.

### 0.3 Heath-Brown's identity

For a natural number `z` let `μ_z` (`truncMoebius z`) be the arithmetic function with
`μ_z(n) = μ(n)` for `n ≤ z` and `0` otherwise. Prove `heathBrown_identity`: for natural numbers
`K ≥ 1`, `z` and `1 ≤ n ≤ z^K`,

```text
Λ(n) = ∑_{j=1}^{K} (−1)^{j−1} C(K, j) (μ_z^{*j} * ζ^{*(j−1)} * log)(n),
```

that is, `Λ(n)` is the alternating sum over `j` of `C(K, j)` times the sum of
`μ(m₁)⋯μ(m_j) log n₁` over the ordered factorisations `n = m₁⋯m_j n₁⋯n_j` with every `m_i ≤ z`.
Route: `ζ * μ_z − 1` vanishes at every `n ≤ z`, so its `K`-th convolution power vanishes at every
`n ≤ z^K`; expand `(Λ) * (1 − ζ * μ_z)^{*K}` by the binomial theorem and use `Λ * ζ = log`
(Heath-Brown 1982, Lemma 1; Iwaniec–Kowalski, Proposition 13.3).

Prove the companion for the Möbius function: for `1 ≤ n ≤ z^K`,
`μ(n) = ∑_{j=1}^{K} (−1)^{j−1} C(K, j) (μ_z^{*j} * ζ^{*(j−1)})(n)`, by the same expansion applied
to `μ * (1 − ζ * μ_z)^{*K}`.

*Needs:* Mathlib `ArithmeticFunction.vonMangoldt_mul_zeta`, `ArithmeticFunction.coe_zeta_mul_coe_moebius`,
`add_pow`.

**Checks.**

- `K = 1`: the identity is `Λ = μ * log` at `n ≤ z`, where `μ_z` and `μ` agree on the divisors of
  `n`.
- `K = 2`, `z = 2`, `n = 4`: the `j = 1` term is `2(log 4 − log 2) = 2 log 2`, the `j = 2` term is
  `−log 2`, and `Λ(4) = log 2`.
- A bound on `n` is needed: for `K = 1` and `z = 1` the right side is `(μ₁ * log)(n) = log n`,
  which is `Λ(1)` at `n = 1 = z^K` but is `log 6 ≠ 0 = Λ(6)` at `n = 6`.

### Dependencies

Mathlib only.

## Layer 1: the Buchstab function and rough numbers

### 1.1 The Buchstab function

Define `buchstab` by the method of steps: put `ω₀ = 0` and, for `k ≥ 0`, `ω_{k+1}(u) = 0` for
`u < 1` and `ω_{k+1}(u) = (1 + ∫₁^{u−1} ω_k(t) dt)/u` for `u ≥ 1`, and set `ω(u) = 0` for `u < 1`
and `ω(u) = ω_{⌈u⌉}(u)` for `u ≥ 1`; the iterate `ω_k` agrees with `ω_{k+1}` on `(−∞, k + 1)`. Prove that `ω` is the unique function
`ℝ → ℝ` with `ω(u) = 0` for `u < 1`, continuous on `[1, ∞)`, and satisfying
`u ω(u) = 1 + ∫₁^{u−1} ω(t) dt` for every `u ≥ 1`
(`eq_buchstab_iff`). For `1 ≤ u ≤ 2` the integral runs backwards
over a set where `ω` vanishes off the point `1`, so it is `0`. Prove (Tenenbaum, Chapter III.6;
Fan 2023, Section 1, which records the delay equation, the values on `[1, 2]`, the bounds
`1/2 ≤ ω ≤ 1` and the maximum `0.5671432…` of `ω` on `[2, ∞)`, attained at `u = 2.7632228…`):

- `ω(u) = 1/u` for `1 ≤ u ≤ 2`, and `ω(u) = (1 + log(u − 1))/u` for `2 ≤ u ≤ 3`.
- `ω` is differentiable at every `u > 2`, with `(u ω(u))′ = ω(u − 1)`, that is,
  `u ω′(u) = ω(u − 1) − ω(u)`.
- `1/2 ≤ ω(u) ≤ 1` for every `u ≥ 1`.
- The maximum principle: for `u ≥ 2`, `sup_{[u, u+1]} ω ≤ sup_{[u−1, u]} ω` and
  `inf_{[u, u+1]} ω ≥ inf_{[u−1, u]} ω`. Route: at a first point of `[u, u+1]` where `ω` exceeds
  its supremum over the preceding unit interval, the differential equation gives `ω′ < 0`.
- `buchstab_le_of_three_le`: `ω(u) ≤ ω(3) = (1 + log 2)/3` for every `u ≥ 3`. Route: on `[3, 4]`,
  `u ω(u) = 3ω(3) + ∫₂^{u−1} ω`, and `∫₂^s ω ≤ (s − 2) ω(3)` for `2 ≤ s ≤ 3`, because
  `s ↦ ∫₂^s ω − (s − 2)ω(3)` vanishes at `2`, first decreases and then increases (`ω` is unimodal
  on `[2, 3]` with `ω(2) < ω(3)`), and is negative at `3` since `∫₂³ ω < ω(3)`; then apply the
  maximum principle.

*Needs:* Mathlib interval integrals.

**Checks.**

- `ω(1) = 1`, `ω(2) = 1/2`, `ω(3) = (1 + log 2)/3 ≈ 0.56438`, and `ω(4) ≈ 0.56146`.
- `∫₂³ ω(t) dt = 4ω(4) − 3ω(3) ≈ 0.5527`, which is less than `ω(3)`.
- `ω` is not monotone: its maximum on `[2, 3]` is at `u = 1 + e^{W}` with `W e^{W} = 1`,
  `u ≈ 2.763`, where `ω ≈ 0.5671 > ω(3)`. The bound `ω(u) ≤ ω(3)` is false on `(2.57, 3)`.
- `ω` is not the Dickman function `ρ` of AnalyticNumberTheoryPartI §3.21, which has `ρ = 1` on
  `[0, 1]`, satisfies `uρ′(u) = −ρ(u − 1)` and tends to `0`.

### 1.2 Counting rough numbers

`Φ(x, y)` is `roughCount x y` of ExplicitCharacterSumsAndSieves §6.4: the number of `1 ≤ n ≤ x`
with no prime factor `p ≤ y`. It sifts by `p > y`, unlike Conventions 2 and 3; the count in the
convention of this roadmap is `S(1_{[1,x]}; 1, y)`, and the two differ only when `y` is a prime,
by the number of `y`-rough `m ≤ x/y`, so that

```text
0 ≤ S(1_{[1,x]}; 1, y) − Φ(x, y) ≤ x/y        (x ≥ 1, y ≥ 2).
```

For reals `y ≥ 2` and `u ≥ 1` put `μ_y(u) = ∫₁^u y^{t−u} ω(t) dt` (`buchstabMu y u`). Prove:

- `roughCount_sub_mu_le` (de Bruijn's estimate): there is an absolute constant `C` such that
  `|Φ(x, y) − μ_y(u) x| ≤ C x/(log y)³` for all reals `2 ≤ y ≤ x`, with `u = log x/log y`.
- Integration by parts: `μ_y(u) log y = ω(u) − y^{1−u} − ∫₁^u y^{t−u} ω′(t) dt` for `u ≥ 1`,
  where `ω′` is the derivative of `ω` off the points `1` and `2` (§1.1); and `|ω′(t)| ≤ 1` for
  `t > 1`, `t ≠ 2`.
  Route: integrate by parts on `[1, 2]` and on `[2, u]`, `ω` being continuous on `[1, ∞)` and `C¹`
  on `[1, 2]` and on `[2, ∞)`; `|ω′| ≤ 1` on `(1, 2)` from `ω = 1/u`, and on `(2, ∞)` from
  `u ω′(u) = ω(u − 1) − ω(u)` and `0 ≤ ω ≤ 1`.
- `roughCount_asymptotic`: there is an absolute constant `C` such that for all reals `2 ≤ y ≤ x`,

  ```text
  | Φ(x, y) − ω(u) x/log y + y/log y | ≤ C x/(log y)²,
  ```

  and the same holds for `S(1_{[1,x]}; 1, y)` in place of `Φ(x, y)`. Route: the two items above,
  `y^{1−u} x = y`, `∫₁^u y^{t−u} dt ≤ 1/log y`, and `x/y ≤ 2x/(log y)²` for the second form.

Route for de Bruijn's estimate (de Bruijn 1950; Fan 2023, Section 3, which carries out de Bruijn's
argument for a general error function `R` and makes every constant explicit). Fan's argument
assumes, for `z ≥ y₀`, `|π(z) − li(z)| ≤ z R(z)/log z` and
`∫_z^∞ |π(t) − li(t)| t^{−2} dt ≤ C₀ R(z)` (Fan 2023, (1.4) and (1.5)), with `R` positive,
decreasing, `R(z) ≫ 1/z` and `R(z) → 0`, and gives `|Φ(x, y) − μ_y(u) x| ≪ x R(y)/log y`
uniformly for `x ≥ y ≥ y₀` (Fan 2023, equation (1.6) and Section 3). Take `R(z) = (log z)^{−2}`,
which the prime number theorem with error `O(z (log z)^{−4})` provides for `z ≥ y₀` with `y₀`
large; the second assumption then follows from the first with `C₀ = 1/2`, since
`∫_z^∞ dt/(t (log t)³) = 1/(2 (log z)²)`. The range `2 ≤ y < y₀` is covered by
`Φ(x, y) ≤ x` and `μ_y(u) ≤ 1/log y`. In Fan's Corollary 1.2 the same argument with the
de la Vallée Poussin error term gives
`|Φ(x, y) − μ_y(u) x| < 4.434084 x (log y)^{−3/4} exp(−(log y/6.315)^{1/2})` uniformly for
`x ≥ y ≥ 2`, which is a stronger form of the first item.
The steps: with `Q(y) = ∏_{p≤y} (1 − 1/p)`, the prime number theorem and Mertens's third theorem
give `Q(z) log z/(Q(y) log y) = 1 + O(R(y))` for `z ≥ y ≥ y₀` and
`Q(y) = e^{−γ}(1 + O(R(y)))/log y` (Fan 2023, (3.3) to (3.6)). Put `ψ(x, y) = Φ(x, y)/(x Q(y))`
and `λ(x, y) = e^γ μ_y(u) log y`. For `1 ≤ u ≤ 2`, `Φ(x, y) = π(x) − π(y) + 1` and
`μ_y(u) x = li(x) − li(y)`, so `|ψ − λ| ≪ R(y)`. For `u ≥ 2`, Buchstab's identity
`Φ(x, y) = Φ(x, z) + ∑_{y<p≤z} ∑_{ν≥1} Φ(x/p^ν, p)` (§0.2, with the conversion above between the
two conventions) becomes an integral equation for `ψ` against the measure `dH_y(v)` with
`H_y(v) = 1 − Q(y^v)/Q(y) = 1 − 1/v + O(R(y))`, and `λ` satisfies the same equation with
`1 − 1/v` in place of `H_y(v)`; comparing the two gives `|ψ − λ| ≪ R(y)` uniformly in `u`
(Fan 2023, (3.9) to the end of Section 3).

*Needs:* §0.2, §1.1; ExplicitCharacterSumsAndSieves §6.4;
AnalyticNumberTheoryPartI §§0.26 and 0.32.

**Checks.**

- `Φ(x, x) = 1` for `x ≥ 2`, and `ω(1) x/log x − x/log x = 0`. Without the term `y/log y` the
  claim would assert `|Φ(x, x) − x/log x| ≤ C x/(log x)²`, which is false.
- `S(1_{[1,x]}; 1, x) = 1 + 1_{x prime}` while `Φ(x, x) = 1`: at a prime `y` the two conventions
  differ, by at most `x/y`.
- `Φ(x, 2)` is the number of odd `n ≤ x`, about `x/2`, and `ω(u) x/log 2` is about `0.81x`; the
  error term `x/(log y)²`, not `x/(log x)²`, is what makes the statement true at bounded `y`.
- `Φ(30, 6) = S(1_{[1,30]}; 1, 6) = 8` (§0.1), since `6` is not prime.
- For `1 ≤ u ≤ 2`, the substitution `v = y^t` gives `μ_y(u) x = ∫_y^x dv/log v = li(x) − li(y)`,
  so there the first item is the prime number theorem for `Φ(x, y) = π(x) − π(y) + 1`.

### 1.3 Sums over prime tuples

Fix `ℓ ≥ 1`, `η > 0`, a set `𝒫 ⊆ ℝ^ℓ` that is a finite union of closed convex polytopes contained
in `{u : u_j ≥ η for all j, u₁ + ⋯ + u_ℓ ≤ 1 − η}`, and a continuous `F : 𝒫 → ℝ`. Prove that,
as `X → ∞`,

```text
∑ F(log p₁/log X, …, log p_ℓ/log X)/(p₁⋯p_ℓ)  ⟶  ∫_𝒫 F(u) du/(u₁⋯u_ℓ),
```

the sum over the `ℓ`-tuples of primes with `(log p_j/log X)_j ∈ 𝒫`. The same holds with `𝒫`
replaced by its interior or by any set between the two. Route: the prime number theorem and partial
summation in each variable; the boundary of `𝒫` has measure zero.

Let in addition `g : 𝒫 → ℝ` be continuous with `η ≤ g(u) ≤ 1 − (u₁ + ⋯ + u_ℓ)` on `𝒫`, with
equality on the right only on a set of measure zero. Prove that, as `X → ∞`,

```text
(log X/X) ∑ Φ′(X/(p₁⋯p_ℓ), X^{g(u)})  ⟶  ∫_𝒫 ω((1 − u₁ − ⋯ − u_ℓ)/g(u)) du/(u₁⋯u_ℓ g(u)),
```

the sum over the same tuples, with `u = (log p_j/log X)_j` and `Φ′(Y, y)` the number of `y`-rough
`n < Y`. The summand is `S(1_{[1,X)}; p₁⋯p_ℓ, X^{g(u)})`. Route: §1.2 for each tuple, then the
first statement; the term `y/log y` of §1.2 contributes `X^{g(u) − 1 + u₁ + ⋯ + u_ℓ}` relative to
the main term, which tends to `0` off the exceptional set.

*Needs:* §1.1, §1.2; AnalyticNumberTheoryPartI §§0.21 and 0.32.

**Checks.**

- `ℓ = 1`, `𝒫 = [1/4, 1/2]`, `F = 1`: `∑_{X^{1/4} ≤ p ≤ X^{1/2}} 1/p → log 2`, Mertens's second
  theorem.
- `ℓ = 1`, `𝒫 = [1/3, 1/2]`, `g(u) = u`: the sum counts the `n < X` whose least prime factor lies
  in `[X^{1/3}, X^{1/2}]`, with multiplicity one, and the limit is
  `∫_{1/3}^{1/2} ω((1 − u)/u) du/u² = ∫_{1/3}^{1/2} du/(u(1 − u)) = log 2`: the products of two
  primes both at least `X^{1/3}`.
- `g(u) = 1 − u₁ − ⋯ − u_ℓ` identically is excluded: then `Φ′(Y, Y) ≤ 1` for each tuple, while the
  integral on the right is positive.

### 1.4 The limit of the Buchstab function

Prove that `ω(u) → e^{−γ}` as `u → ∞`, with `γ` Euler's constant, and more
precisely `|ω(u) − e^{−γ}| ≤ C e^{−u}` for `u ≥ 1`, with an absolute constant `C`. Route: for
`1 ≤ u ≤ 11` the bound holds for every `C ≥ e^{11}/2`, since `1/2 ≤ ω(u) ≤ 1` (§1.1) and
`1/2 < e^{−γ} < 1` give `|ω(u) − e^{−γ}| < 1/2`. For `u ≥ 11` fix `u` and let `x → ∞` with
`y = x^{1/u}`. By §1.2, `S(1_{[1,x]}; 1, y) = (ω(u) + o(1)) u x/log x`. By
Brun's fundamental estimate for the integers up to `x` sifted by the primes below `y`, with level
`x/(log x)³`, whose logarithm divided by `log y` is `u(1 − 3 log log x/log x)`, at least the
threshold `9κ + 1 = 10` of SieveMethodsAndPrimePatterns §1.2 (`κ = 1`) once `x` is large,
`S(1_{[1,x]}; 1, y) = x ∏_{p<y} (1 − 1/p) (1 + O(e^{−u})) + O(x/(log x)²)`, and
Mertens's third theorem gives
`∏_{p<y} (1 − 1/p) = (e^{−γ} + o(1)) u/log x`.

*Needs:* §1.1, §1.2; SieveMethodsAndPrimePatterns §1.2; AnalyticNumberTheoryPartI §0.26; Mathlib
`Real.eulerMascheroniConstant`.

**Checks.**

- `e^{−γ} ≈ 0.56146`, and `ω(4) ≈ 0.56146` already agrees with it to five decimals, while
  `ω(3) ≈ 0.56438` and `ω(2) = 0.5` do not: the convergence is fast but not monotone.

### Dependencies

Layer 0; SieveMethodsAndPrimePatterns §1.2; ExplicitCharacterSumsAndSieves §6.4;
AnalyticNumberTheoryPartI §§0.21, 0.26, 0.32.

## Layer 2: Harman's fundamental theorem

Throughout this layer `x ≥ 2` is real, `w` is a weight supported in `[1, x]` with `|w(n)| ≤ W` for
all `n`, and `Y ≥ 0`. The statements are in the normalisation of Conventions 3 and 4, each with a
complete route and explicit constants. They are variants of Harman's fundamental theorem (Harman,
*Prime-Detecting Sieves*, Theorem 3.1, as restated in Maier and Rassias, arXiv:2006.07873,
Section 2, displays (3.3.1) to (3.3.4), and for Gaussian integers with `c = 1` in Baier,
arXiv:1609.08745, Theorem 3.1), whose conclusion has the error `O(Y (log x)³)`; the form here, for
the difference weight `w` in place of a pair of sets, has a single Type I sum and a single
cross-condition, and loses one logarithm.

### 2.1 Type I and Type II information and the removal of cross-conditions

For a set `𝓜` of positive integers, *Type II information `Y` on `𝓜`* is the hypothesis that
`|∑_{m ∈ 𝓜} ∑_n a(m) b(n) w(mn)| ≤ Y` for all 1-bounded `a, b`. *Type I information `Y` on `𝓜`* is
the hypothesis that `|∑_{m ∈ 𝓜} a(m) ∑_n w(mn)| ≤ Y` for every 1-bounded `a`. Type II information
on `𝓜` implies Type I information on `𝓜` (take `b = 1`).

Prove the sine-kernel approximation: for reals `γ`, `ρ > 0` and `T > 0` with `|γ| ≠ ρ`,
`|∫_{−T}^{T} e^{iγt} sin(ρt)/(πt) dt − 1_{|γ|<ρ}| ≤ 4/(πT ||γ| − ρ|)`, and, when `ρT ≥ 1`,
`∫_{−T}^{T} |sin(ρt)|/(π|t|) dt ≤ (2/π)(1 + log(ρT))`. Route: the integral is
`(Si((ρ + γ)T) + Si((ρ − γ)T))/π` with `Si(u) = ∫₀^u sin(s)/s ds`; the Dirichlet integral gives
`Si(u) → (π/2) sgn u`, and `|Si(u) − (π/2) sgn u| ≤ 2/|u|` for `u ≠ 0` is the tail bound of the
sine integral in Tau Ceti for `u > 0`, extended to `u < 0` because `Si` is odd. For the
second bound split at `|t| = 1/ρ` and use `|sin(ρt)| ≤ min(1, ρ|t|)`.

Prove `bilinear_crossCondition`: let `𝓜` be a set of positive integers with Type II information
`Y` on `𝓜`, and let `f, g : ℕ → ℕ` satisfy `1 ≤ f(m) ≤ 2x` and `1 ≤ g(n) ≤ 2x` for all `m, n`. Then
for all 1-bounded `a, b`,

```text
| ∑_{m ∈ 𝓜} ∑_n a(m) b(n) 1_{f(m) ≤ g(n)} w(mn) | ≤ 3 Y log(2x) + 5 W.
```

Route. Put `ρ = log(4x)` and `γ(m, n) = log g(n) − log(f(m) − 1/2) − ρ`. If `f(m) ≤ g(n)` then
`0 < log(g(n)/(f(m) − 1/2)) ≤ log(4x) < 2ρ`, and if `f(m) > g(n)` the logarithm is negative; so
`1_{f(m) ≤ g(n)} = 1_{|γ| < ρ}`. Since `2g(n)` and `2f(m) − 1` are distinct positive integers at
most `4x`, `|γ + ρ| = |log(2g(n)/(2f(m) − 1))| ≥ 1/(4x)`, and `ρ − γ ≥ log(4x) ≥ 1`; hence
`||γ| − ρ| ≥ 1/(4x)`. Take `T = x³` in the sine-kernel approximation. Since
`e^{iγt} = e^{−iρt} (f(m) − 1/2)^{−it} g(n)^{it}`, the integrand at each `t` is a bilinear sum over
`𝓜` with the 1-bounded coefficients `a(m) e^{−iρt} (f(m) − 1/2)^{−it}` and `b(n) g(n)^{it}`, of
modulus at most `Y`; the kernel has `L¹` norm at most `(2/π)(1 + log(x³ log(4x))) ≤ 3 log(2x)`.
Each of the at most `x(1 + log x)` pairs `(m, n)` with `w(mn) ≠ 0` contributes at most
`W · 16x/(πT) = 16W/(πx²)` to the truncation error, which totals at most
`16 W (1 + log x)/(πx) ≤ 5W` for `x ≥ 2`. Integer values of `f` and `g` are what give the
separation.

*Needs:* Mathlib interval integrals, `Real.sin`, `Complex.exp`; Tau Ceti `Real.sineIntegral`,
`Real.integral_sin_mul_div_eq_sub`, `Real.abs_pi_div_two_sub_sineIntegral_le` and the Dirichlet
integral `TauCeti.Contour.tendsto_integral_sinc_atTop`.

**Checks.**

- With `f = 1` and `g = 1` the indicator is identically `1` and the bound is implied by the
  hypothesis.
- With `f(m) = m` and `g(n) = n` (truncated at `2x`) the lemma bounds the part of the bilinear sum
  with `m ≤ n`; with `g(n)` the least prime factor of `n` it bounds the part with `n`
  `f(m)`-rough, which is the form used in §2.2.

### 2.2 The fundamental theorem

Prove `harman_fundamental`: let `1 ≤ U < V ≤ x` be reals. Assume Type I information `Y` on
`{m ≤ U}` and Type II information `Y` on `{m : U < m ≤ V}`. Let `K ≥ 1` be a natural number and let
`c` be a 1-bounded sequence, supported on `1 ≤ r ≤ U`, such that every `m ≤ x` has at most `K`
divisors `r` with `c(r) ≠ 0`. Then

```text
| ∑_r c(r) S(w; r, V/U) | ≤ K (4 Y log(2x) + 5 W).
```

In Harman's Theorem 3.1, `U` and `V` play the roles of `x^α` and `x^{α+β}`, and `K` the role of
the condition that `c(r)` vanishes unless `r` is `x^ε`-rough, under which `K ≤ 2^{1/ε}`.

Route. Put `z = V/U`. By Legendre's identity (§0.1),
`∑_r c(r) S(w; r, z) = ∑_r c(r) ∑_{e ∣ P(z)} μ(e) ∑_n w(ren)`. The terms with `re ≤ U` form
`∑_{m ≤ U} a(m) ∑_n w(mn)` with `a(m) = ∑_{re = m} c(r) μ(e)`: for fixed `m` each admissible `r`
determines `e`, so `|a(m)| ≤ K`, and Type I information bounds this part by `KY`. For `re > U`
write `e = p₁⋯p_k` with `p₁ > ⋯ > p_k` and let `j ≥ 1` be least with `rp₁⋯p_j > U`; then
`m = rp₁⋯p_j` satisfies `U < m ≤ U p_j < V`. For fixed `(r, p₁, …, p_j)` the remaining
`e′ = p_{j+1}⋯p_k` runs over all divisors of `P(p_j)`, so by Legendre's identity at the level
`p_j` these terms sum to `c(r) (−1)^j ∑ w(mn′)` over the `p_j`-rough `n′`. For `U < m ≤ V` call
`r` admissible for `m` if `c(r) ≠ 0`, `r ∣ m`, `m/r` is squarefree with all prime factors below
`z`, and `m/P⁻(m/r) ≤ U`, that is `rp₁⋯p_{j−1} ≤ U`, where `P⁻` is the least prime factor; then
`j = ω(m/r)` and `p_j = P⁻(m/r)`. List the admissible `r` in increasing order as
`r₁(m) < r₂(m) < ⋯`; there are at most `K`. For `1 ≤ i ≤ K` put
`a_i(m) = (−1)^{ω(m/r_i(m))} c(r_i(m))` and `f_i(m) = P⁻(m/r_i(m))`, with `a_i(m) = 0` and
`f_i(m) = 1` when there is no `i`-th admissible `r`. Let `g(n′) = P⁻(n′)` for `2 ≤ n′ ≤ x` and
`g(n′) = ⌊x⌋ + 1` otherwise. The terms with `re > U` are then
`∑_{i ≤ K} ∑_{U < m ≤ V} ∑_{n′} a_i(m) 1_{f_i(m) ≤ g(n′)} w(mn′)`, and §2.1 bounds each `i` by
`3Y log(2x) + 5W`. Since `log(2x) > 1`, the total is at most `K(4Y log(2x) + 5W)`.

*Needs:* §0.1, §2.1.

**Checks.**

- `c = δ_1`, `K = 1`: the conclusion bounds `S(w; 1, V/U)`. With `V/U > x^{1/2}` and `w(1) = 0` this
  is the sum of `w` over the primes in `[V/U, x]` (§0.1).
- `U = 1`: the Type I hypothesis is `|∑_n w(n)| ≤ Y`, the only admissible `r` is `1`, and the
  theorem bounds `S(w; 1, V)` from Type II information on `(1, V]`: every non-rough `n` has its
  least prime factor in `(1, V)`.
- The route uses `r ≤ U` to place a partial product `rp₁⋯p_j` in `(U, V]`: for `r > V` no partial
  product lies there.

### 2.3 Reflection of the Type II range

Prove: if `w` is supported in `(x/2, x]` and Type II information `Y` holds on `{m : U < m ≤ V}`,
then Type II information `Y` holds on `{m : x/V ≤ m ≤ x/(2U)}`, with the same `Y`. Route: for such
`m` and `x/2 < mn ≤ x`, the cofactor `n` lies in `(U, V]`; exchange the roles of the two variables.

*Needs:* §2.1.

**Checks.**

- `x = 100`, `U = 5`, `V = 10`: the reflected set is `10 ≤ m ≤ 10`, and `50 < 10n ≤ 100` forces
  `5 < n ≤ 10`.
- The support condition is used. For `x = 100`, `U = 2`, `V = 5` and `w` the indicator of `{23}`,
  Type II information holds on `(2, 5]` with `Y = 0`, since none of `3, 4, 5` divides `23`; the
  reflected set is `20 ≤ m ≤ 25`, and `m = 23`, `n = 1` gives a sum of modulus `1`. Here `23 ≤ x/2`.

### Dependencies

Layer 0; the sine integral and the Dirichlet integral of Tau Ceti (§2.1).

## Layer 3: the asymptotic comparison theorem

Sources for this layer: Maynard, *Primes with restricted digits*, Sections 6, 7 and 9, where the
arguments are written for the set of integers with a missing decimal digit. The statements here
are for the general family of §3.1; the routes of §§3.2 to 3.5 adapt Maynard's arguments for
Lemma 7.4, Proposition 7.2, Lemma 7.3 and Proposition 6.1, with his inputs for the digit set
replaced by the hypotheses (S), (I_γ) and `(II_{α₁,α₂})`.

### 3.1 Comparison families

A *comparison family* consists of: an index type `ι` with a filter `𝓁`; reals `X_i ≥ 3` tending to
infinity along `𝓁`; a natural number `P ≥ 1`; functions `a_i : ℕ → ℝ` with `0 ≤ a_i(n) ≤ 1`, and
`a_i(n) = 0` unless `1 ≤ n < X_i` and `gcd(n, P) = 1`; and reals `ρ_i > 0` such that
`ρ_i X_i/log X_i` tends to infinity along `𝓁`. Put `M_i = ρ_i X_i`,
`b_i(n) = 1` if `1 ≤ n < X_i` and `gcd(n, P) = 1` and `b_i(n) = 0` otherwise, and
`w_i = a_i − ρ_i b_i`. The index `i` is dropped below. The family is the unit of all statements of
this layer; `o(M/log X)` is along `𝓁`.

The hypotheses, each a property of the family, abstract the inputs of Maynard's argument for the
integers with a missing digit: (S) the bounds for the number of elements of the digit set below
`X^{1−δ}` used in the proofs of Proposition 7.2 and Lemma 7.3; (I_γ) Proposition 7.1, with `P = 10`
and `γ = 50/77`; `(II_{α₁,α₂})` the estimate for each box `ℛ_X(t)` to which the proof of
Proposition 7.2 in Section 9 reduces, which Maynard derives from Propositions 9.1 to 9.3.

- **(S) Sparsity at small scales.** There are `c > 0` and `C` such that eventually, for every real
  `1 ≤ Y ≤ X`, `∑_{n < Y} a(n) ≤ C M (Y/X)^c`.
- **(I_γ) Type I of level `γ`**, for a real `0 < γ ≤ 1`. For every `γ′ < γ` and `A > 0` there is `C`
  such that eventually
  `∑_{q < X^{γ′}, gcd(q, P) = 1} |∑_{n : q ∣ n} a(n) − ρ φ(P) X/(P q)| ≤ C M (log X)^{−A}`.
- **`(II_{α₁,α₂})` Type II on `[α₁, α₂]`**, for reals `0 < α₁ < α₂ < 1`. For every `η > 0`, every
  integer `2 ≤ ℓ ≤ 2/η` and every `A > 0` there is `C` such that eventually, for all reals
  `t₁, …, t_{ℓ−1}` with `t_j ≥ η/2`, `t₁ + ⋯ + t_{ℓ−1} < 1 − η/2`, and
  `∑_{j ∈ I} t_j ∈ [α₁, α₂] ∪ [1 − α₂, 1 − α₁]` for some `I ⊆ {1, …, ℓ − 1}`,
  `|∑_n w(n) Λ_ℛ(n)| ≤ C M (log X)^{−A}`, where, with `δ = 1/log log X`,
  `ℛ = ℛ_X(t) = {e ∈ ℝ^ℓ : t_j < e_j ≤ t_j + δ for j < ℓ, e₁ + ⋯ + e_ℓ ≤ 1, e_ℓ ≥ max(η/4, 1 − t₁ − ⋯ − t_{ℓ−1} − ℓδ)}`
  and `Λ_ℛ(n) = ∑ (log p₁)⋯(log p_ℓ)` over the ordered `ℓ`-tuples of primes with product `n` and
  `(log p_j/log X)_j ∈ ℛ`.

In `Suggested.lean` the family is the structure `ComparisonFamily`, with `M` its `mass` and `w`
its `weight`, which `weightFinsupp` turns into a finitely supported weight (Conventions 1); the
hypotheses are the propositions `Sparse`, `TypeI γ` and `TypeII α₁ α₂` about it, and `ℛ_X(t)` is
`patternBox η δ t`. `TypeI γ` and `TypeII α₁ α₂` are defined by the same formulas for all real
parameters: `TypeI γ` holds trivially for `γ ≤ 0`, where no `q ≥ 1` is below `X^{γ′}`, and
`TypeII α₁ α₂` for `α₁ > α₂`, where both intervals of the subproduct condition are empty.

Define `primePatternWeight X ℛ n = Λ_ℛ(n)` for an arbitrary set `ℛ ⊆ ℝ^ℓ`, and, for a closed
convex polytope `ℛ ⊆ 𝒬_ℓ(η)`, the indicator `1_ℛ(n)`, equal to `1` if `n = p₁⋯p_ℓ` with
`(log p_j/log n)_j ∈ ℛ` and `0` otherwise. The first normalises by `log X`, the second by `log n`.

Prove the basic consequences of the definitions:

- For `z > P` and `d` coprime to `P`, `S(b; d, z) = Φ′(X/d, z)`, the number of `z`-rough `n < X/d`
  (§1.3).
- `S(w; d, z) ≥ −ρ S(b; d, z)` for all `d` and `z`, because `a ≥ 0`.
- Under (S), `∑_{n < X^{1−τ}} (a(n) + ρ) = o(M/log X)` for every `τ = τ_i > 0` with
  `τ log X/log log X → ∞`, in particular for `τ = (log log X)^{−2}`, for `τ = (log X)^{−1/2}` and
  for every fixed `τ > 0`. Route: replacing `c` by `min(c, 1)`, the left side is at most
  `(C + 1) M X^{−cτ}`.
- For `η > 0`, `ℓ ≥ 2` and a closed convex polytope `ℛ ⊆ 𝒬_ℓ(η)` with projection `ℛ̄` to the first
  `ℓ − 1` coordinates, `∑_{n<X} 1_ℛ(n) ≤ (2η^{−ℓ} vol(ℛ̄_{2δ}) + o(1)) X/log X` for every fixed
  `δ > 0`, where `ℛ̄_{2δ}` is the set of points at sup-norm distance at most `2δ` from `ℛ̄`, a
  closed convex polytope. Route: `vol(ℛ̄_{2δ})` increases with `δ`, so take `δ ≤ 1/(2ℓ)`. Discard
  the `n < X^{1−δ}`. For the others write `n = p₁⋯p_ℓ` with `e = (log p_j/log n)_j ∈ ℛ`; then
  `u_j = log p_j/log X` satisfies `(1 − δ) e_j ≤ u_j ≤ e_j`, so `(u_j)_{j<ℓ}` lies in the polytope
  `𝒫 = ℛ̄_{2δ} ∩ {u : u_j ≥ η(1 − δ) for all j, u₁ + ⋯ + u_{ℓ−1} ≤ 1 − η}`. Bound the number of
  `p_ℓ` by the prime number theorem as `(1 + o(1)) X/(p₁⋯p_{ℓ−1} log(X/(p₁⋯p_{ℓ−1})))`, use
  `log(X/(p₁⋯p_{ℓ−1})) ≥ log p_ℓ ≥ η(1 − δ) log X`, apply the first statement of §1.3 to `𝒫`, on
  which `1/(u₁⋯u_{ℓ−1}) ≤ (η(1 − δ))^{−(ℓ−1)}`, and use `(1 − δ)^{−ℓ} ≤ 2` (Maynard, proof of
  Lemma 7.3, the count of the `n < X` with `1_ℛ(n) = 1`).

*Needs:* §0.1, §1.3; AnalyticNumberTheoryPartI §0.32.

**Checks.**

- Residue classes. Let `gcd(r, k) = 1`, `P = k`, `a` the indicator of the `n < X` with
  `n ≡ r mod k`, and `ρ = 1/φ(k)`. For `gcd(q, k) = 1` the number of such `n` divisible by `q` is
  `X/(kq) + O(1)`, and `ρ φ(P) X/(P q) = X/(kq)`: (I_γ) holds for every `γ < 1`. Here
  `M/log X = X/(φ(k) log X)`, the expected number of primes in the class. With `P = 1` in place of
  `P = k`, (I_γ) would fail at the `q` not coprime to `k`, where `∑_{q ∣ n} a(n) = 0`.
- `Λ_ℛ` counts ordered tuples: for `ℓ = 2`, `ℛ = [0, 1]²` and `n = 6`, `Λ_ℛ(6) = 2 log 2 log 3`.

### 3.2 The fundamental lemma for a comparison family

Prove: assume (I_γ). For every `γ′ < γ` there is `C` such that for every `0 < τ < 1`, eventually,

```text
∑ |S(w; d, X^τ)| ≤ C (exp(−τ^{−2/3}) + (log X)^{−100}) M/log X,
```

the sum over the `X^τ`-rough `d < X^{γ′}` (Maynard, Lemma 7.4, there with `γ′ = 50/77 − ε`).
Route: let `c₀ = min((γ − γ′)/2, 1/4)`. For `τ ≤ c₀⁴` apply Brun's fundamental estimate to `a`
and to `b` on the multiples of `d`, sifting by the primes below `X^τ` not dividing `P` (for
`X^τ > P`), with level `X^{c₀}` and `u = c₀/τ ≥ c₀^{−3} ≥ 64`, above the threshold `9κ + 1 = 10` of
SieveMethodsAndPrimePatterns §1.2 in dimension `κ = 1`. The remainders are `∑_{q = de} |R(q)|` with
`q < X^{γ′ + c₀} ≤ X^{(γ+γ′)/2}`; each `q` arises once, since `d` is `X^τ`-rough and `e` has all
prime factors below `X^τ`. They are bounded by (I_γ) for `a` and by `2^{ω(P)} X^{(γ+γ′)/2}` for
`b`. The main terms of `a` and of `ρb` agree. The relative error `exp(10 − c₀/τ) τ^{−2}` (the
product over `p < X^τ` is `≍ 1/(τ log X)` and `∑ 1/d ≪ 1/τ`) is at most a constant times
`exp(−τ^{−2/3})` for `τ ≤ c₀⁴`. For `τ > c₀⁴`, monotonicity of sifted sums for `a ≥ 0` and
`b ≥ 0` gives `|S(w; d, X^τ)| ≤ |S(w; d, X^{c₀⁴})| + ρ S(b; d, X^{c₀⁴})`, and §1.2 bounds the
second term by `C c₀^{−4} M/(d log X)`, with `∑ 1/d ≤ C c₀^{−4}` over the `X^{c₀⁴}`-rough `d < X`.

*Needs:* §0.1, §1.2, §3.1; SieveMethodsAndPrimePatterns §1.2; AnalyticNumberTheoryPartI §0.26.

### 3.3 Type II estimates for polytopes

Prove: assume (S), (I_γ) for some `γ > 0`, and `(II_{α₁,α₂})`. Let `α₁ < θ₁ < θ₂ < α₂`, `η > 0`,
`ℓ ≤ 2/η`, and let `ℛ ⊆ 𝒬_ℓ(η)` be a closed convex polytope such that for some `I ⊆ {1, …, ℓ}`
every `e ∈ ℛ` has `∑_{j ∈ I} e_j ∈ [θ₁, θ₂]`. Then

```text
∑_n w(n) 1_ℛ(n) = o(M/log X).
```

Route (Maynard, proof of Proposition 7.2 in Section 9). Put `δ = 1/log log X`, cover
`[0, 1]^{ℓ−1}` by the disjoint cubes `(t₁, t₁ + δ] × ⋯ × (t_{ℓ−1}, t_{ℓ−1} + δ]` with
`t ∈ δℤ^{ℓ−1}`, and let `ℛ̄` be the projection of `ℛ` to the first `ℓ − 1` coordinates. Every
`n ≥ X^{1−δ²}` with `1_ℛ(n) = 1` is counted by `1̃_{ℛ_X(t)}` for exactly one cube, where `1̃`
normalises by `log X`, and that cube meets `ℛ̄` within `2δ`. Every such cube satisfies the
conditions of (II) for all large `X`: `t_j ≥ η − 2δ ≥ η/2`, `∑ t_j ≤ 1 − η`, and, with `J = I` or
`J` the complement of `I` (whichever avoids the index `ℓ`), `∑_{j∈J} t_j` lies within `2ℓδ` below
`[θ₁, θ₂]` or `[1 − θ₂, 1 − θ₁]`, hence in `[α₁, α₂] ∪ [1 − α₂, 1 − α₁]`. Three contributions:
(1) the `n < X^{1−δ²}`, bounded by (S) (§3.1); (2) the cubes whose `2δ`-enlargement lies inside
`ℛ̄`, where the coordinates are strictly ordered, `Λ_{ℛ_X(t)}` has one term, and
`1̃_{ℛ_X(t)} = (1 + O_η(δ)) Λ_{ℛ_X(t)}/((log X)^ℓ t₁⋯t_{ℓ−1}(1 − t₁ − ⋯ − t_{ℓ−1}))`: their main
parts are bounded by (II) summed over `O(δ^{−(ℓ−1)})` cubes, and the `O(δ)` parts by
`δ(S(a; 1, X^{η/4}) + ρ S(b; 1, X^{η/4})) ≤ C_η δ M/log X`, using §3.2 at `τ = η/4`, `d = 1`, and
§1.2; (3) the `O_ℛ(δ^{−(ℓ−2)})` cubes meeting the boundary of `ℛ̄`, each bounded by
`(2/η)^{ℓ−1}(4/η)(log X)^{−ℓ}(|∑ w Λ_{ℛ_X(t)}| + 2ρ ∑_{n<X} Λ_{ℛ_X(t)}(n))`, since
`|w| ≤ a + ρb` and `(log p₁)⋯(log p_ℓ) ≥ (η/2)^{ℓ−1}(η/4)(log X)^ℓ` on the box; by (II) and the
prime number theorem bound `∑_{n<X} Λ_{ℛ_X(t)}(n) ≤ C δ^{ℓ−1} X (log X)^{ℓ−1}` they total
`O(δ M/log X)`. All three are `o(M/log X)`. A degenerate polytope, of dimension less than
`ℓ − 1`, is allowed; then every cube that meets it is a boundary cube.

*Needs:* §1.2, §3.1, §3.2; AnalyticNumberTheoryPartI §0.32.

### 3.4 Sieve asymptotic terms

Fix `α₁ < θ₁ < θ₂ < α₂` and assume (S), (I_γ) for some `γ > 0`, and `(II_{α₁,α₂})`. Let `ℓ ≥ 0`
and let `ℒ` be a finite set of affine functions `L : ℝ^ℓ → ℝ`; a sum `∑*` over primes
`p₁, …, p_ℓ` is restricted to the tuples with `L(log p₁/log X, …, log p_ℓ/log X) ≥ 0` for every
`L ∈ ℒ`. Prove:

- `sum_siftedSum_typeII_isLittleO` (Type II terms; Maynard, Lemma 7.3 and Proposition 6.2). For
  `ℓ ≥ 1`, `η > 0`, `I ⊆ {1, …, ℓ}` and `j ∈ {1, …, ℓ}`, `∑* S(w; p₁⋯p_ℓ, p_j) = o(M/log X)`, the
  sum over `X^η ≤ p₁ ≤ ⋯ ≤ p_ℓ` with `p₁⋯p_ℓ p_j ≤ X` and `∏_{i∈I} p_i ∈ [X^{θ₁}, X^{θ₂}]`; and the
  same with `[X^{1−θ₂}, X^{1−θ₁}]` in place of `[X^{θ₁}, X^{θ₂}]`.
- `sum_siftedSum_isLittleO` (sieve asymptotic terms; Maynard, Proposition 6.1). Assume in addition
  `θ₂ ≤ 1/2`, `2θ₂ ≤ 3θ₁` and `γ > 1 − θ₁`, and put `θ = θ₂ − θ₁`. Then
  `∑* S(w; p₁⋯p_ℓ, X^θ) = o(M/log X)`, the sum over `X^θ ≤ p₁ ≤ ⋯ ≤ p_ℓ` with
  `p₁⋯p_ℓ ≤ X^{1−θ₁}`. For `ℓ = 0` this reads `S(w; 1, X^θ) = o(M/log X)`.

The same statements hold with any of the conditions `L ≥ 0` replaced by `L > 0`, and with any of
the non-strict inequalities between the primes and the powers of `X` replaced by strict ones.

Route for the first. Each `n` counted by `S(w; p₁⋯p_ℓ, p_j)` has at most `1/η` prime factors.
For each `r ≤ 1/η` the terms with `n = p₁⋯p_r` form `∑ w(p₁⋯p_r)` under finitely many affine
conditions in `log p_i/log X`, including `p_j ≤ p_{ℓ+1} ≤ ⋯ ≤ p_r`; the terms with `r = ℓ` have
`n ≤ X^{1−η}`. Discard the `n < X^{1−δ}`, `δ = 1/log log X`, by (S) (§3.1); each `n` occurs
`O_η(1)` times. Replace `log X` by `log n` in each condition `L`. A term changes only if
`|L(log p_i/log n)| ≤ C_ℒ δ`, so for every fixed `γ₀ > 0` the change is eventually at most
`∑_L G(γ₀, L)`, where `G(γ₀, L)` is the sum of `a + ρb` over the `n = p₁⋯p_r` with all
`p_i ≥ n^η`, `|L(log p_i/log n)| ≤ γ₀` and `∏_I p_i ∈ [n^{θ₁}, n^{θ₂′}]` for a fixed
`θ₂ < θ₂′ < α₂` (with `[n^{1−θ₂}, n^{1−θ₁+ε′}]`, `1 − θ₁ + ε′ < 1 − α₁`, in the second case).
Splitting `G` into `r!` ordered subsums, §3.3 and the count bound of §3.1 give
`G(γ₀, L) ≤ C_{ℒ,η} γ₀ M/log X + o(M/log X)`; since `γ₀` is arbitrary, the change is
`o(M/log X)`. Reinsert the `n < X^{1−δ}`. Finally split into the `O_η(1)` subsums in which the
`p_i` are totally ordered, breaking ties by strict inequalities. By inclusion and exclusion a
strict inequality is the non-strict one minus an equality, and each case is `∑_n w(n) 1_{ℛ′}(n)`
for a closed convex polytope `ℛ′ ⊆ 𝒬_r(η)`, possibly degenerate, with a coordinate sum in
`[θ₁, θ₂]` or `[1 − θ₂, 1 − θ₁]`; §3.3 applies. Integers divisible by the square of a prime are
the equality cases `p_i = p_{i+1}` and need no separate treatment.

Route for the second. Fix `0 < τ < θ`, take `γ′` with `1 − θ₁ < γ′ < γ`, and split according to
`d = p₁⋯p_ℓ`; each range is cut out by affine conditions, which are added to `ℒ`.

1. `d < X^{θ₁}`. Apply Buchstab's identity (§0.2) from the level `X^τ` to `X^θ` and then
   repeatedly to `S(w; dp′₁⋯p′_m, p′_m)` while `dp′₁⋯p′_m ≤ X^{θ₁}`. This writes `S(w; d, X^θ)` as
   an alternating sum of `T_m`, the sum of `S(w; dp′₁⋯p′_m, X^τ)` over
   `X^τ ≤ p′_m < ⋯ < p′₁ < X^θ` with `dp′₁⋯p′_m ≤ X^{θ₁}`, and `V_m`, the sum of
   `S(w; dp′₁⋯p′_m, p′_m)` over the same primes with `X^{θ₁} < dp′₁⋯p′_m ≤ X^{θ₁} p′_m`; here
   `m ≤ 1/τ`. Each `e = dp′₁⋯p′_m` is `X^τ`-rough, at most `X^{θ₁} < X^{γ′}`, and determines `d` and
   the `p′_i`, so §3.2 bounds `∑_d ∑_m |T_m|` by `C(exp(−τ^{−2/3}) + (log X)^{−100}) M/log X`. Each
   `V_m` is a Type II term in the first form with `η = τ`: `e ∈ (X^{θ₁}, X^{θ₂})`, and
   `e p′_m ≤ X^{θ₂ + θ} ≤ X` because `θ₂ ≤ 1/2`.
2. `X^{θ₂} < d < X^{1−θ₂}`. The same with the threshold `X^{1−θ₂}`: the `T_m` have
   `e ≤ X^{1−θ₂} < X^{γ′}`, and the `V_m` have `e ∈ (X^{1−θ₂}, X^{1−θ₁})` and
   `e p′_m ≤ X^{1−θ₁+θ} ≤ X`, because `θ ≤ θ₁`, which follows from `2θ ≤ θ₁`. They are Type II
   terms in the second form.
3. `d ∈ [X^{θ₁}, X^{θ₂}] ∪ [X^{1−θ₂}, X^{1−θ₁}]`. One step,
   `S(w; d, X^θ) = S(w; d, X^τ) − ∑_{X^τ ≤ p < X^θ} S(w; dp, p)`. The first term is bounded by §3.2,
   since `d ≤ X^{1−θ₁} < X^{γ′}`. The second is a Type II term with `I` the primes of `d`, since
   `dp · p ≤ X^{1−θ₁+2θ} ≤ X` by `2θ ≤ θ₁`, that is, `2θ₂ ≤ 3θ₁`.

For fixed `τ` the limit superior of the total divided by `M/log X` is at most
`C exp(−τ^{−2/3})`. Letting `τ → 0` gives the claim.

*Needs:* §0.2, §1.3, §3.1, §3.2, §3.3.

**Checks.**

- When `θ₂ < 1/2` the four ranges `d < X^{θ₁}`, `[X^{θ₁}, X^{θ₂}]`, `(X^{θ₂}, X^{1−θ₂})` and
  `[X^{1−θ₂}, X^{1−θ₁}]` are disjoint and in increasing order. At `θ₂ = 1/2` the third is empty
  and the second and fourth meet at `X^{1/2}`; range 3 is their union and counts `d = X^{1/2}`
  once. In both cases they cover `[1, X^{1−θ₁}]`. `θ₂ ≤ 1/2` also gives `θ₂ + θ < 1`, used in
  range 1.
- `2θ₂ ≤ 3θ₁` cannot be dropped from the route: for `d` near `X^{1−θ₁}` and `p` near `X^θ`,
  `dp² ≈ X^{1−θ₁+2θ}` exceeds `X` when `2θ > θ₁`, and then `S(w; dp, p) = w(dp)` is not a Type II
  term.
- With `θ₁ = 9/25` and `θ₂ = 17/40`: `2θ₂ = 0.85 ≤ 1.08 = 3θ₁`, and `1 − θ₁ = 0.64 < 50/77`.

### 3.5 Primes: upper bound, asymptotic and discarded terms

Under the hypotheses of the second item of §3.4 prove:

- **Upper bound** (`sum_primes_le`). There is `C` such that eventually
  `∑_{p < X} a(p) ≤ C M/log X`. Route: the primes below `X^θ` contribute `o(M/log X)` by (S); the
  others are counted by `S(a; 1, X^θ) = ρ S(b; 1, X^θ) + o(M/log X)` (§3.4 with `ℓ = 0`), and
  `S(b; 1, X^θ) ≤ C X/log X` by §1.2.
- **Reduction to sifted sums.** `∑_{p < X} a(p) = M/log X + S(w; 1, X^{1/2}) + o(M/log X)`. Route:
  by §0.1, `S(w; 1, X^{1/2})` is `w(1)` plus the sum of `w` over the primes in `[X^{1/2}, X)`;
  `ρ` times the number of primes below `X` not dividing `P` is `(1 + o(1)) M/log X`; the primes
  below `X^{1/2}` contribute `o(M/log X)` to both parts by (S); and `|w(1)| ≤ 1 + ρ`.
- **Discarded terms** (`sum_siftedSum_ge_neg_integral`), which holds for every comparison family,
  without (S), (I_γ) or `(II_{α₁,α₂})`. For `ℓ ≥ 1`, `η > 0`, a finite union `𝒫` of closed convex
  polytopes and a function `g` as in §1.3, with `g(u) ≥ η`:
  `∑ S(w; p₁⋯p_ℓ, X^{g(u)}) ≥ −(∫_𝒫 ω((1 − u₁ − ⋯ − u_ℓ)/g(u)) du/(u₁⋯u_ℓ g(u)) + o(1)) M/log X`,
  the sum over any set of prime tuples with `u = (log p_j/log X)_j ∈ 𝒫`. Route: every term is at
  least `−ρ S(b; d, z)` and `S(b; d, z) ≥ 0`, then §1.3.

Prove `sum_primes_asymptotic`: assume (S), (I_γ) with `γ > 2/3` and `(II_{α₁,α₂})` with
`α₁ < 1/3` and `α₂ > 1/2`. Then `∑_{p < X} a(p) = (1 + o(1)) M/log X`. Route: take `θ₁ = 1/3`,
`θ₂ = 1/2`, `θ = 1/6` in §3.4. By Buchstab's identity,
`S(w; 1, X^{1/2}) = S(w; 1, X^{1/6}) − ∑_{X^{1/6} ≤ p < X^{1/2}} S(w; p, p)`. The first term is a
sieve asymptotic term. For `p ≥ X^{1/3}` the summand is a Type II term (`I = {1}`). For
`p < X^{1/3}`, `S(w; p, p) = S(w; p, X^{1/6}) − ∑_{X^{1/6} ≤ q < p} S(w; pq, q)`; the first is a
sieve asymptotic term, and in the second `pq ∈ [X^{1/3}, X^{2/3})`, which is the union of the two
Type II ranges, and `pq² < X`.

*Needs:* §0.1, §0.2, §1.2, §1.3, §3.1, §3.4; AnalyticNumberTheoryPartI §0.32.

**Checks.**

- For the family `a = b` (every `n < X` coprime to `P`), `ρ = 1`, `w = 0` and `M = X`: (S) holds
  with `c = 1`; (I_γ) holds with `γ = 1`, since each `q` contributes at most `2^{ω(P)}`; (II) holds
  with left side `0`; and the asymptotic reads `π(X) ∼ X/log X`.
- For the residue-class family of §3.1 the asymptotic is the prime number theorem in the class `r`
  modulo `k`; there (II) is not available from this roadmap, and the Check only fixes the
  normalisation `M/log X = X/(φ(k) log X)`.
- The constants `1/3`, `1/2`, `2/3` are those of Vaughan's identity with both cutoffs at `X^{1/3}`:
  Type I sums up to `X^{2/3}` and bilinear sums with a variable in `[X^{1/3}, X^{2/3}]`.

### 3.6 Bilinear information gives pattern information

Prove: let a comparison family be given, let `0 < β₁ < β₂ < 1`, and assume that for every `A > 0`
there is `C` such that eventually Type II information `Y = C M (log X)^{−A}` in the sense of §2.1
holds for `w` on `{m : X^{β₁} ≤ m ≤ X^{β₂}}`. Then `(II_{α₁,α₂})` holds for all `β₁ < α₁ < α₂ < β₂`.
Route. The box `ℛ_X(t)` is a product of conditions on single coordinates together with
`e₁ + ⋯ + e_ℓ ≤ 1`, which holds on the support of `w`. For `I ⊆ {1, …, ℓ − 1}` this gives
`∑_n w(n) Λ_{ℛ_X(t)}(n) = ∑_{m,k} α(m) β(k) w(mk)`, where `α` sums `∏_{j∈I} log p_j` over the
ordered tuples `(p_j)_{j∈I}` with product `m` and each `log p_j/log X` in its interval, and `β` is
the same for the complement of `I`; `|α(m) β(k)| ≤ ℓ! (log X)^ℓ`. Every such `m` lies in
`(X^{∑_I t_j}, X^{∑_I t_j + ℓδ}]`. If `∑_I t_j ∈ [α₁, α₂]`, then `m ∈ [X^{β₁}, X^{β₂}]` for large
`X`. If `∑_I t_j ∈ [1 − α₂, 1 − α₁]`, then `β` may be restricted to `k < X^{1−∑_I t_j}` without
changing the sum, since `w(mk) = 0` otherwise; every `k` with `β(k) ≠ 0` satisfies
`k > X^{1−∑_I t_j − ℓδ}`, so `k ∈ [X^{α₁−ℓδ}, X^{α₂}] ⊆ [X^{β₁}, X^{β₂}]` for large `X`; exchange
the roles of `m` and `k`. Apply the hypothesis with `A + ℓ` in place of `A`.

*Needs:* §2.1, §3.1.

### Dependencies

§§3.1–3.5 use Layers 0 and 1, SieveMethodsAndPrimePatterns §1.2 and AnalyticNumberTheoryPartI
§§0.26, 0.32. §3.6 uses §2.1 and §3.1.

## Scope and ownership

**This roadmap owns**

- sifted sums of finitely supported weights in the convention `p ≥ z`, Legendre's and Buchstab's
  identities for them (§§0.1, 0.2);
- Heath-Brown's identity for `Λ` and for `μ` (§0.3);
- the Buchstab function, the asymptotic count of rough numbers, and the evaluation of sums over
  prime tuples as integrals (Layer 1);
- Type I and Type II information for a weight, the removal of cross-conditions, Harman's
  fundamental theorem and the reflection of the Type II range (Layer 2);
- comparison families, the Type II estimate for prime-factorisation patterns, the sieve asymptotic
  terms, and the consequences for primes: the upper bound, the asymptotic formula and the lower
  bound for discarded terms (Layer 3).

**Consumed, not redefined.**

- From Mathlib: arithmetic functions with `Λ`, `μ`, `ζ`, `log` and Dirichlet convolution;
  `Nat.Prime`; interval integrals; `Real.eulerMascheroniConstant`.
- From Tau Ceti: the sine integral, its tail bound and the Dirichlet integral (§2.1).
- From SieveMethodsAndPrimePatterns §1.2: Brun's coefficients and the fundamental estimate.
- From ExplicitCharacterSumsAndSieves §6.4: the count `roughCount` of integers free of prime
  factors `p ≤ z`.
- From AnalyticNumberTheoryPartI: Mertens's second and third theorems (§§0.21, 0.26) and the prime
  number theorem with a saving of an arbitrary power of the logarithm (§0.32 at modulus `1`).

**Not owned here.**

- Vaughan's identity, the incomplete logarithm, the large sieve, Brun's and Selberg's sieves, the
  linear sieve and the Bombieri–Vinogradov theorem belong to SieveMethodsAndPrimePatterns.
- The Dickman function and the count of smooth numbers belong to AnalyticNumberTheoryPartI §§3.20,
  3.21 and 3.34. The Buchstab function is its counterpart for rough numbers and is owned here.
- The count `roughCount` and its explicit bounds (Fan's inequalities) belong to
  ExplicitCharacterSumsAndSieves §§5.6 and 6.4; its asymptotic in terms of `ω` is owned here
  (§1.2).
- Type I and Type II bounds for the additive twists `e(αmn)` belong to CircleMethodThreePrimes
  Layer 1.
- Explicit results on primes in short intervals from zero-free regions belong to
  AnalyticNumberTheoryPartIII.
- The Fourier analysis of integers with restricted digits, the verification of the hypotheses of
  §3.1 for them, and the particular Buchstab decomposition and integrals for base 10 belong to
  DigitalFunctionsAndPrimes.

**Not part of this roadmap.** The form of the fundamental theorem with the roles of the variables
reversed, in which the coefficients `c` are supported beyond the Type II range; Harman's
upper-bound sieve; the vector sieve; and the applications of the method to `‖αp + β‖`, to
Piatetski-Shapiro primes, to primes in short intervals and to the Brun–Titchmarsh theorem on
average, each of which needs its own arithmetic information and its own numerical integrals.

## Exact supplier contracts

### From Mathlib

- `ArithmeticFunction.vonMangoldt` (`Λ`, real-valued), `ArithmeticFunction.moebius` (`μ`,
  integer-valued), `ArithmeticFunction.zeta`, `ArithmeticFunction.log`, with
  `ArithmeticFunction.vonMangoldt_mul_zeta : Λ * ζ = log` and
  `ArithmeticFunction.coe_zeta_mul_coe_moebius : ζ * μ = 1`; used in §0.3.
- `Finsupp` for weights; `Nat.Prime`, `Nat.primesBelow`, `Nat.minFac`.
- `Nat.roughNumbersUpTo N k`: the `n ≤ N`, `n ≠ 0`, that are not `k`-smooth. It is not the set of
  `k`-rough numbers of Conventions 2 and is not used.
- `intervalIntegral`, `Real.eulerMascheroniConstant`, `Filter.Tendsto`, `Asymptotics.IsLittleO`.

### From Tau Ceti

- `Real.sineIntegral`, `Si x = ∫₀^x sinc t dt`; `Real.integral_sin_mul_div_eq_sub`,
  `∫_a^b sin(Tv)/v dv = Si(Tb) − Si(Ta)`; `Real.abs_pi_div_two_sub_sineIntegral_le`,
  `|π/2 − Si x| ≤ 2/x` for `x > 0` (all in `TauCeti/Analysis/SpecialFunctions/SineIntegral.lean`);
  and the Dirichlet integral `TauCeti.Contour.tendsto_integral_sinc_atTop`, `∫₀^R sinc t dt → π/2`
  as `R → ∞`. Used in §2.1.

### From TauCetiRoadmap.SieveMethodsAndPrimePatterns

- `SieveBrun.fundamental_estimate` (§1.2): under the Brun main-term hypotheses of dimension `κ`
  with constant `K`, for `X ≥ 0`, `β = 9κ + 1`, `u ≥ β` and `z = y^{1/u}`,
  `(1 − δ) V X − remainderMass(s, y) ≤ S ≤ (1 + δ) V X + remainderMass(s, y)` with
  `δ = exp(β − u) K^{10}`. Used in §1.4 for the limit of `ω` and in §3.2, in dimension `κ = 1`.

### From TauCetiRoadmap.ExplicitCharacterSumsAndSieves

- §6.4, `roughCount x z`: the number of integers `1 ≤ n ≤ x` with no prime factor `p ≤ z`. Only
  the definition is used, in §1.2; the finite-range hypothesis stated in the same section is not.

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

- §0.21, Mertens's second theorem: `∑_{p ≤ x} 1/p = log log x + B + O(1/log x)`.
- §0.26, Mertens's third theorem: `∏_{p ≤ x} (1 − 1/p)^{−1} = e^γ log x + O(1)` for `x ≥ 2`.
- §0.32, `siegel_walfisz_primeCount` at `q = 1`: for every `A > 0`,
  `π(x) = Li(x) + O_A(x (log x)^{−A})`.

## References

- G. Harman, *Prime-Detecting Sieves*, London Mathematical Society Monographs 33, Princeton
  University Press, 2007: Theorem 3.1 (the fundamental theorem).
- H. Maier and M. Th. Rassias, "The ternary Goldbach problem with two Piatetski-Shapiro primes and
  a prime with a missing digit", arXiv:2006.07873: Section 2, displays (3.3.1) to (3.3.4), a
  restatement of Harman's Theorem 3.1.
- S. Baier, "A note on Diophantine approximation with Gaussian primes", arXiv:1609.08745:
  Theorem 3.1, Harman's fundamental theorem for Gaussian integers with `R = 1` and `c_r = 1`.
- D. R. Heath-Brown, "Prime numbers in short intervals and a generalized Vaughan identity",
  *Canad. J. Math.* 34 (1982), 1365–1377: Lemma 1.
- H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53, 2004:
  Proposition 13.3 (Heath-Brown's identity).
- J. Maynard, "Primes with restricted digits", *Invent. Math.* 217 (2019), 127–218,
  arXiv:1604.01041: Section 6 (Propositions 6.1 and 6.2), Section 7 (Proposition 7.2, Lemmas 7.3
  and 7.4) and Section 9 (the proof of Proposition 7.2). The published version and
  arXiv:1604.01041v2 number the statements alike.
- K. Fan, "Numerically explicit estimates for the distribution of rough numbers",
  arXiv:2306.03347v6 (2023): Section 1 (the Buchstab function, equations (1.4) to (1.6)),
  Section 3 (de Bruijn's estimate for a general error function `R`) and Corollary 1.2.
- G. Tenenbaum, *Introduction to Analytic and Probabilistic Number Theory*, 3rd ed., Graduate
  Studies in Mathematics 163, AMS, 2015: Chapter III.6 (integers free of small prime factors).
- N. G. de Bruijn, "On the number of uncancelled elements in the sieve of Eratosthenes", *Indag.
  Math.* 12 (1950), 247–256.
