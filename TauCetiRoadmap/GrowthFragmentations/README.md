# Roadmap: Growth-fragmentations

**Summary.** A cell's size follows a nonnegative càdlàg strong Markov process
absorbed at zero. It stays bounded away from zero on compact intervals before
death and tends to zero at infinity. At each downward jump strictly before
death the mother continues and an independent daughter starts at the lost
size. A cell can have infinitely many daughters.

We construct the genealogy. Suppose a continuous nonnegative function,
zero at zero and uniformly positive away from zero, bounds in expectation
the combined value of the mother and all daughters born by each age, with
daughters valued at birth. We prove the branching property in physical time
and show that almost surely at every time the live sizes can be ranked in
a sequence tending to zero.

For a real Lévy driver with negative jumps, possibly also positive jumps, and
independent killing, write $\Psi$ for its killed log-Laplace exponent and
$\Lambda$ for its Lévy measure. One unit of driver time costs the current size
to the power $a\ge 0$. The cumulant is

$$
\kappa(q)=\Psi(q)+\int_{y<0}(1-e^y)^q\,\Lambda(dy).
$$

Start from $x>0$. If $\kappa$ is finite and nonpositive at two distinct positive
points, one of them $\theta$, the **temporal many-to-one formula** identifies the
mean population through a single process $Y$ with the same clock power and
shifted killed exponent $r\mapsto\kappa(\theta+r)$. For every $t\ge0$ and
nonnegative Borel $f$ on positive sizes,

$$
\mathbb E_x\sum_{i:X_i(t)>0} X_i(t)^\theta f(X_i(t))
=x^\theta\,\mathbb E_x[f(Y_t)\mathbf1_{\{t<\zeta_Y\}}].
$$

Here $X_i(t)$ are the ranked live sizes. At two distinct positive roots the
birth-size sums at both powers are martingales by generation. In physical time
the upper power sum is a martingale. The lower one is a martingale for $a=0$
and a supermartingale tending to zero in $L^1$ for $a>0$. A single $q>0$ with
$\kappa(q)<0$ gives finite-time extinction for $a>0$ and càdlàg ranked paths in
$\ell^p$ for every finite $p\ge\max(1,q)$ for all $a\ge0$.

**PositiveSelfSimilarMarkovProcesses** supplies the lifetime, Lamperti clock and
occupation of one cell. **StableSupremumLadder** supplies compensation for the
jumps of a real Lévy path. **BranchingRandomWalks** handles the countably many
births at a generation. **SkorokhodSpace** gives the Borel path spaces and
constructs the comparison driver from its time-one law.

Layers 1 and 2 build cells and restart the living population. Layers 3 and 4
compute reproduction in driver time and identify the branching random walk.
Layer 5 passes from occupation over all ages to the law at each fixed time.
Layer 6 gives the martingale, extinction and path results and works out the
growth-fragmentation of Boltzmann triangulations.

## Conventions

- Use $D=$ `TauCeti.Cadlag ℝ` with the coordinate σ-algebra, the Borel σ-algebra
  of $J_1$. Time and starting sizes are in `ℝ≥0`, lifetimes in `ℝ≥0∞`.
  The path is zero from death onwards. Tests of live sizes extend by zero at zero,
  including $y^r$ for **every** real $r$. Use nonnegative integrals and sums
  in `ℝ≥0∞`. Convert finite values to reals only after a finiteness proof.
- $P_x$ denotes the law of one cell and $S_x$ the law of the whole system.
  Write $\mathbb E_x$ for expectation under $S_x$, and $E_x$ under $P_x$.
  Each family includes the start zero. All almost sure assertions are for
  each specified starting law.
- The self-similarity index of [BBCK] is $\alpha=-a$. For $a=0$ use the
  killed geometric process directly. For $a>0$ use the positive clock power
  of PositiveSelfSimilarMarkovProcesses. The log driver starts at zero.
- [Suggested.lean](Suggested.lean) gives proposed signatures. Law families are
  written as functions with measurability and probability proofs in their
  predicates. Provide the associated Markov kernels. Martingale identities
  displayed with past events include adaptation, integrability and the
  corresponding Mathlib martingale or supermartingale on real versions.

## Layer 1: Cells and their descendants

### 1.1 Ranking births

A cell law `IsCell` is an absorbed family in the sense of
PositiveSelfSimilarMarkovProcesses §1.1, with almost surely regular paths
tending to zero at infinity. Thus the path is positive up to its lifetime
$\zeta$, separated from zero on each compact interval before $\zeta$, and
zero on $[\zeta,\infty)$. Allow a jump to zero at killing, continuous
absorption and infinite lifetime.

For $w\in D$ let $d_s(w)=(w(s-)-w(s))_+$ for $0<s<\zeta(w)$ and zero
elsewhere. Enumerate the positive $d_s$ in decreasing lexicographic order
of $(d_s,s)$, starting at **one**. Store age $\beta_j$ and size $d_j^*$
of daughter $j$. For an unused index, including zero, use $(\infty,0)$.
Here and below $\zeta$ is `life`, defined even on arbitrary paths.

Prove `measurable_birth` and `enumerate`. The labels of finite age are in
bijection with the positive losses, ordered as above, on paths with a finite
limit at infinity. These include the stopped paths used in §§2.2 and 3.3.
Prove the sum formula against any nonnegative Borel test of age and size,
omitting unused indices. On general paths use the definition in `age`, the
infimum of times having exactly $j-1$ predecessors for $j>0$, with empty
infimum infinity. Above each positive threshold a convergent path has only
finitely many losses, by compact-interval jump finiteness and small oscillation
on the tail.

For measurability, enumerate the jump measure on bounded time windows with
absolute jump at least $1/n$, $n\ge1$, together with the zero-size slice of
mass zero. Use the countable-cover enumeration of integer-valued measures.
Each genuine time occurs once. Filter by lifetime and sign, then count
predecessors by summing indicators over the enumeration. Take a countable
infimum for each label. Left limits are jointly Borel by approach from below.
The argument also gives the enumeration on a stopped prefix and on a shifted
path. This implements the order of [BBCK, §2.2, p. 9].

*Needs:* PositiveSelfSimilarMarkovProcesses §1.1; SkorokhodSpace §§1.4–1.5; StableSupremumLadder §1.2; Tau Ceti càdlàg jumps and integer-valued measure enumeration.

**Check.** At successive times $1,2,3$ let the size go from $5$ to $3$ to $1$
and then to zero. The first two pairs are $(2,2),(1,2)$. There is no third
daughter. A positive jump between two births does not contribute a label.

