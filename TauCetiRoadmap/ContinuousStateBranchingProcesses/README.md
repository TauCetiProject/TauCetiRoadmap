# Roadmap: Continuous-state branching processes

**Summary.** How does an initially continuous mass reproduce if each piece
evolves independently? For càdlàg, time-homogeneous, nonnegative strong Markov
families with zero absorbing, the law from `x + y` is the law of the sum of
independent paths from `x` and `y` precisely for the conservative branching
mechanisms below. In Lamperti's construction, start a Lévy process without
negative jumps at `x`, stop it at zero and run it at instantaneous speed equal
to its current value. The reciprocal change of time recovers the stopped
driver. This includes nondecreasing drivers and deterministic motion.

For the mechanism `ψ(q) = log E[exp(−q X₁)]` of the unshifted driver,
conservativity means divergence of the integral of `1/|ψ|` at zero.
Prove `E_x[exp(−q Z_t)] = exp(−x u_t(q))` for `q > 0`, where
`∂_t u_t(q) = −ψ(u_t(q))` and `u₀(q) = q`. From positive mass,
extinction by any given positive time has positive probability exactly
when `ψ` is eventually positive and `1/ψ` is integrable near infinity.

Prove functional convergence of rescaled Bienaymé–Galton–Watson (BGW)
generation sizes when the time scales diverge, the mass scales are
eventually positive, the rescaled initial counts converge and the rescaled
one-generation log Laplace exponents converge at every positive argument
to a conservative mechanism. In particular a critical offspring law in
the domain of attraction of the stable driver of index `1 < α ≤ 2`, with
walk normalization `B_n = o(n)` tending to infinity, gives the stable process
on mass scale `B_n` and generation scale `n/B_n`.

PositiveSelfSimilarMarkovProcesses supplies absorbed strong Markov laws
and power clocks. SpectrallyPositiveLevyProcesses supplies the triplet
formula and the driver calculus outside the subordinator case.
SkorokhodSpace supplies path laws and tightness. Tau Ceti supplies the
BGW kernel `Measure.gwKernel` and its iterated generating function,
realizing PopulationDynamics §§1.1–1.2.
The stable transition formula agrees with the Ray–Knight law in
StableHeightProcess. Layer 1 constructs the analytic flow, Layer 2 runs the clock,
Layer 3 proves the converse, Layer 4 treats extinction and scaling, and
Layer 5 passes from generations to paths.

## Conventions

`D = D([0, ∞), ℝ)` carries half-line `J₁` and its Borel
σ-algebra. Times and initial masses are nonnegative reals. Write `X` for
the coordinate under a driver law `Q`, `Z` under a population law `P_x`.
All are probability laws. An absorbed family is exactly `Absorbed` of
PositiveSelfSimilarMarkovProcesses, including measurability in `x` and
restart on the finite part of stopping times in the right-continuous
canonical filtration. Write `η` for `life`, the increasing limit of the
first entrance times below `1/(n+1)`. A regular path is positive up to
but excluding `η` and zero from `η` on. In the conservativity
integral set `1/|ψ(s)| = ∞` at roots. Both path clocks have
zero weight on the absorbed tail. In particular the reciprocal clock
uses `1/w(s)` only where `w(s) > 0`. A path defined by
`Cadlag.ofFun` must be shown càdlàg before its evaluation formula is used.

## Layer 1: Mechanisms and the flow

### 1.1 Triplets including monotone drivers

For a Tau Ceti triplet `T = (b, σ², ν)`, take the infinitely divisible
time-one law given by InfinitelyDivisibleLawsAndTriangularArrays §3.2.
Apply `existsUnique_levyLaw` from SkorokhodSpace §4.4 to that law.
Write `Driver T Q` when `Q` is this unique Lévy law on `D`. These two
steps work for every triplet.

Now impose `ν((−∞, 0)) = 0` (`PositiveJumps`). The branching mechanism
`ψ(s)` for `s ≥ 0` is `tripletLogLaplace T s` of
SpectrallyPositiveLevyProcesses §1.2. We write `mechanism` for the same
formula on `TauCeti.LevyTriplet`. In particular the compensation includes
jumps of size one. In K, (12.7), p. 339, set the killing rate to zero
and use `b = a + ν({1})` to pass from the book's strict cutoff to ours.

