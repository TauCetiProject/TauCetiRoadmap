# Roadmap: Brownian loop-soup clusters at small intensity

**Summary.** A planar Brownian loop soup contains infinitely many loops
in every open disk of its domain at positive intensity. Can a chain of
tiny intersecting loops still travel a macroscopic distance? In a bounded
open set, at sufficiently small intensity, prove that almost surely the
supremum of cluster diameters left after deleting all loops of diameter
greater than $\delta$ tends to zero as $\delta\downarrow0$.

Join two loop occurrences when their traces meet. A cluster consists of
all loops reachable from one of them by finite chains. Prove a quantitative
crossing bound for the soup of small loops. For the full soup prove that
the number of disjoint chains crossing a fixed annulus has an exponential
tail, as does the number of clusters of diameter at least $\epsilon$ for
each $\epsilon>0$. Finally prove that every increasing finite exhaustion
of the soup recovers all macroscopic clusters in Hausdorff distance.
These conclusions hold for the same explicit intensity interval.

PlanarBrownianLoopSoup gives the trace, a diameter estimate and a
measurable enumeration. Tau Ceti supplies independent Poisson restrictions
and superposition. Mathlib supplies the Hausdorff distance on compact sets.
Layer 1 constructs the intersection graph and its events. Layer 2 bounds
crossings at successive scales. Layer 3 proves a disjoint occurrence
inequality and the exponential tails. Layer 4 compares entire clusters at
different cutoffs.

## Conventions

- Use the oriented loops and intensity $\theta\Lambda_D$ of
  [PlanarBrownianLoopSoup](../PlanarBrownianLoopSoup/README.md).
  The generator is $\Delta/2$, the rooted weight is
  $d^2z\,dt/(2\pi t^2)$ and $\theta\ge0$. Use any realization as a Poisson
  random measure on any probability space. Use any measurable listing
  with multiplicities, as in [Suggested.lean](Suggested.lean).
- $D\subseteq\mathbb C$ is open. We assume boundedness for the global
  cutoffs, the full-soup tail bounds and the finite approximation.
  Connectedness and regularity of the boundary are unnecessary.
- A connected subcollection means connected in the graph on occurrences.
  Form the graph before taking closures. Take the diameter of a union
  of traces in $[0,\infty]$ (`Metric.ediam`), unchanged by closure, and
  the supremum of an empty family to be zero. Use the real `Metric.diam`
  for bounded sets, including individual traces and finite unions.
- Let $X$ be the diameter of a unit planar bridge. Set
  $A=2048(1+\mathbb E X^2)$ and $B=200\cdot400$ (`cost` and `pairs`).
  The small-intensity hypothesis throughout is $4AB\theta\le1$.
  This sufficient condition makes no assertion about the critical value.
  The scale estimates, constants and proofs below are our routes.
  References indicate the related results and the differences in scope.

## Layer 1: the intersection graph

### 1.1 Occurrences and connected subcollections

For a sequence $e:\mathbb N\to\operatorname{Option}(\mathrm{Loop})$
retain its present indices (`active`). A listing of a measure sums one
Dirac mass at each present entry (`Lists`). Use the same convention on
an arbitrary standard Borel mark space. Prove that any two listings of a
measure admit a bijection of their present indices preserving marks.
Indeed counts on singletons give the multiplicities. Match equal marks
in order of occurrence. Filtering a listing by a measurable mark set
gives a measurable listing of the corresponding restriction.

In the loop case let $K_i$ be the trace of the entry, empty for an absent
index (`piece`). For $I\subseteq\mathbb N$ let $T(I)=\bigcup_{i\in I}K_i$
(`tracks`). In $I$ join present indices with intersecting traces.
Construct the resulting connectivity relation `linked` and prove it is
an equivalence relation on the present indices in $I$, monotone in $I$,
and witnessed by a finite sequence of indices in $I$. Show that the
sequence can be chosen without repetitions. A nonempty family of present
indices connected using only its own indices is `together`. Prove that
its union of traces is path connected. Conversely a **finite** family of
present indices with connected nonempty union is connected in the graph,
by separation into two disjoint compact unions otherwise.

