# Roadmap: fractional parts of rational powers, Mahler's 3/2 problem, and the p-adic Mahler method

**Summary.** For a coprime rational ratio `p / q > 1` with `q ≥ 2` and a positive real `ξ`, the
sequence of fractional parts `{ξ (p / q)ⁿ}` displays behavior intermediate between integer-base
expansions (where every digit sequence arises and normal numbers are generic) and powers of Pisot
numbers (where `dist(ξ θⁿ, ℤ) → 0`). Even for `p / q = 3 / 2`, whether `{ξ (3 / 2)ⁿ}` can stay
inside `[0, 1/2)` forever — **Mahler's 3/2 problem** (1968) — remains open. Yet a rich
unconditional theory connects rational-base numeration, integer recurrences, `q`-adic series,
combinatorics on words, metric equidistribution, Cantor-set constructions, generalized `Z`-sets,
and the `ℓ`-adic Mahler transcendence method across all primes `ℓ`. This roadmap builds that theory
cleanly in Tau Ceti.

The headline theorems are these.

- **Two-sided real/`q`-adic structure, rational-base numeration, and aperiodicity.** The ceiling
  integer orbit `G(n + 1) = ⌈p G(n) / q⌉` with residue digits
  `E(n) = q G(n + 1) − p G(n) ∈ {0, …, q − 1}` satisfies
  `qⁿ G(n) = pⁿ a + ∑_{k < n} p^{n−1−k} qᵏ E(k)`, so the digit series converges to a real tail
  `R(0)` in `ℝ` and to `−p a` in `ℚ_ℓ` for every prime `ℓ ∣ q`. The first `k` digits are
  determined by `a mod qᵏ`, and for every integer `a ≥ 1` the digit word `E(a, ·)` is never
  eventually periodic. Dually, the Akiyama–Frougny–Sakarovitch (2008) greedy algorithm assigns
  every nonnegative integer a unique finite base-`p / q` expansion over `{0, …, p − 1}`.
- **Flatto–Lagarias–Pollington (1995), Dubickas (2009), and Vijayaraghavan (1940).** For every
  coprime `p > q ≥ 2` and every `ξ > 0`, the oscillation span satisfies
  `limsup {ξ (p / q)ⁿ} − liminf {ξ (p / q)ⁿ} ≥ 1 / p`, and `{ξ (p / q)ⁿ}` has infinitely many
  limit points in `[0, 1]`. Whenever `q < p < q²`, Dubickas's closed-window strengthening excludes
  every closed interval `[s, s + 1 / p] + ℤ` from trapping `{ξ (p / q)ⁿ}`. For `3 / 2`, a dense
  set of positions `s` admits strictly wider excluded windows `[s, s + 1 / 3 + δ(s))`, whereas
  improving `1 / 3` uniformly at `s = 0` is equivalent to a Collatz-type 2-adic valuation
  statement on the ceiling orbit.
- **Koksma's metric theorem (1935) vs. Pollington's theorem (1981).** For every real `α > 1` (in
  particular every `p / q > 1`), `{ξ αⁿ}` is uniformly distributed modulo `1` for Lebesgue-almost
  every `ξ ∈ ℝ`. In sharp contrast, for every coprime `p > q ≥ 2`, there exist continuum many
  (`#S = 𝔠`) positive reals `ξ > 0` whose fractional parts `{ξ (p / q)ⁿ}` avoid a fixed open arc of
  positive length forever (including an explicit `3 / 2`-orbit staying in `[0, 4 / 5]`), and
  continuum many oscillating orbits with no limiting empirical distribution.
- **Generalized Mahler `Z`-sets and `3 / 2` Z-number theory (1968).** For coprime `p > q ≥ 2` and
  `s ∈ (0, 1]`, the set of positive reals `x` with `{x (p / q)ⁿ} < s` for all `n` is countable
  whenever `q s ≤ 1` and `p s ≤ q` (each `x` is uniquely determined by `⌊x⌋`), and infinite
  whenever `q − 1 ≤ s (p − q)` (in particular `p ≥ 3 q − 2` at `s = 1 / 2`, making `3 / 2` the
  unique open coprime `q = 2` base). For `p / q = 3 / 2` and `s = 1 / 2`, Z-numbers have at most
  `3ᵐ` floors in any block of `4ᵐ` consecutive integers (`O(X^{log 3 / log 4})`), at most
  `N / 3 + 1` odd floors among the first `N` iterates, closed-window equivalence, implication of
  low-valuation hits for all `K ≥ 2`, and an explicit `9/19 → 4/19 → 6/19` 3-cycle of the
  fractional-part map inside `[0, 1 / 2)` (refuting Strauch 2021 Theorem 9).
- **The general `ℓ`-adic Mahler method.** For any prime `ℓ`, any nonzero rational `w ∈ ℚ` with
  `‖w‖_ℓ < 1`, and any non-eventually-periodic bounded integer sequence `ε` satisfying a first-order
  Mahler functional equation `F(z) = P(z) + c F(z^M)` (`M ≥ 2`, `c ∈ ℤ \ {0}`, `P ∈ ℤ[z]`), the
  series `F(z)` is transcendental over `ℚ(z)` and its `ℓ`-adic value `F(w) ∈ ℚ_ℓ` is irrational.
  Hence for **every** coprime `p > q ≥ 2` and every `a ≥ 1`, no integer-orbit digit word (and no
  Z-number parity word) is of first-order Mahler type.

