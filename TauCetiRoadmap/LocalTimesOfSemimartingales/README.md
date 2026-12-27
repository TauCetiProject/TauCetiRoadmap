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
continuous semimartingale `X = X_0 + M + A`, with M a continuous local martingale and A continuous
of finite variation, the local times have a version continuous in time and right-continuous with
left limits in the level, whose jump at the level a is `2∫_(0,t] 1{X_s = a} dA_s`. For a
continuous local martingale this version is continuous in time and level together, and then
`L^a_t` is the limit of `(2ε)⁻¹∫_(0,t] 1{|X_s − a| < ε} d[X]_s` as `ε → 0`.

The roadmap is built on SemimartingaleIntegration, which supplies the stochastic integral, the
brackets and Itô's formula with jumps, and on GeneralTheoryOfProcesses, which supplies the
exhaustion of jumps by stopping times and the vanishing of continuous local martingales of finite
variation. It extends the Brownian local time and the generalized Itô formula of
StochasticCalculus to all semimartingales, and uses StochasticCalculus for the canonical
decomposition of a continuous semimartingale and the Burkholder–Davis–Gundy inequalities. It can
be read as the continuation of StochasticCalculus from Brownian motion to general semimartingales.

Layer 1 fixes the calculus of the semimartingale, treats convex functions of it, and chooses the
integrals of a parametrized family of integrands jointly measurable in the parameter; Layer 2
defines the local time at one level and proves its properties in time; Layer 3 treats the local
times as a family indexed by the level.

## Conventions

- Time is `ℝ≥0`. `(Ω, F, P)` carries a filtration `𝓕`; P is a finite measure and `𝓕` is
  right-continuous and complete for P, the standing hypotheses of SemimartingaleIntegration. The
  Checks are on probability spaces.
- X is a real semimartingale in the sense of SemimartingaleIntegration §3.1: adapted, every path
  càdlàg, and the sum of `X_0`, a local martingale and an adapted process of finite variation.
  `X_{s−}` is the left limit of the path at s, with `X_{0−} = X_0`, and `ΔX_s = X_s − X_{s−}`; so
  `ΔX_0 = 0`.
- `sgn(x) = 1` for `x > 0` and `sgn(x) = −1` for `x ≤ 0`. It is the left derivative of `|x|`, and
  it gives the right local time; the Checks of §2.1 compare the other conventions.
- For `f : ℝ → ℝ`, `f′₋(x)` is the derivative of f at x within `(−∞, x)`. For convex f it exists
  everywhere and is increasing and left-continuous.
  `f″(da)` is the Stieltjes measure of `f′₋`, giving `(b, c]` the mass `f′₊(c) − f′₊(b)` (right
  derivatives); for f not having an increasing left derivative it is the zero measure (a junk
  value; the statements assume f convex).
- An admissible integrand is a Borel `g : ℝ → ℝ` bounded on bounded sets. `∫ g(X₋) dX` denotes the
  stochastic integral process `t ↦ ∫_(0,t] g(X_{s−}) dX_s` of SemimartingaleIntegration §5.3 (§1.1);
  it is zero at time 0. For bounded Borel g and continuous X it does not matter whether `X_s` or
  `X_{s−}` is written in the integrand.
- `[X]` is the quadratic variation of SemimartingaleIntegration §8.2 and
  `[X]ᶜ_t = [X]_t − Σ_{s≤t}(ΔX_s)²` its continuous part (§1.1); `d[X]ᶜ` is the Stieltjes measure of
  the path of `[X]ᶜ` on `ℝ≥0` where that path is nondecreasing and continuous, which holds almost
  surely, and the zero measure elsewhere. For continuous X, `[X]ᶜ = [X]`.
- For convex f, `J^f_t = Σ_{s≤t}(f(X_s) − f(X_{s−}) − f′₋(X_{s−})ΔX_s)`. Each term is `≥ 0` by
  convexity and is zero unless `ΔX_s ≠ 0`; the sum is almost surely finite (§1.5). `J^a` is `J^f`
  for `f(x) = |x − a|`; its term at s is `2|X_s − a|` when `sgn(X_s − a) ≠ sgn(X_{s−} − a)` and 0
  otherwise.
- A version of a process indexed by a parameter (a level a, or b in §1.6) agrees, for each fixed
  value of the parameter, with the given process at all times outside a null set depending on that
  value.

## Layer 1: Semimartingale calculus and convex functions

### 1.1 The integral and the brackets of a real semimartingale

This section fixes the integral and the brackets in which the targets are stated, and lists the
properties of them that the routes use, each with the supplier section that states it. It has no
target of its own.

For an admissible g the process `g(X₋)`, `(s, ω) ↦ g(X_{s−}(ω))`, is predictable (X₋ is adapted
and left-continuous) and, on `(0, τₙ]` with `τₙ = inf{t : |X_t| ≥ n}`, bounded by the supremum of
`|g|` on `[−n, n]`, since `|X_{s−}| ≤ n` there (the times of SemimartingaleIntegration §8.1
target 11). So it is locally bounded and lies in `L(X)` (SemimartingaleIntegration §5.3
target 3), and `∫ g(X₋) dX` is its integral `semimartIntegral`. By the definition in
SemimartingaleIntegration §5.3 that integral is `Z − Z_0` for a semimartingale Z chosen once and
for all, so it vanishes at time 0, and it is itself a semimartingale (target 1): for every ω its
path is càdlàg and starts at 0. These two path properties hold for every ω; each property below
holds almost surely or up to indistinguishability, as stated, and is used in that form. Integrals
`∫ V dY` of bounded predictable V against another semimartingale Y (a part of X in §§1.6 and 3.4)
are the integrals of SemimartingaleIntegration §5.3 in the same way. Each property below holds
in the same form, with the same supplier target, with any real semimartingale Y in place of X,
and `(∫ V dY)^τ = ∫ V dY^τ` up to indistinguishability for a stopping time τ
(SemimartingaleIntegration §5.4 target 3).

