# Roadmap: Lévy processes conditioned to stay positive

**Summary.** Start a real Lévy process at $x>0$ and condition it to stay
positive until an independent exponential time. As the mean time tends
to infinity the law on every fixed prefix converges in total variation
to a Doob transform. What is the corresponding law **from zero**, where
the conditioning event has probability zero? Construct it from the path
after the minimum at a unit exponential time. Prove that the two laws
belong to one strong Markov family, split the transformed path at its
ultimate minimum and deduce convergence on the whole path space as
$x\downarrow0$. At a fixed finite horizon, the analogous small-start
limit is the Lévy meander. Identify its density relative to the
infinite-horizon entrance law, including its normalizing constant.

We treat processes regular on both sides of zero and unbounded above.
This includes oscillating processes and permits drift to positive
infinity. No transition densities or finite moments are required.
LevyFluctuationTheory supplies the normalized ladder law of the dual,
LevyProcesses gives restart at stopping times and SkorokhodSpace
provides the stopped paths and the J1 convergence criterion.
Layer 1 identifies its renewal function in terms of a minimum and proves
harmonicity. Layer 2 refines the exponential splitting to whole paths,
then constructs the entrance. Layer 3 derives the decomposition and the
two limits. Chaumont and Doney [CD] and their correction [E] motivate
these targets. The route below uses only probability measures on paths
and finite segments, avoiding a choice of excursion measure.

## Conventions

- Use the law $Q$ of the coordinate process $X$ on the space $D$ of
  real càdlàg paths on $[0,\infty)$ with its J1 topology and coordinate
  σ-algebra. Use the raw canonical filtration. A prefix is a path stopped
  at the indicated time, held constant thereafter. Write $w^t$ for this
  operation. Weak convergence always refers to paths in $D$.
- Assume $X$ is Lévy from zero, almost surely takes both positive and
  negative values in every $(0,t]$, and almost surely has infinite
  supremum on the half-line. These are the fields of the Lean predicate
  Driver. Upward regularity gives continuous departure from the minimum.
  Downward regularity gives zero renewal mass at zero. Unboundedness
  above makes the transform conservative.
- Write $I_t=\inf_{0\le s\le t} X_s$ and $A_t(x)=\{x+I_t>0\}$.
  The infimum includes possible left limits. With $e_q$ an independent
  exponential of **rate** $q>0$, denote expectation on the product by
  $E_q$, write $S_q(x)=P_q(A_{e_q}(x))$ and set
  $g=\inf\{s\le e_q:I_s=I_{e_q}\}$, $r=e_q-g$.
  $K(q)$ and $\widehat K(q)$ denote the ascending and descending ladder
  exponents at $(q,0)$, each normalized to one at $q=1$.
  Use $E$ for expectation under $Q$. Prove measurability and integrability
  of all finite expectations, and the conditional identities for all
  bounded Borel tests.

## Layer 1: Conditioning from a positive start

### 1.1 The descending renewal function

Prove `diffuse`, absence of atoms in every positive-time marginal.
Splitting the unit interval into equally long independent increments
gives infinite divisibility of the time-one law. Take its triplet by
InfinitelyDivisibleLawsAndTriangularArrays §3.2 and scale it to time
$t>0$ by `TauCeti.IsLevyProcessInLaw.hasLevyTriplet_map`.
Finite jump activity without a Gaussian component is impossible by
two-sided regularity, since the path would be linear up to the first
jump. Apply Doeblin's criterion to the scaled triplet.
In particular LevyFluctuationTheory applies to
both signs. Define
$$
 h_q(x)=S_q(x)/\widehat K(q),\qquad
 h(x)=E_1[e^g\,;\ A_{e_1}(x)].
$$
Prove that $h$ is the renewal function of the descending ladder height
with the above normalization. It is finite, continuous, nondecreasing,
zero for $x\le0$ and strictly positive for $x>0$. Prove
$0<h_q(x)\uparrow h(x)$ as $q\downarrow0$ for $x>0$, and
$$
 0\le h(x)-h_1(x)\le h_1(x)h(x),\qquad
 S_1(x)/h(x)\longrightarrow1\quad(x\downarrow0).
