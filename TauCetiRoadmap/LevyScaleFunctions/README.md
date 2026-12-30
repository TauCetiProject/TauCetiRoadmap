# Roadmap: Scale functions and two-sided exit for spectrally negative Lévy processes

**Summary.** Start a Lévy process with no positive jumps at
`x ∈ [0,b]`, `b > 0`, excluding almost surely nonincreasing paths.
What is the chance that it goes above `b` before going below zero? What
does it earn before it leaves if the reward depends on its position? A
single family of functions `W_q`, `q ≥ 0`, answers both questions. We construct
it from a positive measure, identify the discounted exit probabilities
and occupation densities even at zero discount, and determine the
large-barrier asymptotics. At the critical index one the usual power
limit can say only that the lower exit probability tends to zero.
Under a logarithmic increment condition we recover its first
nonzero term for starts at a fixed fraction of the interval.

Layer 1 builds on the Laplace exponent in SpectrallyPositiveLevyProcesses.
Layer 2 uses its one-sided passage law, the restart property from
LevyProcesses and the coordinate paths of SkorokhodSpace. Layer 3
uses the Tauberian theorems in InfinitelyDivisibleLawsAndTriangularArrays
and DeHaanTheory.

## Conventions

- Use the coordinate process `X` under a probability law `Q` on
  `Cadlag ℝ` with the coordinate σ-algebra and the right-continuous
  hull of the canonical filtration. `Driver Q` means that `X` is a
  spectrally positive Lévy process in the sense of
  SpectrallyPositiveLevyProcesses. It starts at zero, has no negative
  jumps and is not almost surely nondecreasing. This includes `X_t = −dt`
  for `d > 0`. Our process is `Y_t = x − X_t`. Write `E_x` for expectation
  with this shift. Time is nonnegative, space and transform parameters
  are real, and all densities refer to Lebesgue measure.
- `ψ(s) = log E exp(−s X₁)` for `s ≥ 0` and `Φ(q)` is the largest
  nonnegative solution of `ψ(s) = q`, for `q ≥ 0`. In particular `Φ(0)`
  can be positive. `ν` is the Lévy measure of `X` on `(0,∞)`, `σ²` the
  Gaussian variance coefficient, with jumps compensated up to and
  including size one. We use `W` for `W₀`.
- The Lean prototype spells out the coordinate σ-algebra and the
  reflected passages on the library path type. For local use after import,
  activate `attribute [local instance] TauCetiRoadmap.LevyScaleFunctions.coordSpace`.
  This is the coordinate measurable space on `TauCeti.Cadlag ℝ`, also used
  by PositiveSelfSimilarMarkovProcesses. For measure-valued
  transforms the variable of integration belongs to `ℝ≥0`. All real
  integral identities include finiteness of both sides. A transform
  of a measure requires integrability of its kernel.

## Layer 1: Constructing the scale functions

### 1.1 A positive representing measure

Construct the unique locally finite measure `U_q` on `[0,∞)` with

$$
\int_{[0,\infty)} e^{-sy}\,U_q(dy)
=\frac{s}{\psi(\Phi(q)+s)-q},\qquad s>0.
$$

Prove `U_q[0,y] > 0` and `U_q{y} = 0` for every `y > 0`. Keep the
possible atom at zero.

**Route.** Put `p = Φ(q)` and `k = ψ′(p+)`. Convexity at the largest
root gives `0 ≤ k < ∞`. At `p = 0`, the difference quotients are
nonnegative, bounded above near zero, and monotone convergence in
the large jumps gives a finite first moment there. Divide the
Lévy–Khintchine difference by `s`. The reciprocal of the proposed
transform becomes

$$
k+\frac{\sigma^2s}{2}
+\int_0^\infty(1-e^{-sy})\left(\int_{(y,\infty)}e^{-pz}\,\nu(dz)\right)dy.
$$