Deduce that the driver has no negative jumps. Prove `driver_laplace` for
`s, t ≥ 0`. The variable `exp(−s X_t)` is integrable and its expectation
is `exp(t ψ(s))`. Split at the subordinator criterion of LevyProcesses §3.1.
For nondecreasing paths use the negative of the subordinator exponent
in LevyProcesses §3.2. Otherwise use SpectrallyPositiveLevyProcesses
§§1.1–1.2, which include `X_t = −ct` with `c > 0`.

Prove convexity and continuity on the closed ray. On the open ray prove
smoothness and `ψ″(s) = σ² + ∫ y² exp(−sy) ν(dy)` by local domination.
Prove `mechanism_injective` by uniqueness of the Laplace transform of
the finite measure obtained by damping `σ²δ₀ + y²ν` by
`exp(−y)`. Recover the linear term last.

*Needs:* SkorokhodSpace §4.4, InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.6, LevyProcesses §§3.1–3.2, SpectrallyPositiveLevyProcesses §§1.1–1.2, Tau Ceti triplets and Laplace uniqueness.

**Check.** For `X = N` of rate one the triplet has `b = 1` and
`ψ(s) = exp(−s) − 1`. Dropping compensation at one would give an extra `−s`.

### 1.2 Positive solutions and the boundary at zero

For `q > 0` construct the unique positive solution on all `t ≥ 0` of
`u₀(q) = q`, `∂_t u_t(q) = −ψ(u_t(q))`. Set `u_t(0) = 0`
(`Flow`, `existsUnique_flow`). Prove the composition law, strict increase
in the positive argument and joint continuity there. On a component off
the roots use `∫_{u_t(q)}^q ds/ψ(s) = t`. At a root use the constant
solution. Interior roots cannot be reached in finite time by local Lipschitz
continuity. Convexity bounds the upward speed by an affine function, and
`ψ(s) ≤ s ψ(1)` for `0 < s < 1` excludes a finite descent to zero.

Prove `conservative_iff`. Continuity from the right at zero for every
`t` is equivalent to `∫₀^d ds/|ψ(s)| = ∞` for **every** `d > 0`
(`Conservative`). In the increasing-flow case integrate from `q` up to
a fixed small level and let `q` decrease to zero. In the other case use
`0 ≤ u_t(q) ≤ q` near zero. Compare K, (12.6), (12.8) and Theorem 12.3.
Prove uniform convergence to zero on bounded time intervals when conservative
by monotonicity in time on each component.

*Needs:* §1.1, Mathlib local ODE uniqueness, integration and inverse functions.

**Check.** `ψ(s) = −√s` gives `u_t(q) = (√q + t/2)²` for `q > 0`.
Its right limit at zero differs from the prescribed value for `t > 0`.

## Layer 2: The additive Lamperti construction

### 2.1 Absorption of the driver

For each `x` take `v = x + X`. Keep `v` before `η(v)` and set it to zero
afterwards, including the endpoint (`stopped`). Prove joint Borel
measurability and `stopped_absorbed`. The resulting family `killedLaw` is
absorbed, almost surely regular and, on finite lifetime, `v(η) = 0`.
This last assertion concerns each fixed `x`, with no common null set
required. For `x > 0` use the threshold entrances `S_n` of `v`. Up to the
limit the path is positive. Right continuity gives the threshold upper
bounds and absence of negative jumps prevents crossing to a negative
value at the limit. To exclude a jump up there, prove
`X_{S_n} → X_η` in probability on `η ≤ m` by bounding the
increment on `η − S_n ≤ δ` by the supremum of absolute increments
within `δ` of `S_n ∧ m`. This has the small-time supremum law
by strong restart. Handle `x = 0` directly.

For restart, first obtain independence of future increments from the
canonical past by a π–λ argument on finite cylinders, using `X₀ = 0`
almost surely. Apply the right-continuous filtration lemma of
SpectrallyPositiveLevyProcesses §2.1 to this adapted coordinate process.
Its independence conclusion also applies in the subordinator case.
Pull the stopped-path history back to driver history. The
stopped coordinate at `s` uses only `v(s)` and the test `s < η` in the
right-continuous filtration. Hence stopping times and past events pull
back, also after right-continuous augmentation. Restart the driver at
the pulled-back time truncated at `m` on the event that the time is at
most `m` and the path is still live. The future stopped path is obtained
by applying the same rule with the current value. On the complementary
dead part the future is zero. Let `m` increase.