$$

Prove `h_renewal`. For $x\ge0$ the discounted quantity is unchanged
when the descending threshold is closed. The resulting `discounted`
expression expands definitionally to LevyFluctuationTheory §3.1’s
quotient for the dual law. Prove convergence to $h(x)$ and export
the identity with its descending height potential. With both prototypes
imported, this last equality follows by uniqueness of limits.

```lean
open MeasureTheory Filter TauCeti TauCetiRoadmap
open scoped NNReal ENNReal Topology
attribute [local instance] LevyProcessesConditionedToStayPositive.coordSpace
open LevyProcessesConditionedToStayPositive
theorem h_eq_descending {Q : Measure D} (d : Driver Q)
    {L : LevyFluctuationTheory.Ω → ℝ≥0 → ℝ≥0} {κ : ℝ → ℝ → ℝ}
    (hl : LevyFluctuationTheory.IsLadder (Q.map LevyFluctuationTheory.dual) L κ)
    {x : ℝ} (hx : 0 ≤ x) :
    h Q x = (LevyFluctuationTheory.V (Q.map LevyFluctuationTheory.dual) L x).toReal := by
  apply tendsto_nhds_unique (h_renewal d hx).2
  exact LevyFluctuationTheory.tendsto_peak_div
    (LevyFluctuationTheory.dual_law d.levy) (diffuse d).2 hl hx
```

For the identification, write $(a_z,b_z)$ for descending ladder time
and height, both infinite on killing. The joint law of $(g,-I_{e_1})$
is $\int_0^\infty E[e^{-a_z};(a_z,b_z)\in\cdot]\,dz$ on finite pairs
by the joint Laplace transform and uniqueness. Use zero weight at death.
Thus undoing the discount gives the renewal function, since the
height potential has no atoms, even at zero. The same computation
at rate $q$ yields $h_q(x)=\int_0^\infty E[e^{-q a_z};b_z<x]\,dz$.

For the inequality approximate both integrals by left sums on the
ladder mesh $\delta$. In the term at $n\delta$ with $b_{n\delta}<x$,
telescope $1-e^{-a_{n\delta}}$ over the $n$ increments. Both the prefix
and the suffix around any one increment have height less than $x$.
Use independent increments with survival, bounding the middle factor
by $E[1-e^{-a_\delta}]=1-e^{-\delta}$. Sum over the two free lengths.
This bounds the difference of the sums by their product times
$(1-e^{-\delta})/\delta$. The integrands are nonincreasing and bounded
at zero, so the sums converge. Finally use $h_1=S_1$ and $h(0)=0$.

Also prove subadditivity $h(a+b)\le h(a)+h(b)$ for $a,b\ge0$.
On a ladder mesh count the visits strictly below $a+b$ before and
after first reaching $a$. The first count is bounded by the visits
strictly below $a$. Conditionally on the crossing step, the expected
second count is at most the expected number below $b$ starting from
zero, including time zero. If the crossing is killing, the second count
is zero. Pass to the integral by the same left sums.

*Needs:* LevyProcesses §1.2; InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.5;
LevyItoDecomposition §§5.1, 5.3; LevyFluctuationTheory §§1.1–1.3, 2.3–2.4,
3.1–3.2; Mathlib Tonelli and polynomial approximation.

### 1.2 Harmonicity and the law on paths

For each $x>0$ and $t\ge0$, prove
$$
 E[h(x+X_t);A_t(x)]=h(x).
$$
Indeed, the memoryless property gives
$$
 h_q(x)=e^{-qt}E[h_q(x+X_t);A_t(x)]
       +P_q(A_{e_q}(x), e_q\le t)/\widehat K(q).
$$
The second term is at most $tK(q)$ by the product identity.
Here $K(q)\to0$ because the probability that the supremum up to
$e_q$ stays below one tends to zero by unboundedness, while that
probability divided by $K(q)$ has a finite positive limit. Apply
monotone convergence to the first term. Compare [CD], Lemma 1,
with [E]'s correction to equation (2.4).

