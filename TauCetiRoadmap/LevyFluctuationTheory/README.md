# Roadmap: Fluctuations of real Lévy processes

**Summary.** Observe a real càdlàg Lévy process at an independent exponential
time. Split both the elapsed time and the displacement at the supremum.
The two pairs are independent, and the second, with displacement negated,
has the first pair's law for the dual process. We prove this space-time
Wiener–Hopf theorem when the process spends zero Lebesgue time at zero, a
condition allowing drift and jumps of either sign. We construct both local
times, including the exponential marks at isolated records. The inverse local
time and the corresponding record height form a possibly killed bivariate
subordinator. Fristedt's formula determines its exponent, including the
normalization. A renewal theorem recovers the potential of the heights from
the small-rate limit of the observed maximum, even at the boundary point zero.

LevyProcesses supplies restart and SkorokhodSpace the path operations.
We identify the normalization on StableSupremumLadder's stable processes and on the duals of
SpectrallyPositiveLevyProcesses. Layer 1 splits the process by discretizing
physical time. Layer 2 constructs the ladder pair and identifies its law by
discretizing local time. Layer 3 passes to the height potential.

## Conventions

- Use the law Q of the coordinate X on D, the real càdlàg paths on the
  nonnegative half-line, with the right-continuous canonical filtration.
  X starts at zero. Write $S_t=\sup_{s\le t} X_s$, $Z=\{t:X_t=S_t\}$,
  and $G_t=\inf\{s\le t:S_s=S_t\}$. A left limit may give the maximum.
  The dual is $-X$. A hat applies the same construction to its law.
- For splitting, clocks, ladder processes and renewal, assume
  `DiffuseTime`, meaning $Q(X_t=0)=0$ for Lebesgue almost
  every $t>0$. Thus the excluded case is a compound Poisson process with
  zero linear drift, including the constant zero process. Indeed, by
  Doeblin's criterion a Gaussian part or infinite jump measure gives
  diffuse positive-time marginals. With finite jump measure and no Gaussian
  part the marginal is the law of drift times $t$ plus a Poisson mixture
  of a fixed sequence of convolution powers. Their combined atom set is
  countable. A nonzero drift meets those atoms only at countably many
  times, whereas zero drift leaves positive no-jump mass at zero.
  With triplet $(b,\sigma^2,\nu)$ and $\nu$ finite, linear drift here
  means $b-\int_{|y|\le1}y\,\nu(dy)$.
- Write $e_q$ for an independent exponential of **rate** $q>0$.
  $\kappa(1,0)=\widehat\kappa(1,0)=1$. Time and height are both set
  to infinity on killing. A killed Laplace character has value zero even
  at zero arguments. All ordinary integrals used as expectations have
  integrability obligations. Time integrals use half-line Lebesgue measure.
  The references B and K below give the classical results. Details of the
  discretizations specify proof routes here.

## Layer 1: Splitting at the maximum

### 1.1 Record times and ties

Prove `measurable_epoch_peak`, joint Borel measurability of $(G_t,S_t)$
in path and time. Prove `dual_properties` for every path, and prove
`dual_law` and `dual_diffuse` separately. Negation preserves each of
the two hypotheses independently. For any Lévy law with a given
triplet prove the marginal criterion in Conventions (`diffuseTime_iff`). Prove `unique_epoch`: for almost every horizon
$t$ and almost surely, $G_t$ is the unique $s\in[0,t]$ with
$X_s=S_t$ or $X_{s-}=S_t$, taking $X_{0-}=X_0$ (compare B VI.4–5).
Prove also that it is the last point of $\overline Z$ up to $t$.

For measurability test the earlier running maxima at rationals and at the
endpoint. For uniqueness, the occupation measure on any bounded interval
has no atoms almost surely. Its product charges the diagonal with expected
mass zero by stationary increments and Fubini applied to pairs of times.
In particular $X_U$ is diffuse for an independent exponentially distributed
$U$. Split a horizon into **three independent exponential lengths**.
The maxima on the first and last closed pieces cannot agree. Relative to the
value at the first cut their difference contains the increment across the
middle piece, diffuse and independent of the two outer increment paths
(condition on the three lengths first). Given the total time the cuts have
positive density throughout the open triangle. Two distinct maximizing
times, including left maxima, would allow a positive area of separating
cuts. A càdlàg function on a compact interval attains its supremum in
the completed graph. In case of a left maximum, record times approach
it from below: first crossings of levels increasing to the maximum
are records and uniqueness forces their times to converge to it.
Afterwards there are no records up to the horizon.

