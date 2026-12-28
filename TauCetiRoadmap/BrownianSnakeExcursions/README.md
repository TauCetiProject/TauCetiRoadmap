# Roadmap: excursions, first passage and conditioning of the Brownian snake

**Summary.** Start with a finite real path. Its length moves as reflected Brownian
motion. Erase the path when the length decreases and use fresh Brownian increments
to extend it. We construct this continuous Markov family and its excursion measure
$\mathbb N_x$ away from the length-zero path at $x$. We normalize the mass of
excursions of height greater than $h>0$ to $1/(2h)$. Conditional on a specified
duration, the entire family of historical paths is obtained by rescaling the
duration-one snake.

At the first visit of the tip to $-r$, $r>0$, the hitting mass under $\mathbb N_0$
is $3/(2r^2)$. Conditional on a hit, the path there, shifted up by $r$, is a
Bessel process of dimension $-3$ from $r$ killed at zero. In reverse it runs
like the norm of seven-dimensional Brownian motion from zero up to the **last**
visit to $r$. The subtrees explored after the hit form a Poisson family along
this path. This gives a uniform power bound on the oscillation between two
nearby first hits in an excursion of duration one, away from its final time.

We also construct exit masses from half-lines and prove a lower bound for
occupation near a crossed level, simultaneously for subtrees and levels.
For the normalized snake the tip has a unique minimizing time. It shares no
one-sided minimum with the lifetime, even with opposite choices of side.
We bound all moments of time spent near the minimum. Conditioning the tip to
stay above $-\varepsilon$ has probability asymptotic to $2\varepsilon^4/21$.
As $\varepsilon$ decreases to zero the lifetime and tip then converge jointly
in law to the pair rerooted and recentered at the minimum.

BrownianSnake supplies the fixed-duration histories and the ordered codes.
SpectrallyPositiveLevyProcesses supplies Itô excursions at index two.
StochasticCalculus supplies Brownian stopping, changes of drift and radial
processes. Tau Ceti's Poisson random measures describe the grafts. The
applications are conditioning discrete spatial trees and controlling geodesics
in the Brownian map.

Layer 1 constructs the restart family. Layer 2 connects the two excursion
normalizations and proves a density identity on the past. Layer 3 decomposes
at a marked time. Layer 4 treats first passage. Layer 5 cuts at spatial
boundaries. Layer 6 returns to the fixed interval for minima and conditioning.

## Conventions

All Brownian motions have variance parameter one per coordinate. Write
$W_s$ for the path at exploration time $s\ge0$, $\zeta_s$ for its length
and $\widehat W_s$ for its endpoint. The spatial parameter along that path
is $u\ge0$. Every path is held constant past its length. A finite excursion
of duration $\sigma$ is held at its initial length-zero path from $\sigma$ on.
Its height is $\sup_s\zeta_s$. The law $Q_x$ specifies duration one at starting
point $x$. The codes $(e,Z)$ on $I=[0,1]$ have the BrownianSnake joint law at
$x=0$. Tree distances use $T_e$. All conditional identities for σ-finite
measures mean equalities of nonnegative integrals. Conditioning on an event
of positive finite mass divides the restriction by its mass.

## Layer 1: Restart from a finite historical path

### 1.1 Continuous explorations

Use the real Moore paths of BrownianSnake with length and the uniform
distance after constant extension. Use continuous maps into this space,
with local uniform convergence, for runs. For $s\le t$ put
$m(s,t)=\min_{[s,t]}\zeta$. A coherent run has
$W_s(u)=W_t(u)$ for every $u\le m(s,t)$.

Prove Polishness, closedness of coherence, joint continuity of evaluation,
shifting and freezing a run, and continuity of the minimum as both endpoints
and the run vary. For closedness, test at $u\wedge m(s,t)$ and pass to
the limit. Prove measurability of the last active time
$\sup\{s:\zeta_s>0\}$, with value zero for an unbounded or empty set in the
finite-valued convention. Test boundedness and positivity
on rational times. Prove measurability of first zeros with infinity for a
miss, and of the finite-valued version used on paths with a zero.

For transformations specified by lengths and evaluations, prove the
realization rule. A valid array of samples gives a unique run. Jointly
continuous spatial samples and continuous lengths with constant extension
suffice, by the compact-open exponential law. On continuously parametrized
valid arrays the realization varies continuously. Use a constant trivial
path off the valid domain and prove Borel measurability separately for each
use below.

*Needs:* BrownianSnake §1.1; Mathlib compact-open topology, Borel spaces and measurable extrema.

**Check.** The run constantly equal to a path of length one is coherent.
It never hits length zero. The finite-valued convention for duration does
not certify a return.

### 1.2 The path-valued Markov family

For every finite continuous $w$ construct the unique law $P_w$ of a coherent
run with $W_0=w$, lifetime distributed as $|\,|w|+B_s|$ and the following
growth rule. Given the whole lifetime and the histories through $s$, the
part of $W_t$ above $m(s,t)$, relative to its value there, is independent
Brownian motion stopped at $\zeta_t-m(s,t)$. This prescription includes all
deterministic $0\le s\le t$. Prove measurability in $w$, weak continuity on
run space, the semigroup law and strong Markov property for the right limits
of the natural filtration. On $\{T<\infty\}$ the conditional law of the whole
shifted run is $P_{W_T}$.

For the construction, fix a locally Hölder lifetime starting at $|w|$.
Erase and append on finite ordered grids. Brownian concatenation and the
minimum rule give consistency under deletion of an intermediate observation.
Construct on a countable dense grid including zero. For continuity subtract
the deterministic old part $w(u\wedge m(0,s))$ from $W_s(u)$. The residual
vanishes on the retained old path. Its uniform difference at two grid times
is bounded by the sum of two Brownian suprema on the erased and grown
segments, counting only portions above the old part. Each length is at most
the intervening lifetime oscillation. Brownian moments of arbitrary order
give a continuous modification by Kolmogorov. On each compact clock
$[0,T]$ use the separable uniform space $C([0,M],\mathbb R)$ with
$M=1+\max_{[0,T]}\zeta$. Constant extension recovers the full residual. Recover
the original path by adding the old part, using uniform continuity of $w$.
This works for initial histories with no Hölder bound. Extend the growth
rule to all deterministic times by bounded continuous tests and approximation,
then integrate over the lifetime. The displayed prescription determines
the finite joint laws recursively.

For this integration prove that the fixed-lifetime laws form a Borel kernel
in $(w,\zeta)$. The domain of compatible initial lengths and locally Hölder
lifetimes is Borel by countable bounds on rational grids. Work on that
domain and use a fixed probability elsewhere. For each finite rational
grid the deletion and concatenation rules give measurable integrals of
bounded continuous tests by integration against independent Wiener paths.
Use uniqueness of the continuous extension and the cylinder generator of
the Borel space of runs, then a monotone class. This argument requires
no joint choice of continuous modifications. In both restart identities
keep the frozen past and the future together in the output, including
when the event known at the stopping time is the whole space.

For weak continuity couple reflected lifetimes by the same Brownian motion,
use the same finite-grid spatial increments, then apply the preceding tightness
bound uniformly for a converging sequence of initial histories. Their constant
extensions are equicontinuous. For deterministic restart use the Brownian
Markov property and the grid factorization. Approximate a bounded stopping
time from above by discrete times, using weak continuity for future tests.
Localize on finite times and extend by a monotone class. See LG99, IV.1,
Proposition IV.5 and Theorem IV.6.

*Needs:* §1.1; BrownianSnake §2.4; StochasticCalculus §§6.1–6.2; Tau Ceti Wiener measure, Gaussian moments and Kolmogorov continuity; Mathlib projective limits, tightness and kernels.

**Check.** For $w(u)=u\wedge 2$, if the minimum since time zero is one and
the current lifetime is three, the tip has conditional mean one and variance
two. Restarting at the old endpoint would give a different mean.

## Layer 2: Excursions at a trivial path

### 2.1 Duration disintegration and the Itô normalization

