# Roadmap: local times of semimartingales

**Summary.** Itô's formula needs a function of class C². Applied to a convex function such as
`|x − a|`, whose second derivative is a point mass, it acquires an increasing process in place of
the second-order term: the local time of the semimartingale at the level `a`. This roadmap
constructs local times for every real càdlàg semimartingale X on the time set `[0,∞)`, proves
their basic properties, and then studies them as functions of the level.

Fix a level `a` and write `sgn(x) = 1` for `x > 0` and `sgn(x) = −1` for `x ≤ 0`. Tanaka's formula

`|X_t − a| = |X_0 − a| + ∫_(0,t] sgn(X_{s−} − a) dX_s + L^a_t + J^a_t`

defines the local time `L^a`; here `J^a` sums, over the jump times `s ≤ t`, the amount by which
`|X − a|` exceeds its linear prediction from `X_{s−}`. The local time is almost surely continuous,
increasing and zero at time 0, and it grows only at times where X and its left limit both equal
`a`. For a continuous local martingale started at `a`, the local time at `a` is positive at every
time at which X is away from `a`.

Choosing the local times jointly measurable in time, level and chance, the Meyer–Itô–Tanaka
formula holds for every convex f:
`f(X_t) = f(X_0) + ∫ f′₋(X₋) dX + ½∫ L^a_t f″(da) + Σ_{s≤t}(Δf(X_s) − f′₋(X_{s−})ΔX_s)`,
where `f′₋` is the left derivative and `f″(da)` the measure of its increments. Outside one null
set, the occupation-time formula `∫_(0,t] g(X_s) d[X]ᶜ_s = ∫ g(a) L^a_t da` holds for all times t
and all Borel `g ≥ 0`, where `[X]ᶜ` is the continuous part of the quadratic variation. For a
continuous local martingale the local times have a version continuous in time and level together,
and then `L^a_t` is the limit of `(2ε)⁻¹∫_(0,t] 1{|X_s − a| < ε} d[X]_s` as `ε → 0`.

The roadmap is built on SemimartingaleIntegration, which supplies the stochastic integral, the
brackets and Itô's formula with jumps, and on GeneralTheoryOfProcesses, which supplies local
martingales and the vanishing of continuous local martingales of finite variation. It extends the
Brownian local time and the generalized Itô formula of StochasticCalculus to all semimartingales,
and uses StochasticCalculus for stochastic Fubini and the Burkholder–Davis–Gundy inequalities. It
can be read as the continuation of StochasticCalculus from Brownian motion to general
semimartingales.

Layer 1 treats convex functions of a semimartingale; Layer 2 defines the local time at one level
and proves its properties in time; Layer 3 treats the local times as a family indexed by the
level.

## Conventions

- Time is `ℝ≥0`. `(Ω, F, P)` carries a filtration `𝓕`; statements naming expectations (§§1.4, 2.4,
  3.4) take P a probability measure. SemimartingaleIntegration's standing hypotheses (P finite,
  `𝓕` complete and right-continuous) are the setting in which its integral exists; the structure
  of §1.1 records the completeness and right-continuity of `𝓕`.
- X is a real process with càdlàg paths. `X_{s−}` is the left limit of the path at s, with
  `X_{0−} = X_0`, and `ΔX_s = X_s − X_{s−}`; so `ΔX_0 = 0`.
- `sgn(x) = 1` for `x > 0` and `sgn(x) = −1` for `x ≤ 0`. It is the left derivative of `|x|`, and
  it gives the right local time; the Checks of §2.1 compare the other conventions.
- For `f : ℝ → ℝ`, `f′₋(x)` is the derivative of f at x within `(−∞, x)`. For convex f it exists
  everywhere and is increasing and left-continuous. `f″(da)` is the Stieltjes measure of `f′₋`,
  giving `(b, c]` the mass `f′₊(c) − f′₊(b)` (right derivatives); for f not having an increasing
  left derivative it is the zero measure (a junk value; the statements assume f convex).
- An admissible integrand is a Borel `g : ℝ → ℝ` bounded on bounded sets. `∫ g(X₋) dX` denotes the
  stochastic integral process `t ↦ ∫_(0,t] g(X_{s−}) dX_s` of SemimartingaleIntegration §5.3; it is
  zero at time 0. For bounded Borel g and continuous X it does not matter whether `X_s` or
  `X_{s−}` is written in the integrand.
- `[X]ᶜ` is the continuous part of the quadratic variation, `[X] = [X]ᶜ + Σ (ΔX)²`
  (SemimartingaleIntegration §8.3); `d[X]ᶜ` is its measure on `ℝ≥0`, finite on bounded intervals,
  without atoms. For continuous X, `[X]ᶜ = [X]`.
- For convex f, `J^f_t = Σ_{s≤t}(f(X_s) − f(X_{s−}) − f′₋(X_{s−})ΔX_s)`. Each term is `≥ 0` by
  convexity and is zero unless `ΔX_s ≠ 0`; the sum is almost surely finite (§1.5). `J^a` is `J^f`
  for `f(x) = |x − a|`; its term at s is `2|X_s − a|` when `sgn(X_s − a) ≠ sgn(X_{s−} − a)` and 0
  otherwise.
