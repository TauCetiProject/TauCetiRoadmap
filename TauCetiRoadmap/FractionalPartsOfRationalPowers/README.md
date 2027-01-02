# Roadmap: fractional parts of rational powers and Mahler's `3/2` problem

**Summary.** For coprime integers `p > q ≥ 2` and a positive real `ξ > 0`, the distribution of
the fractional parts `{ξ (p / q)ⁿ}` modulo `1` sits between elementary arithmetic, symbolic
dynamics, and metric Diophantine approximation. While Koksma's metric theorem (1935) shows that
`{ξ αⁿ}` is uniformly distributed modulo `1` for Lebesgue-almost every `ξ` whenever `α > 1`, not a
single explicit pair `(ξ, p / q)` is known to be equidistributed—or even dense—in `[0, 1)`.
Unconditionally, Vijayaraghavan (1940) proved that `{ξ (p / q)ⁿ}` always has infinitely many
cluster points, Flatto, Lagarias, and Pollington (1995) proved the oscillation lower bound
`limsup {ξ (p / q)ⁿ} − liminf {ξ (p / q)ⁿ} ≥ 1 / p`, and Dubickas (2009) excluded every closed
interval of length `1 / p` when `q < p < q²`. On the exceptional side, Pollington (1981)
constructed continuum many `ξ > 0` whose orbits avoid a prescribed open arc forever. Mahler
(1968) crystallized the problem for `p / q = 3 / 2` by defining `Z`-numbers (`{x (3 / 2)ⁿ} < 1 / 2`
for all `n`), proving they are at most countable and sparse, while Tijdeman (1972) established the
sharp existence threshold for generalized `Z`-sets at larger rational bases and Akiyama, Frougny,
and Sakarovitch (2008) developed the companion rational-base `p / q` numeration system.

The headline theorems are these.

- **Rational-base integer orbits, `q`-adic determinism, aperiodicity, and base-`p / q` numeration.**
  For coprime `p > q ≥ 2`, the ceiling recurrence `G(n + 1) = ⌈p G(n) / q⌉` with residue digits
  `E(n) = q G(n + 1) − p G(n) ∈ {0, …, q − 1}` obeys the exact identity
  `qⁿ G(n) = pⁿ G(0) + ∑_{k < n} p^{n - 1 - k} q^k E(k)`, satisfies `q`-adic determinism (the
  first `k` digits determine and are determined by `G(0) mod q^k`), and has unconditionally
  aperiodic digit words for every `G(0) ≥ 1` (Mahler 1968; Flatto–Lagarias–Pollington 1995).
  Dually, every natural number admits a unique greedy base-`p / q` expansion over `{0, …, p − 1}`
  whose language is suffix-closed in least-significant-digit-first order
  (Akiyama–Frougny–Sakarovitch 2008).
- **Oscillation span, closed-window exclusion, and Vijayaraghavan's theorem.** For all coprime
  `p > q ≥ 2` and every `ξ > 0`:
  1. `limsup {ξ (p / q)ⁿ} − liminf {ξ (p / q)ⁿ} ≥ 1 / p` (Flatto–Lagarias–Pollington 1995,
     Theorem 1.4);
  2. when `q < p < q²`, no closed interval `[s, s + 1 / p] + ℤ` traps `{ξ (p / q)ⁿ}` from any
     index onward (Dubickas 2009);
  3. the cluster set of `{ξ (p / q)ⁿ}` in `[0, 1]` is infinite (Vijayaraghavan 1940).
- **Koksma's metric equidistribution theorem vs. Pollington's exceptional continuum.** For every
  real `α > 1`, `{ξ αⁿ}` is uniformly distributed modulo `1` for Lebesgue-almost every `ξ` (Koksma
  1935). Conversely, for every coprime `p > q ≥ 2`, there exists `ε > 0` such that for every
  `s ∈ ℝ`, continuum many `ξ > 0` avoid the open arc `(s, s + ε) + ℤ` forever (Pollington 1981;
  Flatto–Lagarias–Pollington 1995; Bugeaud 2012).
- **Generalized Mahler `Z`-sets and Mahler's `3 / 2` Z-number theory.** Defining
  `Z_{p/q}(s) = {x > 0 | ∀ n, {x (p / q)ⁿ} < s}`:
  1. whenever `q s ≤ 1` and `p s ≤ q`, every `x ∈ Z_{p/q}(s)` is uniquely determined by `⌊x⌋` and
     `Z_{p/q}(s)` is countable (Mahler 1968; Flatto 1992);
  2. whenever `q − 1 ≤ s (p − q)` (in particular `p ≥ 3 q − 2` at `s = 1 / 2`), `Z_{p/q}(s)` is
     infinite (Tijdeman 1972; Bugeaud 2012);
  3. for `p = 3, q = 2, s = 1 / 2`, Mahler's conjecture is equivalent to its closed-window form
     `{y (3 / 2)ⁿ} ≤ 1 / 2`, Z-number parity words forbid `11` and force five zeros after `101`,
     and the floors of Z-numbers number at most `3^m` in every block of `4^m` consecutive integers
     and `O(X^{0.7})` up to `X` (Mahler 1968; Flatto 1992). Mahler's conjecture itself is stated as
     an open proposition, never assumed or requested as a proved target.