Take the unique duration-one history law $\nu$ of BrownianSnake at zero. For
$a>0$ define $D_{x,a}H$ by
$$
 \zeta_s=\sqrt a\,e((s/a)\wedge1),\qquad
 W_s(u)=x+a^{1/4}H_{(s/a)\wedge1}(u/\sqrt a).
$$
Prove joint continuity at positive durations and a measurable extension at zero.
At zero duration the prototype uses the constant run at the trivial path from $x$.
Prove existence and uniqueness of the kernels
$$
 Q_{x,a}=(D_{x,a})_*\nu,\qquad Q_x=Q_{x,1},\qquad
 \mathbb N_x=\int_0^\infty Q_{x,a}\,\frac{da}{2\sqrt{2\pi}\,a^{3/2}}.
$$
Under $Q_{x,a}$ the lifetime is positive precisely on $(0,a)$ almost surely.
Prove coherence, the stopped endpoint convention, the pushforward by duration,
and uniform σ-finiteness by duration bands up to a common null complement.
Recover the original histories under $Q_0$ by restriction. These identities
fix a version for **every** $a>0$. Explicitly, prove that the ordered
pair of continuous traces on $[0,1]$ is a continuous function of the run
(`runCode`). At $x=0,a=1$ it recovers `historyCode` pointwise, so its
pushforward under $Q_0$ satisfies `IsSnakeLaw` (`unit_code`).

Identify the lifetime measure with
$2^{-1/2}(\omega\mapsto\omega/\sqrt2)_*n_2$, for the excursion measure of
$\sqrt2 B$ with local time minus the running infimum. Use the lifetime density
and Vervaat identification at index two, transporting continuous càdlàg paths
to the continuous carrier. Show that the spatial conditional law is the grid
growth rule of §1.2, by the conditional Gaussian law at fixed lifetime and
Brownian scaling. Prove
$\mathbb N_x(\sup\zeta>h)=1/(2h)$ for $h>0$. For example, before the Brownian
running minimum falls by $b$ the probability of no rise above that minimum
by $h$ is $\exp(-b/h)$, by the two-barrier exit probability on a partition of
$[0,b]$ and squeezing with mesh tending to zero. This uses intensity
$2\,db\,\mathbb N_x$ per unit of decrease for the lifetime projection. To see
the factor, a decrease $db$ corresponds to $\sqrt2\,db$ for the index-two
process and its excursion measure pushed down in height is $\sqrt2$ times
the indicated lifetime measure.

*Needs:* §§1.1–1.2; BrownianSnake §§1.3, 2.4–2.5, 3.1; ContinuumRandomTrees §§4.3, 5.5; SpectrallyPositiveLevyProcesses §§1.4, 4.1–4.3, 5.1–5.2, 5.4, 6.3; StochasticCalculus §6.2.

**Check.** The mass of durations exceeding $a$ is $1/\sqrt{2\pi a}$.
Integrating $1-e^{-\lambda\sigma}$ gives $\sqrt{\lambda/2}$ for $\lambda>0$.

### 2.2 Symmetries and a bounded prefix density

Prove translation, spatial reflection about $x$ and reversal of exploration
time under both laws, with translation changing the initial point. Under
dilation by $a>0$ about $x$ as in §2.1 the image of $\mathbb N_x$ is
$\sqrt a\,\mathbb N_x$. These follow from the duration mixture, reversal of
the normalized pair and centered Gaussian symmetry.

With $q_t(y)=y(2\pi t^3)^{-1/2}\exp(-y^2/(2t))$, for $0<t<1$ and nonnegative
measurable $F$ of the whole run frozen at $t$, prove
$$
 Q_x[F]=2\sqrt{2\pi}\,\mathbb N_x[
        {\bf1}_{\{\sigma>t\}} F q_{1-t}(\zeta_t)].
$$
In particular the density is bounded by a constant depending only on $t$.
Apply the index-two prefix formula after rescaling space. Its denominator
$1/(2\sqrt\pi)$ is multiplied by $1/\sqrt2$ in our convention. To lift
from the lifetime to the historical paths, the conditional expectation of
$F$ must be a **single** function of the lifetime prefix for both laws.
On each finite grid the erase-and-grow formula gives this function without
the duration or any future values. Use the rational cylinder generator and
a monotone class. This also proves the comparison on the σ-field generated by
the tip and lifetime before $t$.

*Needs:* §2.1; BrownianSnake §§2.4–2.5, 3.2; ContinuumRandomTrees §4.3; SpectrallyPositiveLevyProcesses §5.3.

**Check.** The maximum of $q_{1-t}$ is at $\sqrt{1-t}$, giving the bound
$2e^{-1/2}/(1-t)$. At $t=0$ the right side would vanish even for $F=1$.

### 2.3 Restart during an excursion

At a stopping time $T$ of the right-continuous natural filtration, on
$0<T<\sigma$ prove that the shifted run has conditional law $P_{W_T}$
frozen at the first erasure $\eta=\inf\{s\ge0:\zeta_s=0\}$. This includes
conditioning on the whole past and using a measurable test depending on the
path at $T$. For deterministic times combine the lifetime Markov property
with the conditional grid construction. To pass to arbitrary stops, restrict
to $\sigma>b$ for deterministic $b>0$. On this finite band the law after
$b$ is a mixture of killed restart laws. Apply §1.2 on $\{b<T<\sigma\}$,
using $T<\sigma$ exactly when the restart has not yet been killed at $T$.
Let $b$ decrease to zero. See LG99, IV.4 following Theorem IV.6.

*Needs:* §§1.2, 2.1; SpectrallyPositiveLevyProcesses §4.4.

**Check.** For $w$ of positive length the killed run stays at the trivial
path after erasure, whereas under $P_w$ a fresh positive lifetime occurs
almost surely within every subsequent time interval of positive length.

## Layer 3: Grafts along an ancestral path

### 3.1 The initial path up to erasure

Under $P_w$, before erasure, take all components $(l,r)$ of
$\{\zeta_s>\min_{v\le s}\zeta_v\}$. Prove that $W_l=W_r$ is $w$ cut at
$h=\zeta_l$, that the times are measurable endpoints in a countable enumeration
and that the run
$$
 V_s(u)=W_{(l+s)\wedge r}(h+u),\qquad
 \zeta_s(V)=\zeta_{(l+s)\wedge r}-h
$$
is an excursion from $w(h)$ of duration $r-l$. Establish the Poisson law
of the point measure of $(h,V)$ with intensity
$$
 2\,{\bf1}_{0<h<|w|}\,dh\,\mathbb N_{w(h)}(dV).
$$
Prove that the durations sum to $\eta$ and that the time before the start
of each graft is the sum of durations at strictly greater heights. The same
identities with a nonnegative test of the tip express occupation as the sum
of graft occupations. Translate each graft by $-w(h)$ to get the intensity
with $\mathbb N_0$ that is used for testing relative minima.

Use the first rational in each component in a fixed enumeration to avoid
multiple counting. Show that this gives measurable random measures also
off the full-measure set, using the endpoint tests in the definition of
branches. Until the first zero the lifetime is Brownian motion. Apply the
excursion theorem at its minimum, with the conversion in §2.1. Conditionally
on the lifetimes, erase-and-grow gives independent spatial markings, first
on finite families of intervals and then on the countable family. Apply
Poisson marking with the probability kernel of labels given a lifetime.
Prove simplicity in height by restricting to finite duration bands. The
contact set has zero Lebesgue measure by Brownian reflection and Fubini.
See LG99, Lemma V.5 and LG14, Lemma 3.

*Needs:* §§1.1–1.2, 2.1–2.2; SpectrallyPositiveLevyProcesses §§3.1, 4.1–4.2; StochasticCalculus §6.2; Tau Ceti Poisson random measures, marking and Laplace functionals.

**Check.** For $|w|=a$ the sum of durations has Laplace transform
$\exp(-a\sqrt{2\lambda})$, that of a Brownian first zero from $a$. Using
$\mathbb N$ instead of $2\mathbb N$ would halve the exponent.

### 3.2 A time chosen by Lebesgue measure