*Needs:* §1.1, PositiveSelfSimilarMarkovProcesses §1.1, LevyProcesses §5.1, SkorokhodSpace §§1.4–1.5, SpectrallyPositiveLevyProcesses §2.1 (canonical filtration).

### 2.2 The transform before conservativity

On a stopped path `w` use the supplier's clock `A = C_{−1}`, terminal value
`L`, strict inverse and raw coordinate `R_{−1}`. On `t < L` the changed
population is `w(A⁻¹(t))`. When `t ≥ L` it is zero for a finite
source lifetime and counted as infinity for an infinite source lifetime.
Prove `clock_laplace` for every `q > 0` and `x, t ≥ 0` under the stopped law,

    E[1_{η < ∞ or t < L} exp(−q R_{−1}(w,t))] = exp(−x u_t(q)).

K, Theorem 12.2(i), allows independent killing and uses first passage
strictly below zero. Here the driver is unkilled and we absorb at zero,
including immediately from a zero start. Prove the transform with these
conventions by the following stopped martingale argument.

1. For fixed `p > 0`, subtract `∫₀^{s ∧ η} ψ(p) exp(−p w(r)) dr`
   from `exp(−p w(s))` to get a martingale. First use independent increments
   and the Laplace formula on the unstopped driver. Its paths are
   right-continuous everywhere, so apply Tau Ceti's
   `Martingale.stoppedProcess_of_isRightContinuous` at `η` and use
   the value at death from §2.1.
2. Stop again at the minimum of death, the strict inverse clock at `t`,
   a deterministic bound and the first exit from `[1/k, k]` for `k > 1`.
   The exit is first entry into an open set. Rational times detect it
   strictly before a deterministic time, so it is a stopping time in
   the right-continuous filtration. Use the same argument with `A > t`
   for the strict inverse. On the live interval the clock increases
   continuously and reaches `t` there if `t < L`. Up to this minimum use
   `p_s = u_{t−A(s)}(q)`. For `t = 0` or `x = 0` verify the formula directly.
   Use bounded sampling for each fixed parameter, with strong progressivity
   from adaptedness and right continuity. Prove the variable-parameter rule by
   telescoping with the parameter frozen at left endpoints on refining
   deterministic grids of the stopped process. Approximate past-measurable
   parameters by simple variables. The drift from changing `p` is
   `−w exp(−pw) dp`, cancelling `ψ(p) exp(−pw) ds` since
   `dp = ψ(p) ds/w`. The parameters stay in a compact positive interval,
   `y^j exp(−py)` is bounded there for `y ≥ 0`, `j = 0, 1, 2`, and the stopped
   parameter has bounded speed. These bounds justify the first-order
   expansion and dominated convergence, including the last overshoot.
3. Remove the spatial cutoffs at fixed time bound. Compact live segments
   stay away from zero by the threshold definition, and death is continuous.
   If a finite source reaches death before the target, the exponential
   is one, including when `t = L`. For a live source attaining `t < L` it is
   the desired test. Average the deterministic bound over `[0, M]` before
   sending `M` to infinity. On infinite lifetime with `L ≤ t` the remaining
   test is bounded by `exp(−c w(s)) ≤ C/w(s)` for some `c, C > 0`, whose
   integral is at most `CL`. Hence its average vanishes.

Prove `safe_iff` for each `x > 0`. Almost sure safety (`η < ∞` or
`L = ∞`) is equivalent to conservativity by letting `q ↓ 0`
and testing all integer times. The zero start is always safe.

*Needs:* §§1.1–1.2, §2.1, PositiveSelfSimilarMarkovProcesses §§2.1–2.2, Tau Ceti stopping of right-continuous martingales, Mathlib Fubini and dominated convergence.

### 2.3 The law on paths

