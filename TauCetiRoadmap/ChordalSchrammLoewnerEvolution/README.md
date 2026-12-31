# Roadmap: chordal Schramm–Loewner evolution

**Summary.** Grow a closed slit upwards from zero in the upper half-plane.
The conformal map that removes a straight slit of height $2\sqrt t$ sends
$z$ to $\sqrt{z^2+4t}$, with the branch asymptotic to $z$. Its time derivative
is two divided by its current value. Move the pole along a continuous real
path $W$ and this becomes the chordal Loewner equation
$$
 \dot g_t(z)=\frac{2}{g_t(z)-W_t},\qquad g_0(z)=z .
$$
Each point has a lifetime. The points of the upper half-plane that have
ceased to exist by time $t$ form the hull $K_t$. It includes regions cut
off from infinity.

For $\kappa\ge0$, construct chordal $\mathrm{SLE}_\kappa$ by taking
$W=\sqrt\kappa B$ for standard real Brownian motion $B$. Show that among
chains driven by continuous paths from zero these are exactly the laws
invariant under Brownian scaling and independent restart. Restart means
mapping away the old hull, translating the pole to zero and growing afresh.
For SLE this works even at almost surely finite stopping times of the
Brownian filtration.

For each fixed nonzero real mark the lifetime is infinite almost surely
through $\kappa=4$ and finite almost surely above $4$. Above $4$, for
$x,y>0$, the probability of swallowing $x$ before $-y$ is the distribution
function at $y/(x+y)$ of the symmetric beta law with both parameters
$1-4/\kappa$. For each fixed $\kappa\ge0$ other than $8$, construct a
continuous curve from zero generating the hulls almost surely. For
$0\le\kappa\le4$ the curve is simple and stays strictly above the real
line after time zero.

Tau Ceti supplies maximal ODE solutions and Wiener measure. LevyProcesses
identifies continuous processes with stationary independent increments.
StochasticCalculus supplies the stopped Itô formula. Tau Ceti's conformal
mapping library controls images of short semicircles. Layer 1 builds the
deterministic flow. Layer 2 recovers its driver and characterizes SLE.
Layer 3 follows real marks. Layer 4 bounds derivatives near the moving
pole and constructs the tip. Layer 5 identifies the domains cut out by
the tip and proves simplicity.

## Conventions

- Use $\mathbb H=\{z\in\mathbb C:\Im z>0\}$ (`halfPlane`). Holomorphic
  maps are functions on $\mathbb C$ with assertions on open sets. Times
  are `ℝ≥0`, lifetimes are `ℝ≥0∞`. On an open real time interval use the
  real derivative. Extend a driver constantly before zero.
- A `Driver` is a continuous path $[0,\infty)\to\mathbb R$ with the
  compact-open topology. Deterministic results allow arbitrary $W_0$.
  Random drivers start at zero almost surely. All path laws use Borel
  sets. On arbitrary arrays of point observations use the product
  σ-algebra. Every almost sure path assertion is simultaneous in its
  time variables for a fixed choice of the deterministic parameters.
- Write $H_t=\mathbb H\setminus K_t$, $f_t=g_t^{-1}$ and
  $F_t(z)=f_t(W_t+z)$. A superscript $s$ denotes the evolution driven
  by $W^s_u=W_{s+u}-W_s$. Half-plane capacity here is the coefficient of
  $1/z$ in the hydrodynamically normalized forward map, hence $2t$.
- [Suggested.lean](Suggested.lean) gives proposed interfaces. The
  specification is this README. BN and RS refer to References.

## Layer 1: the deterministic chordal equation

### 1.1 Survival, dependence and collision

Use `TauCeti.odeMaximalInterval` and `TauCeti.odeMaximalSolution`
with the time-dependent `field` above on the open graph complement
`regular` given by $z\ne W_t$. For any complex starting point take $T_z$
(`life`) to be the supremum of nonnegative times in the maximal
interval through $(0,z)$. It is zero at $z=W_0$. Prove `survives`,
membership of a nonnegative time exactly for $t<T_z$. Use the maximal
solution `g` only there. Define `domain` and `hull` by
$H_t=\{z\in\mathbb H:T_z>t\}$ and $K_t=\mathbb H\setminus H_t$.

Prove existence, uniqueness, dependence only on the driver through the
time considered (including whether a point survives), conjugation symmetry
and preservation of each open half-plane and the real line until collision.
Prove `open_survival` jointly in $(W,t,z)$, joint continuity of $g_t(z)$
there, lower semicontinuity of $T_z$ in $(W,z)$ and Borel measurability
of the solution extended by zero off survival. On a compact surviving
interval take a tube with positive distance from the pole. Bound the
field difference by $2(|\Delta z|+|\Delta W|)/\delta^2$ when both
denominators have modulus at least $\delta$. Grönwall up to first exit,
with continuation in the tube, gives stability. Enlarge the time interval
slightly to obtain openness.