*Needs:* SkorokhodSpace §§1.4, 3.1; LevyProcesses §1.2;
InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.5; LevyItoDecomposition §§5.1, 5.3;
Tau Ceti `IsLevyProcess`, `Cadlag.ofFun`, `nnrealExpMeasure`.

**Check.** The path rising with slope one until time 1 and jumping
there to zero, then staying there, has $G_2=1$ and $X_{G_2}=0<S_2$.

### 1.2 The two pairs

Prove `split`: $(G_{e_q},S_{e_q})$ is independent of
$(e_q-G_{e_q},S_{e_q}-X_{e_q})$. The latter pair has the law of
$(\widehat G_{e_q},\widehat S_{e_q})$ (B VI.5, K Theorem 6.15(i)).
Deduce `fourier_factors`, the characteristic-function factorization for
the observation time and position, taking the second height with a minus sign.

For a grid of mesh $d$, take $N=\lfloor e_q/d\rfloor$. Choose meshes
decreasing to zero on which $Q(X_{nd}=0)=0$ for every positive integer
$n$, possible by §1.1. On $N=j+k$ split the walk after $j$ steps.
The split is at the unique maximum exactly when all nonempty reversed
prefix sums before the split are positive and all forward sums after it
are negative, up to null events. The weight
$(1-r)r^jr^k$, $r=e^{-qd}$, gives a product after normalization.
Conditionally on the number of steps the increment law is a product of
identical factors. Prove invariance under reversal on rectangles. Reversal
and negation then exchange the two factors. At the independent horizon there
is no terminal jump by countability. Grid maxima converge by right
continuity and every limit of maximizing times maximizes in the completed
graph. Use §1.1 and bounded continuous tests.

*Needs:* §1.1; Tau Ceti exponential tails;
Mathlib independence of finite partitions of an independent family.

### 1.3 The analytic factors

For $q>0$ and $b\ge0$ define
$$
 K(q,b)=\exp\int_0^\infty
 \mathbb E[(e^{-t}-e^{-qt-bX_t})1_{X_t>0}]\,\frac{dt}{t}.
$$
Prove absolute integrability, even putting the absolute value inside
the expectation (`integrable_kernel` gives both estimates).
Prove `transform` and `product`, for $a,b\ge0$,
$$
 \mathbb E[e^{-aG_{e_q}-b S_{e_q}}]=K(q,0)/K(q+a,b),
 \qquad K(q,0)\widehat K(q,0)=q.
$$
See K Theorem 6.15(ii)–(iii). Here these statements precede local time.

1. For $0<t\le1$, establish $\mathbb E(1\wedge |X_t|)=O(\sqrt t)$.
   Integrating $1-\cos(ux)$ over $0\le u\le1$ dominates a positive
   multiple of $1\wedge x^2$ by Taylor expansion and compactness away
   from zero. The expected integral is $O(t)$ by the continuous
   characteristic exponent on this compact frequency interval.
   Apply Cauchy–Schwarz. This gives an integrable $O(t^{-1/2})$
   majorant after division by $t$. At infinity use exponential decay.
2. Prove the following discrete identity on the meshes of §1.2.
   Let $P_n$ be the endpoint sublaw of walks with the first $n$
   partial sums strictly positive and $M_n$ its strictly negative
   counterpart. Both start with unit mass at zero. Then
   $nP_n=\sum_{k=1}^n (\mu^{*k}|_{(0,\infty)})*P_{n-k}$
   for step law $\mu$. Indeed, §1.2's deterministic-length split gives
   $P*M=\sum_{n\ge0}z^n\mu^{*n}$ as formal series with convolution
   coefficients. Apply $z\,d/dz$ and divide by the series. In the
   resulting sum of two logarithmic derivatives the positive-degree
   coefficients have disjoint strict signs **of support**. This follows
   inductively for the inverses as well. The right side has coefficients
   $\mu^{*n}$ for $n>0$. This proof needs only finite signed convolutions
   through degree $n$, with all product and inverse rules to be established
   coefficientwise.