- Jumps: almost surely `Δ(∫ g(X₋) dX)_t = g(X_{t−}) ΔX_t` for all t
  (SemimartingaleIntegration §5.4 target 2).
- Linearity: `∫ (g + c h)(X₋) dX = ∫ g(X₋) dX + c ∫ h(X₋) dX` up to indistinguishability, and
  `∫ 1 dX = X − X_0` up to indistinguishability (SemimartingaleIntegration §5.3 targets 6 and 3).
- Locality: for a time u and a stopping time τ with `g(X_{s−}) = h(X_{s−})` for `u < s ≤ τ`, almost
  surely the increments of the two integrals agree on `[u, τ]` (SemimartingaleIntegration §5.4
  targets 3–4, stopping and locality, applied at u and at τ).
- Dominated convergence: if admissible `gₙ → g` pointwise with `|gₙ| ≤ C_R` on `[−R, R]` for all n
  and R, then `∫ gₙ(X₋) dX → ∫ g(X₋) dX` uniformly on compacts in probability
  (SemimartingaleIntegration §5.4 target 8, the `gₙ(X₋)` being dominated by `φ(X₋)` with
  `φ = supₙ |gₙ|` admissible, with §5.1 target 2 and §4.5 target 1 from the Émery topology to
  uniform convergence on compacts in probability).
- Integrators of finite variation: if `X = Y + A` with Y a semimartingale and A adapted of finite
  variation, then `∫ g(X₋) dX = ∫ g(X₋) dY + ∫ g(X₋) dA` up to indistinguishability, the last
  integral being the pathwise Stieltjes integral (SemimartingaleIntegration §5.4 targets 1 and 5).
- Brackets: almost surely `[X]` is càdlàg and nondecreasing and `Σ_{s≤t}(ΔX_s)²` is finite for all
  t (SemimartingaleIntegration §8.2 target 3); almost surely `[X]ᶜ` is nondecreasing and has no
  jumps (SemimartingaleIntegration §8.3 target 2). So almost surely `d[X]ᶜ` is finite on bounded
  intervals and has no atoms.
- Brackets of integrals: for a semimartingale Y and bounded predictable V, almost surely
  `[∫ V dY]_t = ∫_(0,t] V_s² d[Y]_s` (SemimartingaleIntegration §8.5 target 7); adding a continuous
  adapted process of finite variation to a continuous semimartingale does not change its bracket
  (SemimartingaleIntegration §8.3 target 1).
- Itô's formula: for f of class C², almost surely for all t,
  `f(X_t) = f(X_0) + ∫ f′(X₋) dX + ½∫_(0,t] f″(X_s) d[X]ᶜ_s + J^f_t` (SemimartingaleIntegration
  §9.1 target 4, rewritten with `d[X] = d[X]ᶜ + Σ_s (ΔX_s)² δ_s` from SemimartingaleIntegration §8.3
  target 2: the series `Σ f″(X_{s−})(ΔX_s)²` converges absolutely since f″ is bounded on the
  compact closure of the path on `[0, t]`, and `X_{s−}` may be replaced by `X_s` against the
  atomless `d[X]ᶜ`).
- Local martingales: if M is a continuous local martingale and V is bounded and predictable, then
  `∫ V dM` is a local martingale (SemimartingaleIntegration §5.6 target 3), without jumps by the
  jump property.

*Needs:* SemimartingaleIntegration §§4.5, 5.1, 5.3, 5.4, 5.6, 8.1, 8.2, 8.3, 8.5, 9.1.

### 1.2 Meyer's decomposition

For convex f, `f(X_t) − ∫_(0,t] f′₋(X_{s−}) dX_s` is almost surely increasing in t (Lowther 2020a,
Lemma 1; Gubinelli 2020a, Lemma 1 for continuous X).

- Consequently `f(X)` is the sum of a stochastic integral and an adapted càdlàg increasing process,
  hence a semimartingale (SemimartingaleIntegration §8.1 target 12, an adapted càdlàg process with
  paths of locally bounded variation is a semimartingale; Lowther 2020a, Corollary 2).

*Needs:* §1.1; SemimartingaleIntegration §8.1.

Route. `f′₋` is increasing, hence admissible. For f convex and C², Itô's formula of §1.1 gives the
increment over `(s, t]` as `½∫ f″(X) d[X]ᶜ` plus the terms of `J^f` in `(s, t]`, all nonnegative.
For general convex f put `fₙ(x) = ∫ f(x − y/n) θ(y) dy` with θ a nonnegative C² function supported
in a compact subset of `(0, ∞)` with integral 1. Then `fₙ` is convex and C², `fₙ → f` pointwise,
and `fₙ′(x) → f′₋(x)` because `f′₋` is left-continuous and `fₙ′(x) = ∫ f′₋(x − y/n) θ(y) dy`; the
`fₙ′` are bounded on bounded sets uniformly in n. Dominated convergence gives, for each `s < t`,
the inequality between the two values almost surely; taking s, t rational and using
right-continuity of every term gives monotonicity outside one null set.

### 1.3 Integrals over a level set have finite variation

For every level a, the process `∫ 1{X₋ = a} dX` has almost surely locally bounded variation
(Lowther 2020a, Corollary 3).

*Needs:* §1.2.

Route. Let `f(x) = (x − a)⁺`, with right derivative `f′₊ = 1{· ≥ a}` and left derivative
`f′₋ = 1{· > a}`. The route of §1.2 with the mollifier `x ↦ ∫ f(x + y/n) θ(y) dy`, whose
derivatives converge to the right-continuous `f′₊`, shows that `f(X_t) − ∫ f′₊(X₋) dX` is also
almost surely increasing. By linearity `∫ 1{X₋ = a} dX = ∫ f′₊(X₋) dX − ∫ f′₋(X₋) dX` is the
difference of the two increasing processes of §1.2 (Lowther 2020a, Corollary 3, obtains the same
from §1.2 applied to `−X`).