For a present $i\in I$ the `cluster` through $i$ denotes the closure of
the union of the traces in its component. Prove it is connected,
nonempty and, for bounded unions, compact. Its extended diameter is the supremum
of diameters of finite connected subcollections in the component.
Indeed two points of the union can be joined using a finite chain, and
taking the closure preserves diameter. Prove invariance of all these
constructions under relabelling, carrying the index set along.

*Needs:* PlanarBrownianLoopSoup §§1.1, 4.1, Mathlib reflexive transitive closure, compact sets and paths.

**Check.** The circles of radii $1+1/n$ for $n\ge1$ and the unit circle
are isolated vertices of the intersection graph. Taking the closure of
the union of the first family makes it meet the last circle.

### 1.2 Measurable crossing and counting events

For $0<r<R$ a crossing from $r$ to $R$ about $x$ is a finite connected
subcollection meeting both $\overline B(x,r)$ and the complement of
$B(x,R)$ (`crosses`). This is equivalent to existence of a chain with
one end loop meeting each set. Write `pack` for existence of $k$ pairwise
index-disjoint finite witnesses to a predicate. In particular different
chains may intersect geometrically. Use `band` for existence of a crossing
from $r$ to $2r$ with all diameters in $[\eta,\delta]$. Write `many` for
at least $k$ different full components with diameter at least $\epsilon$.

Prove measurability on the space of listings (`measurable_events`).
Intersection of two nonempty compact sets is detected by zero distance
between the sets, a closed condition for the two Hausdorff topologies.
For a fixed finite set of indices test the finitely many edges and the
hits of closed sets, and take countable unions over witnesses. Connectivity
even in an infinite fixed $I$ uses only finite witnesses. Compute diameter by
a countable supremum as in §1.1. Use the extended value directly in
`many`, since the listing need not be bounded.
Show measurability of the closed cluster through a fixed index on the
event that it is present and the cluster is bounded. Test intersection
with open sets on the union before closure.

Prove a transfer principle for any event on listings that is measurable
and unchanged between listings of the same measure (`listing_event`).
For σ-finite intensity on a standard Borel mark space, represent it by
a measurable event on measures agreeing almost surely under the Poisson
law for **every** listing of the sampled measure. Apply the enumeration
theorem to the identity under this law with a countable finite-mass cover.
Pull back the listing event by the resulting measurable enumeration and
use invariance. The prototype proves this principle.

Apply the principle to each deterministic measurable restriction, using
§1.1 to check invariance and uniqueness of the Poisson law to transfer
back. Thus crossing events on disjoint mark sets are independent even
when their occurrence labels come from one listing of the whole soup.

*Needs:* §1.1, PlanarBrownianLoopSoup §§1.1, 4.1, Tau Ceti occurrence enumeration, uniqueness in law and independence of Poisson restrictions, Mathlib countable generation and Hausdorff topology.

**Check.** Two copies of a circle meeting both boundary circles witness
two disjoint crossings but belong to just one component. The empty
packing always witnesses $k=0$. Unit circles centered at the nonnegative
integers on the real axis form one unbounded cluster. The first $n+1$
circles have diameter $n+2$. The full cluster has infinite extended
diameter, so `many` counts it at every positive real threshold.

## Layer 2: small loops at every scale

### 2.1 Two independent windows

Fix $r>0$, $\delta\le r$, a lower bound $\eta$, and write
$p(x,r;\eta,\delta)$ for the probability of `band`. Put $s=r/16$.
If $q\ge0$ bounds $p(y,s;\eta,\min(\delta,s))$ for every $y$, prove
(`scale_step`)
$$
 p(x,r;\eta,\delta)\le
 \mathbf 1_{\{\delta>s\}} A\theta + Bq^2 .
$$

Localize a witness by following a path through its chain up to the
first exit from $B(x,2r)$. Every loop needed meets the closed ball
and has diameter at most $r$, hence is contained in $B(x,4r)$.
When $\delta>s$, the chance of any loop inside that window with
diameter greater than $s$ is bounded by the mean count. Restrict the
soup to $D\cap B(x,4r)$ and apply the diameter estimate. The area
factor is at most $16\pi r^2$, which divided by $2\pi s^2$ gives $2048$.