3. Integrate the recurrence against $e^{-bx}$ and solve for the generating
   function on $[0,1)$, justifying differentiation by $P_n(\mathbb R)\le1$.
   At $z=e^{-(q+a)d}$ divide by the untilted sum at $r$. The log ratio is
   $\sum_{n\ge1}e^{-qnd}\mathbb E[(e^{-and-bX_{nd}}-1)1_{X_{nd}>0}]/n$.
   Use step functions with right-end sampling. Stochastic continuity and
   the zero-atom exclusion at almost every time give pointwise convergence
   of the expectations. Step 1 controls the two ends uniformly for $d\le1$.
   Finally sum the logs of the two time factors and integrate
   $(e^{-t}-e^{-qt})/t$ by first integrating $e^{-ut}$ between rates 1 and $q$.

*Needs:* §§1.1–1.2; LevyProcesses §1.2; Mathlib finite signed measures,
power series and dominated convergence.

## Layer 2: Local times and the bivariate ladder process

### 2.1 Regularity and returns

For **every** Lévy process prove `regular_iff` (compare B VI.11).
The condition $S_t>0$ for all $t>0$ almost surely is equivalent to
$\int_0^1 Q(X_t>0)\,dt/t=\infty$. If §1.1 excludes the process, it stays
at zero until its first jump and $Q(X_t>0)\le1-e^{-\lambda t}$ for
finite rate $\lambda\ge0$. Both sides are false.

Now assume `DiffuseTime`. The germ event has probability
zero or one: it is independent of increments after every positive time,
hence of all coordinates by right continuity at zero. By §1.1
$G_{e_1}=0$ exactly when $S_{e_1}=0$ almost surely. Send $a$ to infinity
in §1.3 with $b=0$, using monotone convergence in the exponent.
At least one of the two half-lines is regular since the two integrals
sum to infinity (`regular_or`).

For all Lévy processes build return times of $S-X$ to zero from any
stopping time, allowing infinity, and prove that on finite return the
full increment path restarts independently (`return_restart`, B VI.1–2). The filtration is the right-continuous
natural filtration, completed for this law. Pass restart to the completion
by dyadic rounding, replacing each countable partition by raw measurable
versions up to null sets. Localize at deterministic bounds and restrict to
the event of return by the bound. To construct the debut, take increasing
limits of first entries into $[0,1/n)$ after the given time. On strict
announcement the process cannot jump at the limit: restart at the
approximants and bound the variation from the starting value on the
remaining interval by the supremum of absolute fresh increments over
$[0,\delta]$, then send $\delta$ down to zero. This also shows that
on every rational subinterval a zero infimum of drawdown detects an actual
zero almost surely. Thus the closed record set has measurable hitting
tests. The same proof after a delay decreasing to zero gives the strict
return. Under `DiffuseTime`, when upward irregular the first strict return
is strictly positive
almost surely. A return accumulating at zero without positive values would
contradict uniqueness on a sufficiently short generic horizon.

Prove `record_jump` for any upward regular law. Enumerate jumps of
modulus larger than $1/n$ by stopping times. On the event that the
jump lands at a record, restart and use upward regularity to get a
strictly larger running maximum by every later time. Take a countable
union over thresholds and jump indices.

*Needs:* §§1.1, 1.3; LevyProcesses §5.1; SkorokhodSpace §§1.4–1.5, 3.1.

### 2.2 The clocks

On the product with an independent sequence of unit exponentials construct
a jointly Borel nondecreasing càdlàg process L. Prove the following
properties of the construction (`IsClock`, `exists_regular_clock`).
The auxiliary sequence is unused on the regular branch.

- If upward regular, $L_0=0$, L is continuous, positive at every positive
  time, and $L_t>L_s$ iff $(s,t)$ meets $\overline Z$ for $0\le s<t$,
  simultaneously almost surely. At every stopping time in Z on its
  finite event, its future increments are the clock of the restarted
  path, simultaneously for all future durations. Construct adapted
  versions, with the value at every deterministic cut almost surely
  a Borel function of the stopped path (`Regenerates`). Prove uniqueness
  up to a deterministic positive factor among continuous such path
  functionals (`regular_clock_unique`).
- If upward irregular, records starting at zero are locally finite.
  L sums the successive marks **including** records at the observation
  time, multiplied by one positive deterministic constant. Its initial
  value is the first scaled mark. Reveal marks only at their records.