For conservative `T` map the stopped family by `change (-1)` to
`population Q`. Prove `lamperti_forward`. The raw path is càdlàg almost
surely by safety. The family is absorbed, has Laplace transforms
`E_x[exp(−q Z_t)] = exp(−x u_t(q))` (`Transforms`) and satisfies `Branching`,
meaning absorption and the whole-path sum identity of the summary.
Use strong Markov transfer and §2.2. Prove `law_unique` for absorbed
families with equal transforms. At ordered times compute joint Laplace
transforms backwards, replacing the penultimate parameter by itself
plus the flow over the last gap at the last parameter. This gives
multiplication under independent addition, including repeated times.
Prove uniqueness by taking integer parameters and polynomial approximation
after mapping each coordinate by `y ↦ exp(−y)` into `[0, 1]`.
Prove measurability and càdlàg validity of `addPaths` by coordinates.

*Needs:* §§2.1–2.2, PositiveSelfSimilarMarkovProcesses §§1.1, 2.2, 3.2, SkorokhodSpace §1.4, Mathlib Stone–Weierstrass.

## Layer 3: Recovering the driver

### 3.1 The mechanism of a branching family

Prove `branching_mechanism`. Each branching family has a unique positive-jump
triplet giving a conservative mechanism and the indicated transforms.
Here is a route to K, Theorem 12.1, including the steps from the semigroup
to a triplet.

1. Multiplicativity and measurability in `x` give the transforms with
   `u_t(q) = −log E₁[exp(−q Z_t)]`. Restart gives composition. These functions
   are positive for `q > 0`. Otherwise some time sends every mass to zero.
   Subdivide it into equal small steps, each of which sends every positive
   argument to a positive value by right continuity at time zero from mass one.
   Prove joint continuity at positive parameters. For time from the left
   use composition and the uniform Lipschitz bound in `q` for `u_s` near
   a fixed positive parameter on bounded times. For this bound differentiate
   under the integral and bound the denominator below on a positive
   probability set of paths bounded on that horizon.
2. Set `B(q) = ∫₀¹ u_s(q) ds`. Its derivative is continuous and strictly
   positive for `q > 0`. Differentiate
   `B(u_h(q)) = ∫_h^{h+1} u_s(q) ds`. This gives the flow derivative with
   `ψ(q) = (q − u₁(q))/B′(q)` and `ψ_h(q) = (q − u_h(q))/h → ψ(q)`.
3. Each law from mass one is infinitely divisible by splitting the mass.
   Write `u_h` in subordinator form with Lévy measure `ν_h`. For `s > 0`,
   `ψ_h(s) − s ψ_h(1)` integrates
   `[exp(−sy) − 1 + s(1 − exp(−y))]/(1 − exp(−y))²` against
   `(1 − exp(−y))² ν_h(dy)/h`. These finite measures have bounded mass
   as `h ↓ 0` by setting `s = 2`. Extract a weak subsequence on
   `[0, ∞]`. The test has continuous endpoint values `s(s−1)/2`
   and `s − 1`. The atom at zero supplies Gaussian variance, the interior
   gives the jump measure after undoing the weight, and the linear terms
   fix the drift with the prescribed truncation.
4. An atom of mass `k` at infinity gives constant `−k` in addition to
   its linear term. If `k > 0`, the speed `−ψ` is bounded below by
   `k/2` near zero, contradicting `u_t(0+) = 0` for small positive times.
   Thus the triplet is unkilled. Apply §1.2 and use the time derivative
   at zero and §1.1 for uniqueness.

*Needs:* §§1.1–1.2, §2.3, InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 3.6, LevyProcesses §3.2, Mathlib compactness of bounded positive measures on compact spaces and differentiation under the integral.

### 3.2 Reverse Lamperti transform

For the resulting triplet and driver prove `recover_driver`.
Under `P_x`, almost surely `Z` is regular, `R₁(Z)` is càdlàg and
`F_{−1}(F₁ Z) = Z`, where `F_b` denotes `change b`. The law of `F₁ Z`
is the shifted driver stopped at zero. In particular its lifetime is
the total progeny `η(F₁ Z) = C₁(Z, ∞) = ∫₀^∞ Z_s ds`,
allowing infinity. Apply §2.3 for equality of
the whole path laws, then invert on the stopped source paths. This gives
the conservative, unkilled version of K, Theorem 12.2(ii), with the
absorption convention of §2.1.

