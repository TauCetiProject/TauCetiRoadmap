# Roadmap: the ergodic theorem and the central limit theorem for countable markov chains

**Summary.** This roadmap proves the limit theorems for additive functionals
`S_n = f(X_0) + ⋯ + f(X_{n−1})` of a Markov chain on a countable state space, from every initial
law, by cutting the path at its returns to a reference state `x`. Throughout, the chain is
irreducible (every state reaches every state); for the strong law, the Poisson equation and the
central limit theorem it also has an invariant probability `π`, that is, it is positive recurrent.
Aperiodicity is never assumed. Write `E_π f` for the mean of `f` under `π`, `f̄ = f − E_π f`, and
`T_x⁺` for the first return time to `x`.

Headline theorems:

- **Ratio limit theorem.** If the chain is recurrent and `μ` is an invariant measure (finite or
  not), then for `μ`-integrable `f`, `g` with `∫ g dμ ≠ 0`, almost surely
  `(Σ_{k<n} f(X_k)) / (Σ_{k<n} g(X_k)) → ∫ f dμ / ∫ g dμ`. With `μ = π` and `g = 1` this is the
  strong law `S_n/n → E_π f` for every `π`-integrable `f`; for nonnegative `f` the averages tend to
  `∫ f dπ` also when it is infinite.
- **Poisson equation.** For `π`-integrable `f`, the first-entrance sums
  `ĝ_x(y) = E_y Σ_{k<H_x} f̄(X_k)`, `H_x` the first entrance time to `x`, solve
  `ĝ_x − P ĝ_x = f̄`, and every `π`-integrable function `u` with `P u = u` is constant.
- **Central limit theorem.** If `E_x (Σ_{k<T_x⁺} |f̄(X_k)|)² < ∞`, then from every initial law
  `n^{-1/2} (S_n − n E_π f)` converges in law to `N(0, σ²)` with
  `σ² = π{x} E_x (Σ_{k<T_x⁺} f̄(X_k))²`, and `σ² = E_π[ĝ_x² − (P ĝ_x)²]`. The variance vanishes
  exactly when `f̄(y) = u(y) − u(z)` along every transition `y → z`, and it is the sum
  `γ_0 + 2 Σ_{k≥1} γ_k` of the stationary autocovariances when `ĝ_x` is square integrable for `π`
  and that series converges.

The roadmap builds on Tau Ceti's theory of Markov chains: the path law of a chain, its Markov
and strong Markov properties, recurrence and positive recurrence, the independence of the
excursions of a recurrent chain, the cycle occupation measure with the uniqueness of invariant
measures, and the occupation frequencies; and on Mathlib's strong law, central limit theorem,
martingale convergence and mean ergodic theorem. On a finite state space an irreducible chain is
positive recurrent and every function satisfies the moment hypothesis. There Tau Ceti proves the
strong law, the Poisson equation through the fundamental matrix and the central limit theorem
with the asymptotic variance defined through that matrix, which equals the regenerative variance;
the theorems here extend these to countable state spaces.

Layer 1 proves the ratio limit theorem and the strong law. Layer 2 solves the Poisson equation by
first-entrance sums, proves that integrable harmonic functions are constant, and expresses the
regenerative variance through the Poisson solution, including the case `σ² = 0`. Layer 3 proves
the central limit theorem from every initial law and the autocovariance formula for the variance.

## Conventions

- **State space and chain.** `S` is a countable nonempty type with a σ-algebra in which singletons
  are measurable (so every subset is measurable), `κ : Kernel S S` is a Markov kernel, and
  irreducibility is Mathlib's `Kernel.IsIrreducible Measure.count κ` (every state reaches every
  state). These are the conventions of Tau Ceti's Markov chain files.
- **Path laws.** `P_ν = markovChainLaw ν κ` is Tau Ceti's law of the chain on `ℕ → S` started from
  a probability `ν`, with coordinates `X_k(w) = w k`, and `P_y = P_{δ_y}`, with expectation `E_y`.
  `(P h)(y) = ∫ h ∂(κ y)`. For a nonnegative quantity `Z`, `E⁺_y Z = ∫⁻ Z dP_y` is the lower
  (Lebesgue) integral, with values in `[0, ∞]`; the routes use it wherever finiteness is still to
  be shown, and it equals `E_y Z` once it is finite. The same holds for `∫⁻ h ∂(κ y)`.
- **Times.** `H_x = hittingAfter (fun n w => w n) {x} 0` is the first entrance time (it is `0` on
  paths started at `x`) and `T_x⁺ = hittingAfter (fun n w => w n) {x} 1` is the first return
  time, both with values in `WithTop ℕ`. The chain is recurrent at `x`
  (`ProbabilityTheory.Kernel.IsRecurrent`) when `T_x⁺ < ∞` `P_x`-almost surely.
- **Sums along the path.** `entranceSum x h w = Σ_{k < H_x(w)} h(w k)` and
  `cycleSum x h w = Σ_{k < T_x⁺(w)} h(w k)`, the empty sum being taken where the time is `⊤` (a
  null set in every use below).
- **Means.** `E_π f = ∫ f ∂π` and `f̄ = f − E_π f`. The first-entrance solution is
  `ĝ_x = poissonSolution κ π f x`, `ĝ_x(y) = E_y entranceSum x f̄`, and the regenerative variance is
  `σ²_x(f) = regenerativeVariance κ π f x = π{x} · E_x (cycleSum x f̄)²`, a real number.
- **The moment hypothesis.** `(M_x)` is `MemLp (cycleSum x |f̄|) 2 P_x`, that is
  `E_x (Σ_{k<T_x⁺} |f̄(X_k)|)² < ∞`. It forces `f` to be `π`-integrable: otherwise `E_π f` is the
  junk value `0`, and `(M_x)` bounds `E⁺_x Σ_{k<T_x⁺} |f(X_k)|`, which is `∫⁻ |f| dπ / π{x}` by
  the cycle formula of 1.1, so `∫⁻ |f| dπ` would be finite. For the same reason `f` is square
  integrable for `π`.
- **Junk values.** Real division by `0` is `0`, Bochner integrals of non-integrable functions are
  `0`, and in `ℝ≥0∞` the product `⊤ · 0` is `0`. Each statement carries the hypotheses that keep
  these values out of its conclusion.

## Layer 1: the ratio limit theorem and the strong law

### 1.1 The ratio limit theorem

Prove `ae_tendsto_sum_div_sum`: let `κ` be irreducible and recurrent at a state `x`, let `μ` be a
`κ`-invariant measure, and let `f`, `g` be `μ`-integrable with `∫ g dμ ≠ 0`. For every initial
probability `ν`, `P_ν`-almost surely

    (Σ_{k<n} f(X_k)) / (Σ_{k<n} g(X_k))  →  (∫ f dμ) / (∫ g dμ).

