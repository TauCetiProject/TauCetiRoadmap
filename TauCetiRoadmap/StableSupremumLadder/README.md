# Roadmap: The supremum of a spectrally positive stable process: local time, excursions and the ladder process

**Summary.** Let `1 < α < 2` and let `X` be the spectrally positive `α`-stable Lévy process,
`E e^{−λX_t} = e^{tλ^α}`, with running supremum `S` and Lévy measure `π`. The drawdown `S − X` is a
strong Markov process for which `0` is regular and instantaneous. This roadmap builds its local time
at `0` and its excursion theory, and computes the ladder process. It works throughout on the path of
`X`: at each return to the supremum the whole increment path of `X` starts afresh, so each excursion
below the supremum can be kept until and including the jump that ends it, with the overshoot above
the old supremum that the drawdown alone forgets.

Headline theorems:

- **A local time by counting.** The number of excursion intervals of `S − X` longer than `a`,
  multiplied by a power `a^γ`, converges almost surely as `a ↓ 0`, at every time at once, to a
  continuous nondecreasing local time. It has a Borel stopped-prefix version at each time, it
  increases exactly across the zero set of `S − X`, and at its inverse times the path of `X` starts afresh, independently of the past.
- **The marked excursions.** The excursions of `X` below its supremum, each with its final jump, form
  a Poisson point process indexed by the local time, with a σ-finite excursion measure `N*`. Its
  compensation formula allows tests of the whole path before the excursion. Under `N*`, after any
  time `t > 0`, the excursion is `X` started from its current value and stopped when it first
  exceeds `0`.
- **The ladder process.** Exactly one local time `L`, up to indistinguishability, is the limit in
  probability of `ε⁻¹ Leb{s ≤ t | S_s − X_s < ε}`. For it, `N*(∫_0^σ 1_B(ω_s) ds) = Leb(B)` for Borel
  `B ⊆ (−∞, 0)`, `σ` the duration of the excursion, and its inverse `A_z` and `J_z = S_{A_z}` satisfy
  `E e^{−qA_z − λJ_z} = exp(−z(q − λ^α)/(q^{1/α} − λ))`, with the continuous value `αλ^{α−1}` of the
  quotient on the diagonal `q = λ^α`: the ladder time has exponent `q^{1−1/α}` and
  the ladder height `λ^{α−1}`.
- **Supports, overshoots and records.** `dL` and `dS` charge the same open intervals. Under `N*`,
  restricted to positive overshoots as in DLG's (1.3), the final jump `r` and the overshoot `z` of an
  excursion have the joint measure `π(dr) 1{0 < z ≤ r} dz`. The
  number of jumps of `S` of size in `(δ, u]` up to time `t`, divided by their rate per unit of local
  time, converges to `L_t` as `δ ↓ 0`.
- **Duality with the infimum.** Under `N(dω) dv` on `{0 < v < ζ(ω)}`, `N` Itô's measure of the
  excursions of `X − I` above the running infimum, the excursion reversed at its age `v` has the law
  of the path of `X` stopped at `A_z` under `Q(dx) dz`: Lebesgue measure in both times, with no
  normalization by the lifetime `ζ`.

The suppliers are SpectrallyPositiveLevyProcesses (the stable process, first passage, `−I`, Itô's
measure `N`), LevyProcesses, SkorokhodSpace and SpatialPointProcessFoundations (Scope). Layer 1
treats a Lévy path: reversal, jumps, zeros of the drawdown. Layer 2 builds the local time by counting
and the marked excursions; Layer 3 computes the ladder exponent and normalizes the local time;
Layer 4 derives the supports, the terminal jump, the record jumps and the duality with `N`.

## How to read the build

Each numbered item ends with a *Needs:* line; every claim carries a locator or a route proved here.
This roadmap's sections are cited as `§k.n`, other roadmaps' as `FolderName §k.n`. `Suggested.lean`
states every headline and declares every Lean name the README gives as this roadmap's. Sources
(References): `DLG` by the theorem and equation numbers of the authors' revised version, which are
the printed monograph's, and by its pages; `B96` by chapter and statement number only (Lemma IV.3 is
Lemma 3 of chapter IV); `K14` and `D03` by printed page.

## Conventions