### 1.4 A continuous local martingale spends no integral at a level

If X is a continuous local martingale, then `∫ 1{X = a} dX = 0` up to indistinguishability, for
every a (Lowther 2020a, Corollary 4).

*Needs:* §1.3; SemimartingaleIntegration §8.1; GeneralTheoryOfProcesses §4.6.

Route. By §1.1 the integral is a local martingale, null at 0, without jumps (its jumps are
`1{X₋ = a}ΔX = 0`); by §1.3 its paths have almost surely locally bounded variation, so it is
indistinguishable from an adapted process of finite variation (SemimartingaleIntegration §8.1,
target 12), which is again a local martingale since `𝓕` is complete; a local martingale of finite
variation without jumps, null at 0, is evanescent (GeneralTheoryOfProcesses §4.6, target 10).

**Checks.**

- For Brownian motion `∫ 1{B = a} dB` has bracket `∫ 1{B_s = a} ds`, whose expectation is
  `∫ P(B_s = a) ds = 0`; this agrees with the theorem.
- Negative control (local martingale hypothesis): `Y = √2 B − I` of the §2.1 Checks is a
  continuous semimartingale, not a local martingale, and `∫ 1{Y = 0} dY = −I`, which is not 0
  (`E(−I_1) = 2/√π`).

### 1.5 The continuous part of a convex function of a semimartingale

For convex f, the process `A^f_t = f(X_t) − f(X_0) − ∫ f′₋(X₋) dX − J^f_t` is almost surely
continuous, increasing and zero at time 0 (Lowther 2020a, Lemma 5).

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

### 1.6 Integrals of a parametrized family of integrands

Let μ be a finite measure on ℝ and `h : ℝ × ℝ → ℝ` bounded and Borel, and put
`H(x) = ∫ h(b, x) μ(db)`, a bounded Borel function. There is a function
`Z : ℝ × ℝ≥0 × Ω → ℝ`, measurable for the product of the Borel σ-algebras of ℝ and `ℝ≥0` with F,
with `t ↦ Z(b, t, ω)` càdlàg for every b and ω, such that for every b the process `Z(b, ·)` is
indistinguishable from `∫ h(b, X₋) dX`. For every such Z and every time t, almost surely
`∫ |Z(b, t)| μ(db) < ∞` and `∫ Z(b, t) μ(db) = ∫_(0,t] H(X_{s−}) dX_s` (Lowther 2020d, Lemma 4 and
Theorem 5, for every bounded integrand measurable for the product of the predictable σ-algebra and
a parameter σ-algebra, with a route through Itô's formula; the route here goes through a
decomposition of X).

*Needs:* §1.1; SemimartingaleIntegration §§2.3, 3.1, 4.7; GeneralTheoryOfProcesses §4.3.

Route. Let `|h| ≤ C`. Write `X = X_0 + N + A` with N an adapted càdlàg locally square-integrable
martingale and A adapted of finite variation (SemimartingaleIntegration §3.1 target 5). For a
bounded predictable V, `∫ V dX = ∫ V dN + ∫ V dA` up to indistinguishability, the last integral
pathwise (SemimartingaleIntegration §4.7 target 4, with §5.3 target 3 for the integral of §5.3).

The part of finite variation. `Z^A(b, t, ω) = ∫_(0,t] h(b, X_{s−}(ω)) dA_s(ω)` is defined for every
`(b, t, ω)`, càdlàg in t, and bounded by C times the variation of `A(ω)` on `[0, t]`. For fixed t
it is measurable in `(b, ω)` (GeneralTheoryOfProcesses §4.3 targets 3 and 4, the parameter space
being `(0, t]` and the random measures `dA(ω)`, with `(b, ω)` in place of ω), so it is jointly
measurable by right-continuity in t. For every ω and t, Fubini's theorem for μ and the finite
signed measure `dA(ω)` on `(0, t]` gives `∫ Z^A(b, t, ω) μ(db) = ∫_(0,t] H(X_{s−}(ω)) dA_s(ω)`.

The martingale part. Let 𝓗 be the set of bounded Borel h for which there is `Z^N`, jointly
measurable and càdlàg in t, with `Z^N(b, ·)` indistinguishable from `∫ h(b, X₋) dN` for every b,
such that for every t almost surely `∫ |Z^N(b, t)| μ(db) < ∞` and
`∫ Z^N(b, t) μ(db) = (∫ H(X₋) dN)_t`. For `h(b, x) = φ(b)ψ(x)` take `Z^N(b, t, ω) = φ(b) I_t(ω)`,
with I the integral `∫ ψ(X₋) dN`, càdlàg and adapted, hence jointly measurable in `(t, ω)`; the
identity is the linearity of §1.1. 𝓗 is a vector space. Let `hₙ ∈ 𝓗` converge pointwise to h with
`|hₙ| ≤ C`. For each b, `∫ hₙ(b, X₋) dN → ∫ h(b, X₋) dN` uniformly on compacts in probability
(dominated convergence, §1.1), so the limits have a version `Z^N` jointly measurable and càdlàg in
t (Lowther 2020d, Lemma 7: choose for each b, measurably in b, a fast subsequence of the versions
`Zₙ^N` for `hₙ`, and take the limit where it converges uniformly on compacts, 0 elsewhere). Let
`τ_k` be stopping times increasing to ∞ with `N^{τ_k}` square integrable. For bounded predictable
V, `(∫ V dN)^{τ_k} = ∫ V dN^{τ_k}` (§1.1, stopping) is the isometric integral, so
`E(∫_(0,t∧τ_k] V dN)² ≤ E ∫_(0,t∧τ_k] V² d⟨N⟩` (SemimartingaleIntegration §2.3, the extension of
norm at most 1 of the elementary integral, and §4.7 target 2), where `⟨N⟩` is the predictable
quadratic variation and `E⟨N⟩_{τ_k} < ∞`. With `V = (hₙ − h)(b, X₋)` and Tonelli,
`E ∫ |Zₙ^N(b, t ∧ τ_k) − Z^N(b, t ∧ τ_k)|² μ(db) ≤ ∫ E ∫_(0,t∧τ_k] (hₙ − h)(b, X₋)² d⟨N⟩ μ(db)`,
which tends to 0 by dominated convergence, and `E ∫ |Z^N(b, t ∧ τ_k)|² μ(db) ≤ C² μ(ℝ) E⟨N⟩_{τ_k}`.
On `{τ_k ≥ t}` the values at `t ∧ τ_k` are those at t, for every b, for `Z^N` and for `Zₙ^N`.
Hence, almost surely on `{τ_k ≥ t}`,
`∫ |Z^N(b, t)| μ(db) < ∞`, and `∫ Zₙ^N(b, t) μ(db) → ∫ Z^N(b, t) μ(db)` in probability on that
event, while `(∫ Hₙ(X₋) dN)_t → (∫ H(X₋) dN)_t` in probability by dominated convergence
(`Hₙ → H`, `|Hₙ| ≤ C μ(ℝ)`); so the identity passes to h, and `k → ∞` gives `h ∈ 𝓗`. The products
of indicators of Borel sets are a multiplicative class generating the Borel σ-algebra of `ℝ × ℝ`,
so the monotone class theorem for functions gives every bounded Borel h in 𝓗.