Use Tonelli after removing the linear term. The inner tail is a
Lévy density for a subordinator, by the small-jump second moment
and the tilted large-jump first moment. Write `ρ` for the measure with
this density. Take the triplet with jump measure `ρ`, Gaussian part
zero and drift `σ²/2 + ∫_(0,1] y ρ(dy)`. Realize its time-one law by
`TauCeti.LevyTriplet.exists_hasLevyTriplet` and its path law by
SkorokhodSpace §4.4. This gives a subordinator `S` with uncompensated
drift `σ²/2`. The display is `k` plus its `TauCeti.laplaceExponent`.
Integrate its time laws against
`exp(−kt) dt`. The transform proves local finiteness and right
continuity at time zero gives positive mass near zero. The denominator
`ψ(p+s)−q` is strictly positive for every `s > 0`. Thus `k = 0` forces
the subordinator to be nonzero. Tilt by `exp(−y)` and use finite
Laplace uniqueness for uniqueness of `U_q`.

The jump activity to test is that of `S`. Its total jump intensity
is `∫ z exp(−pz) ν(dz)` by Tonelli. If this is infinite, the laws
of `S_t` are diffuse for `t > 0`. For finite intensity each nonempty
jump sum has a density and the no-jump atom is at `σ²t/2`. Integration
in time can retain that atom only at zero. This includes the zero
subordinator when `k > 0`. The original process can have infinitely
many jumps while this intensity is finite. For instance `ν(dz) =
exp(−z) dz/z` has finite first moment.

*Needs:* SpectrallyPositiveLevyProcesses §§1.1–1.3, InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.5–3.6, LevyProcesses §§3.1–3.2, SkorokhodSpace §4.4, Tau Ceti uniqueness of Laplace transforms, Mathlib Tonelli.

**Check.** For `ψ(s) = ds`, `U_q` is mass `1/d` at zero. For
`ψ(s) = s²`, `U₀` is Lebesgue measure.

### 1.2 Existence, uniqueness and the origin

For every `q ≥ 0` there is a unique nondecreasing function `W_q`,
zero on the negative axis, continuous on `[0,∞)`, positive for `x > 0`,
satisfying

$$
\int_0^\infty e^{-sx} W_q(x)\,dx
=\frac{1}{\psi(s)-q},\qquad s>\Phi(q).
$$

Prove `scale_eq_mass` for any representing measure in §1.1. On
`[0,∞)` the function equals `exp(Φ(q)x) U_q[0,x]`, with zero mass
on the empty interval when `x < 0`. The canonical `scaleFn` selects
this function under the hypotheses (`scaleFn_spec`). Its definition uses
the predicate alone, independently of any proof of existence. Prove
`W_q(0) = lim_(s→∞) s/ψ(s)`. This is zero if `σ² > 0` or the small
jumps have infinite first moment. Otherwise it is `1/d`, where
`d > 0` is the linear drift of `−X` after uncompensating the jumps.

**Route.** Use `laplaceTransform_eq_mul_integral_massFunction` from
InfinitelyDivisibleLawsAndTriangularArrays §6.4 at `s−Φ(q) > 0`.
Section 1.1 gives the required kernel integrability. The factor
`s−Φ(q)` cancels, giving the transform of `exp(Φ(q)x) U_q[0,x]`.
To prove uniqueness,
tilt both densities by a fixed exponential above the threshold, apply
uniqueness of finite Laplace transforms and use right continuity.
For the origin send the transform argument in §1.1 to infinity under
an integrable exponential bound. Apply the supplier's dichotomy for
`ψ(s)/s`. In the finite-variation case the subordinator exclusion
forces `d > 0`.

*Needs:* §1.1, SpectrallyPositiveLevyProcesses §§1.1–1.2, InfinitelyDivisibleLawsAndTriangularArrays §6.4, Tau Ceti uniqueness of Laplace transforms.

**Check.** The drift gives `W_q(x) = exp(qx/d)/d` for `x ≥ 0`. Thus
continuity on the whole line and strict increase at `q = 0` would
both fail.

### 1.3 Dependence on the discount

For `q,r ≥ 0` and every real `x`,