This roadmap rests on Mathlib's floor/fractional-part, real/complex analysis, measure theory, and
cardinality libraries, and consumes SubspaceTheorem §7.3 (word factor complexity for Dubickas's
proof) and ProbabilisticAndMetricNumberTheory Layer 2 (Weyl equidistribution criteria for Koksma's
theorem).

Layer 0 develops rational-base ceiling orbits, exact two-sided identities, `q`-adic determinism,
unconditional aperiodicity, and Akiyama–Frougny–Sakarovitch base-`p / q` numeration. Layer 1 proves
the Flatto–Lagarias–Pollington oscillation bound, Dubickas's closed-window exclusion, and
Vijayaraghavan's infinite-cluster-points theorem. Layer 2 proves Koksma's metric equidistribution
theorem and Pollington's exceptional continuum of gap-avoiding orbits. Layer 3 develops generalized
Mahler `Z`-sets (countability and Tijdeman's existence threshold) and Mahler's `3 / 2` Z-number
theory.

## Conventions

- **Fractional parts.** The fractional part of `x : ℝ` is Mathlib's `Int.fract x = x - ⌊x⌋ ∈ [0, 1)`.
  Window confinement modulo `1` is stated explicitly as `∃ k : ℤ, x - k ∈ I` so windows crossing `0`
  (such as `[s, s + t]` with `s + t > 1`) are handled uniformly without wrap-around edge cases.
- **Coprime rational bases.** General theorems take `p q : ℕ` with `2 ≤ q`, `q < p`, and
  `Nat.Coprime p q`; specialization to Mahler's problem takes `p = 3`, `q = 2`.
- **Ceiling integer orbit.** For `a : ℤ`, define `ratOrbit p q a : ℕ → ℤ` by `ratOrbit p q a 0 = a`
  and `ratOrbit p q a (n + 1) = (p * ratOrbit p q a n + (q - 1)) / q` (Lean's `Int.ediv`, equal to
  `⌈p · g / q⌉` for all `g : ℤ`), with residue digit
  `ratDigit p q a n = q * ratOrbit p q a (n + 1) - p * ratOrbit p q a n ∈ {0, …, q - 1}` and
  tail series `ratTail p q a n = (1 / (p : ℝ)) * ∑' k, (ratDigit p q a (n + k) : ℝ) * ((q : ℝ) / p) ^ k`.
  For `(p, q) = (3, 2)`, `ratOrbit 3 2 a (n + 1) = (3 * ratOrbit 3 2 a n + 1) / 2` and
  `ratDigit 3 2 a n = ratOrbit 3 2 a n % 2 ∈ {0, 1}` (the parity of the orbit term).
- **Homes.** `TauCeti/NumberTheory/RationalPowers/` (`Orbits.lean`, `Numeration.lean`,
  `Oscillation.lean`, `Vijayaraghavan.lean`, `Metric.lean`, `ZNumbers.lean`).

---

## Layer 0: Rational-base integer orbits, `q`-adic determinism, and base-`p/q` numeration

### 0.1 Integer orbits, exact identities, and `q`-adic determinism

For coprime `p > q ≥ 2` and `a : ℤ`, define `ratOrbit`, `ratDigit`, and `ratTail`
(`ratOrbit p q a`, `ratDigit p q a`, and `ratTail p q a`) as in the Conventions. Prove
(Mahler 1968, §§2–3; Flatto–Lagarias–Pollington 1995, §2; Bugeaud 2012, Chapter 3):

- `0 ≤ ratDigit p q a n < q`, and for `(p, q) = (3, 2)`, `ratDigit 3 2 a n = ratOrbit 3 2 a n % 2`;
- **exact orbit identity (`candidate_pow`):**
  `(a + ratTail p q a 0) * ((p : ℝ) / q) ^ n = ratOrbit p q a n + ratTail p q a n` for every `n`;
- **two-sided integer identity (`q_pow_mul_ratOrbit`):**
  `q ^ n * ratOrbit p q a n = p ^ n * a + ∑ k ∈ Finset.range n, p ^ (n - 1 - k) * q ^ k * ratDigit p q a k`;
- **`q`-adic determinism (`ratDigit_eq_iff_modEq`):** for all `k : ℕ` and `a, b : ℤ`,
  `(∀ n < k, ratDigit p q a n = ratDigit p q b n) ↔ a ≡ b [ZMOD (q : ℤ) ^ k]`.

*Needs:* Mathlib `Int.ediv`, `Int.ModEq`, `Nat.Coprime`, `tsum`, `HasSum`.

**Checks.**

- For `p = 3, q = 2, a = 1`: `ratOrbit 3 2 1` begins `1, 2, 3, 5, 8, 12, 18, 27, …` with parity
  digits `1, 0, 1, 1, 0, 0, 0, 1, …`.
- At `k = 0`, `ratDigit_eq_iff_modEq` holds vacuously (`a ≡ b [ZMOD 1]`); at `k = 1`,
  `ratDigit 3 2 a 0 = ratDigit 3 2 b 0 ↔ a ≡ b [ZMOD 2]`.

### 0.2 Growth, non-integrality, and aperiodicity

For coprime `p > q ≥ 2`, prove (Vijayaraghavan 1940; Mahler 1968, §3; Flatto–Lagarias–Pollington
1995, §2; Bugeaud 2012, Chapter 3):

- strict monotonicity and exact two-sided exponential growth bounds for `a ≥ 1`:
  `StrictMono (ratOrbit p q a)` and
  `(a : ℝ) * ((p : ℝ) / q) ^ n ≤ ratOrbit p q a n ≤ (a + (q - 1 : ℝ) / (p - q)) * ((p : ℝ) / q) ^ n - (q - 1 : ℝ) / (p - q)`
  (directly from `q G(n + 1) = p G(n) + E(n)` with `0 ≤ E(n) ≤ q - 1`);
- `fract_pow_eq_finite`: for any `ξ : ℝ` with `ξ ≠ 0` and any `y : ℝ`, the set
  `{n : ℕ | Int.fract (ξ * ((p : ℝ) / q) ^ n) = y}` is finite (two equal fractional parts force
  `ξ ((p / q) ^ m − (p / q) ^ n) ∈ ℤ`, making `ξ` rational, after which `q`-adic valuation growth
  caps the number of repetitions);
- **unconditional aperiodicity (`ratDigit_not_eventuallyPeriodic`):** for every integer `a ≥ 1`,
  the digit word `ratDigit p q a` is never eventually periodic
  (`¬ ∃ m T, 0 < T ∧ ∀ n ≥ m, ratDigit p q a (n + T) = ratDigit p q a n`), using `candidate_pow`
  (§0.1) to show an eventual period would force a rational `ξ = a + ratTail p q a 0` with
  infinitely many equal fractional parts, contradicting `fract_pow_eq_finite`.

*Needs:* Mathlib `Int.fract`; §0.1.

**Checks.**

- At `a = 0`, `ratOrbit p q 0 n = 0` and `ratDigit p q 0 n = 0` for all `n`, and at
  `p = 3, q = 2, a = -1`, `ratOrbit 3 2 (-1) n = -1` with constant digits `1`: both are periodic,
  confirming `1 ≤ a` cannot be dropped.
- At `p = 5, q = 4, a = 1, n = 3`: `ratOrbit 5 4 1 3 = 4 > 2 * (5/4)^3 = 3.90625`, whereas the
  exact bound `(1 + 3/1) * (5/4)^3 - 3 = 4.8125 ≥ 4` holds.

### 0.3 Rational-base `p / q` numeration (Akiyama–Frougny–Sakarovitch 2008)

For coprime `p > q ≥ 1`, define the **rational-base `p / q` numeration system** of Akiyama, Frougny,
and Sakarovitch (2008, *Israel J. Math.* 168, 53–91): given `N : ℕ`, initialize `N₀ = q * N` and
iterate the modified Euclidean division step `a_k = N_k % p ∈ {0, …, p − 1}`,
`N_{k+1} = q * (N_k / p)` until `N_k = 0`, producing the digit list `ratBaseDigits`
(`ratBaseDigits p q N : List ℕ`, computed via the strong-recursion helper `ratBaseDigitsAux`,
least-significant digit first, with no trailing `0`), and define the value map `ratBaseVal`
(`ratBaseVal p q (ds : List ℕ) : ℚ := (1 / (q : ℚ)) * ∑ i ∈ Finset.range ds.length, (ds[i]?.getD 0 : ℚ) * ((p : ℚ) / q) ^ i`).
Prove:

- **termination and exact reconstruction (`ratBaseVal_ratBaseDigits`):** since `q < p`, `N_{k+1} < N_k`
  whenever `N_k > 0`, so `ratBaseDigits p q N` terminates and satisfies
  `ratBaseVal p q (ratBaseDigits p q N) = (N : ℚ)` with every digit in `{0, …, p − 1}`;
- **uniqueness (`ratBaseDigits_unique`):** if `ds : List ℕ` has all digits `< p`, no trailing `0`
  (`ds.getLast? ≠ some 0`), and `ratBaseVal p q ds = (N : ℚ)`, then `ds = ratBaseDigits p q N`;
- **language closure and quotient shift:** dropping the least-significant digit of
  `ratBaseDigits p q N` (for `N > 0`) yields the base-`p / q` expansion of `⌊q N / p⌋`
  (`(ratBaseDigits p q N).tail = ratBaseDigits p q ((q * N) / p)`), so the language `L_{p/q}` of
  valid base-`p / q` representations over `{0, …, p − 1}` is suffix-closed in LSD-first order (and
  prefix-closed in MSD-first order), and the least-significant digit `(q * N) % p` determines the
  residue of `N` modulo `p` (dualizing the `q`-adic determinism of §0.1).

*Needs:* Mathlib `Nat.mul_div_le`, `Nat.Coprime`, `List`.

**Checks.**

- In base `3 / 2`: `ratBaseDigits 3 2 0 = []`, `ratBaseDigits 3 2 1 = [2]` (`(1/2) · 2 = 1`),
  `ratBaseDigits 3 2 2 = [1, 2]` (`(1/2)(1 + 2 · (3/2)) = 2`, tail `[2] = ratBaseDigits 3 2 ((2 * 2) / 3) = ratBaseDigits 3 2 1`),
  and `ratBaseDigits 3 2 3 = [0, 1, 2]` (`(1/2)(0 + 1 · (3/2) + 2 · (9/4)) = 3`).
- For `q = 1`, `ratBaseDigits p 1 N` reduces to ordinary base-`p` representation of `N`.

---

## Layer 1: Flatto–Lagarias–Pollington, Dubickas, and Vijayaraghavan

### 1.1 Flatto–Lagarias–Pollington oscillation span and Dubickas closed-window exclusion

Prove the unconditional oscillation-span theorem of Flatto, Lagarias, and Pollington (1995,
*Acta Arith.* 70, Theorem 1.4) for all coprime `p > q ≥ 2`, together with Dubickas's (2009,
*Acta Arith.* 137, 233–239) closed-window strengthening for `q < p < q ^ 2`:

- **oscillation span (`inv_p_le_limsup_sub_liminf`):** for every coprime `p > q ≥ 2` and every
  `ξ > 0`,
  `1 / (p : ℝ) ≤ Filter.limsup (fun n => Int.fract (ξ * ((p : ℝ) / q) ^ n)) Filter.atTop - Filter.liminf (fun n => Int.fract (ξ * ((p : ℝ) / q) ^ n)) Filter.atTop`,
  and no interval `[s, s + t] + ℤ` of length `t < 1 / p` traps `{ξ (p / q)ⁿ}` from any index
  onward; in particular, `{ξ (p / q)ⁿ}` never converges, `limsup ≥ 1 / p`, and `liminf ≤ 1 - 1 / p`;
- **Dubickas closed-window exclusion (`exists_pow_not_mem_closed_window`):** whenever
  `2 ≤ q`, `q < p`, `p < q ^ 2`, and `Nat.Coprime p q`, for every `ξ > 0`, every `s : ℝ`, and
  every `N₀ : ℕ`, there exists `n ≥ N₀` such that no integer `k : ℤ` satisfies
  `s ≤ ξ * ((p : ℝ) / q) ^ n - k ∧ ξ * ((p : ℝ) / q) ^ n - k ≤ s + 1 / (p : ℝ)`.