Conclusion. `Z = Z^A + Z^N` has the stated measurability and paths, `Z(b, ·)` is indistinguishable
from `∫ h(b, X₋) dX` for each b, and the integrability and the identity at time t add up. If `Z′`
is another such function then, for each t, `{(b, ω) : Z(b, t, ω) ≠ Z′(b, t, ω)}` is measurable
with P-null sections, so by Tonelli almost surely `Z′(b, t) = Z(b, t)` for μ-almost every b, and
the conclusion holds for `Z′`.

**Checks.**

- A path of finite variation with one jump. Let `X_t = −t + N_t`, the path of N having a single
  jump in `[0, 1/2]`, at `1/4`; take `h(b, x) = 1{x > b}`, μ Lebesgue measure on `[−1, 0]` and
  `t = 1/2`. For `b ∈ [−1, 0]`, `∫_(0,1/2] 1{X_{s−} > b} dX_s = −min(1/4, −b) − 1/4 + 1{b < −1/4}`
  (drift on `(0, 1/4)` while `−s > b`, the jump from `X_{1/4−} = −1/4`, drift on `(1/4, 1/2]` where
  `X_{s−} = 1 − s > 0`), whose integral over b is `−7/32 − 8/32 + 24/32 = 9/32`. On the other side
  `H(x) = min(max(x + 1, 0), 1)`, and `∫_(0,1/2] H(X_{s−}) dX_s` is
  `−∫_0^{1/4} (1 − s) ds + H(−1/4) − 1/4 = −7/32 + 24/32 − 8/32 = 9/32`.

### Dependencies

§1.1 uses SemimartingaleIntegration §§4.5, 5.1, 5.3, 5.4, 5.6, 8.1, 8.2, 8.3, 8.5, 9.1; §1.2 uses
§1.1 and SemimartingaleIntegration §8.1; §§1.3, 1.5 use §1.2; §1.4 uses §1.3,
SemimartingaleIntegration §8.1 and GeneralTheoryOfProcesses §4.6; §1.6 uses §1.1,
SemimartingaleIntegration §§2.3, 3.1, 4.7 and GeneralTheoryOfProcesses §4.3.

## Layer 2: The local time at a level

### 2.1 Tanaka's formulas

Define the local time `L^a = A^f` for `f(x) = |x − a|` (§1.5), that is, by Tanaka's formula of the
Summary (Lowther 2020a, Definition 6; Gubinelli 2020a, Theorem 2). By §1.5 it is almost surely
continuous, increasing and zero at time 0. It satisfies, almost surely for all t,

`(X_t − a)⁺ = (X_0 − a)⁺ + ∫ 1{X₋ > a} dX + ½L^a_t + ½J^a_t` and
`(X_t − a)⁻ = (X_0 − a)⁻ − ∫ 1{X₋ ≤ a} dX + ½L^a_t + ½J^a_t`.

*Needs:* §1.5.

Route (proved here; the identities of Lowther 2020a after Definition 6). Linearity of §1.1 gives
`X_t = X_0 + ∫ 1 dX`. Since `x⁺ = (|x| + x)/2`, `x⁻ = (|x| − x)/2` and
`1{x > 0} = (sgn x + 1)/2`, `1{x ≤ 0} = (1 − sgn x)/2`, linearity of the integral turns half of
Tanaka's formula plus or minus half of `X_t − a = X_0 − a + ∫ 1 dX` into the two identities.

**Checks.**

- Finite variation, no local time. Let `X_t = −t + N_t`, where the path of N has a single jump in
  `[0, 1/2]`, at `t = 1/4`, take `a = 0` and `t = 1/2`. Then `X_{1/2} = 1/2`,
  `|X_t| − |X_0| = 1/2`; the integral `∫_(0,1/2] sgn(X_{s−}) dX_s` is `1/4` on `(0, 1/4)` (sign −1,
  `dX = −ds`), `−1` at the jump (sign of `X_{1/4−} = −1/4` is −1, jump +1) and `−1/4` on
  `(1/4, 1/2]`, in total −1; `J^0_{1/2}` is the single term `2|X_{1/4}| = 3/2`. So
  `L^0_{1/2} = 1/2 + 1 − 3/2 = 0`.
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
`X_{s−} ≠ a` (Lowther 2020a, Lemma 7; Gubinelli 2020a, after Remark 3, for continuous X).

*Needs:* §2.1.