`W_q(x) − W_r(x) = (q−r) ∫_(0,x] W_q(x−y) W_r(y) dy`,

with the interval empty for `x ≤ 0`. In particular `W_q` increases
weakly in `q` (`discount_mono`) and tends to `W` uniformly on every compact interval as
`q ↓ 0`.

**Route.** Multiply the transforms above the larger root. The convolution
is continuous on the positive half-line by local boundedness and
dominated convergence, with limit zero on the right at zero. Apply
tilted uniqueness to the rearranged identity of nonnegative functions
for `q ≥ r`. On `[0,b]` bound the difference at `r = 0`, `q ≤ 1` by
`qb W₁(b)²`. Both functions vanish on the negative axis, so the
bound suffices on arbitrary compact sets (`discount_limit`).

*Needs:* §1.2, Mathlib Fubini and dominated convergence.

**Check.** For `ψ(s) = s²`, `W(x) = x` and
`W_q(x) = sinh(√q x)/√q` on `x ≥ 0` for `q > 0`.

## Layer 2: First exit and occupation

### 2.1 Paths and stopping

Write `A = inf{t ≥ 0 | Y_t > b}`, `B = inf{t ≥ 0 | Y_t < 0}` with
`inf ∅ = ∞`. Prove joint measurability in `(x,b,w)` for `A` and `(x,w)` for `B`,
and the stopping-time property at fixed `x,b` (`measurable_passages`).
On the underlying path of `X`, these are respectively
`firstPassageBelow (b−x)` from SpectrallyPositiveLevyProcesses §2.1
and `Cadlag.firstPassage x` from SkorokhodSpace §3.2.
For `x ≤ b`, specialize the former roadmap's §§2.1–2.2 at distance
`b−x` to obtain `Y_A = b` almost surely on finite passage and
`E_x[exp(−qA) 1_{A<∞}] = exp(−Φ(q)(b−x))`. For `b > 0` and
`0 ≤ x ≤ b`, `τ = min(A,B)` is finite almost surely, has finite mean
and there is almost surely no tie. Record the restart law `lower_restart`. On `{B < A}`, even after
restricting to any Borel condition on `(B,Y_B)`, the image under
`w ↦ (w(B+t)−w(B))_{t≥0}` is `Q` multiplied by the probability of
that restricted event. Identify the integral of the zero-discount
payment with the probability of strict victory (`pay_zero`).

**Route.** Rational tests decide passage strictly before a deterministic
time. Take the right-continuous hull for stopping. There is `ε > 0` with `P(−X₁ > ε) > 0` since `ψ`
takes positive values. Consecutive independent unit increments exceeding
`ε` across a block longer than `b/ε` force exit if still alive. This
gives a geometric tail on blocks. Right continuity puts `Y_B ≤ 0` on
finite lower passage. Thus `passages` gives both integrability of the
real lifetime and almost sure finiteness of the extended one.
Apply strong Markov at `τ`, localizing at `τ ∧ n` if required.
The pair `(τ,Y_τ)` is measurable in the stopped past. Since `Y_A=b>0`
on finite upper passage, the event `B < A` agrees almost surely with
`Y_τ ≤ 0`. On this event the pair equals `(B,Y_B)`.

*Needs:* SkorokhodSpace §§1.4–1.5, 3.2, LevyProcesses §5.1, SpectrallyPositiveLevyProcesses §§1.2–1.3, 2.1–2.2.

**Check.** At `x = b`, `A = 0` almost surely even with strict passage,
by the transform with `q > 0`.

### 2.2 Killed above a single barrier

Define `R_q(T,f) = ∫₀^∞ exp(−qt) E_x[f(Y_t) 1_{t<T}] dt`.
For `x ≤ b` and bounded Borel `f` of compact support, prove

$$
R_q(A,f)=\int_{-\infty}^b f(y)
\left[e^{-\Phi(q)(b-x)}W_q(b-y)-W_q(x-y)\right]dy.
$$

