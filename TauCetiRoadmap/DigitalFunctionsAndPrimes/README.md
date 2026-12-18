# Roadmap: digital functions and primes

**Summary.** This roadmap studies the integers whose digits in a base `b` are restricted to a set
`D ⊆ {0, …, b − 1}`, and the sum-of-digits function, by Fourier analysis, and proves that such
sets contain the expected number of primes. Its objects are the set `𝒜_k` of the `|D|^k` integers
`∑_{i<k} n_i b^i` with every `n_i ∈ D`; its Fourier transform `S_k(θ) = ∑_{n ∈ 𝒜_k} e(nθ)`, which
is the product `∏_{i<k} φ_D(b^i θ)` of copies of the one-digit polynomial `φ_D(θ) = ∑_{d ∈ D} e(dθ)`;
the normalised modulus `F_k = |S_k|/|D|^k`; and the sum of digits `s_b(n)`.

The headline theorems are these. An exact `ℓ¹` inequality:
`∑_{a < b^k} |S_k(θ + a/b^k)| ≤ L(D)^k` with `L(D) = sup_θ ∑_{t<b} |φ_D(θ + t/b)|`, and a sharper
bound by a certificate for a transfer matrix on windows of `J + 1` digits. A Type I estimate:
`𝒜_k` is equidistributed in residue classes to moduli coprime to `b`, on average over moduli up to
`b^{k(1−α)}`, when the `ℓ¹` exponent `α` is less than `1/2`. Gelfond's theorem: for
`gcd(m, b − 1) = 1` the sum of digits is equidistributed modulo `m` along every arithmetic
progression, with a power saving uniform in the modulus of the progression. Maynard's theorem for
large bases: for `b > 2 000 000` and `D` the complement of one digit,
`∑_{n ∈ 𝒜_k} Λ(n) = κ (b − 1)^k (1 + O_A(k^{−A}))`. Maynard's theorem for base 10: for every
`a₀ ∈ {0, …, 9}` there are constants `0 < c₁ < c₂` such that for every real `X ≥ 4` the number of
primes `p < X` with no decimal digit equal to `a₀` lies between `c₁ X^{log 9/log 10}/log X` and
`c₂ X^{log 9/log 10}/log X`; in particular there are infinitely many such primes.

The base-10 theorem rests on three numerical inputs, each specified here as a finite computation
with its margin (§§4.1, 6.2): two bounds for the transfer matrix of size `10⁴` built from windows of
five digits, `λ ≤ 10^{27/77}` at exponent `1` and `λ ≤ 10^{59/433}` at exponent `235/154`, and the
bound `I₁ + ⋯ + I₉ < 1` for nine integrals of the Buchstab function.

PrimeDetectingSieves supplies the sieve: comparison families, the hypotheses (S), (I_γ) and
(II_{α₁,α₂}), the sieve asymptotic terms, the Type II terms and the lower bound for discarded
terms. CircleMethodThreePrimes supplies Vinogradov's bound for the exponential sum over primes.
AnalyticNumberTheoryPartI supplies the Siegel–Walfisz theorem. SuccessiveMinima supplies
Minkowski's second theorem. IntervalArithmeticAndVerifiedEnclosures supplies enclosures of real
expressions. Tau Ceti supplies the additive character `e` and the distance to the nearest integer.
Mathlib supplies `Nat.digits`.

Layer 0 builds the sets `𝒜_k`, the product formula and the sum of digits. Layer 1 proves the Fourier
estimates in a general base. Layer 2 treats residue classes and Gelfond's theorem. Layer 3 proves
the asymptotic formula for primes in large bases. Layers 4 to 6 treat base 10: the two eigenvalue
bounds and their consequences, the Type II estimate by the circle method on `ℤ/Xℤ`, and the sieve
decomposition with its nine integrals.

## Conventions

1. **Base and digits.** `b ≥ 2` is a natural number and `D` is a finite set of natural numbers with
   `D ⊆ {0, …, b − 1}` and `|D| ≥ 2`. `𝒜_k = 𝒜_k(b, D)` is the image of `D^k` under
   `(n_0, …, n_{k−1}) ↦ ∑_{i<k} n_i b^i`, a `Finset ℕ` named `restrictedDigits b D k`. Its elements
   are the integers with exactly `k` digits from `D`, the leading digits being allowed to vanish
   exactly when `0 ∈ D`.
2. **Mathlib digits.** `Nat.digits b n` lists the digits of `n` with the least significant first
   and without leading zeros; `Nat.digits b 0 = []`. "`n` has no digit `a₀`" means
   `a₀ ∉ Nat.digits b n`; it holds for `n = 0`.
3. **Characters.** `e(x) = exp(2πix)` is `TauCeti.expTwoPiI`, and `‖x‖` is `TauCeti.distInt`, the
   distance from the real `x` to the nearest integer.
4. **Fourier transform.** `φ_D(θ) = ∑_{d ∈ D} e(dθ)` (`digitPoly`),
   `S_k(θ) = ∑_{n ∈ 𝒜_k} e(nθ)` (`restrictedFourier`), and `F_k(θ) = |S_k(θ)|/|D|^k`
   (`normFourier`), a `1`-periodic function with values in `[0, 1]`.
5. **`ℓ¹` bounds.** The pair `(b, D)` *has an `ℓ¹` bound `(α, C)`*, for reals `α ≥ 0` and
   `C ≥ 1`, if `∑_{a < b^k} F_k(β + a/b^k) ≤ C b^{αk}` for every `k ≥ 0` and every real `β`
   (`HasL1Bound`). For `Y = b^k`, `F_Y` denotes `F_k`.
6. **Sum of digits.** `s_b(n) = (Nat.digits b n).sum` (`digitSum`).
7. **Uniformity.** `f ≪ g` means that there is a constant `C` with `|f| ≤ C g` for all values of
   the variables in the stated ranges; `C` may depend on `b`, `D`, on the constants of an assumed
   `ℓ¹` bound, and on the parameters written as subscripts, and on nothing else. Every target
   stated with `≪` is the statement with `C` quantified before the remaining variables.
8. **Base 10.** From Layer 4 on, `b = 10`, `a₀ ∈ {0, …, 9}`, `D = {0, …, 9} ∖ {a₀}`, `X = 10^k`,
   `𝒜 = 𝒜_k`, so `#𝒜 = 9^k = X^{log 9/log 10}`, and `F_X = F_k`. The constant `κ_𝒜` is `10/9` if
   `gcd(a₀, 10) ≠ 1` and `5/6` if `gcd(a₀, 10) = 1`. `n ∼ N` means `N/10 < n ≤ N`. Primes are
   denoted `p`.
9. **Small parameters.** A statement "for all sufficiently small `ε > 0`" has the form: there is
   `ε₀ > 0` such that for every `0 < ε ≤ ε₀` the statement holds, with constants depending on `ε`.
10. **Sieve vocabulary.** Sifted sums `S(w; d, z)`, comparison families, the weights `Λ_ℛ`, the
    boxes `ℛ_X(t)` and the hypotheses (S), (I_γ), (II_{α₁,α₂}) are those of
    PrimeDetectingSieves §§0.1 and 3.1.
11. **Names.** The declarations of [`Suggested.lean`](Suggested.lean) live in
    `TauCetiRoadmap.DigitalFunctionsAndPrimes`. That file declares the definitions and the headline
    theorems; a backticked theorem name that it does not declare is the suggested name of a target
    stated here in prose. The suggested home in Tau Ceti is `TauCeti/NumberTheory/Digital/`.

## Layer 0: digits and the Fourier transform

### 0.1 Integers with restricted digits

Define `restrictedDigits b D k` as in Convention 1. Prove:

- The map `(n_i) ↦ ∑_{i<k} n_i b^i` is injective on `{0, …, b − 1}^k`; hence `#𝒜_k = |D|^k`,
  `𝒜_k ⊆ [0, b^k)` and `𝒜_0 = {0}`.
- Self-similarity: every element of `𝒜_{j+k}` is `m + b^j n` for a unique pair `m ∈ 𝒜_j`,
  `n ∈ 𝒜_k`, and conversely.
- Comparison with Mathlib: for `n < b^k`, `n ∈ 𝒜_k` if and only if every entry of `Nat.digits b n`
  lies in `D` and, in addition, `0 ∈ D` or `(Nat.digits b n).length = k`.
- Missing digits. For `a₀ < b` and `D = {0, …, b − 1} ∖ {a₀}` let
  `𝒩(X) = {n < X : a₀ ∉ Nat.digits b n}` for real `X`. If `a₀ ≠ 0` then `𝒩(b^k) = 𝒜_k`. If
  `a₀ = 0` then `𝒩(b^k)` is the disjoint union of `𝒜_0, …, 𝒜_k`, and for `b ≥ 3` it has
  `((b − 1)^{k+1} − 1)/(b − 2)` elements.
- Size (`card_missingDigit_bounds`): for `b ≥ 3`, `σ = log(b − 1)/log b` and every real `X ≥ 1`,
  `X^σ/(b − 1) ≤ #𝒩(X) ≤ ((b − 1)²/(b − 2)) X^σ`.

*Needs:* Mathlib `Nat.digits`, `Nat.ofDigits`, `Nat.digits_lt_base`, `Nat.ofDigits_digits`,
`Nat.digits_ofDigits`.

**Checks.**

- `b = 10`, `D = {0, …, 9} ∖ {7}`, `k = 2`: `𝒜_2` has `81` elements, among them `5 = 0·10 + 5`.
- `b = 10`, `D = {1, …, 9}`, `k = 2`: `𝒜_2` is the set of the `81` integers in `[11, 99]` without
  a digit `0`, and `5 ∉ 𝒜_2`. `𝒩(100) = {0} ∪ {1, …, 9} ∪ 𝒜_2` has `91 = (9³ − 1)/8` elements;
  `0` belongs to it because `Nat.digits 10 0 = []`.
- The lower bound for `#𝒩(X)` at `b = 10`, `a₀ = 1`, `X = 1`: `𝒩(1) = {0}` has one element and
  `X^σ/9 = 1/9`.

### 0.2 The product formula

Define `digitPoly`, `restrictedFourier` and `normFourier` as in Convention 4. Prove:

- `restrictedFourier_eq_prod`: `S_k(θ) = ∏_{i<k} φ_D(b^i θ)`.
- `F_{j+k}(θ) = F_j(θ) F_k(b^j θ)`, `0 ≤ F_k ≤ 1`, `F_k(θ + 1) = F_k(θ)`, and `F_k ≤ F_j` for
  `j ≤ k`.
- Parseval: `∑_{a < b^k} |S_k(a/b^k)|² = b^k |D|^k` and `∫₀¹ F_k(θ)² dθ = |D|^{−k}`.
- Inversion: for `f : ℕ → ℂ` supported in `[0, b^k)` and `f̂(θ) = ∑_n f(n) e(nθ)`,
  `∑_{n ∈ 𝒜_k} f(n) = b^{−k} ∑_{a < b^k} S_k(a/b^k) f̂(−a/b^k)`.
- For `D = {0, …, b − 1} ∖ {a₀}` and `θ ∉ ℤ`, `φ_D(θ) = (e(bθ) − 1)/(e(θ) − 1) − e(a₀θ)`.

*Needs:* §0.1; Tau Ceti `TauCeti.expTwoPiI`, `TauCeti.expTwoPiI_add`,
`TauCeti.integral_expTwoPiI_intCast`.

**Checks.**

- `D = {0, …, b − 1}`: `𝒜_k = [0, b^k)`, `S_k(a/b^k) = 0` for `0 < a < b^k` and
  `S_k(0) = b^k`; Parseval reads `b^{2k} = b^k · b^k`.
- `b = 10`, `D = {0, 3, 6, 9}`: `φ_D(1/3) = 4` and `10^i/3 ≡ 1/3` modulo `1`, so `F_k(1/3) = 1` for
  every `k`. Every element of `𝒜_k` is divisible by `3`.

### 0.3 The sum of digits

Define `digitSum b n = s_b(n)`. Prove:

- `s_b(m + b^j n) = s_b(m) + s_b(n)` for `m < b^j`.
- `s_b(n) ≡ n` modulo `b − 1` (Mathlib `Nat.modEq_digits_sum`).
- For reals `α`, `θ`: `∑_{n < b^k} e(α s_b(n) + nθ) = ∏_{i<k} ψ(α + b^i θ)` with
  `ψ(x) = ∑_{d<b} e(dx)`.

*Needs:* §0.1; Mathlib `Nat.modEq_digits_sum`.

**Checks.**

- `s_{10}(1999) = 28 ≡ 1 ≡ 1999` modulo `9`.
- `b = 2`, `α = 1/2`, `θ = 0`: `∑_{n < 2^k} (−1)^{s_2(n)} = 0` for `k ≥ 1`, since `ψ(1/2) = 0`.