Route for FLP (`t < 1 / p`, all coprime `p > q ≥ 2`). If `ξ (p / q)ⁿ − g_n = r_n ∈ [s, s + t]`
with `t < 1 / p` for all `n ≥ N₀`, then `e_n = q g_{n+1} − p g_n = p r_n − q r_{n+1}` lies in an
interval of length `(p + q) t < 1 + q / p < 2`, hence takes at most two consecutive integer values
`{d, d + 1}`. The binary word `u_n = e_n − d ∈ {0, 1}` is not eventually periodic (by §0.2
`fract_pow_eq_finite`), so by König's lemma its orbit closure contains two infinite words `0 w` and
`1 w` agreeing from index `1` onward; their tail values `r_n = (1 / p) ∑_{k ≥ 0} e_{n+k} (q / p)^k`
differ by `1 / p`, giving `sup_{n ≥ N₀} r_n − inf_{n ≥ N₀} r_n ≥ 1 / p > t`, contradicting
`r_n ∈ [s, s + t]` for all `n ≥ N₀`.

Route for Dubickas (`t = 1 / p`, `q < p < q ^ 2`). First shift `N₀` large enough that
`ξ (p / q)^{N₀} (p / q - 1) > 1 / p`, ensuring that `g_n` is strictly increasing for `n ≥ N₀` (so
`0 < |g_j - g_i|` for `N₀ ≤ i < j`). Confinement to `[s, s + 1 / p]` forces the remainder dynamics
onto a two-piece expanding map `r ↦ (p r − e) / q` whose binary coding word avoids simultaneous
factors `0 w 0` and `1 w 1` and therefore has at most one right-special factor of each length `m`,
giving factor complexity `≤ m + 1` by induction (using `complexity` from SubspaceTheorem §7.3).
By pigeonhole, some `N₀ ≤ i < j ≤ N₀ + m + 1` share a factor of length `m`, forcing
`q ^ m ∣ g_j − g_i` (§0.1) while `0 < |g_j − g_i| ≤ O((p / q)^{m + 1})`, contradicting `p / q < q`
(`p < q ^ 2`) for large `m`.

*Needs:* Mathlib `Filter.limsup`, `Filter.liminf`, `Int.fract`; SubspaceTheorem §7.3; §§0.1–0.2.

**Checks.**

- For `p = 3, q = 2`, `3 < 2 ^ 2 = 4`, so both theorems apply: `limsup − liminf ≥ 1 / 3` and no
  closed window `[s, s + 1 / 3] + ℤ` traps `{ξ (3 / 2)ⁿ}`.