This roadmap builds on Mathlib's real floor/fractional part, `ℓ`-adic numbers, Lebesgue measure,
limit superior/inferior, and continuum cardinality, and sits alongside ClassicalArithmeticCompletion
(Pisot and Salem numbers, the contrasting algebraic-integer regime where `dist(ξ θⁿ, ℤ) → 0`),
SubspaceTheorem (word complexity and Morse–Hedlund), ProbabilisticAndMetricNumberTheory (uniform
distribution modulo one and Weyl criteria), and DiophantineApproximationAndTranscendence (complex
analytic Mahler systems).

Layer 0 establishes rational-base integer orbits, the two-sided real/`q`-adic series, aperiodicity,
and Akiyama–Frougny–Sakarovitch rational-base numeration. Layer 1 proves Flatto–Lagarias–Pollington,
Dubickas's closed-window exclusion (`q < p < q²`), Vijayaraghavan's theorem, and dense
longer-window exclusions for `3 / 2`. Layer 2 proves Koksma's metric equidistribution theorem
alongside Pollington's continuum real-orbit realizability and the exact Collatz-valuation
obstruction to uniform improvements of `1 / 3`. Layer 3 develops generalized Mahler `Z`-sets and
the full `3 / 2` Z-number theory. Layer 4 develops the general `ℓ`-adic Mahler irrationality method
at arbitrary `w ∈ ℚ \ {0}` (`‖w‖_ℓ < 1`) and excludes first-order Mahler digit words for all
rational-power orbits and Z-numbers.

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
- **`ℓ`-adic numbers.** Layer 4 uses Mathlib's `ℚ_[ℓ]` (`Padic ℓ`, `[Fact ℓ.Prime]`) at any nonzero
  rational `w : ℚ` with `‖(w : ℚ_[ℓ])‖ < 1`, so `∑' n, (ε n : ℚ_[ℓ]) * (w : ℚ_[ℓ]) ^ n` converges
  unconditionally for every bounded integer sequence `ε`. For coprime `p > q ≥ 2`, picking any
  prime `ℓ ∣ q` gives `‖((q : ℚ) / p : ℚ_[ℓ])‖ ≤ 1 / ℓ < 1`.
- **Homes.** `TauCeti/NumberTheory/RationalPowers/` for Layers 0–3 and
  `TauCeti/NumberTheory/Padics/MahlerMethod/` for Layer 4.

---

## Layer 0: Rational-base integer orbits, two-sided expansions, and base-`p/q` numeration

### 0.1 Integer orbits and the two-sided real/`q`-adic identity

For coprime `p > q ≥ 2` and `a : ℤ`, define `ratOrbit`, `ratDigit`, and `ratTail`
(`ratOrbit p q a`, `ratDigit p q a`, and `ratTail p q a`) as in the Conventions. Prove:

- `0 ≤ ratDigit p q a n < q`, and for `(p, q) = (3, 2)`, `ratDigit 3 2 a n = ratOrbit 3 2 a n % 2`;
- **exact orbit identity (`candidate_pow`):**
  `(a + ratTail p q a 0) * ((p : ℝ) / q) ^ n = ratOrbit p q a n + ratTail p q a n` for every `n`;
- **two-sided series identity (`q_pow_mul_ratOrbit`):**
  `q ^ n * ratOrbit p q a n = p ^ n * a + ∑ k ∈ Finset.range n, p ^ (n - 1 - k) * q ^ k * ratDigit p q a k`;
  in particular, for every prime `ℓ ∣ q`, the digit series
  `∑' k, (ratDigit p q a k : ℚ_[ℓ]) * ((q : ℚ_[ℓ]) / p) ^ k` converges in `ℚ_[ℓ]` to `-(p : ℚ_[ℓ]) * a`;
- **`q`-adic determinism (`ratDigit_eq_iff_modEq`):** for all `k : ℕ` and `a, b : ℤ`,
  `(∀ n < k, ratDigit p q a n = ratDigit p q b n) ↔ a ≡ b [ZMOD (q : ℤ) ^ k]`.

*Needs:* Mathlib `Int.ediv`, `Int.ModEq`, `Nat.Coprime`, `tsum`, `HasSum`, `Padic`.

**Checks.**

- For `p = 3, q = 2, a = 1`: `ratOrbit 3 2 1` begins `1, 2, 3, 5, 8, 12, 18, 27, …` with parity
  digits `1, 0, 1, 1, 0, 0, 0, 1, …`.
- At `k = 0`, `ratDigit_eq_iff_modEq` holds vacuously (`a ≡ b [ZMOD 1]`); at `k = 1`,
  `ratDigit 3 2 a 0 = ratDigit 3 2 b 0 ↔ a ≡ b [ZMOD 2]`.

### 0.2 Growth, non-integrality, and aperiodicity

For coprime `p > q ≥ 2`:

- prove strict monotonicity and exact two-sided exponential growth bounds for `a ≥ 1`:
  `StrictMono (ratOrbit p q a)` and
  `(a : ℝ) * ((p : ℝ) / q) ^ n ≤ ratOrbit p q a n ≤ (a + (q - 1 : ℝ) / (p - q)) * ((p : ℝ) / q) ^ n - (q - 1 : ℝ) / (p - q)`
  (directly from `q G(n + 1) = p G(n) + E(n)` with `0 ≤ E(n) ≤ q - 1`);
- prove `fract_pow_eq_finite`: for any `ξ : ℝ` with `ξ ≠ 0` and any `y : ℝ`, the set
  `{n : ℕ | Int.fract (ξ * ((p : ℝ) / q) ^ n) = y}` is finite (two equal fractional parts force
  `ξ ((p / q) ^ m − (p / q) ^ n) ∈ ℤ`, making `ξ` rational, after which `q`-adic valuation growth
  caps the number of repetitions);
- prove **unconditional aperiodicity (`ratDigit_not_eventuallyPeriodic`):** for every integer
  `a ≥ 1`, the digit word `ratDigit p q a` is never eventually periodic (`¬ ∃ m T, 0 < T ∧ ∀ n ≥ m, ratDigit p q a (n + T) = ratDigit p q a n`),
  using the two-sided identity of §0.1 to show an eventual period would force a rational `ξ` with
  infinitely many equal fractional parts.

*Needs:* Mathlib `Int.fract`; §0.1.

**Checks.**

- At `a = 0`, `ratOrbit p q 0 n = 0` and `ratDigit p q 0 n = 0` for all `n`, and at `p = 3, q = 2, a = -1`,
  `ratOrbit 3 2 (-1) n = -1` with constant digits `1`: both are periodic, confirming `1 ≤ a` cannot
  be dropped.
- At `p = 5, q = 4, a = 1, n = 3`: `ratOrbit 5 4 1 3 = 4 > 2 * (5/4)^3 = 3.90625`, whereas the
  exact bound `(1 + 3/1) * (5/4)^3 - 3 = 4.8125 ≥ 4` holds.

### 0.3 Rational-base `p / q` numeration (Akiyama–Frougny–Sakarovitch)

For coprime `p > q ≥ 1`, define the **rational-base `p / q` numeration system** of Akiyama, Frougny,
and Sakarovitch (2008): given `N : ℕ`, initialize `N₀ = q * N` and iterate the modified Euclidean
division step `a_k = N_k % p ∈ {0, …, p − 1}`, `N_{k+1} = q * (N_k / p)` until `N_k = 0`, producing
the digit list `ratBaseDigits` (`ratBaseDigits p q N : List ℕ`, computed via the strong-recursion
helper `ratBaseDigitsAux`, least-significant digit first, with no trailing `0`), and define the
value map `ratBaseVal`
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

## Layer 1: Flatto–Lagarias–Pollington, Dubickas, Vijayaraghavan, and longer windows

### 1.1 Flatto–Lagarias–Pollington oscillation span and Dubickas closed-window exclusion

Prove the unconditional oscillation-span theorem of Flatto, Lagarias, and Pollington (1995,
Theorem 1.4) for all coprime `p > q ≥ 2`, together with Dubickas's (2009, *Acta Arith.*)
closed-window strengthening for `q < p < q ^ 2`:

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

Define `clusterPoints` (`clusterPoints p q ξ : Set ℝ`) as the set of limit points (`MapClusterPt · Filter.atTop`) of
`fun n => Int.fract (ξ * ((p : ℝ) / q) ^ n)` in `[0, 1]`. Prove **Vijayaraghavan's theorem (1940)**
(`vijayaraghavan_infinite_clusterPoints`):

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

### 1.3 Dense longer-window exclusions for `3 / 2`

For `s ∈ [0, 1)`, define the piecewise-linear map `Ts` (`Ts s : ℝ → ℝ`) by
`Ts s r = (3 * r - if r < (2 * s + 1) / 3 then 0 else 1) / 2`. Prove for `p = 3, q = 2`:

- **half-open window reduction:** if `t < 1 / 2`, `s + 3 * t ≤ 2`, and `ξ (3 / 2)ⁿ − g_n ∈ [s, s + t)`
  for all `n`, then `g` is the integer orbit `ratOrbit 3 2 g₀` and the remainders satisfy
  `R(n + 1) = Ts s (R n)`;
- **strict exit criterion (`window_of_orbit`):** if `δ > 0`, `t = 1 / 3 + δ < 1 / 2`,
  `s + 3 * t ≤ 2`, the orbit `s_k = (Ts s)^[k] s` exits `[s, s + t)` at step `N`
  (`s + t ≤ s_N`), and the bottom strip `[s, s + δ)` follows `s_k` without crossing the
  discontinuity `(2 * s + 1) / 3` for all `k < N`, then for every `ξ > 0` some `ξ (3 / 2)ⁿ` lies
  outside `[s, s + t) + ℤ`;