*Needs:* §§2.2–2.3, §3.1, PositiveSelfSimilarMarkovProcesses §§2.2–2.3.

## Layer 4: Extinction and scaling

### 4.1 Grey's criterion

For positive `x, t` prove `P_x(η ≤ t) > 0` iff `ψ` is ultimately
strictly positive and `1/ψ` is integrable on some such tail
(`Grey`, `extinction_iff`). In that case with `r` the largest
nonnegative root, prove
`P_x(η ≤ t) = exp(−x v_t)` (`extinction_by_time`) where `v_t > r` uniquely solves
`∫_{v_t}^∞ ds/ψ(s) = t`, and `P_x(η < ∞) = exp(−xr)`
(`extinction_prob`, also for zero start). Let `q → ∞` in the
Laplace formula, using regularity to identify extinction at time `t`.
If there is no positive part of `ψ`, `u_t(q) ≥ q`. Otherwise
use separation of variables above the last root and divergence at that
root by §1.2. K, Theorem 12.5, treats eventual extinction in finite time.
The fixed-time integral is (12.17) in its proof.

*Needs:* §§1.2, 2.3, 3.2, Mathlib dominated convergence.

**Check.** `ψ(s) = s` gives `Z_t = x exp(−t)`, tending to zero but
never extinct from positive mass. With `ψ(s) = s² − s` the eventual
extinction probability is `exp(−x)`.

### 4.2 Stable populations

For `1 < α ≤ 2` and `ψ(s) = s^α`, construct the triplet and
driver by the stable path law. The reciprocal diverges at zero, so
§§1.2 and 2.3 give the flow and population (`exists_stable_branching`).
Prove `stable_case`. The population is positive self-similar
with power `α − 1` and for `t > 0` the extinction probability by time
`t` is `exp(−x ((α−1)t)^{−1/(α−1)})`. Solve the ODE at `q > 0`
to obtain `(q^{1−α} + (α−1)t)^{−1/(α−1)}`.
Verify scaling by joint Laplace transforms. For `1 < α < 2` this
expression agrees on positive parameters with `csbpExponent` in
StableHeightProcess §3.6. That section identifies finite-dimensional
laws of level local times and does not choose a càdlàg version in
the level. Here the population law is constructed on path space
independently of local times and includes `α = 2`.

*Needs:* §§1.1–1.2, 2.3, 4.1, SpectrallyPositiveLevyProcesses §1.4, PositiveSelfSimilarMarkovProcesses §1.2.

**Check.** At `α = 2` the driver is `√2` times standard Brownian
motion and the survival probability from one at time one is `1 − exp(−1)`.

## Layer 5: From generations to continuous masses

### 5.1 Iterated Laplace exponents

Let `b_n` be eventually positive mass scales and `r_n → ∞` time
scales. All calculations involving division by a scale use sufficiently
large `n` that both scales are positive.
For offspring generating functions `f_n` define
`ψ_n(q) = r_n(q + b_n log f_n(exp(−q/b_n)))` (`row`).
Assume `ψ_n(q) → ψ(q)` at every `q > 0` for a mechanism of §1.1.
Prove `row_converges`. For real tests `q_n → q > 0`, iterate the map
`s ↦ s − ψ_n(s)/r_n` from `q_n` for `k_n(t)` steps. On any
`[0, H]` where `k_n(t)/r_n → t` uniformly the resulting functions
converge uniformly to `u_t(q)`. This includes `k_n(t) = ⌊r_n t⌋`
and, for fixed `a ≥ 0`, the rounded gap
`⌊r_n(a+t)⌋ − ⌊r_n a⌋` in §5.2. For nonnegative tests
the iterates are the negative log transforms of rescaled generation
sizes from one ancestor, multiplied by `b_n`, by the kernel formula.

Prove local uniform convergence of the convex `ψ_n` inside the open
ray by bounding slopes with exterior secants and using a finite mesh.
On a slightly enlarged compact positive interval around the flow trajectory,
bound the Euler error using the Lipschitz constant of `ψ`, the uniform
vector-field error and uniform continuity of the flow derivative.
Iterate the error bound including the initial error `|q_n − q|` up to the
first exit to rule out exit through time `H + 1`. Then use uniform
continuity of the limiting trajectory to replace `k_n(t)/r_n` by `t`.