- For an integer base `q = 1` (e.g., `p = 2, q = 1`), `ξ = 1` gives `{2ⁿ} = 0` for all `n`
  (oscillation span `0`), confirming `2 ≤ q` and `Nat.Coprime p q` are essential.

### 1.2 Vijayaraghavan's theorem

Define `clusterPoints` (`clusterPoints p q ξ : Set ℝ`) as the set of limit points
(`MapClusterPt · Filter.atTop`) of `fun n => Int.fract (ξ * ((p : ℝ) / q) ^ n)` in `[0, 1]`. Prove
**Vijayaraghavan's theorem (1940)** (`vijayaraghavan_infinite_clusterPoints`, *J. London Math. Soc.*
15, 159–160; Bugeaud 2012, Theorem 3.1):

- for every coprime `p > q ≥ 2` and every `ξ > 0`, `(clusterPoints p q ξ).Infinite`.

Route. Suppose `clusterPoints p q ξ` were finite (`{c₁, …, c_k}`). Choose `ε > 0` strictly less
than `(2 (p + q))⁻¹` and strictly less than `(p + q)⁻¹` times the minimum nonzero distance from
`{p c_i − q c_j | 1 ≤ i, j ≤ k}` to `ℤ`. For all sufficiently large `n ≥ N₀`, each
`r_n = Int.fract (ξ (p / q)ⁿ)` lies within `ε` of some `c_{i_n}`. Since `p r_n − q r_{n+1} ∈ ℤ`
differs from `p c_{i_n} − q c_{i_{n+1}}` by less than `(p + q) ε`, the choice of `ε` forces
`p r_n − q r_{n+1} = p c_{i_n} − q c_{i_{n+1}}` **exactly**, hence
`r_{n+1} − c_{i_{n+1}} = (p / q) (r_n − c_{i_n})` for all `n ≥ N₀`. Because `p / q > 1` and
`|r_n − c_{i_n}| < ε` remains bounded, `r_n = c_{i_n}` for every `n ≥ N₀`; thus `{ξ (p / q)ⁿ}`
takes only finitely many values and repeats some value infinitely often, contradicting
`fract_pow_eq_finite` (§0.2).

*Needs:* Mathlib `MapClusterPt`, `Set.Infinite`; §§0.1–0.2.

**Checks.**

- Contrast with ClassicalArithmeticCompletion §6.47: for a Pisot number `θ` (e.g., the golden ratio
  `φ = (1 + √5) / 2`), `{φⁿ}` has cluster set `{0, 1}` (finite, two points on `[0, 1]`), whereas no
  non-integer rational `p / q` can have finitely many cluster points.

---

## Layer 2: Koksma's metric theorem and Pollington's exceptional continuum

### 2.1 Koksma's metric equidistribution theorem vs. Pollington's exceptional continuum

Define `IsUniformlyDistributedModOne` (`IsUniformlyDistributedModOne (u : ℕ → ℝ) : Prop`) via
Weyl's exponential-sum criterion (bridged via `uniformDistribution_mod_one_tfae` in
ProbabilisticAndMetricNumberTheory §§2.1, 2.4, 2.5): for every nonzero integer `h : ℤ`,
`Filter.Tendsto (fun N : ℕ ↦ (1 / (N : ℂ)) * ∑ n ∈ Finset.range N, Complex.exp (2 * Real.pi * Complex.I * (h : ℂ) * (u n : ℂ))) Filter.atTop (nhds 0)`.

Prove both the generic metric behavior and its sharp exceptional counterpart:

- **Koksma's metric theorem (1935, `koksma_ae_uniformlyDistributed`, *Compositio Math.* 2,
  250–258; Bugeaud 2012, Theorem 1.10):** for every real `α > 1` (and in particular for every
  rational `p / q > 1`), for Lebesgue-almost every `ξ : ℝ` (`∀ᵐ ξ ∂MeasureTheory.volume`), the
  sequence `fun n ↦ ξ * α ^ n` is uniformly distributed modulo `1`
  (`IsUniformlyDistributedModOne (fun n ↦ ξ * α ^ n)`); equivalently (by
  ProbabilisticAndMetricNumberTheory §2.5), for every `[a, b) ⊆ [0, 1]` (and equivalently `[a, b]`
  since singletons have frequency `0`), the asymptotic frequency of `Int.fract (ξ * α ^ n) ∈ [a, b)`
  equals `b − a`;
- **Pollington's continuum theorem (`card_gapAvoiding_eq_continuum_general`, Pollington 1981,
  *C. R. Acad. Sci. Paris* 292, 383–384; Flatto–Lagarias–Pollington 1995; Bugeaud 2012, Chapter 3):**
  for every coprime `p > q ≥ 2`, there exists `ε > 0` such that for every `s : ℝ`, the set of
  positive reals `ξ > 0` avoiding the open arc `(s, s + ε) + ℤ` forever
  (`∀ n : ℕ, ∀ k : ℤ, ¬ (s < ξ * ((p : ℝ) / q) ^ n - k ∧ ξ * ((p : ℝ) / q) ^ n - k < s + ε)`)
  has cardinality `Cardinal.continuum` (`𝔠`).