- A version of a process indexed by `(t, a)` agrees, for each fixed a, with the given process at
  all times outside a null set depending on a.
- In `Suggested.lean` the integral and `d[X]ᶜ` are fields of a hypothesis-bearing structure
  `SemimartingaleCalculus` (§1.1). `localTime` is the local time, `convexJumpSum` is `J^f`,
  `convexContinuousPart` is the process of §1.5, `secondDerivMeasure` is `f″(da)` and
  `IsJointVersion` is the notion of §3.1.

## Layer 1: Convex functions of a semimartingale

### 1.1 The calculus of a real semimartingale

A real càdlàg semimartingale X comes with the stochastic integral of admissible integrands
(SemimartingaleIntegration §5.3; for admissible g the process `g(X₋)` is predictable and locally
bounded, since `X₋` is bounded by n on `(0, τₙ]` for the times τₙ of SemimartingaleIntegration
§8.1 target 11) and with `[X]ᶜ` (SemimartingaleIntegration §8.3). This roadmap uses the following
of their properties, and nothing else about them; the structure `SemimartingaleCalculus` records
exactly these, with `integral g` standing for `∫ g(X₋) dX` and `qvc` for `d[X]ᶜ`.

- Setting: `𝓕` is right-continuous and complete for P (SemimartingaleIntegration's standing
  hypotheses).
- Paths: X is adapted, X and every `∫ g(X₋) dX` are càdlàg, and the integral is zero at time 0.
- Jumps: almost surely `Δ(∫ g(X₋) dX)_t = g(X_{t−}) ΔX_t` for all t
  (SemimartingaleIntegration §5.4 target 2).
- Linearity: `∫ (g + c h)(X₋) dX = ∫ g(X₋) dX + c ∫ h(X₋) dX` up to indistinguishability
  (SemimartingaleIntegration §5.3 target 6).
- Locality: for a time u and a stopping time τ with `g(X_{s−}) = h(X_{s−})` for `u < s ≤ τ`, the
  increments of the two integrals agree on `[u, τ]` (SemimartingaleIntegration §5.4 targets 3–4,
  stopping and locality, applied at u and at τ).
- Dominated convergence: if admissible `gₙ → g` pointwise with `|gₙ| ≤ C_R` on `[−R, R]` for all n,
  then `∫ gₙ(X₋) dX → ∫ g(X₋) dX` in probability at every time (SemimartingaleIntegration §5.4
  target 8, since `gₙ(X₋)` is dominated by a locally bounded predictable process, with §5.1
  target 2 and §4.5 target 1 from the Émery topology to convergence in probability).
- Brackets: `d[X]ᶜ` is finite on bounded intervals and has no atoms, and `Σ_{s≤t}(ΔX_s)²` is finite
  almost surely (SemimartingaleIntegration §§8.2–8.3).
- Itô's formula: for f of class C², almost surely for all t,
  `f(X_t) = f(X_0) + ∫ f′(X₋) dX + ½∫_(0,t] f″(X_s) d[X]ᶜ_s + J^f_t` (SemimartingaleIntegration
  §9.1 target 4, rewritten with `[X] = [X]ᶜ + Σ(ΔX)²` from SemimartingaleIntegration §8.3
  target 2).
- Local martingales: if X is a continuous local martingale and g is bounded and Borel, then
  `∫ g(X) dX` and `(∫ g(X) dX)² − ∫ g(X)² d[X]` are local martingales (SemimartingaleIntegration
  §5.6 target 3; §8.5 target 7 for the bracket of the integral and §8.2 target 1, integration by
  parts, for the square).
- Stochastic Fubini: for a finite measure μ on ℝ and a bounded jointly Borel `h(b, x)`, the
  integrals `∫ h(b, X₋) dX` have a version jointly measurable in `(b, t, ω)`, and
  `∫ (∫ h(b, X₋) μ(db)) dX = ∫ (∫ h(b, X₋) dX) μ(db)` almost surely at every time
  (StochasticCalculus §3.5, which plans stochastic Fubini for the integral `semimartIntegral`
  under square-integrability). The targets use it in this form: a finite measure on ℝ, bounded
  integrands, and a jointly measurable version of the integrals. It remains a hypothesis of the
  structure until StochasticCalculus §3.5 is available in this form, and it enters only §§3.1 and 3.2, and through
  them the rest of Layer 3.

A real càdlàg semimartingale with its integral and `d[X]ᶜ` satisfies all of these, and the
targets below are stated for any X with such a calculus. The structure is the form the targets
take in `Suggested.lean`, where the integral is not available; it is to be replaced by
SemimartingaleIntegration's `semimartIntegral` and brackets.

*Needs:* SemimartingaleIntegration §§4.5, 5.1, 5.3, 5.4, 5.6, 8.1, 8.2, 8.3, 8.5, 9.1;
StochasticCalculus §3.5.

### 1.2 Meyer's decomposition

For convex f, `f(X_t) − ∫_(0,t] f′₋(X_{s−}) dX_s` is almost surely increasing in t
(`monotone_sub_integral_leftDeriv`; Lowther 2020a, Lemma 1; Gubinelli 2020a, Lemma 1 for
continuous X).