### Dependencies

Mathlib and Tau Ceti `TauCeti.NumberTheory.CircleMethod.AdditiveCharacter`.

## Layer 1: Fourier estimates in a general base

### 1.1 The sup-norm bound

Assume in this section that `D` contains two consecutive integers. Prove:

- `|φ_D(θ)| ≤ |D| − 8‖θ‖²` for every real `θ`. Route: `|e(dθ) + e((d + 1)θ)| = 2|cos πθ|` and
  `cos πx ≤ 1 − 4x²` for `|x| ≤ 1/2`.
- `F_k(θ) ≤ exp(−(8/|D|) ∑_{i<k} ‖b^i θ‖²)`.
- `normFourier_le_exp` (Maynard 2019, Lemma 10.1; Maynard 2022, Lemma 5.4): there are `c > 0` and
  `C`, depending only on `b`, such that for all `k ≥ 1`, all `q ≥ 2` with `q < b^{k/3}` having a
  prime factor that does not divide `b`, all integers `a` coprime to `q` and all reals `η` with
  `|η| ≤ b^{−2k/3}/2`, `F_k(a/q + η) ≤ C exp(−c k/log q)`. Route: for `i ≤ k/3` the number
  `b^i a/q` is not an integer, so `‖b^i(a/q + η)‖ ≥ 1/(2q)`; if `‖x‖ < 1/(2b)` then
  `‖bx‖ = b‖x‖`; hence every block of `⌈log q/log b⌉ + 1` consecutive `i ≤ k/3` contains one with
  `‖b^i(a/q + η)‖ ≥ 1/(2b)`.

*Needs:* §0.2; Tau Ceti `TauCeti.distInt`.

**Checks.**

- A prime factor outside `b` is needed: for `b = 10` and `D = {0, …, 9} ∖ {a₀}`,
  `F_k(1/2) = |φ_D(1/2)|/9 = 1/9` for every `k ≥ 1`, because `10^i/2` is an integer for `i ≥ 1`.
- Two consecutive digits are needed: for `b = 10`, `D = {0, 3, 6, 9}` and `q = 3`, `F_k(1/3) = 1`
  (§0.2, Checks).

### 1.2 The one-digit constant

Define `digitL1 b D = L(D) = sup_θ ∑_{t<b} |φ_D(θ + t/b)|` and
`α_D = log(L(D)/|D|)/log b`. Prove:

- `sum_norm_restrictedFourier_le`: for all `k` and all real `θ`,
  `∑_{a < b^k} |S_k(θ + a/b^k)| ≤ L(D)^k`. Route: `S_k(θ) = φ_D(θ) S_{k−1}(bθ)`; for
  `a = a′ + b^{k−1} t` with `a′ < b^{k−1}` and `t < b`, the factor `S_{k−1}(b(θ + a/b^k))` does not
  depend on `t`; induct on `k`.
- Consequently `(b, D)` has the `ℓ¹` bound `(α_D, 1)`.
- `L({0, …, b − 1}) ≤ b(log b + 2)`. Route: `|∑_{d<b} e(dx)| ≤ min(b, 1/(2‖x‖))`; of the `b`
  points `θ + t/b` modulo `1`, the two nearest to `0` contribute at most `b` each, and the others
  lie at distances at least `1/b, 1/b, 2/b, 2/b, …`; `∑_{j ≤ (b−1)/2} 1/j ≤ log b`.
- With `s = b − |D|`: `L(D) ≤ b(log b + 2 + s)`; and if `{0, …, b − 1} ∖ D` is an interval of
  integers, `L(D) ≤ 2b(log b + 2)` (Maynard 2022, Lemma 5.1 and Section 8).
- `b ≤ L(D) ≤ b√|D|`, so `1 − log|D|/log b ≤ α_D ≤ 1 − log|D|/(2 log b)`. Route:
  `∑_{t<b} |φ_D(θ + t/b)|² = b|D|` for every `θ`, with `|φ_D| ≤ |D|` for the lower bound and the
  Cauchy–Schwarz inequality for the upper.

*Needs:* §0.2.

**Checks.**

- `b = 2`, `D = {0, 1}`: `∑_t |φ_D(θ + t/2)| = 2|cos πθ| + 2|sin πθ|`, so `L(D) = 2√2` and
  `α_D = 1/2`, the upper bound of the last item. At `θ = 0` and `k = 1` the sum
  `∑_{a<2} |S_1(a/2)|` is `2`, from the term `a = 0`; the supremum over `θ` is `2√2`.
- `b = 10`, `D = {0, …, 9} ∖ {4}`: numerically `L(D) ≈ 25.303` and `α_D ≈ 0.449`. The bound of this
  section gives `10(log 10 + 3) ≈ 53.0`.
- `b = 2 000 001`, `s = 1`: `log((b/(b − 1))(log b + 3))/log b ≈ 0.1973 < 1/5`.

### 1.3 Windows and transfer matrices

Let `J ≥ 1`. For `c = (c₀, …, c_J) ∈ {0, …, b − 1}^{J+1}` define the window supremum

```text
G(c₀, …, c_J) = sup { |φ_D(∑_{j=0}^{J} c_j b^{−j−1} + γ)| / |D| : 0 ≤ γ ≤ b^{−J−1} }
```

(`windowSup b D J c`). The supremum is over the one-sided interval `[0, b^{−J−1}]`. Prove:

- For every real `θ` with base-`b` digits `t₁, t₂, …` after the point (`t_i = ⌊b^i θ⌋ mod b`) and
  every `k`, `F_k(θ) ≤ ∏_{i=1}^{k} G(t_i, …, t_{i+J})`. Route: `b^{i−1}θ` is congruent modulo `1`
  to `∑_{j=0}^{J} t_{i+j} b^{−j−1}` plus a tail in `[0, b^{−J−1}]`.

For a real `t > 0` and a real `λ > 0`, a *window certificate* for `(b, D, J, t)` with value `λ` is
a function `v : {0, …, b − 1}^J → (0, ∞)` such that for every `τ = (τ₁, …, τ_J)`,

```text
∑_{c<b} G(c, τ₁, …, τ_J)^t v(c, τ₁, …, τ_{J−1}) ≤ λ v(τ₁, …, τ_J)
```

(`WindowCertificate b D J t λ M` in `Suggested.lean`, where `M` is a bound for the ratios
`v(τ)/v(σ)`, so `max v/min v ≤ M`). Prove `sum_normFourier_rpow_le_of_certificate`: if a window
certificate with value `λ` exists, then for every `k ≥ 0` and every real `β`,

```text
∑_{a < b^k} F_k(β + a/b^k)^t ≤ (max v / min v) λ^k.
```

Route: for `β ∈ [0, b^{−k})` the first `k` digits of `β + a/b^k` are those of `a` and the others
are those of `b^k β`. Let `R_m(τ)` be the sum over `t₁, …, t_m` of `∏_{i=1}^{m} G(t_i, …, t_{i+J})^t`
with `(t_{m+1}, …, t_{m+J}) = τ`; then `R_0 = 1`,
`R_{m+1}(τ) = ∑_c G(c, τ)^t R_m(c, τ₁, …, τ_{J−1})`, and by induction `R_m ≤ λ^m v/min v`. No
spectral theory is used: the certificate replaces the Perron–Frobenius eigenvalue `λ_{t,J}` of the
`b^J × b^J` matrix `M_t` with entries `G(c, τ)^t` of Maynard 2019, Lemma 10.2, and any `λ` above
`λ_{t,J}` admits a certificate.

Consequences, for a certificate at `t = 1` with value `λ`: `(b, D)` has the `ℓ¹` bound
`(log λ/log b, max v/min v)`. For a certificate at any `t` with value `λ` and every real `B > 0`:
`#{a < b^k : F_k(a/b^k) ≥ 1/B} ≤ (max v/min v) B^t λ^k`.

*Needs:* §0.2.

**Checks.**

- `b = 2`, `D = {0, 1}`, `J = 1`, `t = 1`: `|φ_D(x)|/2 = |cos πx|`, so `G(0, 0) = G(1, 1) = 1` and
  `G(0, 1) = G(1, 0) = √2/2`. The constant function `v = 1` is a certificate with value
  `1 + √2/2 ≈ 1.707`, which is weaker than `L(D)/|D| = √2` from §1.2: a short window loses more
  in the suprema than it gains.
- The interval of `γ` matters numerically. With the two-sided interval `|γ| ≤ b^{−J−1}` the
  first statement of this section stays true, but the base-10 certificates of §4.1 do not exist:
  for `a₀ = 4` the Perron eigenvalues of the two-sided matrices lie above both thresholds (§4.1,
  Checks). The tail `∑_{j>J} t_{i+j} b^{−j−1}` lies in `[0, b^{−J−1}]`, so the one-sided interval
  is all the first statement uses.

### 1.4 Large sieve and hybrid estimates

Assume that `(b, D)` has an `ℓ¹` bound `(α, C₀)`, and write `Y = b^k`. Prove, with constants
depending only on `b`, `α` and `C₀` (Maynard 2019, Lemmas 10.3, 10.5 and 10.6, where `b = 10`
and `α = 27/77`):

- `∫₀¹ F_k(θ) dθ ≤ C₀ Y^{−(1−α)}`, and `∫₀¹ |F_k′(θ)| dθ ≪ Y^α`. Route for the second: the product
  rule gives `|S_k′| ≤ 2πb|D| ∑_{i<k} b^i |S_i(θ)| |S_{k−i−1}(b^{i+1}θ)|`, and
  `∫₀¹ F_i(θ) F_{k−i−1}(b^{i+1}θ) dθ ≤ C₀² b^{1−α} Y^{−(1−α)}` by the `ℓ¹` bound at the two scales.
- For integers `Y₁, Y₂, Y₃ ≥ 1` that are powers of `b` with ratios at most `b^r`:
  `sup_β ∑_{a < Y₁} F_{Y₂}(β + a/Y₃) ≪_r Y₁^α`.
- Large sieve. For `q, Q ≥ 1`, an integer `d ≥ 1` and a real `δ ≥ 0`:
  `sup_β ∑_{a=1}^{q} sup_{|η| ≤ δ} F_k(a/q + β + η) ≪ (1 + δq)(q^α + q Y^{−(1−α)})`;
  `sup_β ∑_{q ≤ Q} ∑_{0<a<q, gcd(a,q)=1} sup_{|η| ≤ δ} F_k(a/q + β + η) ≪ (1 + δQ²)(Q^{2α} + Q² Y^{−(1−α)})`;
  and the same sum restricted to `d ∣ q` is `≪ (1 + δQ²/d)((Q²/d)^α + Q² d^{−1} Y^{−(1−α)})`.
  Route: `F_k ≤ F_u` for `u ≤ k`; the Sobolev inequality
  `sup_I |f| ≤ |I|^{−1} ∫_I |f| + ∫_I |f′|` on intervals of radius `max(δ, 1/(2q))`, respectively
  `max(δ, 1/(2Q²))` and `max(δ, d/(2Q²))`, around the points; and the first item at the scale
  `b^u` nearest to `q`, respectively `Q²` and `Q²/d`, or at `u = k`.
- Hybrid bounds. For `E ≥ 1`, with `η` running over the reals with `|η| ≤ E/Y` and
  `(η + a/q)Y ∈ ℤ`: `∑_{a ≤ q} ∑_η F_k(a/q + η) ≪ (qE)^α + qE Y^{−(1−α)}`, and
  `∑_{q<Q, d∣q} ∑_{a ≤ q, gcd(a,q)=1} ∑_η F_k(a/q + η) ≪ (Q²E/d)^α + Q²E d^{−1} Y^{−(1−α)}`.

*Needs:* §0.2.

**Checks.**

- `q = 1`, `δ = 0` in the first large-sieve bound: `sup_β F_k(β) ≪ 1`, consistent with `F_k(0) = 1`.
- `D = {0, …, b − 1}`: `F_k(θ) = |sin(πYθ)|/(Y|sin πθ|)` and `∫₀¹ F_k` is of order `(log Y)/Y`,
  while the one-digit bound of §1.2 gives `Y^{−(1−α_D)}` with `α_D > 0`: for `b = 2`,
  `α_D = 1/2`.

### Dependencies

Layer 0.

## Layer 2: residue classes

### 2.1 Moduli dividing a power of the base

Prove: for `j ≤ k`, `m ∣ b^j` and every `r`,
`#{n ∈ 𝒜_k : n ≡ r mod m} = |D|^{k−j} #{n ∈ 𝒜_j : n ≡ r mod m}`. In particular
`#{n ∈ 𝒜_k : gcd(n, b) = 1} = |D|^{k−1} #{d ∈ D : gcd(d, b) = 1}` for `k ≥ 1`.

*Needs:* §0.1.

**Checks.**