### 1.2 The system law

Use the addresses of BranchingRandomWalks §1.1. The root is the empty list and
child $j$ of $u$ is $uj$ with $j\ge1$. Write $X_u$ for the path in **age**,
$b_\varnothing=0$ and $b_{uj}=b_u+\beta_j(X_u)$. Every unused subtree consists
of zero paths, with births at infinity below an unused edge. At start zero
even the root is the zero path, still with birth time zero.

Construct the unique Borel probability family $S$ on $D^{\mathrm{Address}}$
satisfying `IsSystem`. Sample the root with law $P_x$. Given its entire
path $w$, graft independent subtrees of laws $S_{d_j^*(w)}$ at all letters.
Prove `existsUnique_system`, `consistent`, measurability of $b_u$, the
prefix and subtree time-shift identities, and independence at each fixed
generation. Specifically, given all paths at depths $<n$, the subtrees at
depth $n$ have the product of the system laws at their prescribed birth sizes.
At depth zero the prescribed size is $x$. This includes unused coordinates.

Use the measurable representation of a Markov kernel by a uniform variable
on the unit interval. Take one independent uniform per address. Recursion
on word length supplies a jointly measurable field in $x$ and these uniforms.
Disjoint coordinate sets give the product laws. Prove uniqueness on finite
cylinders by induction on their maximum depth, then use measure extensionality.
This gives the construction behind [BBCK, §2.2, p. 9] for the general cell
hypotheses of §1.1.

*Needs:* §1.1; BranchingRandomWalks §1.1; SkorokhodSpace §§1.2, 1.4; Tau Ceti product kernels; Mathlib kernel representation and independent products.

## Layer 2: Observation in physical time

### 2.1 Counting live cells and paying for births

Put $z_u(t)=X_u(t-b_u)$ for $b_u\le t$ and zero otherwise. Guard the
conversion of $b_u$ to finite time. The population is the sum of Dirac
masses at the positive $z_u(t)$, keeping repeated sizes. In its marked
version attach $|u|$ to each atom. The unmarked version uses the constant
mark zero. Both exclude all zero sizes. Prove joint measurability in
the field and time of the coordinates, both measures, and the ranked
sequence (`observable`). Use `TauCeti.decreasingRearrangement` on addresses.
For bounded input, exceeding a nonnegative threshold at index $i$ means
$i+1$ distinct entries exceed it. Boundedness is Borel and the library
returns zero on unbounded input. Use the count measures until finiteness
above every positive threshold has been established.

Call $h:[0,\infty)\to[0,\infty)$ excessive here if it is continuous,
$h(0)=0$, $\inf_{y\ge\varepsilon}h(y)>0$ for every $\varepsilon>0$, and
for all $x,t\ge0$

$$
E_x\left[h(X_t)+\sum_{j:\beta_j\le t} h(d_j^*)\right]\le h(x).
$$

Prove `total_le`, namely $\mathbb E_x\sum_u h(z_u(t))\le h(x)$.
Truncate at depth $N$, condition on the root and bound each daughter
population by its initial budget at the remaining time. Apply Tonelli
and increase $N$. In particular at a fixed time there are almost surely
only finitely many cells larger than any given positive size.
Compare [Shi, §3.1, hypothesis H and Lemma 3.2], which uses time-dependent
tests and a cell without upward jumps. Continuity here gives the simultaneous
bound in §2.3. The proof uses only the displayed estimate and §1.2.

*Needs:* §§1.1–1.2; SkorokhodSpace §1.4; Tau Ceti decreasing rearrangement; Mathlib measure sums and monotone convergence.

### 2.2 Temporal branching

Let $\mathcal F_s$ be generated by the population observations through $s$,
including $s$. Use either the marked or the unmarked process throughout.
Assume §2.1's excessive function exists. Prove `temporal_branching`. Given
$\mathcal F_s$, the process at $s+t$, $t\ge0$, has the law of the superposition
of fresh independent systems started at the observed sizes, each run for
time $t$. With marks, add the observed generation to the new generations.
This is equality on the product σ-algebra over future times. Prove that the
conditional kernel is Borel in the current population and hence gives the
Markov property. Compare [Shi, Proposition 3.5] and [BBCK, Lemma 3.2].

Build the following proof, also for cells with positive jumps.

1. Enumerate the atoms of the current measure in size windows away from zero
   and, for marks, in generation slices. Include a separate zero slice.
   For an enumeration $(y_i,g_i)$ sample fresh systems with laws $S_{y_i}$
   independently and apply `superpose` with offsets $g_i$. Ignore offsets in
   the unmarked case. With original addresses for indices this is `pool`,
   using the lengths of those addresses. The law is independent of enumeration
   by reindexing the samples, or by invariance of independent marking.
   Padding by $(0,0)$ contributes nothing. Define the kernel on
   `Configuration`, the integer-valued measures finite above every positive
   threshold with no zero atoms, using the induced σ-algebra. Prove
   `restart_kernel` for every such input using only the cell and system laws.
   The excessive function ensures that for fixed $s$ the observed input
   lies there almost surely.
2. Test the past and future by products of exponentials of negatives of
   integrals against the observations at finitely many times, with nonnegative
   bounded Borel integrands. Truncate the whole family at depth $N$. Prove
   the factorization after integration against each past test. The factor
   for a cell alive at $s$ in generation $j$ uses a fresh family truncated
   at $N-j$. Keep $j$ inside this expectation calculation even for unmarked
   tests. At finite depth it need not be observable without marks.
3. At depth zero use single-cell restart. For the induction integrate the
   daughter subtrees given the whole root path. For $\beta_j\le s$ apply
   the depth $N-1$ identity at age $s-\beta_j$, including equality. The
   other daughters contribute only to future tests. The products after
   integration are invariant under reindexing each group separately.
   Compute the first group from the root stopped at $s$, the second from
   its shift by $s$. Restart the root at $s$. The shifted root together
   with the second group gives exactly its own fresh factor of depth $N$,
   equal to one if it has died. For countably many factors take limits
   of finite products in $[0,1]$.
4. Increase $N$. Exponential tests and the products of fresh factors
   decrease, counting missing factors as one. Bounded convergence gives
   the identity with no truncation. Take natural multiples of indicators as
   integrands. This gives all mixed moments of the negative exponentials
   of any finite list of past and future counts. Apply
   `TauCeti.Measure.ext_of_forall_lintegral_prod_exp_neg_pow_eq` to identify
   their joint law, even for infinite counts. Uniqueness on the generating
   cylinders gives the assertion. The limiting right side uses only the
   observed atoms, by step 1.