Prove `collision`, that $g_s(z)\to W_{T_z}$ as $s\uparrow T_z$ if
$0<T_z<\infty$. On a bounded time interval a trajectory is bounded,
since outside a disk containing the driver with margin one its speed is at
most two. The maximal-solution escape lemma excludes every other cluster
point. Establish order preservation and monotonicity of the lifetime
outwards on each real ray from $W_0$ by uniqueness and collision.
For $Y=\Im g_s(z)>0$, $(Y^2)'=-4Y^2/|g_s(z)-W_s|^2$. The real part
moves outwards whenever it is outside the driver range. Deduce
$$
 K_t\subseteq\{z:\min_{[0,t]}W\le\Re z\le\max_{[0,t]}W,\
                      0<\Im z\le2\sqrt t\}.
$$
Prove that the hulls increase, are relatively closed, have compact
closures in the plane and start empty. Compare BN Proposition 8.1.

*Needs:* Tau Ceti maximal ODE and continuation, Mathlib Grönwall and compact-open topology.

### 1.2 Conformal maps and capacity

For $z\in\mathbb H$ solve backwards from $(t,z)$ to time zero to
define `invMap`, extended by zero outside $\mathbb H$. The height
increases backwards, giving existence to time zero. Prove `conformal`,
that $g_t:H_t\to\mathbb H$ and $f_t:\mathbb H\to H_t$ are mutually
inverse conformal bijections. Deduce simple connectivity of $H_t$.
For holomorphy subtract the equations at two initial points. The
difference divided by the initial difference is the exponential of
the integral of $-2/((g_s(z)-W_s)(g_s(w)-W_s))$. Pass to $w=z$
uniformly on compact surviving intervals. Obtain nonvanishing spatial
derivatives, joint continuity of those derivatives, and the corresponding
inverse formulas. Write `centered` for $F_t$. For any continuous
complex path $\gamma$, define `IsTip` to mean $F_t(iy)\to\gamma(t)$
as $y\downarrow0$ uniformly on each bounded time interval. Prove
uniqueness and $\gamma(0)=W_0$ when this limit exists.

Prove both expansions (`at_infinity`),
$g_t(z)=z+2t/z+O(|z|^{-2})$ uniformly in $\mathbb H$ at infinity
on bounded time intervals, and the inverse expansion with $-2t/z$.
Bootstrap $|g_s(z)-z|\le 4t/|z|$ as long as
$|g_s(z)-W_s|\ge |z|/2$, then integrate the difference from $2/z$.
Use the backwards equation for the inverse. Prove uniqueness of the
normalization among conformal bijections with $g(z)=z+O(1/|z|)$.
Compose both maps on $H_t$ with the Cayley map to the unit disk.
The disk automorphism formula gives a fractional linear change
between the original maps. The expansion at infinity forces this
change to fix infinity, have slope one and intercept zero. Thus the
hull determines the map and its capacity. In particular $K_t$ is
nonempty for $t>0$.

*Needs:* §1.1; Tau Ceti uniqueness up to disk automorphisms; Mathlib complex inverse function theorem.

### 1.3 Removing the past

Prove the composition laws for $W^s$ (`restart`), including
$$
 (g_s-W_s)(K_{s+t}\setminus K_s)=K^s_t,\qquad
 F_{s+t}=F_s\circ F^s_t
$$
(`increment`, `compose_centered`). For $z$ surviving $s$ prove
$T_z=s+T^s_{g_s(z)-W_s}$ and the corresponding forward identity until
death. Deduce strict hull growth on every interval. Prove the translation,
reflection $z\mapsto-\bar z$ and dilation rules for maps, lifetimes and
hulls by substitution. In particular $W_{a^2t}/a$ (`rescale`, $a>0$)
drives $a^{-1}K_{a^2t}$ (`dilate`). Show that an increment mapped to
the new coordinates lies in the rectangle of §1.1 for the restarted
driver, which shrinks uniformly on compact time intervals as its
duration decreases. See BN Proposition 8.2 and RS Proposition 2.1.

*Needs:* §§1.1–1.2.

**Check.** At $W\equiv0$, $g_t(z)^2=z^2+4t$ and
$K_t=(0,2i\sqrt t]$ along the imaginary axis (`vertical_slit`).
Here $F_t(iy)=i\sqrt{y^2+4t}$ for $y>0$. At $t=1$ the tip has height
two.

### 1.4 Real boundary of the hull

For $t>0$ and real $x$ prove $x\in\overline K_t$ exactly when
$T_x\le t$ (`real_closure`, BN Propositions 8.3–8.4). Survival gives
a whole neighborhood by §1.1. For the converse take a half-disk about
$x$ disjoint from $K_t$.

1. Extend $g_s$ for $0\le s\le t$ across a smaller diameter by reflection,
   jointly continuously in $s$ and space. Indeed $0<\Im g_s(z)\le\Im z$.
   At height $y$ near that diameter, Schwarz's lemma on the disk of radius
   $y/2$, sending $g_s(z)$ to the disk center by a Cayley map, bounds
   $|g_s'(z)|$ by $4\Im g_s(z)/y\le4$. This gives continuous real
   boundary values uniformly in $s$. After reflection the derivative on
   the diameter is positive by the first nonconstant Taylor term and the
   upper half-plane image.