- `b = 10`, `D = {0, …, 9} ∖ {a₀}`: the number of `n ∈ 𝒜_k` coprime to `10` is `4·9^{k−1}` if
  `a₀ ∈ {0, 2, 4, 5, 6, 8}` and `3·9^{k−1}` if `a₀ ∈ {1, 3, 7, 9}`; these are `κ 9^k` with
  `κ = 4/9` and `κ = 1/3`.

### 2.2 The Type I estimate

Assume that `D` contains two consecutive integers and that `(b, D)` has an `ℓ¹` bound `(α, C₀)`
with `α < 1/2`. Put `X = b^k` and `N_k = #{n ∈ 𝒜_k : gcd(n, b) = 1}`. Prove
`sum_abs_card_dvd_sub_le` (Maynard 2019, Proposition 7.1): for every `A > 0` there is `C` such
that for every `k ≥ 2` and every real `Q ≤ X^{1−α} (log X)^{−2A−2}`,

```text
∑_{q < Q, gcd(q, b) = 1} | #{n ∈ 𝒜_k : q ∣ n, gcd(n, b) = 1} − N_k/q | ≤ C |D|^k (log X)^{−A},
```

and the same with the condition `gcd(n, b) = 1` removed and `|D|^k` in place of `N_k`. Route:
detect `q ∣ n` and `gcd(n, b) = 1` by additive characters to the moduli `dq`, `d ∣ rad(b)`; the
frequencies with denominator dividing `rad(b)` give the main term; the others have the form
`a/(d′q′)` with `q′ > 1`, `q′ ∣ q`, and their contribution is at most
`|D|^k (log X)² sup_{Q₁ ≤ Q} Q₁^{−1} ∑_{q′ ∼ Q₁} ∑_a F_k(a/(d′q′))`. For
`Q₁ > (log X)^{(A+2)/(1−2α)}` use the large sieve of §1.4, which gives
`Q₁^{2α−1} + Q₁ X^{−(1−α)}`; for smaller `Q₁` use §1.1.

*Needs:* §1.1, §1.4, §2.1.

**Checks.**

- The hypothesis `α < 1/2` is used through `Q₁^{2α−1} → 0`. For `b = 10` and one missing digit
  the one-digit constant gives `α_D ≈ 0.449` and the level `X^{0.551}`; §4.2 improves this to
  `X^{50/77}`.
- Moduli sharing a factor with `b` are excluded: for `b = 10`, `D = {1, …, 9}` and `q = 2`,
  `#{n ∈ 𝒜_k : 2 ∣ n} = 4·9^{k−1}`, not `9^k/2`.

### 2.3 Gelfond's theorem

Prove `gelfond_digitSum` (Gelfond 1968, Théorème I): let `b ≥ 2` and `m ≥ 2` with
`gcd(m, b − 1) = 1`, and put

```text
λ = λ(b, m) = log( b sin(π/(2m)) / sin(π/(2bm)) ) / (2 log b),
```

which satisfies `λ < 1`. There is `C`, depending on `b` and `m` only, such that for all natural
`N ≥ 1`, `k ≥ 1` and all integers `ℓ`, `a`,

```text
| #{n < N : n ≡ ℓ mod k, s_b(n) ≡ a mod m} − N/(km) | ≤ C N^λ.
```

The exponent and the constant do not depend on the modulus `k` of the progression.

Route (Gelfond 1968, Lemme I and the proof of Théorème I). Write `ψ(x) = ∑_{d<b} e(dx)`, so that
`|ψ(x)| = |sin(πbx)/sin(πx)|`.

- One-step bound. Let `0 < h < m` and `x` real, and put `β = x + h/m`, `β₁ = bx + h/m`. Then
  `bβ − β₁ = (b − 1)h/m`, which is not an integer because `gcd(m, b − 1) = 1`, so
  `‖bβ − β₁‖ ≥ 1/m` and hence `‖β‖ ≥ 1/(2bm)` or `‖β₁‖ ≥ 1/(2bm)`. On
  `1/(2bm) ≤ ‖y‖ ≤ 1/2` one has `|ψ(y)| ≤ sin(π/(2m))/sin(π/(2bm)) < b`, the left side being the
  value of `|ψ|` at `‖y‖ = 1/(2bm)`, where `|sin(πby)| = sin(π/(2m))`; for this, `|ψ|` is decreasing
  on `[0, 1/(2bm)]` and `|ψ(y)| ≤ 1/sin(π‖y‖)` elsewhere. Since `|ψ| ≤ b`,
  `|ψ(β) ψ(β₁)| ≤ b sin(π/(2m))/sin(π/(2bm)) = b^{2λ}`.
- Blocks. For `r ≥ 0` and every real `θ`, by §0.3,
  `|∑_{n < b^r} e(h s_b(n)/m + nθ)| = ∏_{i<r} |ψ(h/m + b^i θ)| ≤ b · b^{λr}`, pairing consecutive
  factors `i = 2j, 2j + 1` with `x = b^{2j}θ`. Cut `[0, N)` into at most `(b − 1)(1 + log N/log b)`
  blocks `{m′ b^j + n : n < b^j}` with `m′ b^j + b^j ≤ N`, on which
  `s_b(m′ b^j + n) = s_b(m′) + s_b(n)`; summing the block bounds gives
  `|∑_{n<N} e(h s_b(n)/m + nθ)| ≤ C₁ N^λ` with `C₁` depending on `b` and `m`, uniformly in `θ`.
- Characters. Expand the two congruences:
  `#{…} = (km)^{−1} ∑_{t<k} ∑_{h<m} e(−tℓ/k − ha/m) ∑_{n<N} e(h s_b(n)/m + tn/k)`. The terms with
  `h ≠ 0` contribute at most `C₁ N^λ`. The terms with `h = 0` give `#{n < N : n ≡ ℓ mod k}/m`,
  which is `N/(km) + O(1)`.

The source's Théorème I counts `1 ≤ n ≤ x` with the digit modulus written `p` and the base `q`;
the count over `0 ≤ n < N` differs by at most `2`.

*Needs:* §0.3.

**Checks.**

- The coprimality hypothesis is needed: for `b = 10`, `m = 3`, the congruence `s_{10}(n) ≡ n`
  modulo `3` makes `#{n < N : n ≡ 0 mod 3, s_{10}(n) ≡ 1 mod 3} = 0`, not `N/9`.
- `b = 2`, `m = 2`, `k = 1`: `#{n < 2^r : s_2(n) even} = 2^{r−1}` exactly, for `r ≥ 1`.
- `λ(10, 2) = log(10 sin(π/4)/sin(π/40))/(2 log 10) ≈ 0.9774` and `λ(2, 3) ≈ 0.9750`; `λ(b, m) → 1`
  as `m → ∞`, so the exponent is not uniform in `m`.

### Dependencies

Layers 0 and 1.

## Layer 3: primes with restricted digits in large bases

Throughout this layer `D` contains two consecutive integers, `α = α_D` is the exponent of §1.2,
`X = b^k`, and `S_Λ(θ) = ∑_{n=1}^{X} Λ(n) e(nθ)` is `primeExpSum X θ` of CircleMethodThreePrimes
§2.1. Source: Maynard 2022, Sections 4 to 8, where `D` is the complement of one digit; Section 8
of the source describes the changes for a general `D`.

### 3.1 The exponential sum over primes near a rational

Prove: there is an absolute constant `C` such that for every natural `N ≥ 2`, all coprime integers
`a` and `d ≥ 1` and every real `β` with `0 < |β| < 1/d²`,

```text
|primeExpSum N (a/d + β)| ≤ C (N^{4/5} + N^{1/2} (d|β|)^{−1/2} + N (d|β|)^{1/2}) (log N)⁴
```

(Maynard 2022, Lemma 4.2). Route: Dirichlet's theorem with denominators up to `2/(d|β|)` gives
`a′/q` with `|a/d + β − a′/q| ≤ d|β|/(2q)`; since `β ≠ 0` and `|β| < 1/d²`, `a′/q ≠ a/d` and
`1/(2d|β|) ≤ q ≤ 2/(d|β|)`; apply CircleMethodThreePrimes §2.1.

*Needs:* CircleMethodThreePrimes §2.1.

**Checks.**

- `β ≠ 0` is needed: at `a/d = 0/1`, `β = 0` the left side is `ψ(N)`, of order `N`.

### 3.2 Minor arcs

Prove (Maynard 2022, Lemma 6.1): for reals `1 ≤ Δ ≤ Δ₀ ≤ X^{1/2}` and `1 ≤ B ≤ X/(Δ₀Δ)`,

```text
∑_{Δ/2 < d ≤ Δ} ∑_{0<ℓ<d, gcd(ℓ,d)=1} ∑_η |S_k(ℓ/d + η/X) S_Λ(−ℓ/d − η/X)|
    ≪ k⁴ |D|^k X ((ΔB)^{−(1/5−α)} + X^α Δ₀^{−1/2}),
```

where `η` runs over the reals with `B/2 < |η| ≤ B` and `Xℓ/d + η ∈ ℤ`; and the same sum with `η`
restricted instead to `|η| ≤ 1` is `≪ k⁴ |D|^k X (Δ^{−(1/5−α)} + Δ₀^{1/2+2α} X^{−1/2})`. Route:
§3.1 for `S_Λ`, the hybrid bound of §1.4 for `S_k`, and summation over the three terms of §3.1.

*Needs:* §1.2, §1.4, §3.1.

### 3.3 Major arcs

Prove (Maynard 2022, Lemmas 7.1 and 7.2):

- With `c` the constant of §1.1: for `Δ, B ≤ exp(c^{1/2} k^{1/2}/3)`, the sum of
  `|S_k(ℓ/d + η/X) S_Λ(−ℓ/d − η/X)|` over the `d < Δ` having a prime factor that does not divide
  `b`, the `0 < ℓ < d` coprime to `d`, and the reals `|η| ≤ B` with `Xℓ/d + η ∈ ℤ`, is
  `≪ X |D|^k exp(−c^{1/2} k^{1/2})`.
- For every `A > 0` and all `Δ, B ≤ (log X)^A`:
  `X^{−1} ∑ S_k(ℓ/d + c/X) S_Λ(−ℓ/d − c/X) = κ_D |D|^k + O_A(|D|^k (log X)^{−A})`, the sum over
  the `d < Δ` all of whose prime factors divide `b`, the `0 ≤ ℓ < d` coprime to `d`, and the
  integers `|c| < B`, where

  ```text
  κ_D = (b/|D|) · #{d ∈ D : gcd(d, b) = 1} / φ(b).
  ```

  Route: the Siegel–Walfisz theorem for the moduli dividing a power of `b` and §2.1.

*Needs:* §1.1, §2.1; AnalyticNumberTheoryPartI §0.32.

**Checks.**

- `D = {0, …, b − 1} ∖ {a₀}`: `κ_D = b/(b − 1)` if `gcd(a₀, b) ≠ 1` and
  `κ_D = b(φ(b) − 1)/((b − 1)φ(b))` if `gcd(a₀, b) = 1`, the constant of Maynard 2022, Theorem 1.1.
- `D = {0, …, b − 1}`: `κ_D = 1`, and the asymptotic of §3.4 is the prime number theorem
  `ψ(b^k) ∼ b^k`. For `b = 10` this `D` has `α_D ≈ 0.385`, so §3.4 does not apply to it; the Check
  fixes the normalisation only.

### 3.4 The asymptotic formula

Prove `sum_vonMangoldt_restrictedDigits`: let `D` contain two consecutive integers and let
`α_D < 1/5`. For every `A > 0` there is `C` such that for every `k ≥ 1`,

```text
| ∑_{n ∈ 𝒜_k} Λ(n) − κ_D |D|^k | ≤ C |D|^k k^{−A}.
```

Route: by the inversion formula of §0.2, the sum is `X^{−1} ∑_{a<X} S_k(a/X) S_Λ(−a/X)`. Write
`a/X = ℓ/d + β` by Dirichlet's theorem with `d ≤ X^{1/2}` and `|β| ≤ 1/(d X^{1/2})`; use §3.3 when
`max(d, X|β|) < (log X)^{A′}` and §3.2 with `Δ₀ = X^{1/2}` otherwise. The error terms are
`k^5 X^{α−1/4}` and `k⁴ (log X)^{−A′(1/5−α)}`, so `A′ > (A + 5)/(1/5 − α)` suffices.

Prove `sum_vonMangoldt_missingDigit` (Maynard 2022, Theorem 1.1): for `b > 2 000 000`,
`a₀ < b` and `D = {0, …, b − 1} ∖ {a₀}`, the hypotheses hold, by §1.2 with `s = 1`, and the
conclusion reads `∑_{n ∈ 𝒜_k} Λ(n) = κ_D (b − 1)^k + O_A((b − 1)^k k^{−A})`. More generally the
hypotheses hold when `s = b − |D|` satisfies `(b/(b − s))(log b + 2 + s) < b^{1/5}` and
`2s + 1 < b`, and when the complement of `D` in `{0, …, b − 1}` is an interval of `s` integers
with `2b(log b + 2) < (b − s) b^{1/5}`; these are explicit forms of the conditions of Maynard
2022, Theorem 1.3.