*Needs:* §§1.1–1.2, 2.1; PositiveSelfSimilarMarkovProcesses §1.1; SkorokhodSpace §1.5; Tau Ceti enumeration, product kernels, independent marking and multivariate Laplace determinacy; Mathlib product integration and uniqueness on cylinders.

**Check.** A loss of one before $s$ may have label one or two according
as a loss of two never occurs or occurs after $s$, if these are the only
possibilities for further births. Revealing the first daughter's lifetime
rank at $s$ can reveal the future. A mother and daughter may both be alive
at $s$, so the live cells need not form an antichain.

### 2.3 Simultaneous non-explosion and ranking

Prove that $H_t=\sum_u h(z_u(t))$ is a nonnegative supermartingale for
both histories and that $\sup_{t\ge0}H_t<\infty$ almost surely
(`nonexplosion`). Condition by §2.2 and use §2.1 on each current atom.
On finite grids including zero, stop at the first value above $K>0$ to
bound its crossing probability by $h(x)/K$. Exhaust the nonnegative
rationals. Every coordinate is right-continuous, including at birth.
Fatou along rationals tending to any time from the right bounds every
$H_t$ by the rational supremum on the same event.

Thus a single event suffices for all times and thresholds. The live sizes
tend to zero along the cofinite filter of addresses. Show the ranked sizes
$X_i(t)$ tend to zero and recover the same positive counting measure. The
threshold counts agree at every positive rational level and determine
the measures by restriction away from zero. Deduce `ranked_sum` for
every nonnegative test vanishing at zero by matching positive entries
with multiplicity, even for an arbitrary such function on this countable
set of sizes.

*Needs:* §§2.1–2.2; Tau Ceti decreasing rearrangement; Mathlib nonnegative integration, Fatou and finite stopping.

## Layer 3: Self-similarity and reproduction

### 3.1 Laws at different clock powers

For any cell family scaling as $cX(t c^{-a})$ from $cx$ when $X$ starts
from $x$, prove `scale_system`. Applying this same transformation to
every age path gives the system from $cx$. Birth ages and times multiply
by $c^a$, and the live sizes, with their marks, scale accordingly. Take
$c>0$. Apply §1.2's uniqueness after observing that each loss scales by
$c$ and that the order of tied times is unchanged.

From now on $Q$ is the law on $D$ of a real Lévy process $\xi$ with
time-one triplet $T$ and $\Lambda=T.\mathrm{levyMeasure}$ satisfying
$\Lambda(-\infty,0)>0$ (`Driver`). Both signs of jumps are allowed.
Take an independent exponential lifetime $e$ of rate $k\ge0$, infinite for
$k=0$. Let $P^{[a]}$ (`cells`) be the time change of $x\exp\xi$ up to $e$
by the power $a$, with lifetime

$$
\zeta_x^{[a]}=x^a\int_{[0,e)}e^{a\xi_s}\,ds\qquad (x>0).
$$

For $a=0$ take the geometric law. Put $\Psi(q)=\log E_Q e^{q\xi_1}-k$
where the moment is finite. If it is finite and $\Psi(q)<0$ at some
$q>0$, prove `isCell` and scaling for every $a\ge0$. With killing the
driver interval is finite. Otherwise, for small $\delta>0$ the bounds
$Q(\xi_n>-\delta n)\le\exp(n(\Psi(q)+q\delta))$ are summable. To pass to
all times, choose $C$ with $Q(\inf_{[0,1]}\xi\ge-C)=d>0$. On a finite
grid in $[0,1]$ split at its first crossing of $z$. By independent
increments the conditional probability of ending above $z-C$ is at
least $d$ on crossing. Increasing to dense grids including 1 gives

$$
d\,Q(\sup_{[0,1]}\xi>z)\le Q(\xi_1>z-C).
$$

Apply this at $z=\delta n/2$ to the increments on block $n$ and use
Borel–Cantelli. Thus $\xi$ drifts to $-\infty$. This argument works
for any real Lévy driver with the indicated moment. [BBCK, (1)–(4)]
uses a different drift truncation in its integral for $\Psi$.

Prove `change_system` for any $a,b\ge0$ whenever $P^{[a]}$ is a cell
law. Applying the power $b-a$ to each age path gives the law at power $b$
and preserves every daughter's initial size and label. Recompute the birth
times by adding the new ages. If $k=0$, convergence or continuous absorption
of the cell implies $\xi\to-\infty$ by the inverse clock, so the new
paths again end at zero or tend to zero. At finite $e$ both powers give a
finite terminal clock for positive starts. For positive powers use the
common-driver identity, and for power zero use the geometric law and
reciprocal clock. The pre-death jumps correspond with both limits preserved.
The recursion and uniqueness give the field statement. If the single-cell
identities hold almost surely for each start, integrate them at the random
birth size and intersect over the countable addresses.

*Needs:* §§1.1–1.2, 2.1; PositiveSelfSimilarMarkovProcesses §§1.1–1.2, 2.2–2.3, 4.1–4.3, 6.1–6.2; LevyProcesses §5.1; Mathlib Borel–Cantelli.

**Check.** The peeling and height powers $3/2$ and $1/2$ in [BCK, (20)–(21)]
differ by $-1$. A live segment of constant size four and duration two in
the first clock lasts $1/2$ in the second. Its terminal loss has the same
size in both clocks.

### 3.2 The finite domain

Write $D(q)=\int_{y<0}(1-e^y)^q\Lambda(dy)$ and
$\kappa(q)=\Psi(q)+D(q)$ as in [BBCK, (5)]. Here $D(q)$ is a number,
distinct from the path space $D$. Work at $q>0$. Use `FiniteAt` for the
conjunction of positivity, the finite driver moment and $D(q)<\infty$.
Outside this domain treat the cumulant as infinite for positive $q$.
Use the prototype's real `kappa` only on this domain.

Prove $D(q)>0$ and its finiteness for $q\ge2$ by the triplet bound.
Prove convexity of the domain and strict convexity of $\kappa$ there
(`strict_chord`). Apply Hölder to the exponential moment and strict
convexity of $r\mapsto(1-e^y)^r$ on negative jumps, which have positive
measure. Thus there are at most two positive roots. Two distinct
nonpositive points give a whole open interval of strict negativity.
A finite nonpositive value implies $\Psi(q)<0$ and supplies §3.1's
cell law.

