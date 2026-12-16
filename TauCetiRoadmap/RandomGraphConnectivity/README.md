# Roadmap: the random graph process and connectivity

**Summary.** Give every possible edge on a finite vertex set an independent
uniform arrival time in $[0,1]$. At time $p$ keep all edges that have arrived.
On $n$ vertices this gives the binomial graph $G(n,p)$. Taking the first $m$
edges gives the uniform graph $G(n,m)$ with exactly $m$ edges for
$0\le m\le\binom n2$.

Prove that with probability tending to one **the last isolated vertex
disappears at the exact instant the graph becomes connected**. Equivalently,
with that probability, at every step of the random ordering of the edges,
having no isolated vertices is equivalent to connectivity. The quantitative
input controls all times after $a\log n/n$ for each fixed $a>1/2$. Throughout
this interval all vertices of positive degree belong to a single component
whenever there are any, with probability tending to one.

For $c\in\mathbb R$, prove that the probability of connectivity tends to
$\exp(-e^{-c})$ in each of two regimes, $np_n-\log n\to c$ for the binomial
graph and $2m_n/n-\log n\to c$ for the uniform graph. In particular, if
$T_n$ is the first time of connectivity, $nT_n-\log n$ has the standard
Gumbel limit. For the binomial model the probability tends to zero and one
respectively when the centered parameter tends to minus and plus infinity.

Mathlib supplies simple graphs and their binomial law. Tau Ceti's Bernoulli
coupling and finite edge independence supply the probability space and the
cut calculations. RandomGraphs supplies the isolated-vertex statistic and
NormalAndPoissonApproximationForDependentSums its total variation estimate.
Layer 1 relates clocks, ranks and hitting times. Layer 2 bounds disconnected
pieces over a whole time interval. Layer 3 derives the hitting-time theorem
and the binomial window. Layer 4 transfers the window to a fixed edge count.

## Conventions

- Use `SimpleGraph V` on any finite vertex type for finite identities and bounds,
  with $n=|V|$, $N=\binom n2$. Use `Fin n` for limits. For an edge time
  $p$ use `unitInterval` and write $G(n,p)$ for
  `SimpleGraph.binomialRandom V p` on that vertex type. A parameter $m$ in $G(n,m)$
  is a natural number of edges. Limits concern probabilities for each $n$.
  There is no coupling between different orders.
- The threshold is closed, including all ties. At a fixed parameter this
  gives the same law as the strict threshold used in the Bernoulli coupling.
  Distinguish the two processes at a random arrival time.
- Connectivity means `SimpleGraph.Connected`. The singleton graph is
  connected and its vertex is isolated. The empty graph on no vertices is
  disconnected and has no isolated vertices. Equivalences involving the
  absence of isolates and connectivity below require $n\ge2$.
- Use `isolatedCount` from RandomGraphs §11.3. Denote it by $X(G)$.
  `logTime a b n` projects $(a\log n+b)/n$ onto $[0,1]$. Division is
  real, $\log 0=0$ and division by zero gives zero. The relevant positive
  parameters are eventually unclipped. Empty products and zeroth powers
  are one.

## Layer 1. Independent edge clocks

### 1.1 Marginals and transitions

Define `clocks V` by `Measure.infinitePi` of uniform unit interval
measures on `Sym2 V`. The diagonal coordinates are ignored. Define
$G_t=$ `atTime U t` by `SimpleGraph.fromEdgeSet` on the pairs with
$U_e\le t$. Prove joint measurability in $(U,t)$, monotonicity in $t$,
the adjacency criterion and `law_atTime`, the native binomial law at
each $t$. Identify $G_1$ with the complete graph everywhere and $G_0$
with the edgeless graph almost surely. Show invariance in law under
permutations of all eligible pairs, acting on the clocks.
Define the clipped times `logTime` of the conventions for use in all
three subsequent layers.

For $0\le s\le t\le1$, $s<1$, put $q=(t-s)/(1-s)\in[0,1]$. For every
fixed graph $F$ and every set $A$ of graphs prove `two_times`,

$$
 \Pr(G_s=F,\ G_t\in A)
 =\Pr(G_s=F)\Pr(F\cup H\in A),\qquad H\sim G(n,q).
$$

At $s=1$ the pair of graphs is deterministic. Prove `history_transition`
by intersecting $\{G_s=F\}$ on both sides with any finite collection of
prescribed snapshots at times at most $s$. On the right this changes
only the first factor. The transition thus gives the finite-dimensional laws.