Obtain the identity of locally finite measures, including absence of an
atom at the boundary, and absolute integrability for the stated tests.

**Route.** Joint measurability of evaluation on the coordinate space,
from SkorokhodSpace §1.4, and §2.1 make the killed integrands jointly
measurable. Use Tonelli first for nonnegative tests.
Start with `q > 0` and `s > Φ(q)`. Apply
`TauCeti.IsLevyProcessInLaw.condExp_comp_sub_eq_integral` to
`z ↦ exp(−sz)`, using independence of the increment from the
right-continuous past (SpectrallyPositiveLevyProcesses §2.1).
The resulting conditional moment gives a martingale by subtracting
`(ψ(s)−q) ∫₀^t exp(sY_v−qv) dv` from `exp(sY_t−qt)`. Stop at
`A ∧ n`. For the martingale identity use conditional Fubini, justified
on compact time intervals by the fixed-time exponential moment formula.
Each coordinate path is bounded on compact intervals, so the integral
term has continuous paths. Its adaptedness follows from progressive
measurability of the exponential. The martingale is therefore adapted
and right continuous. Apply the bounded stopping result from Tau Ceti.
Before and at passage `Y ≤ b` almost surely. Letting `n` tend to
infinity gives

$$
R_q(A,e^{s\cdot})=\frac{e^{sb-\Phi(q)(b-x)}-e^{sx}}{\psi(s)-q}.
$$

Compute the same transform for the displayed density. Move its
negative term to the other side, reflect at `b`, and tilt to finite
measures to apply uniqueness. For `q ↓ 0` use monotone convergence
on nonnegative tests, compact uniform convergence on their supports
and `Φ(q) → Φ(0)`. Split signed tests only after proving finiteness.

*Needs:* §§1.2–1.3, §2.1, SkorokhodSpace §1.4, SpectrallyPositiveLevyProcesses §§1.2–1.3, 2.1, Tau Ceti conditional increments and continuous-time bounded stopping.

**Check.** At `x = b` the two terms cancel pointwise.

### 2.3 Two exits and the interval resolvent

For `0 ≤ x ≤ b`, `b > 0`, set `Z_q(x) = 1 + q ∫₀^x W_q(y) dy`. Prove

$$
\begin{aligned}
E_x[e^{-qA}\mathbf 1_{\{A<B\}}]&=\frac{W_q(x)}{W_q(b)},\\
E_x[e^{-qB}\mathbf 1_{\{B<A\}}]&=Z_q(x)-\frac{W_q(x)}{W_q(b)}Z_q(b).
\end{aligned}
$$

For every Borel $f$ bounded on $[0,b]$ prove

$$
R_q(\tau,f)=\int_0^b f(y)
\left[\frac{W_q(x)}{W_q(b)}W_q(b-y)-W_q(x-y)\right]dy.
$$

A losing passage contributes zero even if infinite. The occupation
formula is again an identity of measures.

**Route.** For `q > 0` subtract from the half-line potential the
occupation after a lower exit followed by restart. For `y > 0`,
`W_q(Y_B−y) = 0` on that event. Decomposing the single upper passage
according to the first exit leaves the density
`C(x) W_q(b−y) − W_q(x−y)`, where `C(x)` is the first expectation.
There are no endpoint atoms by domination by the half-line potential.

To determine `C`, prove Lebesgue duality on `[0,b]` with the process of
opposite increments killed on the same interval. At fixed time reverse
a dyadic grid of increments and translate the integration variable
from the starting point to the endpoint. At each finite grid replace
its reversed increments in law by forward increments of the dual after
changing sign. Only then refine the grid on the two càdlàg processes. Right
continuity detects strict excursions and the possible discrepancy
at the exact lifetime is null after time integration. Test against a
bounded starting density and the terminal test `1_(0,h)/h`. In the
dual integral the expected discounted lifetime from `y` is at most
`(1−exp(−Φ(q)y))/q`, by the original single upward passage across
distance `y`. Thus the limit is zero. On the original side bounded
convergence gives `C(x)W_q(b) = W_q(x)` for almost every `0 < x < b`.