- **explicit longer windows:** instantiate `window_of_orbit` at `s = 1 / 3` (length `10 / 27`),
  `s = 1 / 6` (length `59 / 162`), and `s = 1 / 2` (length `19 / 54`), and prove that the set of
  positions `s ∈ [0, 1)` admitting some excluded window of length strictly exceeding `1 / 3` is
  dense in `[0, 1)`.

*Needs:* §§0.1, 1.1.

**Checks.**

- At `s = 1 / 3`: `10 / 27 = 1 / 3 + 1 / 27 > 1 / 3`; at `s = 1 / 6`: `59 / 162 = 1 / 3 + 5 / 162`;
  at `s = 1 / 2`: `19 / 54 = 1 / 3 + 1 / 54`.
- At `s = 0`, `Ts 0 0 = 0` is a fixed point, so `s_k = 0` never exits `[0, 1 / 3 + δ)`: the orbit
  criterion does not apply at `s = 0` (see §2.2).

---

## Layer 2: Koksma's metric theorem, Pollington's theorem, and the valuation obstruction

### 2.1 Koksma's metric equidistribution theorem vs. Pollington's exceptional continuum

Define `IsUniformlyDistributedModOne` (`IsUniformlyDistributedModOne (u : ℕ → ℝ) : Prop`) via Weyl's exponential-sum criterion
(bridged via `uniformDistribution_mod_one_tfae` in ProbabilisticAndMetricNumberTheory §§2.1, 2.4,
2.5): for every nonzero integer `h : ℤ`,
`Filter.Tendsto (fun N : ℕ ↦ (1 / (N : ℂ)) * ∑ n ∈ Finset.range N, Complex.exp (2 * Real.pi * Complex.I * (h : ℂ) * (u n : ℂ))) Filter.atTop (nhds 0)`.

Prove both the generic metric behavior and its sharp exceptional counterpart:

- **Koksma's metric theorem (1935, `koksma_ae_uniformlyDistributed`):** for every real `α > 1`
  (and in particular for every rational `p / q > 1`), for Lebesgue-almost every `ξ : ℝ`
  (`∀ᵐ ξ ∂MeasureTheory.volume`), the sequence `fun n ↦ ξ * α ^ n` is uniformly distributed modulo
  `1` (`IsUniformlyDistributedModOne (fun n ↦ ξ * α ^ n)`); equivalently (by
  ProbabilisticAndMetricNumberTheory §2.5), for every `[a, b) ⊆ [0, 1]` (and equivalently `[a, b]`
  since singletons have frequency `0`), the asymptotic frequency of `Int.fract (ξ * α ^ n) ∈ [a, b)`
  equals `b − a`;
- **Pollington's continuum theorem for general coprime `p > q ≥ 2` (`card_gapAvoiding_eq_continuum_general`):**
  for every coprime `p > q ≥ 2`, there exists `ε > 0` such that for every `s : ℝ`, the set of
  positive reals `ξ > 0` avoiding the open arc `(s, s + ε) + ℤ` forever
  (`∀ n : ℕ, ∀ k : ℤ, ¬ (s < ξ * ((p : ℝ) / q) ^ n - k ∧ ξ * ((p : ℝ) / q) ^ n - k < s + ε)`)
  has cardinality `Cardinal.continuum` (`𝔠`);
- **explicit `3 / 2` witnesses (`exists_orbit_le_four_fifths`, `card_gapAvoiding_eq_continuum`,
  `card_oscillating_eq_continuum`):** for `p = 3, q = 2`, construct an explicit `ξ > 0` with
  `∀ n : ℕ, Int.fract (ξ * (3 / 2 : ℝ) ^ n) ≤ 4 / 5` (avoiding `(4 / 5, 1)` forever), prove that
  `{ξ > 0 | ∀ n, Int.fract (ξ * (3 / 2)ⁿ) ≤ 199 / 200}` has cardinality `𝔠`, and construct
  continuum many `ξ > 0` whose Cesàro empirical means of `Int.fract (ξ * (3 / 2)ⁿ)` fail to
  converge (oscillating by at least `4 / 35`).

Route for Koksma's theorem. For fixed `h ≠ 0` and any compact interval `[A, B]`, expand the `L²`
norm `∫_A^B |∑_{n < N} e(h ξ αⁿ)|² dξ = N (B − A) + 2 ∑_{m < n < N} O(|h|⁻¹ (αⁿ − αᵐ)⁻¹) = O(N)`,
apply Chebyshev's inequality along squares `N = k²` and the Borel–Cantelli lemma to get
`N⁻¹ ∑_{n < N} e(h ξ αⁿ) → 0` a.e. along squares, and interpolate to all `N` via `|S_N − S_{k²}| ≤ 2 k + 1`;
countably intersect over `h ∈ ℤ \ {0}` and `[−M, M]`.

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

### 2.2 The Collatz-valuation obstruction to uniform improvements of `1 / 3`

Define `HitsLowValuation` (`HitsLowValuation (K : ℕ) : Prop`) as the Collatz-type assertion that for every integer
`a ≥ 1`, there exists `n : ℕ` such that `ratOrbit 3 2 a n` is odd and
`¬ ((2 : ℤ) ^ (K + 1) ∣ 3 * ratOrbit 3 2 a n + 1)` (equivalently, the `1` in the parity word at
position `n` is followed by fewer than `K` zeros). Prove:

- `window_zero_of_hitsLowValuation`: `HitsLowValuation K` implies that for every `ξ > 0`, some
  `ξ (3 / 2)ⁿ` lies outside `[0, 1 / 3 + (2 / 3) ^ K / 9) + ℤ`;
- `confined_of_highValuation`: conversely, if some integer `a ≥ 1` has every odd term of its orbit
  satisfying `2 ^ (K + 1) ∣ 3 * g + 1`, then `ξ = a + ratTail 3 2 a 0 > 0` satisfies
  `∀ n, Int.fract (ξ * (3 / 2)ⁿ) ≤ 1 / 3 + (2 / 3) ^ (K + 1)`;
- **exact equivalence (`improvement_at_zero_iff`):**
  `(∃ δ > 0, ∀ ξ > 0, ∃ n, ∀ k : ℤ, ¬ (0 ≤ ξ * (3 / 2)ⁿ - k ∧ ξ * (3 / 2)ⁿ - k < 1 / 3 + δ)) ↔ ∃ K, HitsLowValuation K`.

*Needs:* §§0.1, 1.1.

**Checks.**

- `HitsLowValuation 1` says every orbit hits an odd term `O` with `4 ∤ 3O + 1` (i.e., `O ≡ 3 mod 4`,
  which forces `11` in the parity word) and implies Mahler's conjecture (§3.2).

---

## Layer 3: Generalized Mahler `Z`-sets and `3 / 2` Z-number theory

### 3.1 Generalized Mahler `Z`-sets `ZSet p q s` and the `p ≥ 3q − 2` existence threshold

For coprime `p > q ≥ 2` and `s : ℝ`, define the generalized Mahler `Z`-set `ZSet`
(`ZSet p q s : Set ℝ := {x : ℝ | 0 < x ∧ ∀ n : ℕ, Int.fract (x * ((p : ℝ) / q) ^ n) < s}`),
so Mahler's `3 / 2` Z-numbers are `IsZNumber x ↔ x ∈ ZSet 3 2 (1 / 2)`. Prove:

- **general structure and countability (`zSet_eq_floor_add_tail`, `countable_zSet`):** whenever
  `0 < s`, `(q : ℝ) * s ≤ 1`, and `(p : ℝ) * s ≤ q` (in particular for `s = 1 / q` whenever
  `q < p ≤ q ^ 2`, and for `p = 3, q = 2, s = 1 / 2`), every `x ∈ ZSet p q s` satisfies
  `⌊x * ((p : ℝ) / q) ^ n⌋ = ratOrbit p q ⌊x⌋ n` and `x = ⌊x⌋ + ratTail p q ⌊x⌋ 0`; hence `x` is
  uniquely determined by its integer part `⌊x⌋ ≥ 1`, and `(ZSet p q s).Countable`;
- **general unconditional existence (`infinite_zSet_of_threshold`):** whenever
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

### 3.2 Mahler's `3 / 2` Z-number theory: sparsity, odd-density, closed-window, and the `9/19` cycle

Specialize to `p = 3, q = 2, s = 1 / 2`, defining `ZCond` (`ZCond (x : ℝ) : Prop := ∀ n, Int.fract (x * (3 / 2 : ℝ) ^ n) < 1 / 2`),
`IsZNumber` (`IsZNumber (x : ℝ) : Prop := 0 < x ∧ ZCond x`), `ZCondClosed` (`ZCondClosed (x : ℝ) : Prop := ∀ n, Int.fract (x * (3 / 2 : ℝ) ^ n) ≤ 1 / 2`),
and `MahlerConjecture` (`MahlerConjecture : Prop := ∀ x : ℝ, ¬ IsZNumber x`, Mahler 1968). Prove:

- **Mahler's criterion (`mahlerConjecture_iff`):**
  `MahlerConjecture ↔ ∀ a : ℤ, 1 ≤ a → ∃ n : ℕ, 1 / 2 ≤ ratTail 3 2 a n`;
- **local digit constraints:** for any Z-number `x`, `ε_n = 1 ↔ 1 / 3 ≤ r_n`, the block `11` never
  occurs (`ε_succ_eq_zero_of_ε_eq_one`), and every occurrence of `101` is followed by at least five
  zeros (`ε_eq_zero_of_101`);
- **sparsity (`card_zNumber_floors_le`):** in every block of `4 ^ m` consecutive natural numbers
  `[t · 4^m, (t + 1) · 4^m)`, at most `3 ^ m` integers occur as `⌊x⌋` for a Z-number `x` (so the
  floors of Z-numbers have counting function `O(X^{log 3 / log 4})` and natural density zero);
- **closed-window equivalence (`mahlerConjecture_iff_closed`):** `{y (3 / 2)ⁿ} = 1 / 2` can hold
  for at most one `n`, so `ZCondClosed y` (`y > 0`) implies `IsZNumber (y * (3 / 2) ^ m)` for some
  `m`, and `MahlerConjecture ↔ ∀ y > 0, ¬ ZCondClosed y`;