The measure `μ` may be infinite, so the theorem covers null recurrent chains. For `μ = π` an
invariant probability and `g = 1` the denominator is `n`, and the statement is the strong law
`S_n/n → E_π f` for every `π`-integrable `f` from every initial law. (Durrett, Exercises 5.6.5 and
5.6.7, for the strong law and for occupation counts; the form here is proved here.)

Route.

- *Visits.* From every initial law, almost surely every state is visited infinitely often (Tau
  Ceti, for an irreducible chain with a recurrent state); in particular `H_x < ∞` and
  `N_n = #{k < n : X_k = x} → ∞` `P_ν`-almost surely. By the strong Markov property at `H_x`, the
  path after `H_x` has law `P_x`.
- *The cycle measure.* Tau Ceti's cycle occupation measure `λ_x`,
  `λ_x{y} = E_x Σ_{k<T_x⁺} 1{X_k = y}`, has `λ_x{x} = 1`, is invariant because `x` is recurrent,
  and has `0 < λ_x{y} < ∞` for every `y`; and every invariant measure `μ` with `μ{x} < ∞` is
  `μ{x} · λ_x` (Tau Ceti; Durrett, Theorems 5.5.7 and 5.5.9). Since `λ_x{y} > 0` is the expected
  number of visits to `y` before `T_x⁺`, `P_x(H_y < T_x⁺) > 0` for every `y`. Here
  `0 < μ{x} < ∞`: if `μ{x} = ∞`, then `μ{y} ≥ μ{x} P^m(x, {y}) = ∞` for every `y`, where
  `P^m(x, {y}) > 0` by irreducibility, so the only `μ`-integrable function is `0`, against
  `∫ g dμ ≠ 0`; if `μ{x} = 0`, then `μ = 0 · λ_x = 0`, against the same hypothesis.
- *The cycle formula.* By Tau Ceti's integral formula for `λ_x`, for `h ≥ 0`, in `[0, ∞]`,
  `E⁺_x Σ_{k<T_x⁺} h(X_k) = ∫⁻ h dλ_x = ∫⁻ h dμ / μ{x}`; for `μ`-integrable real `h` both sides
  are finite for `|h|`, and splitting `h = h⁺ − h⁻` gives
  `E_x Σ_{k<T_x⁺} h(X_k) = ∫ h dμ / μ{x}` with an integrable cycle sum.
- *Excursions.* Under `P_x` the excursions between successive visits to `x` are independent and
  identically distributed (Tau Ceti), so the excursion sums `F_j` of `h` and `G_j` of `|h|` are
  i.i.d. with `E F_0 = ∫ h dμ / μ{x}` and `E G_0 < ∞`. By the strong law,
  `(1/N) Σ_{j<N} F_j → ∫ h dμ / μ{x}` and `(1/N) Σ_{j<N} G_j` converges, so `G_N/N → 0`.
- *Assembling.* Under `P_ν`, let `τ_0 = H_x < τ_1 < ⋯` be the visits to `x`, so that `N_n` is
  the number of `τ_j < n`, and let the `j`-th excursion run over the times `τ_j ≤ k < τ_{j+1}`.
  Then `Σ_{k<n} h(X_k)` is the sum over `k < min(H_x, n)`; plus, when `N_n ≥ 1`, the sum of the
  `F_j` over the `N_n − 1` excursions with `τ_{j+1} < n`, that is, ending strictly before `n`;
  plus the sum over `τ_{N_n−1} ≤ k < n`, a part of excursion `N_n − 1` (all of it when
  `τ_{N_n} = n`) of absolute value at most `G_{N_n−1}`. For the path `x, y, x` and `n = 2`,
  `N_2 = 1`, no excursion ends before time `2`, and the last part is the whole excursion
  `x, y`. The first sum is eventually constant, and dividing by `N_n → ∞` gives
  `(1/N_n) Σ_{k<n} h(X_k) → ∫ h dμ / μ{x}` almost surely. Apply this to `f` and to `g`: since
  `∫ g dμ ≠ 0`, the denominators are nonzero for large `n`, and the ratio tends to
  `∫ f dμ / ∫ g dμ`.

*Needs:* Tau Ceti `markovChainLaw`, `ProbabilityTheory.Kernel.IsRecurrent`,
`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate_of_ae_ne_top`,
`ProbabilityTheory.Kernel.IsRecurrent.ae_forall_infinite_setOf_eq`,
`ProbabilityTheory.Kernel.cycleOccupation`,
`ProbabilityTheory.Kernel.cycleOccupation_singleton_self`,
`ProbabilityTheory.Kernel.IsRecurrent.invariant_cycleOccupation`,
`ProbabilityTheory.Kernel.IsRecurrent.cycleOccupation_singleton_pos_of_reaches`,
`ProbabilityTheory.Kernel.IsRecurrent.cycleOccupation_singleton_lt_top_of_reaches`,
`ProbabilityTheory.Kernel.Invariant.eq_smul_cycleOccupation`,
`ProbabilityTheory.Kernel.lintegral_cycleOccupation`,
`TauCeti.Probability.iIndepFun_excursionProcess`,
`TauCeti.Probability.map_excursionProcess_eq_excursionLaw`,
`ProbabilityTheory.Kernel.isIrreducible_count_iff_forall_reaches`; Mathlib
`ProbabilityTheory.strong_law_ae`, `ProbabilityTheory.Kernel.Invariant`.

**Checks.**

- The simple symmetric random walk on `ℤ` is irreducible and recurrent, counting measure is
  invariant, and for `f` the indicator of `0` and `g` that of `1` the ratio of the numbers of
  visits tends to `1`, while there is no invariant probability and `N_n/n → 0`.
- Recurrence is needed. For the walk on `ℤ` that steps right with probability `2/3`, counting
  measure is invariant and the chain is irreducible, but each state is visited finitely often; the
  ratio of the numbers of visits to `0` and to `1` tends to the ratio of the total numbers of
  visits, which is `1/2` on the event of positive probability that the path started at `0` runs
  `0, 1, 2, 1, 2, 3` and then never returns below `2`.
- `∫ g dμ ≠ 0` is needed: for the symmetric walk on `ℤ` started at `0`, `f` the indicator of `0`
  and `g` the indicator of `0` minus that of `1`, `∫ g dμ = 0` and the right side is the junk value
  `0`; the denominators `N_n(0) − N_n(1)` take the value `1` infinitely often, at times when the
  ratio is `N_n(0) → ∞`.

### 1.2 The strong law of large numbers