- **The index and the process.** Throughout, `1 < α < 2`; `α = 2` appears in Checks only. The
  process is SpectrallyPositiveLevyProcesses' coordinate process `coord` on SkorokhodSpace's
  `Cadlag ℝ = D([0, ∞); ℝ)` under a law `Q` with `IsStableSpectrallyPositive α coord Q`
  (SpectrallyPositiveLevyProcesses §1.4): `ψ(λ) = λ^α`, `Φ(q) = q^{1/α}`, Lévy measure
  `π(dr) = r^{−1−α}/Γ(−α) dr` on `(0, ∞)`, `Γ(−α) > 0`. `Q` is a probability measure (the
  supplier's predicate implies it); no statement takes it as a hypothesis. DLG write
  `ψ(λ) = (drift)λ + βλ² + ∫(e^{−λr} − 1 + λr)π(dr)` with a drift coefficient that they call `α`;
  here it and `β` are `0`, and `α` is always the index.
- **Supremum, drawdown, zeros.** `S = Cadlag.runningSup x` (SkorokhodSpace §3.1). The drawdown is
  `S − x` and its zero set is `Z = {u | S_u = x_u}`, which contains `0`. An *excursion interval*, or
  gap, is a maximal open interval of `[0, ∞) ∖ Z`, with left end `g`, right end `d` and length
  `d − g`. The last zero before `u` is `g_u = max(Z ∩ [0, u])`, and the *age* at `u` is `u − g_u`.
- **Infimum and first passage.** `I = runningInf x` and `T_r = firstPassageBelow r x`, the first time
  `x < −r` (SpectrallyPositiveLevyProcesses §2.1).
- **Filtration.** Stopping times refer to the right-continuous hull `F₊` of the canonical filtration
  of `D`, which keeps the adaptedness of `coord` and the independence of increments
  (SpectrallyPositiveLevyProcesses §2.1) and so meets the hypotheses of LevyProcesses §5.1. Borel is
  not adapted ("no negative jump ever" is in no `F_t`), so a time defined through the zero set is
  replaced by a *stopping surrogate* (§1.3): an `F₊`-stopping time on every path, equal to the
  intended time on paths without negative jumps, hence almost surely.
- **Two reflections, two local times.** The local time of `X − I` at `0` is `−I`, with excursion
  measure `N` (SpectrallyPositiveLevyProcesses §§3.3, 4.2, where it is written `n`;
  `IsExcursionMeasure Q N`), `N(1 − e^{−qζ}) = q^{1/α}`, `ζ` the lifetime. A *Markov local time* of
  `S − X` (§2.1) is fixed only up to a constant factor. The *local time* `L` (§3.2) is the one
  normalized by its occupation approximation, equivalently by DLG's (1.2), equivalently by the
  ladder-height exponent `λ^{α−1}` (DLG, Lemmas 1.1.1–1.1.3; D03, p. 1003); `N*` is its excursion
  measure. `A_z = inf{t | z < L_t}` is the inverse local time and `A_{z−}` its left limit. `L` is
  determined only almost surely, so wherever it is read on a stopped or reversed path the statements
  use its prefix functionals (§3.2), and its inverse is a stopping time only through them (§2.2).
  A bare `IsSupLocalTime Q L` need not be Borel, so it is not itself a Markov local time; items for
  it go through the Borel version `L̂` of `exists_isSupLocalTime`, indistinguishable from `L`
  (`IsSupLocalTime.ae_eq`) and Markov (`IsSupLocalTime.isSupMarkovLocalTime`). Their point measures
  agree almost surely, so an `N*` qualifying for `L` is pinned by the mean measure on a unit strip,
  and restart clauses transfer because `restart A_z X` has law `Q` (§2.2).
- **Excursions below the supremum.** The excursion at local time `z` is
  `ω_z(s) = X_{(A_{z−}+s)∧A_z} − X_{A_{z−}}`. Its duration `σ = freezeTime ω` is the time from which it
  is constant; it is negative on `(0, σ)` and `ω_σ ≥ 0` (§2.3). When `ω_σ > 0`, the final jump
  `Δω_σ` crosses the old supremum and `ω_σ` is the overshoot above it. `Cadlag.jumpSize` is a distance, an absolute value;
  the jumps it measures here (`lintegral_terminalJump`, `recordJumpCount`) are positive, so it is the jump itself. SpectrallyPositiveLevyProcesses'
  `lifetime`, the last time a path is not `0`, is the duration only for its own excursions.
- **Time reversal.** `reverseAt t x` is `s ↦ x_t − x_{(t−s)−}` for `s < t`, frozen at `x_t` from `t`
  on (DLG, p. 20); left limits are Mathlib's `Function.leftLim`, with `x(0−) = x(0)`.
- **The case `α = 2` (Checks only).** `ψ(λ) = λ²` gives `X = √2 B`, `B` standard Brownian motion.
  Then `X` is continuous, excursions below the supremum have no final jump, and the normalized local
  time is `S` itself (D03, Remark 3.1, p. 1003).
- **Junk values.** Real division by `0` is `0`; `ENNReal.toReal ⊤ = 0` and `ENNReal.toNNReal ⊤ = 0`,
  so an infinite `A_z` reads as `0`; the `Set.ncard` of an infinite set is `0`; `freezeTime` of a path
  that is never constant is `⊤`; `Cadlag.ofFun` returns a constant path on non-càdlàg input;
  `Measure.map f` is `0` when `f` is not almost everywhere measurable, so `map_reverseAt` gives only
  that, and `measurable_reverseAt` states the joint Borel measurability. The statements use none of
  these values on the inputs their hypotheses allow.

## Layer 1: a Lévy path, its jumps and the zeros of its drawdown

### 1.1 Time reversal

Define `reverseAt`. Prove `measurable_reverseAt`: `(t, x) ↦ reverseAt t x` is Borel. Prove
`map_reverseAt`: for every Lévy process on `D` (`LevyProcesses.IsLevyProcess coord Q`),
`reverseAt t` maps `Q` to the law of the path stopped at `t`; it gives only almost everywhere
measurability (Conventions), and §4.3's Fubini argument uses the first. (DLG, p. 20.) Proved here:

1. *Measurability.* For every `(t, x)` the defining function is càdlàg (right-continuity in `s` is
   left-continuity of `u ↦ x_{u−}`; Checks), so the evaluation of `reverseAt t x` at `s` is
   `x_t − x_{(t−s)−}` for `s < t` and `x_t` after. `(t, x) ↦ x_t` is
   jointly Borel (`Cadlag.measurable_eval₂`), and `x_{u−} = lim_n x_{(u−1/n)⁺}` for `u > 0`, so each
   evaluation is jointly Borel, and so is the path map, the σ-algebra being generated by
   evaluations (SkorokhodSpace §1.4).
2. *Finite-dimensional laws.* `x(0) = 0` almost surely, and a Lévy process has no fixed jump time
   (continuity in probability), so for `0 ≤ s_1 < ⋯ < s_k < t` the values `x_t − x_{(t−s_i)−}` agree
   almost surely with `x_t − x_{t−s_i}`, sums of the increments of `x` over the reflected grid. By
   independence and stationarity of increments, with the terminal coordinate `x_t` (the sum of all
   increments over the reflected grid), they have the joint law of `(x_{s_1}, …, x_{s_k}, x_t)`. Both
   paths equal that terminal coordinate from `t` on, and finite-dimensional laws determine the law
   (`Cadlag.measure_ext_of_eval`).

**Checks.**

- `x(s) = −s`: `reverseAt t x` is `s ↦ −s` up to `t`, then `−t`: a drift is its own reversal.
- `x = 1_{[1,∞)}`, `t = 2`: `x((2 − s)−) = 1` for `s < 1` and `0` for `s ≥ 1`, so the reversal is
  `1_{[1,∞)}`, right-continuous. With `x(2 − s)` in place of the left limit it would be `1_{(1,∞)}`,
  which is not càdlàg.

*Needs:* LevyProcesses §1.1 (`IsLevyProcess`); SkorokhodSpace §1.1 (`Cadlag.ofFun`), §1.4
(`Cadlag.measurable_eval₂`, `Cadlag.measure_ext_of_eval`), §1.5 (`Cadlag.stop`).

### 1.2 The jumps of a Lévy path

Define `jumpPointMeasure x = ∑ δ_{(s, Δx_s)}` over the jump times `s` of `x`. Prove
`measurable_jumpPointMeasure`: it is a Borel function of the path. Prove the **compensation
formula** `lintegral_jumpPointMeasure`: for every Lévy process on `D` whose `X_1` has a triplet with
Lévy measure `ν`, and measurable `G ≥ 0` of a time, a path and a jump,
`E ∑_s G(s, stopBefore s X, ΔX_s) = E ∫_0^∞ ds ∫ ν(dr) G(s, stopBefore s X, r)`: the jumps of `X`
have compensator `ds ⊗ ν`. For the stable `X`, `ν = π` (SpectrallyPositiveLevyProcesses §1.4).

(K14, Theorem 4.4, (4.7), p. 99, from the Poisson random measure of the jumps; DLG, p. 22, uses it
under `N*` "by a predictable projection".) Proved here, without the Lévy–Itô decomposition, which no
supplier states:

1. *Measurability.* The jumps larger than `1/m` before time `n` are finitely many
   (`Cadlag.finite_setOf_jumpSize_gt`); the first of them is Borel in the path, since
   `{first such jump ≤ t} = {Cadlag.maxJump x t > 1/m}` (`Cadlag.measurable_maxJump`), and so are the
   next ones and the jump sizes, limits of evaluations. So `jumpPointMeasure` is a countable sum of
   Borel Dirac masses.
2. *One window.* Fix `a < b`, a bounded `F_a`-measurable `Z ≥ 0` and a bounded continuous `f ≥ 0`
   vanishing on `(−ε, ε)`. On every càdlàg path, `∑_k f(x_{t_k} − x_{t_{k−1}})` over the grid
   `t_k = a + k(b − a)/n` tends to `∑_{a<s≤b} f(Δx_s)`: the finitely many jumps of size `≥ ε/2` in
   `[a, b]` eventually lie in distinct cells, whose increments tend to these jumps, and the
   increments over the other cells are eventually smaller than `ε`.
3. *Means.* LevyProcesses §5.1 at the fixed times `t_k`, for the canonical filtration, gives
   `E[Z ∑_k f(…)] = E[Z] · n E f(X_{(b−a)/n})`, which tends to `E[Z](b − a)∫ f dν` by
   LevyProcesses §2.1. The number of cells with an increment of size `≥ ε` is binomial with bounded
   mean (LevyProcesses §2.1, with a continuous `g ≥ 1{|x| ≥ ε}` vanishing near `0`), hence bounded
   in `L²`, so the sums are uniformly integrable and `E[Z ∑_{a<s≤b} f(ΔX_s)] = E[Z](b − a)∫ f dν`.
4. *Monotone class.* The products `1_{(a,b]}(s)Z f(r)` generate the product of the predictable
   σ-algebra with the Borel sets of `ℝ ∖ {0}`. Each evaluation of `stopBefore s x` is adapted and
   left-continuous in `s`, so `G(s, stopBefore s X, r)` is measurable for it (SkorokhodSpace §1.4);
   a monotone class argument and monotone convergence conclude.

**Checks.**

- Poisson process of rate `λ` (`ν = λδ_1`), `G = 1_{(0,t]}(s)`: both sides are `λt`.
- Negative control for step 2: for Brownian motion (`ν = 0`) both sides vanish, while
  `∑_k f(x_{t_k} − x_{t_{k−1}})` with `f(r) = r²`, which does not vanish near `0`, tends to `b − a`.

*Needs:* LevyProcesses §1.1, §2.1, §5.1; SpectrallyPositiveLevyProcesses §1.4 (`π`, prose), §4.2
(`stopBefore`); SkorokhodSpace §1.1 (`Cadlag.finite_setOf_jumpSize_gt`), §1.4, §3.1
(`Cadlag.measurable_maxJump`).

### 1.3 The zero set of the drawdown

Prove, for paths without negative jumps (`x(u−) ≤ x(u)` for every `u`):

- `isClosed_setOf_runningSup_eq`: the zero set `Z` of `S − x` is closed;
- `exists_measurableSet_stop_iff_exists_runningSup_eq`, the **zero tests on the stopped prefix**:
  for `r, r'` there is one Borel `B` such that, on every path without negative jumps, `Z` meets
  `[r, r']` iff `Cadlag.stop r' x ∈ B`.

Prove `ae_supZeroSet`: almost surely `Z` is Lebesgue-null, and `X_{u−} = S_{u−}` forces
`X_u = X_{u−}`: no jump of `X` starts from the supremum.

(DLG, p. 20, the jumps.) Proved here:

1. *Lower semicontinuity.* `S − x ≥ 0` is right-continuous, and its left limit at every `u` is at
   least its value: if `x_u ≤ S_{u−}` the drawdown moves by `−Δx_u ≤ 0`, and otherwise it drops to
   `0`. So `S − x` is lower semicontinuous and `Z = {S − x ≤ 0}` is closed.
2. *Zero tests.* For `r ≤ r'`, `B` asks that the infimum of `S − y` over the rational times of
   `[r, r')` and `r'` be `0`; for `r > r'`, `[r, r']` is empty and `B = ∅` (testing `r'` alone would
   answer wrongly). This is a countable infimum of Borel evaluations (SkorokhodSpace §§1.4, 3.1), the same for `x` and
   `Cadlag.stop r' x`. By right-continuity it is the infimum over `[r, r']`, attained when `x` has no
   negative jump (step 1). A closed zero set need not contain a rational time, so rational
   evaluations alone would not do (Checks). On a path with a negative jump the test can pass while
   `Z` misses `[r, r']` (Checks), and the paths without negative jumps form no `F_t`-event; so the
   routes read zeros only through the test, which is exact almost surely
   (`IsSpectrallyPositive`, SpectrallyPositiveLevyProcesses §1.1).
3. *Stopping surrogates.* For an `F₊`-stopping time `τ`, let `τ'` be the first `u ≥ τ` at which the
   infimum of `S − x` over `[τ, u]` vanishes. `{τ' ≤ t}` is `{τ ≤ t}` intersected with the vanishing
   of the *infimum* of `(S − x)_{τ∧t}`, of `S − x` at the rational times of `(τ ∧ t, t)` and at `t`
   (a rational minimum need not be attained; Checks). `τ ∧ t` and the stopped evaluation at `τ ∧ t`
   are `F₊,t`-measurable, so this is an `F₊,t`-event on every path, not in general an `F_t`-event
   (`τ` itself may look past `t`). When `x` has no negative jump, `τ'` is the first zero at or after `τ`.
   Likewise every time used below (strict-age debuts, iterated returns, the hits of §2.4) is defined
   by such countable tests, so it is an `F₊`-stopping time on every path and the intended time on
   paths without negative jumps.
4. *The zero set is null.* For `t > 0`, `S_t − X_t` has the law of `−I_t` (§1.1), and `I_t < 0`
   almost surely, since `T_0 = 0` (SpectrallyPositiveLevyProcesses §2.4,
   `IsSpectrallyPositive.regular`); Fubini gives the null occupation.
5. *No jump from the supremum.* For `δ > 0`, §1.2 with the test `1{X_{u−} = S_{u−}, r > δ}` gives
   `E #{u ≤ t | X_{u−} = S_{u−}, ΔX_u > δ} = π(δ, ∞) E Leb{u ≤ t | X_u = S_u} = 0`; take the union
   over `δ = 1/n` (DLG, p. 20).

**Checks.**

- `x(s) = −min(s, |s − √2|)` on `[0, 2]`: `S = 0` there and `Z ∩ [1, 2] = {√2}`. `S − x` is positive at
  every rational time of `[1, 2]`, but its infimum over them is `0`: the test needs the infimum.
- Negative control for closedness: `x(s) = s − 2·1_{[1,∞)}(s)` has a negative jump at `1`; `Z`
  contains `[0, 1)` but not `1`, where `S − x = 2`, so `Z` is not closed.
- Negative control for the test on a path with a negative jump: `x(s) = 1 − |s − 1|` on `[0, 2)`,
  `s − 2` on `[2, 3)` and `−1` from `3` on. On `[2, 3]`, `S = 1` and `S − x = 3 − s` on `[2, 3)` has
  infimum `0`, not attained since `S − x = 2` at `3`: the test passes while `Z` misses `[2, 3]`.
- Negative control for step 4: for `x(s) = s`, `{x = I} = {0}` is null while `Z` is everything.

*Needs:* §1.1, §1.2; SpectrallyPositiveLevyProcesses §1.1 (`IsSpectrallyPositive`), §2.1
(`runningInf`, `firstPassageBelow`), §2.4 (`IsSpectrallyPositive.regular`); SkorokhodSpace §1.4,
§1.5 (`Cadlag.stop`), §3.1 (`Cadlag.runningSup`).

### Dependencies

Layer 1 uses LevyProcesses §§1.1, 2.1, 5.1, SkorokhodSpace §§1.1, 1.4, 1.5, 3.1 and
SpectrallyPositiveLevyProcesses §§1.1, 1.4, 2.1, 2.4, 4.2. Inside the layer, §1.2 uses no earlier
item and §1.3 uses §§1.1–1.2.

## Layer 2: a Markov local time and the marked excursions

### 2.1 A Markov local time by counting excursion intervals

For continuous `ℓ` define `supInverse ℓ z = A_z = inf{t | z < ℓ(t)}`, SkorokhodSpace §3.2's
`Cadlag.firstPassage z` of `ℓ` read as a path (`Cadlag.ofContinuous`, its §1.2), and its left limit
`supInverseLeft ℓ z = A_{z−}`. Define `IsSupMarkovLocalTime Q L` for `L : Cadlag ℝ → C(ℝ≥0, ℝ)`:

- `L` is Borel, and `L x 0 = 0` and `L x` is nondecreasing for every path;
- for each `t`, `L_t = G(Cadlag.stop t x)` almost surely for a Borel `G` (a *prefix version*);
- almost surely, for all `s < t`, `L_s < L_t` iff `Z` meets `(s, t)`;
- for each `z ≥ 0`, almost surely `A_z < ∞` and `L_{A_z+s} = z + L(restart A_z x)_s` for every `s`.

The predicate leaves a constant factor free; §3.2 fixes it. Define `supGapCount a x t = N_a(t)`,
B96's count of the zeros `g < t` with no zero in `(g, g + a]`. When `Z` is closed (no negative jump,
§1.3), these are the left ends of the gaps longer than `a`; otherwise a gap's left end may lie
outside `Z` and go uncounted. Prove
`exists_tendsto_supGapCount`, **the local time by counting**: for some Markov local time `L` and some
`γ > 0`, almost surely `a^γ N_a(t) → L_t` as `a ↓ 0`, for every `t` at once. Its first part is
**existence** (`exists_isSupMarkovLocalTime`, proved from it in `Suggested.lean`).

(DLG, §1.1.2, pp. 20–21: `X − S` is strong Markov with `0` regular for itself, and `L` is its Markov
local time, up to a constant. B96, §IV.2, Lemmas IV.1–IV.3 and Theorem IV.4, constructs the local
time at a regular instantaneous point of a Markov process by counting excursion intervals, with the
Markov property at their right ends only.) Proved here, by B96's construction with the path of `X`
regenerating where B96 restarts its Markov process. Every step is a proof step of this item; B96 is
the locator, not a supplier.

1. *Regeneration at zeros.* At an almost surely finite `F₊`-stopping time `T` with `S_T = X_T`,
   `(S − X)_{T+·} = S' − X'` for `X' = restart T x` on every path (`reflected_add` for `negPath x`,
   SpectrallyPositiveLevyProcesses §3.2), and `X'` is independent of `F₊_T` with law `Q`
   (LevyProcesses §5.1). The whole increment path regenerates, not only the drawdown.