**Route.** Finite edge indicators read measurable comparisons. For a fixed
$t$ remove the null union of coordinate equalities and apply the uniform
threshold coupling followed by the edge-set construction. Factor a
prescribed history over the coordinates. Each absent edge at $s$ has
only the constraint $U_e>s$, and the proportion of this interval up
to $t$ is $q$. Sum over the terminal graphs in $A$. This proves the
identity even when the prescribed history is impossible. Compare [C],
the coupling following Definition 4.7 on p. 78.

*Needs:* Mathlib `Measure.infinitePi`, `unitInterval.volume_apply`,
`SimpleGraph.binomialRandom_eq_map`, `SimpleGraph.measurable_fromEdgeSet`;
Tau Ceti `ProbabilityTheory.map_infinitePi_volume_eq_setBernoulli`.

**Checks.** With two vertices, $s=1/3$ and $t=1/2$, the probability
of going from no edge to one is $1/6$, and the conditional probability
is $1/4$. For $s=t<1$ the transition changes nothing. A zero clock
at the only eligible pair puts that edge in $G_0$.

### 1.2 Edge ranks and uniform samples

In `atStep U m` include an eligible pair if the number of eligible pairs
with strictly smaller clock is less than $m$. Let $H_m$ denote this graph.
Prove measurability, monotonicity, $H_0=\bot$ and $H_m=\top$ for $m\ge N$.
Prove the following on a common event of probability one.

- All eligible marks are distinct and in $(0,1)$. Each step up to $N$
  adds exactly one edge.
- `rank_coupling` gives $H_{|E(G_t)|}=G_t$ at **every** $t$.
  Conversely `full_range` gives $|E(H_m)|=m$ and $H_m=G_t$ for some
  $t$ for each $m\le N$.

Prove `prefix_mass` for any ordered list of $m$ distinct eligible edges.
The probability that the first $m$ steps add exactly those edges, in
order, is $(N-m)!/N!$. Eligibility and distinctness imply $m\le N$.
Derive `law_atStep`, assigning probability $1/\binom Nm$ to each graph
with $m$ edges and zero to all others. Given the prefix of length $m<N$,
the next edge is uniform on the remaining pairs.

**Route.** The product measure has no coordinate ties, by integrating
one of two coordinates at fixed value of the other. The finite permutation
action of §1.1 identifies all strict order probabilities. They sum to one.
Count the orders with the prescribed prefix or prescribed unordered
initial segment. On the strict event use the ordered clock itself for
$t$ when $m>0$ and take $t=0$ when $m=0$.

*Needs:* §1.1; Mathlib `Sym2.card_diagSet_compl`, finite permutation counting
and product integration.

**Checks.** On three vertices each of the three two-edge graphs has
probability $1/3$ and each ordered two-edge prefix has probability $1/6$.
If all eligible marks agree on three vertices then $H_1$ already contains
three edges. The almost sure qualification on the cardinality matters.

### 1.3 First arrival of an increasing property

For an increasing graph property $P$ let `arrival P U` be the infimum
in $[0,1]$ of all $t$ with $P(G_t)$. Its value on the empty set of times
is one. Assuming $P(\top)$, prove `arrival_spec`, measurability and
$\{\mathrm{arrival}(P)\le t\}=\{P(G_t)\}$ for every $t$. Show that
for two such properties the two arrival times are equal iff the
properties agree at every time. Almost surely this is also equivalent to
agreement at every natural-number step.

**Route.** Adjoin 0 and 1 to the finite set of eligible clock values.
The graph is constant from each distinct value up to but excluding the
next. Minimize over the finite nonempty list of successful values.
The sublevel event is now a measurable snapshot event. Compare the
resulting closed upper intervals and apply §1.2.

*Needs:* §§1.1–1.2; Mathlib finite minima, order topology on the unit interval.

**Check.** With two vertices and a single edge arriving at $1/2$,
connectivity holds at its infimum. Using a strict threshold would lose
the implication from arrival by $1/2$ to connectivity at $1/2$.

## Layer 2. Components throughout the late process

### 2.1 Connected sets separated by a cut

Write `singleBlock G` if every two vertices in `G.support` are reachable
from one another. Equivalently at most one component contains an edge.
For $n\ge2$, connectivity implies $X=0$, and `singleBlock` together
with $X=0$ implies connectivity. Prove these facts, including the
equivalence of $X=0$ with full support.