Under $\mathbb N_x(dW)\,{\bf1}_{0<s<\sigma}\,ds$, prove the joint identity
for the path $W_s$, the past $(W_{(s-t)^+})_{t\ge0}$ and the future
$(W_{s+t})_{t\ge0}$. Integrate the length $a$ of $W_s$ against $da$.
Given $a$, use a Brownian path from $x$ of length $a$. Given that path, the
two sides are independent copies of §1.2 started there and frozen at erasure.
Consequently the two graft measures each have the intensity of §3.1 and
account separately for the corresponding time intervals. In original time
order the past grafts are reversed. Their conditional law is unchanged.

For the length marginal integrate the entrance density $q_s(a)$ in $s$.
Derive this density by conditioning on the total duration using the
normalized excursion densities of ContinuumRandomTrees and integrating the
remaining first-passage density. The path marginal follows from Brownian
labels along a branch, as in LG99, Proposition IV.2(ii) with one mark.
Apply §2.3 at deterministic $s$ and integrate to remove the future test
first. Reverse the marked measure via $s\mapsto\sigma-s$ and repeat for
the past. Restrict to bounded length bands when disintegrating.

*Needs:* §§2.1–2.3, 3.1; BrownianSnake §2.3; ContinuumRandomTrees §4.3; Mathlib Tonelli and kernels.

**Check.** The expected contour time with lifetime in $(b,c)$ under
$\mathbb N_x$ is $c-b$ for $0\le b<c$. Using a uniformly sampled time
conditional on duration inserts a factor $1/\sigma$ and changes this identity.

## Layer 4: First visits to negative labels

### 4.1 Hitting mass and strict crossing

Let $S_r=\inf\{s:\widehat W_s=-r\}$, with value infinity on a miss.
For every fixed $r>0$ prove the stopping-time property,
$\mathbb N_0(S_r<\infty)=3/(2r^2)$ and immediate strict crossing on a hit.
The hit lies in $(0,\sigma)$. Under the probability conditioned on a hit,
the future, given the past, has the killed law from $W_{S_r}$. In particular
the graft measure after $S_r$ satisfies §3.1 conditionally, including its
time accounting. See LG14, (1) and Lemmas 3–4.

Here is a route that also produces the prefix law in §4.2. Translate the
boundary to zero and the start to $x>0$. For any real start $x$ let
$A_s$ count time with negative tip before $s\wedge\sigma$, and for $\lambda>0$
put $u_\lambda(x)=\mathbb N_x[1-\exp(-\lambda A_\sigma)]$.
Prove positivity and the bound $\sqrt{\lambda/2}$ by the one-mark formula
and §2.1. On each trajectory apply the fundamental theorem of calculus
to the absolutely continuous clock,
$$
 1-e^{-\lambda A_\sigma}
 =\int_0^\sigma \lambda {\bf1}_{\{\widehat W_s<0\}}e^{-\lambda A_s}\,ds .
$$
Apply Tonelli, mark that time in §3.2 and use the Laplace functional on
**the past alone**. For Brownian motion $B$ from $x$ obtain
$$
 u_\lambda(x)=E_x\int_0^\infty \lambda {\bf1}_{B_a<0}
      \exp\left(-2\int_0^a u_\lambda(B_t)\,dt\right)da .
$$
For $x>y\ge0$, split at the first visit to $y$. This expresses $u_\lambda(x)$
as $u_\lambda(y)$ times the expected exponential up to that visit. The bound
on $u_\lambda$ and the Brownian hitting transform give continuity on
$[0,\infty)$. On a compact interval inside the positive half-line solve the
linear boundary problem $v''=4u_\lambda v$ with boundary values $u_\lambda$.
Construct two fundamental solutions by writing the equation as a
first-order system. Its coefficient matrix is bounded and continuous on
the interval. Iterate local Picard–Lindelöf on a finite mesh using the
uniform Lipschitz bound, and read the second derivative from the system.
The solution with left data $(0,1)$ stays strictly increasing and positive
to the right, since it is convex until a first return to zero. The right
endpoint value therefore determines a unique initial slope. Itô's formula
up to exit identifies $v=u_\lambda$. The bounded
positive convex solution of $u''=4u^2$ has limit and limiting derivative zero
at infinity. The first integral gives
$u_\lambda(x)=3/[2(x+c_\lambda)^2]$,
$c_\lambda=\sqrt{3/(2u_\lambda(0))}$. Dilation gives
$u_\lambda(0)=\sqrt\lambda\,u_1(0)$.

Pass to the increasing limit. Continuity of the resulting tail in the starting
distance identifies weak and strict crossing masses. For immediate crossing,
the interior local minimum values of any continuous tip are countable by
rational intervals. Integrate over levels, then use scaling to pass from
almost every negative level to each fixed negative level. A delay after the
first hit would give such a local minimum.

*Needs:* §§2.1–2.3, 3.1–3.2; StochasticCalculus §§5.1, 6.1–6.2; Tau Ceti Poisson Laplace functional; Mathlib local Picard–Lindelöf, fundamental theorem of calculus and monotone convergence.

**Check.** At distance one the mass is $3/2$. Doubling the start-to-boundary
distance divides it by four. Counting both sides of the mark in the
exponential would give $u''=8u^2$.

### 4.2 The historical path at the first hit

Condition $\mathbb N_0$ on $S_r<\infty$, and write $Y=r+W_{S_r}$,
$L=\zeta_{S_r}$. For $a\ge0$ and nonnegative Borel $F$ of a path cut at
$a$, prove with $B$ started at $r$ and $\tau$ its first zero
$$
 E[{\bf1}_{a<L}F(Y|_{[0,a]})]
 =E_r\left[{\bf1}_{a<\tau}F(B|_{[0,a]})\frac{r^2}{B_a^2}
       \exp\left(-3\int_0^a\frac{dt}{B_t^2}\right)\right].
$$
Prove that $Y$ ends at its first zero, solves $dY=dB-2\,dt/Y$ before killing
and has the unique killed BES$(-3)$ law. Prove the joint reversal identity
$$
 (L,(Y_{(L-t)^+})_{t\ge0})\ \overset d=\
 (L_r,(R_{t\wedge L_r})_{t\ge0}),\qquad
 L_r=\sup\{t:R_t=r\},
$$
where $R$ is the Euclidean norm of seven independent Brownian motions from
zero. Include the radial strong Markov property, scaling, finite moments of
every positive order for first passage to a positive radius, and independence
of successive first-passage increments at increasing deterministic radii.
Use the Borel space of Moore paths on both sides of the reversal identity.
The lifetime is a coordinate. This lets a consumer observe first hits
and integrals along the reversed path. For a finite list of increasing
radii, successive **whole segments** between first visits, translated in
time and stopped at their own lengths, are independent (`radial_blocks`).
By rotation invariance and Brownian restart, their conditional laws at the
successive stops depend only on the two deterministic radii. Any finite
list can be extended to an increasing sequence. Scaling radii by $c>0$
multiplies times by $c^2$ and spatial values by $c$ (`radial_block_scale`).

**Prefix route.** Use an independent exponential clock of rate $\lambda$ in
negative occupation time, with no mark if the clock does not ring. On a hit
the marked time decreases to the first zero as $\lambda$ increases with a
common unit exponential. Before taking limits require lifetime greater than
$a$ and minimum on the prefix greater than $\delta>0$. Apply §3.2 with the
one-sided weight from §4.1. Integrate the remaining spine after $a$ by the
Brownian Markov property. It contributes $u_\lambda(B_a)$. On the prefix
the exponential contains $-2\int_0^a u_\lambda(B_t)dt$. At continuity points
of the limiting lifetime law the indicators of survival converge. On survival,
the observed prefix eventually agrees **exactly** with the prefix at first
hit by coherence. Dominate the left side by the finite hitting measure and
the right side by $3/(2\delta^2)$ for tests bounded by one. Decrease continuity
points to $a$ using restriction of the longer prefixes, then let $\delta$
decrease to zero. Every strict ancestor was visited earlier. Divide by the
hitting mass. This specializes the conclusion of DLG02, Theorem 4.6.2,
(4.28), to the quadratic mechanism $2u^2$. Localize in compact subintervals
of $(0,\infty)$ and apply Itô and Girsanov to identify the drift. The
terminal equality $Y_L=r+\widehat W_{S_r}=0$ and strict positivity at
all strict ancestors show that killing occurs at the first zero. To obtain
`hitPath_killed`, solve the integral equation with a given continuous
Brownian driver up to exit from increasing compact intervals in $(0,\infty)$.
The truncated drifts are Lipschitz. The solutions are measurable in the
driver and agree up to the smaller exit. Their stopped laws agree with
the corresponding localized prefix law. Thus their limiting exit time is
finite and the continuous endpoint is zero almost surely. Extend constantly
there. Local uniqueness and the first-zero condition give pathwise uniqueness
including the lifetime.