*Needs:* §3.1; Tau Ceti Lévy triplets; Mathlib Hölder and convexity of the exponential.

### 3.3 The daughter moment and the excessive power

For $x>0$, a valid cell law of §3.1 and $q>0$ with finite driver moment,
prove `offspring_moment`, the identity of [BBCK, (6)],

$$
E_x\sum_j(d_j^*)^q =
\begin{cases}
x^q D(q)/(-\Psi(q)) & \Psi(q)<0,\\
+\infty & \Psi(q)\ge0 .
\end{cases}
$$

The first line allows $D(q)=\infty$. In driver time a negative jump $y$
at $s<e$ contributes $x^q e^{q\xi_{s-}}(1-e^y)^q$. Integrate out killing,
which contributes $e^{-ks}$. Apply the Lévy jump compensation formula
with this nonnegative test of the stopped-before path and the jump.
There are no fixed jump times, so the remaining integral in time is
$\int_0^\infty e^{s\Psi(q)}ds$. The negative jump measure is nonzero,
so divergence here gives infinity. This calculation covers upward jumps
without assigning a daughter to one.

If $\kappa(q)\le0$, prove `excessive_power` for $h(y)=y^q$.
Indeed $m=D(q)/(-\Psi(q))$ lies in $(0,1]$. At deterministic age $t$,
restart gives expected future daughter budget $mE_x X_t^q$, counting
only births **after** $t$. The total expectation is $mx^q$. Consequently
$E_x X_t^q\le x^q$, and the expected budget through $t$ including the
mother is $mx^q+(1-m)E_x X_t^q\le x^q$. At a root equality holds.
Restart once more to obtain the single-cell martingale at a root
(`budget_martingale`, [BBCK, Proposition 2.2]). For adaptation to
`history`, compute `budget` by ranking the losses of the path stopped
at $t$. This depends only on the prefix on the whole path space.
On the good event of §1.1 it agrees for every $t$ with the mother plus
the sum over global labels of age at most $t$. Individual ranks can change
when the path is continued.

*Needs:* §§1.1, 2.1, 3.1–3.2; SkorokhodSpace §1.5; StableSupremumLadder §1.2; PositiveSelfSimilarMarkovProcesses §§1.1, 6.2; LevyProcesses §1.1; Mathlib Tonelli.

## Layer 4: The branching random walk at birth

### 4.1 Coupling by unit cells

Given any scaling cell family of §3.1, sample independent paths $Z_u$ of
law $P_1$ at **all** potential addresses. Form a BRW family at each
address from the positive daughter sizes of $Z_u$. Slot $i$ holds
$-\log d^*_{i+1}(Z_u)$ when this size is positive and is empty otherwise.
Write $L$ for the image of $P_1$ by this map. Let $B_u$ be $x$ times
the product of the daughter fractions along $u$, zero after any absent
edge. Run the age path $B_u Z_u(t B_u^{-a})$ if $B_u>0$, and the
zero path otherwise.

Prove joint measurability and `coupling`. The realized field has law $S_x$
by the recursion. The BRW environment has the product law with family $L$,
including the unused families. For $x>0$, presence is equivalent to finite
birth time. On every present address $B_u=X_u(0)=x e^{-V(u)}$, where
$V$ is the relative BRW position. Deduce the equality of generation
measures for the negative log birth sizes relative to $x$ and the BRW
population, and the same for ancestral paths. This specializes §1.2
and realizes [BBCK, §2.2, pp. 9–10].

*Needs:* §§1.1–1.2, 3.1; BranchingRandomWalks §§1.1–1.2; Mathlib independent products and measure maps.

**Check.** If the mother first grows from one to four and then drops to
one, the displacement is $-\log 3$. Dividing the loss by the pre-jump
size would give the wrong sign.

### 4.2 Transform and generation sums

Use §3.1's driver. At a finite $q>0$ with $\Psi(q)<0$ prove `brw_m`
and `level_mean`,

$$
m_L(q)=\frac{D(q)}{-\Psi(q)}=1-\frac{\kappa(q)}{\Psi(q)},\qquad
\mathbb E_x\sum_{|u|=n} X_u(0)^q=x^q m_L(q)^n .
$$

Indeed Campbell's formula and §3.3 at one compute the transform and give
BRW admissibility. Use the generation many-to-one identity on the constant
test one. Prove the version with a nonnegative Borel function of the whole
ancestral path by §4.1. The time change has no effect on $L$.
At $\kappa(q)<0$ sum the geometric series to get the expected total over
all birth sizes to power $q$, namely $x^q\Psi(q)/\kappa(q)$.
See [BBCK, (10)–(11)].

*Needs:* §§3.2–3.3, 4.1; BranchingRandomWalks §§2.1–2.2; Mathlib geometric series.

### 4.3 Genealogical martingales

For any positive root $\theta$, prove `genealogical`. The generation sums
are finite almost surely, have mean $x^\theta$ and admit a nonnegative
martingale version for the filtration generated at step $n$ by the
**whole paths** at depths $<n$. Prove almost sure convergence to an
integrable limit of mean at most $x^\theta$.

The adapted version `preLevel` reads $x^\theta$ at zero and, at $n+1$,
sums powers of all daughter sizes from the paths at depth $n$. Thus it
is adapted even on inconsistent inputs. It agrees simultaneously almost
surely with the sum `level` reading the paths at depth $n+1$ there.
The generation branching law and §3.3 at a root give the conditional
expectation. In §4.1's coupling this martingale at $n$ equals
$x^\theta W_n(\theta)$ almost surely. Transfer the BRW convergence
statement through this equality. The convention in [BBCK, §2.3, p. 10]
uses generation $n+1$ for its variable indexed by $n$.

*Needs:* §§1.2, 3.3, 4.1–4.2; BranchingRandomWalks §3.1; Mathlib martingales.

## Layer 5: From occupation to the temporal many-to-one formula

### 5.1 The mean population

Let $\mu_t^x$ be the intensity of the counting measure of positive sizes at
time $t$ under $S_x$. Use `Measure.intensity` and prove its integration
formula for nonnegative Borel functions. Prove joint measurability in $t,x$.
For any finite $\theta>0$ with $\kappa(\theta)\le0$ prove that

$$
K_t(x,dy)=(y/x)^\theta\mu_t^x(dy),\qquad x,y>0,
$$