- Consequently `f(X)` is the sum of a stochastic integral and an adapted càdlàg increasing process,
  hence a semimartingale (SemimartingaleIntegration §8.1 target 12, an adapted càdlàg process with
  paths of locally bounded variation is a semimartingale; Lowther 2020a, Corollary 2).

*Needs:* §1.1; SemimartingaleIntegration §8.1.

Route. For f convex and C², Itô's formula of §1.1 gives the increment over `(s, t]` as
`½∫ f″(X) d[X]ᶜ` plus the terms of `J^f` in `(s, t]`, all nonnegative. For general convex f put
`fₙ(x) = ∫ f(x − y/n) θ(y) dy` with θ a nonnegative C² function supported in a compact subset of
`(0, ∞)` with integral 1. Then `fₙ` is convex and C², `fₙ → f` pointwise, and `fₙ′(x) → f′₋(x)`
because `f′₋` is left-continuous and `fₙ′(x) = ∫ f′₋(x − y/n) θ(y) dy`; the `fₙ′` are bounded on
bounded sets uniformly in n. Dominated convergence gives, for each `s < t`, the inequality
between the two values almost surely; taking s, t rational and using right-continuity of every
term gives monotonicity outside one null set.

### 1.3 Integrals over a level set have finite variation

For every level a, the process `∫ 1{X₋ = a} dX` has almost surely locally bounded variation
(`locallyBoundedVariationOn_integral_indicator`; Lowther 2020a, Corollary 3).

*Needs:* §1.2.

Route. Let `f(x) = (x − a)⁺`, with right derivative `f′₊ = 1{· ≥ a}` and left derivative
`f′₋ = 1{· > a}`. The route of §1.2 with the mollifier `x ↦ ∫ f(x + y/n) θ(y) dy`, whose
derivatives converge to the right-continuous `f′₊`, shows that `f(X_t) − ∫ f′₊(X₋) dX` is also
almost surely increasing. By linearity `∫ 1{X₋ = a} dX = ∫ f′₊(X₋) dX − ∫ f′₋(X₋) dX` is the
difference of the two increasing processes of §1.2 (Lowther 2020a, Corollary 3, obtains the same
from §1.2 applied to `−X`).

### 1.4 A continuous local martingale spends no integral at a level

If X is a continuous local martingale, then `∫ 1{X = a} dX = 0` up to indistinguishability, for
every a (`integral_indicator_singleton_eq_zero`; Lowther 2020a, Corollary 4).

*Needs:* §1.3; SemimartingaleIntegration §8.1; GeneralTheoryOfProcesses §4.6.

Route. By §1.1 the integral is a local martingale, null at 0, without jumps (its jumps are
`1{X₋ = a}ΔX = 0`); by §1.3 its paths have almost surely locally bounded variation, so it is
indistinguishable from an adapted process of finite variation (SemimartingaleIntegration §8.1,
target 12); a local martingale of finite variation without jumps, null at 0, is evanescent
(GeneralTheoryOfProcesses §4.6, target 10).

**Checks.**

- For Brownian motion `∫ 1{B = a} dB` has bracket `∫ 1{B_s = a} ds`, whose expectation is
  `∫ P(B_s = a) ds = 0`; this agrees with the theorem.
- Negative control (local martingale hypothesis): `Y = √2 B − I` of the §2.1 Checks is a
  continuous semimartingale, not a local martingale, and `∫ 1{Y = 0} dY = −I`, which is not 0
  (`E(−I_1) = 2/√π`).

### 1.5 The continuous part of a convex function of a semimartingale

For convex f, the process `A^f_t = f(X_t) − f(X_0) − ∫ f′₋(X₋) dX − J^f_t` is almost surely
continuous, increasing and zero at time 0 (`convexContinuousPart_continuous_monotone`; Lowther
2020a, Lemma 5).

- `J^f_t` is almost surely finite for every t: it is the sum of the jumps of the increasing process
  of §1.2.