*Needs:* §0.2, §1.2, §3.2, §3.3.

**Checks.**

- The statement is about `𝒜_k`, the integers with exactly `k` digits from `D`. For `a₀ = 0` the
  integers below `b^k` with no digit `0` are the union of `𝒜_1, …, 𝒜_k` and `{0}`, and the sum of
  `Λ` over them is `κ_D (b − 1)^k (b − 1)/(b − 2) (1 + o(1))`, not `κ_D (b − 1)^k (1 + o(1))`.
- Two consecutive digits are needed: for `D ⊆ 3ℤ` and `b ≡ 1` modulo `3`, every element of `𝒜_k`
  is divisible by `3` and the sum is at most `k log b`, from the powers of `3`, while
  `κ_D |D|^k > 0` for `b = 10` and `D = {0, 3, 6, 9}`.
- The threshold: `log((b/(b − 1))(log b + 3))/log b` is decreasing in `b` and is `≈ 0.1973` at
  `b = 2 000 001`. At `b = 10` it is `≈ 0.770`.

### Dependencies

Layers 0, 1 and 2; CircleMethodThreePrimes §2.1; AnalyticNumberTheoryPartI §0.32.

## Layer 4: base 10, the Fourier input

Conventions 8 and 9 are in force from here on. Source: Maynard 2019, Sections 8 and 10.

### 4.1 Two verified eigenvalue bounds

Take `b = 10`, `J = 4`, so that windows have five digits, there are `10⁴` states and `10⁵` window
suprema `G(c₀, …, c₄)` for each `a₀`, each a supremum over the one-sided interval
`0 ≤ γ ≤ 10^{−5}` of §1.3. Prove, for each `a₀ ∈ {0, …, 9}`:

- `exists_windowCertificate_one`: there is a window certificate for `(10, D, 4, 1)` with a value
  `λ₁ = 224207/100000` and `max v/min v ≤ 2`; and `λ₁^{77} < 10^{27}`.
- `exists_windowCertificate_moment`: there is a window certificate for `(10, D, 4, 235/154)` with
  value `λ₂ = 1368543/1000000` and `max v/min v ≤ 2`; and `λ₂^{433} < 10^{59}`.

Each target is a finite statement free of spectral theory: a vector `v` with `10⁴` positive
rational entries and the `10⁴` inequalities `∑_{c<10} G(c, τ)^t v(c, τ₁, τ₂, τ₃) ≤ λ v(τ)`,
that is, `M_t v ≤ λ v` entrywise for the nonnegative matrix `M_t` with entries `G(c, τ)^t`.

Where the numbers come from. Maynard 2019 proves Lemma 10.3 from the numerical statement
`λ_{1,4} < 2.24190 < 10^{27/77}` and Lemma 10.4 from
`λ_{235/154,4} < 1.36854 < 10^{59/433}`, for all `a₀`, where `λ_{t,4}` is the largest eigenvalue of
the matrix `M_t` of its Lemma 10.2. The statement of Lemma 10.2 prints the two-sided range
`|γ| ≤ 10^{−J−1}` in the definition of `G`; its proof uses `G` only for `γ` in
`[0, 10^{−J−1}]`, the range of the tail of a decimal expansion, and the numerical constants of
Lemmas 10.3 and 10.4 are those of the one-sided range (the two-sided values, given in the
Checks, exceed the thresholds). Here `10^{27/77} = 2.2420709…` and `10^{59/433} = 1.3685436…`. The
exponents `27/77` and `59/433` enter all subsequent estimates only through these two
inequalities.

Margins. Certified enclosures (ball arithmetic, with entrywise upper and lower bounds for `G` and
the Collatz–Wielandt bounds `min_τ (M_t v)(τ)/v(τ) ≤ λ_{t,4} ≤ max_τ (M_t v)(τ)/v(τ)`) give the
following upper bounds for the Perron eigenvalues, the worst cases being `a₀ = 4` and `a₀ = 5`,
which give equal values by the symmetry `a₀ ↦ 9 − a₀`:

| `a₀`               | 0, 9        | 1, 8        | 2, 7        | 3, 6        | 4, 5        |
|--------------------|-------------|-------------|-------------|-------------|-------------|
| `λ_{1,4} ≤`        | 2.04124396  | 2.18699037  | 2.22260545  | 2.21739158  | 2.24189407  |
| `λ_{235/154,4} ≤`  | 1.33286283  | 1.35655263  | 1.36462419  | 1.36645257  | 1.36853949  |

For `a₀ = 4` the enclosures are `λ_{1,4} ∈ [2.241894034, 2.241894068]` and
`λ_{235/154,4} ∈ [1.368539472, 1.368539487]`. The vectors that certify these bounds have
`max v/min v < 1.43`. The margins are therefore about `1.8 · 10^{−4}` for `λ₁`, relative
`8 · 10^{−5}`, and about `4.2 · 10^{−6}` for `λ₂`, relative `3 · 10^{−6}`. The rationals
`224207/100000` and `1368543/1000000` lie `1.8 · 10^{−4}` and `3.5 · 10^{−6}` above the certified
values. The source's stated bounds `2.24190` and `1.36854` leave `6 · 10^{−6}` and `5 · 10^{−7}`.

Route for the computation. For each of the `10⁵` windows compute a rational `Ḡ ≥ G`, and for the
second target a rational `Ḡ₂` with `Ḡ₂^{154} ≥ Ḡ^{235}`; find `v` numerically, as a rational
approximation to the Perron eigenvector of the matrix with entries `Ḡ` or `Ḡ₂`; check the `10⁴`
inequalities of §1.3, each with ten terms, in exact rational arithmetic. Since the relative margin
for `λ₂` is `3 · 10^{−6}` and `G` enters to the power `235/154`, the enclosures `Ḡ` must be
accurate to about `10^{−7}` on the windows that carry the Perron mass; a uniform accuracy of
`2 · 10^{−7}` suffices. For `Ḡ`: the function `f = |φ_D|²` is a trigonometric polynomial with
`|f″| ≤ 81 (18π)²`, and `sup_{[x, x+h]} f ≤ max(f(x), f(x + h)) + h² sup|f″|/8`; with the window
`[x, x + 10^{−5}]` cut into four pieces this bounds `81 G²` to within `2.1 · 10^{−7}`, given
enclosures of `cos` and `sin` at the `4 · 10⁵` endpoints, and a finer subdivision is available for
the windows where `G` is small.

*Needs:* §1.3; IntervalArithmeticAndVerifiedEnclosures §2.2, §4.2; Mathlib `Real.cos_bound`,
`Real.sin_bound`.

**Checks.**

- `(224207/100000)^{77} < 10^{27} < (224208/100000)^{77}` and
  `(1368543/1000000)^{433} < 10^{59} < (1368544/1000000)^{433}`.
- The targets are false for the two-sided definition of `G`. With the suprema over
  `|γ| ≤ 10^{−5}`, the certified enclosures for `a₀ = 4, 5` are
  `λ_{1,4} ∈ [2.242082198, 2.242082231]`, above `10^{27/77} = 2.2420709…`, and
  `λ_{235/154,4} ∈ [1.368654686, 1.368654701]`, above `10^{59/433} = 1.3685436…`. A positive `v`
  with `M_t v ≤ λ v` forces `λ ≥ λ_{t,4}`, so no certificate with the target values exists. The
  second excess cannot be absorbed elsewhere: §5.2 needs
  `(23/80)(235/154) + log λ₂/log 10 < 23/40`, that is `λ₂ < 1.3686187`.
- `a₀ = 0`: the one-digit constant already gives `L(D)/9 ≈ 2.2098 < 10^{27/77}`; for `a₀ = 4` it
  gives `2.811`, and five-digit windows are what bring it below the threshold.

### 4.2 Consequences

Prove, from §4.1, §1.3 and §1.4 (Maynard 2019, Lemmas 10.3 to 10.6):

- `hasL1Bound_ten`: `(10, D)` has an `ℓ¹` bound `(27/77, C₀)`. In particular
  `sup_β ∑_{a<Y} F_Y(β + a/Y) ≪ Y^{27/77}` and `∫₀¹ F_Y ≪ Y^{−50/77}`.
- The moment bound: for every real `B > 0`, `#{a < Y : F_Y(a/Y) ≥ 1/B} ≪ B^{235/154} Y^{59/433}`.
- The large sieve and hybrid bounds of §1.4 with `α = 27/77`, `1 − α = 50/77` and `2α = 54/77`.

*Needs:* §1.3, §1.4, §4.1.

**Checks.**

- `27/77 < 9/25`: the Type I level `50/77` of §4.4 exceeds `1 − 9/25 = 16/25`, by `18/1925`. This
  is the inequality `γ > 1 − θ₁` of PrimeDetectingSieves §3.4.
- At `B = 1` the moment bound says that at most `C Y^{59/433}` frequencies have `F_Y(a/Y) = 1`;
  there is at least one, `a = 0`.

### 4.3 The alternative hybrid bound

Prove (Maynard 2019, Lemma 10.7): let `Δ, E, Y, Q₁, Q₂ ≥ 1` with `Δ`, `E`, `Y`, `Q₁` powers of `10`
and `ΔE ≤ Y`. Let `q₁ ∼ Q₁` with `gcd(q₁, 10) = 1` and let `d ∼ Δ` divide a power of `10`. Then

```text
∑_{q₂ ∼ Q₂, gcd(q₂, 10) = 1} ∑_{a < dq₁q₂, gcd(a, dq₁q₂) = 1} ∑_η F_Y(a/(dq₁q₂) + η)
    ≪ (ΔE)^{27/77} (Q₁Q₂²)^{1/21} + E^{5/6} Δ^{3/2} Q₁Q₂² Y^{−10/21},
```

where `η` runs over the reals with `|η| ≤ E/Y` and `(η + a/(dq₁q₂))Y ∈ ℤ`. Route: factor
`F_Y ≤ F_{E′}(Δ′V²θ) F_{Δ′}(θ) F_{V²}(Δ′θ)` with `V² ≈ Y/(ΔE)`, bound `F_{V²}(θ) = F_V(θ) F_V(Vθ)`
by `F_V(θ)² + F_V(Vθ)²`, and apply the large sieve in `L²`, where `∫₀¹ F_R² = 9^{−r}` for
`R = 10^r` (§0.2).

*Needs:* §0.2, §1.4, §4.2.

**Checks.**

- The exponent `1/21` comes from `20/21 < log 9/log 10`, that is, `10^{20} < 9^{21}`. The exponents
  `3/2` and `5/6` come from `1 + 10/21 < 3/2` and `27/77 + 10/21 = 191/231 < 5/6`.
- For `gcd(q, 10) = 1` and `E = 1` the bound reads `q^{1/21} + q Y^{−10/21}`, against `q^{27/77}`
  from §4.2: the gain is in the aspect of denominators coprime to `10`.

### 4.4 Type I information

Prove (Maynard 2019, Proposition 7.1): for every `A > 0`, `k ≥ 2` and
`Q ≤ X^{50/77} (log X)^{−2A−2}`,

```text
∑_{q < Q, gcd(q, 10) = 1} | #{n ∈ 𝒜 : q ∣ n, gcd(n, 10) = 1} − κ #𝒜/q | ≪_A #𝒜 (log X)^{−A},
```

with `κ = 4/9` if `gcd(a₀, 10) ≠ 1` and `κ = 1/3` if `gcd(a₀, 10) = 1`. This is §2.2 with the `ℓ¹`
bound of §4.2 and the count of §2.1.

*Needs:* §2.1, §2.2, §4.2.

**Checks.**

- `κ = (2/5) κ_𝒜` in both cases: `(2/5)(10/9) = 4/9` and `(2/5)(5/6) = 1/3`. The factor `2/5` is
  `φ(10)/10`, and the main term is `ρ φ(P) X/(Pq)` of PrimeDetectingSieves §3.1 with `P = 10` and
  `ρ = κ_𝒜 #𝒜/X`.

### Dependencies

Layers 0, 1 and 2; IntervalArithmeticAndVerifiedEnclosures §§2.2, 4.2.

## Layer 5: base 10, the Type II estimate

Source: Maynard 2019, Sections 9 and 11 to 15. Fix `η > 0` and an integer `2 ≤ ℓ ≤ 2/η`. For a set
`ℛ ⊆ ℝ^ℓ` put `S_ℛ(θ) = ∑_{n<X} Λ_ℛ(n) e(nθ)`, with `Λ_ℛ` normalised by `log X`
(PrimeDetectingSieves §3.1), and write `S_𝒜 = S_k`. By §0.2,