extended by the zero measure at $x=0$, is a Borel subprobability
semigroup (`biased_semigroup`). The bound is §3.3 and §2.1.
For composition, §2.2 evaluates the conditional mean by summing
$\mu_t^y$ over current sizes $y$. Apply Tonelli to the countable
sum and cancel the intermediate powers at positive sizes. The transition
at time zero is the identity on positive starts. The unbiased intensity
may have infinite total mass.

For each $q>0$ with $\kappa(q)<0$ and $x>0$ prove `occupation_total`,

$$
\int_0^\infty\!\int_{(0,\infty)} y^{q-a}\mu_t^x(dy)\,dt
=-\frac{x^q}{\kappa(q)} .
$$

Indeed translate each address's time integral by its birth time, omitting
unused addresses. Given its initial size $b>0$, one cell contributes
$-b^q/\Psi(q)$ in expectation by the occupation theorem. At $a=0$
integrate $b^q e^{s\Psi(q)}$ directly. Sum §4.2's geometric series.
This is [BBCK, (16)] with the start restored. It remains valid for
$q\le a$ because all tests exclude the dead part.

*Needs:* §§1.2, 2.1–2.3, 3.3, 4.2; PositiveSelfSimilarMarkovProcesses §6.2; Tau Ceti random measure intensity; Mathlib Tonelli and kernel composition.

### 5.2 The comparison driver

Fix a finite point $\theta>0$. Construct the unique unkilled Lévy law
$R$ on $D$ whose time-one distribution is the convolution of

- the law of $\xi_1$ tilted by the density
  $\exp(\theta\xi_1-\Psi(\theta)-k)$, and
- the compound Poisson law with finite jump measure the image of
  $\mathbf1_{\{y<0\}}(1-e^y)^\theta\Lambda(dy)$ by $y\mapsto\log(1-e^y)$.

Prove `existsUnique_shifted`. The first factor is infinitely divisible.
For each $n\ge1$ tilt an $n$th convolution root. Tonelli and positivity
give a finite positive normalizer whose $n$th power is the original
normalizer. Multiplying the densities gives the desired convolution
root. For the second factor use rate $D(\theta)>0$ and divide the
jump measure by this rate. Convolution and the Lévy path law theorem
finish the construction.

For $\kappa(\theta)\le0$ kill this new driver at rate $-\kappa(\theta)$.
Prove `shifted_exponent` at every finite $q>0$. At $r=q-\theta$, including
negative $r$, the exponential moment exists and the killed exponent is

$$
\Psi(q)-\Psi(\theta)+D(q)-D(\theta)+\kappa(\theta)=\kappa(q).
$$

Indeed the jump distribution in the second factor has moment
$D(q)/D(\theta)$ at $r$. Use the compound Poisson and tilt transforms.
This realizes the exponent in [BBCK, Lemma 2.1(i) and (17)] by a
time-one law. The construction also works at a finite endpoint without
assuming differentiability.

*Needs:* §3.2; InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 2.3, 3.2; SkorokhodSpace §4.4; PositiveSelfSimilarMarkovProcesses §6.2; Tau Ceti exponential tilting and compound Poisson transforms.

### 5.3 Determination by a potential

Prove `potential_ext`. Let $K$ be a jointly Borel subprobability semigroup
on $(0,\infty)$ and $L$ the live transition kernel of an absorbed
càdlàg strong Markov family. Extend both by zero at start zero and give
neither any mass at zero. Suppose for all $x>0$ and all $r$ in one
nonempty open interval the two integrals

$$
\int_0^\infty K_t(y\mapsto y^r)(x)\,dt,\qquad
\int_0^\infty L_t(y\mapsto y^r)(x)\,dt
$$

are finite and equal. Then $K_t=L_t$ for every $t$. This is the
identification needed in [BBCK, Lemma 3.4(ii)]. Use the following proof
so that only $L$ needs a realization by paths.

1. For a fixed start, weight the two potential measures by $y^{r_0}$
   at an interior $r_0$ and push forward by log. These finite measures
   have equal moment generating functions in a neighbourhood of zero.
   Apply `TauCeti.Measure.ext_of_mgf` and undo the log and strictly
   positive weight. Call the common potential $U$. For any nonnegative
   continuous compactly supported $f$ on $(0,\infty)$, $Uf(x)<\infty$
   since $f(y)\le C y^{r_0}$ for some $C$.
2. Write $B(s)=\int_0^s K_r\,dr$ and $C(s)=\int_0^s L_r\,dr$ as
   operators on nonnegative functions. Prove
   $U=B(s)+K_s U=C(s)+U L_s$ by Tonelli and the semigroup laws.
   Work pointwise on the tests above. To
   $\int_0^t K_s U L_{t-s} f\,ds$ add
   $\int_0^t B(s)L_{t-s}f\,ds$ to get $\int_0^t U L_{t-s}f\,ds$.
   Adding $\int_0^t K_s C(t-s)f\,ds$ instead gives
   $\int_0^t K_s U f\,ds$. The two added terms are identical by
   integration of $K_r L_v f$ on $r,v\ge0$, $r+v\le t$.
3. Hence $\int_0^t B(s)f\,ds=\int_0^t C(s)f\,ds$ by the same
   decompositions of $U$, cancelling only against the finite $tUf(x)$.
   Both integrands are Lipschitz with constant $\|f\|_\infty$, hence agree
   at every time. For $h>0$ it follows that
   $K_t C(h)f=B(t+h)f-B(t)f=L_t C(h)f$.
4. Divide by $h$ and let $h\downarrow0$. Right continuity of the
   comparison process gives $C(h)f(y)/h\to f(y)$ everywhere, bounded by
   $\|f\|_\infty$. Bounded convergence yields $K_t f=L_t f$.
   Approximate indicators of bounded open intervals strictly inside the
   half-line and exhaust the state space to get equality of measures.

*Needs:* §5.1; PositiveSelfSimilarMarkovProcesses §1.1; Tau Ceti moment determinacy; Mathlib kernel integration, bounded convergence and measure extensionality.

### 5.4 Temporal many-to-one

Take the point $\theta$ of §5.1 and assume there is a second, distinct
positive point with finite nonpositive cumulant. Let $Y$ have the law
of §5.2's killed comparison driver under the same change of clock, started
at $x>0$. Use the geometric process at power zero. Prove `manyToOne`,

$$
K_t(x,dy)=\Pr_x(Y_t\in dy,\ t<\zeta_Y),\qquad t\ge0.
$$