- **sharp odd-density bound (`IsZNumber.three_mul_sum_parity_le`, `mahlerConjecture_of_odd_density`):**
  every `{0, 1}`-word with no `11` in which every `101` is followed by five zeros has at most
  `N / 3 + 1` ones among its first `N` letters (sharp for `(100)^∞`); hence every Z-number `x`
  satisfies `3 * ∑ n ∈ Finset.range N, (⌊x * (3 / 2) ^ n⌋ % 2) ≤ N + 3` for all `N`, and if every
  orbit `ratOrbit 3 2 a` (`a ≥ 1`) eventually exceeds `N / 3 + 1` odd terms, then `MahlerConjecture`
  holds;
- **consequences of Mahler's conjecture (`hitsLowValuation_of_mahler`, `improvement_at_zero_of_mahler`):**
  if every `1` in a parity word is followed by `K ≥ 2` zeros then every tail is at most
  `(1 / 3) / (1 − (2 / 3)^{K + 1}) ≤ 9 / 19 < 1 / 2`; hence `MahlerConjecture` implies
  `HitsLowValuation K` for every `K ≥ 2` and excludes `[0, 1 / 3 + 4 / 81)`;
- **explicit 3-cycle in `[0, 1 / 2)` (`cycle_9_19`):** the map `Ts 0` has the 3-cycle
  `9/19 → 4/19 → 6/19 → 9/19` strictly inside `[0, 1 / 2)`, giving a non-Dirac `Ts 0`-invariant
  probability measure `(δ_{9/19} + δ_{4/19} + δ_{6/19}) / 3` supported in `[0, 1 / 2)` (refuting
  Theorem 9 of Strauch 2021).

*Needs:* Mathlib `Set.ncard`; §§1.3, 2.2, 3.1.

**Checks.**

- `IsZNumber x` implies `1 ≤ x`, `IsZNumber (3 * x / 2)`, and `2 * x * (3 / 2) ^ n ∉ ℤ` for all `n`.
- For `K = 2`, `(1 / 3) / (1 - (2 / 3)^3) = 9 / 19 < 1 / 2`, matching the periodic orbit
  `9/19 → 4/19 → 6/19` whose digit word is `(100)^∞`.

---

## Layer 4: The general `ℓ`-adic Mahler method for digit sequences

### 4.1 General `ℓ`-adic Mahler irrationality at arbitrary `w ∈ ℚ \ {0}` (`‖w‖_ℓ < 1`)

Fix any prime `ℓ : ℕ` (`[Fact ℓ.Prime]`), and define `evalSeries`
(`evalSeries ℓ (ε : ℕ → ℤ) (z : ℚ_[ℓ]) : ℚ_[ℓ] := ∑' n, (ε n : ℚ_[ℓ]) * z ^ n`). Prove:

- `evalSeries_mahler`: if `ε : ℕ → ℤ` is bounded (`∃ B, ∀ n, |ε n| ≤ B`) and satisfies
  `ε n = p_poly n + if M ∣ n then c * ε (n / M) else 0` for `M ≥ 2`, `c ∈ ℤ \ {0}`, and a finitely
  supported `p_poly : ℕ → ℤ`, then `evalSeries ℓ ε z = P(z) + c * evalSeries ℓ ε (z ^ M)` for every
  `z : ℚ_[ℓ]` with `‖z‖ < 1` (note that boundedness + aperiodicity automatically force `|c| = 1`,
  since `|c| ≥ 2` would give `ε (M^k n) = c^k ε n` for `n > d` and force `ε` to vanish above `d`);
- `eventuallyPeriodic_of_recurrence`: a bounded integer sequence satisfying a nontrivial integer
  linear recurrence from some index onward is eventually periodic (so `F(z) = ∑ ε_n z^n` is
  rational over `ℚ(z)` if and only if `ε` is eventually periodic);
- **functional-equation algebraicity collapse (`transcendental_of_mahler_eq`):** if `F(z) ∈ ℚ⟦z⟧`
  satisfies `F(z) = P(z) + c F(z^M)` (`M ≥ 2`, `c ≠ 0`, `P ∈ ℚ[z]`) and is algebraic over `ℚ(z)`,
  then `F(z)` is rational over `ℚ(z)` (Nishioka, §1.3 / Theorem 1.3.1: compare the trace coefficient of the
  minimal polynomial `Q(z, Y)` with `Q(z^M, Y)` to obtain a rational solution `G(z)` of the same
  equation; then `H = F − G` satisfies `H(z) = c H(z^M)` as a Laurent series, ruling out negative
  powers via minimal order `k₀ < 0 → M k₀ < k₀` and positive powers via minimal positive order
  `k₁ > 0 → M k₁ > k₁`, forcing `H` constant);
- **Siegel auxiliary polynomial and ultrametric non-vanishing:** for any `m, L : ℕ`, construct
  integer polynomials `A₀, …, A_m ∈ ℤ[z]` of degree `≤ L`, not all zero, such that
  `R(z) = ∑_{j=0}^m A_j(z) F(z)^j` vanishes to order at least `(m + 1) L` at `z = 0`; when `F(z)` is
  not algebraic over `ℚ(z)`, `R(z)` has a first nonzero coefficient `r_N ≠ 0`, so by the ultrametric
  inequality `‖R(z)‖_ℓ = ‖r_N‖_ℓ · ‖z‖_ℓ^N ≠ 0` for all sufficiently small nonzero `z ∈ ℚ_[ℓ]`;