```text
∑_{n ∈ 𝒜} Λ_ℛ(n) = X^{−1} ∑_{a<X} S_𝒜(a/X) S_ℛ(−a/X).
```

For a real `C > 0` the *major arcs* are
`𝔐(C) = {0 ≤ a < X : |a/X − r/q| ≤ (log X)^C/X for some integers r and 1 ≤ q ≤ (log X)^C}`. The
*exceptional set* is `ℰ = {0 ≤ a < X : F_X(a/X) ≥ X^{−23/80}}`. For reals `Q ≥ 1` and `E ≥ 0`,
`ℱ(Q, E)` is the set of `0 ≤ a < X` with `a/X = r/q + ν` for some coprime `r`, `q` with `q ∼ Q` and
`E/(10X) < |ν| ≤ E/X`, the condition on `ν` being `ν = 0` when `E = 0`.

Throughout this layer `ε₀ = 10^{−5}` and `0 < ε ≤ ε₀`, and every implied constant may depend on
`ε` (Convention 9); one `ε` is used in all sections. The smallest margin used is
`(23/80)(73/308) − 59/866 = 127/10669120`, in §5.2; the other margins of §§5.2 to 5.5 are larger.

### 5.1 Major arcs

Prove (Maynard 2019, Proposition 9.1): for every `C > 0`, uniformly in the boxes `ℛ_X(t)` of
PrimeDetectingSieves §3.1 with `t_j ≥ η/2` and `t₁ + ⋯ + t_{ℓ−1} < 1 − η/2`,

```text
X^{−1} ∑_{a ∈ 𝔐(C)} S_𝒜(a/X) S_{ℛ_X(t)}(−a/X)
    = κ_𝒜 (#𝒜/X) ∑_{n<X} Λ_{ℛ_X(t)}(n) + O_{C,η}(#𝒜 (log X)^{−C}).
```

Route: for large `X` each `a ∈ 𝔐(C)` determines a unique reduced fraction `r/q` with
`q ≤ (log X)^C` and `|a/X − r/q| ≤ (log X)^C/X`, since distinct such fractions differ by at least
`(log X)^{−2C}`; split according to whether `q ∣ X`. If `q ∤ X` then, for
large `k`, `q` has a prime factor other than `2` and `5`, and §1.1 gives
`F_X(a/X) ≪ exp(−(log X)^{1/2})`. If `q ∣ X` and `a/X ≠ r/q`, then `a/X = r/q + c/X` with a nonzero
integer `c`, and `S_{ℛ_X(t)}(a/X) ≪ X (log X)^{−4C}` by the prime number theorem in short intervals
and progressions applied to the largest prime variable, whose range in `ℛ_X(t)` is an interval. If
`a/X = r/q` with `q ∣ X`, the Siegel–Walfisz theorem gives
`S_{ℛ_X(t)}(r/q) = (μ(q)/φ(q)) ∑_n Λ_{ℛ_X(t)}(n) + O(X (log X)^{−4C})`, only `q ∈ {1, 2, 5, 10}`
contribute, and `10/φ(10)` times `#{m ∈ 𝒜 : gcd(m, 10) = 1}` is `κ_𝒜 #𝒜` by §2.1.

*Needs:* §0.2, §1.1, §2.1; PrimeDetectingSieves §3.1; AnalyticNumberTheoryPartI §0.32.

**Checks.**

- `κ_𝒜 = (10/4)(4/9) = 10/9` if `gcd(a₀, 10) ≠ 1` and `κ_𝒜 = (10/4)(3/9) = 5/6` otherwise.
- The weight `Λ_ℛ`, not an indicator, is what allows a saving of an arbitrary power of `log X`
  when `c ≠ 0`: the sum `∑_{1 ≤ j < 1/Δ} e(jΔc)` over short intervals of relative length `Δ` is
  `−1` for integers `c` not divisible by the integer `1/Δ`; here `0 < |c| ≤ (log X)^C < 1/Δ`.

### 5.2 Generic minor arcs

Prove (Maynard 2019, Lemmas 12.1 and 12.2 and Proposition 9.2), for all sufficiently small
`ε > 0`:

- For every set `ℛ ⊆ ℝ^ℓ` and every real `T ≥ 1`:
  `#{a < X : |S_ℛ(a/X)| ≥ X/T} ≤ T² (log X)^{2ℓ}`. Route: Parseval,
  `∑_{a<X} |S_ℛ(a/X)|² = X ∑_{n<X} Λ_ℛ(n)²`, and `Λ_ℛ(n) ≤ ℓ! (log n/ℓ)^ℓ ≤ (log X)^ℓ`.
- `#ℰ ≪ X^{23/40−ε}` and `∑_{a ∈ ℰ} F_X(a/X) ≪ X^{23/80−ε}`.
- `X^{−1} ∑_{a<X, a ∉ ℰ} |F_X(a/X) S_ℛ(−a/X)| ≪_η X^{−ε}`, uniformly in `ℛ`.

Route: the `a` with `F_X(a/X) ≤ X^{−3}` or `|S_ℛ(a/X)| ≤ X^{−1}` contribute `O(X^{−1})`; split the
others dyadically according to the sizes `1/B` of `F_X(a/X)` and `X/T` of `|S_ℛ(a/X)|`, which
leaves `O((log X)²)` ranges, and use the moment bound of §4.2 and the first item.

*Needs:* §0.2, §4.2; PrimeDetectingSieves §3.1.

**Checks.** The items hold by small rational margins, which bound `ε₀`:

- `(23/80)(235/154) + 59/433 < 23/40`, with difference exactly `127/5334560 ≈ 2.4 · 10^{−5}`;
  subtracting `23/80`
  from both sides gives `(23/80)(81/154) + 59/433 < 23/80`, the inequality behind the bound for
  `∑_{a ∈ ℰ} F_X(a/X)`.
- `(23/80)(73/308) > 59/866`, with difference exactly `127/10669120 ≈ 1.2 · 10^{−5}`, which is
  above `ε₀ = 10^{−5}`: for `B ≥ X^{23/80}` the bound
  `min(B^{235/154} X^{59/433}, T²)/(BT)` is largest at `T² = B^{235/154} X^{59/433}`, where it is
  `B^{−73/308} X^{59/866}`.

### 5.3 Frequencies generating lattices

For `N, K ≥ 1` and `δ > 0` let `𝓑₁(N, K, δ)` be the set of pairs `(a₁, a₂)` of integers in
`[0, X)` for which some rank-`2` lattice `Λ ⊆ ℤ³` contains at least `δKN²` points `n` with
`|n| ≤ N` and `|n₁a₁ + n₂a₂ + n₃X| ≤ δX`, not all on one line through the origin. Prove
(Maynard 2019, Proposition 13.3), for all sufficiently small `ε > 0`: if `X^{17/40} ≤ NK`,
`δ ≥ N/X`, `Q ≤ X^{1/2}` and `0 ≤ E ≤ 100 X^{1/2}/Q`, then

```text
∑ F_X(a₁/X) F_X(a₂/X) ≪ (log X)⁵ (Q + E)^{−ε/4} X/(NK),
```

the sum over `(a₁, a₂) ∈ 𝓑₁(N, K, δ)` with `a₁, a₂ ∈ ℱ(Q, E) ∩ ℰ`. The steps (Maynard 2019,
Lemmas 14.1 to 14.4):

- Simultaneous approximation: every `(a₁, a₂) ∈ 𝓑₁(N, K, δ)` with `δ ≥ N/X` has
  `a_i/X = r_i/q + O(1/(NKq))` for `i = 1, 2`, with one integer `q ≪ X/(NK)`.
- If `𝓑₁(N, K, δ)` meets `ℱ(Q, E)²`, with `Q ≤ X^{1/2}` and `E ≤ 100 X^{1/2}/Q`, then
  `Q + E ≪ (X/(NK))²`.
- The sum is `≪ (log X)⁵` times the supremum, over powers of `10`
  `Q₁, G₁, G₂, Δ₀, Δ₁, E₀ ≥ 1` with `Q₁G₁G₂Δ₀Δ₁E₀ ≪ X/(NK)` and `G₁ ≪ G₂`, of
  `∑_{d₀ ∼ Δ₀, d₁ ∼ Δ₁} min(S₁S₂, S₁S₃)`, the `d_i` running over the integers `2^u 5^v`, with
  `S₁, S₂, S₃` as displayed below.
- `min(S₁S₂, S₁S₃) ≪ (Q₁G₁G₂Δ₀Δ₁)^{1−ε} E₀^{1−ε}`, by the hybrid bounds of §4.2, the alternative
  hybrid bound of §4.3, the bounds for `ℰ` of §5.2, and the divisor bound, which gives
  `N(a, d₀) ≪_ε Q₀^ε + Q₀^{1+ε}/(Δ₀Δ₁NK)` with `Q₀ = Q₁G₁G₂Δ₀Δ₁`; a denominator `d₀q′g₂` of `S₂`
  arises from `X^{o(1)}` factorisations, which the power margins absorb.
- Conclusion: `O(Q₀^{ε/2})` choices of `d₀, d₁`, `Q₀E₀ ≪ X/(NK)` and `Q + E ≪ (X/(NK))²` turn
  `(X/(NK))^{1−ε/2}` into `(Q + E)^{−ε/4} X/(NK)`.

```text
S₁ = sup_{q′ ∼ Q₁, gcd(q′,10)=1} ∑_{g₁ ∼ G₁, gcd(g₁,10)=1} ∑_{r < d₀d₁q′g₁, gcd(r, d₀d₁q′g₁)=1} ∑_ν F_X(r/(d₀d₁q′g₁) + ν)
S₂ = ∑_{q′ ∼ Q₁, gcd(q′,10)=1} ∑_{g₂ ∼ G₂} ∑_{r < d₀q′g₂, gcd(r, d₀q′g₂)=1} ∑_ν F_X(r/(d₀q′g₂) + ν)
S₃ = ∑_{a ∈ ℰ} F_X(a/X) N(a, d₀)
N(a, d) = #{q ∼ Q₁ : |a/X − r/(qdg)| ≤ E₀/X for some g ∼ G₂ and some r with gcd(r, dqg) = 1}
```

In `S₁` and `S₂` the variable `ν` runs over the reals with `|ν| ≤ E₀/X` for which `X` times the
argument of `F_X` is an integer.

*Needs:* §4.2, §4.3, §5.2.

**Checks.**

- `17/40 = 1 − 2 · (23/80)`. For `NK ≤ X^{17/40+ε}` the bound `(∑_{a∈ℰ} F_X(a/X))² ≪ X^{23/40−2ε}`
  of §5.2 is already at most `X^{1−ε}/(NK)` (§5.5). Inside the proof `NK ≥ X^{17/40}` enters
  through `(22/21)(23/40) < 50/77` (difference `31/660`), `13/32 < 17/40` (difference `3/160`) and
  `(1/2)(23/40) < 3/10` (difference `1/80`).

### 5.4 Frequencies generating lines

Let `𝓑₂(N, K, δ)` be the set of pairs `(a₁, a₂)` of integers in `[0, X)` for which some line
through the origin contains at least `δKN²` integer points `n` with `|n| ≤ N` and
`|n₁a₁ + n₂a₂ + n₃X| ≤ δX`. Prove (Maynard 2019, Proposition 13.4), for all sufficiently small
`ε > 0`: if `N ≥ X^{9/25}`, `δ ≥ N/X`, `K ≥ 1` and `1 ≤ B ≤ X^{23/80}`, then

```text
∑ F_X(a₁/X) F_X(a₂/X) ≪ X^{1−ε}/(NK),
```

the sum over `(a₁, a₂) ∈ 𝓑₂(N, K, δ)` with `F_X(a_i/X) ∼ 1/B` for `i = 1, 2`. The steps
(Maynard 2019, Lemmas 15.1 and 15.2):

- If `0 < δ < 1`, `δ ≥ N/X` and `NK ≥ X^{17/40}`, every `(a₁, a₂) ∈ 𝓑₂(N, K, δ)` satisfies
  `v₁a₁ + v₂a₂ + v₃X + v₄ = 0` for integers `v_i ≪ X/(N²K)`, not all zero.
- For every set `𝒞` of integers in `[0, X)`, every real `V ≥ 1` and every `ε′ > 0`, the number of
  pairs in `𝒞²` satisfying such a relation with `|v_i| ≤ V` is
  `≪_{ε′} X^{ε′} ((#𝒞)^{5/4} V² + (#𝒞)^{3/2} V³ X^{−1/2})`.