For the regular branch follow B IV.2, Theorem 4, Proposition 5 and IV.5.
The germ event of an initial interval of zero drawdown has probability
zero or one as in §2.1. In the holding case take occupation time.
Successive holding times have the memoryless law by restart (the absorbing
case gives $L_t=t$).
Otherwise count gaps longer than $a$ completed by $t$, and divide by
$1/P(\ell_1(a)>c)$ for $a<c$, where $\ell_1(a)$ is the length of the
first gap longer than $a$ and $c$ is fixed with positive chance of such
a gap of length exceeding $c$. Include infinite gaps when sampling
lengths. Establish the following intermediate results of B IV.1–4.

1. Enumerate gaps using the closed-set tests of §2.1, with stopping right
   ends (test a completed interval of length exceeding $a$ by rational
   interior subintervals followed by a return). Repeated restart gives
   existence of the first long gap, allowing a terminal infinite one.
   Indeed for some finite window the chance of seeing a gap longer than
   $c$ within the window is positive. Repeat the trial at the first return
   after each window. Failure to return produces an infinite gap.
   Prove geometric thinning between cutoffs. The counts at the end of the
   first gap above a fixed larger cutoff include this gap even if infinite.
2. At those ends prove the normalized counts converge to exponentials.
   Conditional on the coarser lengths, the finer blocks have independent
   geometric counts with mean the ratio of the two normalizers, by
   restarting at returns and separating the successful trial from
   earlier failures. Apply martingale convergence along a deterministic
   sequence decreasing to zero (the second moments are bounded).
   The normalizer diverges since a regular instantaneous start has
   arbitrarily small gaps.
3. Transfer to all such ends by regeneration. Before the first gap
   longer than $c$, the largest increment across consecutive blocks
   at cutoff $a$ tends to zero in probability by the union bound of
   B IV.4 (mean number of blocks times an exponential tail).
   Pass to a summable subsequence, repeat at subsequent finite returns
   and squeeze between endpoints. This gives a continuous version
   everywhere in time, constant across gaps, adapted using completed
   counts. Restart gives support and additivity. For uniqueness time
   change a second clock by the inverse of the first. Before killing
   it has stationary independent increments by restart and continuous
   paths by constancy across the same gaps. Conditioning on survival
   to any fixed level gives a continuous nondecreasing process with
   independent stationary increments, hence linear by the Gaussian
   criterion (extend its consistent increment laws to the half-line).
   The same argument applies to the occupation clock.

For isolated records use independent copies of the first strict return
until an infinite wait, so finite accumulation is impossible. In either
branch take raw Borel versions at rational times, extend by right limits
on the Borel set admitting a monotone càdlàg extension, and use zero
elsewhere. The finite sum is required only almost surely, with explicit
local finiteness there. Never infer local finiteness from a numerical
value of `Set.ncard` on exceptional paths.

Keep three histories distinct. Regular clocks use the completed
right-continuous canonical filtration. Irregular clocks use its
extension on the product by marks revealed at the corresponding
records, including the first at time zero. Ladder increments in §2.3
are conditioned solely on the time-height pairs through level $z$.
In particular the marked history at $A_z$ already reveals the current
mark and cannot serve as this conditioning history.

*Needs:* §2.1; LevyProcesses §§2.2, 5.1; SkorokhodSpace §1.5; Mathlib martingale convergence,
countable product measures and exponential distributions.

### 2.3 The normalized ladder law

Put $A_z=\inf\{t:L_t>z\}$ and $H_z=S_{A_z}$ while finite. Prove
`exists_ladder`: choose the scale in §2.2 so the pair starts at zero,
has nondecreasing right-continuous paths with left limits in extended
coordinates, and has the killed increment law `IsLadder`. Explicitly,
on survival to $z$ and conditionally on the entire ladder past there,
$$
 E[e^{-q(A_{z+u}-A_z)-b(H_{z+u}-H_z)}; A_{z+u}<\infty
     \mid\text{past}]=e^{-u\kappa(q,b)},\qquad q,b,u\ge0 .
$$
Here $\kappa$ is continuous on the closed quadrant and
$\kappa(1,0)=1$. In particular survival to $z$ has probability
$e^{-z\kappa(0,0)}$. Establish joint measurability, $X_{A_z}=H_z$
at finite inverse times, and that the closure of the finite inverse
range is $\overline Z$.