In the remaining case every loop used has diameter at most $s$.
Place 200 and 400 equally spaced points on the circles of radii $r$
and $2r$ about $x$. Both spacing lengths along the circles are
$2\pi r/200<s$. Choose a net point within $s$ of a path hit on each
circle. The path between the hits, followed from either end, must
leave the ball of radius $2s$ about the corresponding net point.
Truncate each traversal at that exit. Its loops lie wholly in the
ball of radius $4s$ about the net point. For any fixed pair the
centers are separated by at least $r>8s$. The two local events
therefore use independent restrictions and each has probability at
most $q$. Sum over pairs. This is the two-window argument of
SubcriticalBooleanPercolation §3.1 adapted to compact traces and
a lower cutoff.

*Needs:* §1.2, PlanarBrownianLoopSoup §§2.1–2.2, 4.2, Tau Ceti independent restrictions, Mathlib area of a disk and finite unions.

**Check.** At $\delta=s$ the large-loop term vanishes. The event at
the smaller scale still includes loops of diameter exactly $s$.

### 2.2 Uniform bounds and simultaneous cutoffs

Assume $4AB\theta\le1$. First prove $p(x,r;\eta,r)\le2A\theta$ at
every $r>0$. For fixed $\eta>0$ the event is empty below $\eta$.
Induct from that scale using §2.1 and `induction_check`. Pass to
$\eta=0$ by increasing unions since a finite witness has positive
minimum diameter almost surely. Next iterate the zero-cost case of
§2.1 exactly $k$ times to get (`small_crossing`)
$$
 p(x,r;0,r/16^k)\le B^{-1}(2AB\theta)^{2^k}.
$$

If the open radius-$r$ balls about a finite set $S$ cover $D$, prove
that the chance of a finite connected subcollection with diameter at
least $3r$ using only loops of diameter at most $r/16^k$ is bounded
by $|S|$ times this last bound (`small_anywhere`). A diameter pair
exists on the finite union. Center the crossing at a net point near
its first member.

For bounded $D$, use finite covers for countably many $r\downarrow0$.
At each such $r$ the events decrease in $k$ with probability tending
to zero. Prove simultaneously for every $\epsilon>0$ that some
$\delta,t>0$ work as follows (`cutoff_control`). Every connected
subcollection of diameter at least $\epsilon$, even infinite, contains
a loop with **both** diameter greater than $\delta$ and duration greater
than $t$. Choose $3r<\epsilon$ to get a finite witness. There are only
finitely many loops above the resulting diameter threshold, by applying
deterministic rational cutoffs first. Take half the minimum of their
positive durations or one if there are none. This yields the duration
conclusion of VCL Lemma 4.5 in our intensity range. Deduce almost sure
convergence to zero of the supremal cluster diameter in the soup of
loops of diameter at most $\delta$, and also in the soup of durations
at most $t$, as the respective threshold decreases to zero
(`largest`, `small_loop_limits`). Indeed, apply the simultaneous cutoff
at $\epsilon/2$. Every surviving component has diameter below
$\epsilon/2$, so the supremum is at most $\epsilon/2<\epsilon$.

*Needs:* §§1.1, 2.1, PlanarBrownianLoopSoup §4.1, Mathlib continuity of measure and total boundedness.

**Check.** For $k=2$ the diameter cutoff is $r/256$ and the error
per net point is at most $1/(16B)$. Using the additive cost at every
scale would give no decay in $k$.

## Layer 3: disjoint crossings

### 3.1 Poisson disjoint occurrence for finite witnesses

Let $N$ be a Poisson random measure of σ-finite intensity on a standard
Borel space $Y$. Let $A$ be a measurable upward closed set of measures.
A witness is a finite set of indices whose sum of present Dirac masses
belongs to $A$. Missing entries contribute zero. Show that existence of
$k$ disjoint witnesses (`witnesses`) is measurable and independent of the
listing. If its probability is $p_k$, prove $p_k\le p_1^k$
(`poisson_packing`). Here $p_1$ concerns **finite** witnesses even
when $N$ has infinite mass. Compare vdB (4) for increasing events on a
bounded spatial window. Prove this formulation as follows.