- For f of class C², `A^f = ½∫ f″(X) d[X]ᶜ` (Itô's formula of §1.1).

*Needs:* §1.2.

Route. Let V be the increasing process of §1.2 plus `f(X_0)`. Its jumps are
`ΔV_s = Δf(X_s) − f′₋(X_{s−})ΔX_s` by the jump property of §1.1, so they are the terms of `J^f`,
whose sum is at most `V_t − V_0`; and `V − V_0 − J^f` is the continuous part of V, increasing.

**Checks.**

- For `f(x) = x²`, `A^f = [X]ᶜ`, since `J^f_t = Σ_{s≤t}(ΔX_s)²`; for Brownian motion `A^f_t = t`.
- For `X_t = −t + N_t` with N a Poisson process and `f(x) = x²`, `A^f = [X]ᶜ = 0`: the
  increasing process of §1.2 is then the pure jump process `Σ (ΔX)² = N`.

### Dependencies

§1.1 uses SemimartingaleIntegration §§4.5, 5.1, 5.3, 5.4, 5.6, 8.1, 8.2, 8.3, 8.5, 9.1 and
StochasticCalculus §3.5; §1.2 uses §1.1 and SemimartingaleIntegration §8.1; §§1.3, 1.5 use §1.2;
§1.4 uses §1.3, SemimartingaleIntegration §8.1 and GeneralTheoryOfProcesses §4.6.

## Layer 2: The local time at a level

### 2.1 Tanaka's formulas

Define the local time `L^a = A^f` for `f(x) = |x − a|` (§1.5), that is, by Tanaka's formula of the
Summary (`localTime`; Lowther 2020a, Definition 6; Gubinelli 2020a, Theorem 2). By §1.5 it is
almost surely continuous, increasing and zero at time 0. It satisfies, almost surely for all t,

`(X_t − a)⁺ = (X_0 − a)⁺ + ∫ 1{X₋ > a} dX + ½L^a_t + ½J^a_t` and
`(X_t − a)⁻ = (X_0 − a)⁻ − ∫ 1{X₋ ≤ a} dX + ½L^a_t + ½J^a_t`

(`posPart_negPart_eq_localTime`).

*Needs:* §1.5.

Route (proved here; the identities of Lowther 2020a after Definition 6). Itô's formula of §1.1 for
`f(x) = x` gives `X_t = X_0 + ∫ 1 dX`. Since `x⁺ = (|x| + x)/2`, `x⁻ = (|x| − x)/2` and
`1{x > 0} = (sgn x + 1)/2`, `1{x ≤ 0} = (1 − sgn x)/2`, linearity of the integral turns half of
Tanaka's formula plus or minus half of `X_t − a = X_0 − a + ∫ 1 dX` into the two identities.

**Checks.**

- Finite variation, no local time. Let `X_t = −t + N_t`, where the path of N has a single jump in
  `[0, 1/2]`, at `t = 1/4`, take `a = 0` and `t = 1/2`. Then `X_{1/2} = 1/2`, `|X_t| − |X_0| = 1/2`; the integral
  `∫_(0,1/2] sgn(X_{s−}) dX_s` is `1/4` on `(0, 1/4)` (sign −1, `dX = −ds`), `−1` at the jump (sign
  of `X_{1/4−} = −1/4` is −1, jump +1) and `−1/4` on `(1/4, 1/2]`, in total −1; `J^0_{1/2}` is the
  single term `2|X_{1/4}| = 3/2`. So `L^0_{1/2} = 1/2 + 1 − 3/2 = 0`.
- Jump from the level. For `X_t = a` on `[0, 1)` and `X_t = a + 1` from time 1 on, at `t = 1`:
  `∫ sgn(X₋ − a) dX = sgn(0)·1 = −1`, `J^a_1 = 1 − 0 − (−1)·1 = 2`, so `L^a_1 = 1 + 1 − 2 = 0`.
  With `sgn(0) = 0` and the matching jump sum one gets `0`, `1` and again `L^a_1 = 0`: the
  convention matters only through the continuous part.
- The convention at 0. Let `Y = √2 B − I`, B a Brownian motion and `I_t = inf_{s≤t} √2 B_s`, a
  nonnegative continuous semimartingale with `d(−I)` carried by `{Y = 0}`. Since `Y⁺ = Y`, the
  first identity gives `½L^0 = ∫ 1{Y = 0} dY = ∫ 1{Y = 0} d(√2 B) + (−I) = −I`, the integral against
  `√2 B` having bracket `2∫ 1{Y_s = 0} ds = 0` (`[Y]_t = 2t`). So `L^0 = 2(−I)`. With the
  symmetric convention `sgn(0) = 0` the result is `−I`, with `sgn(0) = 1` it is `0`. This is the
  normalization of SpectrallyPositiveLevyProcesses §3.3 (its Check: the right local time `2(−I)`).

### 2.2 The local time grows only at the level

Almost surely the measure `dL^a` on `ℝ≥0` does not charge the set of times s with `X_s ≠ a` or
`X_{s−} ≠ a` (`localTime_measure_eq_zero`; Lowther 2020a, Lemma 7; Gubinelli 2020a, after
Remark 3, for continuous X).

*Needs:* §2.1.

Route. Take `a = 0` (replace X by `X − a`). For a time u and `n ≥ 1` let
`τ = inf{t ≥ u : X_t < 1/n}`, a stopping time since `𝓕` is right-continuous (§1.1). For
`u < s ≤ τ` the left limit satisfies `X_{s−} ≥ 1/n`, so `sgn(X_{s−}) = 1` and by locality (§1.1,
with the constant integrand 1, whose integral is `X − X_0`) the integral increases on `[u, τ]` by
the increment of X. For `u ≤ t < τ` this is the increment of `|X|`, and `J^0` has no term in
`(u, t]` because `X_s` and `X_{s−}` are both positive there; so L is constant on `[u, τ)` and, being
continuous, on `[u, τ]`. Every time s with `X_{s−} > 2/n` lies in such an interval `(u, τ]` with u
rational (the path stays above `1/n` on a left neighbourhood of s). The same argument with
`inf{t ≥ u : X_t > −1/n}` and the constant integrand −1 treats `X_{s−} < 0`. So `dL` does not
charge `{X₋ ≠ 0}`. The times with `X_s ≠ X_{s−}` form a countable set, which the atomless measure
`dL` does not charge.

### 2.3 Skorokhod's description for continuous semimartingales

If X has continuous paths, then almost surely for all t,
`L^a_t = max(0, sup_{s≤t} Y_s)` with `Y = −|X_0 − a| − ∫ sgn(X − a) dX`
(`localTime_eq_max_iSup`; Lowther 2020a, Lemma 10).

- So `|X − a| = L^a − Y` with `L^a` the smallest increasing process keeping `L^a − Y ≥ 0`: the
  one-sided Skorokhod reflection of `−Y`, whose deterministic theory is StochasticCalculus §6.6.

*Needs:* §2.2.

Route. With `a = 0`: Tanaka's formula gives `Y = L − |X|` (no jumps). If X has no zero on `[0, t]`,
then `L = 0` on `[0, t]` by §2.2 and `Y = −|X| < 0` there. Otherwise let σ be the last zero in
`[0, t]`; L is constant on `[σ, t]` (§2.2), `L_σ = Y_σ`, and for `s ≤ t`,
`Y_s = L_s − |X_s| ≤ L_σ = Y_σ`; hence `L_t = Y_σ = sup_{s≤t} Y_s ≥ 0`.

**Checks.**

- Negative control (continuity). For `X_t = −1` on `[0, 1)` and `X_t = 1` from time 1 on and
  `a = 0`, X has finite variation and `L^0 = 0`, but `Y_t = −1 − ∫ sgn(X₋) dX` equals `−1 + 2 = 1`
  from time 1 on, so `max(0, sup Y) = 1 ≠ 0`; the jump term `J^0` is what the continuous formula
  omits.

### 2.4 Positivity after leaving the level

If X is a continuous local martingale with `X_0 = a` almost surely, then almost surely
`L^a_t > 0` at every time t with `X_t ≠ a` (`localTime_pos`; Lowther 2020a, Lemma 15).

*Needs:* §2.1.

Route. With `a = 0`, it suffices to treat one fixed t (both sides are continuous in t; take t
rational and use countable additivity). For `ε > 0` let `τ = inf{s : L_s ≥ ε}`. The process
`|X| − L = ∫ sgn(X) dX` is a local martingale (§1.1) and, stopped at τ, is bounded below by `−ε`,
hence a supermartingale; so `E|X_{t∧τ}| ≤ E L_{t∧τ} ≤ ε`. For `δ > 0`,
`P(L_t < ε, |X_t| > δ) ≤ P(|X_{t∧τ}| > δ) ≤ ε/δ`; let `ε → 0`, then `δ → 0`.

**Checks.**

- Negative control (local martingale hypothesis). `X_t = t` with `a = 0` is continuous of finite
  variation and `X_t ≠ 0` for `t > 0`, but `L^0_t = t − 0 − ∫_(0,t] sgn(s) ds = 0`.
- For Brownian motion from 0, `E L^0_1 = E|B_1| = √(2/π) > 0` (take expectations in Tanaka's
  formula; the integral is a true martingale since `sgn` is bounded).

### Dependencies

§2.1 uses §1.5; §§2.2, 2.4 use §2.1; §2.3 uses §2.2.

## Layer 3: Local times in the level variable

### 3.1 A jointly measurable version

There is a family `L : ℝ≥0 × ℝ × Ω → ℝ`, measurable in `(t, a, ω)`, continuous, increasing and
zero at time 0 in t for every a and ω, which for every a is a version of the local time `L^a`
(`IsJointVersion`, `exists_isJointVersion`; Lowther 2020b, Lemma 1). Such a family is called a
jointly measurable version.

*Needs:* §2.1; GeneralTheoryOfProcesses §1.11.

Route. In Tanaka's formula the terms `|X_t − a| − |X_0 − a|` are jointly measurable. Stochastic
Fubini (§1.1, with `h(a, x) = sgn(x − a)`) gives a jointly measurable version of
`∫ sgn(X₋ − a) dX`. The jumps of X are exhausted by countably many stopping times
(GeneralTheoryOfProcesses §1.11), so `J^a_t` is a countable sum of jointly measurable
nonnegative terms. The resulting version `L̃` of the local times is jointly measurable and, for
each a, almost surely continuous and increasing in t. The set A of `(ω, a)` where `t ↦ L̃^a_t(ω)`
restricted to the rational times is increasing, zero at 0 and uniformly continuous on bounded
sets is measurable (countably many conditions); on A let `L^a_t(ω)` be the continuous extension
of that restriction, a limit along rational times and so measurable, and off A let it be 0. For
each a, almost surely `(ω, a) ∈ A` and `L^a = L̃^a`, so L is the required family.

### 3.2 The Meyer–Itô–Tanaka formula

For convex f and a jointly measurable version L, for every t almost surely
`f(X_t) = f(X_0) + ∫ f′₋(X₋) dX + ½∫ L^a_t f″(da) + J^f_t`, the integral in a being finite
(`convex_eq_meyerItoTanaka`; Lowther 2020b, Theorem 2).

- For f a difference of two convex functions the formula holds with the signed measure `f″(da)`,
  by linearity; for f of class C¹ with `f′` absolutely continuous on bounded intervals,
  `f″(da) = f″(a) da`.

*Needs:* §§2.1, 3.1.

Route. Suppose first that `f′₋` is bounded and `f(x) → 0` as `x → −∞`; then
`f(x) = ∫ (x − b)⁺ f″(db)` and `f′₋(x) = ∫ 1{x > b} f″(db)`. Integrate the first identity of §2.1
at level b against `f″(db)`: the left side and the first term give `f(X_t)` and `f(X_0)`; stochastic
Fubini (§1.1, `h(b, x) = 1{x > b}`) turns the integrals into `∫ f′₋(X₋) dX`; Tonelli over the
countably many jump times turns the jump sums into `J^f_t`; and the local-time term is
`½∫ L^b_t f″(db)` by the choice of version (for f″-almost every b, almost surely). A linear
function satisfies the formula with `f″ = 0`, so it holds when `f″` vanishes outside a bounded
interval. For general convex f and `K > 0`, replace f by the convex function equal to f on
`[−K, K]` and affine outside; the two formulas agree on `{sup_{s≤t}|X_s| < K}`, and `K → ∞`.

**Checks.**

- `f(x) = |x − b|`: `f″ = 2δ_b`, and the formula is Tanaka's formula with `L^b_t` in place of the
  local time, which the version equals almost surely for this b.
- `f(x) = x²`: `f″(da) = 2 da` and the jump term is `Σ (ΔX)²`; comparison with Itô's formula gives
  `∫ L^a_t da = [X]ᶜ_t`. For Brownian motion, `∫ L^a_1 da = 1`.

### 3.3 The occupation-time formula

For a jointly measurable version L, outside one null set, for every time t and every Borel
`g : ℝ → [0, ∞]`, `∫_(0,t] g(X_s) d[X]ᶜ_s = ∫ g(a) L^a_t da`
(`lintegral_qvc_eq_lintegral_localTime`; Lowther 2020b, Theorem 3, for each t and g; Gubinelli
2020a, Corollary 5, for continuous X with one null set).

*Needs:* §3.2.

Route (the passage to one null set is proved here). For continuous `g ≥ 0` with compact support
let f be convex and C² with `f″ = g`; comparing §3.2 with Itô's formula of §1.1 (the integrals
`∫ f′(X₋) dX` are the same process) gives the formula for this g at each t, almost surely. With
`f(x) = x²` the same comparison gives `∫ L^a_t da = [X]ᶜ_t < ∞` almost surely (§3.2 Checks). Fix a countable family of continuous
compactly supported `gₙ ≥ 0` such that every continuous compactly supported `g ≥ 0` is a uniform
limit of members supported in one bounded interval. Outside a null set the formula holds for all
`gₙ` and all rational t, and `∫ L^a_T da < ∞` for all integers T. Both sides are continuous in t
(no atoms of `d[X]ᶜ`; L continuous in t and dominated by `L^a_T`), so the formula holds for all t.
For fixed ω and t the two sides are finite measures in g on ℝ agreeing on the `gₙ`, hence on all
continuous compactly supported g, hence equal as measures.

