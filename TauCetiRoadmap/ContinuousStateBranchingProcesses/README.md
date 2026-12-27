# Roadmap: Continuous-state branching processes

**Summary.** How does an initially continuous mass reproduce if each piece
evolves independently? For càdlàg, time-homogeneous, nonnegative strong Markov
families with zero absorbing, the law from $x+y$ is the law of the sum of
independent paths from $x$ and $y$ precisely for the conservative branching
mechanisms below. In Lamperti's construction, start a Lévy process without
negative jumps at $x$, stop it at zero and run it at instantaneous speed equal
to its current value. The reciprocal change of time recovers the stopped
driver. This includes nondecreasing drivers and deterministic motion.

For the mechanism $\psi(q)=\log E\exp(-qX_1)$ of the unshifted driver,
conservativity means divergence of the integral of $1/|\psi|$ at zero.
Prove $E_x e^{-qZ_t}=e^{-xu_t(q)}$ for $q>0$, where
$\partial_t u_t(q)=-\psi(u_t(q))$ and $u_0(q)=q$. From positive mass,
extinction by any given positive time has positive probability exactly
when $\psi$ is eventually positive and $1/\psi$ is integrable near infinity.

Prove functional convergence of rescaled Bienaymé–Galton–Watson (BGW)
generation sizes when the time scales diverge, the mass scales are
eventually positive, the rescaled initial counts converge and the rescaled
one-generation log Laplace exponents converge at every positive argument
to a conservative mechanism. In particular a critical offspring law in
the domain of attraction of the stable driver of index $1<\alpha\le2$, with
walk normalization $B_n=o(n)$ tending to infinity, gives the stable process
on mass scale $B_n$ and generation scale $n/B_n$.

PositiveSelfSimilarMarkovProcesses supplies absorbed strong Markov laws
and power clocks. SpectrallyPositiveLevyProcesses supplies the one-sided
driver calculus outside the subordinator case. SkorokhodSpace supplies
path laws and tightness. PopulationDynamics supplies the BGW kernel.
The stable transition formula agrees with the Ray–Knight law in
StableHeightProcess. Layer 1 constructs the analytic flow, Layer 2 runs the clock,
Layer 3 proves the converse, Layer 4 treats extinction and scaling, and
Layer 5 passes from generations to paths.

## Conventions

$D=D([0,\infty);\mathbb R)$ carries half-line $J_1$ and its Borel
σ-algebra. Times and initial masses are nonnegative reals. Write $X$ for
the coordinate under a driver law $Q$, $Z$ under a population law $P_x$.
All are probability laws. An absorbed family is exactly `Absorbed` of
PositiveSelfSimilarMarkovProcesses, including measurability in $x$ and
restart on the finite part of stopping times in the right-continuous
canonical filtration. Write $\eta$ for `life`, the increasing limit of the
first entrance times below $1/(n+1)$. A regular path is positive up to
but excluding $\eta$ and zero from $\eta$ on. In the conservativity
integral set $1/|\psi(s)|=\infty$ at roots. Both path clocks have
zero weight on the absorbed tail. In particular the reciprocal clock
uses $1/w(s)$ only where $w(s)>0$. A path defined by
`Cadlag.ofFun` must be shown càdlàg before its evaluation formula is used.

## Layer 1: Mechanisms and the flow

### 1.1 Triplets including monotone drivers

Take a Tau Ceti triplet $T=(b,\sigma^2,\nu)$ with $\nu(-\infty,0)=0$
(`PositiveJumps`). Write `Driver T Q` for the Lévy law with that time-one
triplet. Define `mechanism` on $s\ge0$ by

$$
\psi(s)=-bs+\tfrac12\sigma^2s^2+
\int (e^{-sy}-1+sy\mathbf1_{|y|\le1})\,\nu(dy).
$$