Route for Koksma's theorem. For fixed `h ≠ 0` and any compact interval `[A, B]`, expand the `L²`
norm `∫_A^B |∑_{n < N} e(h ξ αⁿ)|² dξ = N (B − A) + 2 ∑_{m < n < N} O(|h|⁻¹ (αⁿ − αᵐ)⁻¹) = O(N)`,
apply Chebyshev's inequality along squares `N = k²` and the Borel–Cantelli lemma to get
`N⁻¹ ∑_{n < N} e(h ξ αⁿ) → 0` a.e. along squares, and interpolate to all `N` via
`|S_N − S_{k²}| ≤ 2 k + 1`; countably intersect over `h ∈ ℤ \ {0}` and `[−M, M]`.

Route for Pollington's theorem. Build a binary Cantor tree of nested closed intervals
`I_w ⊂ ℝ_{> 0}` indexed by blocks of `k` steps: fix the base scale `L = (p - q) / (2 q)` (strictly
less than `(p - q) / q`), so across `0 ≤ j < k` the total number of bad open subintervals hitting
`(s, s + ε) + ℤ` inside a parent interval of scaled length `L` is at most
`M ≤ ∑_{j < k} (L (p / q)^j + 2) < (1 / 2) (p / q)^k + 2 k`. Choose `k` large enough that
`(1 / 4) (p / q)^k - 2 k - 1 ≥ 2`, then choose `ε > 0` small enough that the total Lebesgue measure
of all bad open subintervals across the block is less than `L / 4`; subtracting `M + 1` boundary
fragments leaves at least `(L - L / 4) / (L / (p / q)^k) - (M + 1) > (1 / 4) (p / q)^k - 2 k - 1 ≥ 2`
disjoint closed subintervals of length `L / (p / q)^k` inside each parent interval. Compactness
injects `ℕ → Bool` into the gap-avoiding set, giving cardinality `𝔠`.

*Needs:* Mathlib `MeasureTheory.volume`, `MeasureTheory.ae`, `Complex.exp`, `Cardinal.continuum`,
`IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`, `Int.fract`;
ProbabilisticAndMetricNumberTheory §§2.1, 2.4, 2.5; §1.1.

**Checks.**

- Koksma's theorem holds for every real `α > 1`, including Pisot numbers like the golden ratio `φ`
  (where `dist(φⁿ, ℤ) → 0` for `ξ = 1`, showing `ξ = 1` lies in the null exceptional set).
- Combining Koksma and Pollington shows that the exceptional set of non-equidistributed (indeed
  non-dense) `ξ > 0` for `{ξ (p / q)ⁿ}` has Lebesgue measure `0` yet full continuum cardinality `𝔠`.

---

## Layer 3: Generalized Mahler `Z`-sets and `3 / 2` Z-number theory

### 3.1 Generalized Mahler `Z`-sets `ZSet p q s` and Tijdeman's existence threshold

For coprime `p > q ≥ 2` and `s : ℝ`, define the generalized Mahler `Z`-set `ZSet`
(`ZSet p q s : Set ℝ := {x : ℝ | 0 < x ∧ ∀ n : ℕ, Int.fract (x * ((p : ℝ) / q) ^ n) < s}`),
so Mahler's `3 / 2` Z-numbers are `IsZNumber x ↔ x ∈ ZSet 3 2 (1 / 2)`. Prove (Mahler 1968;
Tijdeman 1972, *K. Norske Vidensk. Selsk. Skr.* 16, 1–4; Flatto 1992, *Contemp. Math.* 135,
185–201; Bugeaud 2012, §3.3):

- **general structure and countability (`zSet_eq_floor_add_tail`, `countable_zSet`):** whenever
  `0 < s`, `(q : ℝ) * s ≤ 1`, and `(p : ℝ) * s ≤ q` (in particular for `s = 1 / q` whenever
  `q < p ≤ q ^ 2`, and for `p = 3, q = 2, s = 1 / 2`), every `x ∈ ZSet p q s` satisfies
  `⌊x * ((p : ℝ) / q) ^ n⌋ = ratOrbit p q ⌊x⌋ n` and `x = ⌊x⌋ + ratTail p q ⌊x⌋ 0`; hence `x` is
  uniquely determined by its integer part `⌊x⌋ ≥ 1`, and `(ZSet p q s).Countable`;
- **unconditional existence above the threshold (`infinite_zSet_of_threshold`):** whenever
  `(q - 1 : ℝ) ≤ s * (p - q)`, for every integer `a ≥ 1`, the canonical real
  `x_a = (a : ℝ) + ratTail p q a 0` lies in `ZSet p q s` (because `0 ≤ ratDigit p q a k ≤ q − 1`
  and `ratDigit p q a` is never eventually constant `q − 1` by §0.2, giving the strict bound
  `ratTail p q a n < (q - 1) / (p - q) ≤ s`); hence `(ZSet p q s).Infinite`;