**Checks.**

- Brownian motion: `d[B]ᶜ = ds`, and the formula becomes the occupation normalization
  `∫_0^t g(B_s) ds = ∫ g(a) L^a_t da` of StochasticCalculus §6.6.
- `X_t = −t + N_t` (finite variation): `[X]ᶜ = 0`, so `L^a_t = 0` for almost every a; with §2.1
  this agrees with the computed `L^0_{1/2} = 0`.

### 3.4 Continuity in the level for continuous local martingales

If X is a continuous local martingale, the local times have a jointly measurable version that is
continuous in `(t, a)` for every ω (`exists_isJointVersion_continuous`; Lowther 2020c, Theorem 1;
Gubinelli 2020b, Theorem 2).

*Needs:* §§2.1, 3.3; StochasticCalculus §4.3; Tau Ceti
`ProbabilityTheory.IsAEKolmogorovProcess.exists_continuous_modification`.

Route. By the first identity of §2.1 (no jumps), `½L^a_t = (X_t − a)⁺ − (X_0 − a)⁺ − U^a_t` with
`U^a = ∫ 1{X > a} dX`, so it suffices to find a version of `U` continuous in `(t, a)`. Localize by
`τ_n = inf{t : |X_t − X_0| + [X]_t ≥ n}`. For `a < b` the continuous local martingale
`U^b − U^a = −∫ 1{a < X ≤ b} dX` has bracket `∫ 1{a < X ≤ b} d[X] = ∫_a^b L^x dx` (§1.1 and §3.3),
so by the Burkholder–Davis–Gundy inequality (StochasticCalculus §4.3) and Jensen's inequality,
for `p > 2`,
`E sup_{t≤τ_n} |U^b_t − U^a_t|^p ≤ C_p (b − a)^{p/2} sup_x E (L^x_{τ_n})^{p/2}`, and
`L^x_{τ_n} ≤ 2|X_{τ_n} − X_0| + 2|U^x_{τ_n}|` is bounded in `L^{p/2}` uniformly in x by the same
inequality (`[U^x]_{τ_n} ≤ n`). Kolmogorov's criterion (Tau Ceti, on `[0, ∞)` with values in the
complete space of continuous paths on `[0, N]` with the uniform metric, applied to `a ↦ U^{c+a}`
and `a ↦ U^{c−a}`) gives a version continuous in a uniformly in `t ≤ N ∧ τ_n`. Versions for
different n and N agree where both are defined, almost surely, and glue; redefine L as 0 on the
exceptional null set.