2. *Regularity and recurrence.* `X` takes positive values at arbitrarily small times
   (`IsSpectrallyPositive.regular`, unbounded variation as `∫_{(0,1]} r π(dr) = ∞`), so `Z`
   accumulates at `0`, and `S_t > X_t` almost surely at each `t > 0` (§1.3): `0` is regular and
   instantaneous. By scaling (`IsStableSpectrallyPositive.map_scale`, read on `D` through
   SkorokhodSpace §1.4) `sup X` has the law of `c^{1/α} sup X` for every `c > 0`; it is positive, so
   it is infinite. Hence the first zero after a finite stopping time `τ` is finite, and almost surely
   equal to its stopping surrogate (§1.3, step 3).
3. *Ends of long gaps.* For `a > 0` let `d_n(a)`, `g_n(a)` and `ℓ_n(a)` be the right end, left end
   and length of the `n`-th gap longer than `a`, in the natural order (`∞`, `∞`, `0` if there is
   none). The strict-age debut `inf{u | the age at u exceeds a}` is the infimum `g_1(a) + a`, not a
   time of age `> a`; it lies inside the first gap longer than `a`, so the next zero is `d_1(a)`.
   Its surrogate is `inf{r ∈ ℚ | r ≥ a, Z misses [r − a, r]}`, the zero test of §1.3 read on
   `Cadlag.stop r x`; after `d_{n−1}(a)` add `r > d_{n−1}(a)`. By induction through step 1, every
   `d_n(a)` agrees almost surely with an `F₊`-stopping time.
4. *Long gaps.* B96 fixes a threshold `c` such that a gap longer than `c` exists with positive
   probability. Here every `c > 0` qualifies, with probability one. Under the scaling of step 2,
   gaps scale with time, so the probability `p(c)` that some gap is longer than `c` does not depend
   on `c`; as `c ↓ 0` these events increase to the event that some gap exists, which contains
   `{S_1 > X_1}`, of probability one. So `p(c) = 1` for every `c`, and every gap is bounded since `Z`
   is unbounded (step 2). Repeated trials at the `d_n(a)`, where the path starts afresh (step 1),
   make every `d_n(a)` finite. Fix `c = 1`. For `a < c`, `Q(ℓ_1(a) > c) > 0`: otherwise every `d_n(a)`
   would precede `g_1(c) < ∞`, whereas `d_n(a) ≥ na`.
5. *The normalizer* (B96, (1) of chapter IV, and Lemma IV.1). Put `Π(a) = 1/Q(ℓ_1(a) > c)` for
   `a ≤ c` and `Π(a) = Q(ℓ_1(c) > a)` for `a > c`. Step 1 at `d_1(b)` gives
   `Q(ℓ_1(b) > a) = Π(a)/Π(b)` for `b ≤ a`. `Π(a) → ∞` as `a ↓ 0`: otherwise, with positive
   probability, `ℓ_1(a) > c` for arbitrarily small `a`, while `g_1(a) → 0` (gaps accumulate at `0`),
   so `g_1(c) = 0`, against step 2. *It is a power:* by scaling, `Π(a)/Π(b) = Q(ℓ_1(b) > a)` depends
   only on `a/b`, so `Π` is multiplicative, positive and nonincreasing, hence `Π(a) = a^{−γ}`, and
   `γ > 0` since `Π → ∞`.
6. *Geometric thinning* (Lemma IV.2). For `b < a`, the number of gaps longer than `b` completed
   before `g_1(a)` has `Q(· ≥ k) = (1 − Π(a)/Π(b))^k`, and it is independent of `ℓ_1(a)` and of the
   path after `d_1(a)`: step 1 at the successive `d_n(b)`.