First prove the binary inequality for increasing measurable events on
finitely many independent slots. Each slot is empty with probability
$1-p$ or carries a mark with probability $p\le1/2$. Increasing here means
preserved on filling empty slots. Witness sets force their event by
retaining just those slots. For the last slot write $A_0,B_0$ for the
empty sections and $A_y,B_y$ for the sections with mark $y$.
The disjoint event at $y$ is
$(A_y\mathbin{\square}B_0)\cup(A_0\mathbin{\square}B_y)$ because
at most one witness needs the slot. The intersection contains
$A_0\mathbin{\square}B_0$. Thus the coefficient of the empty disjoint
section in the upper bound is $1-2p\ge0$. Induction from zero slots gives
the bound
$$
 (1-2p)ab+p(cb+ad)
$$
where $a,b$ are the probabilities of the empty sections and $c,d$
the corresponding averages of the filled sections. The product of
the two original probabilities exceeds this by $p^2(c-a)(d-b)\ge0$
(`slot_check`). Take the empty-slot case separately if $p=0$.
Apply the inequality successively to one witness and the increasing
event of having the remaining disjoint witnesses. All tests on slots
are measurable by the finite choice of index sets.

For finite intensity of total mass $\lambda$, superpose $m$ independent
Poisson layers with intensity divided by $m$. Erase each layer with count
at least two. The chance of changing anything is at most
$\lambda^2/(2m)$ by the second factorial moment. The remaining layers
are independent slots, with occupancy $(\lambda/m)e^{-\lambda/m}\le1/2$.
Use occurrence enumeration to read a unique point when present.
Let $m\to\infty$ and transfer by uniqueness of the Poisson law and §1.1.
For σ-finite intensity restrict to increasing measurable finite-mass
sets covering $Y$. Any fixed number of finite witnesses fits in one
restriction.

*Needs:* §§1.1–1.2, Tau Ceti Poisson construction, count laws, enumeration and superposition, Mathlib product integration and monotone convergence.

**Check.** For $A$ the measures charging a fixed set of intensity
$\lambda<\infty$, two disjoint witnesses have probability
$1-e^{-\lambda}(1+\lambda)$, bounded by $(1-e^{-\lambda})^2$.

### 3.2 Exponential tails in bounded domains

Assume $4AB\theta\le1$ and $D$ bounded. For each fixed annulus with
$0<r<R$ prove there exists $0\le q<1$ such that the probability of $k$
disjoint crossings is at most $q^k$ for every $k$ (`crossing_tail`).
Use §3.1 with the following upward closed event on measures. Include
infinite measures. On finite measures $\mu$ ask for some $n\ge1$ such
that under $\mu^{\otimes n}$ the ordered tuples forming a crossing chain
have positive mass. These are Borel tests on tuples, and the masses are
measurable by iterated kernel integration on the space of finite measures.
For a finite sum of Dirac masses this is exactly the crossing criterion,
since repeated use of a loop can be removed. A witness may contain extra
indices. Extract the actual chain before identifying packings.

To get $q<1$, cover the inner circle by finitely many open balls of radius
$s=(R-r)/4$. Every crossing gives an $s$ to $2s$ crossing about some
center. Use §2.2 with $k$ large enough that the union bound for loops
of diameter at most $s/16^k$ is less than $1/2$. Independently forbid
all larger loops in $D$, an event of positive probability by §2.2 of
PlanarBrownianLoopSoup. This works even for thin annuli.

For $\epsilon>0$, prove that the number of full components of diameter
at least $\epsilon$ has an exponential tail (`cluster_tail`). Cover $D$
by $m\ge1$ open balls of radius $s=\epsilon/4$. Each such component
contains a finite chain of diameter greater than $3s$. Hence $k$ components
give at least $\lceil k/m\rceil$ disjoint crossings of one of the $m$
annuli. Use a common upper bound strictly between zero and one for the
individual crossing probabilities. Deduce existence of an exponential
moment of positive order and almost sure finiteness simultaneously for
all positive diameter thresholds, using countably many thresholds for
the latter. Compare SW Lemmas 9.6–9.7.