Prove `existsUnique_driver`, absence of negative jumps,
integrability and $E e^{-sX_t}=e^{t\psi(s)}$ (`driver_laplace`).
Split at the subordinator criterion. In the nondecreasing case negate
the subordinator exponent. SpectrallyPositiveLevyProcesses covers the
other branch, including $X_t=-ct$ with $c>0$. No value of `mechanism`
at a negative argument is used.
Prove convexity, continuity including at zero, smoothness on the open ray and
$\psi''(s)=\sigma^2+\int y^2 e^{-sy}\nu(dy)$ there by local domination.
Prove `mechanism_injective` by uniqueness of the Laplace transform of
the finite measure obtained by damping $\sigma^2\delta_0+y^2\nu$ by
$e^{-y}$. Recover the linear term last. These conventions translate K,
(12.7), p. 339, with zero killing rate and the atom at one compensated here.

*Needs:* SkorokhodSpace §4.4, InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.6, LevyProcesses §§3.1–3.2, SpectrallyPositiveLevyProcesses §§1.1–1.2, Tau Ceti triplets and Laplace uniqueness.

**Check.** For $X=N$ of rate one the triplet has $b=1$ and
$\psi(s)=e^{-s}-1$. Dropping compensation at one would give an extra $-s$.

### 1.2 Positive solutions and the boundary at zero

For $q>0$ construct the unique positive solution on all $t\ge0$ of
$u_0(q)=q$, $\partial_t u_t(q)=-\psi(u_t(q))$. Set $u_t(0)=0$
(`Flow`, `existsUnique_flow`). Prove the composition law, strict increase
in the positive argument and joint continuity there. On a component off
the roots use $\int_{u_t(q)}^q ds/\psi(s)=t$. At a root use the constant
solution. Interior roots cannot be reached in finite time by local Lipschitz
continuity. Convexity bounds the upward speed by an affine function, and
$\psi(s)\le s\psi(1)$ for $0<s<1$ excludes a finite descent to zero.

Prove `conservative_iff`. Continuity from the right at zero for every
$t$ is equivalent to $\int_0^d ds/|\psi(s)|=\infty$ for **every** $d>0$
(`Conservative`). In the increasing-flow case integrate from $q$ up to
a fixed small level and let $q$ decrease to zero. In the other case use
$0\le u_t(q)\le q$ near zero. Compare K, (12.6), (12.8) and Theorem 12.3.
Prove uniform convergence to zero on bounded time intervals when conservative
by monotonicity in time on each component.

*Needs:* §1.1, Mathlib local ODE uniqueness, integration and inverse functions.

**Check.** $\psi=-\sqrt{s}$ gives $u_t(q)=(\sqrt q+t/2)^2$ for $q>0$.
Its right limit at zero differs from the prescribed value for $t>0$.

## Layer 2: The additive Lamperti construction

### 2.1 Absorption of the driver

For each $x$ take $v=x+X$. Keep $v$ before $\eta(v)$ and set it to zero
afterwards, including the endpoint (`stopped`). Prove joint Borel
measurability and `stopped_absorbed`. The resulting family `killedLaw` is
absorbed, almost surely regular and, on finite lifetime, $v(\eta)=0$.
This last assertion concerns each fixed $x$, with no common null set
required. For $x>0$ use the threshold entrances $S_n$ of $v$. Up to the
limit the path is positive. Right continuity gives the threshold upper
bounds and absence of negative jumps prevents crossing to a negative
value at the limit. To exclude a jump up there, prove
$X_{S_n}\to X_\eta$ in probability on $\eta\le m$ by bounding the
increment on $\eta-S_n\le\delta$ by the supremum of absolute increments
within $\delta$ of $S_n\wedge m$. This has the small-time supremum law
by strong restart. Handle $x=0$ directly.

For restart, first obtain independence of future increments from the
canonical past by a π–λ argument on finite cylinders, using $X_0=0$
almost surely. Apply the right-continuous filtration lemma of
SpectrallyPositiveLevyProcesses §2.1 to this adapted coordinate process.
Its independence conclusion also applies in the subordinator case.
Pull the stopped-path history back to driver history. The
stopped coordinate at $s$ uses only $v(s)$ and the test $s<\eta$ in the
right-continuous filtration. Hence stopping times and past events pull
back, also after right-continuous augmentation. Restart the driver at
the pulled-back time truncated at $m$ on the event that the time is at
most $m$ and the path is still live. The future stopped path is obtained
by applying the same rule with the current value. On the complementary
dead part the future is zero. Let $m$ increase.