For every nonempty $A\subseteq V$ of size $k$, prove `component_mass`,

$$
 \Pr(A\text{ is the support of a component})
 = (1-p)^{k(n-k)} \Pr(G(A,p)\text{ is connected}).
$$

Prove `fail_singleBlock_le`, bounding the probability that
`singleBlock` fails by `cutSum n p`,

$$
 D(n,p) = \sum_{k=2}^{\lfloor n/2\rfloor}
 \binom nk \binom{\binom k2}{k-1}p^{k-1}(1-p)^{k(n-k)}.
$$

**Route.** A nonempty set is a component exactly when it induces a
connected graph and the cut is empty. Paths from a vertex of the
component cannot leave it. The cut and internal coordinates are disjoint.
Use the restriction law and independence, including $A=V$.
If two components contain edges, the smaller has size between 2 and
$n/2$. A connected graph on $k$ vertices contains a spanning tree,
hence some $k-1$ distinct internal edges. Union bound over those sets of
edges, then over $A$. This version of [C], Lemma 5.3, uses a count of
edge sets in place of enumerating spanning trees.

*Needs:* RandomGraphs §11.3 for `isolatedCount`; Mathlib
`SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph.IsTree.ncard_edgeSet_add_one`,
`Finset.card_powersetCard`; Tau Ceti `SimpleGraph.binomialRandom_map_comap`,
`SimpleGraph.iIndepFun_mem_edgeSet_binomialRandom`,
`SimpleGraph.binomialRandom_real_setOf_subset_and_disjoint_edgeSet`.

**Checks.** For $k=1$ the component mass is $(1-p)^{n-1}$. On four
vertices failure means a perfect matching with no other edges, of
probability $3p^2(1-p)^4$. The sum gives $6p(1-p)^4$ because it allows
the complementary pair to be isolated and can count both components.

### 2.2 Birth of an isolated pair

For distinct $x,y$ and fixed $s$ define `pairBirth s x y` by requiring
$U_{xy}>s$ and $U_{xy}<U_{xz},U_{yz}$ for all $z\notin\{x,y\}$.
Prove symmetry, measurability and `pairBirth_mass`,

$$
 \Pr(\mathrm{pairBirth}(s,x,y)) = \frac{(1-s)^{2n-3}}{2n-3}.
$$

For $n\ge2$ prove measurability of failure at some time in $[s,1]$
and the simultaneous bound `fail_later_le`,

$$
 \Pr(\exists t\in[s,1],\ \neg\mathrm{singleBlock}(G_t))
 \le D(n,s)+\binom n2\frac{(1-s)^{2n-3}}{2n-3}.
$$

**Route.** The $2n-3$ eligible clocks incident to $x$ or $y$ all exceed
$s$ with probability $(1-s)^{2n-3}$. Up to null ties, symmetry divides
this mass equally among their possible minima. No division by a
conditioning probability is needed. It suffices to test $s$ and the
finitely many clock times greater than $s$ for failure. If the property
first fails after $s$ on the strict-order event, the offending new edge
has two previously isolated endpoints. Indeed, adding an edge meeting
the old support preserves the property. That edge satisfies `pairBirth`.
Apply §2.1 and the union bound. This replaces the argument at a random
time in [C], proof of Theorem 5.2, with a bound on all future times.

*Needs:* §§1.1–1.2, 2.1; Mathlib finite unions and measure subadditivity.

**Checks.** For two vertices the pair event has probability $1-s$.
For three it has probability $(1-s)^3/3$. In the order $12,34,13$ on
four vertices, the property holds after step one, fails after step two and
holds after step three. Monotonicity of the property would give a false
shortcut from a deterministic snapshot to the hitting time.

### 2.3 From a deterministic fraction to the end of the process

For each real $a>1/2$ put $s_n=$ `logTime a 0 n`. Prove
`cutSum_tendsto_zero`, $D(n,s_n)\to0$, and `singleBlock_late`,

$$
 \Pr(\forall t\in[s_n,1],\ \mathrm{singleBlock}(G_t))\longrightarrow 1.
$$

**Route.** Eventually $s_n=a\log n/n$ and $L=ns_n\ge1$. Bound
$\binom br\le(eb/r)^r$ for $1\le r\le b$ by
$\binom br\le b^r/r!$ and $r^r/r!\le e^r$.
For $2\le k\le n/2$ apply this twice, using
$\binom k2/(k-1)=k/2$. With $1-s_n\le e^{-s_n}$ the summand is at most