Couple starting points with the same increments. The upper payment is
nondecreasing in `x`, giving equality throughout the interior by
continuity of `W_q`. For `x = 0` start at `ε` with upper barrier `b+ε`.
The upper time stays fixed while the lower times decrease to the strict
lower time. Use absence of ties and right continuity of the scale
function. Starting at `b` is immediate. Integrate the density against
one and use `E_x exp(−qτ) = 1 − q R_q(τ,1)` to get the second exit.
Send `q ↓ 0` using §1.3 and the finite mean lifetime.

*Needs:* §§1.2–1.3, §§2.1–2.2, LevyProcesses §1.1, Mathlib translation invariance and bounded convergence.

**Check.** At zero discount the exits sum to one. For deterministic
drift the lower exit has zero probability even from zero. For
`ψ(s) = s²` the upper probability is `x/b` and the mean exit time
is `x(b−x)/2`.

## Layer 3: Large intervals at zero discount

### 3.1 Power limits

Assume `Φ(0) = 0` throughout this layer and set
`H(t) = 1/(t ψ(1/t))` on `t > 0`. Fix `0 < u < 1` and put
`D(t,u) = P_{ut}(B < A)` with upper barrier `t`. If
`ψ(sv)/ψ(s) → v^α` as `s ↓ 0` for every `v > 0`, `1 ≤ α ≤ 2`, prove

`W(t)/H(t) → 1/Γ(α)` and `D(t,u) → 1 − u^(α−1)` as `t → ∞`.

**Route.** Here `W(t) = U₀[0,t]` and `H(t)` is its measure's
Laplace transform at `1/t`. Apply Karamata at index `α−1` with slowly
varying part `H(t)/t^(α−1)`, then use the ratio of scale functions.

*Needs:* §§1.1–1.2, §2.3, InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4.

**Check.** Prove `stable`. For `ψ(s) = s^α`, `1 < α ≤ 2`, the gamma integral and
uniqueness give `W(t) = t^(α−1)/Γ(α)` for every `t > 0`. The exit
formula is already independent of the barrier scale.

### 3.2 A correction when the power limit vanishes

Suppose `L` is measurable, eventually positive and slowly varying,
and `[H(tv)−H(t)]/L(t) → log v` for every `v > 0`. Prove

$$
\frac{W(t)-H(t)}{L(t)}\longrightarrow\gamma,\qquad
\frac{H(t)}{L(t)} D(t,u)\longrightarrow \log(1/u),
$$

where `γ` is Euler's constant. These hypotheses themselves imply
regular variation of `ψ` at zero with index one (`critical_index`).
For the index alone, eventual positivity of `L` and the increment limits suffice.

**Route.** The measurable profile of `U₀` in DeHaanTheory agrees with
`H` for `t > 0` by §1.1. Thus it has the stated increments, regardless
of the values assigned on the negative axis. Use the logarithmic
Tauberian equivalence for `U₀` to
transfer the increments to `W`, then apply the mass-minus-transform
correction. Positivity of `H` and the increment with `v = exp(−M)`
give `liminf H/L ≥ M` for every `M > 0`. Hence `H` varies slowly,
`W/H → 1` and `D(t,u) = [W(t)−W(tu)]/W(t)` gives the assertion.

*Needs:* §§1.1–1.2, §2.3, DeHaanTheory §§3.2–3.3.

**Check.** Positive deterministic drift has constant `H` and fails
the increment hypothesis. Index one alone permits `D` identically zero.

## Worked examples

**Checking the critical correction on a uniform mixture.** Veillette and
Taqqu (§4.3.3) compute the renewal function $F$ of the subordinator
whose exponent is $\phi(s)=\int_0^1 s^\beta\,d\beta$. For $s,t>0$ their
formulas give

$$
\widehat F(s)=\frac{1}{s\phi(s)},\qquad
F(t)=\log t+\gamma+R(t),\qquad
R(t)=e^t\Gamma(0,t).
$$