7. *The martingale along a fixed sequence* (Lemma IV.3). Let `N_a(t)` be B96's count, `d = d_1(u)`
   for some `u > 0`, and `a_k ↓ 0` a fixed sequence below `u`. For `b < a < u`, the ordered list of
   the lengths `ℓ_k(a)` of the gaps longer than `a` completed by `d`, *including its size*
   `N_a(d)`, generates a σ-algebra `𝓛_a ⊆ 𝓛_b` (filtering the finer list recovers it). Given
   `𝓛_a`, step 6 between successive `d_k(a)` makes `N_b(d)` a sum of `N_a(d)` independent copies of
   one (the long gap) plus a geometric variable, so `E[N_b(d) | 𝓛_a] = N_a(d)Π(b)/Π(a)`, and
   `N_{a_k}(d)/Π(a_k)` is a martingale for `(𝓛_{a_k})_k`. `N_a(d)` is geometric on `{1, 2, …}` with
   success probability `p = Π(u)/Π(a)`, so `E[(N_a(d)/Π(a))²] = (2 − p)/Π(u)² ≤ 2/Π(u)²`: bounded
   in `L²`, it converges almost surely (Mathlib's `Submartingale.ae_tendsto_limitProcess`) and in
   `L¹`, to an exponential limit of parameter `Π(u)`, independent of `ℓ_1(u)` (step 6). This is a
   limit along the fixed sequence only, not yet almost surely as `a ↓ 0` (step 9).
8. *Countably many endpoints.* Take `a_k = 1/k`, `k > 1/u`. Step 7 and step 1 at the `d_j(u)`,
   rational `u > 0`, give almost surely the convergence of `N_{1/k}(t)/Π(1/k)` at every right end `t`
   of a gap: countably many random times, indexed by `(u, j)`.
9. *The continuous extension and every threshold* (proof of Theorem IV.4). Given
   `N_a(d_1(c)) = n`, the increments of the limit between successive `d_k(a)`, `k ≤ n`, are
   independent exponential of parameter `Π(a)` (steps 6–7), and `N_a(d_1(c))` is geometric with
   success probability `p = Π(c)/Π(a)`. So all are at most `η` with probability
   `p(1 − h)/(p + (1 − p)h)`, `h = e^{−ηΠ(a)}`, which tends to `1` as `a ↓ 0`. For countably many
   `η` and each block `[d_{k−1}(c), d_k(c)]` (step 1), the limit therefore leaves no gap in its
   range over the right ends, a mesh in clock values: it has a unique continuous nondecreasing
   extension, and `N_{1/k}(s)/Π(1/k)`, squeezed between its values at the right ends around `s`,
   converges to it at every `s`. For `1/(k+1) ≤ a ≤ 1/k`, `N_{1/k} ≤ N_a ≤ N_{1/(k+1)}`, `Π(1/k) ≤ Π(a) ≤ Π(1/(k+1))`
   and `Π(1/(k+1))/Π(1/k) = (1 + 1/k)^γ → 1` (step 5): so `a^γ N_a(s) = N_a(s)/Π(a)` converges as
   `a ↓ 0`, at every `s`, which is the convergence of `exists_tendsto_supGapCount`.
10. *Adapted counts.* `N_a(t)` counts the gap straddling `t` when its total length exceeds `a`, which
    `Cadlag.stop t x` does not tell (Checks). Let `N'_a(t)` count the *distinct* gaps containing a
    rational witness `r`, `a ≤ r < t`, with no zero in `[r − a, r]`; witnesses `r < r'` lie in
    different gaps iff `Z` meets `[r, r']`. So `{N'_a(t) ≥ k}` is a countable union over witnesses
    `r_1 < ⋯ < r_k` of zero tests (§1.3) on `Cadlag.stop t x`: a Borel count, exact almost surely.
    Only the current gap can differ, so `N_a(t) − 1 ≤ N'_a(t) ≤ N_a(t)`, with the same limit.
11. *Support* (Theorem IV.4 (iii)). If `Z` misses `(s, t)`, then `N_a(t) − N_a(s) ≤ 1`, and the limit
    is constant on `[s, t]`. Conversely the limit at a time `v > 0` is positive almost surely, since
    `d_1(a) < v` with probability tending to `1` as `a ↓ 0` (step 2) and the limit at `d_1(a)` is
    exponential (step 7). Step 1 at the surrogate of the first zero after a rational `s` then gives
    `L_s < L_t` whenever `Z` meets `(s, t)`, for rational `s < t`, hence for all `s < t`.
12. *The version.* Fix `a_k = 2^{−k}`. Let `L` be the limit of `N'_{a_k}(t)/Π(a_k)` on the Borel set
    of paths where the limits at rational times exist and extend as in step 9, and `0` elsewhere: it
    is Borel, `0` at `0` and nondecreasing on every path. At each `t`, `G_t = limsup_k
    N'_{a_k}(t)/Π(a_k)` is a Borel function of `Cadlag.stop t x` equal to `L_t` almost surely. The
    increments of `L` over the successive `[d_{n−1}(c), d_n(c)]` are independent, identically
    distributed and positive (steps 1, 7), so `L_∞ = ∞` and every `A_z` is finite.
13. *Additivity at `A_z`, on the good sets of both paths.* `A_z` is a zero (support clause and
    right-continuity), and the counts are additive at zeros: `N'_a(T + s)(x) = N'_a(T)(x) +
    N'_a(s)(restart T x)` for `T ∈ Z`. The limit passes to `L` only where both `x` and
    `restart A_z x` lie in the good set of step 12, and `A_z` need not be a stopping time. So first
    build the rational stopping surrogate `Ã_z = inf{r ∈ ℚ | G_r(Cadlag.stop r x) > z}`: since
    `{Ã_z < t} = ⋃_{r<t} {G_r(Cadlag.stop r x) > z} ∈ F_t`, it is an `F₊`-stopping time, finite and
    equal to `A_z` almost surely as `L` is continuous. `restart Ã_z X` has law `Q` (step 1), so it
    lies in the good set almost surely; on the intersection of the two good sets with
    `{Ã_z = A_z}`, `L_{A_z+s} = z + L(restart A_z x)_s` for every `s`.

**Checks.**

- `L_t = t` satisfies every clause but the support one (`A_z = z`). If `L` satisfies them all, so
  does `2L`: the constant is free.
- `α = 2`: `X = √2 B` is continuous, so `S = X` at the first passage `A_z` above `z`. The continuous
  version, `L x = S` on continuous paths with `x(0) = 0` and `L x = 0` elsewhere, satisfies every
  clause; `S` itself does not on the whole carrier (`x ≡ 1` gives `S_0 = 1`).
- Negative control for step 10: let `x(s) = −(s − 1)⁺` for `s ≤ 3` and `s − 5` after, with the gap
  `(1, 5)`, and `y(s) = −(s − 1)⁺` for `s ≤ 3/2` and `(5/3)(s − 9/5)` after, with the gap `(1, 9/5)`.
  They agree on `[0, 3/2]`, yet B96's count `N_1(3/2)` is `1` for `x` and `0` for `y`: it is not a
  function of `Cadlag.stop (3/2)`. The age count `N'_1(3/2)` is `0` for both.
- Negative control for the witnesses: two rationals in one long gap pass the age test, and counting
  witnesses instead of gaps would make `N'_a(t)` infinite.
- `γ = 1 − 1/α` (§3.2, Checks); at `α = 2`, `a^{1/2} N_a(t) → L_t/√π`.

*Needs:* §1.3; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §1.4
(`IsStableSpectrallyPositive.map_scale`), §2.1 (`negPath`, `F₊`), §2.4
(`IsSpectrallyPositive.regular`), §3.2 (`reflected_add`, `restart`); SkorokhodSpace §1.2
(`Cadlag.ofContinuous`), §1.4, §1.5, §3.1, §3.2 (`Cadlag.firstPassage`); Mathlib
`Submartingale.ae_tendsto_limitProcess`.

### 2.2 Regeneration at the inverse local time and the ladder law

For a Markov local time `L` (§2.1) prove **regeneration**
(`IsSupMarkovLocalTime.lintegral_stop_mul_restart`): for `z ≥ 0`, `restart A_z X` is independent of
`Cadlag.stop A_z X` and has law `Q`. Prove **the ladder law** (`IsSupMarkovLocalTime.exists_ladder`):
for some `κ°` and all `z, q, λ ≥ 0`, `E exp(−qA_z − λS_{A_z}) = exp(−zκ°(q, λ))`.

(B96, (4) of chapter IV and the Markov property after it, for B96's local time.) Proved here:

1. *A stopping time.* An arbitrary version of `L` need not make `A_z` a stopping time. With the Borel
   prefix versions `G_r` at rational `r`, `Ã_z = inf{r ∈ ℚ | G_r(Cadlag.stop r x) > z}` has
   `{Ã_z < t} = ⋃_{r<t} {G_r(Cadlag.stop r x) > z} ∈ F_t`: an `F₊`-stopping time, equal to `A_z`
   almost surely as `L` is continuous, and finite by the restart clause.
2. *Regeneration.* LevyProcesses §5.1 at `Ã_z`: `restart Ã_z X` is independent of `F₊_{Ã_z}`, which
   contains `Cadlag.stop Ã_z X`, and has law `Q`; both statements transfer to `A_z`.
3. *The ladder law.* `S = X` at `A_z` (support clause, right-continuity), so by the restart clause
   `A_{z+y} = A_z + A'_y` and `S_{A_{z+y}} = S_{A_z} + S'_{A'_y}` for the restarted path. By step 2,
   `z ↦ E exp(−qA_z − λS_{A_z})` is multiplicative, right-continuous and positive, with value `1` at
   `0` (`A_0 = 0`, as `Z` accumulates at `0`).

*Needs:* §2.1; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §2.1 (`F₊`), §3.2 (`restart`);
SkorokhodSpace §1.5, §3.1.

### 2.3 The marked excursions below the supremum

Define the excursion below the supremum at local time `z`, with its final jump,
`supExcursionAt ℓ z x = (x_{(A_{z−}+s)∧A_z} − x_{A_{z−}})_s`; the point measure
`supExcursionPointMeasure L x = ∑ δ_{(z, ω_z)}` over the `z > 0` with `A_{z−} < A_z < ∞`; the duration
`freezeTime ω = σ(ω) = inf{t | ω is constant on [t, ∞)}`; and `IsSupExcursionMeasure Q L N*`: `N*` is
σ-finite and the point measure is a Poisson random measure of intensity `Leb|_{(0,∞)} ⊗ N*`
(SpatialPointProcessFoundations §5.1, which requires the random measure to be measurable). For a
Markov local time `L` (§2.1) prove:

- `measurable_freezeTime`: `σ` is Borel;
- **the excursions** (`IsSupMarkovLocalTime.ae_supExcursionAt`): almost surely, for every `z > 0` with
  `A_{z−} < A_z < ∞`, `ω_z` is negative on `(0, A_z − A_{z−})` and nonnegative at `A_z − A_{z−}`, and
  `σ(ω_z) = A_z − A_{z−}`: the duration is the length of the gap;
- **the excursion measure** (`IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`): exactly one
  `N*`;
- **its support** (`IsSupExcursionMeasure.ae_freezeTime`): `N*`-almost every `ω` has `ω(0) = 0`,
  `0 < σ < ∞`, `ω < 0` on `(0, σ)` and `ω_σ ≥ 0`;
- **the compensation formula** (`IsSupExcursionMeasure.lintegral_supExcursionPointMeasure`): for
  measurable `G ≥ 0`, `E ∑_z G(A_{z−}, stopBefore A_{z−} X, ω_z) = E ∫_0^∞ dz ∫ G(A_z,
  stopBefore A_z X, ω) N*(dω)`, the form SpectrallyPositiveLevyProcesses §4.2 states for `X − I`: the
  test reads the whole path before the excursion.

(DLG, p. 21: the excursions kept with their final jump form a Poisson measure of intensity
`dl N*(dω)`, and `ω(0) = 0`, `ω_t = ω_σ ≥ 0` for `t ≥ σ`, `N*`-almost everywhere. B96, Theorem IV.10
and Corollary IV.11, treat the excursions of a Markov process; read on `S − X` they lose the
overshoot, a final jump from depth `d` being a jump to `0` for every jump size `r ≥ d`.) Route (proved
here, as SpectrallyPositiveLevyProcesses §4.2 does at the infimum, with `A_z` in place of first
passage):

1. *Gaps and durations.* The gaps `(A_{z−}, A_z)` are the excursion intervals of `S − X`: `L` is
   continuous, so `A` is strictly increasing, and by the support clause `L` is constant exactly on
   the closures of gaps, with no two gaps adjacent. Their ends are zeros
   (`isClosed_setOf_runningSup_eq`), so `S = X_{A_{z−}}` on the gap: `ω_z < 0` inside it, and
   `ω_z(A_z − A_{z−}) = X_{A_z} − S_{A_{z−}} ≥ 0`. A path negative on `(0, ℓ)`, nonnegative at `ℓ` and
   frozen afterwards has `σ = ℓ`. `{σ ≤ t}` asks `ω(r) = ω(t)` at every rational `r > t`, which is
   Borel (SkorokhodSpace §1.4).
2. *Marked strips.* Choose the prefix versions `G_r`, `r ∈ ℚ`, once, and let
   `Ã_z = inf{r ∈ ℚ | G_r(Cadlag.stop r x) > z}` (§2.2): `F₊`-stopping times, nondecreasing in `z`.
   On the common good set where `G_r(Cadlag.stop r x) = L_r` at every rational `r`, `Ã_z = A_z` for
   all `z` at once. By the restart clause at `A_c = Ã_c`, the marks with local times in
   `(c, c + y]` are, shifted by `c`, those of `restart Ã_c X` in `(0, y]`; by LevyProcesses §5.1 at
   `Ã_c` they are independent of all of `F₊_{Ã_c}`, not only of `Cadlag.stop A_c X`, with a law
   free of `c`. The marks with local times in `(0, c]` are measurable for `F₊_{Ã_c}` completed by
   `Q`-null sets: on the good set the clock on `[0, Ã_c]` is read from the `G_r(Cadlag.stop r x)`,
   `r ≤ Ã_c`, and the marks from its plateaus, terminal values `x(A_z)` included. So disjoint strips
   are independent, with laws depending only on their lengths; they restart on `X`, so the marks
   keep the overshoot.
3. *Measurability.* On every path, a rational `r` lies in a gap of the point measure iff `L_r > 0`
   and `A_{L_r−} < r < A_{L_r} < ∞`, and each such gap contains rationals. Enumerate the rationals
   and keep each one that passes these guards unless an earlier one passes them at the same level
   `L_r`: the point measure is a countable sum of Borel terms on every path, since `L` is Borel and
   nondecreasing on every path (SkorokhodSpace §1.4).
4. *Short strips.* For Borel `A ⊆ {σ > ε}` the number `N_A(z)` of marks in `A` with local times in
   `(0, z]` is finite (disjoint gaps longer than `ε` before `A_z < ∞`, step 1), with unit jumps and
   stationary independent increments (step 2). As SpectrallyPositiveLevyProcesses §4.2 counts its
   excursions: `Q(N_A(h) = 0) = e^{−λh}`, the chance that one of `m` cells of `(0, 1]` carries two
   points tends to `0`, so `Q(N_A(h) ≥ 2) = o(h)`, and `N_A` is a Poisson process
   (MarkovChainsAndRenewal 7.2, StochasticCalculus §0.6) of finite rate `N*(A) = E N_A(1)`; at rate
   `0`, `N_A = 0` almost surely. So `N*` is σ-finite. Over short strips
   the Laplace functional is that of a Poisson random measure, which characterizes it
   (SpatialPointProcessFoundations §5.2); the intensity is the mean measure
   (`IsPoissonRandomMeasure.intensity_eq`), hence unique. By step 1, `N*` gives no mass to the Borel
   set of paths that fail the support statement.
5. *Predictable tests, with the full past.* For `0 < c < d`, `B ∈ F₊_{Ã_c}` and Borel
   `A ⊆ {σ > ε}`, steps 2 and 4 make the number of marks in `A` with local times in `(c, d]`
   independent of `B`, with mean `(d − c)N*(A)`: the formula holds for `1_{(c,d]}(z) 1_B 1_A(ω)`.
   These generate the product of the predictable σ-algebra of `(F₊_{Ã_z})_z` with the Borel sets of
   marks; a monotone class theorem extends the formula to every `G ≥ 0` measurable for it, and
   `ε ↓ 0` removes `{σ > ε}`. The test needs a predictable version valid at *every* `z`, atoms
   included, as the left side sums over atoms (a `dz dQ`-almost everywhere version would not do).
   Along dyadic `y_n ↑ z` with `y_n < z`, on the common good set `Ã_{y_n} = A_{y_n} ↑ A_{z−}`
   strictly, so `x_{s ∧ Ã_{y_n}}` tends to the evaluation of `stopBefore A_{z−} x` at `s` (left
   limits at `A_{z−}`). Each approximant is `F₊_{Ã_{y_n}}`-measurable, so `(A_{z−},
   stopBefore A_{z−} x)` agrees on that set, at every `z`, with a predictable map, evaluations
   generating the σ-algebra (SkorokhodSpace §1.4); hence the test reads the whole path before the
   excursion. On the right, replace `A_{z−}` by `A_z`, equal but for countably many `z`.

**Checks.**

- Negative control for the marks: the excursions of `−(S − X)` all end at `0`; with them (1.3) (§4.1)
  would give `N*(ω_σ > δ) = 0` instead of `δ^{1−α}/Γ(2 − α)`.
- `ω(s) = −s` on `[0, 1)` and `1/2` from `1` on, an excursion ending by a jump with overshoot `1/2`:
  `freezeTime ω = 1`, while SpectrallyPositiveLevyProcesses' `lifetime ω = sup{s | ω(s) ≠ 0}` is `∞`.

*Needs:* §1.3, §2.1, §2.2; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §2.1, §4.2
(`stopBefore`; its route as a model); SpatialPointProcessFoundations §5.1, §5.2;
MarkovChainsAndRenewal 7.2; StochasticCalculus §0.6; SkorokhodSpace §1.4.

### 2.4 The Markov property under `N*`

Define `stoppedAbove y x`, the path `y + x` up to its first passage strictly above `0`
(`Cadlag.firstPassage`, SkorokhodSpace §3.2), constant afterwards. Prove
`IsSupExcursionMeasure.lintegral_stop_mul_shift`: for `t > 0` and measurable `F, G ≥ 0`,
`N*(F(ω stopped at t) G(ω(t + ·)); t < σ) = N*(F(ω stopped at t) E G(stoppedAbove(ω_t, X)); t < σ)`.

(DLG, proof of Lemma 1.1.1, p. 21: under `N*`, `X` is Markov with the kernels of `X` stopped on
reaching `[0, ∞)`; B96, §IV.4, the Markov property after Lemma IV.9, for a Markov process.) Route
(proved here, as SpectrallyPositiveLevyProcesses §4.4 does for `X − I`):

1. If `N*(σ > t) = 0` both sides vanish. Otherwise `N*(σ > t) < ∞` (§2.3), and the first mark with
   `σ > t` has law `N*(· | σ > t)`.
2. Its age reaches `t` at `τ = g + t`, `g` its start: the strict-age debut, an infimum inside the
   gap, where `S_τ > X_τ`. Its surrogate (§1.3) has `{τ < s}` the union over rational `r` with
   `t ≤ r < s` of `{Z misses [r − t, r]}`, a zero test on `Cadlag.stop r x`; the guard `r ≥ t` is
   the natural domain of the window `[r − t, r]`.
3. After `τ` the excursion is `ω_t + X'`, `X' = restart τ X`, until `X'` first reaches `[−ω_t, ∞)`,
   then frozen there. The barrier `−ω_t` is known at `τ`, not from `X'`, so a hit time with that
   random barrier is not a stopping time of `X'`. Fix instead a barrier `y < 0` and let
   `ρ_y = inf{s | sup_{[0,s]} X ≥ −y}`: the compact supremum is a countable one (right-continuity)
   and is attained when `X` has no negative jump, so `ρ_y` is a stopping time of `X` on every path
   and the weak hit almost surely. At `ρ_y`, strong Markov and upward regularity
   (SpectrallyPositiveLevyProcesses §2.4) make `X` exceed `X_{ρ_y} ≥ −y` at once, so for each fixed
   `y`, almost surely, `y + X` stopped weakly at `ρ_y` is `stoppedAbove(y, X)`.
4. *Joint measurability in the barrier.* `Cadlag.measurable_firstPassage` is for a fixed barrier,
   while step 5 inserts the random one `ω_t`, so both stopped paths must be Borel in `(y, x)`
   jointly. By right-continuity, `{(y, x) | ρ_y(x) < s}` is the union over rational `r < s` of
   `{sup_{[0,r]} x ≥ −y}`, the supremum a countable one (SkorokhodSpace §3.1), and
   `{(y, x) | Cadlag.firstPassage (−y) x < s}` that of `{x(r) > −y}`: both times are Borel on
   `ℝ × D`. Each evaluation `y + x(u ∧ ρ_y(x))` of a stopped path is then
   `Cadlag.measurable_eval₂` composed with a Borel map, and the evaluations generate the
   σ-algebra (SkorokhodSpace §1.4). So `H(y, x) = G(y + x stopped weakly at ρ_y(x))` and
   `(y, x) ↦ G(stoppedAbove(y, x))` are Borel on `ℝ × D`.
5. By LevyProcesses §5.1 at `τ`, `X'` is independent of `F₊_τ`, which contains `ω_t` and the
   stopped past, and has law `Q`. The remainder is `H(ω_t, X')`, so by Fubini for the product law
   it may be replaced by `h(ω_t)`, `h(y) = E H(y, X)`, a Borel function of `y`. For each fixed `y`,
   the almost sure agreement of step 3 gives `h(y) = E G(stoppedAbove(y, X))`. No exceptional set
   common to all barriers is needed.

**Checks.**

- Negative control for the strict passage: `x(s) = 1 − |1 − s|`, `y = −1`. An excursion would end at
  `s = 1`, where `y + x` touches `0`; `stoppedAbove (−1) x` goes on below `0`, as `x` never exceeds
  `1`. Upward regularity makes such touching paths `Q`-null.
- `F = G = 1`: both sides are `N*(σ > t)`, finite for `t > 0`.

*Needs:* §1.3, §2.3; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §2.4, §3.2 (`restart`), §4.4;
SkorokhodSpace §1.4 (`Cadlag.measurable_eval₂`), §1.5 (`Cadlag.stop`, `Cadlag.shift`), §3.1, §3.2.

### Dependencies

Layer 2 uses Layer 1, LevyProcesses §5.1, SkorokhodSpace §§1.2, 1.4, 1.5, 3.1, 3.2,
SpatialPointProcessFoundations §§5.1–5.2, MarkovChainsAndRenewal 7.2, StochasticCalculus §0.6 and
SpectrallyPositiveLevyProcesses §§1.4, 2.1, 2.4, 3.2, 4.2, 4.4. Inside the layer, each item uses the
earlier ones.

## Layer 3: the ladder exponent, the normalized local time and the ladder process

### 3.1 The ladder exponent of a Markov local time

Define `ladderExponent α q λ = κ(q, λ) = (q − λ^α)/(q^{1/α} − λ)`, extended by continuity by
`αλ^{α−1}` where `q^{1/α} = λ`. `ladderExponent_zero_right` (`κ(0, λ) = λ^{α−1}` for `λ > 0`) is a
check proved in `Suggested.lean`. For a Markov local time `L°` (§2.1), with inverse `A°` and
excursion measure `N°` (§2.3), prove `IsSupMarkovLocalTime.exists_pos_ladder`: there is `b > 0` with
`E exp(−qA°_z − λS_{A°_z}) = exp(−zbκ(q, λ))` for all `z, q, λ ≥ 0`, and
`N°(∫_0^σ 1_B(ω_s) ds) = bLeb(B)` for Borel `B ⊆ (−∞, 0)`.

(DLG, Lemma 1.1.1, p. 21, is the occupation identity (1.2), its recurrent case by the Chacon–Ornstein
ergodic theorem; DLG, Lemma 1.1.2, p. 22, is the ladder-height exponent `ψ(λ)/λ`, from general
fluctuation theory; B96, Theorem VII.4 (ii), states the exponent of the ladder process of `−X` for a
process with no positive jumps, up to a constant.) The route uses neither the ergodic theorem nor
general Wiener–Hopf theory. Let `κ°` be the ladder exponent of `L°` (§2.2), `e_q` an independent
exponential time of rate `q > 0`, and `b(q) = κ°(q, 0)Φ(q)/q`. `κ°(q, 0) ∈ (0, ∞)`, as
`0 < A°_z < ∞` for `z > 0`. As `Z` is Lebesgue-null (§1.3), `e_q` falls in a gap almost surely, and
the gap lengths are the durations (§2.3).

1. *Occupation.* For Borel `B ⊆ (−∞, 0)`, the compensation formula (§2.3) turns
   `E∫_0^∞ e^{−qt}1_B(X_t − S_t) dt = q^{−1}Q(I_{e_q} ∈ B)` (§1.1) into
   `N°(∫_0^σ e^{−qs}1_B(ω_s) ds)/κ°(q, 0)`. As `−I_{e_q}` is exponential of rate `Φ(q)`
   (SpectrallyPositiveLevyProcesses §2.3, `lintegral_exp_runningInf_reflected`),
   `N°(∫_0^σ e^{−qs}1{−ω_s ∈ dy} ds) = b(q)e^{−Φ(q)y} dy` on `(0, ∞)`.
2. *The excursion straddling `e_q`.* `S` is constant on each gap, and `X` does not jump at its start
   (§1.3), so `S_{A°_{z−}}` is read on `stopBefore A°_{z−} X`. The compensation formula with the test
   `e^{−qA°_{z−} − λS_{A°_{z−}}}(1 − e^{−qσ})` and the ladder law give
   `E e^{−λS_{e_q}} = N°(1 − e^{−qσ})/κ°(q, λ)`, and `λ = 0` gives `N°(1 − e^{−qσ}) = κ°(q, 0)`. By
   §1.1, `S_{e_q}` has the law of `X_{e_q} − I_{e_q}`, independent of `I_{e_q}`
   (SpectrallyPositiveLevyProcesses §2.3), and `E e^{−θX_{e_q}} = q/(q − θ^α)` for `0 ≤ θ < Φ(q)`
   (its §§1.2, 1.4). So `E e^{−λS_{e_q}} = q(Φ(q) − λ)/(Φ(q)(q − λ^α))`, first for `λ < Φ(q)`, then
   for all `λ ≥ 0` by analyticity in `λ`. Hence `κ°(q, λ) = b(q)(q − λ^α)/(Φ(q) − λ)` off the
   diagonal, and `b(q)αλ^{α−1}` on it by continuity of `κ°` in `λ`.
3. *The bracket is constant.* `1 − e^{−u−v} ≤ (1 − e^{−u}) + (1 − e^{−v})` at `u = qA°_z`,
   `v = λS_{A°_z}`, divided by `z ↓ 0`, gives `κ°(0, λ) ≤ κ°(q, λ) ≤ κ°(0, λ) + κ°(q, 0)`. Fix `λ > 0`: at `λ = 0`, `κ°(0, 0) = 0` gives no
   normalization, and `b` is found at any `λ > 0`. As `q ↓ 0`,
   `κ°(q, λ) ↓ κ°(0, λ) ∈ (0, ∞)` (monotone convergence; `S_{A°_z} > 0` by upward regularity) and
   `(q − λ^α)/(Φ(q) − λ) → λ^{α−1}`, so `b = lim_{q↓0} b(q)` exists in `(0, ∞)` and
   `κ°(0, λ) = bλ^{α−1}`. As `λ → ∞` at fixed `q`, `(q − λ^α)/(Φ(q) − λ) ∼ λ^{α−1}` and the bounded
   difference `κ°(q, λ) − κ°(0, λ)` force `b(q) = b`.
4. *Occupation at `q ↓ 0`.* Monotone convergence in step 1 gives
   `N°(∫_0^σ 1{−ω_s ∈ dy} ds) = b dy`.

**Checks.**

- Diagonal: at `α = 3/2`, `q = λ = 1`, `κ = 3/2`, the limit of `(q − 1)/(q^{2/3} − 1)` as `q → 1`. In
  general the diagonal value is `1/Φ'(λ^α) = αλ^{α−1}`. Negative control: the plain quotient gives
  `0/0 = 0` there in Lean, and the ladder law would then claim `E exp(−A_z − J_z) = 1` at `q = λ = 1`
  for `z > 0`, false since `A_z > 0`.
- `b` depends on `L°`: `2L°` halves `κ°`, `N°` and `b`.
- Negative control: the bracket `b(q)` multiplies the straddling and occupation identities alike, so
  neither fixes it alone; the comparison at `q ↓ 0` and at `λ → ∞` does.

*Needs:* §1.1, §1.3, §2.2, §2.3; SpectrallyPositiveLevyProcesses §1.2
(`IsSpectrallyPositive.logLaplace_map_eq`), §1.4, §2.3 (`lintegral_exp_runningInf_reflected`), §2.4
(regularity).

### 3.2 The occupation approximation and the normalized local time

Define `supApprox ε x t = ε⁻¹ Leb{s ∈ [0, t] | S_s − x_s < ε}`, `IsSupLocalTime Q L` for
`L : Cadlag ℝ → C(ℝ≥0, ℝ)` (for every `t`, `supApprox ε · t → L · t` in `Q`-measure as `ε ↓ 0`), and
`IsGoodSequence Q L ε` (`ε_k ↓ 0` strictly, and almost surely `supApprox ε_k x t → L x t` for every
`t` at once). Prove:

- **the normalization** (`IsSupMarkovLocalTime.exists_pos_isSupLocalTime_smul`): for every Markov
  local time `L°` there is `b > 0` with `IsSupLocalTime Q (bL°)`;
- **(1.2)** (`IsSupExcursionMeasure.lintegral_occupation`): for Borel `B ⊆ (−∞, 0)`,
  `N*(∫_0^σ 1_B(ω_s) ds) = Leb(B)`;
- **existence** (`exists_isSupLocalTime`): a Borel `L` with `IsSupLocalTime Q L`, `L x 0 = 0` and
  `L x` nondecreasing for every path, and a good sequence for it;
- **prefix functionals** (`IsSupLocalTime.exists_measurable_stop`): for every `t`,
  `L_t = G(Cadlag.stop t x)` almost surely for a Borel `G`, for any measure;
- **uniqueness** (`IsSupLocalTime.ae_eq`): two such `L` are indistinguishable, for any measure;
- **a Markov local time** (`IsSupLocalTime.isSupMarkovLocalTime`): if `L` is moreover Borel, `0` at
  `0` and nondecreasing on every path, it satisfies §2.1's predicate, so Layer 2 applies to it;
- **the count, normalized** (`IsSupLocalTime.tendsto_supGapCount`): almost surely
  `Γ(1/α) a^{1−1/α} N_a(t) → L_t` as `a ↓ 0`, for every `t` at once, with `N_a = supGapCount a`
  of §2.1. This is §2.1's limit with its power and constant identified.

(DLG, Lemma 1.1.3, p. 23, the occupation limit in `L²`, and (1.6), p. 24, a good sequence. B96,
Proposition IV.5: uniqueness up to a constant, under additivity at every stopping time in `Z`, which
the route does not need.) Route:

1. *The normalized local time.* With `b` from §3.1, `L = bL°` has inverse `A_z = A°_{z/b}` and ladder
   exponent `κ`, and its excursion measure is `N* = N°/b` (its point measure is that of `L°` with the
   local times multiplied by `b`), so (1.2) holds. The compensation formula with the test
   `e^{−qA_{z−}}(1 − e^{−qσ})`, whose sum over the gaps is `E∫_0^∞ qe^{−qt} dt = 1`, gives
   `N*(1 − e^{−qσ}) = κ(q, 0) = q^{1−1/α}`.
2. *The occupation limit* (DLG, Lemma 1.1.3). For `J_ε(z) = ε⁻¹∫_0^{A_z} 1{S − X < ε}`, the
   compensation formula (§2.3) and (1.2) give `E J_ε(z) = z`. The variance of this Poisson functional
   is `zε^{−2}N*((∫_0^σ 1{−ε < ω_s ≤ 0} ds)²)` (SpatialPointProcessFoundations §5.3, Mecke equation),
   and the Markov property under `N*` (§2.4) bounds it by `2zε⁻¹ sup_{−ε<y≤0} f_ε(y)`, where
   `f_ε(y) = E∫_0^τ 1{−ε < y + X_s ≤ 0} ds` and `τ` is the first passage of `y + X` above `0`;
   `f_ε(0) = 0` by upward regularity. For `−ε < y < 0`, use the excursions going *strictly* below
   `y` (`ω_s < y` for some `s`):
   - *Rate.* Before `A_z < ∞`, only finitely many gaps carry one: on each such gap `X` oscillates by
     at least `|y|`, and a càdlàg path on a compact interval has a partition into cells of
     oscillation less than `|y|/2` (SkorokhodSpace §2.3, `Cadlag.tendsto_modulus`), each such gap
     containing a partition point. Their number with local times in `(0, z]` is a Poisson variable of
     mean `zN*(inf ω < y)` (§2.3), and a Poisson count of infinite mean is infinite
     (SpatialPointProcessFoundations §5.1), so `N*(inf ω < y) < ∞`; it is positive by (1.2), as
     `N*(∫_0^σ 1{ω_s < y} ds) = Leb(−∞, y) = ∞`. The first one has law `N*(· | inf ω < y)`.
   - *The debut.* It goes below `y` from `ρ = inf{u | S_u − X_u > −y}`, an `F₊`-stopping time on every
     path (`{ρ < s}` is a union of `{S_r − X_r > −y}` over rational `r < s`). The drawdown has no
     upward jump, so `S_ρ − X_ρ = −y` exactly, and after `ρ` the excursion is `stoppedAbove(y, X')`,
     `X' = restart ρ X` independent of `F₊_ρ` with law `Q` (LevyProcesses §5.1; the weak and the
     strict passage above `0` agree by upward regularity, SpectrallyPositiveLevyProcesses §2.4). An
     exact hit of `y` is never used as a stopping time.
   So `N*(inf ω < y) f_ε(y) ≤ N*(∫_0^σ 1{−ε < ω_s ≤ 0} ds) = ε` and
   `f_ε(y) ≤ ε/N*(inf ω < −ε)` (DLG's (1.5), p. 24, there by the strong Markov property under `N*`).
   These rates increase to `∞` as `ε ↓ 0`: `N*`-almost every `ω` has `σ > 0` and is negative on
   `(0, σ)` (`IsSupExcursionMeasure.ae_freezeTime`), and `N*(σ > 0) ≥ N*(1 − e^{−qσ}) = q^{1−1/α}`
   for every `q` (step 1). So the variance is at most `2z/N*(inf ω < −ε) → 0`: `J_ε(z) → z` in
   `L²`, uniformly for `z` in compacts by monotonicity, and `supApprox ε · t → L_t` in probability at
   each `t`.
3. *Prefix functionals and good sequences.* `supApprox ε x t` reads `Cadlag.stop t x` and is Borel
   (joint measurability of evaluations, SkorokhodSpace §1.4). Along a subsequence converging almost
   surely (Mathlib's `TendstoInMeasure.exists_seq_tendsto_ae`), `G = limsup_k supApprox ε_k · t` is a
   prefix functional, for any measure. Good sequences: (1.6), by monotonicity in `t`, continuity of
   `L` and a diagonal argument.
4. *Uniqueness; every normalized `L` is a Markov local time.* Limits in measure are unique almost
   everywhere (`tendstoInMeasure_ae_unique`), at rational times at once, and continuity does the
   rest. So an `L` with `IsSupLocalTime Q L` is indistinguishable from `bL°`. The clauses of §2.1 for
   `bL°` are almost sure statements, and `restart A_z X` has law `Q` (§2.2), so they pass to `L` once
   it is Borel, `0` at `0` and nondecreasing on every path; the everywhere clauses are why a bare
   `IsSupLocalTime` does not suffice (changing `L` on one null path to `t ↦ −1` keeps it). Steps
   1–2 hold for every Markov local time, which is
   `IsSupMarkovLocalTime.exists_pos_isSupLocalTime_smul`. Applied to the Markov local time of §2.1,
   with step 3, they give `exists_isSupLocalTime`. (1.2) for a bare `L` uses the Borel version.
5. *The normalized count.* By step 4, `L` may be replaced by its Borel version, a Markov local time.
   Off a null set the zero set is closed (§1.3), so `N_a(t)` counts the excursion intervals of length
   `> a` starting before `t`, within one of those with local time `≤ L_t` (the one straddling `t`).
   Their number with local times in `(0, z]` is a Poisson variable of mean `z n(a)`, with
   `n(a) = N*(σ > a) = a^{1/α−1}/Γ(1/α)` (§2.3; the tail of the Bernstein exponent `q^{1−1/α}` of
   step 1), nondecreasing as `a ↓ 0` in the excursion point measure. A Poisson process in the
   parameter `n` satisfies `count/n → z` almost surely as `n → ∞` (strong law along integers,
   monotonicity between them), at rational `z` at once. Read at `z = L_t`, with `L` continuous and
   nondecreasing and the count monotone in `z`, this gives the limit for every `t` at once.

**Checks.**

- `α = 2`: for `X = √2 B`, `ε⁻¹∫_0^t 1{S − X < ε} = ε⁻¹∫_0^t 1{S^B − B < ε/√2} → √2 S^B_t = S_t`,
  using `(S^B − B, S^B) ≐ (|B|, ℓ^0(B))` and the occupation density `2ℓ^0` of `|B|` at `0+`: `L = S`,
  as D03, Remark 3.1, states. With the local time `2S`, `J_z = z/2` and `κ(0, λ) = λ/2 ≠ λ^{α−1}`.
- For `L`, the occupation identity with the factor `e^{−qs}` reads
  `N*(∫_0^σ e^{−qs}1{−ω_s ∈ dy} ds) = e^{−Φ(q)y} dy`; integrated over `y > 0` it gives
  `N*((1 − e^{−qσ})/q) = 1/Φ(q) = q^{−1/α}`, which is `κ(q, 0)/q`, as step 1 says.
- B96's construction (§2.1) with `c = 1`: the gaps longer than `a` occur at rate
  `N*(σ > a) = a^{1/α−1}/Γ(1/α)` per unit of `L`, the tail whose Bernstein exponent is
  `N*(1 − e^{−qσ}) = q^{1−1/α}` (step 1). So `Π(a) = N*(σ > a)/N*(σ > 1) = a^{1/α−1}`, the power
  `γ` of `exists_tendsto_supGapCount` is `1 − 1/α`, B96's local time is `L° = L/Γ(1/α)`, and
  `b = Γ(1/α)`; at `α = 2`, `b = √π ≈ 1.7725`. This is `IsSupLocalTime.tendsto_supGapCount`.

*Needs:* §§1.3, 2.1–2.4, 3.1; LevyProcesses §5.1 (`IsLevyProcessInLaw.strongMarkov`);
SpectrallyPositiveLevyProcesses §1.4 (`IsStableSpectrallyPositive`, `coord`), §2.1, §2.4
(regularity); SpatialPointProcessFoundations §5.1, §5.3; SkorokhodSpace §1.4, §1.5, §2.3, §3.1
(`Cadlag.runningSup`); Mathlib `TendstoInMeasure`, `TendstoInMeasure.exists_seq_tendsto_ae`,
`tendstoInMeasure_ae_unique`.

### 3.3 The ladder process

Prove `IsSupLocalTime.ladder`: for `z ≥ 0`, almost surely `A_z < ∞` and
`L_{A_z+s} = z + L(restart A_z x)_s` for every `s`; and for `q, λ ≥ 0`,
`E exp(−qA_z − λJ_z) = exp(−zκ(q, λ))`, `J_z = S_{A_z}`. With §2.2 at the `A_z`, `(A, J)` is a
bivariate subordinator, with marginal exponents `κ(q, 0) = q^{1−1/α}` (the ladder time, DLG's
`λ/ψ^{−1}(λ)`) and `κ(0, λ) = λ^{α−1}` (the ladder height, DLG's `ψ(λ)/λ`).

(DLG, Lemma 1.1.2, p. 22; D03, p. 1003, which fixes the normalization by the same ladder-height
exponent; B96, Theorem VII.4 (ii), up to its constant.) Route: the restart clause is §2.1's for
`bL°`, transferred by §3.2 (`L` and `bL°` are indistinguishable and `restart A_z X` has law `Q`); the
exponent is §3.1's `bκ` for `L°`, divided by `b` for `L = bL°`.

**Checks.**

- `α = 2` (`L = S`): `κ(q, λ) = (q − λ²)/(√q − λ) = √q + λ`: `A` is the first passage above `z`, with
  exponent `Φ(q) = √q`, and `J_z = z`; this is B96's (2) of chapter VII.
- `κ(q, 0) = q^{1−1/α}`: at `α = 3/2`, `E e^{−8A_1} = e^{−2}`. Negative control: the exponent
  `Φ(q) = q^{1/α}` of the first passage `T` below a level would give `e^{−4}`.

*Needs:* §§2.1, 2.2, 3.1, 3.2.

### Dependencies

Layer 3 uses Layers 1–2, LevyProcesses §5.1, SkorokhodSpace §§1.4, 1.5, 2.3, 3.1,
SpatialPointProcessFoundations §§5.1, 5.3 and SpectrallyPositiveLevyProcesses §§1.2, 1.4, 2.1, 2.3, 2.4.
Inside the layer, each item uses the earlier ones.

## Layer 4: supports, overshoots, records and the duality with `N`

### 4.1 The supports and the terminal jump

Prove `IsSupLocalTime.ae_lt_iff`, **the supports of `dL` and `dS` agree**: almost surely, for all
`s < t`, `L_s < L_t` iff `S_s < S_{t−}`; that is, `dL` and `dS` charge the same open intervals, so
they have the same support, which lies in `Z`. Prove `IsSupExcursionMeasure.lintegral_terminalJump`,
the **terminal jump** (DLG, (1.3)): for measurable `f ≥ 0`,
`N*(f(Δω_σ, ω_σ); ω_σ > 0) = ∫ π(dr) ∫_0^r f(r, z) dz`.

(DLG, proof of Lemma 1.2.2, p. 27, recalls the supports as a known consequence of the strong Markov
property; DLG, p. 22, proves (1.3) by a predictable projection under `N*`; D03, p. 1003, the Poisson
description of the excursion marks, whose last two entries, displayed there as `(S_{d_j}, X_{d_j})`,
are the increments `(ΔS_{d_j}, ΔX_{d_j})`: overshoot, then jump.) Route:

1. *Supports.* For the Borel version, a Markov local time (Conventions), `L_s < L_t` iff `Z` meets
   `(s, t)` (§2.1). If `S_s < S_{t−}`, fix `h ∈ (S_s, S_{t−})`: the first time after `s` at which
   `X` *exceeds* `h` lies in `(s, t)` and is a zero, as `X ≤ h` before it and `X ≥ h` there; an
   exact hit of a level could be skipped by a jump. Conversely, if `L_s < z < z' < L_t` with
   rational `z, z'`, then `s < A_z < A_{z'} < t` and almost surely `S_{A_z} < S_{A_{z'}}`:
   `J_{z'} − J_z` has the law of `J_{z'−z}` (§3.3), and `Q(J_y = 0) = lim_{λ→∞} e^{−yλ^{α−1}} = 0`
   for `y > 0`, as the exponent is unbounded (which suffices, drift or not; an infinite Lévy
   measure is not needed). `dS(s, t) = S_{t−} − S_s`.
2. *(1.3), under `Q`.* No jump of `X` starts from the supremum (§1.3), so the jumps `u` with
   `X_u > S_{u−}` are exactly the final jumps of the excursions below the supremum, with
   `(Δω_σ, ω_σ) = (ΔX_u, X_u − S_{u−})`. Their start is `γ_u = sup(Z ∩ [0, u))` (`0` if empty), not
   `g_u = max(Z ∩ [0, u])`, which is `u` at such a jump and would give the weight `e^{−qu}`. `γ_u` is
   read on `stopBefore u X`: `{γ_u > c}` asks `Z` to meet some `[r, r']`, rational
   `c < r < r' < u`, a zero test of §1.3; off `Z`, `γ_u = g_u`. Fix `q > 0`. §1.2, with the test
   `e^{−qγ_u}f(r, X_{u−} − S_{u−} + r)1{X_{u−} − S_{u−} + r > 0}`, gives
   `E ∑_z e^{−qA_{z−}} f(Δω_z(σ), ω_z(σ))1{ω_z(σ) > 0} = E ∫_0^∞ du e^{−qγ_u} h(X_u − S_u)`, with
   `h(y) = ∫ π(dr) f(r, y + r)1{y + r > 0}`; as `Z` is Lebesgue-null (§1.3), the right side is
   `E ∑_z e^{−qA_{z−}} ∫_0^σ h(ω_z(s)) ds`. The compensation formula of §2.3 divides both sides by
   `κ(q, 0)`: `N*(f(Δω_σ, ω_σ); ω_σ > 0) = N*(∫_0^σ h(ω_s) ds)`, which (1.2) (§3.2) turns into
   `∫_{−∞}^0 h(y) dy = ∫ π(dr) ∫_0^r f(r, z) dz`.

**Checks.**

- (1.3) with `f(r, z) = 1{z > δ}` gives `N*(ω_σ > δ) = ∫_δ^∞ (r − δ) π(dr) = δ^{1−α}/Γ(2 − α)`, since
  `α(α − 1)Γ(−α) = Γ(2 − α)`; at `α = 3/2` and `δ = 1/4` this is `2/√π ≈ 1.1284`.
- Negative control: without the final jump (`ω` stopped strictly before `A_z`) every excursion ends
  at its value before the jump, `ω_{σ−} ≤ 0`, and the left side of (1.3) vanishes.
- Negative control for the supports: `L_s < L_t ⟺ S_s < S_t` fails when `X` jumps to a new
  supremum at `t`, since `L` is constant on the excursion that ends at `t`; hence `S_{t−}`.
- Negative control for the start: `x(s) = −s` on `[0, 1)` and `1/2` from `1` on, `u = 1`: `Z ∩ [0, 1]
  = {0, 1}`, so `g_1 = 1`, while `γ_1 = 0`, the start of the excursion.

*Needs:* §§1.2, 1.3, 2.1, 2.3, 3.2, 3.3; SkorokhodSpace §1.1 (`Cadlag.jumpSize`);
SpectrallyPositiveLevyProcesses §1.4 (`π`, in prose).

### 4.2 The record-jump approximation

Define `recordJumpCount δ u x t` and `recordWeight α δ u`. For `0 < δ < u`,
`recordWeight α δ u = w(δ, u) = ∫ ((r − δ)⁺ ∧ (u − δ)) π(dr)`, and they are the number of jumps of
`S` of size in `(δ, u]` on `[0, t]` and their rate per unit of local time. Prove
`IsSupLocalTime.tendsto_recordJumpCount`: for `u > 0` and each `t`, almost surely
`recordJumpCount δ u x t / w(δ, u) → L_t` as `δ ↓ 0`.

(DLG, (2.10), p. 48, from excursion theory for `S − X` and (1.3), with DLG's (2.11) for the weight;
D03, (4), p. 1003, counts instead the record times whose jump of `X` exceeds `ε`, normalized by
`∫_ε^∞ r π(dr)`.) Route: a jump of `S` is the overshoot `ω_σ > 0` of an excursion below the
supremum, so by (1.3) (§4.1) the excursions with `ω_σ ∈ (δ, u]` occur at rate
`N*(ω_σ ∈ (δ, u]) = ∫ π(dr) ((r ∧ u) − δ)⁺ = w(δ, u)` per unit of local time (§2.3, for the Borel
version, Conventions). As `δ` decreases, the number `P_z` of these excursions with local times in
`(0, z]`, read in the variable `w = w(δ, u)`, which increases continuously to `∞`, is a Poisson
process of rate `z` (disjoint sets of marks, SpatialPointProcessFoundations §5.1), in the
left-limit convention: a mark of overshoot `o` is excluded at its own parameter `w(o, u)`, so `P_z`
is the left limit in increasing `w` of the usual càdlàg version `P̄_z`. Its strong law, for `P̄_z`
at the deterministic `n²`, where almost surely `P_z = P̄_z` (no atom there): Chebyshev gives
`Q(|P̄_z(n²) − zn²| > ηn²) ≤ z/(η²n²)`, summable, so `P_z(n²)/n² → z` by Borel–Cantelli, and
monotonicity of the actual counts between `n²` and `(n + 1)²` gives `P_z(w)/w → z`. At rational `z`,
`recordJumpCount δ u x A_z = P_z(w(δ, u))`, and for rational `z < L_t < z'`, `A_z < t < A_{z'}`
squeezes the count at `t`. The `ncard` and division defaults play no role for `0 < δ < u`: the
counts are finite and `w > 0`.

**Checks.**

- `w(δ, u) ∼ δ^{1−α}/Γ(2 − α)` as `δ ↓ 0` (the cap `u − δ` changes a bounded term): at `α = 3/2`,
  `w(δ, u) ∼ δ^{−1/2}/√π`.
- Negative control for the weight: counting the jumps of `S` but normalizing by D03's
  `∫_δ^∞ r π(dr) ∼ δ^{1−α}/((α − 1)Γ(−α))` gives the limit `L_t/α`, `(2/3)L_t` at `α = 3/2`: each
  count goes with its own weight.

*Needs:* §§2.3, 3.2, 4.1; SpatialPointProcessFoundations §5.1; SkorokhodSpace §1.1
(`Cadlag.jumpSize`), §3.1.

### 4.3 Duality between `N` and the ladder process

Prove `lintegral_reverseAt_excursion`: for measurable `F ≥ 0` on paths,
`N(∫_0^ζ F(reverseAt v ω) dv) = E ∫_0^∞ F(X stopped at A_z) dz`: reversal at `v` maps `N(dω) dv` on
`{0 < v < ζ}` to the image of `Q(dx) dz` under stopping at `A_z`. The law uses `dv`, not the
conditional uniform `dv/ζ`, which would weight the excursions differently.

(DLG, Proposition 1.1.4, p. 24, with `L_∞ = ∞` since `X` oscillates.) Route, DLG's proof, with two
times: on an infimum gap `(g, d) = (T_{a−}, T_a)`, the age `v` of the excursion `e_a` and the
physical time `t = g + v`. Fix a good sequence `ε_k` (§3.2); `Φ_v(y) = liminf_k supApprox ε_k y v`
reads `y` on `[0, v]`; `θ_t` freezes a path at the first time its running supremum reaches its value
at `t`, a Borel maximizer.

1. *The excursion at age `v` is the full reversal stopped at `v`.* Almost surely, for every such
   `a` and `0 < v < ζ(e_a)`, `reverseAt v e_a` is `reverseAt t X` stopped at `v`, and `v` is the
   first maximum of `reverseAt t X` on `[0, t]`, so `reverseAt v e_a = θ_t(reverseAt t X)`: `e_a`
   and its left limits are positive inside `(0, ζ)` (SpectrallyPositiveLevyProcesses §4.2,
   `IsSpectrallyPositive.ae_excursionAt`), `e_a(0) = 0` (its §4.3, `IsExcursionMeasure.ae_apply_zero`,
   read on every excursion through the Poisson measure), so `X_{g−} = −a` by no negative jumps, and
   `X_{u−} ≥ −a` for `u ≤ g`.
2. *The clock at a fixed time.* For fixed `t`, almost surely `supApprox ε_k x s` converges for every
   `s ≤ t` to a finite continuous limit curve (`L`), constant after the first maximum of `x` on
   `[0, t]`, where `S` is constant (§4.1); the chosen `L` is never read on a frozen path. This prefix property is a Borel property of `Cadlag.stop t x`, so it holds
   for `reverseAt t x` almost surely (`map_reverseAt`), hence for `dt dQ`-almost every `(t, x)`
   (`measurable_reverseAt`, Fubini). For such `(t, x)` in a gap, `Φ_v(reverseAt v e_a) =
   Φ_t(reverseAt t x) < ∞` by step 1; `Φ_t(θ_t(reverseAt t x))` would add `(t − v)/ε_k`.
3. *Transfer to `N(dω) dv`.* The compensation formula for `X − I` (SpectrallyPositiveLevyProcesses
   §4.2) on levels `(0, ε]`, with the passages finite (its §2.2) and the gaps covering `[0, T_ε]` up
   to a null time (the route of its §4.3: `T_ε ≥ ∑ ζ` with equal Laplace transforms, since there is no
   drift), turns step 2 into: `N(dω) dv`-almost every `(ω, v)` with
   `v < ζ(ω)` has the prefix property for `reverseAt v ω`, so `Φ_v(reverseAt v ω) < ∞`; and
   `ζ < ∞` `N`-almost everywhere (`IsExcursionMeasure`), which `(lifetime ω).toReal` needs.
   `IsGoodSequence Q L ε` alone says nothing almost everywhere under `N`.
4. *Finite cutoff `z`.* The same compensation formula turns the left side restricted to
   `{Φ_v(reverseAt v ω) ≤ z}` into `ε⁻¹E∫_0^{T_ε} dt 1{Φ_t(reverseAt t X) ≤ z} F(θ_t(reverseAt t X))`
   (steps 1–3). Time reversal at each `t` (§1.1), with `{T_ε > t}` becoming `{S_t − X_t < ε}` up to a
   null set and `Φ_t = L_t` almost surely, turns it into
   `E ε⁻¹∫_0^{A_z} 1{S_t − X_t < ε} F(θ_t(X stopped at t)) dt`.
5. *`ε_k ↓ 0` at finite cutoff.* Almost surely the measures `ε_k⁻¹1{S_t − X_t < ε_k} dt` on
   `[0, A_z]` converge weakly to `dL_t`, and their masses `J_{ε_k}(z)` are bounded in `L²` (§3.2):
   the tested integrals converge in `L¹`. For bounded continuous `F`, `t ↦ F(θ_t(X stopped at t))` is
   continuous at `dL`-almost every `t`: such `t` is a continuity point of `X` with `S_{t−h} < S_t`
   for `0 < h < t` (plateau endpoints, countably many, discarded), so first maximizers for horizons
   tending to `t` tend to `t`, the stopped paths converge, and `θ_t` is the identity. The limit is
   `E∫_0^{A_z} F(X stopped at t) dL_t = E∫_0^z F(X stopped at A_y) dy`. Both sides are measures in `F`
   of mass `z`, so bounded continuous `F` determine them.
6. *`z → ∞`.* Monotone convergence; `{Φ_v ≤ z}` increases to a set of full measure (step 3).

The cutoff cannot read `L(reverseAt t ω)_t` (Checks).

**Checks.**

- `F(y) = e^{−qσ(y)}`, `σ(y)` the time from which `y` is frozen: the left side is
  `N((1 − e^{−qζ})/q) = q^{1/α−1}` (SpectrallyPositiveLevyProcesses §4.3, drift `0`), the right side
  `∫_0^∞ e^{−zκ(q,0)} dz = q^{1/α−1}`. The normalizations of `N` (local time `−I`) and of `L` (§3.2)
  fit; with the local time `2L` the right side would be `2q^{1/α−1}`.
- Negative control for the pathwise functional: `reverseAt t ω` is frozen from `t` on, and the
  eventually constant paths form a Borel `Q`-null set. Redefining `L` as `0` there keeps
  `IsSupLocalTime Q L` and makes `L(reverseAt t ω)_t = 0`, whereas `Φ_t(reverseAt t ω)` reads only the
  path on `[0, t]`.

*Needs:* §1.1, §2.1 (`supInverse`), §3.2, §4.1; SpectrallyPositiveLevyProcesses §2.2, §4.1 (`lifetime`), §4.2
(`IsExcursionMeasure`, `IsSpectrallyPositive.ae_excursionAt`,
`IsExcursionMeasure.lintegral_excursionPointMeasure`), §4.3 (`IsExcursionMeasure.ae_apply_zero`,
`IsExcursionMeasure.lintegral_one_sub_exp_lifetime`).

### Dependencies

Layer 4 uses Layers 1–3, SkorokhodSpace §§1.1, 3.1, SpatialPointProcessFoundations §5.1 and
SpectrallyPositiveLevyProcesses §§1.4, 2.2, 4.1–4.3. Inside the layer: §4.1 uses no earlier item of
the layer, §4.2 and §4.3 use §4.1.

## Downstream consumers

- A roadmap on the height process of `X` reads the height at a fixed time as the local time of the
  reversed path through a prefix functional (§§1.1, 3.2), and builds the exploration from the jumps
  of `S` and the supports (§§3.3, 4.1). It takes the ladder laws for Hölder estimates (§3.3), the
  duality with `N` for occupation laws under `N` (§4.3), and the marked excursions and terminal jump
  for the dual exploration (§§2.3, 4.1). The record-jump approximation (§4.2) is the continuous input
  of DLG's Theorem 2.2.1 on Bienaymé–Galton–Watson forests.

## Scope and ownership

Owned here: the time reversal of a Lévy path and the compensation formula for its jumps; the zero
set of the drawdown `S − X` with its zero tests; a Markov local time of `S − X` with its construction
by counting excursion intervals, its regeneration and its ladder law; the marked excursions below the
supremum, their excursion measure `N*`, its support, compensation formula and Markov property; the
ladder exponent of a Markov local time, the normalized local time with its occupation approximation,
prefix functionals, good sequences and uniqueness, and the ladder process; the supports of `dL` and
`dS`, the terminal jump (1.3), the record-jump approximation and the duality with `N`.

Stated elsewhere and used here:

- SpectrallyPositiveLevyProcesses owns the stable process on `D`, its scaling, first passage below a
  level, the regularity of `0`, the splitting at an exponential time, the running infimum, the
  strong Markov property of `X − I`, its local time `−I`, Itô's measure `N` with its compensation
  formula, and the lifetime under `N`. Its route for the regularity of `0` (its §2.4, step 2) uses
  the duality lemma as a step; §1.1 states it as a target, for every Lévy process on `D`. It treats no
  supremum local time and no ladder process.
- LevyProcesses owns the small-time behaviour and the strong Markov property; SkorokhodSpace owns
  `D`, stopping, shifting, the running supremum, first passage above a level, jumps and the modulus;
  SpatialPointProcessFoundations owns Poisson random measures; StochasticCalculus §0.6 and
  MarkovChainsAndRenewal 7.2 own the Poisson process. No supplier owns a local time at a regular
  point of a Markov process; §2.1 builds the one needed here.

At `α = 2` every object here has a Brownian counterpart (Checks); no statement covers it.

Not treated here: the height process of `X`, its exploration process, the local times of the height at
a level, Ray–Knight theorems and trees; general Wiener–Hopf theory (the fluctuation identities used
are the stable ladder laws of §§2.2 and 3.1, derived there from SpectrallyPositiveLevyProcesses
§2.3); local times and excursions of general Markov processes (§2.1 treats `S − X` only); general
Lévy processes, except in §§1.1–1.2, whose statements hold for every Lévy process on `D` because their
proofs use nothing else; the Lévy–Itô decomposition (§1.2 states only the compensation formula for
the jumps).

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.TendstoInMeasure`, `TendstoInMeasure.exists_seq_tendsto_ae`,
  `tendstoInMeasure_ae_unique`, `MeasureTheory.Measure.sum`, `Measure.dirac`, `Measure.map`,
  `Measure.restrict`, `Measure.prod`, `MeasureTheory.Measure.instMeasurableSpace` (the σ-algebra on
  measures, for `measurable_jumpPointMeasure`), `SigmaFinite`, `volume` on `ℝ`.
- `Filter.Tendsto`, `StrictAnti`, `Set.ncard`, `Function.leftLim`, `IsClosed`, `Real.Gamma`,
  `Real.rpow`.
- `MeasureTheory.Filtration`, `Filtration.rightCont`, `IsStoppingTime`, `ProbabilityTheory.Indep`,
  `MeasureTheory.Submartingale.ae_tendsto_limitProcess` (§2.1).

### From TauCetiRoadmap.SpectrallyPositiveLevyProcesses

- §1.1 `IsSpectrallyPositive` (no negative jumps almost surely, §1.3); §1.2
  `IsSpectrallyPositive.logLaplace_map_eq` (`E e^{−θX_t} = e^{tψ(θ)}`, §3.1); §1.4
  `IsStableSpectrallyPositive`, `coord`, `IsStableSpectrallyPositive.map_scale` (§2.1), the Lévy
  measure `π` (prose).
- §2.1 `negPath`, `runningInf`, `firstPassageBelow`, `isStoppingTime_firstPassageBelow` (the hull
  `F₊` keeps adaptedness and independent increments); §2.2
  `IsSpectrallyPositive.lintegral_exp_firstPassageBelow` (finite passages, §4.3); §2.3
  `IsSpectrallyPositive.lintegral_exp_runningInf_reflected` and the independence of `−I_{e_q}` and
  `X_{e_q} − I_{e_q}` (§3.1); §2.4 `IsSpectrallyPositive.regular` (`T_0 = 0` and upward regularity,
  §§1.3, 2.1, 2.4, 3.1, 3.2).
- §3.2 `restart`, `reflected_add` (applied to `negPath x`, for which `reflected` is `S − x`); §4.1
  `lifetime`, `excursionSet`; §4.2 `IsExcursionMeasure`, `stopBefore`,
  `IsSpectrallyPositive.ae_excursionAt`, `IsExcursionMeasure.lintegral_excursionPointMeasure`
  (§4.3); §4.3 `IsExcursionMeasure.ae_apply_zero`,
  `IsExcursionMeasure.lintegral_one_sub_exp_lifetime` (§4.3 and its Checks).
- Models, restated here rather than cited as steps: the counting and predictable-test steps of
  §4.2's route (§2.3 here) and the route of §4.4 (§2.4 here).

Normalizations used exactly as there: local time `−I`; `N(1 − e^{−qζ}) = q^{1/α}`; `X = √2 B` at
`α = 2`. Its statements take `α ∈ (1, 2]`; this roadmap's take `α ∈ (1, 2)` and apply them there.

### From TauCetiRoadmap.LevyProcesses

- §1.1 `IsLevyProcess` (the hypothesis of §§1.1 and 1.2 here) and its copies of `LevyTriplet`,
  `HasLevyTriplet`; §2.1 `IsLevyProcessInLaw.tendsto_integral_div` (§1.2); §5.1
  `IsLevyProcessInLaw.strongMarkov` (at the fixed times of §1.2 and the stopping times of §§2.1–2.4,
  3.2).

### From TauCetiRoadmap.SkorokhodSpace

- §1.1 `Cadlag`, `Cadlag.ofFun`, `Cadlag.jumpSize`, `Cadlag.finite_setOf_jumpSize_gt`; §1.2
  `Cadlag.ofContinuous`; §1.4 `Cadlag.measurableSpace_eq_iSup_comap_eval`, `Cadlag.measurable_eval₂`,
  `Cadlag.measure_ext_of_eval`; §1.5 `Cadlag.stop`, `Cadlag.shift`; §2.3 `Cadlag.modulus`,
  `Cadlag.tendsto_modulus` (§3.2); §3.1 `Cadlag.runningSup`, `Cadlag.maxJump`,
  `Cadlag.measurable_maxJump`; §3.2 `Cadlag.firstPassage` (the body of `supInverse` and
  `stoppedAbove`), `Cadlag.measurable_firstPassage`.

### From TauCetiRoadmap.SpatialPointProcessFoundations

- §5.1 `IsPoissonRandomMeasure` (in `IsSupExcursionMeasure`), `IsPoissonRandomMeasure.intensity_eq`;
  §5.2 `IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg` and the characterization it records
  (§2.3); §5.3 `IsPoissonRandomMeasure.lintegral_mecke`, for the variance in §3.2.

### From TauCetiRoadmap.StochasticCalculus

- §0.6 the Poisson process (§2.3, as in SpectrallyPositiveLevyProcesses §4.2).

### From TauCetiRoadmap.MarkovChainsAndRenewal

- 7.2: for `λ > 0`, stationary independent increments with `P(N_h = 1) = λh + o(h)` and
  `P(N_h ≥ 2) = o(h)` characterize the rate-`λ` Poisson process (§2.3, short strips).

## Prior work

This section is provenance only; the items above are specified independently of it. The author's
Lean library random-trees-lean (GitHub `igor-kortchemski/random-trees-lean`, tag `v1.0.1`,
Apache-2.0) proves versions of several targets for the stable process on its own carriers (paths in
`BGW.Skorokhod.DLoc`, a parameter `θ` for `α`, `1 < θ ≤ 2`), in namespace `BGW.StableTrees`,
collected by the module `BGW/StableTrees/SupremumLocalTimePublic.lean`:

- §§3.2–3.3: `supLocalTime` (`SupremumLocalTimeIdentBasic.lean`), the local time built directly as
  the almost sure limit of the occupation approximation along a fixed sequence, and
  `ae_supLocalTime_spec` (`SupremumLocalTimeIdentPath.lean`); `supLocalTimeInverse`,
  `exists_isStoppingTime_supLocalTimeInverse` (`SupremumLocalTimeIdentInverse.lean`);
  `supLadderExponent` (`SupremumLocalTime.lean`), `integral_exp_neg_supLadder`
  (`SupremumLadderTransformExact.lean`), `ae_supRestart_at_ladderTime`
  (`SupremumLadderRestart.lean`).
- §4.1: `ae_supLocalTimeStieltjes_support` (`SupremumLocalTimeIdentPath.lean`); for the record
  marks (jump and overshoot ratio) and their intensity per unit of local time, which is the terminal
  jump formula read under `Q`: `supremumJumpPointMeasure`, `ladderMarkMeasure`,
  `lintegral_ladder_record_count_one` (`LadderJumpEstimateRate.lean`),
  `isTimeSimpleLevy_supremumJumpPointMeasure`, `markRate_supremumJumpPointMeasure`
  (`LadderJumpEstimate.lean`).
- §1.1: `IsStableLevyLaw.map_reverseIncrements`, `map_reverseIncrements_stableProcessLaw`
  (`StableProcessReversal.lean`).
- §1.2, for the stable process: `physicalJumpMeasure`, `measurable_physicalJumpMeasure`,
  `physicalJump_compensation_predictable` (`StableJumpCompensation.lean`).

It has no counting construction of a Markov local time, no marked excursion measure `N*` on
excursion paths, no relation (2.10) of DLG and no duality with `N`.

## References

- [DLG] T. Duquesne and J.-F. Le Gall, *Random trees, Lévy processes and spatial branching
  processes*, Astérisque 281, Société Mathématique de France, Paris, 2002; revised version from
  J.-F. Le Gall's page, https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Mono-revised.pdf.
  Cited: §1.1, pp. 19–24, with Lemmas 1.1.1–1.1.3, (1.2), (1.3), (1.5), (1.6) and Proposition 1.1.4;
  the proof of Lemma 1.2.2, p. 27; (2.10)–(2.11), p. 48, in the proof of Theorem 2.2.1.
- [B96] J. Bertoin, *Lévy Processes*, Cambridge Tracts in Mathematics 121, Cambridge University
  Press, 1996. Cited by chapter and statement number only: §IV.2 with (1), Lemmas IV.1–IV.3,
  Theorem IV.4 and its proof, (4) of chapter IV and Proposition IV.5; the Markov property under the
  excursion measure after Lemma IV.9, Theorem IV.10 and Corollary IV.11; (2) of chapter VII and
  Theorem VII.4 (ii). Chapter VII is stated for processes with no positive jumps and is applied here
  to `−X`.
- [K14] A. E. Kyprianou, *Fluctuations of Lévy Processes with Applications*, 2nd ed., Universitext,
  Springer, 2014. Cited: Theorem 4.4, (4.7), p. 99.
- [D03] T. Duquesne, *A limit theorem for the contour process of conditioned Galton–Watson trees*,
  Ann. Probab. 31 (2003), no. 2, 996–1027; https://doi.org/10.1214/aop/1048516543. Cited: (4) and
  Remark 3.1, p. 1003.