**Checks.**

- Negative control (local martingale hypothesis): `X = |B|`, B a Brownian motion from 0, is a
  continuous semimartingale with `L^x(X) = 0` for `x < 0` and `L^0(X) = 2L^0(B)` (by §2.1,
  `L^0(X) = 2∫ 1{X = 0} dX` and `X = ∫ sgn(B) dB + L^0(B)`, with §1.4 for B), so
  `E L^0_1(X) = 2√(2/π) > 0` while `L^x_1(X) = 0` for `x < 0`: no version is continuous in a at 0.

### 3.5 The local time as a density of occupation

For a jointly measurable version L continuous in `(t, a)`, almost surely, for all t and a,
`L^a_t = lim_{ε→0+} (2ε)⁻¹ ∫_(0,t] 1{|X_s − a| < ε} d[X]ᶜ_s`
(`tendsto_qvc_div_localTime`; Gubinelli 2020b, Corollary 3).

*Needs:* §3.3.

Route. By §3.3 with `g = 1{(a − ε, a + ε)}` the quantity equals `(2ε)⁻¹∫_{a−ε}^{a+ε} L^x_t dx`,
which tends to `L^a_t` by continuity of `x ↦ L^x_t`.

**Checks.**

- Brownian motion: `L^0_t = lim (2ε)⁻¹ Leb{s ≤ t : |B_s| < ε}`, agreeing with the occupation
  normalization of StochasticCalculus §6.6.