**Reversal route.** Starting with radial Brownian motion prove that its
transition density $p_t(x,y)$ relative to $dy$ on positive radii satisfies
$x^6p_t(x,y)=y^6p_t(y,x)$. Its potential at $r>0$ is
$$
 G(x,r)=\int_0^\infty p_t(x,r)dt
       =\tfrac25 r\min(1,(r/x)^5)
$$
with the first branch at zero. Integrate the seven-dimensional Gaussian
density in time, then average the Newtonian kernel over a sphere using
the mean value property inside and outside, with continuity at the sphere.
Prove that the probability of a subsequent visit to $r$ is
$G(x,r)/G(r,r)$ by stopping the radial harmonic function $x^{-5}$.
By the Markov property the tail of last exit after $t$ equals
$\int_t^\infty p_s(x,r)ds/G(r,r)$. Thus the last-exit density at $t>0$
is $p_t(x,r)/G(r,r)$. Disintegrate at that time using this future density
at every earlier deterministic observation. To justify observations at fixed
lags before last exit, approximate the last exit on a time grid, testing
bounded continuous cylinders at positive, distinct lags with the lifetime
in a compact interval strictly beyond them. Use continuity of the transition
densities and Gaussian domination there, then exhaust. Integrating out the
initial stretch from zero gives $G(0,y)$. Reverse the product of densities
to get the killed transition density $p_t(x,y)(x/y)^5$, the change of drift
from $3/x$ to $-2/x$. This proves the reversal used in U13, p. 2951.
Exit-time moments follow from a uniform positive probability of leaving a
fixed ball in one unit of time and scaling.

*Needs:* §§3.1–3.2, 4.1; StochasticCalculus §§5.1, 5.4, 6.1–6.2, 6.5, 7.3–7.4, 9.2, 9.4; Mathlib Gaussian integration and dominated convergence.

**Check.** After first reaching $r$, the radial path reaches $2r$ almost
surely and returns from there with probability $2^{-5}$. Stopping at the
first visit to $r$ loses these returns. The drift corresponds to dimension
$-3$. The law of the path at the global minimum in LG14, Theorem 5, has
dimension $-5$.

### 4.3 Oscillation between first hits

Prove U13, Lemma 2.2. There is a universal $0<\beta<1$ such that for every
$0<\mu<A$ and $0<\kappa<1$ there is $C<\infty$ with, for
$\mu\le r\le A$ and $0<\varepsilon<\mu/2$,
$$
 Q_0\left(S_r\le1-\kappa,\quad
   \sup_{S_{r-\varepsilon}\le s\le S_r}\widehat W_s
      \ge-r+\sqrt{\varepsilon}\right)\le C\varepsilon^\beta .
$$
Prove the same bound on the ordered codes for the union of the forward
and reverse tests (`code_oscillation`), increasing $C$ by a factor of two.
Use `unit_code`, uniqueness and reversal of the pair law. A miss has
infinite hitting time. For joint measurability in the code and the level,
test for a hit on compact time intervals by minimizing $|Z+r|$. On ordered
finite endpoints use continuity of the maximum on the intervening interval.
These uniform bounds can be integrated over deterministic levels. Choosing
a level from the same sample requires a separate argument.

The forward event is readable by time $1-\kappa$. Use §2.2, then discard the
time cutoff under the excursion measure. Condition on hitting
$-b=-(r-\varepsilon)$, whose mass is uniformly bounded in this range.

On the reversed spine of §4.2 write $T_h$ for the first visit to radius $h$.
For sufficiently small $\varepsilon$ take all dyadic $h$ from $\varepsilon$
through $\varepsilon^{3/4}$. Before $T_h$ all starting labels are at most
$-b+h$. A graft in $(T_{h/2},T_h)$ with relative minimum below $-2h$ forces
the deeper hit. By §§3.1 and 4.1 the conditional probability of missing all
such grafts is the product of
$\exp(-3(T_h-T_{h/2})/(4h^2))$. The increments rescaled by $h^2$ are
independent with the same nonzero positive law, so its expectation is a
power of a constant strictly below one, with order $\log(1/\varepsilon)$
factors. Before the largest selected first visit, the probability of any
upward graft displacement exceeding $\sqrt\varepsilon/2$ is at most
$12 E[T_{\varepsilon^{3/4}}]/\varepsilon=O(\sqrt\varepsilon)$.
Use $\varepsilon+\varepsilon^{3/4}<\sqrt\varepsilon/2$ for the remaining
margin. Increase $C$ for the bounded range of larger $\varepsilon$.
This proves the claim with a positive exponent independent of the strip.

*Needs:* §§2.1–2.3, 3.1, 4.1–4.2; BrownianSnake §§3.1–3.2; Tau Ceti Poisson void probabilities.

**Check.** Each scale has the same averaged failure factor. An estimate
only on the probability at a single scale would give no decay in the
number of scales.

## Layer 5: Half-line exits and crossings

### 5.1 Cutting every ancestral path at the boundary

Fix $b<x$. Write $\tau_b(w)$ for the first visit to $(-\infty,b]$ along $w$,
with value infinity on a miss. Under $\mathbb N_x$ erase the open set
$\{s:\tau_b(W_s)<\zeta_s\}$, using the right inverse of retained contour time.
Prove the two endpoints of each erased interval carry identical paths ending
at $b$. Check also maximal plateaus of the retained clock. At a retained
time in a nontrivial plateau the tip must equal $b$, since a path strictly
above $b$ would have a whole neighbourhood of retained times. Between any
two retained times there the minimum lifetime cannot be strictly below
either endpoint lifetime. The path at that minimum would be a strict
prefix lying strictly above $b$. Coherence therefore makes the retained
path constant along the plateau. Use compactness and continuity on the
retained set to descend to the new clock.

Construct $T_b W$ (`truncateRun`) on all inputs. Read $W$ at the right
inverse of the retained clock at nonnegative rational times. Use zero
for an empty infimum. Take the unique continuous extension if one exists,
and otherwise use the constant length-zero path at zero. Prove joint
Borel measurability in $(b,W)$. The excess event is Borel by testing
minima on compact initial segments with rational lengths strictly below
the lifetime. The retained clock is a measurable integral, and its right
inverse uses a strict inequality so one can take the infimum over
rational times, testing emptiness separately. Evaluation on the countable
dense set embeds the Polish run space injectively and measurably in a
countable product. Use the Borel image and inverse. Under $\mathbb N_x$
prove that $T_b W$ reads the right inverse at **all** times by the
plateau argument above. For each fixed $c<b<x$, prove almost surely
$T_b(T_c W)=T_b W$. The times retained at $b$ are also retained at $c$.
Changing variables by the retained clock at $c$ therefore gives the
clock at $b$ on composing the two erasures.

Construct the point measure $P_b$ of the subtrajectories of all erased
intervals with absolute starting label $b$. Prove measurability on the
excursion domain by enumerating components using rational times and
reading each graft from its two endpoints.

Build the half-line exit measure $Z_b\delta_b$. Prove that the following limit
exists almost everywhere for each fixed $b$, is finite, and agrees with a
Borel function of the truncation,
$$
 Z_b=\lim_{\eta\downarrow0}\eta^{-1}\int_0^\sigma
 {\bf1}_{\{\tau_b(W_s)<\zeta_s<\tau_b(W_s)+\eta\}}\,ds .