- **the sharp `s = 1 / 2` and `s = 1 / q` specializations:**
  - at `s = 1 / 2`, `ZSet p q (1 / 2)` is infinite for every coprime `p ≥ 3 * q − 2` (in particular
    for every odd `p ≥ 5` when `q = 2`, leaving `p / q = 3 / 2` as the unique coprime `q = 2` base
    where emptiness of `ZSet p 2 (1 / 2)` is open);
  - at `s = 1 / q`, `ZSet p q (1 / q)` is infinite whenever `p ≥ q ^ 2` and countable whenever
    `p ≤ q ^ 2`.

*Needs:* §§0.1–0.2.

**Checks.**

- For `p = 5, q = 2, s = 1 / 2`: `3 * 2 − 2 = 4 ≤ 5`, and `1 + ratTail 5 2 1 0 ∈ ZSet 5 2 (1 / 2)`
  since every tail is strictly below `(2 − 1) / (5 − 2) = 1 / 3 < 1 / 2`.
- For `p = 7, q = 3, s = 1 / 2`: `3 * 3 − 2 = 7`, and every tail is strictly below
  `(3 − 1) / (7 − 3) = 1 / 2`, so `ZSet 7 3 (1 / 2)` is infinite even at exact equality
  `p = 3 q − 2` (by strictness from §0.2 aperiodicity).

### 3.2 Mahler's `3 / 2` Z-number theory: forbidden blocks, sparsity, and closed-window equivalence

Specialize to `p = 3, q = 2, s = 1 / 2`, defining `ZCond`
(`ZCond (x : ℝ) : Prop := ∀ n, Int.fract (x * (3 / 2 : ℝ) ^ n) < 1 / 2`), `IsZNumber`
(`IsZNumber (x : ℝ) : Prop := x ∈ ZSet 3 2 (1 / 2)`), `ZCondClosed`
(`ZCondClosed (x : ℝ) : Prop := ∀ n, Int.fract (x * (3 / 2 : ℝ) ^ n) ≤ 1 / 2`), and
`MahlerConjecture` (`MahlerConjecture : Prop := ∀ x : ℝ, ¬ IsZNumber x`, Mahler 1968). Prove
(Mahler 1968, *J. Austral. Math. Soc.* 8, 313–321; Flatto 1992, *Contemp. Math.* 135, 185–201;
Bugeaud 2012, §3.3):

- **Mahler's criterion (`mahlerConjecture_iff`):**
  `MahlerConjecture ↔ ∀ a : ℤ, 1 ≤ a → ∃ n : ℕ, 1 / 2 ≤ ratTail 3 2 a n`;
- **local digit constraints (Mahler 1968, §5):** for any Z-number `x`, `ε_n = 1 ↔ 1 / 3 ≤ r_n`,
  the block `11` never occurs (`ε_succ_eq_zero_of_ε_eq_one`), and every occurrence of `101` is
  followed by at least five zeros (`ε_eq_zero_of_101`);
- **sparsity (`card_zNumber_floors_le`, Mahler 1968, Theorem 1; Flatto 1992):** in every block of
  `4 ^ m` consecutive natural numbers `[t · 4^m, (t + 1) · 4^m)`, at most `3 ^ m` integers occur
  as `⌊x⌋` for a Z-number `x` (immediately from `2`-adic determinism of §0.1 and the forbidden
  block `11`, giving counting function `O(X^{log 3 / log 4})` and natural density zero), refined
  using Mahler's forbidden-word transfer matrix to Mahler's `O(X^{0.7})` counting bound
  (`#{x ∈ ZSet 3 2 (1 / 2) | x ≤ X} ≤ X ^ (0.7 : ℝ)` for sufficiently large `X`);
- **closed-window equivalence (`mahlerConjecture_iff_closed`, Mahler 1968, §4; Flatto 1992):**
  `{y (3 / 2)ⁿ} = 1 / 2` can hold for at most one `n`, so `ZCondClosed y` (`y > 0`) implies
  `IsZNumber (y * (3 / 2) ^ m)` for some `m`, and
  `MahlerConjecture ↔ ∀ y > 0, ¬ ZCondClosed y`.

*Needs:* Mathlib `Set.ncard`; §§0.1, 0.2, 3.1.

**Checks.**

- `IsZNumber x` implies `1 ≤ x`, `IsZNumber (3 * x / 2)`, and `2 * x * (3 / 2) ^ n ∉ ℤ` for all `n`.
- At `m = 1`, `card_zNumber_floors_le` says at most `3` of every `4` consecutive integers can be
  floors of Z-numbers (excluding the residue class `a ≡ 3 mod 4`, which starts with `11`).

---

## Scope and ownership

This roadmap owns:

- rational-base integer orbits `G(n + 1) = ⌈p G(n) / q⌉`, two-sided integer/real identities,
  `q`-adic determinism, unconditional aperiodicity, and Akiyama–Frougny–Sakarovitch base-`p / q`
  numeration (Layer 0);
- the Flatto–Lagarias–Pollington oscillation bound `limsup {ξ (p / q)ⁿ} − liminf {ξ (p / q)ⁿ} ≥ 1 / p`,
  Dubickas's closed-window exclusion for `q < p < q²`, and Vijayaraghavan's infinite-cluster-points
  theorem (Layer 1);
