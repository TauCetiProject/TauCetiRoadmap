# Roadmap: perfect sampling and mixing times

**Summary.** This roadmap relates exact sampling from the
stationary law of a finite Markov chain with its distance to stationarity. A chain is a Markov
kernel `κ` on a finite set with a stationary law `π`, positive where separation distance appears.
A strong stationary time is a randomized stopping time at which the chain has law `π`
independently of the time; its tail bounds the separation distance
`s_x(t) = max_y (1 − κ^t(x, y)/π(y))`. Coupling from the past composes independent random maps
`f(·, U)` representing `κ` backward in time until the composition is constant, at the
coalescence time `T`; `d̄(t)` is the largest distance between two rows of `κ^t`.

Headline theorems:

- *Optimal strong stationary times.* For every starting state there is a strong stationary time
  with `P(τ > t) = s_x(t)` for every `t`, and a strong stationary time with a halting state is
  optimal in this sense (Aldous and Diaconis). For the lazy walk on the hypercube of dimension
  `n ≥ 1` and the top-to-random shuffle of `n ≥ 1` cards, `s_x(t)` is `1` minus the fraction of
  words `w : Fin t → Fin n` that take all `n` values, respectively at least `n − 1` values.
- *Coalescence and mixing.* For a monotone update on a finite partial order with least and
  greatest elements, and every `t` with `d̄(t) ≤ e⁻¹`, the mean coalescence time is at most
  `t (log ℓ + e/(e − 1))`, where `ℓ` is the largest number of strict steps in a chain of states;
  so `E T ≤ 2 t (1 + log ℓ)` (Propp and Wilson). For independent coalescence times
  `T₀, T₁, …, T_m` of any jointly measurable update on a countable space,
  `P(T₀ > j · max(T₁, …, T_m)) ≤ 1/C(j + m, j)` and `P(T₀ > T₁ + ⋯ + T_m) ≤ 2^(−m)`.
- *Separation from an extreme state.* For a monotone update, on a finite partial order with
  least element `⊥` and greatest element `⊤`, of a chain reversible with respect to a positive
  `π`, `1 − s_⊥(t) = P(G_t ≡ ⊥)/π(⊥)`, where `G_t` composes the first `t` random maps.
- *Read-once coupling from the past.* On a countable space, if every map whose noise lies in a
  set `C` of positive probability is constant, the states obtained by composing the maps from one
  visit of the noise to `C` up to, and not including, the next visit are independent, each with
  law `π` for every invariant `π` (Wilson).

The roadmap builds on MarkovChainMixing (the distance `d̄`, separation distance and its bound
by a strong stationary time, the hypercube walk and the top-to-random shuffle) and on
CouplingFromThePast (the compositions of random maps, coalescence times, the equality of their
laws and the bound `P(T > t) ≤ ℓ d̄(t)` for monotone updates).

Layer 1 treats separation distance and optimal strong stationary times, Layer 2 coalescence
times and mixing, Layer 3 read-once coupling from the past; the layers are independent.

## Conventions

- **State spaces and chains.** `S` is a finite type with measurable singletons
  (`[Fintype S] [MeasurableSpace S] [MeasurableSingletonClass S]`), except in 2.2 and 3.1, which
  allow a countable `S`. `κ : Kernel S S` is a Markov kernel, `κ ^ t` its `t`-step kernel and
  `κ^t(x, y)` abbreviates `((κ ^ t) x).real {y}`. Stationarity is Mathlib's `κ.Invariant π` and
  reversibility `κ.IsReversible π`.
- **Distances.** Total variation is Mathlib's `tvDist`, with values in `[0, 2]` on probability
  measures; the distance of the sources is `tvDist / 2`. `d̄(t)` is `tvBetweenStarts κ t` and
  `s_x(t)` is `sepDist κ π x t`, both copied verbatim from MarkovChainMixing 1.2 and 5.1. A state
  with `π {y} = 0` contributes the junk term `1` to `s_x(t)`, which is why every statement about
  separation assumes `π {y} > 0` for all `y`.
- **Strong stationary times** are used in the form of MarkovChainMixing 5.2: on a probability
  space `(Ω, P)` with a filtration `ℱ`, `X` is adapted, `X 0 = x` almost surely,
  `P[1_{X (n+1) = y} | ℱ n] = κ^1(X n, y)` almost surely, and `τ : Ω → WithTop ℕ` is a stopping
  time with `P(τ = t, X t = y) = P(τ = t) · π {y}` for all `t : ℕ` and `y`. The value `τ = ⊤` is
  allowed. A state `y` is a halting state for `τ` if `X t = y` implies `τ ≤ t` almost surely,
  for every `t`.
- **Random maps.** As in CouplingFromThePast, `ξ` is a measurable space, `U : ℕ → Ω → ξ` is a
  sequence of measurable, independent (`iIndepFun U P`) random variables with common law `ρ`
  (`HasLaw (U i) ρ P`), and `f : S → ξ → S` is jointly measurable with `ρ.map (f x) = κ x` for
  every `x` (a random mapping representation). The backward composition is
  `F_t = f(·, u 0) ∘ ⋯ ∘ f(·, u (t − 1))` (`backwardMap`), the forward composition is
  `G_t = f(·, u (t − 1)) ∘ ⋯ ∘ f(·, u 0)` (`forwardMap`), and the coalescence times
  `backwardCoalescenceTime` and `forwardCoalescenceTime` are the least `t` at which `F_t`,
  respectively `G_t`, is constant, in `ℕ∞`; the four definitions are copied verbatim from
  CouplingFromThePast 1.1 and 2.1. `T` denotes the backward coalescence time.