2. For $s<t$ the extended image of the diameter misses $W_s$. Otherwise
   local inversion there would pull sufficiently small nonempty restarted
   hulls back into the original empty half-disk. The inverse branch above
   the real axis agrees with $f_s$ by injectivity. If the image of $x$ at
   time $t$ were $W_t$, the images of two neighboring real points would
   straddle $W_s$ for $s<t$ sufficiently close to $t$, also impossible.
3. The extended path at $x$ is thus uniformly separated from the pole
   on $[0,t]$. Pass to the limit from above in the integral equation
   and continue past $t$.

*Needs:* §§1.1–1.3; Tau Ceti Schwarz reflection, Mathlib Schwarz lemma.

**Check.** At $t=0$ the hull closure is empty but $T_{W_0}=0$.

## Layer 2: laws of growing domains

### 2.1 Causality and recovery

Record $f_t(z)$ at all times and points (`Observations`). Prove
`joint_inverse`, joint continuity in $(W,t,z)$ for $z\in\mathbb H$
and measurability of the array. Compare backwards ODEs on a common
interval, using the lower height bound and uniform continuity of the
driver to handle moving terminal times. Include joint continuity
of all spatial derivatives there by the Cauchy formula. The array
through $s$, frozen afterwards, is `history`. Prove it factors
measurably through $W_{\cdot\wedge s}$ by using that stopped path as
the driver up to $s$.