Prove `ae_tendsto_inv_mul_sum_lintegral`: let `κ` be irreducible with an invariant probability
`π`. For every `f : S → ℝ≥0∞` and every initial probability `ν`, `P_ν`-almost surely

    n⁻¹ Σ_{k<n} f(X_k)  →  ∫ f dπ   in ℝ≥0∞,

the limit being `∞` when `∫ f dπ = ∞`. (Durrett, Exercise 5.6.5, for `π`-integrable `f`; the
infinite case is proved here.)

Route. Every state is positive recurrent, hence recurrent, and `π{y} > 0` for every `y` (Tau
Ceti). For `M ∈ ℕ`, 1.1 with
`μ = π`, `g = 1` and the bounded function `min(f, M)` gives
`n⁻¹ Σ_{k<n} min(f, M)(X_k) → ∫ min(f, M) dπ`; on the intersection of these countably many events,
`liminf n⁻¹ Σ_{k<n} f(X_k) ≥ ∫ min(f, M) dπ` for every `M`, which tends to `∫ f dπ` by monotone
convergence. This settles the case `∫ f dπ = ∞`. Otherwise `f` is finite at every state, since
every state has positive mass, and 1.1 applied to the real function `f` gives the limit, carried to
`ℝ≥0∞` by continuity of `ENNReal.ofReal`.

*Needs:* 1.1; Tau Ceti `ProbabilityTheory.Kernel.Invariant.isPositiveRecurrent`,
`ProbabilityTheory.Kernel.IsPositiveRecurrent.isRecurrent`,
`ProbabilityTheory.Kernel.Invariant.apply_singleton_pos`; Mathlib `MeasureTheory.lintegral_iSup`.

**Checks.**

- The chain on `ℕ` with `κ(j, j + 1) = p`, `κ(j, 0) = 1 − p`, `0 < p < 1`, has invariant
  probability `π{j} = (1 − p) pʲ`. For `f(j) = j`, `∫ f dπ = p/(1 − p)`; for `p = 1/2` and
  `f(j) = 2ʲ`, `∫ f dπ = Σ_j 2^{−j−1} 2ʲ = ∞`, and the averages tend to `∞`.
- Irreducibility is needed: for the identity kernel on two states, the uniform law is invariant,
  and the averages of the indicator of the first state are `1` or `0` according to the starting
  state, not `1/2`.
- A periodic chain: the exchange of two states started at the first state, with `f` the indicator
  of the first, has averages tending to `1/2`, although the law at time `n`, the point mass at the
  first state for even `n` and at the second for odd `n`, does not converge.

### Examples

The success-run chain of 1.2, a positive recurrent chain on an infinite state space whose return
time to `0` is geometric; the symmetric walk on `ℤ`, null recurrent, to which 1.1 applies with
counting measure.

### Dependencies

§1.2 uses §1.1. Layer 1 uses Tau Ceti's path law, strong Markov property, recurrence, visits,
excursions, cycle occupation measure and positive recurrence, and Mathlib's strong law and
monotone convergence.

## Layer 2: the Poisson equation and the regenerative variance

Standing hypotheses: `κ` is irreducible with an invariant probability `π`, and `x` is a reference
state.

### 2.1 The first-entrance solution of the Poisson equation

Define `poissonSolution κ π f x = ĝ_x`, `ĝ_x(y) = E_y Σ_{k<H_x} f̄(X_k)`. Prove
`poissonSolution_sub_integral`: for `π`-integrable `f` and every state `y`,

- the entrance sum `Σ_{k<H_x} f̄(X_k)` is `P_y`-integrable;
- `ĝ_x` is integrable for `κ y`;
- `ĝ_x(y) − ∫ ĝ_x ∂(κ y) = f̄(y)`.

Note `ĝ_x(x) = 0`. Route. By the cycle formula of 1.1 with `μ = π`,
`E⁺_x Σ_{k<T_x⁺} |f̄(X_k)| = ∫⁻ |f̄| dπ / π{x} < ∞` and `E_x Σ_{k<T_x⁺} f̄(X_k) = 0`. Let
`G(y) = E⁺_y Σ_{k<H_x} |f̄(X_k)|`, a lower integral with values in `[0, ∞]`. For `y ≠ x`,
`P_x(H_y < T_x⁺) > 0` (route of 1.1), and the strong Markov property at `H_y` on that event gives
`E⁺_x Σ_{k<T_x⁺} |f̄(X_k)| ≥ P_x(H_y < T_x⁺) · G(y)` in `[0, ∞]`, so `G(y) < ∞`; `G(x) = 0`. A
finite lower integral of the absolute value makes the measurable entrance sum `P_y`-integrable:
this is the first item. For the other two, condition on the first step (Markov property at time
`1`). If `y ≠ x`, then `H_x = 1 + H_x ∘ shift` on `{X_0 = y}`, so `G(y) = |f̄(y)| + ∫⁻ G ∂(κ y)`
in `[0, ∞]`, hence `∫⁻ G ∂(κ y) < ∞`; as `|ĝ_x| ≤ G`, `ĝ_x` is integrable for `κ y` and
`ĝ_x(y) = f̄(y) + ∫ ĝ_x ∂(κ y)`. If `y = x`, then `T_x⁺ = 1 + H_x ∘ shift`, so
`∫⁻ G ∂(κ x) ≤ E⁺_x Σ_{k<T_x⁺} |f̄(X_k)| < ∞` and
`∫ ĝ_x ∂(κ x) = E_x Σ_{k<T_x⁺} f̄(X_k) − f̄(x) = −f̄(x)`, while `ĝ_x(x) = 0`. (Proved here.)