*Needs:* §1.2, Tau Ceti generation kernel and its iterated generating function, Mathlib Hölder and convexity.

### 5.2 Functional limit

Assume in addition conservativity and `j_n/b_n → x`
for deterministic initial counts. Under the BGW chain started at `j_n`
with offspring law of pgf `f_n`, prove `bgw_limit`,
`Z^{(n)}_{⌊r_n t⌋}/b_n ⇒ Z_t` under `P_x` on `D`.
The test in Lean uses bounded sequentially continuous functions, equivalent
to bounded continuous functions by metrizability. Prove the scaled path
map measurable and càdlàg. Compare CPU, Corollary 7, for walk-law
hypotheses and immigration. Here prove the stated transform version.

1. Use §5.1 backwards over ordered times and the branching kernel,
   omitting zero tests. Prove weak convergence from joint Laplace convergence
   via polynomials as in §2.3. Apply the continuous mapping theorem to
   the coordinatewise negative logarithm, whose discontinuity set on the
   closed cube is null under the image limit.
2. For compact containment fix a generation horizon `N = ⌊r_n H⌋`.
   The conditional expectation at step `k ≤ N` of
   `1 − exp(−q Z_N^{(n)}/b_n)` is `1 − exp(−v_{n,N−k}(q) Z_k^{(n)}/b_n)`
   with the iterates of §5.1. Make its initial mean small by first taking
   `q` small and then `n` large, by conservativity. At the first crossing of
   `K b_n` its value is at least `1 − exp(−cK)` with `c > 0` for that fixed
   `q`, by uniform convergence and positivity. Apply the maximal inequality.
3. Use the filtration revealing generations through `⌊r_n t⌋`.
   For a bounded stopping time `S`, the generation `k = ⌊r_n S⌋`
   is a discrete stopping time by testing `S < (k+1)/r_n` at deterministic
   thresholds. For deterministic `δ_n ↓ 0` the later observation
   lies either `⌊r_n δ_n⌋` or one more step ahead. Bound
   both differences. Uniformly for starting masses in `[0, K]`, both
   transitions tend in probability to their initial mass by §5.1, using
   a subsequence of converging initial masses and the Laplace argument.
   The same works for every nonnegative `δ_n → 0`. Apply Aldous and
   the finite-dimensional criterion.

*Needs:* §§2.3, 3.1, 5.1, SkorokhodSpace §§1.2, 1.4, 2.1, 2.6–2.7, Tau Ceti Markov chain laws, Mathlib discrete martingale inequalities.

**Check.** For `n ≥ 1` take `b_n = 1`, `r_n = n` and one or two offspring,
with probability `1/n` of two. Then
`ψ_n(q) = n log(1 + (exp(−q) − 1)/n) → exp(−q) − 1`. This recovers
the unit-jump branching process of §1.1 from an integer start,
without requiring a growing mass scale.

### 5.3 The stable domain of attraction

For fixed offspring law and `B_n > 0` tending to infinity assume
`(ξ₁ + ⋯ + ξ_n − n)/B_n ⇒ X₁` for independent copies and
the normalized driver of §4.2. Prove `stable_row` with `b_n = B_n`,
`r_n = n/B_n`. Thus if `B_n = o(n)`, §5.2 applies with these scales
even with `r₀ = 0`, in particular from
`⌊x B_n⌋` ancestors.

For `Y = (ξ − 1)/B_n`, the rows of independent copies are infinitesimal
since `B_n → ∞`. Apply the necessity direction of the array criterion.
The stable Lévy measure has no atom at either truncation point. Truncated means times
`n` converge and `n` times their squares vanish. The finite measures
`n(1 ∧ y²) Law(Y)(dy)` therefore converge weakly to
`(1 ∧ y²) ν + σ²δ₀` by the truncated variance condition
and convergence off zero. Test with the compensated exponential integrand
divided by `1 ∧ y²`, extended at zero by `q²/2` and cut off below
`−2`. Eventually `Y ≥ −1/B_n > −1`. The only discontinuities
are null for the limit. Subtract the truncated drift to obtain
`n(E[exp(−qY)] − 1) → q^α`, then take logarithms.