Route: put `ℰ′ = {a < X : F_X(a/X) ∼ 1/B}`, so `#ℰ′ ≪ B^{235/154} X^{59/433}` (§4.2). If
`NK ≤ X^{57/80}/B`, bound the sum by `(#ℰ′)²/B² ≪ B^{81/77} X^{118/433} ≪ B X^{23/80−ε}`, which is
at most `X^{1−ε}/(NK)`. Otherwise `NK ≥ X^{17/40}`; `𝓑₂(N, K, δ)` is empty unless `δ < 1`, because
a line carries at most `2N + 1` points of norm at most `N`. The first item then gives relations
with `|v_i| ≤ V ≍ X/(N²K)`, and the second item with `𝒞 = ℰ′` and `X/(NK) ≪ B X^{23/80}` bounds the
sum by `X^{o(1)} (X^{23/32}/N² + X^{15/16}/N³) X/(NK)`, the worst case being `B = X^{23/80}`.

*Needs:* §4.2, §5.2.

**Checks.**

- `(4/77)(23/80) + 118/433 < 23/80`, with difference `127/2667280 ≈ 4.8 · 10^{−5}`.
- `2 · (9/25) − 23/32 = 1/800` and `3 · (9/25) − 15/16 = 57/400`: the first term alone requires
  `N > X^{23/64}`, and `9/25 − 23/64 = 1/1600`, so `9/25` is admissible with room `1/1600`.

### 5.5 Exceptional minor arcs: reduction to pairs of frequencies

Prove (Maynard 2019, Lemma 13.1), for all sufficiently small `ε > 0`: let `N, M, Q ≥ 1` and
`E ≥ 0` satisfy `X^{9/25} ≤ N ≤ X^{17/40}`, `Q ≤ X^{1/2}`, `NM ≤ 1000X`, `E ≤ 100 X^{1/2}/Q`, and
`E ≥ 1/X` or `E = 0`. Then for all 1-bounded sequences `α_n`, `β_m`, `γ_a`,

```text
∑_{a ∈ ℱ(Q,E) ∩ ℰ} ∑_{n ∼ N} ∑_{m ∼ M} F_X(a/X) α_n β_m γ_a e(−anm/X) ≪ X (log X)^{C′} (Q + E)^{−ε/10},
```

with an absolute constant `C′`.

Prove from it (Maynard 2019, Proposition 9.3): let `9/25 < α₁ < α₂ < 17/40`. For every `A > 0`
there is `C₀ = C₀(A, η, α₁, α₂)` such that for every `C ≥ C₀`, uniformly in the boxes `ℛ_X(t)` of
§5.1 for which some `I ⊆ {1, …, ℓ − 1}` has `∑_{j ∈ I} t_j ∈ [α₁, α₂] ∪ [1 − α₂, 1 − α₁]`, and
uniformly in sets `ℰ′ ⊆ [0, X)` of integers,

```text
X^{−1} ∑_{a ∈ ℰ′, a ∉ 𝔐(C)} S_𝒜(a/X) S_{ℛ_X(t)}(−a/X) ≪_{η,A,α₁,α₂} #𝒜 (log X)^{−A}.
```

The source states this for `#ℰ′ ≤ X^{23/40}` and the window `[9/25 + ε, 17/40 − ε]`; the form here
follows from the same argument. Route for the second from the first: the part `a ∈ ℰ′ ∖ ℰ` is
`≪_η #𝒜 X^{−ε}` by §5.2; for `a ∈ ℰ′ ∩ ℰ` apply the first item with
`ε = min(ε₀, α₁ − 9/25, 17/40 − α₂)` and `γ_a` the indicator of `ℰ′`. By Dirichlet's theorem
every `a` lies in some `ℱ(Q, E)` with `Q ≤ X^{1/2}`, and `a ∉ 𝔐(C)` forces `Q + E ≥ (log X)^C`.
Write `Λ_{ℛ_X(t)}(n)` as a sum over `n = n₁n₂p` with `n₁` the product of the primes indexed by `I`;
remove the condition `n₁n₂p < X` by Perron's formula; since `ℓδ → 0`, eventually `n₁` or `n₂p`
lies in `[X^{9/25}, X^{17/40}]`. With `Q + E ≥ (log X)^C`, the bound
`X (log X)^{C′+6} (Q + E)^{−ε/20}` is `≪ X (log X)^{−A}` once `Cε/20 ≥ A + C′ + 6`.

Route for the first. By the Cauchy–Schwarz inequality in `m` it suffices to bound, for `ℰ″` the
part of `ℰ` with `F_X(a/X) ∼ 1/B`,

```text
∑_{a₁, a₂ ∈ ℱ ∩ ℰ″} F_X(a₁/X) F_X(a₂/X) ∑_{n₁, n₂ ≤ N} min(X/N, ‖(a₁n₁ − a₂n₂)/X‖^{−1}).
```

A pair with inner sum of order `N²K` has, for some `δ ≥ N/X`, at least `δN²K/log X` integer
vectors `n` with `|n| ≤ 10N` and `|n₁a₁ + n₂a₂ + n₃X| ≤ δX`. Pairs with `NK ≤ X^{17/40+ε}` are
handled by `(∑_{a ∈ ℰ} F_X(a/X))² ≪ X^{23/40−2ε}` (§5.2). For the others (then `K ≫ X^ε`) prove
the geometry of numbers lemma (Maynard 2019, Lemma 13.2): there is `K₀` such that for a unit
vector `u ∈ ℝ³`, `N > 1 > δ > 0` and `K > K₀`, if the slab `{v : |v| ≤ N, |v·u| ≤ δ}` contains at
least `δKN²` integer points, then a sublattice of `ℤ³` of rank at most `2` contains at least
`δKN²/2` of them.

Route for the lemma, with `K₀ = 9500`: let `φ(v) = v + (N/δ − 1)(v·u)u` and `Λ₁ = φ(ℤ³)`, of
covolume `N/δ`. Then `|φ(v)|² = |v − (v·u)u|² + (N/δ)²(v·u)² ≤ 2N²` on the slab. Suppose the
integer points of the slab span `ℝ³`. Then the third successive minimum of `Λ₁` for the unit ball
is at most `2N`. Take a basis `v₁, v₂, v₃` of `Λ₁` with `|v_i| ≤ max(1, i/2) λ_i ≤ 3N`
(`ZLattice.exists_basis_mem_smul_successiveMin`). The upper half of Minkowski's second theorem
gives `|v₁||v₂||v₃| ≤ (3/2) λ₁λ₂λ₃ ≤ (9/π) N/δ`. The lower half (SuccessiveMinima §2.1),
`λ₁λ₂λ₃ · (4π/3) ≥ (8/3!) N/δ`, with `|v₁||v₂||v₃| ≥ λ₁λ₂λ₃` (the `i`-th shortest of three
independent vectors has length at least `λ_i`), gives `|v₁||v₂||v₃| ≥ N/(πδ)`. By Cramer's rule the
coordinates of `x ∈ Λ₁` with `|x| ≤ 2N` in this basis satisfy
`|n_i| ≤ 2N ∏_{j≠i} |v_j|/(N/δ) ≤ (18/π) N/|v_i|`. Since `1 ≤ 3N/|v_i|`, the number of such `x`
is at most `∏_i (36/π + 3) N/|v_i| ≤ π (36/π + 3)³ δN²`, which is less than `9500 δN²`. So for
`K > 9500` the points span a subspace `W` of dimension at
most `2`, and the lattice `ℤ³ ∩ W` contains all of them. The source proves the lemma with a
reduced basis and the points with `n₃ = 0`.

Application: run the dyadic decomposition in `δ` from `δ ≥ 10N/X`. Then `δ < 1`, since the count
is at most `(2N + 1)²(2δ + 1)`. Apply the lemma with radius `10N`, `u = a/|a|` for
`a = (a₁, a₂, X)` and thickness `δX/|a| ∈ [δ/√3, δ]`. The rank-`≤ 2` lattice puts `(a₁, a₂)` in
`𝓑₁(10N, K′, δ)` if its points are not all on a line, and in `𝓑₂(10N, K′, δ)` otherwise, with
`K′ = K/(1000 log X)`; §5.3 and §5.4 apply.

*Needs:* §5.2, §5.3, §5.4; PrimeDetectingSieves §3.1; Tau Ceti `TauCeti.distInt`,
`ZLattice.successiveMin`, `ZLattice.exists_basis_mem_smul_successiveMin`,
`ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume`; SuccessiveMinima §2.1.

**Checks.**

- The two intervals for `∑_{j ∈ I} t_j` are exchanged by `x ↦ 1 − x`, and
  `[α₁, α₂] ∪ [1 − α₂, 1 − α₁]` is the hypothesis on `t` in (II_{α₁,α₂}) of PrimeDetectingSieves
  §3.1; at the endpoints, `1 − 17/40 = 23/40` and `1 − 9/25 = 16/25`.
- `u = (0, 0, 1)` and `0 < δ < 1`: the integer points of the slab are the `(v₁, v₂, 0)` with
  `v₁² + v₂² ≤ N²`, about `πN² = δ(π/δ)N²` of them. They span a plane, so rank `2` cannot be
  lowered to `1`.

### 5.6 Type II information

Let `a₀ ∈ {0, …, 9}`. The *digit family* is the comparison family of PrimeDetectingSieves §3.1 with
index `k ∈ ℕ`, `k ≥ 1`, filter `atTop`, `X = 10^k`, `P = 10`, `a(n) = 1` if `n ∈ 𝒜_k`, `n ≥ 1` and
`gcd(n, 10) = 1` and `a(n) = 0` otherwise, and `ρ = κ_𝒜 9^k/10^k`; so `M = κ_𝒜 #𝒜`. Prove:

- (II_{α₁,α₂}) holds for the digit family for all `9/25 < α₁ < α₂ < 17/40`
  (`digitFamily_typeII`). Route: for `n` in the support of `Λ_{ℛ_X(t)}` every prime factor is at
  least `X^{η/4}`, so `gcd(n, 10) = 1` for large `k` and
  `∑_n w(n) Λ_{ℛ_X(t)}(n) = ∑_{n ∈ 𝒜} Λ_{ℛ_X(t)}(n) − κ_𝒜 (#𝒜/X) ∑_{n<X} Λ_{ℛ_X(t)}(n)`. Split
  the frequencies `a < X` into `𝔐(C)`, the complement of `ℰ ∪ 𝔐(C)`, and `ℰ ∖ 𝔐(C)`, and apply
  §5.1, §5.2 and §5.5 (with `ℰ′ = ℰ` and `C ≥ max(A, C₀)`).
- (I_γ) holds with `γ = 50/77`, by §4.4.
- (S) holds with `c = log 9/log 10`: `∑_{n<Y} a(n) ≤ 9 #𝒜 (Y/X)^c` for `1 ≤ Y ≤ X`.

*Needs:* §0.1, §4.4, §5.1, §5.2, §5.5; PrimeDetectingSieves §3.1.

**Checks.**

- `ρ X/log X = κ_𝒜 9^k/(k log 10) → ∞`, as a comparison family requires.
- (S) for `a₀ = 0`: every element of `𝒜_k` is at least `(10^k − 1)/9`, so the left side vanishes
  for `Y ≤ X/10`. For `a₀ ≠ 0` and `Y = 10^j` the left side is at most `9^j = #𝒜 (Y/X)^c`.

### Dependencies

Layers 0, 1, 2 and 4; PrimeDetectingSieves §3.1; SuccessiveMinima §2.1;
AnalyticNumberTheoryPartI §0.32.

## Layer 6: base 10, the sieve and Maynard's theorem

Source: Maynard 2019, Section 6. Throughout, `9/25 < θ₁ < 2/5`, `θ₁ < θ₂ < 17/40`,
`θ = θ₂ − θ₁`, `w` is the weight of the digit family (§5.6), `M = κ_𝒜 #𝒜`, and `o(·)` is as
`k → ∞`. Put
`z₁ = X^θ`, `z₂ = X^{θ₁}`, `z₃ = X^{θ₂}`, `z₄ = X^{1/2}`, `z₅ = X^{1−θ₂}`, `z₆ = X^{1−θ₁}`.

### 6.1 The Buchstab decomposition

By §5.6 the digit family satisfies the hypotheses of both items of PrimeDetectingSieves §3.4 for
every such `θ₁, θ₂`, with `α₁ < θ₁ < θ₂ < α₂` chosen in `(9/25, 17/40)`: `θ₂ ≤ 1/2`,
`2θ₂ ≤ 3θ₁`, and `50/77 > 1 − θ₁`. Hence the sieve asymptotic terms and the Type II terms of that
section are `o(M/log X)`, and by PrimeDetectingSieves §3.5

```text
∑_{p<X} a(p) = M/log X + S(w; 1, z₄) + o(M/log X),      ∑_{p<X} a(p) ≤ C M/log X,
```

where `∑_{p<X} a(p)` is the number of primes in `𝒜` other than `2` and `5`.

Prove the decomposition (`siftedSum_digitFamily_ge`):

```text
S(w; 1, z₄) ≥ −(I₁(θ₁, θ₂) + ⋯ + I₉(θ₁, θ₂) + o(1)) M/log X,
```