*Needs:* §1.1, PositiveSelfSimilarMarkovProcesses §1.1, LevyProcesses §5.1, SkorokhodSpace §§1.4–1.5, SpectrallyPositiveLevyProcesses §2.1 (canonical filtration).

### 2.2 The transform before conservativity

On a stopped path $w$ use the supplier's clock $A=C_{-1}$, terminal value
$L$, strict inverse and raw coordinate $R_{-1}$. On $t<L$ the changed
population is $w(A^{-1}(t))$. When $t\ge L$ it is zero for a finite
source lifetime and counted as infinity for an infinite source lifetime.
Prove `clock_laplace` for every $q>0$ and $x,t\ge0$ under the stopped law,

$$
E[\mathbf1_{\{\eta<\infty\}\cup\{t<L\}} e^{-qR_{-1}(w,t)}]
=e^{-xu_t(q)} .
$$

For K, Theorem 12.2(i), with that boundary convention, prove the following
stopped martingale argument as part of this target.

1. For fixed $p>0$, subtract $\int_0^{s\wedge\eta}\psi(p)e^{-pw(r)}dr$
   from $e^{-pw(s)}$ to get a martingale. First use independent increments
   and the Laplace formula on the unstopped driver. Its paths are
   right-continuous everywhere, so apply Tau Ceti's
   `Martingale.stoppedProcess_of_isRightContinuous` at $\eta$ and use
   the value at death from §2.1.
2. Stop again at the minimum of death, the strict inverse clock at $t$,
   a deterministic bound and the first exit from $[1/k,k]$ for $k>1$.
   The exit is first entry into an open set. Rational times detect it
   strictly before a deterministic time, so it is a stopping time in
   the right-continuous filtration. Use the same argument with $A>t$
   for the strict inverse. On the live interval the clock increases
   continuously and reaches $t$ there if $t<L$. Up to this minimum use
   $p_s=u_{t-A(s)}(q)$. For $t=0$ or $x=0$ verify the formula directly.
   Use bounded sampling for each fixed parameter, with strong progressivity
   from adaptedness and right continuity. Prove the variable-parameter rule by
   telescoping with the parameter frozen at left endpoints on refining
   deterministic grids of the stopped process. Approximate past-measurable
   parameters by simple variables. The drift from changing $p$ is
   $-w e^{-pw}dp$, cancelling $\psi(p)e^{-pw}ds$ since
   $dp=\psi(p)ds/w$. The parameters stay in a compact positive interval,
   $y^j e^{-py}$ is bounded there for $y\ge0$, $j=0,1,2$, and the stopped
   parameter has bounded speed. These bounds justify the first-order
   expansion and dominated convergence, including the last overshoot.
3. Remove the spatial cutoffs at fixed time bound. Compact live segments
   stay away from zero by the threshold definition, and death is continuous.
   If a finite source reaches death before the target, the exponential
   is one, including when $t=L$. For a live source attaining $t<L$ it is
   the desired test. Average the deterministic bound over $[0,M]$ before
   sending $M$ to infinity. On infinite lifetime with $L\le t$ the remaining
   test is bounded by $e^{-cw(s)}\le C/w(s)$ for some $c,C>0$, whose
   integral is at most $CL$. Hence its average vanishes.

Prove `safe_iff` for each $x>0$. Almost sure safety ($\eta<\infty$ or
$L=\infty$) is equivalent to conservativity by letting $q\downarrow0$
and testing all integer times. The zero start is always safe.

*Needs:* §§1.1–1.2, §2.1, PositiveSelfSimilarMarkovProcesses §§2.1–2.2, Tau Ceti stopping of right-continuous martingales, Mathlib Fubini and dominated convergence.

### 2.3 The law on paths