*Needs:* §§4.2, 5.2, InfinitelyDivisibleLawsAndTriangularArrays §§5.3, 7.2, Mathlib weak convergence.

## Scope and ownership

This roadmap owns the conservative branching classification, additive clock
construction and inverse, extinction and generation scaling. The explosion
test is included, while constructing a Markov family with infinity as
a cemetery state and introducing immigration are outside scope. The
multiplicative Lamperti transform, excursion laws, height local times and
conditioned tree limits belong to other roadmaps. No Ray–Knight path
version is assumed. The stable limit concerns a whole population from
many individuals, without conditioning on forest size.

The discrete clock of [PaperLib](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Probability/BranchingProcess/LukasiewiczWalk.lean)
(`lampertiProcess`) codes generations by a walk. Layer 5 uses transition
kernels directly. No external code is imported.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use Mathlib Lebesgue integration, ODE uniqueness, polynomial approximation,
weak convergence and discrete martingales. Use Tau Ceti's `LevyTriplet`,
`HasLevyTriplet`, `IsLevyProcess`, `Cadlag`, `nnvolume`, uniqueness
for `RepresentsLaplaceOnIoi`, and `TauCeti.Probability.markovChainLaw`.
For PopulationDynamics §§1.1–1.2 use Tau Ceti's `Measure.gwKernel`
and `Measure.pgf_gwKernel_pow_apply` directly.
For sampling use `MeasureTheory.Martingale.stoppedProcess_of_isRightContinuous`
and `MeasureTheory.Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_ae_isRightContinuous`
in `TauCeti.Probability.Martingale.ContinuousStopping`. The second applies
to strongly progressive martingales with almost surely right-continuous
paths and stopping times bounded everywhere by a constant.

### From PositiveSelfSimilarMarkovProcesses

§1.1 supplies `Absorbed`, entrance times and lifetime, §1.2 self-similarity.
§§2.1–2.3 give inversion, measurability, validity, reciprocal recovery
and lifetime on regular paths. §3.2 transfers restart for regular inputs
with càdlàg raw outputs. Section 6.3 uses `Matches` for the
order-isomorphism criterion of SkorokhodSpace §1.2.

Identify paths in `TauCeti.Cadlag ℝ` with paths in SkorokhodSpace by
their evaluations. Before transporting laws, apply SkorokhodSpace §1.4
to identify the Borel σ-algebra with the coordinate σ-algebra, the
pullback of the product σ-algebra by all evaluations.

### From SkorokhodSpace

SkorokhodSpace §§1.2, 1.4–1.5 give Polishness, order-isomorphism convergence,
coordinate Borel structure and shifts. §§2.1, 2.6–2.7 give mapping,
finite-dimensional convergence with tightness and Aldous on real paths.
§4.4 supplies `existsUnique_levyLaw`, the unique Lévy law on paths with
the given infinitely divisible time-one marginal.

### From InfinitelyDivisibleLawsAndTriangularArrays

InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 3.2, 3.6 give infinite
divisibility, the triplet correspondence and half-line criterion,
§§5.3, 7.2 the two-way infinitesimal array criterion and stable triplets.

### From LevyProcesses

LevyProcesses §§3.1–3.2 give monotonicity and subordinator transforms,
§5.1 restart at a.s. finite stopping times with independent future increments.

### From SpectrallyPositiveLevyProcesses

Section 1.2 supplies `tripletLogLaplace`. Sections 1.1–1.2 identify the
drivers outside the subordinator case and give their Laplace transform.
Section 1.4 gives the stable law and §2.1 gives independence after
right-continuous augmentation.
The filtration conclusion of `isStoppingTime_firstPassageBelow` requires
adaptedness and independence from the past under a probability law.
It has no spectral hypothesis.

## References

- **K.** A. E. Kyprianou, [*Fluctuations of Lévy Processes with Applications*](https://doi.org/10.1007/978-3-642-37632-0),
  second edition, 2014, Chapter 12, pp. 337–345.
- **CPU.** M. E. Caballero, J. L. Pérez Garmendia and G. Uribe Bravo,
  [*A Lamperti-type representation of continuous-state branching processes with immigration*](https://arxiv.org/abs/1012.2346),
  Annals of Probability 41 (2013), Corollary 7, pp. 12–13 of the arXiv text.