- Koksma's metric equidistribution theorem for `{ξ αⁿ}` and Pollington's continuum of gap-avoiding
  orbits for general coprime `p > q ≥ 2` (Layer 2);
- generalized Mahler `Z`-sets `ZSet p q s` (Mahler–Flatto countability regime `q s ≤ 1, p s ≤ q`
  and Tijdeman existence regime `q − 1 ≤ s (p − q)`), and Mahler's `3 / 2` Z-number theory
  including forbidden blocks, sparsity, and closed-window equivalence (Layer 3).

The following belong elsewhere:

- Mahler measure of polynomials and cyclotomic polynomials belong to
  CyclotomicPolynomialsAndMahlerMeasure; Pisot and Salem numbers belong to
  ClassicalArithmeticCompletion Layer 6.
- Mahler's transcendence method (`F(z) = A(z) F(z^q)`) belongs to
  DiophantineApproximationAndTranscendence §5.5.
- Integer-base `b`-adic digit sets and Besicovitch–Eggleston Hausdorff dimensions belong to
  DimensionOfMeasuresAndDigitSets.
- Self-similar Bernoulli convolution measures `ν_λ` belong outside this roadmap.
- Word factor complexity and Morse–Hedlund belong to SubspaceTheorem §7.3 (and Sturmian words to
  SturmianWordsAndThreeDistances); abstract uniform distribution modulo one and Weyl criteria
  belong to ProbabilisticAndMetricNumberTheory Layer 2.
- Mahler's conjecture itself (`∀ x, ¬ IsZNumber x`) is open and is defined as a proposition, never
  assumed or requested as a proved target.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/Order/Floor/Defs.lean`: `Int.floor`, `Int.fract`.
- `Mathlib/Data/Int/ModEq.lean`, `Mathlib/Data/Nat/GCD/Basic.lean`, `Mathlib/Data/Set/Card.lean`,
  `Mathlib/Data/Set/Finite/Basic.lean`: `Int.ModEq`, `Nat.Coprime`, `Set.ncard`, `Set.Infinite`.
- `Mathlib/Analysis/Complex/Exponential.lean`,
  `Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`: `Complex.exp`, `Real.pi`.
- `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean`, `Mathlib/Order/LiminfLimsup.lean`,
  `Mathlib/Topology/Defs/Filter.lean`, `Mathlib/Topology/Compactness/Compact.lean`: `tsum`,
  `HasSum`, `Filter.limsup`, `Filter.liminf`, `MapClusterPt`,
  `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`.
- `Mathlib/MeasureTheory/Measure/MeasureSpaceDef.lean`,
  `Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean`,
  `Mathlib/MeasureTheory/OuterMeasure/AE.lean`: `MeasureTheory.volume`, `MeasureTheory.ae`.
- `Mathlib/SetTheory/Cardinal/Continuum.lean`: `Cardinal.continuum`.

### From TauCetiRoadmap.SubspaceTheorem

- §7.3 (`complexity` of infinite words and Morse–Hedlund counting, used in Dubickas's closed-window
  exclusion in §1.1).

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheory

- §§2.1, 2.4, 2.5 (equidistribution as weak convergence, Weyl criteria, and
  `uniformDistribution_mod_one_tfae`, used in §2.1).

## References

- J. F. Koksma, "Ein mengentheoretischer Satz über die Gleichverteilung modulo Eins", *Compositio
  Math.* **2** (1935), 250–258.
- T. Vijayaraghavan, "On the fractional parts of the powers of a number (I)", *J. London Math. Soc.*
  **15** (1940), 159–160.
- K. Mahler, "An unsolved problem on the powers of 3/2", *J. Austral. Math. Soc.* **8** (1968),
  313–321.
- R. Tijdeman, "Note on Mahler's `3/2`-problem", *K. Norske Vidensk. Selsk. Skr.* **16** (1972),
  1–4.
- A. D. Pollington, "Progressions arithmétiques généralisées et le problème des `(3/2)ⁿ`",
  *C. R. Acad. Sci. Paris Sér. I Math.* **292** (1981), 383–384.
- L. Flatto, "`Z`-numbers and `β`-transformations", in *Symbolic Dynamics and its Applications*,
  Contemp. Math. **135**, AMS (1992), pp. 185–201.
- L. Flatto, J. C. Lagarias, and A. D. Pollington, "On the range of fractional parts `{ξ(p/q)ⁿ}`",
  *Acta Arith.* **70** (1995), 125–147.
- S. Akiyama, C. Frougny, and J. Sakarovitch, "Powers of rationals modulo 1 and rational base number
  systems", *Israel J. Math.* **168** (2008), 53–91.
- A. Dubickas, "Powers of a rational number modulo 1 cannot lie in a small interval", *Acta Arith.*
  **137** (2009), 233–239; "On the fractional parts of rational powers", *Int. J. Number Theory*
  **5** (2009), 1037–1048.
- Y. Bugeaud, *Distribution Modulo One and Diophantine Approximation*, Cambridge Tracts in
  Mathematics **193**, Cambridge University Press (2012), Chapters 1–3.