*Needs:* 1.1 (the cycle formula and `P_x(H_y < T_x⁺) > 0`, in its route); Tau Ceti
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`,
`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate_of_ae_ne_top`.

**Checks.**

- The two-state chain with `κ(a, b) = 1/3`, `κ(b, a) = 1/2` has `π = (3/5, 2/5)`; for `f` the
  indicator of `a`, `f̄ = (2/5, −3/5)`, `ĝ_a = (0, −6/5)` and `ĝ_b = (6/5, 0)`. At `a`:
  `0 − (1/3)(−6/5) = 2/5`; at `b`: `−6/5 − (1/2)(−6/5) = −3/5`.
- The success-run chain of 1.2 with `f` the indicator of `0`: `f̄(0) = p`, `f̄(j) = −(1 − p)` for
  `j ≥ 1`, and `H_0` from `j ≥ 1` is geometric with mean `1/(1 − p)`, so `ĝ_0 = (0, −1, −1, …)`
  and `P ĝ_0 ≡ −p`; then `ĝ_0 − P ĝ_0 = (p, −(1 − p), …) = f̄`.
- The centring is needed: `g − P g = f` has no `π`-integrable solution when `E_π f ≠ 0`, since
  `π`-averaging the equation gives `0 = E_π f`.

### 2.2 Integrable harmonic functions are constant

Prove `exists_eq_const_of_integral_eq`: a `π`-integrable `u : S → ℝ` with `∫ u ∂(κ y) = u(y)` for
every `y` is constant. In particular two `π`-integrable solutions of `g − P g = f̄` differ by a
constant.

Route. Every state has positive mass (Tau Ceti), and invariance
gives `π{y} κ(y, {z}) ≤ π{z}`, so `∫ |u| ∂(κ y) ≤ ∫ |u| dπ / π{y}`: the integrals in the
hypothesis are genuine. Under `P_π` the law of `X_n` is `π`, so `M_n = u(X_n)` has
`E|M_n| = ∫ |u| dπ`, and by the Markov property `E[M_{n+1} | X_0, …, X_n] = (P u)(X_n) = M_n`:
`(M_n)` is a martingale bounded in `L¹` for the natural filtration, and converges almost surely
(Mathlib). Every state is recurrent (Tau Ceti, as in 1.2), so the chain started from `π` visits
every state infinitely often almost surely (Tau Ceti, as in 1.1), and for any two states `y`,
`z` the convergent sequence `M_n` takes the values `u(y)` and `u(z)` infinitely often, and
`u(y) = u(z)`. (Proved here.)

*Needs:* Tau Ceti `ProbabilityTheory.Kernel.Invariant.apply_singleton_pos`,
`ProbabilityTheory.Kernel.Invariant.isPositiveRecurrent`,
`ProbabilityTheory.Kernel.IsPositiveRecurrent.isRecurrent`,
`ProbabilityTheory.Kernel.IsRecurrent.ae_forall_infinite_setOf_eq`,
`MeasureTheory.Measure.markovChainLaw_map_eval`,
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`; Mathlib
`MeasureTheory.Submartingale.ae_tendsto_limitProcess`, `MeasureTheory.Filtration.piLE`.

**Checks.**

- Irreducibility is needed: two disjoint copies of the exchange chain, with `π` uniform on the four
  states, have the indicator of the first copy as a bounded harmonic function that is not
  constant.
- For the symmetric walk on `ℤ`, `u(y) = y` is harmonic and not constant; there the chain has no
  invariant probability.

### 2.3 The regenerative variance

Define `regenerativeVariance κ π f x = σ²_x(f) = π{x} · E_x (Σ_{k<T_x⁺} f̄(X_k))²`. Prove
`regenerativeVariance_eq`: under `(M_x)`,

    σ²_x(f) = 2 ∫ f̄ ĝ_x dπ − ∫ f̄² dπ = ∫ (ĝ_x² − (P ĝ_x)²) dπ.

Route. `f` is `π`-integrable (Conventions), so 2.1 applies; write `a_k = f̄(X_k)`, `T = T_x⁺`,
`W = Σ_{k<T} |a_k|`. Expand `(Σ_{k<T} a_k)² = Σ_{k<T} a_k² + 2 Σ_{k<T} a_k Σ_{k<j<T} a_j`; every
term is dominated by `W²`, which is integrable by `(M_x)`. On `{1 ≤ k < T}`, an event determined
by `X_0, …, X_k`, the state `X_k` is not `x` and `Σ_{k≤j<T} a_j` is the entrance sum of the path
after time `k`; by the Markov property its conditional expectation is `ĝ_x(X_k)`. For `k = 0`,
`Σ_{0<j<T} a_j` has conditional expectation `(P ĝ_x)(x) = ĝ_x(x) − f̄(x)` by 2.1. Hence
`E_x (Σ_{k<T} a_k)² = E_x Σ_{k<T} (2 f̄ ĝ_x − f̄²)(X_k)`, the same conditioning applied to `|a_k|`
showing `E⁺_x Σ_{k<T} |f̄ ĝ_x|(X_k) ≤ E_x W² < ∞`. The cycle formula of 1.1 turns the right side
of that equality into `(2 ∫ f̄ ĝ_x dπ − ∫ f̄² dπ)/π{x}`, which is the first equality. The second
holds pointwise: by 2.1, `P ĝ_x = ĝ_x − f̄`, so `ĝ_x² − (P ĝ_x)² = f̄ (2 ĝ_x − f̄)`. (Proved here.)

*Needs:* 1.1 (the cycle formula, in its route), 2.1; Tau Ceti
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`.

**Checks.**

- The two-state chain of 2.1: `σ²_a(f) = σ²_b(f) = 42/125`, and with `ĝ_a = (0, −6/5)`,
  `2 ∫ f̄ ĝ_a dπ − ∫ f̄² dπ = 2 · (2/5) · (−3/5)(−6/5) − 6/25 = 42/125`. This is also the
  asymptotic variance of this chain defined through the fundamental matrix, since both equal
  `Σ_y π{y} (g(y)² − (P g)(y)²)` for the Poisson solution `g = ĝ_a`.
- The path `a – b – c` with `κ(a, b) = κ(c, b) = 1`, `κ(b, a) = κ(b, c) = 1/2`, of period `2`,
  `π = (1/4, 1/2, 1/4)` and `f` the indicator of `a`: `f̄ = (3/4, −1/4, −1/4)`; from `b` the
  excursions are `b a` and `b c`, each with probability `1/2`, with sums `−1/4 + 3/4 = 1/2` and
  `−1/4 − 1/4 = −1/2`, so `σ²_b(f) = (1/2)(1/4) = 1/8`; from `a` and from `c` the formula also
  gives `1/8`.
- The success-run chain of 2.1: `∫ (ĝ_0² − (P ĝ_0)²) dπ = p − p² = p(1 − p)`, and
  `T_0⁺ − 1` is geometric, so `σ²_0(f) = (1 − p) · (1 − p)² · p/(1 − p)² = p(1 − p)`.
- The variance does not depend on `x`: on the four states `a, b, c, d` with
  `κ(a, ·) = (0, 0, 3/10, 7/10)`, `κ(b, ·) = (0, 0, 3/5, 2/5)`, `κ(c, ·) = (1/2, 1/2, 0, 0)`,
  `κ(d, ·) = (1/5, 4/5, 0, 0)` (period two) and `f = (1, −2, 1/2, 3)`, all four reference states
  give `σ² = 7552899/5180116`.

### 2.4 When the regenerative variance vanishes

Prove `regenerativeVariance_eq_zero_iff`: for `π`-integrable `f` such that `Σ_{k<T_x⁺} f̄(X_k)` is
square integrable under `P_x`, `σ²_x(f) = 0` exactly when there is `u : S → ℝ` with
`f̄(y) = u(y) − u(z)` whenever `κ(y, {z}) > 0`. Then `S_n − n E_π f = u(X_0) − u(X_n)` almost
surely, so the centred sums are the increments of a function of the state.

Route. If `u` exists, almost surely every step of the path is a transition of positive probability,
so `Σ_{k<T_x⁺} f̄(X_k) = u(x) − u(X_{T_x⁺}) = 0`, and `σ²_x(f) = 0`. Conversely, `π{x} > 0`, so
`σ²_x(f) = 0` forces `Σ_{k<T} a_k = 0` `P_x`-almost surely (`a_k`, `T` as in 2.3). Then on
`{1 ≤ m < T}` the entrance sum of the path after time `m` equals `−Σ_{k<m} a_k`, a function of
`X_0, …, X_m`; it is integrable by 2.1, so it equals its conditional expectation `ĝ_x(X_m)`
almost surely. Taking differences, and using `ĝ_x(x) = 0` at `m = 0` and at the return,
`f̄(X_m) = ĝ_x(X_m) − ĝ_x(X_{m+1})` for every `m < T`, almost surely. Every transition `y → z` of
positive probability is made before `T` with positive probability (at time `0` if `y = x`; after
`H_y < T`, an event of positive probability by the route of 1.1, if `y ≠ x`), so
`f̄(y) = ĝ_x(y) − ĝ_x(z)`: take `u = ĝ_x`. (Proved here.)

*Needs:* 1.1 (route), 2.1, 2.3; Tau Ceti
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`,
`TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton`,
`ProbabilityTheory.Kernel.Invariant.apply_singleton_pos`.