where the `I_j` are the integrals of §6.2. The steps, each an application of Buchstab's identity
(PrimeDetectingSieves §0.2) followed by the removal of sieve asymptotic terms and Type II terms;
`p ≥ q ≥ r ≥ s` are primes, and a term is *discarded* when it is bounded below by
PrimeDetectingSieves §3.5 (discarded terms):

1. `S(w; 1, z₄) = S(w; 1, z₁) − ∑_{z₁ ≤ p < z₄} S(w; p, p)`. The first term and the terms with
   `p ∈ [z₂, z₃]` are negligible. In the others replace `S(w; p, p)` by
   `S(w; p, min(p, (X/p)^{1/2}))`, at a cost `o(M/log X)`, and apply the identity again:
   `S(w; 1, z₄) = Σ_A + Σ_B + o(M/log X)` with
   `Σ_A = ∑ S(w; pq, q)` over `z₁ ≤ q < p < z₂`, `q < (X/p)^{1/2}`, and `Σ_B` the same sum over
   `z₃ < p < z₄`, `z₁ ≤ q < (X/p)^{1/2}`.
2. In `Σ_A` the terms with `pq ∈ [z₂, z₃] ∪ [z₅, z₆]` are Type II terms. The terms with `pq > z₆`
   are discarded: `I₁`. The terms with `pq < z₂` are decomposed twice more, the intermediate terms
   `S(w; pqr, z₁)` being sieve asymptotic terms because `pqr ≤ (pq)^{3/2} < z₆`; of the resulting
   terms `S(w; pqrs, s)` those with a product of three of the primes in `[z₂, z₃]`, or `pqrs` in
   `[z₂, z₃] ∪ [z₅, z₆]`, are Type II terms, and the others are discarded: `I₆`.
3. The terms of `Σ_A` with `z₃ < pq < z₅` are split at `q²p = z₆`. If `q²p ≥ z₆`, replace
   `S(w; pq, q)` by `S(w; pq, (X/pq)^{1/2}) + ∑_{q ≤ r < (X/pq)^{1/2}} S(w; pqr, r)`; the first part
   counts products of three primes and is discarded (`I₂`), and in the second the terms with
   `qr ∈ [z₂, z₃]` are Type II terms and the others are discarded: `I₃` for `qr < z₂` and `I₄` for
   `qr > z₃`. If `q²p < z₆`, decompose twice more; the terms `S(w; pqrs, s)` with a product of two
   of the primes in `[z₂, z₃]` are Type II terms and the others are discarded: `I₅`.
4. In `Σ_B` the terms with `pq ∈ [z₅, z₆]` are Type II terms. The terms with `pq > z₆` are
   discarded: `I₇`. The terms with `z₃ < pq < z₅` and `q²p ≥ z₆` are discarded: `I₈`. Those with
   `q²p < z₆` are decomposed twice more, and the terms `S(w; pqrs, s)` without a product of two
   primes in `[z₂, z₃]` are discarded: `I₉`.

The replacement of `S(w; d, q)` by `S(w; d, min(q, (X/d)^{1/2}))` changes the sum by the
contribution of the `n < X^{1−τ}` and of a range of primes of logarithmic length `O(τ)`, for
`τ = (log X)^{−1/2}`; both are `o(M/log X)` by (S) and the fundamental lemma of
PrimeDetectingSieves §3.2 (Maynard 2019, Section 6, the estimate that replaces `S_p(p)` by
`S_p(min(p, (X/p)^{1/2}))`); the bound for the `n < X^{1−τ}` is the consequence of (S) in
PrimeDetectingSieves §3.1. Boundary cases of the inequalities between primes and powers of `X` are
covered by the closing remark of PrimeDetectingSieves §3.4.

*Needs:* §5.6; PrimeDetectingSieves §§0.2, 3.2, 3.4, 3.5.

**Checks.**

- `θ₁ > 27/77` is what `50/77 > 1 − θ₁` requires, and `9/25 − 27/77 = 18/1925 > 0`.
- In step 2, `pq < z₂` gives `pqr ≤ (pq)^{3/2} < X^{3θ₁/2}`, and `3θ₁/2 < 1 − θ₁` because
  `θ₁ < 2/5`. The bound `θ₁ < 2/5` is also what the Type II terms `S(w; pqrs, s)` of step 2 use,
  where `s ≤ r ≤ q ≤ p` and `pq < z₂` give `pqrs · s < X^{5θ₁/2} ≤ X`, and what gives
  `u + v + w + 2t < 1` on `ℛ₄` (§6.2).
- Every term of the decomposition is discarded, Type II or sieve asymptotic: in step 1 the primes
  `p < z₄` fall in `[z₁, z₂)`, `[z₂, z₃]` or `(z₃, z₄)`, and in steps 2 to 4 the ranges of `pq` are
  `< z₂`, `[z₂, z₃]`, `(z₃, z₅)`, `[z₅, z₆]`, `> z₆`.

### 6.2 Nine integrals of the Buchstab function

Let `ω` be the Buchstab function (PrimeDetectingSieves §1.1). For reals `0 < θ₁ < θ₂ < 1/2` and
`θ = θ₂ − θ₁`, define `I₁, …, I₉` as functions of `(θ₁, θ₂)`; the variables satisfy
`u > v > w > t > θ` unless stated, and "pair sums" and "triple sums" are the sums of two or three
of `u, v, w, t`.

```text
I₁ = ∬ ω((1−u−v)/v) du dv/(u v²)         over θ < v < u < θ₁, v < (1−u)/2, u + v > 1 − θ₁
I₂ = ∬ du dv/(u v (1−u−v))                over θ < v < u < θ₁, θ₂ < u+v < 1−θ₂, 1−θ₁ < u+2v < 1
I₃ = ∭ ω((1−u−v−w)/w) du dv dw/(u v w²)   over ℛ₁
I₄ = ∭ ω((1−u−v−w)/w) du dv dw/(u v w²)   over ℛ₂
I₅ = ⨌ ω((1−u−v−w−t)/t) du dv dw dt/(u v w t²)   over ℛ₃
I₆ = ⨌ ω((1−u−v−w−t)/t) du dv dw dt/(u v w t²)   over ℛ₄
I₇ = ∬ ω((1−u−v)/v) du dv/(u v²)         over θ₂ < u < 1/2, θ < v < (1−u)/2, u + v > 1 − θ₁
I₈ = ∬ ω((1−u−v)/v) du dv/(u v²)         over θ₂ < u < 1/2, θ < v < (1−u)/2, θ₂ < u+v < 1−θ₂, u+2v > 1−θ₁
I₉ = ⨌ ω((1−u−v−w−t)/t) du dv dw dt/(u v w t²)   over ℛ₅

ℛ₁: θ < v < u < θ₁, θ₂ < u+v < 1−θ₂, 1−θ₁ < u+2v < 1, v < w < (1−u−v)/2, v + w < θ₁
ℛ₂: the same with v + w > θ₂ in place of v + w < θ₁
ℛ₃: θ < t < w < v < u < θ₁, u+2v < 1−θ₁, u+v+2w < 1, u+v+w+2t < 1, θ₂ < u+v < 1−θ₂,
    no pair sum in [θ₁, θ₂]
ℛ₄: θ < t < w < v < u < θ₁, u+v < θ₁, u+v+w+t ∉ [θ₁, θ₂] ∪ [1−θ₂, 1−θ₁],
    no triple sum in [θ₁, θ₂]
ℛ₅: θ < t < w < v, θ₂ < u < 1/2, u+2v < 1−θ₁, u+v+2w < 1, u+v+w+2t < 1, θ₂ < u+v < 1−θ₂,
    no pair sum in [θ₁, θ₂]
```

In `ℛ₁` and `ℛ₂` the variable `w` exceeds `v`. These are the nine integrals of Maynard 2019,
Section 6, in the order in which that section names them `I₁, …, I₉`, with `θ₂ − θ₁` written `θ`.
The display defining `ℛ₅` there writes the pair-sum condition as `{u + v, …} ∉ [θ₁, θ₂]`; as for
`ℛ₃`, it means that no pair sum lies in `[θ₁, θ₂]`.

Let `ω̄` be the majorant with `ω̄(x) = ω(x)` for `1 ≤ x ≤ 3` and `ω̄(x) = ω(3) = (1 + log 2)/3` for
`x ≥ 3`; then `ω ≤ ω̄` by PrimeDetectingSieves §1.1 (`buchstab_le_of_three_le`), and `Ī_j`, the
integral `I_j` with `ω̄` in place of `ω`, satisfies `I_j ≤ Ī_j`.

Targets:

- `buchstabIntegrals_base`: the nine integrands are integrable on their regions, and
  `I₁ + ⋯ + I₉ ≤ 998/1000` at `(θ₁, θ₂) = (9/25, 17/40)`, where `θ = 13/200`. It follows from the
  certified bounds below for the `Ī_j`.
- Continuity: each `I_j` is continuous in `(θ₁, θ₂)` at `(9/25, 17/40)`. Route: the integrands do
  not depend on `(θ₁, θ₂)` and are bounded by `(13/400)^{−5}` where all variables are at least
  `13/400`, which holds on the regions for parameters near the base point; the
  regions are defined by finitely many affine inequalities in `(u, v, w, t, θ₁, θ₂)`, so their
  indicator functions converge off a set of measure zero; dominated convergence.
- `buchstabIntegrals_lt_one`: there is `ε₀ > 0` such that `I₁ + ⋯ + I₉ ≤ 999/1000` at
  `(9/25 + ε, 17/40 − ε)` for every `0 < ε ≤ ε₀`. Route: the first two targets.

Where the numbers come from. Maynard 2019 requires `I₁ + ⋯ + I₉ ≤ 0.999` at the parameters used,
which gives `#{p ∈ 𝒜} ≥ (1 + o(1)) κ_𝒜 #𝒜/(1000 log X)`, and reports, from numerical integration
at `(9/25, 17/40)`, the values in the first row below as upper bounds, with the conclusion
`I₁ + ⋯ + I₉ < 0.996`. The second row gives upper bounds for the `Ī_j` certified in interval
arithmetic (Arb, 80 bits) by the route below.

| | `I₁` | `I₂` | `I₃` | `I₄` | `I₅` | `I₆` | `I₇` | `I₈` | `I₉` |
|---|---|---|---|---|---|---|---|---|---|
| Maynard | 0.02895 | 0.35718 | 0.01402 | 0.04238 | 0.05547 | 0.06622 | 0.21879 | 0.20339 | 0.00924 |
| `Ī_j ≤` | 0.0289424 | 0.3571734 | 0.0140115 | 0.0423728 | 0.0555246 | 0.0664856 | 0.2187813 | 0.2033884 | 0.0092360 |

The nine reported values sum to `0.99564`, and the certified bounds sum to `0.9959157`, leaving a
margin of `0.0020843` below `998/1000`. The certified bound for `I₆` exceeds the reported value by
`2.7 · 10^{−4}`; the reported values are floating-point estimates and are not targets, and only the
sum enters the theorem. With `ω` itself in place of `ω̄` floating-point estimates of the sum lie
between `0.9932` and `0.9951`, the difference coming almost entirely from `I₈`.

Route for the computation. The innermost integration is exact. With `s` the sum of the outer
variables and `x = (1 − s − t)/t`,

```text
∫ ω̄((1 − s − t)/t) dt/t² = (1 − s)^{−1} ∫ ω̄(x) dx,      ∫₁^x ω = (x + 1) ω(x + 1) − 1,
```

the second by the integral equation of PrimeDetectingSieves §1.1. So `Ī₁, Ī₇, Ī₈` are
one-dimensional integrals, `Ī₃, Ī₄` two-dimensional and `Ī₅, Ī₆, Ī₉` three-dimensional, of
functions built from `Ω̄(x) = ∫₁^x ω̄` evaluated at the endpoints of the admissible range of the
inner variable, which is a finite union of intervals with endpoints affine in the outer variables.
For `I₂` the inner integral is `∫ dv/(v(1 − u − v)) = (1 − u)^{−1} log(v/(1 − u − v))`. On
`[1, 2]`, `Ω̄(x) = log x`; on `[2, 3]`, `Ω̄(x) = log 2 + ∫₂^x (1 + log(y − 1)) dy/y`; for `x ≥ 3`,
`Ω̄(x) = Ω̄(3) + (x − 3) ω(3)`. Evaluate `Ω̄` itself at both endpoints: the arguments reach about
`14`, and bounding the lower endpoint with slope `1/2` instead loses too much. Partition the outer
domain into boxes, adaptively in the dimensions `2` and `3`, and bound the integral over each box:

- on a box on which every outer constraint holds throughout and the order of the endpoints of the
  inner range does not change, the reduced integrand `G` is `C¹`, and the integral is at most
  `vol · (G(c) + ∑_i h_i · width(∂_i G)/8)`, with `c` the centre, `h_i` the side lengths and
  `∂_i G` an interval enclosure of the partial derivative over the box;