Route. Take `a = 0` (replace X by `X − a`). For a time u and `n ≥ 1` let
`τ = inf{t ≥ u : X_t < 1/n}`, a stopping time since `𝓕` is right-continuous. For `u < s ≤ τ` the
left limit satisfies `X_{s−} ≥ 1/n`, so `sgn(X_{s−}) = 1` and by locality (§1.1, with the constant
integrand 1, whose integral is `X − X_0`) the integral increases on `[u, τ]` by the increment of
X. For `u ≤ t < τ` this is the increment of `|X|`, and `J^0` has no term in `(u, t]` because `X_s`
and `X_{s−}` are both positive there; so L is constant on `[u, τ)` and, being continuous, on
`[u, τ]`. Every time s with `X_{s−} > 2/n` lies in such an interval `(u, τ]` with u rational (the
path stays above `1/n` on a left neighbourhood of s). The same argument with
`inf{t ≥ u : X_t > −1/n}` and the constant integrand −1 treats `X_{s−} < 0`. So `dL` does not
charge `{X₋ ≠ 0}`. The times with `X_s ≠ X_{s−}` form a countable set, which the atomless measure
`dL` does not charge.

### 2.3 Skorokhod's description for continuous semimartingales

If X has continuous paths, then almost surely for all t,
`L^a_t = max(0, sup_{s≤t} Y_s)` with `Y = −|X_0 − a| − ∫ sgn(X − a) dX` (Lowther 2020a, Lemma 10).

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
`L^a_t > 0` at every time t with `X_t ≠ a` (Lowther 2020a, Lemma 15).

*Needs:* §2.1.

Route. With `a = 0`, it suffices to treat one fixed t (both sides are continuous in t; take t
rational and use countable additivity). For `ε > 0` let `τ = inf{s : L_s ≥ ε}`. The process
`|X| − L = ∫ sgn(X) dX` is a local martingale (§1.1) and, stopped at τ, is bounded below by `−ε`,
hence a supermartingale; so `E|X_{t∧τ}| ≤ E L_{t∧τ} ≤ ε P(Ω)`. For `δ > 0`,
`P(L_t < ε, |X_t| > δ) ≤ P(|X_{t∧τ}| > δ) ≤ ε P(Ω)/δ`; let `ε → 0`, then `δ → 0`.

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
(Lowther 2020b, Lemma 1). Such a family is called a jointly measurable version.

*Needs:* §§1.6, 2.1; GeneralTheoryOfProcesses §1.11.

Route. In Tanaka's formula the terms `|X_t − a| − |X_0 − a|` are jointly measurable. §1.6, with
`h(a, x) = sgn(x − a)` (and any μ), gives a version of `∫ sgn(X₋ − a) dX` measurable in
`(a, t, ω)` and càdlàg in t. The jumps of X are exhausted by countably many stopping times
(GeneralTheoryOfProcesses §1.11), so `J^a_t` is a countable sum of jointly measurable nonnegative
terms. The resulting version `L̃` of the local times is jointly measurable and, for each a, almost
surely continuous and increasing in t. The set A of `(ω, a)` where `t ↦ L̃^a_t(ω)` restricted to
the rational times is increasing, zero at 0 and uniformly continuous on bounded sets is measurable
(countably many conditions); on A let `L^a_t(ω)` be the continuous extension of that restriction,
a limit along rational times and so measurable, and off A let it be 0. For each a, almost surely
`(ω, a) ∈ A` and `L^a = L̃^a`, so L is the required family.

### 3.2 The Meyer–Itô–Tanaka formula

For convex f and a jointly measurable version L, for every t almost surely
`f(X_t) = f(X_0) + ∫ f′₋(X₋) dX + ½∫ L^a_t f″(da) + J^f_t`, the integral in a being finite
(Lowther 2020b, Theorem 2).

- For f a difference of two convex functions the formula holds with the signed measure `f″(da)`,
  by linearity; for f of class C¹ with `f′` absolutely continuous on bounded intervals,
  `f″(da) = f″(a) da`.

*Needs:* §§1.6, 2.1, 2.2, 3.1.

Route. Suppose first that `f′₋` is bounded and `f(x) → 0` as `x → −∞`. Then `f′₋` tends to 0 at
`−∞` (a nonzero limit c would make f tend to `+∞` if `c < 0` and to `−∞` if `c > 0`), so
`f′₋(y) = f″((−∞, y))` for every y, f is absolutely continuous with `f(x) = ∫_(−∞,x) f′₋(y) dy`,
and by Tonelli `f(x) = ∫ (x − b)⁺ f″(db)`, `f′₋(x) = ∫ 1{x > b} f″(db)`; f″ is a finite measure. Fix
t and integrate the first identity of §2.1 at level b against `f″(db)`: the left side and the
first term give `f(X_t)` and `f(X_0)`; §1.6, with `h(b, x) = 1{x > b}` and `μ = f″`, turns the
integrals into `∫ f′₋(X₋) dX`, the version of §1.6 being integrable in b; Tonelli over the
countably many jump times turns the jump sums into `J^f_t`; and the local-time term is then
integrable in b and equal to `½∫ L^b_t f″(db)` by the choice of version (for f″-almost every b,
almost surely, by Tonelli). A linear function satisfies the formula with `f″ = 0`, so it holds when
`f″` vanishes outside a bounded interval. For general convex f and `K > 0`, replace f by the
convex function equal to f on `[−K, K]` and affine outside; the two formulas agree on
`{sup_{s≤t}|X_s| < K}` (locality, §1.1, and §2.2 for the local times), and `K → ∞`.

**Checks.**

- `f(x) = |x − b|`: `f″ = 2δ_b`, and the formula is Tanaka's formula with `L^b_t` in place of the
  local time, which the version equals almost surely for this b.
- `f(x) = x²`: `f″(da) = 2 da` and the jump term is `Σ (ΔX)²`; comparison with Itô's formula gives
  `∫ L^a_t da = [X]ᶜ_t`. For Brownian motion, `∫ L^a_1 da = 1`.

### 3.3 The occupation-time formula