**Checks.**

- On `{a, b, c}` with `κ(a, b) = κ(b, c) = 1` and `κ(c, a) = κ(c, b) = 1/2`, aperiodic with
  `π = (1/5, 2/5, 2/5)`: `f = (0, 1, −1)` has `E_π f = 0`, `σ²_x(f) = 0` for every `x`, and
  `ĝ_a = (0, 0, −1)` is a `u`; the indicator of `a` has `σ² = 8/125`.
- For the cycle `a → b → c → a` every `f` has `σ² = 0`: the only excursion is the whole cycle,
  whose sum of `f̄` is `0`.
- The square integrability is needed, because otherwise the definition takes the junk value `0`.
  From `0` let the chain jump to `j ≥ 1` with probability `j⁻³/ζ(3)` and then descend
  `j → j − 1 → ⋯ → 0`; it is irreducible and positive recurrent, `T_0⁺ = J + 1` with `E J < ∞`,
  `E J² = ∞`. For `f` the indicator of `0`, `Σ_{k<T_0⁺} f̄(X_k) = 1 − π{0} T_0⁺` is not square
  integrable, and no `u` exists: the descents force `u(j) = u(0) − π{0} j`, and then the jumps
  `0 → j` require `1 − π{0} = π{0} j` for every `j ≥ 1`.

### Examples

The two-state chain, with `ĝ` and `σ² = 42/125`; the success-run chain on `ℕ`, with `ĝ_0` and
`σ² = p(1 − p)`; the coboundary chain of 2.4.

### Dependencies

§§2.1, 2.3 and 2.4 use §1.1 (its route: the cycle formula, reachability before the return); §2.3
uses §2.1, and §2.4 uses §§2.1 and 2.3. Layer 2 uses Tau Ceti's Markov and strong Markov
properties, positive recurrence and visits, and Mathlib's martingale convergence theorem.

## Layer 3: the central limit theorem

Standing hypotheses: those of Layer 2, and `f` satisfies `(M_x)`.

### 3.1 The central limit theorem from every initial law

Prove `tendstoInDistribution_markovChainLaw`: for every initial probability `ν`, under `P_ν`,

    n^{-1/2} Σ_{k<n} (f(X_k) − E_π f)  →  N(0, σ²_x(f))   in law,

stated with Mathlib's `TendstoInDistribution` towards a random variable with law
`gaussianReal 0 σ²_x(f)`. Aperiodicity is not assumed, and `σ²_x(f)` may be `0`. Since the limit
law determines its variance, `σ²_x(f)` is the same for every `x` at which `(M_x)` holds.
(Durrett, Exercise 5.6.6, for `f̄` with this moment; proved here.)

Route. Let `V_j` and `W_j` be the sums of `f̄` and of `|f̄|` over the excursions from `x` that
follow the first entrance `H_x`. By the strong Markov property at `H_x` (route of 1.1) and the
independence of excursions, they are i.i.d. with the laws of `Σ_{k<T_x⁺} f̄(X_k)` and `W` under
`P_x`, so `E V_0 = 0` (cycle formula), `E V_0² = σ²_x(f)/π{x}` and `E W_0² < ∞`. Let
`N_n = #{k < n : X_k = x}`; `N_n/n → π{x}` almost surely by Tau Ceti's occupation frequencies
of an irreducible chain with an invariant probability. As in the route of 1.1,
`S_n − n E_π f = A_n + Σ_{j < N_n − 1} V_j + R_n` when `N_n ≥ 1`, where `A_n`, the sum of `f̄`
over `k < min(H_x, n)`, is eventually constant, the `V_j` with `j < N_n − 1` are the excursions
ending strictly before `n`, and `R_n`, the sum of `f̄` over the last visit to `x` before `n` and
the times after it, is a part of excursion `N_n − 1`, possibly all of it, so that
`|R_n| ≤ W_{N_n−1} ≤ max_{j<n} W_j`.

- With `m_n = ⌊n π{x}⌋`, Mathlib's central limit theorem for the `V_j`, along `m_n → ∞`, and
  `m_n/n → π{x}` give `n^{-1/2} Σ_{j<m_n} V_j → N(0, σ²_x(f))` in law (if `σ²_x(f) = 0` the
  `V_j` vanish almost surely).
- `n^{-1/2} |Σ_{j<N_n−1} V_j − Σ_{j<m_n} V_j| → 0` in probability: outside the event
  `{|N_n − 1 − m_n| > εn}`, whose probability tends to `0`, the difference is, up to sign, the
  sum of at most `εn` consecutive `V_j` on one side of index `m_n`: those with
  `m_n ≤ j < N_n − 1` when `N_n − 1 ≥ m_n`, those with `0 ≤ j < m_n` and `j ≥ N_n − 1` otherwise.
  So its absolute value is at most the larger of two maxima: of the absolute partial sums of
  at most `εn` terms of `V_{m_n}, V_{m_n+1}, …`, and of `V_{m_n−1}, V_{m_n−2}, …` read downwards.
  Each sequence is i.i.d. and centred, and Kolmogorov's maximal inequality, applied to each,
  bounds the probability that the difference exceeds `δ√n` by `2εn E V_0²/(δ²n) = 2ε E V_0²/δ²`,
  and `ε > 0` is arbitrary.