- One-sided limits test the convention: for `X = |B|` (§3.4 Checks) at `a = 0`,
  `(2ε)⁻¹ ∫ 1{|X| < ε} d[X] = (2ε)⁻¹∫_0^ε L^x(X) dx → L^0(X)/2`, not `L^0(X)`: continuity in the
  level is used.

### Dependencies

§3.1 uses §2.1 and GeneralTheoryOfProcesses §1.11; §3.2 uses §§2.1, 3.1; §3.3 uses §3.2; §3.4 uses
§§2.1, 3.3, StochasticCalculus §4.3 and Tau Ceti's Kolmogorov–Chentsov theorem; §3.5 uses §3.3.

## Scope and ownership

Owned here: the local time of a real càdlàg semimartingale at each level, defined by Tanaka's
formula, and the targets of Layers 1–3.

The setting is time `ℝ≥0` and real-valued X; SemimartingaleIntegration works on a general time
set, but the sources and the level structure use the real half-line. The Meyer–Itô–Tanaka formula
is stated for convex f; differences of convex functions follow by linearity (§3.2).

Relation to StochasticCalculus. StochasticCalculus §6.6 owns Brownian local time
(`exists_brownian_localTime`: joint continuity, occupation normalization, Tanaka's formula with
`sgn(0) = 0`), the Skorokhod reflection maps and reflected Brownian motion; StochasticCalculus
§7.5 owns the generalized Itô formula for Brownian motion with drift and its applications. None of
these is a target here. This roadmap proves the corresponding statements for all semimartingales
(Tanaka, §2.1; occupation, §3.3; continuity in the level, §3.4; Itô–Tanaka, §3.2), and the Checks
of §§1.4, 3.3 and 3.5 compare them with the Brownian statements: for Brownian motion `L^a` agrees
with StochasticCalculus §6.6's local time, since the two Tanaka integrands differ by
`1{B = a}` and `∫ 1{B = a} dB = 0` (§1.4). In this sense the roadmap can be read as the
continuation of StochasticCalculus from Brownian motion to general semimartingales.

Not treated here: excursion theory (SpectrallyPositiveLevyProcesses Layer 4 for spectrally
positive processes), Ray–Knight theorems (StableHeightProcess §3.6 for the stable height process),
and, for general continuous semimartingales, the version continuous in time and càdlàg in the
level, which needs the canonical decomposition of X in the calculus of §1.1.

Downstream. SpectrallyPositiveLevyProcesses §3.3 fixes the normalization of its local time `−I` by
a Check that applies Tanaka's formula to the nonnegative semimartingale `X − I`: "Tanaka's formula
for the nonnegative semimartingale `X − I` with `1{X − I > 0}` gives the right local time at `0` as
`2(−I)`". §2.1 is that formula, with the same convention (§2.1 Checks).

Prior formalization. No public Lean library has local times of general semimartingales, the
Meyer–Itô–Tanaka formula or the occupation-time formula. The nearest work is in
google-deepmind/formal-papers (Apache 2.0), file
`PaperLib/Probability/StochasticCalculus/ItoFormula/CagladTanaka.lean`, declaration
`ProbabilityTheory.IsItoProcess.comp_piecewiseContDiff_add_caglad_indist`: an Itô formula for
piecewise C² functions of a Brownian Itô process plus a càglàd process of finite variation, with no
local-time term.

## Exact supplier contracts

### From Mathlib

- `IsCadlag` (`Mathlib/Topology/Order/Cadlag.lean`), `Function.leftLim`
  (`Mathlib/Topology/Order/LeftRightLim.lean`): paths and left limits.
- `MeasureTheory.Locally`, `MeasureTheory.Martingale`, `MeasureTheory.IsStoppingTime`
  (`Mathlib/Probability/Process/LocalProperty.lean`, `Mathlib/Probability/Martingale/Basic.lean`,
  `Mathlib/Probability/Process/Stopping.lean`): local martingales and stopping times.