$$
 (en/k)^k(ek/2)^{k-1}s_n^{k-1} e^{-s_n k(n-k)}
 \le n\big(e^2 L n^{-a(1-k/n)}\big)^k.
$$

Choose $0<\delta<1/2$ with $a(1-\delta)>1/2$. Up to $\delta n$
sum the geometric bound from $k=2$ with ratio
$r=e^2 L n^{-a(1-\delta)}$, obtaining $nr^2/(1-r)\to0$.
Above $\delta n$ the ratio $e^2 L n^{-a/2}$ is eventually at most
$1/2$, so the remaining sum vanishes. The extra term in §2.2 is
$O(n^{1-2a})$, using $e^{3s_n}=O(1)$. This gives the full range of
fractions asserted here. [C], Lemma 5.3 and (5.1), use the particular
starting fraction $2/3$ and an upper time $2\log n/n$.

*Needs:* §§1.1, 2.1–2.2; Mathlib `Nat.choose_le_pow_div`,
`Real.pow_div_factorial_le_exp`, `Real.add_one_le_exp`, geometric series
and logarithms dominated by positive powers.

## Layer 3. The last isolated vertex

### 3.1 Isolated vertices in and below the window

Let $X_n=X(G(n,p_n))$. Prove `isolates_window`. For any sequence in
$[0,1]$ with $np_n-\log n\to c\in\mathbb R$ and every fixed
$j\in\mathbb N$,

$$
 \Pr(X_n=j)\to \exp(-e^{-c})\frac{(e^{-c})^j}{j!}.
$$

For $a<1$ and $p_n=$ `logTime a 0 n`, prove
$\Pr(X_n>0)\to1$ (`has_isolates`).

**Route.** Apply the finite total variation bound in NormalAndPoissonApproximationForDependentSums §5.2, to
$\lambda_n=n(1-p_n)^{n-1}$. In the window, $np_n^2\to0$.
Taking logarithms gives $\log\lambda_n\to-c$ by
$|\log(1-p)+p|\le 2p^2$ for $0\le p\le1/2$ (integrate
$t/(1-t)$). The error bound is $O((\log n)/n)$.
For $0<a<1$, $\lambda_n\sim n^{1-a}$ diverges and the same bound
is $O((1+\log n)n^{-a})=o(1)$. Use the mass of the approximating
law at the point $j=0$, namely $e^{-\lambda_n}$, which tends to zero
in this regime. For $a\le0$ every vertex is isolated. Compare [C],
Proposition 5.1, pp. 82–83.

*Needs:* §1.1 for the time convention; RandomGraphs §11.3;
NormalAndPoissonApproximationForDependentSums §5.2;
Mathlib `MeasureTheory.tvDist`, `ProbabilityTheory.poissonMeasure_real_singleton`,
real logarithm and exponential estimates.

**Check.** At $c=0$ both the zero and one masses tend to $e^{-1}$.
At $c=\log 2$ the zero mass tends to $e^{-1/2}$. Reversing the sign
of the centering constant would give $e^{-2}$.

### 3.2 Hitting-time identity

Prove `simultaneous_arrival` under the clock law,

$$
 \Pr\big(\mathrm{arrival}(\mathrm{Connected})=
           \mathrm{arrival}(X=0)\big)\to1.
$$

Also prove `simultaneous_steps`,

$$
 \Pr\big(\forall m\in\mathbb N,\ H_m\text{ is connected}
                 \ \Longleftrightarrow\ X(H_m)=0\big)\to1.
$$

In both versions the probability concerns a single event for each $n$.
This is the $k=1$ case of [B], Theorem 7.4, and [C], Theorem 5.2.

**Route.** For $n\ge2$ both predicates are increasing and hold on
the complete graph. Take $a=3/4$. By §§1.1 and 3.1 there are isolates
at $s_n$ with high probability. They preclude connectivity up to that
time. By §2.3, from that time onwards the two tests agree with high
probability by §2.1. Intersect these events and use §1.3. In particular,
a pointwise estimate evaluated at a random parameter is unnecessary.

*Needs:* §§1.1–1.3, 2.1, 2.3, 3.1; Mathlib `SimpleGraph.Connected.mono`.

**Checks.** With three vertices both tests first hold at step two.
With four vertices the tests disagree somewhere exactly when the
second edge is disjoint from the first, with probability $1/5$.
That discrepancy disappears at step three. Agreement at the final
graph alone has probability one.