- `n^{-1/2} max_{j<n} W_j → 0` in probability, since
  `P(max_{j<n} W_j > δ√n) ≤ n P(W_0 > δ√n) ≤ δ⁻² E[W_0²; W_0 > δ√n] → 0`; and `A_n/√n → 0`.

Slutsky's lemma (Mathlib) assembles the three. (Proved here.)

*Needs:* 1.1 (route), 2.3; Tau Ceti
`ProbabilityTheory.Kernel.Invariant.ae_tendsto_visitCount_div_markovChainLaw`,
`TauCeti.Probability.iIndepFun_excursionProcess`,
`TauCeti.Probability.map_excursionProcess_eq_excursionLaw`,
`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate_of_ae_ne_top`;
Mathlib `ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub`,
`MeasureTheory.tendstoInDistribution_of_tendstoInMeasure_sub`, `MeasureTheory.maximal_ineq`,
`ProbabilityTheory.gaussianReal`.

**Checks.**

- The success-run chain with `f` the indicator of `0`: from any state the next state is `0` with
  probability `1 − p`, independently of the past, so the indicators of `X_k = 0`, `k ≥ 1`, are
  i.i.d. Bernoulli(`1 − p`) and the limit variance is `p(1 − p)`, which is `σ²_0(f)` of 2.3.
- The periodic path `a – b – c` of 2.3 with `f` the indicator of `a`: started at `a`, `S_n` is `1`
  plus a binomial count of `⌊(n − 1)/2⌋` fair trials, of variance `⌊(n − 1)/2⌋/4`, and
  `⌊(n − 1)/2⌋/(4n) → 1/8 = σ²_b(f)`.
- Irreducibility is needed: for the identity kernel on two states, `π` uniform and `ν = π`, with `f`
  the indicator of the first state, `n^{-1/2}(S_n − n/2) = ±√n/2` does not converge in law.
- The moment hypothesis fails for the descending chain of 2.4 with `f` the indicator of `0`, since
  `Σ_{k<T_0⁺} |f̄(X_k)| = (1 − π{0}) + π{0} J` has infinite second moment.

### 3.2 The autocovariance series

Prove `regenerativeVariance_eq_add_two_mul`: suppose moreover that `ĝ_x` is square integrable for
`π`, and that the autocovariances of the stationary chain,
`γ_k = E_π[f̄(X_0) f̄(X_k)]`, have a convergent series `Σ_{k≥1} γ_k = s`: the partial sums
`Σ_{1≤k≤n} γ_k` tend to `s`. Then

    σ²_x(f) = γ_0 + 2 s,   γ_0 = ∫ f̄² dπ.

Aperiodicity is not assumed; it is the convergence of the series that is assumed, not its absolute
convergence.

Route. Jensen's inequality and invariance give `∫ (P h)² dπ ≤ ∫ h² dπ`, so `P` is a contraction
of `L²(π)`, and `γ_k = ⟨f̄, P^k f̄⟩_π` by the Markov property. By 2.1, `f̄ = ĝ_x − P ĝ_x`, so
`Σ_{k<n} γ_k = ⟨f̄, ĝ_x⟩_π − ⟨f̄, P^n ĝ_x⟩_π`, and the convergence of the series makes
`⟨f̄, P^n ĝ_x⟩_π` converge, to `L` say. By the mean ergodic theorem (Mathlib) the averages of
`P^n ĝ_x` converge in `L²(π)` to the projection of `ĝ_x` on the fixed space of `P`, which consists
of the constants by 2.2 (every state has positive mass, and `L²(π) ⊆ L¹(π)`); the projection is
the constant `E_π ĝ_x`, and `⟨f̄, 1⟩_π = 0`. So the averages of `⟨f̄, P^n ĝ_x⟩_π` tend to `0`,
hence `L = 0`, `⟨f̄, ĝ_x⟩_π = γ_0 + s`, and the first form of 2.3 gives
`σ²_x(f) = 2(γ_0 + s) − γ_0`. (Proved here.)

*Needs:* 2.1, 2.2, 2.3; Tau Ceti `MeasureTheory.Measure.markovChainLaw_map_eval`,
`MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`,
`ProbabilityTheory.Kernel.Invariant.apply_singleton_pos`; Mathlib
`ContinuousLinearMap.tendsto_birkhoffAverage_orthogonalProjection`.

**Checks.**

- The two-state chain of 2.1: `γ_k = (6/25)(1/6)^k`, and
  `γ_0 + 2 Σ_{k≥1} γ_k = (6/25)(1 + 2/5) = 42/125`.
- A periodic chain where the series converges: the path `a – b – c` of 2.3 with `f` the
  difference of the indicators of `a` and `c` has `f̄ = f`, `P f̄ = 0`, so `γ_k = 0` for `k ≥ 1`,
  and `σ²_b(f) = (1/2) · 1 = 1/2 = γ_0`.
- Where it diverges: the exchange of two states with `f` the indicator of the first has
  `γ_k = (−1)^k/4` and `σ² = 0`.
- The success-run chain with `f` the indicator of `0`: `P^k(y, {0}) = 1 − p` for `k ≥ 1`, so
  `γ_k = 0` for `k ≥ 1`, and `γ_0 = p(1 − p) = σ²_0(f)`.
- `(M_x)` does not give the square integrability of `ĝ_x`: for the descending chain of 2.4 with
  jump probabilities proportional to `j⁻⁴`, `E J² < ∞` gives `(M_0)` for the indicator of `0`,
  while `ĝ_0(j) = −π{0} j` and `π{j} = π{0} P(J ≥ j)`, so `∫ ĝ_0² dπ` is a multiple of
  `Σ_j j² P(J ≥ j)`, which is infinite with `E J³`.

### Examples

The two-state chain and the periodic path `a – b – c`, for which every formula is computed in
closed form; the success-run chain on `ℕ`, with `σ² = p(1 − p)`.

### Dependencies

§3.1 uses §1.1 (its route) and §2.3; §3.2 uses §§2.1–2.3. Layer 3 uses Tau Ceti's occupation
frequencies, strong Markov property and excursions, and Mathlib's central limit theorem, Slutsky
lemma, maximal inequality and mean ergodic theorem.

## Downstream consumers

A Markov chain Monte Carlo estimate on a countable state space is consistent by 1.1, and 3.1 with
2.3 gives the size of its error; on a finite state space the hypotheses hold automatically.

## Scope and ownership

This roadmap owns, for chains on countable state spaces: the ratio limit theorem, the strong law
from every initial law including the infinite-mean case, the first-entrance solution of the
Poisson equation, the constancy of integrable harmonic functions of a positive recurrent chain, the
regenerative variance with its Poisson form and its vanishing criterion, the central limit theorem
from every initial law under the regenerative moment hypothesis, and the autocovariance formula.

Already in the library and cited:

- Tau Ceti proves the path-space Markov theory, recurrence and positive recurrence, the cycle
  occupation measure with its integral formula, the uniqueness up to scaling of the invariant
  measures of an irreducible recurrent chain, the infinitely many visits of an
  irreducible recurrent chain to every state and the occupation frequencies of an irreducible
  chain with an invariant probability (`Probability/MarkovChain/Recurrence.lean`, `Invariant.lean`,
  `Occupation/Ergodic.lean`). The routes of 1.1, 1.2, 2.2 and 3.1 cite these.
- For finite irreducible chains Tau Ceti proves the strong law from every initial law
  (`ProbabilityTheory.Kernel.Invariant.ae_tendsto_inv_smul_sum_range_markovChainLaw`), the case of
  1.1 with `g = 1` on a finite state space; the Poisson equation, whose solutions are the image of
  `f` under the fundamental matrix plus constants (`ProbabilityTheory.Kernel.poisson_iff`), and
  the constancy of harmonic functions
  (`ProbabilityTheory.Kernel.transitionMatrix_mulVec_eq_self_iff`), the counterparts of 2.1 and
  2.2 on a finite state space; and Gordin's central limit theorem with the variance written
  through a Poisson solution
  (`ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw_of_poisson`) or as the
  asymptotic variance `ProbabilityTheory.Kernel.asymptoticVariance` defined through the
  fundamental matrix (`ProbabilityTheory.Kernel.Invariant.tendstoInDistribution_markovChainLaw`).
  On a finite state space 3.1 with the second form of 2.3 gives that theorem: every hypothesis
  holds there (`Σ_{k<T_x⁺} |f̄(X_k)| ≤ max |f̄| · T_x⁺`, and `T_x⁺` has a geometric tail), and any
  other Poisson solution is `ĝ_x + c` by 2.2, which changes `E_π[g² − (P g)²]` by
  `2c E_π f̄ = 0`. By the second form of 2.3 and the Poisson formula for the asymptotic variance
  (`ProbabilityTheory.Kernel.asymptoticVariance_eq_of_sub_transitionMatrix_mulVec_eq`, with the
  solution `ĝ_x`), `σ²_x(f)` is that asymptotic variance for every `x`. The
  statements here are those for countable state spaces, with the variance defined by regeneration.
- MCMCAsymptoticVariance, whose asymptotic variance is defined by the same formula through the
  fundamental matrix, states for finite irreducible chains the limit of `Var(S_n)/n` (2.2),
  the autocovariance series for aperiodic chains (2.3), the vanishing criterion of the asymptotic
  variance (2.4) and the spectral and Peskun bounds. Through the identification above, on a finite
  state space 2.4 here gives its 2.4, and 3.2 here gives the value in its 2.3 whenever the series
  converges.
- Birkhoff's pointwise ergodic theorem for measure-preserving maps, on which ClassicalErgodicTheory
  builds, is not used: 1.1 is proved by regeneration, from every initial law.

Not treated: chains on uncountable state spaces (Harris chains, drift and minorization conditions,
the split chain), rates in the central limit theorem, the law of the iterated logarithm, the
functional central limit theorem, large deviations, and estimators of `σ²`.