- **Monotone updates.** Where a partial order appears, it has a least element `⊥` and a greatest
  element `⊤`, and `x ≤ y` implies `f(x, v) ≤ f(y, v)` for every `v`. The height `ℓ` is Mathlib's
  `Order.height ⊤`, read in `ℕ` through `ENat.toNat`; it counts strict steps, so a chain of three
  states has height `2`.
- **Means** of `ℕ∞`-valued times are lower Lebesgue integrals `∫⁻` in `ℝ≥0∞`, so an infinite
  time or an infinite mean is allowed. `log` is the natural logarithm, with Mathlib's junk value
  `Real.log 0 = 0`.
- `LPW` is the book of Levin and Peres and `PW` the paper of Propp and Wilson, both listed under
  References; page numbers of LPW are those of the second edition made available by the authors.

## Layer 1: separation distance and optimal strong stationary times

### 1.1 Halting states

Prove `sepDist_eq_of_haltingState`: with the conventions on strong stationary times, `π`
stationary and `π {y} > 0` for all `y`, if `y` is a halting state for `τ`, then for every `t`

    s_x(t) = P(τ > t),

and every strong stationary time `τ'` of the same chain and filtration has
`P(τ > t) ≤ P(τ' > t)` (LPW, Definition 6.13, p. 79, and Proposition 6.14, p. 80).

Route: first, for every `t` and `z`, `P(τ ≤ t, X t = z) = P(τ ≤ t) · π {z}`: for `s ≤ t` the
event `{τ = s}` lies in `ℱ s`, so the Markov property relative to `ℱ`, iterated `t − s` times,
gives `P(τ = s, X t = z) = Σ_w P(τ = s, X s = w) κ^(t−s)(w, z)`, which is
`P(τ = s) Σ_w π {w} κ^(t−s)(w, z) = P(τ = s) π {z}` by stationarity; sum over `s ≤ t`. The same
iteration from time `0` gives `P(X t = z) = κ^t(x, z)`. Since `y` is a halting state,
`κ^t(x, y) = P(X t = y) = P(τ ≤ t, X t = y) = P(τ ≤ t) π {y}`, so the term of `y` in `s_x(t)` is
`P(τ > t)`, and `s_x(t) ≥ P(τ > t)`. MarkovChainMixing 5.2
(`sepDist_le_of_strongStationaryTime`) gives `s_x(t) ≤ P(τ > t)` and `s_x(t) ≤ P(τ' > t)`.

*Needs:* MarkovChainMixing §§5.1, 5.2; Mathlib `condExp`, `Filtration`, `Adapted`, `IsStoppingTime`,
`Kernel.Invariant`. (Proved here, except as cited.)

**Checks.**

- The lazy hypercube walk on `Fin 2 → Bool` from `x = (0, 0)` with `τ` the first time both
  coordinates have been drawn: `(1, 1)` is a halting state, and `s_x(2) = 1/2 = P(τ > 2)`,
  since two draws hit both coordinates with probability `2/4`.
- A halting state is needed. For the top-to-random shuffle on two cards, let `τ` be one step
  after the original bottom card first reaches the top; it is a strong stationary time, the
  first step already gives the uniform law, so `s(1) = 0`, while `P(τ > 1) = 1`. Neither
  arrangement is a halting state for this `τ`.
- One state: `s_x(t) = 0`, and `x` is a halting state, so `τ = 0` almost surely.

### 1.2 Existence of an optimal strong stationary time

Prove `exists_strongStationaryTime_measureReal_eq_sepDist`: for `π` stationary with
`π {y} > 0` for all `y` and every state `x`, there are a probability measure `P` on
`(ℕ → S) × (ℕ → ℝ)`, a filtration `ℱ` and a stopping time `τ` such that the first coordinate
`X n ω = ω.1 n` is a chain started at `x` with the Markov property relative to `ℱ`, `τ` is a
strong stationary time, and `P(τ > t) = s_x(t)` for every `t` (LPW, Proposition 6.21, p. 85,
where Section 6.7 is attributed to Aldous and Diaconis, 1987). No irreducibility or aperiodicity
is assumed: for the exchange chain on two states `s_x(t) = 1` for every `t` and `τ = ⊤` almost
surely.