Prove the inverse equation (`inverse_time`) for $t>0$,
$$
 \partial_t f_t(z)=-\frac{2f_t'(z)}{z-W_t}.
$$
Use $f_{t+h}(g_{t+h}(f_t(z)))=f_t(z)$ for small signed $h$ and the
jointly continuous spatial derivative to take the difference quotient.
Recover $W_t=z+2f_t'(z)/\partial_t f_t(z)$ at $z=i$. Prove `recover`,
existence of a Borel map of the array recovering the entire driver,
and for each $s$ one recovering the stopped based driver from its history.
Use left differences at positive times, including $s$, and horizontal
differences in space. Time zero follows by continuity for full paths
and by the base point for stopped paths. On a countable dense time set
retrieve the stopped values (use time $s$ for larger times). Extend
these coordinates to a continuous path using the Borel inverse of the
injective restriction from the Polish path space. Assign zero on failed
limits or invalid sequences. Conclude equality of the past σ-algebras
on the based path space.

*Needs:* §§1.1–1.3; Mathlib Cauchy formula and standard Borel embeddings.

**Check.** Uniform convergence on interior compact sets alone does
not control uniform distance between drivers. For $n\ge1$ put
$W^n_t=(1-n|t-1|)_+$. Above height $\eta>0$ the two backwards solutions
for $W^n$ and zero differ at time zero by at most
$2\eta^{-2}\exp(2T/\eta^2)/n$ for $t\le T$, by Grönwall and
$\int_0^T W^n_u\,du\le1/n$. At time one the driver difference is one.

### 2.2 Brownian growth and stopping times

For each $\kappa\ge0$ use `sle`, the pushforward of
`TauCeti.wienerMeasure` under $B\mapsto\sqrt\kappa B$. Prove it
is a probability supported on based paths. Define the chain law by
pushing it forward under `invMap`. Prove reflection and scaling in
law for the driver (`symmetries`). For $a>0$ and $Rz=-\bar z$, show
that $a^{-1}f_{a^2t}(az)$ and $Rf_t(Rz)$ both have the law of the
whole inverse chain. Deduce the corresponding identities for
$a^{-1}K_{a^2t}$ and $R K_t$ (`chain_symmetries`). Use the normalized
maps to describe the hull law. The additional set-valued identities
in Lean only record tests of membership at fixed points and times.
Also prove joint measurability of
membership in the surviving domain and hull in driver, time and space.

Let $\tau$ be an almost surely finite stopping time for the natural
filtration of the underlying Brownian coordinates (`brownianFiltration`).
Prove `strong_restart`, that the whole chain of inverse maps for
$W^\tau$ has the original chain law independently of the stopped
σ-algebra. Apply the Brownian strong Markov property to the increment
path, transfer from evaluations to continuous paths and compose with
`invMap`. Use the stopping-time value only on the finite event.
Prove the stopped observation history is measurable in the stopped
σ-algebra there, using the stopped path and the stopping time. Identify
the new hulls by §1.3. Stopping times of the observed chain pull back to
Brownian stopping times by §2.1. Include $\kappa=0$, when even the
restarted chain is deterministic.

*Needs:* §§1.1, 1.3, 2.1; Tau Ceti Wiener measure and Brownian strong Markov property; Mathlib stopping times.

### 2.3 Schramm's characterization

For a probability $P$ on continuous drivers from zero, impose these
conditions on its chain (`HasRestartScaling`).

- For every $a>0$ the chain driven by $W_{a^2\cdot}/a$ has the original law.
- For every deterministic $s\ge0$ the chain for $W^s$ has the original
  law and is independent of the history through $s$.

Prove `schramm`, equivalence to $P$ being `sle` for a unique nonnegative
$\kappa$. This is BN Theorem 9.1 on the image of the continuous-driver
construction. Recover the driver and its past by §2.1. Restart gives
stationary increments, independent of all preceding observations,
hence independent increments by induction on finite grids. Continuity
implies stochastic continuity. Apply the continuous Lévy classification
with the triplet of the law at one, infinitely divisible by splitting
time one into equal increments. The jump measure vanishes, and
$W_t$ has mean $bt$ and variance $\kappa t$. Scaling removes $b$.
For positive variance standardize and use uniqueness of Wiener measure.
At variance zero compare the time-one law with the zero process
and use determination of the path law by that marginal. The variance
at one proves uniqueness. Use §2.2 for the converse.

*Needs:* §§2.1–2.2; LevyProcesses §§1.1–1.3, 2.2; InfinitelyDivisibleLawsAndTriangularArrays §§3.1–3.2; Tau Ceti Wiener law characterization.

**Check.** A constant random choice between two distinct diffusivities
preserves scaling and the unconditional restarted law. The squared
increments on $[0,1]$ and $[1,2]$ have covariance equal to the variance
of that diffusivity, strictly positive for a nondegenerate mixture.
Recovery detects the failure of independence.

## Layer 3: which boundary point is swallowed first?

### 3.1 Stopped gaps and the threshold at four

Work on Wiener space with its usual augmentation for stochastic
calculus. For $x>0$ write $X=g_t(x)-W_t$ up to $T_x$. For $y>0$ let
$Y=W_t-g_t(-y)$ up to $T_{-y}$. Prove that before the respective
lifetimes the gaps are positive and
$$
 dX=2\,dt/X-\sqrt\kappa\,dB,\qquad
 dY=2\,dt/Y+\sqrt\kappa\,dB.
$$
Build continuous adapted stopped versions, for one gap or both, by
stopping at time $n$ and on exit of any active gap from $(1/n,n)$.
Use causality and continuous extension by zero at collision for hitting
times. Prove consistency and increase of the stops to the first relevant
lifetime using compactness on surviving intervals. Establish the Itô
identities for smooth functions of the gaps on each such interval,
including $d[X,Y]=-\kappa\,dt$ there. A finite lifetime is allowed
as the limit of these stops.

Use `gap`, `exitTime` and `scaleFn` for the right mark, its exit and its
scale function. For every fixed $x\ne0$ prove `mark_lifetime`. Almost surely
$T_x=\infty$ iff $\kappa\le4$. Treat the slit directly at zero.
By reflection take $x>0$ and $\kappa>0$. On $0<a<x<b$, prove the
first exit time $\sigma$ (`gap_exit`) of $X$ from $(a,b)$ satisfies
$$
 \mathbb E\sigma\le b^2/(4+\kappa),\qquad
 \Pr(X_\sigma=b)=\frac{S(x)-S(a)}{S(b)-S(a)},\qquad
 S(u)=\begin{cases}\log u&\kappa=4,\\
 u^{1-4/\kappa}&\kappa\ne4.\end{cases}
$$
Stop $X^2-(4+\kappa)t$ and $S(X)$ also at deterministic times.
Bounded integrands on each finite stopped interval give mean zero
stochastic integrals. Pass first to the exit and then let $a\downarrow0$.
The time bound makes the limiting exit finite for fixed $b$, and
continuity identifies it with collision or hitting $b$. For $\kappa\le4$
the upper-exit probability tends to one. Any finite collision would
have a bounded preceding trajectory. For $\kappa>4$ the upper-exit
probability tends to $(x/b)^{1-4/\kappa}$, which tends to zero as
$b\to\infty$. For $\kappa\le4$ deduce simultaneous survival of all
nonzero real marks by order and a countable dense set. Compare BN §10.

*Needs:* §§1.1, 1.3, 2.2; StochasticCalculus §§0.2–0.4, 1.3, 3.3–3.4, 4.1, 4.3, 5.1; Mathlib monotone and dominated convergence.

### 3.2 Two marks on opposite rays

Suppose $\kappa>4$ and $x,y>0$. Prove the two lifetimes are almost
surely distinct and prove `which_side`,
$$
 \Pr(T_x<T_{-y})=I_{y/(x+y)}(1-4/\kappa,1-4/\kappa),
$$
where $I$ is the regularized incomplete beta function (BN Proposition
10.2, equation (28)). Up to first collision $L=X+Y$ increases from
$x+y$, excluding simultaneous collision. The fraction $U=Y/L$ has
noise coefficient $\sqrt\kappa/L$ and drift
$2(1-2U)/(L^2U(1-U))$. For $a=1-4/\kappa$ the derivative of
$u\mapsto I_u(a,a)$ is proportional to $[u(1-u)]^{-4/\kappa}$.
Check the drift vanishes on $(0,1)$, then use §3.1 on compact stops
and bounded convergence. At first collision $U$ tends to one exactly
when the right mark dies first. Identify the cdf with the mass of
the corresponding closed lower half-line under `betaMeasure`.

*Needs:* §3.1; Tau Ceti incomplete beta derivative and beta cdf, Mathlib beta distribution.

**Checks.** At $x=y$ the probability is $1/2$. For $x<y$ it is
strictly greater than $1/2$. At $\kappa=6$ both shape parameters are
$1/3$.

## Layer 4: a continuous tip from derivative estimates

### 4.1 The reverse-flow moment

For $z=x+iy\in\mathbb H$ run the inverse equation backwards over
$[0,t]$ starting at $W_t+z$. Subtract $W_{t-s}$ at reverse time $s$.
Prove that the resulting `reverseFlow` satisfies (`reverse_equation`,
`reverse_end`)
$$
 Z_s=z+W_t-W_{t-s}-\int_0^s 2/Z_v\,dv,\qquad Z_t=F_t(z)-W_0.
$$
For example, when $W\equiv c$ and $t=0$, $F_0(z)=z+c$ and $Z_0=z$.
The spatial derivatives at the endpoint agree for every driver.
Under `sle` the subtracted constant is almost surely zero. At each
**fixed** $t$ identify the joint law of this path and its derivative with the
solution and derivative driven by ordinary forward Brownian increments,
$dZ=-2\,ds/Z+\sqrt\kappa\,dB$. Use fixed-time reversal on continuous
based paths, restricting to $[0,t]$. Use the forward Brownian filtration
for the latter equation. The reversed path frozen at $t$ has no further
Brownian increments. See RS Lemma 3.1 and §3 for the reverse-flow method.

For $\kappa>0$ put
$$
 b=4/\kappa+1/2,\quad r=b/2,\quad
 \lambda=b(1+\kappa/4)-\kappa b^2/8,\quad
 \zeta=b-\kappa b^2/8,\quad p=\lambda+\max(\zeta,0),\quad m=\min(\zeta,0).
$$
Here `b`, `zeta` and `power` give $b,\zeta,p$. Prove $p>1$ and
`derivative_moment`. For every $T,A\ge0$ some finite $C>0$ works
for all $0\le t\le T$, $0<y\le1$, $|x|\le Ay$, giving integrability and
$$
 \mathbb E |F'_t(x+iy)|^p\le C y^m .
$$

Write $Y=\Im Z$, $R=\Re Z/Y$ and $J=|\partial_z Z|$. Prove
$y\le Y\le\sqrt{y^2+4s}$ and $0<J\le Y/y$. With $du=ds/|Z|^2$
as shorthand for a density, establish
$$
 dR=-4R\,du+\sqrt\kappa\,dB/Y,\quad d[R]=\kappa(1+R^2)\,du,\quad
 d\log Y=2\,du,\quad d\log J=2(R^2-1)\,du/(1+R^2).
$$
Show that $M=(Y/y)^\zeta J^\lambda(1+R^2)^r$ has zero drift. The
coefficients of $1,R^2$ in its drift relative to $M\,du/(1+R^2)$
are respectively $2\zeta-2\lambda+\kappa r$ and
$2\zeta+2\lambda-8r+\kappa r(2r-1)$. Stop on compact ranges of the
state and logarithmic derivative, using adaptedness from the continuous
causal ODE solution. Height is bounded away from zero and all these
coordinates are finite on compact time intervals, so the stops exhaust
the process. Take expectations and apply Fatou to get
$\mathbb E M_t\le(1+x^2/y^2)^r$. For $\zeta\ge0$ use $Y/y\ge J$.
For $\zeta<0$ use $Y\le\sqrt{1+4T}$. This proves the claimed bound
without a uniform integrability assumption.

*Needs:* §§1.1–1.2, 2.1–2.2; StableSupremumLadder §1.1; StochasticCalculus §§0.2–0.4, 1.3, 3.3–3.4, 4.1, 5.1; Mathlib Fatou.

**Check.** The identity `margin` gives
$p+m-2=(\kappa-8)^2/(16\kappa)$. At eight the moment still holds,
but this argument gives no positive power to sum over scales.

### 4.2 Uniform control between grid times

For each $\kappa>0$ with $\kappa\ne8$ find a deterministic
$0<\alpha<1$ such that almost surely for every $T$ some finite $C_T$
satisfies
$$
 |F'_t(iy)|\le C_T y^{-\alpha}\qquad(0\le t\le T,\ 0<y\le1)
$$
(`derivative_bound`). The following argument replaces the interpolation
in RS §3 by a finer mesh and a disk integral.

1. Choose $\alpha$ and $\epsilon>0$ so $\alpha p+m>2+\epsilon$.
   For an integer horizon $T\ge1$ and dyadic $h=2^{-n}\le1/4$ use
   mesh $h^{2+\epsilon}$ starting at zero. At each mesh point $s$
   put $c=3ih/2$. For $|w-c|\le3h/4$, apply the holomorphic mean
   estimate on $B(w,h/4)$ and Jensen to bound $|F'_s(w)|^p$ by
   $[\pi(h/4)^2]^{-1}\int_{B(c,h)} |F'_s(z)|^p\,d^2z$.
   All closed disks used for the mean estimate lie in $\mathbb H$.
   Establish measurability and expectation $O(h^m)$ of the bound by
   §4.1 with $A=2$ and Tonelli.
2. Bound the probability that any such integral average with the
   displayed normalization exceeds $h^{-\alpha p}$ by
   $O_T(h^{\alpha p+m-2-\epsilon})$. Sum over dyadic levels and use
   Borel–Cantelli. Intersect over integer horizons.
3. For $h\le y\le2h$ and the preceding mesh point $s\le t$, prove
   $|F^s_{t-s}(iy)-iy|\le |W_t-W_s|+2(t-s)/y=o(h)$ uniformly, using
   Brownian Hölder regularity with exponent in $(1/(2+\epsilon),1/2)$.
   Thus the argument lies within $3h/4$ of $c$ at all sufficiently
   fine levels. The short map has derivative modulus at most
   $\sqrt{1+4(t-s)/y^2}$. Compose by §1.3. On the remaining compact
   height range away from zero use joint continuity.

*Needs:* §§1.3, 2.1, 4.1; Tau Ceti ball mean estimate and Brownian Hölder regularity; Mathlib Jensen, Tonelli and Borel–Cantelli.

### 4.3 The radial limit

For every fixed $\kappa\ge0$, $\kappa\ne8$, construct a measurable
function of the driver with values in continuous complex paths such
that almost surely $\gamma(0)=0$ and $F_t(iy)\to\gamma(t)$ as
$y\downarrow0$, locally uniformly in $t$ (`IsTip`, `measurable_tip`).
For positive $\kappa$ integrate §4.2 vertically. The uniform error is
at most $C_T y^{1-\alpha}/(1-\alpha)$. For zero use the slit.
Take the limit of dyadic approximants in continuous path space on
their Borel Cauchy event, using zero elsewhere. Prove uniqueness on
the event of convergence and adaptedness of each fixed-time limit
in the completed natural filtration by comparison with the pointwise
limit. Compare RS Theorem 3.6.

*Needs:* §§1.3, 2.1–2.2, 4.2; Mathlib fundamental theorem of calculus and measurable limits.

## Layer 5: from the tip to the hull

### 5.1 Generation for a deterministic driver

Suppose a continuous driver admits a continuous tip with the locally
uniform limit in `IsTip`. For each $t$, prove that $H_t$ is the unique
unbounded component of $\mathbb H\setminus\gamma[0,t]$
(`Generates`, `generation`). The prototype identifies the component
at a surviving point. Boundedness of $K_t$ implies uniqueness of the
unbounded component. Compare RS Theorem 4.1 and Bonanno's `gen_no_path`.

- $H_t$ misses the trace up to $t$. If $\gamma(s)$ survived for
  $s\le t$, continuity would give $g_s(\gamma(s))=W_s$ in $\mathbb H$.
- For $s\le t$ the images under $F_s$ of the upper unit half-disk
  lie in a fixed bounded rectangle. In reverse time the real coordinate
  moves towards the driver and the squared height increases at rate
  at most four. If the rectangle has area $M$, prove that for $d>0$
  and $0<\epsilon<1$ such that
  $2\pi M<(d/2)^2\log(1/\epsilon)$, each $s$ admits a radius
  $\rho\in(\epsilon^2,\epsilon)$ with image diameter of the open upper
  semicircle less than $d/2$. In particular the smallness threshold
  for $\epsilon$ is uniform in $s$, while the radius may depend on $s$
  (`short_semicircles`). Apply the length-area estimate on that
  half-disk, then the chord bound between arguments in $(0,\pi)$.
- Suppose a path in the open complement above joins a hull point to
  $q\in H_t$. Take its last hull point $p$ and $d>0$ below the distance
  of the path from the trace. Take $\epsilon$ as above, also below
  $\Im g_t(q)$ and small enough for uniform radial error below $d/2$.
  By collision choose $s<T_p\le t$ with $|g_s(p)-W_s|<\epsilon^2$.
  The final subpath from $p$ lies in $H_s$. Its image by $g_s-W_s$
  crosses the chosen semicircle since $\Im g_s(q)\ge\Im g_t(q)$.
  Pulling back, the crossing is within $d/2$ of $F_s(i\rho)$, hence
  within $d$ of $\gamma(s)$, a contradiction. Use path connectivity
  of components of open planar sets.

*Needs:* §§1.1–1.2; Tau Ceti length-area and chord estimates; Mathlib planar connected components.

### 5.2 The trace law and simplicity

For each fixed $\kappa\ge0$ other than $8$, conclude that the measurable
continuous trace generates the hulls at every time almost surely
(`continuous_trace`). Prove the induced path law is independent of the
version. For any $\kappa\ge0$ and any measurable realization of the
tip almost surely, prove invariance of the path law under reflection
$\gamma\mapsto-\bar\gamma$ and $\gamma\mapsto\gamma(a^2\cdot)/a$
for $a>0$ (`reflectPath`, `pathScale`, `trace_symmetries`). Take
radial limits in the map identities.

For $0\le\kappa\le4$ prove `simple`. Almost surely the tip is injective,
$\gamma((0,\infty))\subseteq\mathbb H$ and $K_t=\gamma((0,t])$ for
every $t$. Use RS Lemma 6.2 and Theorem 6.1 as follows.

1. Intersect the events of tip existence, generation, start at zero and
   survival of all nonzero real marks for the original driver and all
   rational restarts. A nonzero real mark cannot be a trace value,
   since the forward map at that time is continuous there with nonzero
   gap. The radial limit thus belongs to $\mathbb H\cup\{0\}$.
2. At rational $s>0$ and $u>0$ use §1.3. If the restarted tip at $u$
   is interior then $\gamma(s+u)\in H_s$. If it is zero, the continuous
   approach $a(y)=F^s_u(iy)$ tends to zero and
   $F_s(a(y))\to\gamma(s+u)$. Intersect this approach with shrinking
   semicircles of §5.1 whose image diameters tend to zero. The crossing
   parameters in $(0,1]$ tend to zero since $|a|$ has positive minimum
   on each $[\eta,1]$, $0<\eta<1$. Compare with the vertical radii to
   get $\gamma(s+u)=\gamma(s)$.
3. No time interval of positive length has constant trace by generation
   and strict growth. Given $v<t$ choose rational $s\in(v,t)$ with
   $\gamma(s)\ne\gamma(v)$. The dichotomy above excludes
   $\gamma(t)=\gamma(v)$ since $H_s$ misses the earlier trace. This
   also prevents a return to zero.
4. For $t>0$ concatenate the reflected reversed initial arc and the
   original arc. The complement of this simple planar arc is path
   connected. Join two upper points outside the trace by a path
   off the arc. Fold the joining path by $(x,y)\mapsto(x,|y|)$, raise it by less than its
   positive distance from the arc and reconnect both ends vertically.
   Hence the upper complement is connected. Apply §5.1 and treat time
   zero directly.

*Needs:* §§1.1, 1.3, 2.2, 3.1, 4.3, 5.1; Tau Ceti planar arc separation; Mathlib path concatenation and compact separation.

## Scope and ownership

This is ordinary chordal SLE in $\mathbb H$ from zero towards infinity.
The deterministic input is a continuous driver. Reconstruction from
intrinsically specified families of hulls, arbitrary marked domains,
force points, trace existence at eight, phase classification above four,
fractal dimensions, lattice limits and couplings with other random
objects lie outside the scope. The chain and boundary statements include
eight. The trace proof uses exactly the positive margin of §4.1 along
with the explicit zero-driver solution.

The one-gap equation after division by $\sqrt\kappa$ for $\kappa>0$
has Bessel drift of dimension $1+4/\kappa$ up to its first zero.
[BrownianRayKnightTheorems](../BrownianRayKnightTheorems/README.md)
§§1.1–1.3 concern global squared Bessel laws. Here the stopped
identities come directly from the pathwise Loewner equation. Two
marks see the same Brownian noise. The conformal estimates needed
here are the elementary inverse and disk estimates and the short
semicircle bound. Section 4.2 uses a disk integral to avoid a dependence on
general distortion estimates for univalent maps.

## Exact supplier contracts

### From Tau Ceti

- Use `TauCeti.odeMaximalInterval`, `TauCeti.odeMaximalSolution` and
  `TauCeti.not_mapClusterPt_nhdsLT_odeMaximalSolution` on the open
  regular set, with the local spatial Lipschitz bound in §1.1.
  Apply `TauCeti.exists_eqOn_unitDiscStandardAutomorphismFormula_comp`
  to the two holomorphic injections onto the unit disk in §1.2.
  Use `TauCeti.differentiableOn_schwarzReflection_of_symmetric` on
  a disk after establishing continuous real boundary values.
- Use `TauCeti.isBrownianReal_eval_wienerMeasure`,
  `TauCeti.eq_wienerMeasure_of_isPreBrownianReal` and the laws
  `TauCeti.map_scale_wienerMeasure` (time multiplier $a^2$),
  `TauCeti.map_neg_wienerMeasure` and `TauCeti.map_shift_wienerMeasure`.
  Use `IsBrownianReal.stoppedValue_shift_natural` and
  `IsBrownianReal.indep_stoppedValue_shift_natural` with strongly
  measurable evaluations and almost surely finite stopping times.
  Use `TauCeti.ae_exists_holderOnWith_wienerMeasure` below exponent
  $1/2$.
- Use `TauCeti.hasDerivAt_regularizedIncompleteBeta` for positive
  shapes on the open unit interval and
  `TauCeti.Probability.measureReal_Iic_betaMeasure` for the normalization.
- Apply `TauCeti.HolomorphicFunctions.norm_le_ball_integral` to the
  holomorphic derivative on the half-plane. Use
  `TauCeti.exists_circleImageLength_sq_lt_of_volume_image` on the
  upper unit half-disk and `TauCeti.ofReal_dist_le_circleImageLength`
  on closed subarcs. Use `Path.isConnected_compl_range_of_injective`
  for the reflected simple arc.

### From Mathlib

Use `ContinuousMap.measurable_iff_eval` on locally compact second
countable time spaces and the Borel embedding theorem for standard
Borel spaces. Use the natural filtration, stopped σ-algebras,
`IndepFun`, `HasLaw` and `betaMeasure`. Use complex differentiability
on open sets, `Complex.norm_deriv_le_div_of_mapsTo_ball` after the
Cayley map in §1.4, the Cauchy formula, `ConvexOn.map_average_le` on disks
of finite positive area and `connectedComponentIn` in the plane.

### From LevyProcesses

[LevyProcesses](../LevyProcesses/README.md) §§1.1–1.3, 2.2 give
`TauCeti.IsLevyProcess`, the characteristic function
`TauCeti.IsLevyProcessInLaw.charFun_map`, determination of path
laws by the time-one law (`TauCeti.IsLevyProcessInLaw.map_path_eq`)
and the continuous-path criterion. Apply
these to the coordinate process. Use the Brownian identification
only for strictly positive variance. Transfer equality on product
coordinates to continuous paths by the evaluation σ-algebra.

### From InfinitelyDivisibleLawsAndTriangularArrays

[InfinitelyDivisibleLawsAndTriangularArrays](../InfinitelyDivisibleLawsAndTriangularArrays/README.md)
§§3.1–3.2 give the exponent with small-jump cutoff at one and
representation of an infinitely divisible law by a Lévy triplet.
Use the Gaussian variance as $\kappa$.

### From StableSupremumLadder

[StableSupremumLadder](../StableSupremumLadder/README.md) §1.1
reverses a càdlàg Lévy path at a fixed time $t$ in law. Map the
continuous Wiener path to the càdlàg space by its evaluations.
Left limits at positive times equal values and the start is zero
almost surely. Retrieve the continuous segment by restriction to
dense evaluations. This supplies the reversed increment law for §4.1.

### From StochasticCalculus

[StochasticCalculus](../StochasticCalculus/README.md) §§0.2–0.4,
1.3 give adapted versions, usual augmentation, hitting times and
filtered Brownian motion. Sections 3.3–3.4, 4.1, 4.3 and 5.1 give
square-integrable and stopped integrals, Brownian and mutual brackets
and the open-domain Itô formula with twice differentiable noise
variables and continuously differentiable finite-variation variables.
Apply on bounded stops inside the domain, taking limits separately
in §§3.1, 3.2 and 4.1. In §3.1 the finite-variation parts of the
two gaps can be kept as separate variables with a single noise
coordinate.

## References

- **BN.** Nathanaël Berestycki and James Norris,
  [Lectures on Schramm–Loewner Evolution, 25 August 2014](https://homepage.univie.ac.at/nathanael.berestycki/wp-content/uploads/2022/05/sle.pdf).
  Sections 7–8 for capacity and lifetimes, Theorem 9.1 for the
  characterization, §10 and Proposition 11.3 for real marks and
  simplicity. Section 2.1 here proves measurable recovery directly.
- **RS.** Steffen Rohde and Oded Schramm,
  [Basic properties of SLE, arXiv v4](https://arxiv.org/pdf/math/0106036v4).
  Proposition 2.1, Lemma 3.1, Theorems 3.2, 3.6, 4.1, 5.1 and 6.1.
  Sections 4.1–4.2 here give a fixed-time moment and interpolation
  route to the radial limit.
- **Lean comparisons.** Leonardo Bonanno,
  [lean-formalizations, revision bd7b80b](https://github.com/leobon12/lean-formalizations/tree/bd7b80b59a02339db6a885f3b9e4f8a2eed80922).
  Compare [`QuantumZipper.RS.gen_no_path`](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/QuantumZipper/Proofs/RS/Generation.lean#L112),
  [`QuantumZipper.RS.rohdeSchrammTraceGen_of_lt_eight`](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/QuantumZipper/Proofs/RS/TraceGen.lean#L65)
  and [`InteractingSLE.rohdeSchrammTraceGen_of_eight_lt`](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/InteractingSLE/Foundations/SLE/TraceGtEight.lean#L415).
  The critical case has a separate argument in
  [`InteractingSLE.SLE8.ae_exists_continuous_trace`](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/InteractingSLE/Frozen/SLE8/ContinuousTrace.lean#L22).