For conservative $T$ map the stopped family by `change (-1)` to
`population Q`. Prove `lamperti_forward`. The raw path is càdlàg almost
surely by safety. The family is absorbed, has Laplace transforms
$E_x e^{-qZ_t}=e^{-xu_t(q)}$ (`Transforms`) and satisfies `Branching`,
meaning absorption and the whole-path sum identity of the summary.
Use strong Markov transfer and §2.2. Prove `law_unique` for absorbed
families with equal transforms. At ordered times compute joint Laplace
transforms backwards, replacing the penultimate parameter by itself
plus the flow over the last gap at the last parameter. This gives
multiplication under independent addition, including repeated times.
Prove uniqueness by taking integer parameters and polynomial approximation
after mapping each coordinate by $y\mapsto e^{-y}$ into $[0,1]$.
Prove measurability and càdlàg validity of `addPaths` by coordinates.

*Needs:* §§2.1–2.2, PositiveSelfSimilarMarkovProcesses §§1.1, 2.2, 3.2, SkorokhodSpace §1.4, Mathlib Stone–Weierstrass.

## Layer 3: Recovering the driver

### 3.1 The mechanism of a branching family

Prove `branching_mechanism`. Each branching family has a unique positive-jump
triplet giving a conservative mechanism and the indicated transforms.
Here is a route to K, Theorem 12.1, including the steps from the semigroup
to a triplet.

1. Multiplicativity and measurability in $x$ give the transforms with
   $u_t(q)=-\log E_1 e^{-q Z_t}$. Restart gives composition. These functions
   are positive for $q>0$. Otherwise some time sends every mass to zero.
   Subdivide it into equal small steps, each of which sends every positive
   argument to a positive value by right continuity at time zero from mass one.
   Prove joint continuity at positive parameters. For time from the left
   use composition and the uniform Lipschitz bound in $q$ for $u_s$ near
   a fixed positive parameter on bounded times. For this bound differentiate
   under the integral and bound the denominator below on a positive
   probability set of paths bounded on that horizon.
2. Set $B(q)=\int_0^1 u_s(q)ds$. Its derivative is continuous and strictly
   positive for $q>0$. Differentiate
   $B(u_h(q))=\int_h^{h+1}u_s(q)ds$. This gives the flow derivative with
   $\psi(q)=(q-u_1(q))/B'(q)$ and $\psi_h(q)=(q-u_h(q))/h\to\psi(q)$.
3. Each law from mass one is infinitely divisible by splitting the mass.
   Write $u_h$ in subordinator form with Lévy measure $\nu_h$. For $s>0$,
   $\psi_h(s)-s\psi_h(1)$ integrates
   $[e^{-sy}-1+s(1-e^{-y})]/(1-e^{-y})^2$ against
   $(1-e^{-y})^2\nu_h(dy)/h$. These finite measures have bounded mass
   as $h\downarrow0$ by setting $s=2$. Extract a weak subsequence on
   $[0,\infty]$. The test has continuous endpoint values $s(s-1)/2$
   and $s-1$. The atom at zero supplies Gaussian variance, the interior
   gives the jump measure after undoing the weight, and the linear terms
   fix the drift with the prescribed truncation.
4. An atom of mass $k$ at infinity gives constant $-k$ in addition to
   its linear term. If $k>0$, the speed $-\psi$ is bounded below by
   $k/2$ near zero, contradicting $u_t(0+)=0$ for small positive times.
   Thus the triplet is unkilled. Apply §1.2 and use the time derivative
   at zero and §1.1 for uniqueness.

*Needs:* §§1.1–1.2, §2.3, InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 3.6, LevyProcesses §3.2, Mathlib compactness of bounded positive measures on compact spaces and differentiation under the integral.

### 3.2 Reverse Lamperti transform

For the resulting triplet and driver prove `recover_driver`.
Under $P_x$, almost surely $Z$ is regular, $R_1(Z)$ is càdlàg and
$F_{-1}(F_1 Z)=Z$, where $F_b$ denotes `change b`. The law of $F_1 Z$
is the shifted driver stopped at zero. In particular its lifetime is
the total progeny $\eta(F_1 Z)=C_1(Z,\infty)=\int_0^\infty Z_s ds$,
allowing infinity. Apply §2.3 for equality of
the whole path laws, then invert on the stopped source paths. This proves
K, Theorem 12.2(ii), in the conservative case.