- on any other box, the supremum of `G` over the box, with the inner range replaced by a superset,
  times an upper bound for the volume of the part of the box in the region.

The second-order bound on the smooth boxes is what makes the margin reachable: with the supremum
on every box, `10⁷` boxes still give `Ī₅ ≤ 0.0583` and `Ī₆ ≤ 0.0712`, and the sum exceeds
`998/1000`. Every number and every decision (box outside the region, constraint cutting the box,
order of the endpoints) is an interval computation. The certificate used `2 · 10⁴` boxes for
`Ī₁, Ī₇, Ī₈`, `10⁶` for `Ī₂`, `2 · 10⁶` for `Ī₃, Ī₄` and `10⁷` for `Ī₅, Ī₆, Ī₉`.

*Needs:* PrimeDetectingSieves §1.1; IntervalArithmeticAndVerifiedEnclosures §2.2, §4.2; Mathlib
`Real.log`, interval integrals, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- `ω̄` is a majorant only because of the bound `ω(x) ≤ ω(3)` for `x ≥ 3`; replacing it by the
  limit `e^{−γ} ≈ 0.5615` would not give an upper bound, since `ω(3) ≈ 0.5644`.
- The inner integration at `s = 0`: `∫_{1/3}^{1/2} ω((1 − t)/t) dt/t² = ∫₁² ω = log 2`, as in
  PrimeDetectingSieves §1.3, Checks.
- `I₂` has integrand `ω(2)/(u v g)` with `g = (1 − u − v)/2` the sifting exponent of
  `S(w; pq, (X/pq)^{1/2})`, and `ω(2) = 1/2`.
- The arguments of `ω` are at least `1` on every region: `v < (1 − u)/2` gives `(1 − u − v)/v > 1`,
  and likewise `w < (1 − u − v)/2` and `u + v + w + 2t < 1`. On `ℛ₄` this last inequality follows
  from `u + v < θ₁` and `t < w < v`: `u + v + w + 2t < θ₁ + 3θ₁/2 < 1`.
- The parameters leave little room: along `(9/25 + ε, 17/40 − ε)` every `I_j` increases, and
  floating-point estimates of the sum are about `1.065` at `ε = 10^{−3}`, so the sum grows at a
  rate near `70` per unit of `ε` and an explicit `ε₀` in `buchstabIntegrals_lt_one` is at most
  about `5 · 10^{−5}`. The largest change is in `I₆`, from about `0.066` to about `0.088`.
- Each certified bound is at least the corresponding floating-point midpoint estimate of the box
  sums, and `Ī₁` and `Ī₇` agree with an independent adaptive quadrature (mpmath) to `10^{−10}`.

### 6.3 Maynard's theorem

Prove, for every `a₀ ∈ {0, …, 9}`:

- For `k → ∞`: `#{p ∈ 𝒜_k} ≥ (1/1000 + o(1)) κ_𝒜 9^k/(k log 10)` and
  `#{p ∈ 𝒜_k} ≤ C 9^k/k`. Route: §6.1 at `(θ₁, θ₂) = (9/25 + ε, 17/40 − ε)` with `ε ≤ ε₀` of §6.2.
- `maynard_missingDigit` (Maynard 2019, Theorem 1.1): there are `0 < c₁` and `c₂` such that for
  every real `X ≥ 4`,

  ```text
  c₁ X^{log 9/log 10}/log X ≤ #{p < X : p prime, a₀ ∉ Nat.digits 10 p} ≤ c₂ X^{log 9/log 10}/log X.
  ```

  Route: for `10^k ≤ X < 10^{k+1}` the set contains the primes of `𝒜_k` and is contained in the
  union of the `𝒜_j`, `j ≤ k + 1`; §0.1 compares `9^k` with `X^{log 9/log 10}`. For the
  finitely many `k` below the threshold of the first item the lower bound holds with a smaller
  `c₁` because one of the primes `2`, `3` has no digit `a₀`.
- `infinite_primes_missingDigit`: for every natural `d` the set of primes `p` with
  `d ∉ Nat.digits 10 p` is infinite. For `d ≥ 10` this is Euclid's theorem.

*Needs:* §0.1, §6.1, §6.2.

**Checks.**

- `X ≥ 4` is needed: for `a₀ = 2` and `X = 3` the only prime below `X` is `2`, the count is `0`,
  and the lower bound would fail. For `X = 4` the primes are `2` and `3`, and at most one of them
  is excluded.
- Together with §0.1 the theorem reads `#{p ∈ 𝒩(X)} ≍ #𝒩(X)/log X`: the density of primes in
  `𝒩(X)` is of the same order as among all integers below `X`.
- `a₀ = 1`, `X = 100`: of the `25` primes below `100`, the eight primes
  `11, 13, 17, 19, 31, 41, 61, 71` have a digit `1`, and the count is `17`.

### Dependencies

Layer 5; PrimeDetectingSieves §§0.2, 1.1, 3.2, 3.4, 3.5;
IntervalArithmeticAndVerifiedEnclosures §§2.2, 4.2.

## Scope and ownership

**This roadmap owns**

- the sets `𝒜_k(b, D)` of integers with restricted digits as finite subsets of `ℕ`, their
  comparison with `Nat.digits`, and the sum-of-digits function with its Fourier product (Layer 0);
- the Fourier estimates for `𝒜_k`: the sup-norm bound, the one-digit `ℓ¹` constant, window
  certificates, and the large sieve and hybrid bounds (Layer 1);
- the distribution of `𝒜_k` in residue classes and Gelfond's theorem (Layer 2);
- primes with restricted digits in large bases (Layer 3);
- the base-10 theory: the two eigenvalue bounds, the Type I and Type II estimates for the digit
  family, the Buchstab decomposition with its nine integrals, and Maynard's theorem (Layers 4 to
  6).

**Consumed, not redefined.**

- From PrimeDetectingSieves: sifted sums and Buchstab's identity (§§0.1, 0.2), the Buchstab
  function (§1.1), comparison families and their hypotheses (§3.1), the fundamental lemma (§3.2),
  the sieve asymptotic terms and Type II terms (§3.4), and the upper bound, the reduction to sifted
  sums and the lower bound for discarded terms (§3.5). Harman's sieve is not reproved here.
- From CircleMethodThreePrimes §2.1: `primeExpSum` and Vinogradov's bound.
- From AnalyticNumberTheoryPartI §0.32: the Siegel–Walfisz theorem.
- From SuccessiveMinima §2.1: the lower half of Minkowski's second theorem, in dimension `3`.
- From IntervalArithmeticAndVerifiedEnclosures §§2.2, 4.2: enclosures of real expressions.
- From Tau Ceti: `TauCeti.expTwoPiI`, `TauCeti.distInt`; successive minima of a lattice, a basis
  adapted to them, and the upper half of Minkowski's second theorem.
- From Mathlib: `Nat.digits`, `Nat.ofDigits`, `ArithmeticFunction.vonMangoldt`.

**Not owned here.**

- Hausdorff dimension of sets of real numbers with restricted digits belongs to FractalGeometry
  §5.3. Nothing here concerns real numbers or dimension.
- The sieve identities, the Buchstab function and the comparison theorem belong to
  PrimeDetectingSieves.
- The circle method on `ℝ/ℤ` for sums of primes belongs to CircleMethodThreePrimes; Layers 3 and 5
  use the finite group `ℤ/Xℤ` and consume only §2.1 from there.

**Not part of this roadmap.** The equidistribution of the sum of digits of primes (Mauduit and
Rivat) and of squares; almost primes with restricted digits (Dartyge and Mauduit); the
distribution of `𝒜_k` in residue classes beyond the level `1 − α` of §2.2 (Erdős, Mauduit and
Sárközy; Konyagin); polynomial values with restricted digits (Maynard 2022, Theorem 1.2); primes
with several missing digits in base `10` and other small bases (Maynard 2019, Theorem 1.2); and
primes with prescribed binary digits (Bourgain).

## Exact supplier contracts

### From Mathlib

- `Nat.digits b n : List ℕ`, least significant digit first, with `Nat.digits b 0 = []`;
  `Nat.ofDigits`; `Nat.digits_lt_base`, `Nat.ofDigits_digits`, `Nat.digits_ofDigits`;
  `Nat.modEq_digits_sum : n ≡ (Nat.digits b′ n).sum [MOD b]` when `b′ % b = 1`.
- `ArithmeticFunction.vonMangoldt`, `Nat.totient`, `Nat.Prime`.
- `Real.cos_bound`, `Real.sin_bound`, `Real.log`; interval integrals and dominated convergence.

### From Tau Ceti

- `TauCeti.expTwoPiI α = exp(2πiα)` with `expTwoPiI_add`, `norm_expTwoPiI`,
  `expTwoPiI_natCast_mul`, `norm_expTwoPiI_sub_one`, and `integral_expTwoPiI_intCast`;
  `TauCeti.distInt α = |α − round α|`. Module `TauCeti.NumberTheory.CircleMethod.AdditiveCharacter`.
- `ZLattice.successiveMin L K i`; `ZLattice.exists_basis_mem_smul_successiveMin`, an integral
  basis with `b_i ∈ (max 1 ((i+1)/2) · λ_i) · K` for symmetric `K`; and
  `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume`,
  `(∏ λ_i) · vol(K) ≤ 2^d · covolume`.

### From TauCetiRoadmap.PrimeDetectingSieves

- §0.1, §0.2: `siftedSum`, `siftedSum_buchstab`, in the convention that sifts by `p ≥ z`.
- §1.1: `buchstab`, its values on `[1, 3]`, the integral equation
  `u ω(u) = 1 + ∫₁^{u−1} ω`, the bounds `1/2 ≤ ω ≤ 1`, and `buchstab_le_of_three_le`.
- §3.1: `ComparisonFamily`, `Sparse`, `TypeI`, `TypeII`, `primePatternWeight`,
  `patternBox`.
- §3.4: `sum_siftedSum_typeII_isLittleO`, under (S), (I_γ) and (II_{α₁,α₂}) with
  `α₁ < θ₁ < θ₂ < α₂`, and `sum_siftedSum_isLittleO`, under these and `θ₂ ≤ 1/2`, `2θ₂ ≤ 3θ₁` and
  `γ > 1 − θ₁`.
- §3.5: `sum_primes_le`, the reduction `∑_{p<X} a(p) = M/log X + S(w; 1, X^{1/2}) + o(M/log X)`,
  and the lower bound for discarded terms with its integral of `ω`.

### From TauCetiRoadmap.CircleMethodThreePrimes

- §2.1: `primeExpSum N α = ∑_{n=1}^{N} Λ(n) e(nα)` and `norm_primeExpSum_le`: for `N ≥ 2`,
  `gcd(a, q) = 1` and `|α − a/q| ≤ q^{−2}`,
  `|primeExpSum N α| ≤ C (N q^{−1/2} + N^{4/5} + (Nq)^{1/2}) (log N)⁴`.

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

- §0.32: the Siegel–Walfisz theorem for `ψ(x; q, a)`, with error `O_A(x (log x)^{−A})` uniformly for
  `q ≤ (log x)^A`. Used at moduli dividing a power of `b`, and by differencing for primes in
  intervals `[y, y + y (log y)^{−A}]`.

### From TauCetiRoadmap.SuccessiveMinima

- §2.1, `minkowski_second_lower`: `λ₁ ⋯ λ_d · vol(K) ≥ (2^d/d!) · covolume`, used for `d = 3` and
  the Euclidean unit ball.

### From TauCetiRoadmap.IntervalArithmeticAndVerifiedEnclosures

- §2.2: `IntervalExpr.definedAt_and_eval_mem_enclosure`, the inclusion theorem for the natural
  interval extension. §4.2: rounded evaluation with rational endpoints.

## References

- J. Maynard, "Primes with restricted digits", *Invent. Math.* 217 (2019), 127–218,
  arXiv:1604.01041. Theorem 1.1; Section 6 (the decomposition and the nine integrals);
  Propositions 7.1 and 7.2; Section 8; Propositions 9.1 to 9.3; Lemmas 10.1 to 10.7; Sections 11
  to 15. The published version and arXiv:1604.01041v2 number the statements alike, within sections.
- J. Maynard, "Primes and polynomials with restricted digits", *Int. Math. Res. Not.* 2022, no. 14,
  10626–10648, arXiv:1510.07711. Theorem 1.1; Lemmas 4.2, 5.1 to 5.4, 6.1, 7.1, 7.2; Section 8.
  Numbering as in the arXiv version.
- A. O. Gelfond, "Sur les nombres qui ont des propriétés additives et multiplicatives données",
  *Acta Arith.* 13 (1968), 259–265: Lemme I (p. 261) and Théorème I (p. 263).