*Needs:* §§1.2, 2.2, 3.1, PlanarBrownianLoopSoup §2.2, Tau Ceti pointwise finite kernels, Poisson void probabilities and independence, Mathlib geometric series.

## Layer 4: finite approximation

### 4.1 Matching the closed clusters

For bounded $D$ and $4AB\theta\le1$ prove the following on one event of
probability one (`finite_approximation`). For every $\epsilon>0$ there
exist finite sets of indices $S\subseteq W$ with every index of $W$
present, such that every finite $F\supseteq W$ satisfies `Matches`.

- Connectivity on $S$ agrees in the full soup and the restriction to $F$.
- Pair the components meeting $S$ by their common indices in $S$.
  Prove this is a bijection between the two families meeting $S$, with
  Hausdorff distance at most $\epsilon$ between paired closed clusters.
- Every unpaired component on either side has diameter below $\epsilon$.

Take for $S$ all occurrences above the diameter threshold of §2.2.
Start $W$ at $S$ and add a finite chain of present indices for each
connected pair from $S$.
Any component missing $S$ has diameter below $\epsilon$. From a point
of a full component meeting $S$, first consider points on its actual
traces. Follow a finite chain to the first occurrence in $S$. The
preceding part, if nonempty, is a connected subcollection avoiding $S$,
so its diameter is below $\epsilon$ and it meets a trace in $S$.
Pass to the closure by continuity of distance to the finite union.
The restricted component already lies in the full one.

Deduce the assertion simultaneously for every increasing sequence of
finite sets whose union contains all **present** indices (`exhaustion`).
Such a sequence eventually contains $W$ even if it omits every missing
index. Apply this to the combined spatial and diameter cutoffs of
PlanarBrownianLoopSoup §4.1 and to duration cutoffs $T\ge1/n$, $n\ge1$.
For the latter the rooted formula gives
$\Lambda_D(T\ge1/n)\le n|D|/(2\pi)$ by dropping all path restrictions
except the initial point. Thus the mean count is at most
$\theta n|D|/(2\pi)$. Both sequences exhaust the present indices
almost surely by positivity of the diameters and durations.

*Needs:* §§1.1, 2.2, PlanarBrownianLoopSoup §§2.2, 4.1, Mathlib Hausdorff distance.

**Check.** Two large loops joined by one tiny loop can belong to
different components at a finite cutoff. The connecting witnesses in
$W$ prevent precisely this failure.

## Worked examples

**A single crossing in the disk.** In $D=B(0,1)$ take $r=1/4$ and
$R=1/2$ about the origin. Write $\delta=r/256=1/1024$.
Under $4AB\theta\le1$ the chance of no crossing is at least
$$
 \left(1-\frac{1}{16B}\right)
 \exp\left(-\theta\,\mathbb E X^2/(2\delta^2)\right).
$$
Indeed, the first factor bounds failure of a small-loop crossing from
below. For the second, apply the area estimate directly with
$\mathbb E X^2$ to the mean count of larger loops, then use the Poisson
void probability. The extra one in $A$ only enlarges the uniform cost.
Subtract the product from one and raise to the $k$th power to bound the
chance of $k$ disjoint chains.

**Filling can change the limit.** Closed arcs obtained by deleting an
open gap of length $1/n$ from the unit circle converge to the circle
in Hausdorff distance. Each arc has connected complement, while filling
the limiting circle adds the origin at distance one from every arc.

## Scope and ownership

PlanarBrownianLoopSoup owns the loop measure and its individual cutoffs.
Here the graph is on its occurrences. SubcriticalBooleanPercolation
§3.1 treats balls with locally finite centers. Small Brownian loops
have no such local finiteness. BernoulliPercolation treats lattice
bonds. Section 3.1 here concerns Poisson measures and finite witnesses.