- **general `ℓ`-adic Mahler irrationality theorem (`irrational_of_mahler_eq_padic`):** for every
  prime `ℓ`, every nonzero rational `w : ℚ` with `‖(w : ℚ_[ℓ])‖ < 1`, every `M ≥ 2`, every nonzero
  `c : ℤ`, every finitely supported `p_poly : ℕ → ℤ`, and every bounded integer sequence `ε : ℕ → ℤ`
  that is not eventually periodic and satisfies
  `∀ n, ε n = p_poly n + if M ∣ n then c * ε (n / M) else 0`, the `ℓ`-adic value
  `evalSeries ℓ ε (w : ℚ_[ℓ])` is irrational (`≠ (r : ℚ_[ℓ])` for every `r : ℚ`).

Route. Suppose `evalSeries ℓ ε w = r ∈ ℚ`. Choose `m` large enough that
`max |w.num| w.den * ‖(w : ℚ_[ℓ])‖ ^ (m + 1) < 1`, then choose `L` large enough that
`(max |w.num| w.den) ^ (1 + m * d / (M * L)) * ‖(w : ℚ_[ℓ])‖ ^ (m + 1) < 1`. By the algebraicity
collapse and aperiodicity, `R(z) = ∑_{j=0}^m A_j(z) F(z)^j ≠ 0`, so `R(w^{M^k}) ≠ 0` for all
sufficiently large `k`. Iterating `F(z) = P(z) + c F(z^M)` expresses `F(w^{M^k})` as a rational
with denominator dividing `c^k · D · w.den^{d · M^{k-1}}`; clearing denominators yields a nonzero
integer `U_k` with `|U_k| · ‖U_k‖_ℓ → 0` as `k → ∞`, contradicting `|U_k| · ‖U_k‖_ℓ ≥ 1`.

*Needs:* Mathlib `Padic`, `Padic.norm_int_le_one`, `Polynomial`, `PowerSeries`, `tsum`.

**Checks.**

- At `ℓ = 2, w = 2 / 3, c = 1`, linear auxiliary polynomials (`m = 1`) already suffice since
  `3 * (1 / 2)^2 = 3 / 4 < 1`.
- At `ℓ = 2, w = 2 / 5`, `m = 1` fails (`5 * (1 / 2)^2 = 5 / 4 > 1`) whereas `m = 2` succeeds
  (`5 * (1 / 2)^3 = 5 / 8 < 1`), illustrating why arbitrary `w` needs degree `m`.
- For the Fredholm indicator `ε n = 1` iff `n = 2^j`, `evalSeries ℓ ε w` is irrational in `ℚ_[ℓ]`
  for every prime `ℓ` and every nonzero `w ∈ ℚ` with `‖w‖_ℓ < 1`.

### 4.2 Exclusion of first-order Mahler digit words for all `p / q`-orbits and Z-numbers

Combine §4.1 with the `ℓ`-adic evaluation `evalSeries ℓ (ratDigit p q a) ((q : ℚ_[ℓ]) / p) = -(p : ℚ_[ℓ]) * a ∈ ℚ`
(§0.1, choosing any prime `ℓ ∣ q`) and unconditional aperiodicity (§0.2) to prove:

- **`ratDigit_ne_of_mahler_eq`:** for **every** coprime `p > q ≥ 2`, every integer `a ≥ 1`, every
  `M ≥ 2`, every nonzero `c : ℤ`, and every finitely supported `p_poly : ℕ → ℤ`, the digit sequence
  `ratDigit p q a` does not satisfy
  `∀ n, ratDigit p q a n = p_poly n + if M ∣ n then c * ratDigit p q a (n / M) else 0`;
- **`IsZNumber.parity_ne_of_mahler_eq`:** no Z-number `x` has a parity word
  `n ↦ ⌊x * (3 / 2) ^ n⌋ % 2` of first-order Mahler type;
- **concrete separation witness (`parity_ne_indicator_inGeom`):** no positive integer `3 / 2`-orbit
  and no Z-number has parity word `1_{{9 · 2^j} ∪ {13 · 2^j}}`, even though this word avoids `11`
  and `101`, has all tails strictly below `1 / 2`, and agrees with some `ratOrbit 3 2 a` on every
  finite prefix (by §0.1).

*Needs:* §§0.1, 0.2, 3.2, 4.1.

**Checks.**

- Because `q ≥ 2` always has a prime factor `ℓ ∣ q` and `Nat.Coprime p q` implies `ℓ ∤ p`,
  `‖((q : ℚ) / p : ℚ_[ℓ])‖ ≤ 1 / ℓ < 1` holds for every coprime `p > q ≥ 2` with no case splits.
- In `1_{{9 · 2^j} ∪ {13 · 2^j}}`, the nonzero indices are `9, 13, 18, 26, 36, 52, …`, whose
  minimum gap is `4` (no `11` and no `101`), so its local tail supremum is strictly below `1 / 2`;
  only the 2-adic Mahler method rules it out as an integer-orbit parity word.