Construct a **unique** probability law $P_x^\uparrow$ on $D$ with
$$
 E_x^\uparrow[F(X^t)]=
 E[F((x+X)^t) h(x+X_t);A_t(x)]/h(x).
$$
Prove Borel dependence on $x>0$. Stationary independent increments
and harmonicity give consistency. For extension, the stopped laws at
integer times live on standard Borel spaces. Disintegrate each next
law over its previous prefix and iterate the kernels. The resulting
sequence is almost surely compatible at every integer cut. Glue
coordinatewise, using a fixed path off that measurable set.
The defining integrals on cylinders give kernel measurability and
uniqueness. The laws have no fixed jumps and satisfy $A_t(0)$ almost
surely at every finite $t$ under their own coordinates.

*Needs:* §1.1; LevyFluctuationTheory §§1.3, 3.1;
SkorokhodSpace §§1.2, 1.4–1.5; Mathlib disintegration and Ionescu–Tulcea.

### 1.3 Exponential conditioning

For fixed $x>0$ and $t\ge0$, prove total variation convergence
$$
 {\cal L}_q((x+X)^t\mid A_{e_q}(x))
       \longrightarrow {\cal L}_{P_x^\uparrow}(X^t)
       \quad(q\downarrow0).
$$
Take total variation to mean the supremum of absolute differences over
measurable events. The Lean formula uses `ENNReal.edist_eq_max`, the
maximum of the two truncated differences, giving this exact distance.
The left side observes the original path through $t$ even when $e_q<t$.
The contribution of $e_q>t$ is the image under $X\mapsto(x+X)^t$
of $Q$ weighted by $1_{A_t(x)}e^{-qt}h_q(x+X_t)/h_q(x)$. Prove convergence
in $L^1$ by §1.2. The remaining positive measure has vanishing mass.
This strengthens the fixed-event limit in [CD], Proposition 1.

*Needs:* §§1.1–1.2; Mathlib dominated convergence.

## Layer 2: The post-minimum path and entrance from zero

### 2.1 Independence of path fragments

At rate $q>0$ prove $0<g<e_q$ almost surely, uniqueness of the time
realizing the minimum including left limits, and continuity at $g$.
Prove independence of the two random elements of $D\times[0,\infty)$
$$
 (X^g,g), \qquad
 (Y,r),\qquad Y_s=X_{(g+s)\wedge e_q}-I_{e_q}.
$$
In particular $Y_0=0$ and the path is bounded away from zero on each
compact subinterval of $(0,r]$.

Use uniqueness from LevyFluctuationTheory, downward regularity at
zero and reversal at the independent horizon for the other endpoint.
There cannot be a jump landing at the global minimum. Enumerate
jumps larger in modulus than $1/n$ by stopping times, and use restart
and downward regularity at each. A jump with left limit equal to the
global minimum would leave a running minimum. Apply jump compensation
to jumps larger than $1/n$ with pre-jump value equal to the preceding
infimum. Their intensity is zero by reversal and upward regularity at
each positive deterministic time. These arguments also exclude the
possibility of a minimum attained only on the left.

For independence use the skeleton killed at the geometric index
$\lfloor e_q/\delta\rfloor$. Factor the probability of two specified
lengths and increment strings by requiring the first string to end at
its strict minimum and the second to have positive partial sums.
There are no ties by §1.1. On summing, the geometric mass factors
up to a constant removed by normalization. Let the mesh vanish.
The skeleton minimum times converge to $g$ by compactness, left and
right limits and uniqueness. Use step paths from the skeleton with
their respective lengths. At the cut use continuity there. At the
other tested times use continuity of the fragments on a deterministic
dense set of full Lebesgue measure, by Fubini, adding the origin
separately. These coordinates determine the laws.

*Needs:* §1.1; LevyFluctuationTheory §§1.1–1.2; LevyProcesses §5.1;
StableSupremumLadder §§1.1–1.2; SkorokhodSpace §§1.1, 1.4–1.5, 3.1.