Route: let `a_t = 1 − s_x(t) = min_y κ^t(x, y)/π(y)` and `a_{−1} = 0`. Then `a_t ≤ 1`, since
`Σ_y κ^t(x, y) = Σ_y π {y} = 1` forces `κ^t(x, y) ≤ π {y}` for some `y`, and `a_t` is
nondecreasing, by MarkovChainMixing 5.1 (`sepDist_add_le`) with `u = 1`, `s_x(t) ≥ 0` and
`s_z(1) ≤ 1`. Take
`P` the product of the law of the chain started at `x` (Tau Ceti's `markovChainLaw`) and the
product (`Measure.infinitePi`) of uniform laws on `[0, 1]`, and let `ℱ n` be generated by the
coordinates `ω.1 k` and `ω.2 k` for `k ≤ n`; the Markov property relative to `ℱ` holds because
the uniform coordinates are independent of the path. Put
`q_t(y) = (a_t − a_{t−1}) / (κ^t(x, y)/π(y) − a_{t−1})`, read as `0` when the denominator is `0`;
it lies in `[0, 1]` because `a_{t−1} ≤ a_t ≤ κ^t(x, y)/π(y)`. Let `τ` be the least `t` with
`ω.2 t ≤ q_t(ω.1 t)`, and `⊤` if there is none; it is a stopping time of `ℱ`. By induction on
`t`, `P(τ = t, X t = y) = π {y} (a_t − a_{t−1})` for all `y`: by the identity of the route of 1.1
applied to the times before `t`, `P(τ ≤ t − 1, X t = y) = π {y} a_{t−1}`, so
`P(τ > t − 1, X t = y) = κ^t(x, y) − π {y} a_{t−1}`, and multiplying by `q_t(y)` gives the claim
(when the denominator vanishes, both sides are `0`). Summing over `y` gives `P(τ ≤ t) = a_t`.

*Needs:* §1.1; MarkovChainMixing §5.1; Mathlib `Measure.infinitePi`, `Filtration`, `IsStoppingTime`,
`condExp`; Tau Ceti `TauCeti.Probability.markovChainLaw`. (Proved here, except as cited.)

**Checks.**

- The walk on `{1, 2, 3}` that moves up or down with probability `1/2`, staying put at the ends:
  `π` is uniform and `s_1(t) = 1, 1, 1/4, 1/4, 1/16, 1/16` for `t = 0, …, 5`, so the optimal time
  stops with probability `3/4` at time `2` and never at times `0`, `1` or `3`.
- The exchange chain on two states: `s_x(t) = 1` for all `t`, every `q_t` vanishes and
  `τ = ⊤` almost surely; a statement with `τ` finite would be false.
- The wrong rule `q_t(y) = a_t − a_{t−1}` stops at time `2` in the first Check with probability
  `3/4` from every state, so `P(τ = 2, X 2 = 1) = (3/4)(1/2)`, not `(3/4)(1/3)`.

### 1.3 The hypercube walk

Prove `sepDist_hypercubeWalk_eq`: for `n ≥ 1`, every `x` and every `t`, with `π` uniform,

    s_x(t) = 1 − #{w : Fin t → Fin n | w surjective} / n^t.

Route: realize the chain from `x` with independent uniform pairs `(j_k, b_k)` as in
MarkovChainMixing 5.3, so that `X t` is a function of the pairs with `k < t`, and let `ℱ t` be
generated by the pairs with indices `k < t`. Then `X` is adapted, and the pair of index `t` is
independent of `ℱ t`, which gives the Markov property relative to `ℱ`; the filtration generated by
the pairs with `k ≤ t` would make `X (t + 1)` measurable at time `t` and fail it (one bit, `n = 1`:
`X 1 = b_0` is known at time `0`, so its conditional probability of being `true` is `0` or `1`, not
`1/2`). Let `τ` be the first time every coordinate has been drawn: `τ ≤ t` depends on
`j_0, …, j_{t−1}` only, so `τ` is a stopping time of `ℱ`. At every `t`, conditional on
`j_0, …, j_{t−1}`, each drawn coordinate carries its last bit `b_k`, which are independent fair
bits, so on `{τ = t}` the state is uniform and independent of `τ`: `τ` is a strong stationary time.
The state with every coordinate flipped from `x` is a halting state, since each coordinate must have
been drawn, so 1.1 gives `s_x(t) = P(τ > t)`. The word `j_0, …, j_{t−1}` is uniform on
`Fin t → Fin n`, and `τ ≤ t` exactly when it is surjective (LPW, Example 6.10, p. 79, and
Definition 6.13, p. 79, which names the halting state).

*Needs:* §1.1; MarkovChainMixing §§5.1, 5.2, 5.3; Mathlib `Measure.uniformOfFinset`. (Proved here,
except as cited.)

**Checks.**

- `n = 2`: there are `2^t − 2` surjections for `t ≥ 1`, so `s_x(t) = 2^(1 − t)` for `t ≥ 1`;
  the bound `n (1 − 1/n)^t` of MarkovChainMixing 5.3 is an equality for every `t ≥ 1`.
- `n = 3`, `t = 3`: `s_x(3) = 1 − 6/27 = 7/9`, below the bound `3 (2/3)^3 = 8/9`.
- `t = 0`: no word of length `0` is surjective onto a nonempty set, and `s_x(0) = 1`, the term
  of each state `y ≠ x` being `1 − 0`.
- The count of words taking at least `n − 1` values (the formula of 1.4) is wrong here: for
  `n = 2`, `t = 1` it gives `0`, while `s_x(1) = 1`.

### 1.4 The top-to-random shuffle

Prove `sepDist_topToRandom_eq`: for `n ≥ 1`, every arrangement `σ` and every `t`, with `π`
uniform on `Equiv.Perm (Fin n)`,

    s_σ(t) = 1 − #{w : Fin t → Fin n | n − 1 ≤ #(image of w)} / n^t.

Route, for `n ≥ 2`: realize the chain from `σ` with independent uniform insertion positions
`k_0, k_1, …`, so that the arrangement at time `t` is a function of the `k_s` with `s < t`, and let
`ℱ t` be generated by the `k_s` with `s < t`, as in 1.3. Let `c` be the card at position `n − 2`
of `σ`, the next-to-bottom card, and `τ` one step after the first time `c` is on top (LPW,
Example 6.15, p. 80); `τ ≤ t` depends on `k_0, …, k_{t−2}` only. By induction on `t`,
conditional on the history of the positions of `c` up to time `t`, the cards below `c` are in
uniform random order: initially there is one card below `c`; a step that inserts the top card
below `c` puts it at a uniform one of the `k + 1` places among the `k` cards below `c`, and a step
that inserts it above `c` does not change them. When `c` is on top, the other `n − 1` cards are
in uniform order, and the next step inserts `c` at a uniform position, so the arrangement at time
`τ` is uniform and independent of `τ`: `τ` is a strong stationary time. Every arrangement with
`c` at the bottom is a halting state, because the number of cards below `c` never decreases
before `c` reaches the top and is at least one, and `c` is on top at the time `τ − 1`. So 1.1
gives `s_σ(t) = P(τ > t)`. With `k` cards below it, `c` gains a card with probability
`(k + 1)/n`, so `τ` is a sum of independent geometric times with success probabilities
`2/n, 3/n, …, n/n`. The number of steps until `t` uniform draws from `Fin n` show `n − 1`
distinct values is a sum of independent geometric times with the same probabilities, and
`τ ≤ t` has the probability that a uniform word of length `t` takes at least `n − 1` values. For
`n = 1` both sides are `0`.

*Needs:* §1.1; MarkovChainMixing §§5.1, 5.2, 5.3; Mathlib `Fin.cycleRange`,
`Measure.uniformOfFinset`. (Proved here, except as cited.)

**Checks.**

- `n = 3`: `s(t) = 1, 1, 1/3, 1/9, 1/27, 1/81` for `t = 0, …, 5`; `n = 4`: `s(3) = 5/8` and
  `s(4) = 11/32`, below the bounds `4 (3/4)^3 = 27/16` and `4 (3/4)^4 = 81/64` of
  MarkovChainMixing 5.3.
- `n = 2`: one step swaps the two cards with probability `1/2`, so `s(0) = 1` and `s(t) = 0`
  for `t ≥ 1`; the count of surjective words (the formula of 1.3) would give `s(1) = 1`.
- `n = 1`: every word of length `t` takes at least `0` values and `s(t) = 0`.

### Examples

The walk on `{1, 2, 3}` and the exchange chain of 1.2; the hypercube walk and the top-to-random
shuffle of 1.3 and 1.4, which reach their stationary laws in separation exactly at coupon-collector
times.

### Dependencies

MarkovChainMixing §§5.1, 5.2, 5.3; Mathlib `condExp`, `Filtration`, `Adapted`,
`IsStoppingTime`, `Kernel.Invariant`, `Measure.infinitePi`, `Measure.uniformOfFinset`,
`Fin.cycleRange`; Tau Ceti `TauCeti.Probability.markovChainLaw`. No other layer.

## Layer 2: coalescence times and mixing

### 2.1 The mean coalescence time

Prove `lintegral_backwardCoalescenceTime_le`: let `S` be finite with a partial order having `⊥`
and `⊤`, `f` a monotone random mapping representation of `κ` and the noise as in the
conventions. For every `t` with `d̄(t) ≤ e⁻¹`,

    E T ≤ t · (log ℓ + e/(e − 1)),

with `ℓ = Order.height ⊤`. Since `e/(e − 1) < 2`, this gives PW's bound `E T ≤ 2 t (1 + log ℓ)`
at the least such `t` (PW, Section 5.1, the estimate after Lemma 7; there `T_mix(1 + ln l)` is
not an integer, and the bound here is the form with an integer number of steps).

Route: if `t = 0`, then `d̄(0) < 1`, so `S` has one state, since two distinct point masses are
at total variation `1` (`tvDist_of_mutuallySingular`); then `T = 0` and both sides are `0`.
Let `t ≥ 1`. `d̄` is nonincreasing,
since `d̄(s + 1) ≤ d̄(s) d̄(1)` (MarkovChainMixing 1.2, `tvBetweenStarts_add_le`) and
`0 ≤ d̄(1) ≤ 1` (`tvDist_le_add`), and the same inequality gives `d̄(t k) ≤ d̄(t)^k ≤ e^(−k)`. The
event `{T > i}` is measurable (CouplingFromThePast 2.1). Hence,
for every `i`, `P(T > i) ≤ min(1, ℓ e^(−⌊i/t⌋))` by CouplingFromThePast 3.2
(`measureReal_lt_backwardCoalescenceTime_le_height_mul`). Writing `T = Σ_i 1{i < T}` in `ℝ≥0∞`
and integrating term by term (`lintegral_tsum`),

    E T = Σ_i P(T > i) ≤ t Σ_{k ≥ 0} min(1, ℓ e^(−k)).

With `L = log ℓ` (so `L = 0` when `ℓ ≤ 1`) and `r = L − ⌊L⌋`, the terms `k ≤ ⌊L⌋` contribute at
most `⌊L⌋ + 1` and the others at most `ℓ e^(−⌊L⌋ − 1)/(1 − e⁻¹) = e^r/(e − 1)`; the total is
`L + 1 − r + e^r/(e − 1)`, and `−r + e^r/(e − 1)` is convex in `r` with the value `1/(e − 1)` at
`r = 0` and `r = 1`, so the total is at most `L + 1 + 1/(e − 1) = L + e/(e − 1)`. When `ℓ = 0`
there is one state and `T = 0`.

*Needs:* CouplingFromThePast §§1.1, 2.1, 3.2; MarkovChainMixing §1.2; Mathlib `lintegral_tsum`,
`tvDist_le_add`, `tvDist_of_mutuallySingular`, `Order.height`. (Proved here, except as cited.)

**Checks.**

- The walk on `{1, 2, 3}` with its monotone update of CouplingFromThePast 1.1: `ℓ = 2`,
  `d̄(t) = 2^(−t)`, so `t = 2` is the least time with `d̄(t) ≤ e⁻¹`, and
  `P(T > t) = 1, 1, 1/2, 1/4, …`, so `E T = 3`. The bound is `2 (log 2 + e/(e − 1)) > 4.5`,
  since `log 2 > 0.69` and `e < 2.72`.
- The hypothesis on `t` is needed: at `t = 1`, `d̄(1) = 1/2 > e⁻¹`, and the right side is
  `log 2 + e/(e − 1) < 2.3 < 3`.
- Monotonicity is needed: the update of the same kernel that sends `1, 2, 3` to `1, 3, 2` or
  `2, 1, 3` makes every composition a permutation, so `T = ⊤` and `E T = ⊤`, while the bound at
  `t = 2` is finite.

### 2.2 Randomized tail bounds

Let `S` be countable with measurable singletons, and `U : Fin (m + 1) × ℕ → Ω → ξ` a family of
independent random variables with common law `ρ`, so that its rows `k ↦ U (i, k)` are `m + 1`
independent noise sequences; let `T_i` be the backward coalescence time of row `i`. No
monotonicity and no representation of a particular kernel is assumed. Prove:

- (`measureReal_mul_sup_lt_backwardCoalescenceTime_le`) for every `j`,
  `P(T₀ > j · max(T₁, …, T_m)) ≤ 1/C(j + m, j)` (PW, Section 5.1, Theorem 8);
- (`measureReal_sum_lt_backwardCoalescenceTime_le`) `P(T₀ > T₁ + ⋯ + T_m) ≤ 2^(−m)` (PW,
  Section 5.1, the paragraph after Lemma 7, with Theorem 6).

Products and sums are in `ℕ∞`; the maximum of no times is `0`.

Route for the first statement: if `j = 0` or `m = 0`, then `C(j + m, j) = 1` and the bound is the
trivial bound `1`; this case is set aside first, because the argument below fails there (with
`j = 0` the event is `{T₀ > 0}`, since `0 · ⊤ = 0` in `ℕ∞`, so it is not empty when `K = ⊤`). Let
`j, m ≥ 1`. Given the rows `1, …, m`, let `K = max(T₁, …, T_m)`. If `K = ⊤`, then `j K = ⊤` and the
event is empty. Otherwise split the first `j K` noise variables of row `0` into `j` blocks of `K`
consecutive variables. If the backward composition of one block is constant, so is the backward
composition of all `j K` maps, by the composition law of CouplingFromThePast 1.1; so `T₀ > j K`
forces every block composition to be non-constant. Conditional on the rows `1, …, m`, the blocks are
independent, and each has the probability `g(K)` of being non-constant, where `g(k) = P(T > k)`,
since a block of shifted noise has the joint law of `U 0, …, U (k − 1)`. Hence
`P(T₀ > j K) ≤ E[g(K)^j] = P(min(S₁, …, S_j) > max(T₁, …, T_m))` for `j` further independent copies
`S_b` of `T`. For `j + m` independent identically distributed times, the events "the times with
indices in `A` all exceed those outside `A`", over the `C(j + m, j)` sets `A` of size `j`, are
disjoint and equally likely, so each has probability at most `1/C(j + m, j)`. Route for the second:
for `m = 0` the bound is `1`; for `m ≥ 1`, the same block argument with blocks of the random lengths
`T₁, …, T_m`, which are independent of row `0`, gives `P(T₀ > T₁ + ⋯ + T_m) ≤ Π_i P(T₀ > T_i)`, and
`P(T₀ > T₁) ≤ 1/2` because `P(T₀ > T₁) = P(T₁ > T₀)` and the two events are disjoint.

*Needs:* CouplingFromThePast §§1.1, 2.1; Mathlib `iIndepFun`, `HasLaw`. (Proved here, except as
cited.)

**Checks.**

- For the walk on `{1, 2, 3}` with its monotone update, `P(T = k) = 2^(1 − k)` for `k ≥ 2`, so
  `P(T₀ = T₁) = 1/3` and `P(T₀ > T₁) = 1/3 ≤ 1/2`; with `m = 2`,
  `P(T₀ > max(T₁, T₂)) = 5/21 ≤ 1/3`, and `P(T₀ > 2 T₁) = 1/14 ≤ 1/3`.
- The strict inequality matters: there `P(T₀ ≥ T₁) = 2/3 > 1/2`.
- `j = 0` or `m = 0`: the bound is `1`. For the permutation update of 2.1 and `j, m ≥ 1`,
  every `T_i` is `⊤`, the product `j · ⊤` is `⊤` and the event of the first statement is empty.

### 2.3 Separation from an extreme state

Prove `sepDist_bot_top_eq`: let `S` be finite with a partial order having `⊥` and `⊤`, `f` a
monotone random mapping representation of `κ`, `κ` reversible with respect to a probability
measure `π` with `π {y} > 0` for all `y`, and the noise as in the conventions. Then for every `t`

    s_⊥(t) = 1 − P(G_t ≡ ⊥)/π(⊥).

(Proved here.)

Route: by monotonicity `G_t(x) ≤ G_t(⊤)`, so `G_t ≡ ⊥` exactly when `G_t(⊤) = ⊥`, and
`G_t(y) = ⊥` whenever `G_t(⊤) = ⊥`. The state `G_t(y)` has law `κ^t(y, ·)`, by
CouplingFromThePast 1.2 (`map_backwardMap_apply` and `map_backwardMap_eq_map_forwardMap`). Hence
`κ^t(y, ⊥) ≥ κ^t(⊤, ⊥) = P(G_t ≡ ⊥)` for every `y`. Reversibility of `κ` passes to `κ^t`, so
`κ^t(⊥, y)/π {y} = κ^t(y, ⊥)/π {⊥}`, and the largest term of `s_⊥(t)` is the one of `y = ⊤`,
which is `1 − κ^t(⊤, ⊥)/π {⊥} = 1 − P(G_t ≡ ⊥)/π {⊥}`.

*Needs:* CouplingFromThePast §§1.1, 1.2; MarkovChainMixing §5.1; Mathlib `Kernel.IsReversible`.
(Proved here, except as cited.)

**Checks.**

- The walk on `{1, 2, 3}` with its monotone update is reversible for the uniform law; at `t = 2`,
  `κ²(3, 1) = 1/4`, so `s_1(2) = 1 − (1/4)/(1/3) = 1/4`, in agreement with 1.2.
- Reversibility is needed: on `{0, 1, 2}` let `f(·, a)` be constant `0` and `f(·, b)` send
  `0, 1, 2` to `1, 2, 2`, with `a`, `b` equally likely. The kernel is monotone with stationary law
  `(1/2, 1/4, 1/4)` and is not reversible; `s_0(1) = 1` because `κ(0, 2) = 0`, while
  `1 − P(G_1 ≡ 0)/π(0) = 1 − (1/2)/(1/2) = 0`.
- One state: `⊥ = ⊤`, both sides are `0`.

### 2.4 The walk on a path

Define `pathUpdate n` on `Fin (n + 1)`: the noise `true` moves every state up by one and `false`
down by one, staying put at `n` and at `0`; the partial sums `S_s = Σ_{k<s} (±1)` of the steps
(`stepSum`) and their range `max_{s ≤ t} S_s − min_{s ≤ t} S_s` (`stepRange`). This is the
update of the walk on `{0, 1, …, n}` in CouplingFromThePast, Layer 3, Examples (LPW, Example
22.8, p. 308). Prove:

- (`forwardCoalescenceTime_pathUpdate`) for every noise sequence `u`, the forward coalescence time
  is the least `t` with `stepRange u t ≥ n`;
- (`lintegral_backwardCoalescenceTime_pathUpdate`) with fair coins, `E T = n (n + 1)/2`.

(Proved here.)

Route for the first statement: as long as the range up to time `t` is below `n`, the top
trajectory is `G_t(n) = n + S_t − max_{s ≤ t} S_s`, reflected only at `n`, and the bottom one is
`G_t(0) = S_t − min_{s ≤ t} S_s`, reflected only at `0`, by induction on `t`: neither reaches the
opposite end because `max − S_t` and `S_t − min` are at most the range. So
`G_t(n) − G_t(0) = n − range` until the range first equals `n`, when the two meet; by
CouplingFromThePast 3.1 the forward compositions are constant exactly when the extreme
trajectories meet. Route for the second: by CouplingFromThePast 2.1 the backward and forward
times have the same law. When the range first equals `r ≥ 1`, the walk `S` is at an end of an
interval of `r + 1` sites, and the range grows when `S` first leaves the open interval one site
wider on each side; by the strong Markov property of the independent steps at that time and the
expected duration `a (N − a)` of the fair walk from `a` until it hits `0` or `N`, with `a = 1`
and `N = r + 2`, this takes `r + 1` steps on average (and `1` step for `r = 0`). Summing,
`E T = 1 + 2 + ⋯ + n`.

*Needs:* CouplingFromThePast §§1.1, 2.1, 3.1; Mathlib `iIndepFun`, `HasLaw`,
`Measure.uniformOfFinset`, `lintegral_tsum`.

**Checks.**

- `n = 2` is the walk on `{1, 2, 3}` of 2.1, with `E T = 3`. With the noise `true, true` the
  range is `2` and `G_2` sends `0, 1, 2` to `2, 2, 2`; with `true, false` the range is `1` and
  `G_2` sends them to `0, 1, 1`.
- Fairness is used in the value: with `P(true) = 1/3` and `n = 2`, `E T = 20/7`.
- `n = 0`: one state, `T = 0` and the formula gives `0`.

### Examples

The walk on `{1, 2, 3}` with its monotone and its permutation updates; the monotone kernel of
the second Check of 2.3, which is not reversible. Applied to the reversed order, in which `⊤` is
the least element, 2.3 gives `s_⊤(t) = 1 − P(G_t ≡ ⊤)/π(⊤)`.

### Dependencies

CouplingFromThePast §§1.1, 1.2, 2.1, 3.1, 3.2; MarkovChainMixing §§1.2, 5.1; Mathlib
`lintegral_tsum`, `tvDist_le_add`, `tvDist_of_mutuallySingular`, `Order.height`,
`Kernel.IsReversible`, `iIndepFun`,
`HasLaw`, `Measure.uniformOfFinset`. No other layer.

## Layer 3: read-once coupling from the past

### 3.1 Exactness and independence

Define `visitTime C u j`, the time of the `(j + 1)`-st visit of the noise `u` to a set `C`, and
`readOnceSample f C u x₀ j`, the value at `x₀` of the forward composition of the maps with noise
`u (v_j), …, u (v_{j+1} − 1)`, where `v_j = visitTime C u j`: the maps from the `j`-th visit to
`C` up to, and not including, the next one. Prove `readOnceSample_iIndepFun_hasLaw`: let `S` be
countable with measurable singletons, `f` a random mapping representation of `κ`, the noise as
in the conventions, `C` a measurable set with `ρ(C) > 0` such that `f(·, v)` is constant for
every `v ∈ C`, and `π` an invariant probability measure. Then for every `x₀` the samples
`readOnceSample f C U x₀ j`, `j = 0, 1, …`, are independent, each with law `π` (Wilson, 2000,
Section 3, pp. 7–8 of the arXiv version, where `C` is the event that a composite map is "officially coalescent").

Route: since `ρ(C) > 0`, every visit time is finite almost surely. The blocks
`B_j = (U (v_j), …, U (v_{j+1} − 1))` are independent and identically distributed: the
probability that the first `k` blocks have prescribed lengths and lie in prescribed sets
factorizes over the blocks, by the independence of the `U i`. The `j`-th sample is a function of
`B_j` only, and does not depend on `x₀`, because the first map of the block is constant. Its law
is that of `G(c)`, where `c` is the value of a map with noise drawn from `ρ` conditioned on `C`,
followed by a number `M` of maps with noise drawn from `ρ` conditioned on the complement, with
`P(M = k) = (1 − p)^k p`, `p = ρ(C)`. So the law of a sample is `p ν Σ_{k ≥ 0} N^k`, where
`ν {y} = ρ{v ∈ C | f(·, v) ≡ y}/p` and `N(x, A) = ρ{v ∉ C | f(x, v) ∈ A}`. Since
`κ(x, A) = p ν(A) + N(x, A)` for every `x`, invariance gives `π = p ν + π N`, and iterating,
`π = p ν Σ_{k<K} N^k + π N^K` with `(π N^K)(S) ≤ (1 − p)^K → 0`. Hence the law is `π`.

*Needs:* CouplingFromThePast §1.1; Mathlib `iIndepFun`, `HasLaw`, `Kernel.Invariant`,
`Nat.sInf_mem`. (Proved here, except as cited.)

**Checks.**

- On `{0, 1}` let `f(·, a)` be constant `0` and `f(·, b)` exchange the states, with `a`, `b`
  equally likely and `C = {a}`; `π = (2/3, 1/3)`. A sample is `0` after an even number of maps
  `b`, with probability `Σ_k (1/2)^(2k+1) = 2/3`. The forward composition evaluated at its own
  coalescence time is `0` almost surely, and including the closing map with noise `a` would also
  give `0` almost surely: the end of the block is exclusive.
- The maps with noise in `C` must be constant: with `C = {b}` and `x₀ = 0`, a sample is `1`
  exactly when the next noise is `b`, with probability `1/2 ≠ 1/3`.
- For the walk on `{1, 2, 3}` with its monotone update no single map is constant; with noise
  the pairs of steps and `C` the pairs whose composition is constant, the samples are uniform.

### Examples

The two-state chain of the first Check; the block representations of the walk on `{1, 2, 3}`.

### Dependencies

CouplingFromThePast §1.1; Mathlib `iIndepFun`, `HasLaw`, `Kernel.Invariant`, `Nat.sInf_mem`.
No other layer.

## Scope and ownership

This roadmap owns: the optimality of strong stationary times with a halting state; the existence
of an optimal strong stationary time; the exact separation distances of the lazy hypercube walk
and the top-to-random shuffle; the bound of the mean coalescence time of a monotone update by
the time at which `d̄` falls below `e⁻¹`; the randomized tail bounds for independent coalescence
times; the separation distance from an extreme state of a reversible monotone chain; the
coalescence time of the walk on a path; and the exactness and independence of read-once
coupling from the past.

Left to other roadmaps:

- MarkovChainMixing owns the distances `d` and `d̄`, the mixing time, the separation distance,
  strong stationary times with the identity `P(τ ≤ t, X t = y) = P(τ ≤ t) · π {y}` (which the
  routes of 1.1 and 1.2 re-derive) and the bound `s_x(t) ≤ P(τ > t)`, the hypercube walk and the
  top-to-random shuffle with the upper bounds `n (1 − 1/n)^t` of its 5.3. This roadmap uses
  `tvBetweenStarts`, `sepDist`, `hypercubeWalk` and `topToRandom`, copied verbatim, and its 1.3
  and 1.4 are equalities that refine those upper bounds.
- CouplingFromThePast owns random mapping representations, the backward and forward
  compositions, the coalescence times, their submultiplicative tails and equal laws, the
  exactness theorem of Propp and Wilson, the reduction of monotone updates to the extreme
  trajectories and the bounds `d̄(t) ≤ P(T > t) ≤ ℓ d̄(t)`; the four definitions are copied
  verbatim, and nothing of it is restated.
- RandomWalksOnFiniteGroups treats the lazy hypercube walk by characters in total variation;
  separation is not treated there.

Not treated here: the Ising and hard-core models, Fill's algorithm and its relation to time reversal, dominated coupling from the
past, bounding chains and anti-monotone systems, coupling from the past for spanning trees, and
every procedure and its running time.

Related formal work. The repository `or4nge19/MCMC` of Matteo Cipollina (Lean 4, aimed at
Mathlib) formalizes, on its main branch, iterated random maps `ξ (k + 1) = F (ξ k) (w k)` driven
by independent inputs, whose trajectory from one initial law has the law of Mathlib's trajectory
measure (`map_eq_trajMeasure_of_iIndepFun` in `MCMC/ToMathlib/Probability/Kernel/RandomMap.lean`,
with the Gaussian autoregression); this is one chain, and the maps are not composed as a random
self-map of the state space. In the same directory it proves Doeblin's theorem (a minorization
`α • ν ≤ P x` for every `x` gives exactly one invariant law and geometric convergence,
`Doeblin.lean`), Harris' theorem and the Hairer–Mattingly contraction of weighted total variation
(`Harris.lean`, `Contraction.lean`, `Mixing.lean`); the hypothesis of 3.1 gives such a
minorization of `κ` with `α = ρ(C)`. On finite state spaces it has stochastic matrices with a total
variation distance of its own (half the `ℓ¹` distance), Dobrushin's coefficient and convergence of
primitive chains (`MCMC/Finite/TotalVariation.lean`, `Convergence.lean`), the Perron–Frobenius
theorem, Metropolis–Hastings chains, and a two-block Gibbs kernel seen as a Metropolis–Hastings
kernel (`MCMC/Finite/Gibbs.lean`, whose proofs still contain `sorry`); its branch `reversible-mh`
adds reversible Metropolis–Hastings kernels and samplers. The files named here other than
`Gibbs.lean` contain no `sorry`. The repository `or4nge19/SpinGlass` of the same author formalizes finite Gibbs measures,
Guerra's and Talagrand's bounds and the Parisi formula; its Markov kernels send a disorder to its
Gibbs measure, and it has no Markov chain on configurations. The Hopfield-network formalisation of
Cipollina, Karatarakis and Wiedijk (`mkaratarakis/HNBM`) proves that the random-scan Gibbs sampler
of a Boltzmann machine is reversible, aperiodic and irreducible and has a unique stationary law,
through the Perron–Frobenius theorem. The repository `hendrydong/FormalizeSampling` composes
independent random maps backward in time on `Fin d → ℝ` (`bw` in
`FormalizeSampling/Samplers/RGOCouplingChainPi.lean`), proves that the backward iterates keep an
invariant law (`map_bw_prod`) and, for maps contracting uniformly in a Euclidean distance, that
they converge almost surely (`hasLipRep_of_contraction`): coupling from the past by contraction,
with no coalescence. The Lean library of Meta's `facebookresearch/atlas-lean` defines the separation
distance of two probability mass functions on a finite type, the maximum over the support of the
second of `1 − p/q` (`MetaMathlibExt.separationDistance`, by Alexei Kopylov), with no theorem about
it. None of these contains strong stationary times, coalescence times or read-once coupling from
the past, and no definition or statement is taken from them; `sepDist` is MarkovChainMixing's, a
maximum over all states of a kernel power with the junk value `1` where `π {y} = 0`. The StochBench
benchmark of sorried Lean statements contains, for a strong stationary time, the identity
`P(τ ≤ t, X t = y) = P(τ ≤ t) π(y)` and the bounds `‖κ^t(x, ·) − π‖ ≤ s_x(t) ≤ P(τ > t)`, which
are MarkovChainMixing's.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.Kernel.Invariant` and `ProbabilityTheory.Kernel.IsReversible`, with
  `Kernel.IsReversible.invariant` for a Markov kernel
  (`Mathlib/Probability/Kernel/Invariance.lean`).