For a jointly measurable version L, outside one null set, for every time t and every Borel
`g : ℝ → [0, ∞]`, `∫_(0,t] g(X_s) d[X]ᶜ_s = ∫ g(a) L^a_t da` (Lowther 2020b, Theorem 3, for each t
and g; Gubinelli 2020a, Corollary 5, for continuous X with one null set).

*Needs:* §3.2.

Route (the passage to one null set is proved here). For continuous `g ≥ 0` with compact support
let f be convex and C² with `f″ = g`; comparing §3.2 with Itô's formula of §1.1 (the integrals
`∫ f′(X₋) dX` are the same process) gives the formula for this g at each t, almost surely. With
`f(x) = x²` the same comparison gives `∫ L^a_t da = [X]ᶜ_t < ∞` almost surely (§3.2 Checks). Fix a
countable family of continuous compactly supported `gₙ ≥ 0` such that every continuous compactly
supported `g ≥ 0` is a uniform limit of members supported in one bounded interval. Outside a null
set the formula holds for all `gₙ` and all rational t, and `∫ L^a_T da < ∞` for all integers T.
Both sides are continuous in t (no atoms of `d[X]ᶜ`; L continuous in t and dominated by `L^a_T`),
so the formula holds for all t. For fixed ω and t the two sides are finite measures in g on ℝ
agreeing on the `gₙ`, hence on all continuous compactly supported g, hence equal as measures.

**Checks.**

- Brownian motion: `d[B]ᶜ = ds`, and the formula becomes the occupation normalization
  `∫_0^t g(B_s) ds = ∫ g(a) L^a_t da` of StochasticCalculus §6.6.
- `X_t = −t + N_t` (finite variation): `[X]ᶜ = 0`, so `L^a_t = 0` for almost every a; with §2.1
  this agrees with the computed `L^0_{1/2} = 0`.

### 3.4 Regularity in the level for continuous semimartingales

Let X be continuous, with decomposition `X = X_0 + M + A`, M a continuous local martingale and A a
continuous adapted process of finite variation, `M_0 = A_0 = 0` (StochasticCalculus §4.3). The local
times have a jointly measurable version L such that, for every ω and every `T ≥ 0`, the map
`a ↦ (L^a_t(ω))_{t≤T}` is right-continuous with left limits for the uniform metric on `[0, T]`,
and almost surely, for all a and t, `L^a_t − L^{a−}_t = 2∫_(0,t] 1{X_s = a} dA_s`, where `L^{a−}`
is the left limit in the level (Lowther 2020c, Theorem 3, proved through Theorem 6 and Lemmas 7–8;
Gubinelli 2020b, Theorem 2).

*Needs:* §§2.1, 3.1, 3.3; StochasticCalculus §4.3; Tau Ceti
`ProbabilityTheory.IsAEKolmogorovProcess.exists_continuous_modification`.

Route. Write `U^a = ∫ 1{X > a} dM`, an integral of §5.3 of SemimartingaleIntegration against the
semimartingale M, and `B^a_t = ∫_(0,t] 1{X_s > a} dA_s`, pathwise. By §1.1 (integrators of finite
variation) `∫ 1{X > a} dX = U^a + B^a`, so the first identity of §2.1 (no jumps) reads
`½L^a_t = (X_t − a)⁺ − (X_0 − a)⁺ − U^a_t − B^a_t`. Localize by
`τ_n = inf{t : |X_t − X_0| + [M]_t + V_t ≥ n}`, V the variation of A, and fix `N ≥ 0`.

The martingale term. For `a < b`, `U^a − U^b = ∫ 1{a < X ≤ b} dM` is a continuous local martingale
null at 0 (§1.1) with bracket `∫ 1{a < X ≤ b} d[M] = ∫ 1{a < X ≤ b} d[X]ᶜ = ∫_a^b L^x dx`, almost
surely at all times (§1.1: `[M] = [X] = [X]ᶜ`; §3.3 with `g = 1_{(a,b]}`, L a jointly measurable
version, §3.1). By the Burkholder–Davis–Gundy inequality (StochasticCalculus §4.3) and Jensen's
inequality, for `p > 2` and `σ = τ_n ∧ N`,
`E sup_{t≤σ} |U^a_t − U^b_t|^p ≤ C_p E (∫_a^b L^x_σ dx)^{p/2}`, which is at most
`C_p (b − a)^{p/2} sup_x E (L^x_σ)^{p/2}`.
Since `0 ≤ L^x_σ ≤ 2(|X_σ − X_0| + |U^x_σ| + V_σ)` and `[U^x]_σ ≤ [M]_σ ≤ n`, the same inequality
bounds `sup_x E (L^x_σ)^{p/2}` by a constant depending on n and p. Kolmogorov's criterion (Tau
Ceti, on `ℝ≥0`, exponent `p/2 > 1`, with values in the complete separable space of continuous
paths on `[0, N]` with the uniform metric, applied to `a ↦ (U^{c+a})^σ` and `a ↦ (U^{c−a})^σ` for
a version of `U^a` with continuous paths (M is continuous; jumps, §1.1)) gives a version of
`(U^a)^σ` continuous in a for the uniform metric. Versions for different n and N agree, almost
surely, wherever both are defined, and glue into a version Û of U continuous in `(t, a)`.

The finite-variation term. For every ω such that A has a continuous path of finite variation, and
`a < b`, `sup_{t≤T} |B^a_t − B^b_t| ≤ ∫_(0,T] 1{a < X_s ≤ b} dV_s`, which tends to 0 as `b ↓ a`
with a fixed; and `sup_{t≤T} |B^{a′}_t − ∫_(0,t] 1{X_s ≥ a} dA_s| → 0` as `a′ ↑ a`, by dominated
convergence against `dV`. So `a ↦ B^a` is right-continuous with left limits
`B^{a−}_t = ∫_(0,t] 1{X_s ≥ a} dA_s` for the uniform metric on `[0, T]`, and each `B^a` is
continuous in t.