Equivalently, prove the weighted sum identity in the Summary
(`manyToOne_ranked`), and recover $\mu_t^x$ by multiplying by $(x/y)^\theta$ on positive sizes.
See [BBCK, Theorem 3.3] for the upper root under their condition (7),
and (17) for a strict interior tilt. The argument here includes both
roots and uses only the two stated finite points.

For $q$ strictly between them, §3.2 gives $\kappa(q)<0$.
At $r=q-\theta-a$, §5.1 computes the potential moment of $K$
as $-x^{q-\theta}/\kappa(q)$. The one-cell occupation formula at
$q-\theta$ gives the same answer for $Y$ by §5.2, with direct exponential
integration at $a=0$. Apply §5.3. The comparison family only needs
absorption and restart. In particular it need not tend to zero at infinity.

*Needs:* §§2.3, 3.2, 5.1–5.3; PositiveSelfSimilarMarkovProcesses §§4.1, 4.3, 6.2.

**Check.** At time zero both sides have one unit atom at $x$.
At $x=3$ weighting by $y^\theta$ alone would give mass $3^\theta>1$.

## Layer 6: Martingales, extinction and the ranked path

### 6.1 Power sums in physical time

At any finite $\theta>0$ with $\kappa(\theta)\le0$ prove
`power_supermartingale` for $M_\theta(t)=\sum_i X_i(t)^\theta$ under
both observation filtrations. Use the zero extension and the real
conversion of the nonnegative sum. Measurability follows by integration
against the observed counting measure, and §§2.1–2.3 give integrability,
the supermartingale property and simultaneous finiteness. Specialize
`observable` at each fixed time for the measurability proof in `observed`.

Let $\kappa(\theta)=0$ and take $q>0$ with $\kappa(q)<0$.
Prove the following cases of [BBCK, Corollary 3.5].

- If $q<\theta$ or $a=0$, $M_\theta$ is a martingale (`power_martingale`).
- If $q>\theta$ and $a>0$, $M_\theta(t)\to0$ in $L^1$
  (`lower_decay`). It cannot be a martingale from a positive start.