### 2.2 Restart at a positive age

Write $M_q$ for the law of $(Y,r)$ and $M=M_1$. Prove
$$
 M_q(dY,dr)=K(q)e^{(1-q)r}M(dY,dr).
$$
Indeed, the rate change on the original product has density
$q e^{(1-q)(g+r)}$. Integrate out the first fragment by §2.1 using
$E_1[e^{(1-q)g}]=1/\widehat K(q)$ from §1.1. Thus the normalizing
integral in `post_rate` is exactly $1/K(q)=\widehat K(q)/q$.

Under $M$, given $r>t$ and $Y^t$, for any fixed $t>0$, prove that
$(Y_{t+\cdot},r-t)$ has the following kernel at $y=Y_t$. Take
$((y+X)^{e_1},e_1)$ conditioned on $A_{e_1}(y)$.

**Route.** The time $g+t$ is not in general a stopping time. Round $g$
up to the next grid point $k\delta$ and split at the deterministic
$u=k\delta+t$. On $e_1>u$ the event $g\in((k-1)\delta,k\delta]$
means that the prefix minimum occurs in this window and the remaining
path stays strictly above it. Ties have zero probability by §2.1.
At $u$ the remaining length is again exponential and the increments
fresh, giving precisely the claimed kernel at $X_u-I_u$. For tests
of the observed past use the segment starting at the rounded time
and centered at the prefix minimum. Sum over $k$ first. The indicators
of surviving the rounded cut tend to $1_{r>t}$, including on $r=t$.
For bounded continuous cylinder tests, the past and future coordinates
converge by right continuity. The kernel applied to a bounded continuous
cylinder test of path and length is continuous in $y>0$ by absence of
atoms of $-I_{e_1}$ and $S_1(y)>0$. Extend by a monotone class.

*Needs:* §§1.1–1.2, 2.1; LevyFluctuationTheory §1.3;
SkorokhodSpace §§1.4–1.5.

### 2.3 Entrance law and restart

Construct the unique probability $P_0^\uparrow$ satisfying, for $t>0$,
$$
 E_0^\uparrow[F(X^t)]
 = E_M[ F(Y^t)e^t h(Y_t)/S_1(Y_t)\,;\ r>t ].
$$
This avoids dividing by $h(0)$. For the mass calculation use §2.2 to get
$$
 E_{M_q}[F(Y^t);r>t]
 = e^{(1-q)t} E_M[F(Y^t)h_q(Y_t)/S_1(Y_t);r>t].
$$
In fact the mean of $e^{(1-q)(r-t)}$ under the restart kernel is
$S_q(y)/(q S_1(y))$. For $q\downarrow0$, the mass $M_q(r\le t)$
is bounded by $K(q)e^t$ and tends to zero. Monotone convergence
now gives mass one and convergence in total variation of the prefix
laws. Consistency follows by restricting these limits from a larger
time. Glue as in §1.2. The entrance starts at zero and paths are
strictly positive with positive left limits after time zero. By
§2.2, applying the density at $t+s$ and integrating out the
remaining exponential time at age $t+s$ gives the Doob kernel from
$Y_t$ for the next $s$ units. Thus, from every positive time on,
the process restarts by §1.2. Deduce there are no fixed jump times,
by cutting first at half the specified time.

Prove `continuousAt_ae` at every fixed time and for all starts. The
family is Borel on $[0,\infty)$ (`measurable_family`) and strong Markov.
For every finite raw canonical stopping time $\tau$, condition the
path shifted to $\tau$ on the stopped past. Its law is
$P^\uparrow_{X_\tau}$. For a positive start the density process from
§1.2 is a càdlàg martingale (the running infimum is right continuous).
Localize on $\tau\le n$. The density is progressive by adaptation and
right continuity. Use bounded sampling on a horizon containing the
desired future prefix and restart the original
increments. The survival indicator through $\tau$ factors out, leaving
exactly the density ratio from the new starting point. Extend to
arbitrary future tests by cylinders. The stopped path generates the raw
stopping-time σ-algebra. Paths agreeing through the stop have the
same stopping time by its deterministic sublevel tests, and agree
on each event in the stopped past by the same tests. Apply this to a
path and its stopped version.