Conclusion. `L̂^a_t = 2((X_t − a)⁺ − (X_0 − a)⁺ − Û^a_t − B^a_t)` is continuous in t, right-
continuous with left limits in a uniformly on `[0, T]`, and for each a a version of `L^a`. It is
zero at 0 and `Û^a_0 = 0` for all a by continuity, and outside a null set increasing in t for a in
a countable dense set, hence for all a by right-continuity in a. Its jump in the level is
`2(B^{a−}_t − B^a_t) = 2∫_(0,t] 1{X_s = a} dA_s`. Setting `L̂ = 0` on a measurable null set
containing the exceptional ω gives the version; it is jointly measurable, being continuous in t
and right-continuous in a.

**Checks.**

- Reflected Brownian motion. `X = |B|`, B a Brownian motion from 0: `X = ∫ sgn(B) dB + L^0(B)` by
  §2.1 for B and §1.4, so `A = L^0(B)`, and `dL^0(B)` is carried by `{B = 0} = {X = 0}` (§2.2).
  The jump at the level 0 is `2∫ 1{X = 0} dL^0(B) = 2L^0(B)`, and indeed `L^x(X) = 0` for `x < 0`
  while `L^0(X) = 2∫ 1{X = 0} dX = 2L^0(B)` by the first identity of §2.1 (`X⁺ = X`) and §1.4 for B.
  The version is right-continuous at 0: for `x > 0`, `L^x(X) = L^x(B) + L^{−x}(B)` by §3.3 applied
  to g supported in `(0, ∞)`, which tends to `2L^0(B)` as `x ↓ 0`.
- The convention at 0. `Y = √2 B − I` of the §2.1 Checks has `M = √2 B`, `A = −I`, `L^x(Y) = 0`
  for `x < 0` and `L^0(Y) = 2(−I)`; the jump `2∫ 1{Y = 0} d(−I) = 2(−I)` agrees, `d(−I)` being
  carried by `{Y = 0}`. The left local time (convention `sgn(0) = 1`) is 0 at the level 0: it is
  the left limit in the level, not the version of the theorem.

### 3.5 Continuity in the level for continuous local martingales

If X is a continuous local martingale, the local times have a jointly measurable version that is
continuous in `(t, a)` for every ω (Lowther 2020c, Theorem 1; Gubinelli 2020b, Theorem 2).

*Needs:* §3.4; StochasticCalculus §4.3.

Route. The decomposition of StochasticCalculus §4.3 is unique, and `X = X_0 + (X − X_0) + 0` is
one, so `A = 0` up to indistinguishability. Outside a measurable null set the version of §3.4 then
has no jumps in the level, so `a ↦ (L^a_t)_{t≤T}` is continuous for the uniform metric for every
T, and L is continuous in `(t, a)`; set it to 0 on the null set.

**Checks.**

- Negative control (local martingale hypothesis): `X = |B|` is a continuous semimartingale whose
  local times jump by `2L^0(B)` at the level 0 (§3.4 Checks), with `E L^0_1(X) = 2√(2/π) > 0`
  while `L^x_1(X) = 0` for `x < 0`: no version is continuous in a at 0.

### 3.6 The local time as a density of occupation

For a jointly measurable version L continuous in `(t, a)`, almost surely, for all t and a,
`L^a_t = lim_{ε→0+} (2ε)⁻¹ ∫_(0,t] 1{|X_s − a| < ε} d[X]ᶜ_s` (Gubinelli 2020b, Corollary 3).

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

§3.1 uses §§1.6, 2.1 and GeneralTheoryOfProcesses §1.11; §3.2 uses §§1.6, 2.1, 2.2, 3.1; §3.3
uses §3.2; §3.6 uses §3.3; §3.4 uses §§2.1, 3.1, 3.3, StochasticCalculus §4.3 and Tau Ceti's
Kolmogorov–Chentsov theorem; §3.5 uses §3.4 and StochasticCalculus §4.3.

## Scope and ownership

Owned here: the local time of a real càdlàg semimartingale at each level, defined by Tanaka's
formula, jointly measurable versions of parametrized integrals `∫ h(b, X₋) dX` (§1.6), and the
targets of Layers 1–3.

The setting is time `ℝ≥0` and real-valued X; SemimartingaleIntegration works on a general time
set, but the sources and the level structure use the real half-line. The Meyer–Itô–Tanaka formula
is stated for convex f; differences of convex functions follow by linearity (§3.2). Regularity in
the level (§§3.4–3.5) is stated for continuous X.

Relation to StochasticCalculus. StochasticCalculus §6.6 owns Brownian local time
(`exists_brownian_localTime`: joint continuity, occupation normalization, Tanaka's formula with
`sgn(0) = 0`), the Skorokhod reflection maps and reflected Brownian motion; StochasticCalculus
§7.5 owns the generalized Itô formula for Brownian motion with drift and its applications. None of
these is a target here. StochasticCalculus §3.5 asks for stochastic Fubini on finite parameter and
time spaces under explicit square-integrability (Protter, Chapter IV, Theorems 64–65) and does
not state a version measurable in the parameter. §1.6 states that version and the exchange for
bounded `h(b, X₋)` and a finite measure on ℝ, the form Layer 3 uses. This roadmap proves the
statements corresponding to §6.6 for all semimartingales (Tanaka, §2.1; occupation, §3.3;
regularity in the level, §§3.4–3.5; Itô–Tanaka, §3.2), and the Checks of §§1.4, 3.3 and 3.6
compare them with the Brownian statements: for Brownian motion `L^a` agrees with
StochasticCalculus §6.6's local time, since the two Tanaka integrands differ by `1{B = a}` and
`∫ 1{B = a} dB = 0` (§1.4). In this sense the roadmap can be read as the continuation of
StochasticCalculus from Brownian motion to general semimartingales.

Not treated here: excursion theory (SpectrallyPositiveLevyProcesses Layer 4 for spectrally
positive processes) and Ray–Knight theorems (StableHeightProcess §3.6 for the stable height
process).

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