$$
Use the sequential liminf in `exitMass` for one measurable version. Prove
$\{Z_b>0\}=\{W_*<b\}=\{W_*\le b\}$ up to null sets, with $W_*=\min\widehat W$.

Prove the **special Markov property**. Given the whole truncation the
excursions in $P_b$ are Poisson with intensity $Z_b\mathbb N_b$. Use the
Laplace identity against every nonnegative measurable test of $T_b W$.
On a miss both Laplace factors are one. On a hit one can normalize the
restricted law by the finite hitting mass. These assertions specialize
[Abraham–Le Gall, v3, §§2.4–2.5, (8) and Proposition 13](https://arxiv.org/pdf/1509.06616v3#page=15).

Here is a half-line route to that result. Compare the stopping argument
of [Le Gall (1995), Proposition 2.3, Lemmas 2.5–2.7 and Corollary 2.8](https://doi.org/10.1007/BF01192468).
The following moment estimates give the needed approximations directly.

1. Restrict the strip to $\tau_b\le R$ for finite $R$. For two additive
   functionals $\int_0^\sigma f(W_s)\,ds$ and $\int_0^\sigma g(W_s)\,ds$
   with nonnegative measurable tests, prove by marking twice that their
   product integrates under $\mathbb N_x$ to
   $4\mathbb E_x\int_0^\infty U_a(f)U_a(g)\,da$. Here
   $U_a(f)=\mathbb E[\int_a^\infty f(B_{[0,t]})\,dt\mid B_{[0,a]}]$.
   Indeed given the first spine, the second mark is on a graft from
   either side. Integrate first over its attachment height $a$, then
   over the two independent Brownian continuations.
2. For the restricted strip integrand divided by $\eta$, write
   $\tau=\tau_b(B)$. Before $\tau$, $U_a$ equals the conditional
   probability of $\tau\le R$. From $\tau$ on it is
   $\mathbf1_{\{\tau\le R\}}(\tau+\eta-a)^+/\eta$. Thus the squared
   $L^2(\mathbb N_x)$ error to the limit is at most $4\eta$.
   Take $\eta=n^{-2}$ and squeeze the unnormalized strips between
   consecutive widths to get almost sure convergence for all widths.
   For boundaries $c\downarrow b$ the limiting masses with the same
   cutoff converge in $L^2$ by the two-mark formula, conditional Jensen
   and $\tau_c\uparrow\tau_b$. For each $c>b$ its limiting mass is
   visible in $T_b W$, by uniform continuity along the sample's compact
   family of paths separating the two levels in lifetime. Let integer
   $R$ tend to infinity. The lifetime is bounded on each excursion.
3. In each erased component attaining height excess $h>0$ above exit,
   stop at its first such attainment, then at erasure back to the exit
   path. The excess, taken as zero off the erased set, is continuous
   along coherent runs by agreement of prefixes. Define stopping
   times on the entire canonical space by rational tests. Take the
   supremum over $n\ge1$ of the first rational times after the previous
   stop with excess greater than $h-1/n$, using infima and infinity on a
   miss. For return use excess less than $1/n$ after attainment.
   The strict time tests give stopping times for the right limits of the
   filtration and continuity on coherent runs gives the desired first
   times. Let $K_h$ count the attainments.
   The contour time with excess in $(h,2h)$ comes entirely after those
   first attainments. Its mean is $h$ by one marking. Each stopped
   piece contributes time of mean $2h^2$ and second moment $O(h^4)$
   given the past at attainment, by Brownian restart and the killed
   Green density $2(x\wedge y)$, applied twice for the second moment.
   Thus $\mathbb N_x[K_h]=1/(2h)$. Center the successive contributions.
   Orthogonality bounds the squared error between the total time
   divided by $h$ and $2hK_h$ by $Ch$. The strip limit gives
   $2hK_h\to Z_b$ in probability on the hit.
4. Given the truncation and $K_h$, prove that the marks reaching $h$
   are independent with law $\mathbb N_b$ conditioned to reach $h$.
   First stop at excess $u<h$. On each stopped piece until erasure
   replace the initial segment of length $u$ by the constant $b$ and
   translate fresh increments accordingly. The resulting pieces are
   independent killed restarts from that constant segment given $K_u$
   and the truncation. Prove the factorization by iterating restart at
   attainment and erasure. The path at erasure is already determined at
   attainment, and the intervening contour time is deleted in $T_b W$.
   Select pieces reaching $h$ by independent thinning with probability
   $u/h$. Let $u\downarrow0$. On the finitely many selected components
   the omitted beginnings shrink to zero and the spatial correction
   vanishes uniformly. Apply the same restart at first height $u$ under
   $\mathbb N_b$ conditioned to reach $h$ to identify the limiting
   common law. For tests supported above a fixed positive height, take
   $h\downarrow0$ in the conditional product formula using the tail
   $1/(2h)$ and step 3. Exhaust the mark space. Positivity on the hit
   follows since on a strict crossing there is at least one mark.

*Needs:* §§1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1; SpatialPointProcessFoundations §5.2; StochasticCalculus §§5.1, 6.1–6.2; Tau Ceti negative exponential on extended nonnegative reals; Mathlib Borel embeddings, measurable integrals and countable sums.

**Check.** The integral of the approximating mass under $\mathbb N_x$ is one for every $\eta>0$.
In the one-mark formula a Brownian path from $x$ hits $b$ almost surely,
then exactly $\eta$ units of possible lengths satisfy the strip condition.

### 5.2 Exit mass before extinction

For each fixed $c<b<x$ prove almost surely that
$Z_c(W)=\int Z_c(V)\,P_b(W,dV)$.
Use the strip formula, first keeping finitely many grafts. For fixed $c<b$
only finitely many can reach $c$, by the special Markov property and the
hitting law. Deduce, for every $q\ge0$,
$$
 u_d(q)=\frac{q}{(1+\sqrt{2/3}\,d\sqrt q)^2},\qquad
 \mathbb N_x(1-e^{-q Z_b})=u_{x-b}(q),\qquad
 \mathbb E[e^{-qZ_c}\mid T_b W]=e^{-Z_b u_{b-c}(q)}
$$
where the conditional expectation is taken on hitting $b$. Indeed the
first transform at $q=3/(2(b-c)^2)$ is the mass of hitting $c$, by
the conditional probability of no graft reaching $c$. Vary $c$ to
cover $q>0$ and use the identity at zero directly. For the conditional
transform test against every nonnegative measurable function of $T_b W$
on the finite crossing event and apply §5.1 to $q Z_c$ on the grafts.
Prove $u_d(u_e(q))=u_{d+e}(q)$ for $d,e,q\ge0$, the mean
$\mathbb N_x Z_b=1$ by monotone convergence of the difference quotients
at zero, and $Z_b=0\Rightarrow Z_c=0$ almost surely by additivity and the
absence of grafts. Compare [Abraham–Le Gall, v3, (9)–(10)](https://arxiv.org/pdf/1509.06616v3#page=16).

Under $\mathbb N_0$ prove simultaneously for $0<a\le d<-W_*$ that
$Z_{-r}$ stays bounded away from zero at all rational $r\in[a,d]$.
For rational $0<a<d<D$, inspect a finite ordered grid of these depths.
At the first mass below $\eta$, the conditional probability of reaching
$-D$ is at most $3\eta/(2(D-d)^2)$. Use nesting and restrict to the
finite mass of hitting $-a$. Exhaust the rationals, let $\eta$ decrease
to zero and enlarge arbitrary intervals slightly within $(0,-W_*)$.

*Needs:* §§4.1, 5.1; Mathlib monotone convergence and conditional probability.

**Check.** As $q\uparrow\infty$, $u_d(q)$ tends to $3/(2d^2)$ for $d>0$.
Replacing the coefficient by $\sqrt{8/3}$ divides this limit by four.

### 5.3 Crossing a level in an arbitrary subtree

Under $\mathbb N_0$ prove, simultaneously for $W_*<b<0$,
$$
 \liminf_{\varepsilon\downarrow0}\varepsilon^{-2}
 \int_0^\sigma {\bf1}_{\{\widehat W_s\le b+\varepsilon,\,
                 \min W_s\ge b+\varepsilon/8\}}\,ds>0 .
$$
For the normalized code $(e,Z)$ take **every** $l<r$ with
$e_l=e_r<e_t$ for $l<t<r$. For every $\min_{[l,r]} Z<b<Z_l$
prove the same lower bound with time restricted to $[l,r]$ and the
ancestral minimum restricted to heights $[e_l,e_s]$. Prove this for
the code rerooted at its first tip minimum too. Constants may depend on
the sample, interval and level. This gives
[Le Gall, v2, Lemmas 2.4 and 5.3](https://arxiv.org/pdf/math/0607567v2#page=39),
including the side subtrees needed for the distance-zero relation.

1. For $h\le\varepsilon<2h$ dyadic in scale, choose a rational grid
   boundary $y\in[b+h/2,b+3h/4]$ of mesh $h/8$. In grafts at $y$ count
   tips at most $y$ whose post-exit path stays above $y-h/4$. The whole
   path then clears $b+\varepsilon/8$. After scaling, this occupation
   divided by $h^4$ is a Poisson sum with intensity $Z_y h^{-2}\mathbb N_0$
   and unit-scale test. Its negative exponential transform at one is
   $\exp(-cZ_y/h^2)$ with $0<c<\infty$. Positivity follows by marking a
   Brownian path ending below zero and staying above $-1/4$. Finiteness
   follows by bounding the test by duration inside $1-e^{-u}$.
2. On $Z_y\ge\eta$ the probability of occupation below $c\eta h^2/2$
   is exponentially small in $h^{-2}$ conditionally on the truncation.
   Sum over the $O(1/h)$ boundaries on compact negative bands and apply
   Borel–Cantelli, exhausting bands and $\eta\downarrow0$. Use §5.2.
3. Apply this full-measure statement to the grafts after every rational
   observation by restart, then transfer to unit duration by scaling.
   For an arbitrary interval as above choose a time $t$ strictly below
   $b$ in label and $v\in(l,t)$ with all labels on $[l,v]$ strictly
   above $b$. Take a mark from this rescaled dense set in $(l,v)$ with lifetime below
   $\min_{[v,t]} e$. The right graft containing $t$ starts before $v$
   and lies inside $[l,r]$. The missing ancestral prefix has a positive
   margin by the labels on $[l,v]$. For rerooting apply the result at all rational
   roots. An interval rooted at positive height represents a component
   unchanged for nearby roots on the same side of its attachment. At
   height zero in the minimum-rooted code there is no crossing below
   the root.

*Needs:* §§2.1–2.3, 3.1–3.2, 5.1–5.2; BrownianSnake §§2.4, 3.2, 5.4; ContinuumRandomTrees §§2.1–2.2, 4.1; Mathlib Borel–Cantelli and Tonelli.

## Layer 6: Minima, volume and conditioning

### 6.1 Increase points and minimum labels

For the normalized code call $s$ a one-sided minimum of $f$ if $f(s)$
is minimal on a nontrivial interval with endpoint $s$. Prove together
on a single event of probability one that

- $e$ and $Z$ have no common one-sided minimum. Each function may use
  either side, independently of the other.
- Distinct local minima of $Z$ have distinct values. The first minimum
  time $s_*$ is interior and the only minimizing time.
- For the code rerooted and recentered at $s_*$, both paths vanish at
  both endpoints and are strictly positive in the interior. On $(0,1)$
  there are no common one-sided minima, and distinct interior local
  minima of the new tip have distinct values (`ae_minimum_reroot`).
  Both conclusions require excluding the two endpoints, which are
  common minima with identical labels.

Write $D=-Z_{s_*}$. Prove that $D$ has no atoms and support $[0,\infty)$.
For each fixed $r>0$ prove that almost surely on a hit of $-r$ the tip
takes strictly smaller values arbitrarily soon after the first hit.

Use [Le Gall–Paulin, v2, Lemmas 3.1–3.2 and §4](https://arxiv.org/pdf/math/0612315v2#page=18).
Here are details of the quantifiers and of a reduction to opposite sides.

1. For a left lifetime minimum and right label minimum at an interior time
   work under the excursion measure. Local minima of lifetime can be
   treated by taking intervals with rational endpoints isolating them as
   unique minima. Just above the minimum along the path toward the right
   endpoint, Brownian labels drop immediately. All those initial heights
   are visited arbitrarily near the minimum. The same branch argument
   works at the initial endpoint, and reversal handles the terminal one.
2. Otherwise start at a rational time $u$ inside the left witness, with
   $\zeta_u\le A$. The proposed time $s$ is a running lifetime minimum.
   Lifetime drops strictly below $\zeta_s$ arbitrarily soon to the right,
   so choose $\delta>0$ rational with $\zeta_s>2\delta$ such that labels
   stay above or equal to $\widehat W_s$ through a drop of $2\delta$.
   At each first descent from $\zeta_u$ by $i2^{-n}$ with at least
   $\delta$ lifetime left, bound the chance that the tip stays within
   $\alpha$ from below of its current value through the next $\delta$
   of descent. By §3.1 and §4.1 it is bounded, averaging the reversed
   last $\delta$ of the Brownian history, by
   $$
    \mathbb E_\alpha[{\bf1}_{\{T_0>\delta\}}
       \exp(-3\int_0^\delta B_t^{-2}dt)]\le C_\delta\alpha^3 .
   $$
   Prove the bound by the localized $h(x)=x^3$ change of measure to
   BES(7). Its inverse third moment at $\delta$ is uniformly bounded in
   the starting radius by integrating the bounded Gaussian density in a
   unit ball and bounding the integrand outside. Sum over $O(A2^n+1)$
   descents with $\alpha=2^{-2n/5}$. Borel–Cantelli contradicts the
   witness at the first grid descent strictly below $\zeta_s$, using
   Hölder continuity of the ancestral path with exponent in $(2/5,1/2)$.
3. Scale to unit duration and reverse. Step 1 already rules out a
   one-sided tip minimum at either endpoint. At $0<s<1$, a common
   **left** minimum gives a right lifetime minimum after rerooting at a
   rational $u$ strictly inside the left lifetime witness. Indeed
   $m_e(u,s)=e_s$ and $d_e(u,v)\ge e_u-e_s$ on $[s,1]$. This interval
   has positive length and rotates to $[s-u,1-u]$ without wrapping.
   The label still has a left minimum after rotation. Use deterministic
   rerooting invariance simultaneously at the countably many chosen
   roots and reverse to cover common right minima.
4. Any two equal-valued local minima with distinct tree images contradict
   the separated compact minima theorem on a pair of rational intervals,
   conditional on the lifetime. Visits representing the same vertex
   would give a one-sided lifetime minimum. Immediate crossing follows
   from §4.1 by bounded prefix comparison before each fixed time less
   than one. In particular $D$ cannot have a positive atom, and the
   endpoint property rules out an atom at zero.
5. To transfer to the minimum root use the samplewise rotation of
   contour times. Uniqueness gives strict interior positivity of the
   new label, hence of the lifetime by compatibility. An interior
   one-sided lifetime minimum of positive height gives a second visit
   to the same vertex. Starting at the far end of the witness interval,
   take the first time at this height towards the corresponding endpoint
   of the contour, whose height is zero. This includes the far end
   itself if its height already agrees. The two visits remain distinct on the
   circle after undoing the rotation and still represent one vertex by
   the rerooting distance identity. Equal tree images force a one-sided
   minimum of the original lifetime. A one-sided label minimum would
   also rotate back, contradicting the preceding steps. At the old
   root neither side has a label minimum, so every interior local label
   minimum in the new code rotates back to an interior local minimum.
   Subtraction of a common label preserves distinct values.
6. For support condition on a nontrivial lifetime and regress the centered
   Gaussian labels on the value at a fixed positive height, say at time
   $1/2$. The regression coefficient lies in $[0,1]$ and is one there.
   The independent continuous Gaussian residual has positive probability
   in every uniform ball about zero. Prove this by taking the difference
   of two independent copies in the same small ball from a countable
   cover. Varying the regression variable realizes every positive depth
   to arbitrary accuracy.

*Needs:* §§2.1–2.3, 3.1, 4.1–4.2; BrownianSnake §§2.3–2.4, 3.1–3.2, 5.4; ContinuumRandomTrees §§2.1–2.2, 4.1–4.3; StochasticCalculus §§5.1, 5.4, 6.1–6.2, 7.3–7.4, 9.4; Mathlib Gaussian processes and Borel–Cantelli.

**Check.** The immediate crossing assertion fixes $r$ before the
probability-one event. Taking $r=D$ instead would require a label
strictly below the global minimum.

### 6.2 Occupation near the minimum

For every integer $k\ge1$ and $0<\delta\le1$ prove, for all $\varepsilon>0$,
$$
 J^{(1)}_\varepsilon=\int_0^1{\bf1}_{\{Z_s\le-D+\varepsilon\}}\,ds,
 \qquad
 \mathbb E[(J^{(1)}_\varepsilon)^k]\le C_{k,\delta}\varepsilon^{4k-\delta}.
$$
Build first the following consequence of
[Le Gall, v3, Proposition 9](https://arxiv.org/pdf/2105.05615v3#page=9)
at spatial scale one, for $x>0$ and integers $p\ge1$,
$$
 m_p(x)=\mathbb N_x\!\left[
 {\bf1}_{\{W_*>0\}}\left(\int_0^\sigma{\bf1}_{\{\widehat W_s\le1\}}\,ds\right)^p
 \right]\le C_p(1+x)^{-3}.
$$

1. Derive the Green density of Brownian motion on $(0,\infty)$ killed
   at zero and at rate $6/x^2$,
   $G(x,y)=\frac27(x\wedge y)^4(x\vee y)^{-3}$. Integrate against
   continuous compactly supported tests, verify the inhomogeneous
   equation, apply stopped Itô on compact subintervals and exhaust the
   half-line. The potential vanishes at both boundaries for these tests.
   Extend by equality of measures and nonnegative integration.
2. Mark one occupation time. The probability of no graft reaching zero on
   either side of the positive spine gives the killing weight by §4.1.
   Thus $m_1=G{\bf1}_{(0,1]}$. For $p>1$ partition the other $p-1$ marks
   according to the graft containing each of them. A block of size $i$
   contributes $4m_i(B_t)\,dt$ along the spine. Use Poisson restriction
   and factorial moments on finite windows and pass by monotone convergence.
   Ordering distinct attachment times and applying the Brownian Markov
   property gives sums of iterated potentials, with innermost potential
   $m_1$ and successive operations $f\mapsto G(m_i f)$, $1\le i<p$.
   Integrating the displayed density gives $G((1+y)^{-6})(x)\le
   C(1+x)^{-3}$, which closes induction.
3. Write $J_\varepsilon$ for the analogous occupation up to $\sigma$.
   Under $\mathbb N_0$ split $-W_*$ into bands
   $[j\varepsilon,(j+1)\varepsilon)$, $j\ge0$. Translate by
   $(j+1)\varepsilon$ and scale by $2\varepsilon$. Each band contributes
   at most $(2\varepsilon)^{4p-2}m_p((j+1)/2)$ to the $p$th moment.
   Sum and restrict duration to $[1/2,1]$. At duration $a$ the occupation
   has law $aJ^{(1)}_{\varepsilon/a^{1/4}}$. This proves the bound at
   order $p$ with exponent $4p-2$. For $\varepsilon\le1$ take $p\ge k$
   with $2k/p\le\delta$ and use the probability-space moment inequality.
   For larger $\varepsilon$ use $J^{(1)}_\varepsilon\le1$.

*Needs:* §§2.1–2.2, 3.1–3.2, 4.1, 6.1; SpatialPointProcessFoundations §§5.2–5.3, 6.1; StochasticCalculus §§5.1, 6.1–6.2; Mathlib Tonelli, monotone convergence and Hölder's inequality.

**Check.** The derivative in $y$ of $G(x,y)$ jumps by $-2$ at $y=x$.
Also $G1(x)=x^2/5$.

### 6.3 Conditioning to stay positive

Under the normalized law prove, as $\varepsilon\downarrow0$,
$$
 \Pr(D<\varepsilon)\sim (2/21)\varepsilon^4,\qquad
 \mathcal L((e,Z)\mid D<\varepsilon)\Longrightarrow
 \mathcal L(\operatorname{reroot}_{s_*}(e,Z))
$$
in the product uniform topology. The new tip is strictly positive in
the interior and zero at both endpoints. These are the code statements
of [Le Gall–Weill, v1, Theorems 1.1–1.2](https://arxiv.org/pdf/math/0501066v1#page=3).
Prove the following intermediate estimates and weighted limit. They use
the Green density of §6.2 to implement the truncation argument of
[their §3, in particular Lemmas 3.5–3.6](https://arxiv.org/pdf/math/0501066v1#page=22).

Put $L_\varepsilon=\int_0^\sigma{\bf1}_{\{\widehat W_s<W_*+\varepsilon\}}ds$.
Under $\mathbb N_0$ prove for $0<\varepsilon<d$,
$$
 \mathbb N_0[L_\varepsilon^2; W_*<-d]\le C\varepsilon^8/d^2,\qquad
 \mathbb N_0[\sigma L_\varepsilon; W_*\ge-d]\le C\varepsilon^4 d^2 .
$$
For each $a>0$ and bounded measurable $F$ of the run prove
$$
 \varepsilon^{-4}\mathbb N_0[F L_\varepsilon;\sigma\ge a]\longrightarrow
 (2/21)\mathbb N_0[F;\sigma\ge a].
$$

1. For the square, sum the band bound of §6.2 over
   $j\ge\lfloor d/\varepsilon\rfloor$. For the second estimate mark a low
   time of height $t$. Given the Brownian spine $B$, positivity above
   $B_t-\varepsilon$ uses the same killing rate as §6.2 on the shifted
   path. Reverse the increments to get a Brownian path started at
   $\varepsilon$ and ending at $x=\varepsilon-B_t$. On the shallow event
   $x\le d+\varepsilon$. Drop the shallow condition after imposing this
   restriction. The remaining grafts have total conditional mean duration
   $4\int_0^t G1(B_s-B_t+\varepsilon)\,ds$ given survival. Bound the result by
   $$
   4\int_0^\infty G(\varepsilon,y)\,(y^2/5)
                    \int_0^{d+\varepsilon}G(y,x)\,dx\,dy .
   $$
   Split at $d+\varepsilon$ using $G(\varepsilon,y)\le
   (2/7)\varepsilon^4 y^{-3}$ and the inner bound
   $C\min(y^2,(d+\varepsilon)^5y^{-3})$.
2. Cut at $-d$ on $\{W_*<-d\}$. The retained contour can contribute
   only if $-W_*\le d+\varepsilon$. Its scaled contribution tends to
   zero in mean by the square bound and the continuous hitting tail.
   For the erased forest of mass $z=Z_{-d}>0$, center at the cut.
   Mark a graft by the Mecke equation and a time in it by §3.2. The
   other grafts must avoid the level $-x$ in the reversed calculation,
   with probability $\exp(-3z/(2x^2))$. Hence the conditional mean of
   scaled low occupation in the forest is
   $$
      z\varepsilon^{-4}\int_0^\infty
        G(\varepsilon,x)e^{-3z/(2x^2)}dx\ \longrightarrow\ 2/21 .
   $$
   The bound in step 1 on $G(\varepsilon,x)$ gives domination by this
   same constant after integration. The forest minimum agrees with the
   global one after restoring the spatial shift. This proves the limit
   against bounded functions of the truncation on each hit.
3. Recover bounded continuous run tests on $\{W_*<-d\}$. Telescope
   truncations on a refining grid of depths starting at $d$, stopping
   just before the actual minimum. Each increment from depth $b$ to
   $c>b$ is tested on hitting $-c$ and is measurable in the deeper
   truncation by nesting. Cap the grid at a finite depth and let that
   cap increase. The last truncation tends to the run by uniqueness
   of its minimum, since the total erased duration tends to zero.
   Transfer the approximation uniformly in $\varepsilon$ by the square
   bound and Cauchy–Schwarz. Density of bounded continuous tests in
   $L^2$ of the finite hit restriction gives bounded measurable tests.
   Insert $\{\sigma\ge a\}$, then let $d\downarrow0$ by the second
   estimate of step 1.
4. Use rerooting invariance to replace $\sigma$ times a test of the
   normalized code on $W_*>-\varepsilon$ by its integral over rerootings
   at low times. Keep duration in a compact interval about one. All
   these rerootings approach the minimum rerooting uniformly over the
   low times for each sample. Transfer this replacement in mean by
   steps 1 and 3. Divide by duration inside the test and disintegrate.
   For a nonnegative bounded continuous code test $f$, the numerator
   $\mathbb E[f(e,Z){\bf1}_{D<u}]$ increases in $u$. Its averages at
   $u=\varepsilon/\sigma^{1/4}$ over $[1,1+h]$ and $[1-h,1]$
   therefore bound its value at $\varepsilon$ from below and above.
   Divide by $\varepsilon^4$, take limits and shrink $h$ to zero.
   The test one gives the equivalent, hence the conditional limit.

*Needs:* §§2.1–2.2, 3.1–3.2, 4.1, 5.1–5.2, 6.1–6.2; BrownianSnake §§3.2, 5.4; ContinuumRandomTrees §4.1; SpatialPointProcessFoundations §§5.2–5.3, 6.1; Mathlib density in $L^2$, Cauchy–Schwarz and dominated convergence.

## Downstream consumers

For a uniform positive labelled tree with root label one, the input to
conditioning is joint convergence on the **ordered pair** of codes. Use
§6.1 for continuity at a fixed positive barrier and §6.3 as that barrier
decreases. The discrete conditioning argument needs its own estimate of
the sampling bias.

For the Brownian map the crossing estimate of §5.3 controls possible
identifications, while §6.2 controls the volumes of small balls. The
first-hit application also needs the **ordering** in §3.1. A height
band on the reversed path selects subtrees with known positions and
durations. One can recover the exploration time at a descent by summing
the durations of the earlier grafts. This is the data used in U13,
Appendix, (62) and the proofs of Lemmas 2.2 and 5.1. The six conditions
of the latter lemma involving the geodesic argument belong to the
metric-space application. The forward tests use the grafts **after** the
first hit, conditional on its past. For the other direction reverse the
whole contour first, so that its first hit corresponds to the original
last hit. See U13, Appendix, pp. 2951–2952, starting just after (62).
Neither test needs the law of the grafts preceding the same first hit.

## Scope and ownership

The spatial motion is one-dimensional Brownian motion. The initial paths
may be arbitrary finite continuous real paths. This development owns
the path-valued restart family, the excursion kernel in the Brownian
normalization, its branch and boundary decompositions, first-passage
laws and estimates, and the continuous conditioning theorem. It does
not construct general superprocesses, solve boundary problems on
arbitrary domains, condition discrete trees or identify a map metric.

The index-two input is used only for the lifetime. The negative-dimensional
killed Bessel law and the last-exit reversal are targets here. The positive
integer radial process from a nonzero starting point is supplied by
StochasticCalculus. Starting at zero uses the Euclidean Brownian realization
and the explicit potential. The Markov property at a single time does not
identify the conditional law after deleting **all** excursions beyond a
spatial boundary. Section 5.1 supplies the additional theorem.

## Exact supplier contracts

### From Mathlib

Use continuous maps with compact-open topology, Borel structures, conditional
measures, kernels, measurable integration, Gaussian laws, compactness,
projective limits, weak convergence, real analysis and ordinary differential
equations. Use the existing laws on the unit interval. The nonnegative
time axis uses Lebesgue measure pulled back by its inclusion into the reals.

### From Tau Ceti

The following names refer to [f98bd9c3c](https://github.com/TauCetiProject/TauCeti/tree/f98bd9c3c208db35fc8f57a4d28b8c152fb83008)
under `TauCeti/`.

- `Topology/PathSpace/Moore.lean` supplies `MoorePath`, evaluation, reversal
  and continuous mapping. The real Borel instance comes through BrownianSnake.
- `Probability/BrownianMotion/WienerMeasure.lean` supplies `wienerMeasure`
  on continuous paths from zero. Use `Probability/Process/Kolmogorov/Chentsov.lean`,
  `IsKolmogorovProcess.exists_continuous_modification`, on compact clocks
  by constant extension, and Brownian supremum estimates from reflection.
- `Probability/PointProcess/Poisson/Basic.lean` supplies
  `TauCeti.Probability.IsPoissonRandomMeasure`. Use the Laplace formula in
  the same directory and `IsPoissonRandomMeasure.exists_isMarkovKernel_marking`
  in `Marking.lean` on σ-finite standard Borel ground spaces. Use
  `ENNReal.expNeg` for excursion tests that can have infinite integral.

### From TauCetiRoadmap.BrownianSnake

Use §1.1 for the topology and Borel structure on stopped paths, §1.3 for
the homeomorphism of coherent unit histories and compatible codes,
§§2.3–2.5 for simultaneous descent, branch laws, separation of fixed
compact sets, regrowth and locality of the conditional past. Use §§3.1–3.2
for the unique normalized joint and history laws, reversal and continuous
rerooting, and §5.4 for rerooting invariance at deterministic times.

### From TauCetiRoadmap.ContinuumRandomTrees

Use §§2.1–2.2 for coding distances, tree fibres and the rerooting isometry.
Use §§4.1–4.3 for the first
minimizer, cyclic shift, bridge, Brownian hitting density and normalized
excursion law, and §5.5 for the Vervaat identification.

### From TauCetiRoadmap.SpectrallyPositiveLevyProcesses

Use §1.4 at index two, §3.1 for the infimum, §§4.1–4.4 for the excursion
process indexed by minus the infimum and its killed transition formula,
§§5.1–5.4 for scaling, duration disintegration, the stopped prefix density
and shape, and §6.3 to identify the normalized excursion through its bridge.
The transformation to our clock and spatial variance is in §2.1.

### From TauCetiRoadmap.SpatialPointProcessFoundations

Use §§5.2–5.3 for Laplace, void, Mecke and factorial moment formulas and
§6.1 for restriction. For σ-finite intensities use finite windows and
exhaustion. Identify the random measure by the independent-count
characterization at the pin before applying these formulas.

### From TauCetiRoadmap.StochasticCalculus

Use §§5.1, 5.4 for stopped Itô formula and stochastic exponentials,
§§6.1–6.2 for Brownian restart, reflection and exits, §6.5 for the
mean-value property, §§7.3–7.4 for density processes and local changes of
drift, and §§9.2, 9.4 for localized uniqueness and radial processes from
positive radii. All singular changes of drift are first stopped in compact
subintervals of the open half-line.

## References

- **LG99.** J.-F. Le Gall, [*Spatial Branching Processes, Random Snakes
  and Partial Differential Equations*](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Book-Zurich.pdf),
  1999, IV.1, IV.4, Proposition IV.2, Proposition IV.5, Theorem IV.6
  and Lemma V.5.
- **DLG02.** T. Duquesne and J.-F. Le Gall, [*Random Trees, Lévy Processes
  and Spatial Branching Processes*](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Mono-revised.pdf),
  Astérisque 281 (2002), revised author version, Theorem 4.6.2 and (4.28). The prefix proof above
  treats only the Brownian case.
- **LG14.** J.-F. Le Gall, [*Bessel processes, the Brownian snake and
  super-Brownian motion*](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Decompomini.pdf),
  June 2014 version, (1), Lemmas 3–4 and Theorem 5.
- **U13.** J.-F. Le Gall, [*Uniqueness and universality of the Brownian
  map*](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/AOP792.pdf),
  Annals of Probability 41 (2013), Lemma 2.2 and Appendix, pp. 2950–2959.
- The references for exit masses, crossing, increase points, occupation and
  conditioning are linked at the individual claims in Layers 5–6. The
  one-dimensional reductions using marked paths and Green densities are
  proof routes for the targets here.