### 3.3 Connectivity probabilities and the limit of the time

For $np_n-\log n\to c\in\mathbb R$ prove `connected_window`,

$$
 \Pr(G(n,p_n)\text{ is connected})\to F(c)=\exp(-e^{-c}).
$$

For the centered parameter tending to $-\infty$ or $+\infty$ prove
the limits 0 or 1 respectively (`connected_zero_one`). For every real $x$,
prove `arrival_cdf`, $\Pr(n T_n-\log n\le x)\to F(x)$ for the
connectivity time $T_n$. This is convergence in distribution since
$F$ is continuous. See [B], Theorem 7.3, (7.5), and [C], Theorem 8.6
for the exact centered sequence.

**Route.** The gap between the probabilities of no isolated vertices and
connectivity at any fixed $p$ is bounded uniformly in $p$ by the
probability of unequal arrival times by §§1.1 and 1.3. Apply §3.1 at zero.
Compare $p_n$ in the two outer regimes with `logTime 1 x n` for each
fixed $x$, then send $x$ to the corresponding infinity. For the time
law use §1.3 at that same threshold once $n>0$ and clipping is inactive.

*Needs:* §§1.1, 1.3, 3.1–3.2; Mathlib monotone comparison of limits.

## Layer 4. Sampling a fixed number of edges

### 4.1 A transfer inequality and concentration

For every increasing set $A$ of graphs on $n$ vertices, every
$m\in\mathbb N$ and $p,q\in[0,1]$ prove `sandwich`, writing
$M_t=|E(G_t)|$,

$$
 \Pr(G_p\in A)-\Pr(M_p>m)\le\Pr(H_m\in A)
 \le\Pr(G_q\in A)+\Pr(M_q<m).
$$

No ordering of $p,q$ is required. For each fixed real $b$ prove
`edgeCount_window` at $p_n=$ `logTime 1 b n`. The quantity
$2M_{p_n}/n-\log n$ converges in probability to $b$.

**Route.** The two set inclusions follow from rank coupling and
monotonicity in the step. Apply §1.1 to identify the marginals.
For concentration sum the independent indicators on the $N$ eligible
pairs. The mean is $Np_n$ and variance $Np_n(1-p_n)$.
The centered scaled mean is $b-(\log n+b)/n$ eventually and the
scaled variance is $O((\log n)/n)$. Apply Chebyshev.

*Needs:* §§1.1–1.2 for the clock and time definitions;
Tau Ceti `SimpleGraph.iIndepFun_mem_edgeSet_binomialRandom`;
Mathlib `ProbabilityTheory.IndepFun.variance_sum`,
`ProbabilityTheory.meas_ge_le_variance_div_sq`.

**Check.** For $n=3,m=1$ and $A$ the graphs containing a specified
edge the middle term is $1/3$. Taking $p=1$ gives lower bound zero
and $q=0$ gives upper bound one. Omitting either error term fails.

### 4.2 Uniform graph connectivity

For any natural sequence $m_n$ with $2m_n/n-\log n\to c\in\mathbb R$
prove `connected_window_steps`,

$$
 \Pr(H_{m_n}\text{ is connected})\to F(c).
$$

The hypothesis implies $m_n\le\binom n2$ eventually. Thus this gives
[B], Theorem 7.3, (7.4), with the uniform law of §1.2.

**Route.** Apply §4.1 to connectivity at the two times
`logTime 1 (c - ε) n` and `logTime 1 (c + ε) n` for fixed $\varepsilon>0$.
The errors tend to zero by concentration with tolerance $\varepsilon/2$,
since the centered deterministic count is eventually within
$\varepsilon/2$ of $c$. Apply §3.3 and let $\varepsilon$ decrease to zero.

*Needs:* §§1.2, 3.3, 4.1; Mathlib `SimpleGraph.Connected.mono` and continuity
of the exponential.

## Scope and ownership

This roadmap owns the graph process on independent clocks, its ranked
edge order and hitting times, the uniform graph law realized at fixed
steps, the cut and pair estimates for all late times, and the two
connectivity windows. It treats simple undirected graphs. Higher vertex
connectivity, Hamiltonicity and results about the critical component
window around $1/n$ are outside the scope.

- BernoulliPercolation §2.1 supplies the general monotone coupling in
  the library. Here the closed clock process includes a simultaneous
  rank description and a measurable first-arrival operation.