*Needs:* §§2.2–2.3, §3.1, PositiveSelfSimilarMarkovProcesses §§2.2–2.3.

## Layer 4: Extinction and scaling

### 4.1 Grey's criterion

For positive $x,t$ prove $P_x(\eta\le t)>0$ iff $\psi$ is ultimately
strictly positive and $1/\psi$ is integrable on some such tail
(`Grey`, `extinction_iff`). In that case with $r$ the largest
nonnegative root, prove
$P_x(\eta\le t)=e^{-xv_t}$ (`extinction_by_time`) where $v_t>r$ uniquely solves
$\int_{v_t}^\infty ds/\psi(s)=t$, and $P_x(\eta<\infty)=e^{-xr}$
(`extinction_prob`, also for zero start). Let $q\to\infty$ in the
Laplace formula, using regularity to identify extinction at time $t$.
If there is no positive part of $\psi$, $u_t(q)\ge q$. Otherwise
use separation of variables above the last root and divergence at that
root by §1.2. See K, Theorem 12.5 and (12.17).

*Needs:* §§1.2, 2.3, 3.2, Mathlib dominated convergence.

**Check.** $\psi(s)=s$ gives $Z_t=xe^{-t}$, tending to zero but
never extinct from positive mass. With $\psi(s)=s^2-s$ the eventual
extinction probability is $e^{-x}$.

### 4.2 Stable populations

For $1<\alpha\le2$ and $\psi(s)=s^\alpha$, construct the triplet and
driver by the stable path law. The reciprocal diverges at zero, so
§§1.2 and 2.3 give the flow and population (`exists_stable_branching`).
Prove `stable_case`. The population is positive self-similar
with power $\alpha-1$ and for $t>0$ the extinction probability by time
$t$ is $\exp[-x((\alpha-1)t)^{-1/(\alpha-1)}]$. Solve the ODE at $q>0$
to obtain $(q^{1-\alpha}+(\alpha-1)t)^{-1/(\alpha-1)}$.
Verify scaling by joint Laplace transforms. For $1<\alpha<2$ this
expression agrees on positive parameters with `csbpExponent` in
StableHeightProcess §3.6. That section identifies finite-dimensional
laws of level local times and does not choose a càdlàg version in
the level. Here the population law is constructed on path space
independently of local times and includes $\alpha=2$.

*Needs:* §§1.1–1.2, 2.3, 4.1, SpectrallyPositiveLevyProcesses §1.4, PositiveSelfSimilarMarkovProcesses §1.2.

**Check.** At $\alpha=2$ the driver is $\sqrt2$ times standard Brownian
motion and the survival probability from one at time one is $1-e^{-1}$.

## Layer 5: From generations to continuous masses

### 5.1 Iterated Laplace exponents

Let $b_n$ be eventually positive mass scales and $r_n\to\infty$ time
scales. All calculations involving division by a scale use sufficiently
large $n$ that both scales are positive.
For offspring generating functions $f_n$ define
$\psi_n(q)=r_n(q+b_n\log f_n(e^{-q/b_n}))$ (`row`).
Assume $\psi_n(q)\to\psi(q)$ at every $q>0$ for a mechanism of §1.1.
Prove `row_converges`. For real tests $q_n\to q>0$, iterate the map
$s\mapsto s-\psi_n(s)/r_n$ from $q_n$ for $k_n(t)$ steps. On any
$[0,H]$ where $k_n(t)/r_n\to t$ uniformly the resulting functions
converge uniformly to $u_t(q)$. This includes $k_n(t)=\lfloor r_nt\rfloor$
and, for fixed $a\ge0$, the rounded gap
$\lfloor r_n(a+t)\rfloor-\lfloor r_na\rfloor$ in §5.2. For nonnegative tests
the iterates are the negative log transforms of rescaled generation
sizes from one ancestor, multiplied by $b_n$, by the kernel formula.