By §5.4 the expectation is $x^\theta$ times survival of $Y$ at $t$.
At a root the comparison killing rate is zero. At $a=0$ the lifetime
is infinite. For $q<\theta$ the negative exponential moment at
$q-\theta$ gives $\Pr(\xi'_n\le0)\le e^{n\kappa(q)}$ for the comparison
driver $\xi'$. This excludes drift to $-\infty$ almost surely, hence
the lifetime is infinite. Constant expectations turn the supermartingale
inequality into equality. For $q>\theta$ the positive exponential moment
with negative exponent gives drift to $-\infty$ as in §3.1. Thus the
lifetime for $a>0$ is finite and survival tends to zero.

*Needs:* §§2.1–2.3, 3.1–3.3, 5.2, 5.4; PositiveSelfSimilarMarkovProcesses §§4.2–4.3; Mathlib Borel–Cantelli and conditional expectations.

### 6.2 Two uniform bounds

For $q>0$ with finite driver moment and $\Psi(q)<0$, prove that
$E_1\sup_{t\ge0}X_t^q<\infty$ for one cell and, if $a>0$,
$E_1\zeta^{q/a}<\infty$ (`lifetime_moment`). These bounds require
no restriction on the sign of jumps. Integrate the grid estimate of
§3.1 to get $C=E_Q\exp(q\sup_{[0,1]}\xi)<\infty$. For the $n$th
unit block in driver time the expected live supremum of size to
power $q$ is bounded by $C e^{n\Psi(q)}$ by survival to $n$ and
independent increments. Sum the geometric bound. For lifetime the
block contributes at most the supremum of live size to power $a$.
With $r=q/a$, sum $r$th moments by subadditivity if $r\le1$ and
sum $L^r$ norms by Minkowski if $r>1$. Pass to the increasing limit.

Assume now $\kappa(q)<0$. Prove `maxima`,

$$
\mathbb E_x\sum_u \sup_{t\ge0} X_u(t)^q < \infty .
$$

Use rational times for measurability. Condition at each generation
and multiply the one-cell bound by $x^q m_L(q)^n$ using scaling
and §4.2. Sum over $n$. These block and generation estimates give
a direct route to both results below.

*Needs:* §§1.2, 3.1, 4.2; PositiveSelfSimilarMarkovProcesses §§4.1, 4.3; Mathlib layer cake, Minkowski and monotone convergence.

### 6.3 Extinction in finite physical time

For $a>0$ and $\kappa(q)<0$ prove `extinction`. Almost surely there
is a finite time after which every size is zero, simultaneously for
all later times. This is the conclusion on absorption discussed in
[BBCK, §4.2, p. 25]. Prove it directly also with positive jumps.

With $r=q/a$, the expected sum of the $r$th powers of the lifetimes
at depth $n$ is $x^q m_L(q)^n E_1\zeta^r$. Each level supremum is
finite almost surely. For $m_L(q)^{1/r}<b<1$ the probability of
exceeding $b^n$ at level $n$ is bounded by
$x^q E_1\zeta^r(m_L(q)/b^r)^n$. Borel–Cantelli makes the sum of
the level suprema finite. It bounds every death time of a present
cell since each inter-birth delay is at most the mother's lifetime.

*Needs:* §§1.2, 3.1, 4.2, 6.2; Mathlib Markov's inequality and Borel–Cantelli.

### 6.4 Ranked càdlàg paths

Prove `rank_contraction` for any countable index type. For two
nonnegative $\ell^p$ families on that type, $1\le p<\infty$, the
$\ell^p$ distance of their decreasing rearrangements is at most their
original distance. For finite families, uncross pairs using
$|u-v|^p+|U-V|^p\le |u-V|^p+|U-v|^p$ for $u\le U$, $v\le V$,
by convexity of $|\cdot|^p$. Exhaust the addresses by finite sets.
The rearranged truncations are Cauchy by the finite inequality.
Identify their coordinate limits by the threshold counts of §2.3.
This gives the contraction and equality of norms with the original
family, including repetitions.

For $\kappa(q)<0$ and finite $p\ge\max(1,q)$ prove `ranked_path`.
On the measurable event of §6.2 the sequence of coordinate suprema
lies in $\ell^p$, since its $q$th powers sum to a finite value.
The address process is the uniform $\ell^p$ limit on the whole
half-line of finite-coordinate càdlàg paths. Use completeness for the
left limits, then apply the contraction. Give its ranked law on the
$J_1$ space of $\ell^p$ paths, using completeness and `lp.separableSpace`
for the Polish state space. Set the path to zero off the good
event and prove measurability by coordinate evaluations, using limits
of finite truncations. This supplies the path space used in
[BCK, Theorem 1 and §4.4].

*Needs:* §§2.1, 2.3, 6.2; SkorokhodSpace §§1.2, 1.4; Tau Ceti decreasing rearrangement and separability of sequence spaces; Mathlib sequence spaces and convexity.

### 6.5 The triangulation process

Construct the driver of [BCK, (1)–(2), (33)] (`triangulation`).
Use $a=1/2$, no killing, no Gaussian part and the image under log of

$$
\nu(dz)=\mathbf1_{[1/2,1)}(z)[z(1-z)]^{-5/2}\,dz .
$$

In the library truncation take drift
$-8/3+\int(\log z+1-z)\nu(dz)$. Both the drift correction and
$(\log z)^2$ are integrable since they are $O((1-z)^2)$ at one.
This gives a triplet, hence a driver. Negating the paths preserves the
Lévy properties. Show directly that the time-one triplet of the negated
driver is $(-b,\sigma^2,\Lambda\circ(-\mathrm{id})^{-1})$ when the
original triplet is $(b,\sigma^2,\Lambda)$. The characteristic function
at $t$ becomes the original one at $-t$ by `MeasureTheory.charFun_map_mul`
with multiplier $-1$. In `TauCeti.LevyTriplet.exponent_def`, change
variables in the jump integral. The cutoff $|y|\le1$ and the weight
$\min(1,y^2)$ are invariant under reflection, so the drift simply changes sign.

The reflected measure is supported on positive jumps and its first moment
at zero diverges. Thus the negated driver is spectrally positive and is
not a subordinator. Apply the spectrally positive exponent theorem and
undo the sign to get

$$
\Psi(q)=-8q/3+\int (z^q-1+q(1-z))\,\nu(dz), \quad q\ge0 .
$$

The integrand in the compensated exponent is $O((1-z)^2)$ at one.
For positive $q$ the daughter term has density comparable to
$(1-z)^{q-5/2}$ there. Prove finiteness of the cumulant exactly for
$q>3/2$ among positive $q$, and $\kappa(2)=\kappa(3)=0$. At either integer
$z^q-1+q(1-z)+(1-z)^q=q(1-z)^2$. Substituting
$u=\sqrt{(1-z)/z}$ gives
$\int(1-z)^2\nu(dz)=2\int_0^1(1+u^2)du=8/3$.
Thus no general gamma integral is needed. Deduce both genealogical
martingales, the temporal many-to-one identity at both roots, the
cubic martingale, decay in mean of the sum of squares, finite-time
extinction and the ranked $\ell^3$ path by taking $q=5/2$ for the
strict estimate.

*Needs:* §§3.1–3.3, 4.3, 5.4, 6.1, 6.3–6.4; InfinitelyDivisibleLawsAndTriangularArrays §3.2; SkorokhodSpace §4.4; SpectrallyPositiveLevyProcesses §§1.1–1.2; Tau Ceti Lévy–Khintchine exponent; Mathlib characteristic functions and substitution in real integrals.

## Worked examples

**A driver with jumps of both signs.** In driver time double at rate one,
halve at rate eight and kill independently at rate one. The size changes have log
jumps $\pm\log 2$. A halving produces one daughter and the mother retains
the other half. Verify

$$
\Psi(q)=2^q+8\,2^{-q}-10,\qquad
\kappa(q)=2^q+16\,2^{-q}-10.
$$

At $q=1,2,3$ the transforms $m_L(q)$ are $1,1/2,1$. At $x=3,q=2$
the mother contributes $9/4$ to expected occupation against $y^{2-a}$
and the whole population contributes $9/2$. For the tilt at two the
comparison driver doubles at rate four, halves at rate four and dies
at rate two. Omitting killing from the comparison would conserve the
square sum in expectation at power zero, whereas its mean is
$x^2 e^{-2t}$.

**Homogeneous time and survival.** In this example at $a=0$, a birth
adds one live cell at rate eight per cell and killing removes one at
rate one. There is positive probability of survival forever. Indeed,
ignoring doublings, the embedded count walk goes up with probability
$8/9$ and down with probability $1/9$ until zero. Starting at one,
stop the bounded martingale $(1/8)^{N_j}$ at zero or $m>1$ and let
$m$ increase to obtain extinction probability $1/8$. The stopping
time is finite since $m$ consecutive down steps suffice. There is no
accumulation of count changes in finite time. After $j$ steps the
rate is at most $9(j+1)$, so the holding times dominate independent
exponentials of these rates whose sum diverges almost surely (the
Laplace transform at one of their sum is zero by the harmonic series).
This tests the strict clock condition in §6.3.

## Scope and ownership

This roadmap owns the system built by births at downward jumps, its
calendar-time observation with and without generation marks, the
computation of its reproduction law and the passage from genealogical
to temporal first moments. Birth sizes retain the choice of a mother.
An observed population forgets this choice. No assertion identifies
the original cell law from the observed process.

The process valued in ranked sizes supplies the continuum object for
branching peeling. UniformInfinitePlanarTriangulation §3.4 describes
a discrete Boltzmann disk split. The map exploration, its convergence,
bifurcators, intrinsic area, spinal decompositions in physical time,
decorated metric trees, positive indices in the convention of [BBCK],
and spectral theory of growth-fragmentation equations are outside this
scope. The rates of convergence in [BBCK, Corollary 3.5] require more
than the martingale and decay statements here.

The discrete spine and the general martingale convergence criterion
belong to BranchingRandomWalks. SpatialPointProcessFoundations treats
general intensity and marking. Here the dependence of a daughter's
birth on the mother's path and the chronological conditioning are
specific to cells. The sequence rearrangement is the one in Tau Ceti.
For a related formal power-sum identity see [U] below. This specification
asks for the positive-atom comparison and the contraction needed for
paths.

## Exact supplier contracts

### From Mathlib and Tau Ceti

- Use `TauCeti.Cadlag`, `Cadlag.ofFun`, `Cadlag.finite_setOf_jumpSize_gt`,
  `Cadlag.countable_setOf_jumpSize_pos`, `TauCeti.nnvolume` and
  `TauCeti.IsLevyProcess`. Use `TauCeti.LevyTriplet` and
  `TauCeti.HasLevyTriplet` with truncation $y\mathbf1_{|y|\le1}$.
- `Kernel.exists_measurable_map_eq_unitInterval` codes the path kernel.
  Use `Measure.infinitePi` and `Measure.infinitePi_map_restrict` for
  independent fields and `TauCeti.MeasureTheory.measurable_infinitePi`
  for measurability as the laws vary.
  `Measurable.exists_occurrence_enumeration_of_cover`
  requires integer-valued measures and a countable measurable cover of
  finite mass. `Kernel.optionalTupleMarking_eq_of_sum_elim_dirac_eq`
  gives invariance of marking under a change of enumeration.
  `Measure.intensity` and `Measure.lintegral_intensity` integrate
  the population. Use `Filtration.naturalOfMeasurable` for the raw
  observation filtrations. Use
  `TauCeti.Measure.ext_of_forall_lintegral_prod_exp_neg_pow_eq` to
  determine laws of finite vectors of extended nonnegative counts.
- Use `TauCeti.lt_decreasingRearrangement_iff` on bounded families,
  `TauCeti.setOf_lt_decreasingRearrangement` for finite strict tails
  and `TauCeti.tendsto_decreasingRearrangement` for cofinite convergence
  to zero. Use Mathlib `lp` and `Memℓp` for the sequence norm and
  Tau Ceti's `lp.separableSpace` for countable indices and finite exponents.
- `TauCeti.IsInfinitelyDivisible.exists_iidSumLaw_eq` and
  `TauCeti.IsInfinitelyDivisible.conv` supply roots and closure.
  `Measure.tilted`, `TauCeti.integrableExpSet_tilted_mul` and
  `TauCeti.cgf_tilted_mul` handle the normalized tilt.
  Use `TauCeti.Probability.compoundPoissonMeasure` with
  `integrable_exp_mul_compoundPoissonMeasure` and
  `cgf_compoundPoissonMeasure` at the identity additive map.
  `TauCeti.Measure.ext_of_mgf` uses finite measures and a neighbourhood
  of exponential integrability at zero.

### From [PositiveSelfSimilarMarkovProcesses](../PositiveSelfSimilarMarkovProcesses/README.md)

- §§1.1–1.2 supply `Absorbed`, `life`, `Regular`, `scale`, `Scales`
  and regularity for scaling families. Use restart at deterministic times.
- §§2.2–2.3 supply Borel clock change, validity at the terminal value
  and inversion on regular paths. §§4.1–4.3 supply `geoLaw`, independent
  killing, the perpetual integral criterion and `lamperti` for $a>0$.
- §§6.1–6.2 identify pre-death jumps across positive powers and give the
  killed moment and occupation formulas at each real exponent with a
  finite exponential moment. Section 3.1 above handles a zero clock power.

### From [BranchingRandomWalks](../BranchingRandomWalks/README.md)

- §§1.1–1.2 supply the address, countable family and product field,
  presence, relative positions, path measures and generation branching.
- §§2.1–2.2 supply Campbell's identity, $m_L$ and the path many-to-one
  identity for $0<m_L(q)<\infty$. Section 3.1 of that roadmap supplies
  $W_n$ and its almost sure convergence under this same condition.

### From [SkorokhodSpace](../SkorokhodSpace/README.md)

Sections 1.2, 1.4 and 1.5 give the Polish half-line path space for a
Polish state space, its coordinate σ-algebra, jointly Borel evaluations,
stopping and shifting. Section 4.4 gives the unique càdlàg Lévy law
for each infinitely divisible time-one distribution.

### From [StableSupremumLadder](../StableSupremumLadder/README.md)

Section 1.2 gives the Borel measure of time and jump pairs and compensation
against nonnegative Borel functions of time, the stopped-before path
and the jump, for every real Lévy law with a specified time-one triplet.
Transport the jump sum from the prototype's path and triplet types
to the implemented `TauCeti.Cadlag` and `TauCeti.LevyTriplet` by using
the same coordinate jumps and the same truncation.
The pre-jump value is evaluation at the jump time on the stopped-before path.

### From [LevyProcesses](../LevyProcesses/README.md)

Section 1.1 supplies continuity in probability, hence absence of jumps at
each fixed time for càdlàg paths. Use §5.1 at deterministic times for
independence and the law of future increments in the grid bound.

### From [InfinitelyDivisibleLawsAndTriangularArrays](../InfinitelyDivisibleLawsAndTriangularArrays/README.md)

Sections 2.1 and 2.3 give convolution roots and infinite divisibility
of compound Poisson laws. Section 3.2 gives both directions of the
triplet representation. Section 6.5 above derives reflection directly.

### From [SpectrallyPositiveLevyProcesses](../SpectrallyPositiveLevyProcesses/README.md)

Sections 1.1–1.2 give the sign and non-subordinator criterion and the
real log-Laplace formula for the reflected driver in §6.5.

## References

- [B] J. Bertoin, [*Markovian growth-fragmentation processes*](https://doi.org/10.3150/15-BEJ770),
  Bernoulli 23 (2017), 1082–1101. Background on cell systems and excessive
  functions. The routes in Layers 1–2 give the proofs for the hypotheses here.
- [Shi] Q. Shi, [*Growth-fragmentation processes and bifurcators*](https://arxiv.org/pdf/1603.08495#page=16),
  arXiv:1603.08495v2, §3.1, pp. 16–19, Lemma 3.2 and Proposition 3.5.
- [BBCK] J. Bertoin, T. Budd, N. Curien and I. Kortchemski,
  [*Martingales in self-similar growth-fragmentations and their connections with random planar maps*](https://arxiv.org/pdf/1605.00581v2),
  §§2.1–2.3 and 3.1–3.3, pp. 7–17, especially (6), (10)–(11), (16)–(17),
  Theorem 3.3, Lemma 3.4 and Corollary 3.5. See also §4.2, p. 25.
- [BCK] J. Bertoin, N. Curien and I. Kortchemski,
  [*Random planar maps and growth-fragmentations*](https://arxiv.org/pdf/1507.02265v2),
  Theorem 1, (1)–(2), (20)–(21), §4.1 (33) and §4.4.
- [U] M. Ullrich, [*Lean Function Spaces*, `ApproximationSpaces/Sequences/Rearrangement.lean`](https://github.com/mario-ullrich/Lean-FunctionSpaces/blob/5eadda557e3db231987b9def755695b4a83a89d2/ApproximationSpaces/Sequences/Rearrangement.lean#L322-L330),
  revision `5eadda557e3db231987b9def755695b4a83a89d2`,
  `tsum_ofReal_rpow_decreasingRearrangement` for nonnegative null families.