- `ConvexOn.monotoneOn_leftDeriv`, `ConvexOn.leftDeriv_le_rightDeriv_of_mem_interior`
  (`Mathlib/Analysis/Convex/Deriv.lean`): the left derivative of a convex function on ℝ is
  increasing and at most the right derivative.
- `Monotone.stieltjesFunction`, `StieltjesFunction.measure`
  (`Mathlib/MeasureTheory/Measure/Stieltjes.lean`): the measures `dL^a`, `d[X]ᶜ` on `ℝ≥0` and
  `f″(da)` on ℝ.

### From Tau Ceti

- `ProbabilityTheory.IsAEKolmogorovProcess.exists_continuous_modification`
  (`TauCeti/Probability/Process/Kolmogorov/Chentsov.lean`): a process on `ℝ≥0` with values in a
  complete metric Borel space satisfying Kolmogorov's moment condition with exponent `q > 1` has a
  continuous modification (§3.4).

### From TauCetiRoadmap.SemimartingaleIntegration

- §2.3: the isometric integral against a square-integrable martingale, of norm at most 1 for real
  integrands; §4.7 targets 2 and 4: agreement with it for bounded integrands, and
  `∫ V dX = ∫ V dN + ∫ V dA` for a decomposition with N locally square integrable
  (`ae_stochIntegral_eq_add_stieltjesIntegralProcess`).
- §3.1 target 5: a decomposition `X = X_0 + N + A` with N locally square integrable
  (`IsSemimartingale.exists_isLocallySquareIntegrable`).
- §5.1 target 2 and §4.5 target 1: convergence in the Émery topology implies uniform convergence
  on compacts in probability.
- §5.3: the integral `semimartIntegral` on `L(X)`, a semimartingale vanishing at time 0 (target 1,
  `isSemimartingale_semimartIntegral`, `semimartIntegral_bot`), containing the locally bounded
  predictable processes, with `∫ 1 dX = X − X_0` (target 3), linear in the integrand (target 6);
  §5.4 targets 1–5 and 8: integrators of finite variation
  (`HasFiniteVariation.isSemimartIntegrable`), jumps
  (`IsSemimartIntegrable.ae_jump_semimartIntegral`),
  stopping (`IsSemimartIntegrable.stoppedProcess`), locality
  (`IsSemimartIntegrable.ae_stoppedProcess_congr_left`), linearity in the integrator
  (`IsSemimartIntegrable.add_right`) and dominated convergence
  (`IsSemimartIntegrable.tendstoEmery_of_abs_le`).
- §5.6 target 3: integrals of bounded predictable processes against local martingales are local
  martingales (`IsLocalMartingale.isLocalMartingale_semimartIntegral`).
- §8.1 target 11: integrals of left limits along `τₙ = inf{t : |Y_t| ≥ n}`; target 12: adapted
  càdlàg processes whose paths almost surely have locally bounded variation are indistinguishable
  from adapted processes of finite variation and are semimartingales
  (`exists_hasFiniteVariation_ae_eq`, `isSemimartingale_of_ae_locallyBoundedVariationOn`).
- §8.2: `semimartQuadVariation`, almost surely càdlàg and nondecreasing with summable squared jumps
  (target 3, `IsSemimartingale.ae_monotone_semimartQuadVariation`); §8.3 target 1:
  brackets with processes of finite variation; target 2: `[X] − Σ(ΔX)²` is almost surely
  nondecreasing without jumps (`IsSemimartingale.ae_monotone_semimartQuadVariation_sub_jumpSqSum`);
  §8.5 target 7: brackets of integrals, `[∫ V dX] = ∫ V² d[X]`
  (`IsSemimartingale.ae_ofReal_semimartQuadVariation_semimartIntegral`).
- §9.1 target 4: Itô's formula for real semimartingales for all times at once
  (`IsSemimartingale.ae_itoFormula_forall`).

### From TauCetiRoadmap.GeneralTheoryOfProcesses

- §1.11 target 6: the jumps of a càdlàg adapted process are exhausted by countably many stopping
  times (`exists_isStoppingTime_jumpSet_eq`).
- §4.3 target 3: measurability of parametric integrals against random measures of finite variation
  (`StronglyMeasurable.integral_vectorMeasure_prod_left`); target 4: measurability of the random
  Stieltjes measures of a process of finite variation
  (`HasFiniteVariation.stronglyMeasurable_stieltjesMeasureIic_apply`).
- §4.6 target 10: a local martingale of finite variation without jumps, vanishing at time 0, is
  evanescent.

### From TauCetiRoadmap.StochasticCalculus

- §4.3: the decomposition `X = X_0 + M + A` of a continuous semimartingale, unique, with M a
  continuous local martingale and A continuous adapted of finite variation; `continuous_bdg`, the
  Burkholder–Davis–Gundy inequalities for continuous local martingales,
  `E sup_{s≤τ}|M_s|^p ≤ C_p E [M]_τ^{p/2}`.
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
  https://almostsuremath.com/2020/10/26/local-time-continuity/ — Theorems 1, 3 and 6, Lemmas 7–8.
- George Lowther (2020d), *The stochastic Fubini theorem*, Almost Sure blog, 7 October 2020,
  https://almostsuremath.com/2020/10/07/the-stochastic-fubini-theorem/ — Lemmas 4 and 7,
  Theorem 5.
- Massimiliano Gubinelli (2020a), *Stochastic Analysis SS2020, Lecture 15: Ito–Tanaka formula and
  local times of semimartingales*, University of Bonn,
  https://mgubi.org/store/iam/stochastic-analysis-ss20/sa-ss20-script-15.pdf — Lemma 1,
  Theorem 2, Corollary 5.
- Massimiliano Gubinelli (2020b), *Stochastic Analysis SS2020, Lecture 16: Regularity of local times
  and reflected Brownian motion*, University of Bonn,
  https://mgubi.org/store/iam/stochastic-analysis-ss20/sa-ss20-script-16.pdf — Theorem 2,
  Corollary 3.