Prove local uniform convergence of the convex $\psi_n$ inside the open
ray by bounding slopes with exterior secants and using a finite mesh.
On a slightly enlarged compact positive interval around the flow trajectory,
bound the Euler error using the Lipschitz constant of $\psi$, the uniform
vector-field error and uniform continuity of the flow derivative.
Iterate the error bound including the initial error $|q_n-q|$ up to the
first exit to rule out exit through time $H+1$. Then use uniform
continuity of the limiting trajectory to replace $k_n(t)/r_n$ by $t$.

*Needs:* §1.2, Tau Ceti generation kernel and its iterated generating function, Mathlib Hölder and convexity.

### 5.2 Functional limit

Assume in addition conservativity and $j_n/b_n\to x$
for deterministic initial counts. Under the BGW chain started at $j_n$
with offspring law of pgf $f_n$, prove `bgw_limit`,
$Z^{(n)}_{\lfloor r_nt\rfloor}/b_n\Rightarrow Z_t$ under $P_x$ on $D$.
The test in Lean uses bounded sequentially continuous functions, equivalent
to bounded continuous functions by metrizability. Prove the scaled path
map measurable and càdlàg. Compare CPU, Corollary 7, for walk-law
hypotheses and immigration. Here prove the stated transform version.

1. Use §5.1 backwards over ordered times and the branching kernel,
   omitting zero tests. Prove weak convergence from joint Laplace convergence
   via polynomials as in §2.3. Apply the continuous mapping theorem to
   the coordinatewise negative logarithm, whose discontinuity set on the
   closed cube is null under the image limit.
2. For compact containment fix a generation horizon $N=\lfloor r_n H\rfloor$.
   The conditional expectation at step $k\le N$ of
   $1-e^{-qZ_N^{(n)}/b_n}$ is $1-e^{-v_{n,N-k}(q)Z_k^{(n)}/b_n}$
   with the iterates of §5.1. Make its initial mean small by first taking
   $q$ small and then $n$ large, by conservativity. At the first crossing of
   $K b_n$ its value is at least $1-e^{-cK}$ with $c>0$ for that fixed
   $q$, by uniform convergence and positivity. Apply the maximal inequality.
3. Use the filtration revealing generations through $\lfloor r_nt\rfloor$.
   For a bounded stopping time $S$, the generation $k=\lfloor r_n S\rfloor$
   is a discrete stopping time by testing $S<(k+1)/r_n$ at deterministic
   thresholds. For deterministic $\delta_n\downarrow0$ the later observation
   lies either $\lfloor r_n\delta_n\rfloor$ or one more step ahead. Bound
   both differences. Uniformly for starting masses in $[0,K]$, both
   transitions tend in probability to their initial mass by §5.1, using
   a subsequence of converging initial masses and the Laplace argument.
   The same works for every nonnegative $\delta_n\to0$. Apply Aldous and
   the finite-dimensional criterion.

*Needs:* §§2.3, 3.1, 5.1, SkorokhodSpace §§1.2, 1.4, 2.1, 2.6–2.7, Tau Ceti Markov chain laws, Mathlib discrete martingale inequalities.

**Check.** For $n\ge1$ take $b_n=1$, $r_n=n$ and one or two offspring,
with probability $1/n$ of two. Then
$\psi_n(q)=n\log(1+(e^{-q}-1)/n)\to e^{-q}-1$. This recovers
the unit-jump branching process of §1.1 from an integer start,
without requiring a growing mass scale.

### 5.3 The stable domain of attraction

For fixed offspring law and $B_n>0$ tending to infinity assume
$(\xi_1+\cdots+\xi_n-n)/B_n\Rightarrow X_1$ for independent copies and
the normalized driver of §4.2. Prove `stable_row` with $b_n=B_n$,
$r_n=n/B_n$. Thus if $B_n=o(n)$, §5.2 applies with these scales
even with $r_0=0$, in particular from
$\lfloor x B_n\rfloor$ ancestors.