- `MeasureTheory.condExp`, `MeasureTheory.Filtration`, `MeasureTheory.Adapted`,
  `MeasureTheory.IsStoppingTime` (for `τ : Ω → WithTop ι`).
- `ProbabilityTheory.iIndepFun`, `ProbabilityTheory.HasLaw`, `MeasureTheory.Measure.infinitePi`,
  `MeasureTheory.Measure.uniformOfFinset` (`Mathlib/Probability/Distributions/Uniform.lean`).
- `MeasureTheory.tvDist` and `tvDist_le_add`
  (`Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`): `tvDist μ ν ≤ μ(univ) + ν(univ)`;
  `tvDist_of_mutuallySingular` (`…/TotalVariation/Basic.lean`) for mutually singular measures.
- `MeasureTheory.lintegral_tsum` (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean`): the
  integral of a countable sum of a.e.-measurable functions is
  the sum of the integrals.
- `Order.height` (`Mathlib/Order/KrullDimension.lean`), `Fin.cycleRange`, `Nat.sInf_mem`.

### From Tau Ceti

- `TauCeti.Probability.markovChainLaw` (`TauCeti/Probability/Process/MarkovChain.lean`): the law
  on `ℕ → S` of the chain with a given initial law and Markov kernel.

### From TauCetiRoadmap.MarkovChainMixing

- 1.2: the definition `tvBetweenStarts`; `tvBetweenStarts_add_le`,
  `d̄(s + t) ≤ d̄(s) d̄(t)` for a Markov kernel.
- 5.1: the definition `sepDist`; `sepDist_add_le`, `s_x(t + u) ≤ s_x(t) max_z s_z(u)` for a
  stationary probability measure.
- 5.2: `sepDist_le_of_strongStationaryTime`, `s_x(t) ≤ P(τ > t)` for a strong stationary time, with
  `π` stationary and positive.
- 5.3: the definitions `hypercubeWalk` and `topToRandom`.

The four definitions are copied verbatim into `Suggested.lean`, marked as copies.

### From TauCetiRoadmap.CouplingFromThePast

- 1.1: the definitions `backwardMap` and `forwardMap`, and the composition law `F_{s+t}` is `F_s`
  composed with the backward composition of the shifted noise.
- 1.2: `map_backwardMap_eq_map_forwardMap` (equal laws of `F_t` and `G_t`) and
  `map_backwardMap_apply` (`F_t(x)` has law `κ^t(x, ·)`).
- 2.1: the definitions `backwardCoalescenceTime` and `forwardCoalescenceTime`;
  `map_backwardCoalescenceTime_eq_map_forwardCoalescenceTime`, the equality of their laws.
- 3.1: `coalescenceTime_eq_iInf_bot_eq_top`, the reduction of monotone updates to `⊥` and `⊤`.
- 3.2: `measureReal_lt_backwardCoalescenceTime_le_height_mul`, `P(T > t) ≤ ℓ d̄(t)` for a
  monotone random mapping representation on a finite partial order.

The four definitions are copied verbatim into `Suggested.lean`, marked as copies.

## References

- D. A. Levin and Y. Peres, with contributions by E. L. Wilmer, *Markov Chains and Mixing Times*,
  second edition, American Mathematical Society, 2017, in the version made available by the
  authors. Used: Example 6.10, Definition 6.13 (p. 79); Proposition 6.14 and Example 6.15
  (p. 80); Section 6.7 and Proposition 6.21 (p. 85), with the attribution to Aldous and Diaconis
  in the Notes to Chapter 6; Example 22.8 (p. 308).
- J. G. Propp and D. B. Wilson, Exact sampling with coupled Markov chains and applications to
  statistical mechanics, *Random Structures and Algorithms* 9 (1996), 223–252, in the authors'
  preprint. Used: Section 5.1, Theorems 5, 6 and 8, Lemma 7 and the estimates after it.
- D. B. Wilson, How to couple from the past using a read-once source of randomness, *Random
  Structures and Algorithms* 16 (2000), 85–113; arXiv:math/9910050. Used: Section 3, pp. 7–8 of the arXiv version.
- D. Aldous and P. Diaconis, Strong uniform times and finite random walks, *Advances in Applied
  Mathematics* 8 (1987), 69–97. Named as LPW attribute Section 6.7 to it; no locator into it is
  given.