The upper bounds for disjoint chains also apply pathwise by domination
if one takes subsets of individual traces before forming chains. The
components may change. The scope ends at closed unions of traces.
Separation of distinct closures, Jordan frontiers, exploration in random
domains and identification with conformal loop ensembles are outside it.

## Exact supplier contracts

### From PlanarBrownianLoopSoup

Use [§1.1](../PlanarBrownianLoopSoup/README.md#11-roots-and-oriented-loops)
for `Loop`, `loop_standardBorel`, `trace`, `compactTrace`, `duration`
and `loop_observables`. A representative is a continuous closed path
of positive duration, so its trace is compact, nonempty and path
connected. Section 2.1 gives the planar unit bridge law `noiseLaw`.
Section 2.2 supplies `Λ`, `loop_restrict`, `loop_mass`,
`diameter_moment` and `mass_large`. The last bound uses the second
moment of `X` under `noiseLaw` for diameters at least the threshold.
Section 4.1 gives
`soup_exists`, `soup_enumeration`, positive diameters and finite
cutoffs. Section 4.2 gives restriction to deterministic open subsets.

### From Tau Ceti

- Use `MeasureTheory.Measure.isPoissonRandomMeasure_poissonLaw`,
  `TauCeti.Probability.isPoissonRandomMeasure_finsetSum` and
  `TauCeti.Probability.IsPoissonRandomMeasure.hasLaw_poissonLaw`
  for existence, independent superposition and uniqueness.
- In the last namespace use `isProbabilityMeasure` for the underlying
  law. Use `hasLaw` and `ae_lt_top` for counts on sets of finite
  intensity, `ae_isIntegerValued` for σ-finite intensity on standard Borel spaces,
  `restrict` and `indepFun_restrict` for disjoint measurable mark sets.
  Use `AEMeasurable.exists_ae_occurrence_enumeration_of_cover` with
  a countable measurable cover of almost surely finite counts.
- `ProbabilityTheory.Kernel.isSFiniteKernel_of_isFiniteMeasure` applies
  to the kernel taking each finite measure to itself. No uniform bound
  on the masses is needed.

### From Mathlib

Use `Relation.ReflTransGen`, countable unions of measurable sets,
independence on product spaces, integration against kernels, the Poisson
count formula, `Metric.ediam_closure`, `Filter.eventually_all_finite` and
`Metric.hausdorffDist_le_of_infDist` on nonempty compact sets.

## References

- **SW.** Scott Sheffield and Wendelin Werner, [*Conformal loop ensembles:
  the Markovian characterization and the loop-soup construction*,
  arXiv:1006.2374v3](https://arxiv.org/pdf/1006.2374v3#page=75),
  §9, Lemmas 9.6–9.7. They prove the crossing tail and local finiteness
  in their subcritical regime using the simple-loop convention of §9.
  Here the small-intensity proof works directly on Brownian traces.
- **VCL.** Tim van de Brug, Federico Camia and Marcin Lis,
  [*Random walk loop soups and conformal loop ensembles*,
  arXiv:1407.4295v2](https://arxiv.org/pdf/1407.4295v2#page=11),
  Lemma 4.5. Their proof of the duration cutoff uses disjoint crossings.
  Our bound on small diameters supplies it before the packing inequality.
- **vdB.** J. van den Berg, [*A note on disjoint-occurrence inequalities
  for marked Poisson point processes*](https://ir.cwi.nl/pub/2208/2208D.pdf#page=3),
  J. Appl. Probab. 33 (1996), 420–426, (4) on p. 422.
- For the Bernoulli case compare
  [`bernoulliProdMeasure_real_disjointOccurFin_le`](https://github.com/google-deepmind/formal-papers/blob/ce7ab6fe9c8e606bdec99ea134547840b595cc10/PaperLib/Probability/Percolation/DisjointOccurrence.lean#L742)
  and
  [`setBernoulli_real_finiteDisjointOccurrence_le_prod`](https://github.com/random-fields/percolation/blob/a230d96c918276b74a5faf3e90a35396449cf62a/Percolation/Bernoulli/BK.lean#L1086).
  Both work with open-coordinate witnesses.