From zero, first restrict to
$\tau>\epsilon$ and condition at $\epsilon$. Apply the positive-start
result with the prefix $u$ fixed. For an arbitrary continuation $v$,
append $u(\epsilon)+v(s)-v(0)$ at time $\epsilon+s$. This preserves
the prefix for every $v$, and agrees with ordinary concatenation under
$P^\uparrow_{u(\epsilon)}$. The original stopping tests at $\epsilon+s$
now give the stopping tests of the residual time on every input.
Send $\epsilon\downarrow0$. The event
$\tau=0$ is decided by the initial coordinate. The Lean family is
indexed by real numbers. For a measurable extension assign the entrance
law to all negative arguments, which are otherwise unused.

*Needs:* §§1.1–1.2, 2.1–2.2; LevyProcesses §5.1;
SkorokhodSpace §§1.4–1.5; Mathlib conditional expectation;
Tau Ceti optional sampling for right-continuous martingales.

## Layer 3: Decomposition and two small-start limits

### 3.1 The ultimate minimum

For $x>0$ form the probability $B_x$ of a stopped path and its
length by taking $((x+X)^g,g)$ under $P_1$ with density
$$
 1_{A_{e_1}(x)}\, e^g/h(x).
$$
Draw this pair and an independent path of law $P_0^\uparrow$.
Append the second path at the end of the first, translating it up
by the terminal value. Prove the result has law $P_x^\uparrow$.
The splice point is the unique time of the all-time minimum, counting
left limits, and the path is continuous there. In particular the
two fragments obtained by cutting there are independent, with
exactly the stated laws after recentering the second. For $0\le a<x$
prove
$$
 P_x^\uparrow(\inf_{t\ge0}X_t>a)=h(x-a)/h(x).
$$
Compare [CD], Theorem 1.

**Route.** Under the conditioning of §1.3 the fragments before
$e_q$ are independent by §2.1. The first pair has density
$1_{A_{e_1}(x)}e^{(1-q)g}/h_q(x)$ relative to the unit-rate experiment
before mapping to the pair. This follows by the same rate change as
in §2.2. It converges in total variation to $B_x$ by §1.1.
For the second fragment use §2.3 on any fixed prefix. On $r>t$,
the spliced path through $t$ depends only on the first pair and this
second prefix of length $t$, and agrees with the original translated
prefix. The exceptional mass tends to zero. Apply §1.3 and uniqueness
from prefix laws. Now use §§2.1, 2.3 for the minimum, and restrict
the defining density of $B_x$ to $A_{e_1}(x-a)$ for its tail.
For measurability recover the minimum time as the eventual value of
the prefix minimum times at integer cuts, defaulting to zero on failure.
This is a countable test. Prove `measurable_cut`, and show that `cut`
inverts the splice almost surely under the product law, since the
only minimizing time is the end of the first piece. The image of
$P_x^\uparrow$ under cutting is therefore exactly the product law.

*Needs:* §§1.1, 1.3, 2.1–2.3; SkorokhodSpace §§1.4–1.5.

### 3.2 Convergence to the entrance

Prove $P_x^\uparrow\Rightarrow P_0^\uparrow$ on $D$ as $x\downarrow0$
([CD], Theorem 2). Under $B_x$, the length $g$ tends to zero in
probability because $E_{B_x}[e^{-g}]=S_1(x)/h(x)\to1$. Prove that the
supremum of this prefix also vanishes in probability. If it exceeds
$\eta>x$, then the transformed path exceeds $\eta$ at some rational
time before eventually falling below $x$. Inspect the first such
exceedance in a **finite** deterministic time grid. Its conditional
chance of a later fall below $x$ is at most $h(x)/h(\eta)$, by the
Markov property and the minimum formula applied at $y>\eta$,
$$
 1-h(y-x)/h(y)\le h(x)/h(\eta).