Substituting $z=t(1+r)$ in the integral for the incomplete gamma
function gives $F'(t)=R(t)=\int_0^\infty e^{-tr}/(1+r)\,dr$, a completely
monotone function. Since $F$ is nonnegative and increasing,
$0\le F(0+)\le s\widehat F(s)=1/\phi(s)\to 0$ as $s\to\infty$.
Thus $F$ extends to a Bernstein function with $F(0)=0$.
By Kuznetsov, Kyprianou and Rivero,
Corollary 4.11, it is the zero-scale function $W$ on $[0,\infty)$
of a spectrally negative Lévy process with exponent

$$
\psi(s)=1/\widehat F(s)=s\phi(s)=\int_1^2 s^a\,da.
$$

This mixes Lévy measures. Choosing one random index for the whole
path would generally destroy independence of increments. The exponent
is positive for $s>0$, so $\Phi(0)=0$. For $s>0$ other than one it is
$(s^2-s)/\log s$. The integral gives $\psi(1)=1$, whereas the quotient
would give zero at one under Lean's convention for division by zero.

For $t>1$ we get $H(t)=\log(t)/(1-1/t)=\log t+o(1)$ as $t\to\infty$.
Thus §3.2 applies with $L=1$. The explicit formula checks both the
constant and the sign. Since $0<R(t)\le 1/t$, we have
$W(t)-\log t\to\gamma$ and $W(t)-W(ut)\to-\log u$ for fixed $0<u<1$.
The lower exit identity of §2.3 at zero discount gives

$$
\log(t)D(t,u)=\frac{\log t}{W(t)}\bigl(W(t)-W(ut)\bigr)
\longrightarrow\log(1/u).
$$

## Scope and ownership

The construction, both killed kernels, exit laws and large-barrier
asymptotics belong here. The underlying spectral theory owns first passage
in the direction without jumps. LevyFluctuationTheory §3.3 uses
the same driver assumptions and exponent, by integration against the
time-one law. Its ladder-height potentials use a clock normalization.
For example, for `X_t = −dt`, its ascending potential has cumulative
mass one on `[0,∞)`, whereas `U₀[0,x] = 1/d` for every `x ≥ 0`.
Our construction uses the transform in §1.1 directly.
Smoothness beyond continuity, complex discounts, reflected exit,
dividend optimization and numerical inversion are outside the targets.