Use B VI.2. Test the strict inverse by rational times. Prove
`ladder_paths` and take the regular clock independent of all marks,
as required by the `canonical` field of `IsLadder`. On the regular
branch, right accumulation of records and right continuity give the
record identity at finite inverse times. The restart of §2.2 gives
stationary fresh increments including the cemetery. On the irregular
branch each exponential mark has a fresh residual given the level history
and survival. Thus restart holds in ladder time, without revealing the
entire current mark to this history. Right continuity at zero and the
multiplicative equation give the exponential transform, positive at
each finite level. Take minus its logarithm at level 1 and use dominated
convergence. The unnormalized exponent at $(1,0)$ is strictly positive
since otherwise every integer inverse would vanish, contradicting
finiteness of $L_0$. Multiply the clock by that exponent. The survival
probability is positive at all finite levels, and the finite transition
sublaws divided by it are convolution probabilities. Prove the equivalent
description by independent exponential killing of the corresponding
unkilled pair (no killing at rate zero), using consistency of the laws
conditioned on survival to finite levels.

For `unkilled`, work with the pair of finite càdlàg paths stopped at
level one conditional on survival to one. The coordinates at every
level are Borel there. Assign the zero pair on the exceptional set
and use SkorokhodSpace §1.4. Concatenate a countable independent
sequence of such paths on successive unit intervals, adding the previous
endpoint to each new piece. All pieces start at zero, so the resulting
paths are càdlàg. The killed increment identity gives the joint laws
at finitely many levels within each piece by Laplace uniqueness.
After conditioning on survival, each increment of duration $u$ has
transform $\exp[-u(\kappa(q,b)-\kappa(0,0))]$. Thus the pieces also
give the correct law across integer cuts, by inserting those cuts
and using independence. Coordinate determination gives the required
prefix laws. Killing independently at rate $\kappa(0,0)$ restores the
original laws by considering the successive intervals between test
levels in which killing can occur.

*Needs:* §2.2; LevyProcesses §5.1; SkorokhodSpace §§1.4–1.5;
Tau Ceti exponential memorylessness; Mathlib countable product measures.

### 2.4 Fristedt's formula

For **every** pair satisfying `IsLadder`, prove $\kappa(q,b)=K(q,b)$
for $q>0$, $b\ge0$ and the extension by right limit at $q=0$
(`fristedt`, `boundary`; B VI.10). This determines the normalized law.

Use the last surviving mesh level $nh$ with $A_{nh}\le e_q$. Its time
and height tend to $(G_{e_q},S_{e_q})$: the closure of inverse times
is the record closure, and the independent horizon avoids all gap
endpoints and jumps. A last record approached only from the left can
contribute the maximum as a left limit. If this last time is isolated
on its left and begins a gap on its right it is an isolated actual
record, which the marked clock samples on a whole interval of levels.
For a continuous clock there are no isolated support points. Moreover
the supremum cannot jump at the left endpoint of a gap on this branch.
This follows from `record_jump` of §2.1. Thus approaching the last
record from below also recovers the correct height. Sum the transform
over $n$ by subtracting the event that the next level also
survives to the horizon. The geometric sum is
$$
 (1-e^{-h\kappa(q,0)})/(1-e^{-h\kappa(q+a,b)}).
$$
Sending $h$ to zero and comparing with §1.3 gives the quotient identity.
Taking $b=0$ and comparing each rate with 1 fixes the time factor,
then setting $a=0$ fixes both arguments. No integral at zero discount
is assigned a finite value when it diverges.

*Needs:* §§1.1, 1.3, 2.1, 2.3.

## Layer 3: Renewal at the supremum

### 3.1 The potential of the heights

Define $V(x)=\int_0^\infty P(H_z\le x)\,dz$ for $x\ge0$.
Extend by zero on the negative axis. Prove monotonicity, right
continuity, strict positivity for $x>0$,
local finiteness and, for $b>0$,
$$
 b\int_0^\infty e^{-bx}V(x)\,dx=1/\kappa(0,b).
$$
Prove `discounted_renewal` and `tendsto_peak_div` for **every** $x\ge0$
$$
 \frac{P(S_{e_q}\le x)}{K(q,0)}
 = \int_0^\infty E[e^{-q A_z}; H_z\le x] \,dz
 \uparrow V(x)\quad(q\downarrow0).