$$
Use §1.1’s subadditivity and monotonicity. Refine the grids to exhaust
the rationals. The terminal minimum is strictly less than $x$ by
downward regularity.

For a sequence of positive starts tending to zero couple the first
pieces with a common independent entrance path. Along any subsequence
take a further one with the two bounds tending to zero almost surely.
On a fixed sample align the post-minimum path by the time translation
$s\mapsto s+g$ after a small positive time tending to zero. Interpolate
linearly between the origin and the start of this translation.
Right continuity at zero controls the short initial interval and the
translation in space is at most $x$. Apply the J1 time-change criterion.

Prove `weakAtZero_iff`. For the first-countable J1 topology supplied by
SkorokhodSpace with its coordinate Borel space, `Matches` characterizes
sequential convergence. The bounded tests in `WeakAtZero` therefore
agree with Mathlib’s bounded continuous functions. Use
`ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`. When putting
laws indexed only by positive starts into this statement, extend to
nonpositive starts by any fixed probability, since only positive
arguments enter the limit.

*Needs:* §§1.1, 2.3, 3.1; SkorokhodSpace §§1.2, 1.4; Mathlib countable products
and weak convergence of probability measures.

### 3.3 Finite-horizon meanders

For each $T>0$, prove
$$
 c_T=E_0^\uparrow[1/h(X_T)]\in(0,\infty),\qquad
 Q(A_T(x))/h(x)\longrightarrow c_T\quad(x\downarrow0).
$$
The survival probability is positive already for every $x>0$ by
harmonicity. Prove convergence of the conditional law of $(x+X)^T$
given $A_T(x)$ to the stopped entrance law weighted by
$1/(c_T h(X_T))$. This probability is the meander of duration $T$.

To invert §1.2, first truncate the reciprocal weight. Apply §3.2
and continuity of stopping and evaluation at paths continuous at $T$.
Prove uniform integrability near the singularity. For $s=T/2$ use
$$
 E_x^\uparrow[1/h(X_T);X_T\le\delta]
 \le \frac{Q(A_s(x))}{h(x)}
       \sup_z Q(X_s\in[z,z+\delta]).
$$
The first factor is bounded by $1/(1-e^{-s})$ since
$(1-e^{-s})Q(A_s(x))\le S_1(x)\le h(x)$.
The second vanishes by diffuseness and uniform continuity of the
distribution function. Pass first with truncated continuous weights
extended at zero and then remove the truncation. This step matters
even for the constant test, as [E] explains for [CD], Corollary 2.

*Needs:* §§1.1–1.2, 2.3, 3.2; SkorokhodSpace §§1.5, 2.1.

### 3.4 Brownian meander and entrance

Prove `brownian` for $X=\sqrt2 B$ with $B$ standard Brownian motion.
Coordinate measurability gives measurability of each $B_t$. Apply
`TauCeti.IsLevyProcess.of_isBrownianReal` to $B$ and then
`TauCeti.IsLevyProcess.affine` with drift zero and multiplier
$\sqrt 2$ to recover the Lévy property of $X$. Reflection shows
regularity on both sides and unboundedness above. Symmetry gives
$\widehat K(q)=\sqrt q$, and the hitting transform gives
$S_q(x)=1-e^{-\sqrt q\,x}$ for $x>0$. Hence $h(x)=x$ and the ultimate
minimum under $P_x^\uparrow$ is uniform on $(0,x)$. Reflection also
gives $c_T=1/\sqrt{\pi T}$ directly from the survival probability.
For $y>0$ the killed density at time $T$ is
$$
 \frac{e^{-(y-x)^2/(4T)}-e^{-(y+x)^2/(4T)}}{\sqrt{4\pi T}}.
$$
Reflect the increments after the first hit of zero using restart and
symmetry. Dividing by $x$ and taking the limit gives the endpoint
density of the meander after division by $c_T$, namely
$y e^{-y^2/(4T)}/(2T)$. The entrance endpoint has density
$y^2 e^{-y^2/(4T)}/(2\sqrt\pi\,T^{3/2})$. Both integrate to one.
Omitting the reciprocal weight would give the wrong power of $y$.