- RandomGraphs §0.2 concerns prescribed patterns and restriction.
  Its §8.2 includes dense graph consequences of extension properties.
  The window here has vanishing edge density. Its §11.3 defines the
  statistic used here for a different sampling application.
- BranchingProcessesAndRandomGraphs §§2.1–4.2 treats component tails,
  the logarithmic subcritical maximum and the supercritical giant at
  fixed mean parameter. The present cut estimate uses no comparison
  with a branching process.
- NormalAndPoissonApproximationForDependentSums §5.2 owns the quantitative
  approximation of isolates. We take its bound as input.
- [T] proves the outer connectivity thresholds using independent coins
  and finite sums. Here the same outer limits follow from the window and
  monotonicity on the native graph measure. To compare the models, the
  coin labelled by an unordered pair has the corresponding edge
  indicator as its coordinate. Independence and the common Bernoulli
  marginals identify their joint law, so pushing forward to the graph
  gives equal probabilities. No external code is required.
- [M] treats the binomial distribution of the number of edges.
  The concentration argument only uses first and second moments of
  the indicators. It introduces no separate edge-count distribution.

## Exact supplier contracts

### From RandomGraphs

§11.3 defines `isolatedCount` as the cardinality of the filter on the
full vertex finset by $\forall y,\neg G.\mathrm{Adj}(x,y)$.
The prototype uses the same body, with noncomputability scoped to
the section. No graphon or first-order limit is assumed.

### From NormalAndPoissonApproximationForDependentSums

§5.2, `tvDist_isolatedCount_le`, for all $n,p$, bounds the full variation
distance between the law of $X$ and Poisson($\lambda$) by
$2(1-e^{-\lambda})((1-p)^{n-1}+(n-1)p(1-p)^{n-2})$, where
$\lambda=n(1-p)^{n-1}$. The powers have natural exponents. We use it
for $n\ge2$ and for singleton events. Full variation dominates the
absolute difference of any one event probability.

### From Tau Ceti

- `ProbabilityTheory.map_infinitePi_volume_eq_setBernoulli` gives the
  strict threshold coupling of BernoulliPercolation §2.1 for any
  eligible set. Apply it to the complement of the diagonal.
- `SimpleGraph.binomialRandom_map_comap` restricts the native measure
  along an injection, in particular the inclusion of a finite subset.
  `SimpleGraph.iIndepFun_mem_edgeSet_binomialRandom` gives independence
  of all indicators. `SimpleGraph.binomialRandom_real_setOf_subset_and_disjoint_edgeSet`
  gives the product of specified present and absent edge probabilities
  on disjoint finite off-diagonal sets.

### From Mathlib

Use `SimpleGraph.fromEdgeSet`, `SimpleGraph.binomialRandom_eq_map` for
a countable carrier, `Sym2.card_diagSet_compl` for the eligible count,
and the connected component supports. A finite connected graph admits
a spanning tree with one fewer edge than vertices by
`SimpleGraph.Connected.exists_isTree_le` and
`SimpleGraph.IsTree.ncard_edgeSet_add_one`. Use the probability and
asymptotic inequalities listed at their points of use.

## References

- [B] Béla Bollobás, [Random Graphs](https://doi.org/10.1017/CBO9780511814068),
  second edition, 2001. Theorems 7.3 and 7.4, pp. 164 and 166.
- [C] Nicolas Curien, [A random walk among random graphs](https://arxiv.org/abs/2412.19752v1),
  Definition 4.7 and following coupling, p. 78, Proposition 5.1, Theorem 5.2,
  Lemma 5.3 and (5.1), pp. 82–85, and Theorem 8.6, p. 123.
- [T] Juan Pablo Traverso Gianini, [Random graph thresholds](https://github.com/jtraverso/random-graph-thresholds/tree/86325fa/PseudorandomLib/RandomGraphs),
  revision `86325fa`, `Connectivity.lean`, `connected_of_log_add`, and
  `Isolated.lean`, `not_connected_of_log_sub`.
- [M] [Mathlib binomial graph edge counts](https://github.com/leanprover-community/mathlib4/blob/efac131e2a6e814f5b17ff660635b2330090675b/Mathlib/Probability/Combinatorics/BinomialRandomGraph/Defs.lean),
  revision `efac131e2`, `SimpleGraph.map_ncard_edgeSet_binomialRandom`.