In formal-papers at `a83cc06`,
[`hasTwoSidedExitFormulas_canonicalScaleFunction`](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Probability/LevyProcess/ScaleFunctionExistence.lean#L1316-L1322)
gives both exit formulas at strictly positive discount, assuming
`HasLaplaceExponent` and divergence of the exponent at infinity.
Given a zero-scale function,
[`scaleFunction_renewal_eq` and `tendsto_canonicalScaleFunction_nhdsGT`](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Probability/LevyProcess/ReflectedScaleExit.lean#L42-L53)
treat renewal and the limit as the discount decreases to zero.
Here we construct the zero-scale function as well, work directly
with the coordinate law and obtain the killed occupation measures
and critical asymptotics. No import from that project is assumed.

For the stable example in §3.1,
[random-trees-lean v1.1.3](https://github.com/igor-kortchemski/random-trees-lean/blob/00c8fa9588371dbdf4b4badb2f446110bf65d920/BGW/StableTrees/SupremumPotentialBasic.lean#L31-L45)
defines `BGW.StableTrees.stableScale` and the discounted series.
For `1 < α ≤ 2`, `q > 0` and `s > q^(1/α)`,
[its transform theorem `BGW.StableTrees.integral_exp_neg_mul_stableSeries`](https://github.com/igor-kortchemski/random-trees-lean/blob/00c8fa9588371dbdf4b4badb2f446110bf65d920/BGW/StableTrees/SupremumPotentialLaplace.lean#L188-L196)
gives `1/(s^α−q)`, agreeing with §1.2. The general construction here
uses no series hypothesis.

## Exact supplier contracts

### From SpectrallyPositiveLevyProcesses

The prototype uses the three fields of `IsSpectrallyPositive` on the
library carrier. Transport between the two path types by retaining
their underlying functions. SkorokhodSpace §1.4 gives measurability
in both directions. The process predicates have the same coordinate
conditions, and `psi` and `phi` are `logLaplace` and `logLaplaceRightInv`
at the time-one law. `Driver.probability` derives the probability
normalization from independence of the empty increment family.

Use the triplet characterization, finite exponential moments, convex
Laplace exponent, continuous largest root and the exact passage value
and transform at every distance, including zero. The passage result
also provides the filtration for applying the restart theorem.

### From LevyProcesses and SkorokhodSpace

Use stationary independent increments, the half-line drift and Lévy
density formula, and independent restart at a stopping time finite
almost surely. Use the evaluation σ-algebra, jointly Borel evaluation, measurable stopped path
and shift, and realization of the Lévy laws on the coordinate space.

### From InfinitelyDivisibleLawsAndTriangularArrays

Use existence for admissible triplets, the atom criterion and the
nonnegative law characterization. For the finite jump case expand the
compound Poisson law and convolve the jump density. Use the cumulative
mass transform identity and Karamata's theorem for
nonnegative measures on `ℝ≥0` with all positive Laplace kernels
integrable, including regular variation of index zero.

### From DeHaanTheory

For such a measure with cumulative mass `F` and reciprocal-argument
Laplace transform `G`, the hypothesis of §3.2 on `G` gives identical
normalized increments for `F` and `[F(t)−G(t)]/L(t) → γ`. The prototype
expands this hypothesis to keep the analytic dependency in the proof.

### From Tau Ceti and Mathlib

Use `TauCeti.Cadlag`, `TauCeti.IsLevyProcess`, `TauCeti.laplaceTransform`,
`MeasureTheory.Filtration.naturalOfMeasurable`,
`TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq` after
tilting to finite measures, the gamma integral,
Euler's constant, and the integration, stopping and limit results
listed at each step. In §2.2 use
`MeasureTheory.StronglyAdapted.isStronglyProgressive_of_isRightContinuous`
and `MeasureTheory.Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_ae_isRightContinuous`
on the nonnegative real time index with the finite path law.
The construction of the tilted subordinator,
the stopped exponential calculation and the duality argument are
local proof obligations.

## References

- A. E. Kyprianou, *Fluctuations of Lévy Processes with Applications*,
  2nd ed. (2014), Theorem 8.1 (normalization and exits), Lemmas 8.3
  and 8.6 (discount and origin), Theorem 8.7 (interval potential).
  Check pure drift separately under our convention.
- A. Kuznetsov, A. E. Kyprianou and V. Rivero,
  [The theory of scale functions for spectrally negative Lévy processes](https://arxiv.org/abs/1104.1280v1),
  Definition 1.1, Theorems 1.2 and 2.6(iii) for exit and 2.7(i)–(ii)
  for the two potentials. The survey excludes monotone paths.
  Pure upward drift and the start at the upper boundary are treated
  directly here. The proof uses duality to avoid excursion theory.
  Corollary 4.11 and the paragraph following it identify the parent
  process in the worked example. The exit ratio there is (2.31) at
  zero discount.
- N. H. Bingham, C. M. Goldie and J. L. Teugels, *Regular Variation*
  (1987), Theorems 1.7.1 and 3.9.1 for the two Tauberian inputs.
- M. Veillette and M. S. Taqqu,
  [Numerical Computation of First-Passage Times of Increasing Lévy Processes](https://doi.org/10.1007/s11009-009-9158-y),
  *Methodology and Computing in Applied Probability* 12 (2010), 695–729.
  See [§4.3.3, (78)–(79) and (82) of the preprint](https://arxiv.org/pdf/0904.4232#page=16)
  for the uniform mixture, its renewal function and its derivative.
  The logarithmic exit limit follows by substitution in the exit ratio.