For $Y=(\xi-1)/B_n$, the rows of independent copies are infinitesimal
since $B_n\to\infty$. Apply the necessity direction of the array criterion.
The stable Lévy measure has no atom at either truncation point. Truncated means times
$n$ converge and $n$ times their squares vanish. The finite measures
$n(1\wedge y^2)\operatorname{Law}(Y)(dy)$ therefore converge weakly to
$(1\wedge y^2)\nu+\sigma^2\delta_0$ by the truncated variance condition
and convergence off zero. Test with the compensated exponential integrand
divided by $1\wedge y^2$, extended at zero by $q^2/2$ and cut off below
$-2$. Eventually $Y\ge-1/B_n>-1$. The only discontinuities
are null for the limit. Subtract the truncated drift to obtain
$n(Ee^{-qY}-1)\to q^\alpha$, then take logarithms.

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
for `RepresentsLaplaceOnIoi`, and the implemented PopulationDynamics
§§1.1–1.2 kernel `Measure.gwKernel`, `Measure.pgf_gwKernel_pow_apply`
and `TauCeti.Probability.markovChainLaw`.
For sampling use `MeasureTheory.Martingale.stoppedProcess_of_isRightContinuous`
and `MeasureTheory.Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_ae_isRightContinuous`
in `TauCeti.Probability.Martingale.ContinuousStopping`. The second applies
to strongly progressive martingales with almost surely right-continuous
paths and stopping times bounded everywhere by a constant.

### From PositiveSelfSimilarMarkovProcesses

§1.1 supplies `Absorbed`, entrance times and lifetime, §1.2 self-similarity.
§§2.1–2.3 give inversion, measurability, validity, reciprocal recovery
and lifetime on regular paths. §3.2 transfers restart for regular inputs
with càdlàg raw outputs. The prototype imports these definitions and
the §6.3 spelling `Matches` of SkorokhodSpace §1.2.

For another prototype on `TauCeti.Cadlag ℝ`, import this module and
activate the same measurable space with
`attribute [local instance] TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.coordSpace`.
The separate SkorokhodSpace prototype uses its own path carrier.
For implementation, identify the paths by their evaluations and
rewrite the Borel σ-algebra using SkorokhodSpace §1.4 before
transporting laws. The product σ-algebra pulled back by all evaluations
is exactly the coordinate σ-algebra.

### From SkorokhodSpace

SkorokhodSpace §§1.2, 1.4–1.5 give Polishness, order-isomorphism convergence,
coordinate Borel structure and shifts. §§2.1, 2.6–2.7 give mapping,
finite-dimensional convergence with tightness and Aldous on real paths.
§4.4 realizes infinitely divisible laws.

### From InfinitelyDivisibleLawsAndTriangularArrays

InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 3.2, 3.6 give infinite
divisibility, the triplet correspondence and half-line criterion,
§§5.3, 7.2 the two-way infinitesimal array criterion and stable triplets.

### From LevyProcesses

LevyProcesses §§3.1–3.2 give monotonicity and subordinator transforms,
§5.1 restart at a.s. finite stopping times with independent future increments.

### From SpectrallyPositiveLevyProcesses

SpectrallyPositiveLevyProcesses §§1.1–1.2 cover the other one-sided drivers,
§1.4 the stable law and §2.1 independence after right-continuous augmentation.
The filtration conclusion of `isStoppingTime_firstPassageBelow` requires
adaptedness and independence from the past under a probability law.
It has no spectral hypothesis.

## References

- **K.** A. E. Kyprianou, [*Fluctuations of Lévy Processes with Applications*](https://doi.org/10.1007/978-3-642-37632-0),
  second edition, 2014, Chapter 12, pp. 337–345.
- **CPU.** M. E. Caballero, J. L. Pérez Garmendia and G. Uribe Bravo,
  [*A Lamperti-type representation of continuous-state branching processes with immigration*](https://arxiv.org/abs/1012.2346),
  Annals of Probability 41 (2013), Corollary 7, pp. 12–13 of the arXiv text.