---

## Scope and ownership

This roadmap owns:

- rational-base integer orbits `G(n + 1) = ⌈p G(n) / q⌉`, two-sided real/`q`-adic series,
  `q`-adic determinism, unconditional aperiodicity, and Akiyama–Frougny–Sakarovitch base-`p / q`
  numeration (Layer 0);
- the Flatto–Lagarias–Pollington oscillation bound `limsup {ξ (p / q)ⁿ} − liminf {ξ (p / q)ⁿ} ≥ 1 / p`,
  Dubickas's closed-window exclusion for `q < p < q²`, Vijayaraghavan's infinite-cluster-points
  theorem, and dense longer-window exclusions for `3 / 2` (Layer 1);
- Koksma's metric equidistribution theorem for `{ξ αⁿ}`, Pollington's continuum of gap-avoiding
  and non-equidistributed orbits for general coprime `p > q ≥ 2`, and the exact `HitsLowValuation`
  obstruction to uniform improvements of `1 / 3` (Layer 2);
- generalized Mahler `Z`-sets `ZSet p q s` (countability regime `q s ≤ 1, p s ≤ q` and existence
  regime `q − 1 ≤ s (p − q)`), and the full `3 / 2` Z-number theory including sparsity, odd-density
  bounds, closed-window equivalence, and the `9/19` 3-cycle counterexample (Layer 3);
- the general `ℓ`-adic Mahler irrationality method at arbitrary `w ∈ ℚ \ {0}` (`‖w‖_ℓ < 1`) and
  exclusion of first-order Mahler digit words for all coprime `p / q`-orbits and Z-numbers (Layer 4).

The following belong elsewhere:

- Mahler measure of polynomials and cyclotomic polynomials belong to
  CyclotomicPolynomialsAndMahlerMeasure; Pisot and Salem numbers belong to
  ClassicalArithmeticCompletion Layer 6.
- Complex analytic Mahler systems `F(z) = A(z) F(z^q)` over `ℂ⟦z⟧` and `ℚ̄(z)` belong to
  DiophantineApproximationAndTranscendence §5.5.
- Integer-base `b`-adic digit sets and Besicovitch–Eggleston Hausdorff dimensions belong to
  DimensionOfMeasuresAndDigitSets.
- Self-similar Bernoulli convolution measures `ν_λ` (including `ν_{2/3}`) and their absolute
  continuity / singularity theory are outside this roadmap.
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
- `Mathlib/NumberTheory/Padics/PadicNumbers.lean`,
  `Mathlib/Algebra/Polynomial/Basic.lean`, `Mathlib/RingTheory/PowerSeries/Basic.lean`: `ℚ_[ℓ]`
  (`Padic ℓ`), `Padic.norm_int_le_one`, `Polynomial`, `PowerSeries`.

### From TauCetiRoadmap.SubspaceTheorem

- §7.3 (`complexity` of infinite words and Morse–Hedlund counting, used in Dubickas's closed-window
  exclusion in §1.1).

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheory

- §§2.1, 2.4, 2.5 (equidistribution as weak convergence, Weyl criteria, and
  `uniformDistribution_mod_one_tfae`, used in §2.1).

## References

- K. Mahler, "An unsolved problem on the powers of 3/2", *J. Austral. Math. Soc.* **8** (1968),
  313–321.
- J. F. Koksma, "Ein mengentheoretischer Satz über die Gleichverteilung modulo Eins", *Compositio
  Math.* **2** (1935), 250–258.
- T. Vijayaraghavan, "On the fractional parts of the powers of a number (I)", *J. London Math. Soc.*
  **15** (1940), 159–160.
- A. D. Pollington, "Progressions arithmétiques généralisées et le problème des `(3/2)ⁿ`",
  *C. R. Acad. Sci. Paris Sér. I Math.* **292** (1981), 383–384.
- L. Flatto, J. C. Lagarias, and A. D. Pollington, "On the range of fractional parts `{ξ(p/q)ⁿ}`",
  *Acta Arith.* **70** (1995), 125–147.
- K. Nishioka, *Mahler Functions and Transcendence*, Lecture Notes in Mathematics **1631**,
  Springer (1996), Chapter 1 (§1.3 / Theorem 1.3.1 and Mahler's method).
- S. Akiyama, C. Frougny, and J. Sakarovitch, "Powers of rationals modulo 1 and rational base number
  systems", *Israel J. Math.* **168** (2008), 53–91.
- A. Dubickas, "Powers of a rational number modulo 1 cannot lie in a small interval", *Acta Arith.*
  **137** (2009), 233–239; "On the fractional parts of rational powers", *Int. J. Number Theory*
  **5** (2009), 1037–1048.
- Y. Bugeaud, *Distribution Modulo One and Diophantine Approximation*, Cambridge Tracts in
  Mathematics **193**, Cambridge University Press (2012), Chapters 2–3.
- O. Strauch, "Mahler's conjecture on `ξ(3/2)ⁿ mod 1`", *Uniform Distribution Theory* **16** (2021),
  no. 2, 49–70 (Theorem 9, whose claim is refuted by the `9/19` 3-cycle of §3.2).