$$
See B VI.4 (section on applications of the ladder heights), equations
(6)–(7). First establish $\kappa(0,b)>0$. Otherwise all rational levels
survive at height zero almost surely. Right continuity and §2.4's mesh
argument give $S_{e_1}=0$, whence $G_{e_1}=0$ by uniqueness. This would
force the record closure to be just zero, impossible for an unbounded
clock supported there with finite initial value. Tonelli and §2.3 now
give the Laplace identity and local finiteness. Positivity follows by
right continuity at level zero. Identify the two finite discounted
height measures by their Laplace transforms (§§1.3, 2.4), or by pushing
them through $x\mapsto e^{-x}$ and using polynomial density on $[0,1]$.
Monotone convergence gives the limit, including any atom.

*Needs:* §§1.1, 1.3, 2.3–2.4; Mathlib Tonelli and polynomial approximation.

### 3.2 Atoms

Prove `continuous_renewal` on $[0,\infty)$ and `renewal_zero_iff`:
$V(0)=0$ iff the upward side is regular. For the latter use §3.1 at
one positive discount, since discounting preserves null sets. For
continuity at positive arguments prove that $S_{e_1}$ has no positive
atoms. From §1.3 its log Laplace transform is the integral of
$e^{-bx}-1$ against $\int e^{-t} Q(X_t\in dx)dt/t$ on the positive
half-line. This measure is diffuse by §1.1 and integrates $1\wedge x$
by §1.3. Realize the law by independent compound Poisson sums on
disjoint finite-mass bands, proving almost sure summability of the
small jumps by the first moment bound. Conditional on the first
occupied band and its count the sum is diffuse. The only other
possibility is an empty configuration. Transfer the assertion
through the discounted potential.

*Needs:* §§1.1, 1.3, 2.1, 3.1; Mathlib countable products and Poisson laws.

### 3.3 Comparison with normalized one-sided clocks

For a spectrally positive Lévy process **excluding subordinators**
prove `descending`. This exclusion guarantees `DiffuseTime` since a pure
compound Poisson process with only positive jumps is nondecreasing. Write $\Phi$ for the right inverse of its log
Laplace exponent. Its descending clock $-I$ has exponent $\Phi(q)+b$
since the passage height is exactly the level. Multiplication of
that clock by $\Phi(1)$ gives our normalization, including for a
deterministic negative drift. Verify the support criterion by restarting
at the first return to the infimum after each rational cut. The process
immediately goes lower by one-sided regularity. Its clock therefore
increases in every open interval meeting the closed record set.

For the spectrally positive stable law $\psi(s)=s^\alpha$,
$1<\alpha\le2$, prove `stable`. When $1<\alpha<2$, the ascending exponent in
StableSupremumLadder §3.3 is already normalized. Its formula is
$(q-b^\alpha)/(q^{1/\alpha}-b)$, extended by $\alpha b^{\alpha-1}$
on the diagonal. For $\alpha=2$ use symmetry of $\sqrt2$ times standard
Brownian motion and the descending formula above to obtain $\sqrt q+b$.
To identify the ladder laws in both comparisons use
the mesh argument of §2.4 directly with the supplied clocks. It uses
only the closed support, the inverse range, the record property and
the increment law. This avoids assuming a supplier's restart statement
at inverse times extends to all record stopping times. Laplace
uniqueness gives the same increment laws, hence the same path laws.

*Needs:* §§1.1, 2.1, 2.3–2.4; SpectrallyPositiveLevyProcesses §§1.1–1.4, 2.1–2.2, 2.4, 3.3;
StableSupremumLadder §§2.1–2.2, 3.1–3.3.

### 3.4 Worked examples

- For $X_t=ct$, $c>0$, $K(q,b)=q+cb$, $L_t=t$ and $V(x)=x/c$ for $x\ge0$.
  For $-X$ the single mark at zero has mean 1. Both ladder coordinates
  vanish before killing at rate 1 and $V(x)=1$ for $x\ge0$.
  Omitting the initial mark would kill at level zero.