- `StieltjesFunction`, `Monotone.stieltjesFunction`, `StieltjesFunction.measure`
  (`Mathlib/MeasureTheory/Measure/Stieltjes.lean`): the measures `dL^a` on `ℝ≥0` and `f″(da)`.
- `ConvexOn`, `derivWithin` on `Set.Iio x` (`Mathlib/Analysis/Convex/Deriv.lean`): left derivatives
  of convex functions and their monotonicity.
- `MeasureTheory.TendstoInMeasure`, `LocallyBoundedVariationOn`.

### From Tau Ceti

- `ProbabilityTheory.IsAEKolmogorovProcess.exists_continuous_modification`
  (`TauCeti/Probability/Process/Kolmogorov/Chentsov.lean`): a process on `ℝ≥0` with values in a
  complete metric Borel space satisfying Kolmogorov's moment condition with exponent `q > 1` has a
  continuous modification (§3.4).

### From TauCetiRoadmap.SemimartingaleIntegration

- §5.1 target 2 and §4.5 target 1: convergence in the Émery topology implies convergence in
  probability at each time.
- §5.3: the integral `semimartIntegral` on `L(X)`, linear in the integrand (target 6); §5.4
  targets 2–4 and 8: jumps (`IsSemimartIntegrable.ae_jump_semimartIntegral`), stopping
  (`IsSemimartIntegrable.stoppedProcess`), locality
  (`IsSemimartIntegrable.ae_stoppedProcess_congr_left`) and dominated convergence
  (`IsSemimartIntegrable.tendstoEmery_semimartIntegral_smul`).
- §5.6 target 3: integrals of bounded predictable processes against local martingales are local
  martingales (`IsLocalMartingale.isLocalMartingale_semimartIntegral`).
- §8.1 target 11: integrals of left limits along `τₙ = inf{t : |Y_t| ≥ n}`; target 12: adapted
  càdlàg processes whose paths almost surely have locally bounded variation are indistinguishable
  from adapted processes of finite variation and are semimartingales
  (`exists_hasFiniteVariation_ae_eq`, `isSemimartingale_of_ae_locallyBoundedVariationOn`).
- §8.2: `semimartQuadVariation`, increasing, with `Δ[X] = (ΔX)²`, and integration by parts
  (target 1, `mul_eq_add_semimartCovariation`); §8.3 target 2: `[X] − Σ(ΔX)²` is nondecreasing
  without jumps (`IsSemimartingale.ae_monotone_semimartQuadVariation_sub_jumpSqSum`); §8.5
  target 7: brackets of integrals, `[∫ V dX] = ∫ V² d[X]`
  (`IsSemimartingale.ae_ofReal_semimartQuadVariation_semimartIntegral`).
- §9.1 target 4: Itô's formula for real semimartingales for all times at once
  (`IsSemimartingale.ae_itoFormula_forall`).

### From TauCetiRoadmap.GeneralTheoryOfProcesses

- §1.11 target 6: the jumps of a càdlàg adapted process are exhausted by countably many stopping
  times (`exists_isStoppingTime_jumpSet_eq`).
- §4.6 target 10: a local martingale of finite variation without jumps, vanishing at time 0, is
  evanescent.

### From TauCetiRoadmap.StochasticCalculus

- §3.5: stochastic Fubini for the integral `semimartIntegral` against real semimartingales; the
  field `fubini` of §1.1 states the form used here (a finite measure on ℝ, bounded integrands, a
  jointly measurable version of the integrals).
- §4.3: `continuous_bdg`, the Burkholder–Davis–Gundy inequalities for continuous local
  martingales, `E sup_{s≤τ}|M_s|^p ≤ C_p E [M]_τ^{p/2}`.
- §6.6 and §7.5 for Checks only: `exists_brownian_localTime` and the generalized Itô formula for
  Brownian motion with drift.

## References

- George Lowther (2020a), *Semimartingale local times*, Almost Sure blog, 3 May 2020,
  https://almostsuremath.com/2020/05/03/semimartingale-local-times/ — Lemma 1, Corollaries 2–4,
  Lemma 5, Definition 6, Lemmas 7, 10 and 15.
- George Lowther (2020b), *The Ito-Tanaka-Meyer formula*, Almost Sure blog, 12 October 2020,
  https://almostsuremath.com/2020/10/12/the-ito-tanaka-meyer-formula/ — Lemma 1, Theorems 2–3 and
  the section "Proof of the Ito-Tanaka-Meyer formula".
- George Lowther (2020c), *Local time continuity*, Almost Sure blog, 26 October 2020,
  https://almostsuremath.com/2020/10/26/local-time-continuity/ — Theorem 1, Lemmas 7–8.
- Massimiliano Gubinelli (2020a), *Stochastic Analysis SS2020, Lecture 15: Ito–Tanaka formula and
  local times of semimartingales*, University of Bonn,
  https://mgubi.org/store/iam/stochastic-analysis-ss20/sa-ss20-script-15.pdf — Lemma 1,
  Theorem 2, Corollary 5.
- Massimiliano Gubinelli (2020b), *Stochastic Analysis SS2020, Lecture 16: Regularity of local times
  and reflected Brownian motion*, University of Bonn,
  https://mgubi.org/store/iam/stochastic-analysis-ss20/sa-ss20-script-16.pdf — Theorem 2,
  Corollary 3.