**Related formal work.** The Lean repository `or4nge19/MCMC` of Matteo Cipollina, aimed at Mathlib,
works on a general measurable state space with Mathlib's Ionescu-Tulcea measure. On its default
branch, `ToMathlib/Probability/Kernel/Chain/LawOfLargeNumbers.lean` proves, for a Markov kernel with
a geometric drift `∫ V dP(x) ≤ γ V(x) + K` and a minorization of a power on a sublevel set of `V`,
the strong law from every initial law for `g² ≤ M(1 + V)`, the linear growth of the second moment of
the centred sums, and the convergence of `n⁻¹ E (S_n − n E_π g)²` to the autocovariance series, with
its absolute convergence and nonnegativity, and it proves that the covariance at lag `l` of the
stationary chain is `∫ ḡ · Pˡ ḡ dπ` (`covariance_comp_chain_comp_of_invariant`), the identity with
which the route of 3.2 starts; its notes record that the strong law for all of `L¹(π)`, the
Poisson-equation form of the variance and the central limit theorem are not proved there. These are,
under drift and minorization, the strong law of 1.1 and 1.2 for that class of functions and an
asymptotic variance given by the series of 3.2; the hypotheses there and the countable regenerative
hypotheses here are different, neither containing the other. The same repository proves Harris',
Doeblin's and the mixing theorems behind these (`Harris.lean`, `Doeblin.lean`, `Mixing.lean`,
`Contraction.lean`), the convergence of finite primitive chains with a Cesàro law of large numbers
for expectations (`Finite/Convergence.lean`), and Metropolis–Hastings and Gibbs kernels and their
reversibility. Its `Countable/` directory states, with `sorry`, Seneta's theory of countable
stochastic matrices: transience by the return series, the solidarity of recurrence and of positive
recurrence, the diagonal limit theorem for aperiodic recurrent matrices, the existence of a summable
invariant measure exactly in the positive recurrent case
(`exists_summable_invariantMeasure_iff_forall_positiveRecurrent`, whose form for invariant
probabilities Tau Ceti proves for irreducible chains), the invariance of subinvariant measures of a
recurrent matrix (`subinvariant_measure_is_invariant_of_recurrent`, related to the uniqueness of
invariant measures in the route of 1.1), `R`-recurrence, truncations, and the Riesz decomposition
and Martin boundary of transient matrices; none of these is a limit theorem along the path. Its
`birkhoff` branch proves Birkhoff's pointwise and `Lᵖ` ergodic theorems, also along the orbit of a
random element with a stationary law (`ae_tendsto_birkhoffAverage_comp_integral`: for an ergodic
shift the averages converge to the mean), which gives the strong law of 1.1 from `π` once the
stationary chain is known to be ergodic, a fact not proved there; its `reversible-mh` branch proves,
on general spaces, the reversibility of accept–reject and Metropolis–Hastings kernels (random-walk
Metropolis, preconditioned Crank–Nicolson, the independent sampler with its convergence under
Doeblin's condition), of Gibbs updates and of Gaussian autoregressive kernels. None of it treats
countable chains by regeneration, the ratio limit theorem, the Poisson equation, harmonic functions
of a recurrent chain or a central limit theorem. The repository `cslib-community/cslib-frontier`
treats finite chains as kernels into probability mass functions (stationarity, reversibility,
hitting and return times by first-step equations, mixing times, spectral gaps), with no limit
theorem along the path. The benchmark StochBench (arXiv:2609.09264) states, without proof, the
strong law for finite irreducible chains (three variants, one of them from every initial law without
aperiodicity). Nothing here is taken from these developments.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.Kernel.Invariant` (`Probability/Kernel/Invariance.lean`): `κ ∘ₘ μ = μ`.
- `ProbabilityTheory.Kernel.IsIrreducible` (`Probability/Kernel/Irreducible.lean`), used with
  counting measure.
- `MeasureTheory.hittingAfter` (`Probability/Process/HittingTime.lean`): first time in a set at or
  after a given time, `⊤` if none.
- `ProbabilityTheory.strong_law_ae` (`Probability/StrongLaw.lean`): integrable, pairwise
  independent, identically distributed real variables.
- `ProbabilityTheory.tendstoInDistribution_inv_sqrt_mul_sum_sub`
  (`Probability/CentralLimitTheorem.lean`): i.i.d., square integrable, limit
  `gaussianReal 0 Var[X 0]`.
- `MeasureTheory.tendstoInDistribution_of_tendstoInMeasure_sub`
  (`MeasureTheory/Function/ConvergenceInDistribution.lean`): Slutsky's lemma for a difference
  tending to `0` in measure.
- `MeasureTheory.maximal_ineq` (`Probability/Martingale/OptionalStopping.lean`): Doob's maximal
  inequality for a nonnegative submartingale.
- `MeasureTheory.Submartingale.ae_tendsto_limitProcess` (`Probability/Martingale/Convergence.lean`):
  almost sure convergence of an `L¹`-bounded submartingale.
- `ContinuousLinearMap.tendsto_birkhoffAverage_orthogonalProjection`
  (`Analysis/InnerProductSpace/MeanErgodic.lean`): for `‖f‖ ≤ 1` on a Hilbert space, the
  Birkhoff averages converge to the projection on the fixed space.
- `MeasureTheory.lintegral_iSup` (`MeasureTheory/Integral/Lebesgue/Add.lean`): monotone
  convergence.
- `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.HasLaw`,
  `MeasureTheory.TendstoInDistribution`, `MeasureTheory.MemLp`, `MeasureTheory.Filtration.piLE`:
  the carriers of the statements.

### From Tau Ceti

- `TauCeti.Probability.markovChainLaw` (`Probability/Process/MarkovChain.lean`): the path law of
  the chain from an initial measure, by Ionescu-Tulcea.
- `TauCeti.Probability.markovChainLaw_map_prefix_apply_singleton` (same file): the finite path
  masses, for every initial measure.
- `MeasureTheory.Measure.markovChainLaw_map_eval` (same file): the law at time `n` is
  `(κ ^ n) ∘ₘ ν`.
- `MeasureTheory.Measure.condExp_shift_iterate_markovChainLaw`
  (`Probability/MarkovChain/MarkovProperty.lean`): the Markov property at time `n`, for a finite
  initial measure and an integrable function of the future path.
- `MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate_of_ae_ne_top`
  (`Probability/MarkovChain/StrongMarkov/Basic.lean`): the strong Markov property at an almost
  surely finite stopping time of the natural filtration.
- `ProbabilityTheory.Kernel.IsRecurrent` (`Probability/MarkovChain/Recurrence.lean`): `x` is
  recurrent when `P_x(T_x⁺ < ∞) = 1`.
- `ProbabilityTheory.Kernel.IsRecurrent.ae_forall_infinite_setOf_eq` (same file): for an
  irreducible chain with a recurrent state, from every initial measure, almost every path visits
  every state infinitely often.
- `ProbabilityTheory.Kernel.cycleOccupation` (`Probability/MarkovChain/Invariant.lean`): the
  expected occupation measure `λ_x` of one return cycle from `x`;
  `ProbabilityTheory.Kernel.cycleOccupation_singleton_self`: `λ_x{x} = 1`;
  `ProbabilityTheory.Kernel.lintegral_cycleOccupation`: for measurable `h ≥ 0`,
  `∫ h dλ_x = E_x Σ_{k<T_x⁺} h(X_k)`.
- `ProbabilityTheory.Kernel.IsRecurrent.invariant_cycleOccupation`,
  `ProbabilityTheory.Kernel.IsRecurrent.cycleOccupation_singleton_pos_of_reaches` and
  `ProbabilityTheory.Kernel.IsRecurrent.cycleOccupation_singleton_lt_top_of_reaches` (same file):
  for `x` recurrent, `λ_x` is invariant, `λ_x{y} > 0` when `x` reaches `y`, and `λ_x{y} < ∞` when
  `y` reaches `x`.
- `ProbabilityTheory.Kernel.Invariant.eq_smul_cycleOccupation` (same file): for an irreducible
  chain, `x` recurrent and `μ` invariant with `μ{x} ≠ ∞`, `μ = μ{x} · λ_x`.
- `ProbabilityTheory.Kernel.Invariant.isPositiveRecurrent` and
  `ProbabilityTheory.Kernel.IsPositiveRecurrent.isRecurrent` (same file): an irreducible chain
  with an invariant probability is positive recurrent at every state, hence recurrent.
- `ProbabilityTheory.Kernel.Invariant.apply_singleton_pos` (`Probability/Kernel/Reachability.lean`):
  an invariant probability of an irreducible kernel charges every state.
- `ProbabilityTheory.Kernel.Invariant.ae_tendsto_visitCount_div_markovChainLaw`
  (`Probability/MarkovChain/Occupation/Ergodic.lean`): for an irreducible chain with an invariant
  probability `π`, from every initial measure, almost surely `#{k < n : X_k = y}/n → π{y}` for
  every `y`.
- `TauCeti.Probability.iIndepFun_excursionProcess` and
  `TauCeti.Probability.map_excursionProcess_eq_excursionLaw`
  (`Probability/Process/Excursion/MarkovChain.lean`): on a countable space with measurable
  singletons, at a state visited infinitely often, the excursions are independent with a common
  law.
- `ProbabilityTheory.Kernel.isIrreducible_count_iff_forall_reaches`
  (`Probability/Kernel/Reachability.lean`): irreducibility for counting measure as reachability.

## References

- R. Durrett, *Probability: Theory and Examples*, 5th edition (Cambridge University Press, 2019;
  author's version 5 of January 11, 2019, on his web page): Theorem 5.5.7 (p. 302, the cycle measure
  is stationary), Theorem 5.5.9 (p. 304, uniqueness of the stationary measure of an irreducible
  recurrent chain up to constant multiples), Exercises 5.6.5 and 5.6.6 (p. 316, the strong law and
  the central limit theorem for additive functionals by excursions), Exercise 5.6.7 (p. 317, ratio
  limits for occupation counts), Exercise 3.4.6 (p. 148, the random index central limit theorem).
- G. L. Jones, *On the Markov chain central limit theorem*, Probability Surveys 1 (2004), 299–320,
  arXiv:math/0409112: the general-state-space conditions (Theorem 1, Theorem 4), outside the scope
  here.