- For standard Brownian motion $K(q,b)=\sqrt q+b/\sqrt2$ and
  $V(x)=\sqrt2\,x$ for $x\ge0$. The time factor follows by symmetry and §1.3.
  The maximum law is exponential of rate $\sqrt{2q}$ by the Brownian
  passage transform. The value 1 for the height coefficient would
  correspond to Brownian variance rate 2.
- For a unit-rate Poisson process, on no jumps before observation
  every time maximizes. The two positive-side integrals would omit the
  atom at zero and violate the time product for $q\ne1$. In contrast
  the compensated process $N_t-t$ satisfies `DiffuseTime` since it can
  equal zero only at integer times.

*Needs:* §§1.1–1.3, 2.3–2.4, 3.1; StochasticCalculus §6.2.

## Scope and ownership

This roadmap owns the space-time splitting and normalized ladder law
for both signs, with the height potentials. The one-sided exponential
infimum and Kendall identities belong to SpectrallyPositiveLevyProcesses
§2.3. See §3.3 for the exact comparison. The stable roadmap retains its
occupation approximation and marked excursions. This construction
uses no independent-increment assumption on excursions read off the
reflected path. RandomWalksConditionedToStayPositive concerns discrete
walks with moment hypotheses. Here the finite-grid argument proves
only the generating identity needed for the continuous factors.

## Exact supplier contracts

### From LevyProcesses

§1.2 gives the continuous characteristic exponent at time one and
its multiplication by elapsed time. §2.2 identifies continuous laws
as Brownian motion with drift. §5.1 restarts the full increments
at finite stopping times in a filtration with independent future
increments. The canonical right-continuous filtration has this
property by approximating from later deterministic times, using
stochastic continuity and a monotone class on finite histories.

### From InfinitelyDivisibleLawsAndTriangularArrays and LevyItoDecomposition

The former §§3.2, 3.5 give triplets and the no-atom criterion. The latter
§5.1 removes the compensator for integrable small jumps and §5.3
characterizes pure compound Poisson paths, including zero, by a
finite jump measure with no Gaussian term and zero linear drift,
$b-\int_{|y|\le1}y\,\nu(dy)=0$.

### From SkorokhodSpace and StableSupremumLadder

SkorokhodSpace §§1.4–1.5 and 3.1 give joint evaluation, the coordinate
σ-algebra, stopping, shifting and running suprema. StableSupremumLadder
§§2.1–2.2, 3.1–3.3 give stable restart, the normalized local time,
the inverse pair and its bivariate exponent for the comparison.

### From SpectrallyPositiveLevyProcesses and StochasticCalculus

SpectrallyPositiveLevyProcesses §§1.1–1.4 fix the driver, Laplace
exponent, right inverse and stable normalization. Its §§2.1–2.2, 2.4
and 3.3 give downward passage without undershoot, the defective
transform, regularity below zero and the infimum clock.
StochasticCalculus §6.2 gives the standard Brownian hitting transform.

### From Mathlib and Tau Ceti

To use the Lean prototype in another file activate
`attribute [local instance] TauCetiRoadmap.LevyFluctuationTheory.coordSpace`
if needed. Its comap is definitionally the same as the one in
PositiveSelfSimilarMarkovProcesses. One local instance suffices across
these imports. The pinned real path carrier has no global coordinate
instance.

Use `TauCeti.LevyTriplet`, `TauCeti.HasLevyTriplet`, `TauCeti.Cadlag`, `TauCeti.IsLevyProcess`,
`TauCeti.Probability.nnrealExpMeasure`, `TauCeti.nnvolume` and Mathlib's
`Measure.infinitePi`, `IndepFun`, conditional expectation, discrete
martingale convergence and finite-measure uniqueness by continuous tests.

## References

- **[B]** J. Bertoin, *Lévy Processes*,
  Cambridge Tracts 121, 1996, IV §§2–5 and VI §§1–4. Statement numbers
  refer to the author's typescript.
- **[K]** A. E. Kyprianou, *[Fluctuations of Lévy Processes with Applications](https://doi.org/10.1007/978-3-642-37632-0)*,
  second edition, 2014, Theorem 6.15, pp. 174–175.
- Prior Lean work on the spatial factors:
  [PaperLib, WienerHopf.lean](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Probability/LevyProcess/WienerHopf.lean),
  `IsLevyProcess.wienerHopf_bounded_factorization`. The joint epoch laws,
  normalization and identification with inverse local times are required here.