*Needs:* §§1.1–1.2, 3.1–3.3; LevyProcesses §5.1;
StochasticCalculus §6.2; LevyFluctuationTheory §1.3; Tau Ceti Brownian and affine Lévy processes.

## Scope and ownership

This roadmap treats the conditioned process, its entrance, path
decomposition and meander. LevyFluctuationTheory owns the original
process's ladder objects and the splitting of the two time-displacement
pairs. The path independence and restart in Layer 2 are additional.
RandomWalksConditionedToStayPositive concerns discrete walks. A mesh
that misses a crossing changes the survival event, so its transformed
chain is not used as a skeleton of ours. SpectrallyPositiveLevyProcesses
treats a bridge and a normalized excursion. Here the meander has a
free endpoint. PositiveSelfSimilarMarkovProcesses treats the Lamperti
correspondence. No self-similarity is assumed here. The restriction
to a conservative transform and continuous entrance excludes drift
to negative infinity and one-sided irregularity from [CD]'s broader
setting.

## Exact supplier contracts

### From LevyFluctuationTheory

§§1.1–1.3 give measurability and uniqueness of the extremum time,
the split at an independent exponential horizon, the joint Laplace
transform and the product $K(q)\widehat K(q)=q$. §§2.3–2.4 identify
the normalized killed ladder pair and its increments. §§3.1–3.2
identify the discounted height potential and its limit including zero,
and give the atom and regularity criteria. Apply these to $-X$ for
the descending quantities.

### From InfinitelyDivisibleLawsAndTriangularArrays and LevyItoDecomposition

The former §§3.2, 3.5 give triplets and Doeblin's criterion. The latter
§§5.1, 5.3 identify compound Poisson processes after removing linear drift
in the finite-activity, zero-Gaussian case.

### From LevyProcesses, StableSupremumLadder and StochasticCalculus

LevyProcesses §1.2 scales the triplet to positive times, and §5.1
restarts Lévy increments at a finite stopping time.
Apply it to jump times truncated at deterministic bounds before taking
a union over the bounds. StableSupremumLadder §§1.1–1.2 supply
deterministic-time reversal and jump compensation for general real
Lévy laws with a triplet. StochasticCalculus §6.2 supplies Brownian
reflection and the hitting-time Laplace transform.

### From SkorokhodSpace, Mathlib and Tau Ceti

For a downstream Lean prototype use
`attribute [local instance] TauCetiRoadmap.LevyProcessesConditionedToStayPositive.coordSpace`
if needed. Its comap is definitionally equal to LevyFluctuationTheory’s
and the one in PositiveSelfSimilarMarkovProcesses, so only one of these
instances needs to be active.

Use `TauCeti.Cadlag.j1EDist` for the J1 distance.
SkorokhodSpace §§1.1–1.5 give the time-change criterion, Polishness,
evaluation, stopping, shifts and concatenation. §2.1 gives the mapping theorem and
§3.1 supplies extrema and jump detection. Use Mathlib conditional
expectation, kernel disintegration and product laws, with Tau Ceti's
`Cadlag`, `IsLevyProcess` and `nnrealExpMeasure`. The pinned
`TauCeti.Probability.Martingale.ContinuousStopping` module supplies
`Martingale.stoppedValue_ae_eq_condExp_of_le_const_of_ae_isRightContinuous`.

## References

- [CD] L. Chaumont and R. A. Doney,
  [On Lévy processes conditioned to stay positive](https://doi.org/10.1214/EJP.v10-261),
  *Electronic Journal of Probability* 10 (2005), 948–961,
  §§2–3, especially Proposition 1 and Theorems 1–2.
- [E] L. Chaumont and R. A. Doney,
  [Corrections to “On Lévy processes conditioned to stay positive”](https://doi.org/10.1214/EJP.v13-466),
  *Electronic Journal of Probability* 13 (2008), 1–4, both corrections.
