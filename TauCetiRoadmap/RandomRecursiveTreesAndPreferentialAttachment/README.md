# Roadmap: Random recursive trees and preferential attachment

**Summary.** Grow a tree from the edge joining vertices 0 and 1, rooted at 0.
Give the root weight $\theta+\alpha$ and vertex 1 weight $1-\alpha$, where
$0\le\alpha<1$ and $\theta>-\alpha$. At each step choose a parent in
proportion to weight, add $\alpha$ to its weight and give its new child
weight $1-\alpha$. This includes uniform attachment at $(0,1)$ and attachment
proportional to graph degree at $(1/2,0)$.

Prove that deleting the root gives the two-parameter Chinese restaurant
process on birth labels. Branch proportions converge almost surely in
$\ell^1$, with GEM law in order of appearance and Poisson–Dirichlet law in
decreasing order, both at parameters $(\alpha,\theta)$. For uniform attachment
construct uniform permutations whose cycles are exactly these branches.
Embed the entire growing tree in independent birth processes. The genealogy
and the successive holding times are independent.

With $n$ edges and $\beta=1-\alpha$, prove almost sure convergence in
total variation of the empirical out-degree distribution, to a geometric
law for uniform attachment and a shifted Yule–Simon law for degree
attachment. For $\alpha>0$, all out-degrees divided by $n^\alpha$ converge
almost surely, uniformly in the vertex label, to distinct positive limits
tending to zero. A unique vertex eventually leads. For $\alpha=0$, the
maximum divided by $\log n$ tends almost surely to $\max(\theta,1/\log 2)$.
The depth of the latest vertex and that of a uniformly sampled vertex each
satisfy a central limit theorem with centering $\beta\log n$ and scale
$\sqrt{\beta\log n}$. The height divided by $\log n$ tends almost surely
to the unique $c>\beta$ solving $c\log(c/\beta)=c+\alpha$.

ExchangeablePartitions supplies the restaurant law and its two frequency
limits. Tau Ceti's renewal theory counts births, and BranchingRandomWalks
supplies the speed of the earliest birth in a generation. Layer 1 builds
the growth law. Layer 2 projects it to partitions and permutations. Layer 3
embeds it in continuous time. Layer 4 treats degrees and Layer 5 treats
depths, using the embedding for the extreme values.

## Conventions

- Use the parameters above throughout, except where a lemma specifies
  its own range. All logarithms are natural. Limits indexed by $n$ are at
  infinity. An almost sure assertion about the discrete trees uses one
  growth history for all sizes.
- $T_n$ has labels $0,\ldots,n$ in birth order. Include the singleton
  $T_0$. The first edge is forced, even when $\theta\le0$. Write $d_i(n)$
  for the number of children of vertex $i$, extended by zero before birth.
  Depth counts edges to the root. Graph degree counts both children and
  the edge to a parent, if present.
- Use countable products with their coordinate σ-algebras. All maps of
  histories, partitions and clocks below are to be proved measurable.
  Natural-number counts have discrete measurable spaces. Write
  $\operatorname{Exp}(r)$ for the exponential law of **rate** $r>0$.
- [Suggested.lean](Suggested.lean) gives proposed interfaces. The
  specification here also covers the intermediate steps of the routes.

## Layer 1: Growth on birth labels

### 1.1 Histories and trees

Let `History` be the product of $\{0,\ldots,k\}$ over $k\ge0$. Fix the
parent of 0 to be 0 and give $k+1$ parent $h_k$. Form the undirected
simple graph `tree` on the labels through $n$ from this relation. Prove
(`tree_spec`) it is a tree, with degree $d_i(n)+\mathbf1_{i>0}$ at $i$
and distance to 0 equal to `depth`, the number of nonzero labels among
the first $i$ iterates starting with the zeroth iterate at $i$.

Iterating the parent strictly decreases positive labels, giving paths to 0.
A largest label on a cycle would have two smaller neighbours. The path to
the root therefore realizes distance. Recover the whole length-$n$ prefix
by taking the unique smaller neighbour of each positive label. All these
finite observations depend only on this prefix.

*Needs:* Mathlib `SimpleGraph.fromRel`, `SimpleGraph.IsTree`, `SimpleGraph.dist`, finite products.

**Check.** At $n=0$ the root has degree and depth zero. Counting the
artificial parent of 0 as a child would change the degree.

### 1.2 The path law and its specializations

For $n\ge1$ put
$$
 w_0(n)=\theta+\alpha d_0(n),\qquad
 w_i(n)=\beta+\alpha d_i(n)\quad(1\le i\le n).
$$
All weights are positive and their sum is $n+\theta$ since $\sum_i d_i(n)=n$.
Write $[h]_n$ for the cylinder fixing the first $n$ entries. Prove
(`growth_existsUnique`) that there is a unique probability $\mu$ with
`FollowsGrowth`, i.e.
$$
 \mu([h]_{n+1})=\mu([h]_n)\,
 \begin{cases}
 1 & n=0,\\
 w_{h_n}(n)/(n+\theta) & n\ge1 .
 \end{cases}
$$
Partition $[0,1)$ in label order by these probabilities. Read independent
uniforms successively, one per step, and use induction on the prefix
length. For uniqueness use the generating cylinders, including the empty
set for incompatible intersections.

Prove (`uniform_stem`) that at $(0,1)$ each prefix has probability $1/n!$.
For any $\delta>-1$ take $\alpha=1/(2+\delta)$,
$\theta=\delta/(2+\delta)$. Prove (`affine_degree`) that at every $n\ge1$
the probability for label $i$ is
$$
 \frac{\deg_{T_n}(i)+\delta}{2n+(n+1)\delta}.
$$
These include [C] Definitions 10.1 and 13.1. The plane-oriented rule
in [D] §§1.3.1–1.3.2, pp. 13–14 gives another specialization. Forgetting
the insertion slot, each vertex has $d_i(n)+1$ choices, giving
$(\alpha,\theta)=(1/2,1/2)$. For both examples the general weight formula
is verified directly.

*Needs:* §1.1; Mathlib `Measure.infinitePi`, uniform interval measure, uniqueness on generating π-systems.

**Checks.** At $n=1$, the probability of attaching to 0 is $1/2$ for
degree attachment and $2/3$ for the plane-oriented rule. At
$(1/2,-1/4)$ it is $1/3$. Replacing the forced first step by the
weight ratio at $n=0$ would give $0/0$ in the degree model.

## Layer 2: Branches of the root

### 2.1 The restaurant projection

Give partition label $i$ to tree vertex $i+1$. Stop each positive
ancestral line at its last positive vertex. The kernel of this map gives
a single partition `branches` of $\mathbb N$. Prove (`branch_components`)
that its restriction to the first $n$ labels is the component relation of
$T_n$ with 0 deleted, using `comap Fin.succ`. An edge away from 0 preserves
the stopped ancestor, and every vertex can reach that ancestor.

Each block $B$ of size $m$ has $m-1$ internal edges and is closed under
taking children in $T_n$. Prove (`branch_weight`) that its total weight is
$m\beta+(m-1)\alpha=m-\alpha$. With $k$ blocks the root has weight
$\theta+k\alpha$. Consequently, for $n\ge1$,
$$
 P(\text{join }B\mid\text{prefix})=\frac{m-\alpha}{n+\theta},\qquad
 P(\text{new block}\mid\text{prefix})=\frac{\theta+k\alpha}{n+\theta}.
$$
Sum over the finitely many prefixes inducing the given restriction.
Include probability zero for incompatible extensions and one for the
first customer. Prove (`branches_law`) the resulting joint cylinder
identities `FollowsSeating`. This computes the projection for the full
parameter range. For uniform attachment see [C] §10.1.1.
For $\alpha>0$ the two tree parameters of [KP], pp. 118–120 are
$A=\beta/\alpha$ and $B=\theta/\alpha$. Their nonroot and root
weights are $d+A$ and $d+B$ respectively. Proposition 3 treats
$A,B>0$ and Remark 11 describes the extension to $B>-1$. The
forced edge and the cylinder argument here cover $B\le0$ as well
as the separate case $\alpha=0$.

*Needs:* §§1.1–1.2; ExchangeablePartitions §1.1, §3.1; Mathlib finite graph reachability.

**Check.** With two customers in one block at $(1/2,0)$, the chance
of joining it is $3/4$. Counting the edge to the root as internal
would give $1$.

### 2.2 Permutations coupled across sizes

Start with the empty permutation. At step $n$ extend the permutation on
$0,\ldots,n-1$ by fixing $n$. If $h_n=0$, leave that singleton in place.
Otherwise insert $n$ immediately **after** $h_n-1$, by precomposing the
extension with the transposition of $h_n-1$ and $n$.

Prove (`cycles_spec`) this gives a bijection of length-$n$ prefixes with
permutations of $n$ labels at every $n$, preserving exactly the blocks
of §2.1 as cycles including fixed points. Indeed the predecessor of the
largest label distinguishes a singleton from every possible insertion.
Splice it out and continue by induction. At $(0,1)$ prove that each
permutation has mass $1/n!$ (`cycles_uniform`). Compare [D] §6.1.1,
pp. 239–240 and [C] §10.1.1. The insertion convention here fixes a
particular coupling, including the direction of each cycle.

*Needs:* §1.2, §2.1; Mathlib `Equiv.Perm`, `Equiv.optionCongr`, `finSuccEquivLast`, transpositions and cycle relations.

**Check.** The prefix $(0,1,1)$ gives $0\mapsto2\mapsto1\mapsto0$.
Postcomposing at the last step gives the inverse cycle with the same block.

### 2.3 Two orders of limiting branch masses

For $n\ge1$ divide branch sizes by $n$. Pad by zeros in order of least
labels (`shares`), and separately in decreasing order (`empirical`).
Prove (`branch_limits`) that almost surely all block frequencies exist,
there is zero dust, and these two vectors converge in $\ell^1$ to the
discovery and ranked frequencies of the very same partition. Identify their
laws as $\mathrm{GEM}(\alpha,\theta)$ and $\mathrm{PD}(\alpha,\theta)$.

Use uniqueness and exchangeability of the restaurant law. Frequency
recovery gives coordinatewise convergence of the ranked vector.
Each existing block is discovered after a finite time, so the discovery
coordinates follow from block frequencies. Use the restaurant stick
breaking result to give both limits total mass one. For each ordering
bound the sum of absolute differences beyond a fixed cutoff by the two
tail masses, then increase the cutoff. This also proves summability before
taking the real series. [C] Theorem 10.1 treats discovery in the uniform
case. The partition results give the other parameters and the tail argument
gives both norm limits.

*Needs:* §2.1; ExchangeablePartitions §§2.1–2.3, §3.1, §3.3; Mathlib summability of nonnegative sequences.

**Check.** The first discovered mass has law
$\operatorname{Beta}(1-\alpha,\theta+\alpha)$. It is uniform at $(0,1)$
and arcsine at $(1/2,0)$. These describe the branch of vertex 1, which
can be smaller than a later branch.

## Layer 3: Continuous-time embedding

### 3.1 Exponential races with residual times

Let $X_i$ be independent exponentials of rates $r_i>0$ on a finite
nonempty index set, $R=\sum_i r_i$. Prove (`race`) the following
identity for each $i$. Restrict the product law to $X_i<X_j$ for
every $j\ne i$ and push forward to $(X_i,(X_j-X_i)_j)$. The resulting
measure is
$$
 \frac{r_i}{R}\operatorname{Exp}(R)\otimes
 \bigotimes_j
 \begin{cases}
  \delta_0&j=i,\\
  \operatorname{Exp}(r_j)&j\ne i .
 \end{cases}
$$
Integrate first on the slice $X_i=t$. Each other coordinate contributes
its survival probability and an independent fresh exponential by
memorylessness. The masses sum to one, so ties for the minimum have
probability zero. Compare [C] Proposition 11.1 for the choice of index.

*Needs:* Mathlib `Measure.pi`, `expMeasure`, product integration; Tau Ceti exponential survival and memorylessness.

**Check.** When a rate-one clock races a rate-two clock, restricting
to wins by the first clock gives mass $1/3$. Its residual is exactly zero.

### 3.2 A personal birth process

Here take $b>0$ and $\alpha\ge0$, allowing $\alpha=1$ for later use.
Let `gapLaw` be the product law of exponentials of rates
$r_i=b+\alpha i$ for $i\ge0$. Put $S_0=0$ and $S_k=\sum_{i<k}X_i$.
Count positive indices $k$ with $S_k\le t$ by $N(t)$, using
`renewalCountNat` on the nonnegative conversions of the gaps.
Prove the conversions preserve every epoch almost surely and
$S_k\to\infty$ almost surely. When $\alpha=0$, use the exponential
renewal results to get the Poisson law of mean $bt$ and $N(t)/t\to b$
almost surely.

For $\alpha>0$, prove all of the following.

- **Random shift** (`epoch_limit`). For an atomless measurable real $C$,
  almost surely $S_k-(\log k)/\alpha\to C$ and
  $e^{-\alpha t}N(t)\to e^{-\alpha C}$. The centered summands have
  summable variances. Compare the mean with the harmonic sum divided by
  $\alpha$, with summable differences. Split off $X_0$ to see that $C$
  is the sum of an independent continuous variable and a tail limit.
  Invert by squeezing $t$ between consecutive epochs.
- **Counts** (`events_law`). At every $t\ge0$, $N(t)$ has negative binomial
  law of shape $b/\alpha$ and success probability $p=e^{-\alpha t}$ on
  $\mathbb N$, counting failures. For $q_k(t)=P(N(t)=k)$, use
  $q_0(t)=e^{-bt}$ and
  $$
    q_k(t)=\int_0^t r_{k-1} q_{k-1}(s)e^{-r_k(t-s)}\,ds,\qquad k\ge1 .
  $$
  Indeed convolution gives density $r_{k-1}q_{k-1}$ for $S_k$.
  Substitute the negative binomial masses and integrate, using
  $r_k-r_{k-1}=\alpha$.
- **Uniform tail** (`events_tail`). For each $q>0$ there is $A_q>0$
  depending on $b,\alpha,q$ such that for $z\ge1$
  $$
       P(\exists k\ge1,\ k e^{-\alpha S_k}\ge z)\le A_q z^{-q}.
  $$
  Put $Z_k=\exp(-q\alpha(S_k-\mathbb E S_k))$. Its expectation is the
  product of $e^u/(1+u)$ for $u=q\alpha/r_i$, $i<k$. The log factors
  lie in $[0,u^2/2]$, so the expectations are uniformly bounded. Split
  the event of crossing a level by time $K$ by first crossing index $k$.
  On each such piece integration of the independent remaining factors
  in $Z_K$ contributes at least one. This bounds level times crossing
  probability by $\mathbb E Z_K$. Now $k e^{-\alpha\mathbb E S_k}$ is
  bounded. Apply the crossing bound and let $K$ increase.

The random shift argument extends the jump time calculation for the
binary Yule process in [C] Proposition 11.5. The general shape, inverse
and uniform estimate follow by the arguments here.

*Needs:* Mathlib `Measure.infinitePi`, `Real.tendsto_harmonic_sub_log`, integration of densities; Tau Ceti exponential moments and renewal counts, independent series, negative binomial masses.

**Checks.** At time 0 the count is almost surely zero. At $b=\alpha=1$ and
$t=\log 2$ it has mass $2^{-(k+1)}$ at $k\ge0$. The first event is
included at $t=S_1$, an important endpoint when observing the tree at
a birth.

### 3.3 Chronological labelling

Use the addresses of BranchingRandomWalks. Under `clocksLaw` take
independent rows indexed by finite lists of natural numbers. Give the
root row law `gapLaw` with $(b,\alpha)=(\theta+\alpha,\alpha)$ and
all other rows $(\beta,\alpha)$. For clarity, write $S_{u,k}$ for
epoch $k$ of row $u$. Put an occupied slot at every $k\ge0$ in
`birthField` with displacement
$$
  S_{u,k}\quad\text{if }u=\varnothing,\qquad
  S_{u,k+1}\quad\text{otherwise}.
$$
Slot $k$ leads to child $k+1$. Thus position $V(u)$ is absolute birth
time. Only positive letters are used. Order the root before $[1]$ at
their common time zero.

Prove (`chronology`) that almost surely each time sublevel is finite,
there are no further ties and the number of earlier present addresses
is a bijection from present addresses to $\mathbb N$. Denote its
inverse by $u_i$ (`addressAt`), the birth time by $\tau_i=V(u_i)$ and
the history obtained by deleting the last letter to find the parent
by `genealogy`. Prove that the depth of $i$ is $|u_i|$ and that
$\tau_1,\tau_2,\ldots$ is strictly increasing. Use countable tests for
rank, including finiteness of the set of predecessors. Totalize with
`Set.ncard`, the empty address on a missing or ambiguous rank and parent
zero for an invalid index. These conventions affect only exceptional
clock configurations when evaluating the history.

First explore a **finite** number of births, starting with the root
and its first child. Keep each born individual's next scheduled child.
Given the observed parents and times, the residual times are independent
exponentials at the current weights. Prove this by induction against
tests on that past, using §3.1. At each step renew the winning clock
with rate increased by $\alpha$ and add a fresh row with rate $\beta$.
To justify freshness, split by the finite sequence of previously used
indices, on which the tests involve only the revealed coordinates.
The interarrival after edge $n\ge1$ then has rate $n+\theta$ independently
of the past. Hence the explored times diverge by §3.2 with $b=1+\theta$
and slope one. Since all gaps are positive almost surely, every unvisited
birth descends from, or is no earlier than, a scheduled child. This proves
exhaustion and identifies the exploration with the ranks.

*Needs:* §§1.1–1.2, §§3.1–3.2; BranchingRandomWalks §1.1; Mathlib independent products, countable measurable tests.

**Check.** The seed child is at time zero. The root's second child
is born at $S_{\varnothing,1}$ and the seed child's first child at
$S_{[1],1}$. Putting a slot at epoch zero in every row would produce
infinitely many births at zero.

### 3.4 Independence of genealogy and elapsed times

Prove (`embedding`) the joint identity
$$
 \mathcal L\big(h,(\tau_{k+2}-\tau_{k+1})_{k\ge0}\big)
  =\mu\otimes\mathrm{gapLaw}(1+\theta,1)
$$
under the field law of §3.3, where $h$ is its genealogy. Keep the
winner factors as well as the holding times in the finite induction
of §3.3. The factors for the parents give exactly §1.2. Extend the
identity from finite rectangles by cylinder uniqueness. Deduce almost
surely $\tau_n-\log n\to L$ for a finite random $L$ by §3.2 with
$n-1$ post-seed events. Compare [C] Propositions 11.12 and 13.2 for
the two classical cases. The finite race proves the general product
factorization.

*Needs:* §1.2, §§3.1–3.3; Mathlib products and measure extensionality.

**Check.** The first post-seed wait has rate 2 under uniform attachment
and rate 1 under degree attachment. In the latter model each of the
$2n$ degree units has rate $1/2$. When a unit rings it is replaced
by two on that parent and one on the new child. This ternary Yule
description runs at half the unit rate of [C] Proposition 13.2.

### 3.5 Individual ages and the standard Yule process

Prove (`personal_clocks`) that the entire rows in chronological order
have product law with root parameters $(\theta+\alpha,\alpha)$ and
all other parameters $(\beta,\alpha)$. Almost surely, for all
$n\ge1$ and $i\le n$,
$$
  d_i(n)=\mathbf1_{i=0}+N_{u_i}(\tau_n-\tau_i).
$$
For this proof reveal **whole rows** at birth. Each next address
and its time are determined by the previous rows. Partition by their
distinct addresses to integrate the unused next row independently.
This proves the product law on cylinders. The count identity follows
from the occupied slots and chronological order. Independence of these
rows from the global waiting times is unnecessary.

At $(0,1)$ put an independent $\operatorname{Exp}(1)$ time before the
seed edge to start with a single individual. Prove (`yule`) that the
joint law becomes $\mu\otimes\mathrm{gapLaw}(1,1)$. Under this latter
clock law the population $Y(t)=1+N(t)$ satisfies
$$
   P(Y(t)=k+1)=e^{-t}(1-e^{-t})^k,\quad k\ge0,\qquad
   e^{-t}Y(t)\longrightarrow W\quad\text{almost surely},
   \qquad W\sim\operatorname{Exp}(1).
$$
Apply §3.2 and identify the limit law by convergence of the geometric
tails. This is the binary Yule population with a parent continuing as
one of the two individuals at each split. See [C] Propositions 11.5
and 11.12.

*Needs:* §§3.2–3.4; Mathlib independent products and weak convergence.

**Check.** In the embedding with $\tau_0=\tau_1=0$, both ages are
zero at $n=1$. The root has one child and vertex 1 has none. Omitting
the extra term misses the seed.

## Layer 4: Out-degrees

### 4.1 The empirical distribution

Put $w_k=\beta+\alpha k$ in this section, indexed by **out-degree**.
Define `frequency` by
$$
 p_0=\frac1{2-\alpha},\qquad
 p_{k+1}=p_k\frac{w_k}{1+w_{k+1}}.
$$
Prove (`frequency_spec`) that these form a strictly positive probability
distribution. Indeed $w_kp_k=1-\sum_{j\le k}p_j$. A positive limiting
remainder would force a divergent sum by comparison with $\sum 1/w_k$.
At $\alpha=0$ obtain $p_k=2^{-k-1}$. At $\alpha=1/2$ obtain
$4/((k+1)(k+2)(k+3))$, the Yule–Simon mass of shape 2 at $k+1$.

Prove (`empirical_degrees`) that almost surely
$$
  \sum_{k\ge0}\left|\frac{\#\{0\le i\le n:d_i(n)=k\}}{n+1}-p_k\right|
   \longrightarrow0 .
$$
[C] Proposition 10.3 and Theorem 13.6 give convergence in probability
at each $k$ for uniform and degree attachment. For the full parameter
range and almost sure assertion, count just the nonroot vertices by
$X_{n,k}$. Given the prefix at time $n\ge1$, the mean increment is
$$
 \mathbf1_{k=0}
 +\frac{\mathbf1_{k>0} w_{k-1}X_{n,k-1}-w_kX_{n,k}}{n+\theta},
$$
where the incoming term is omitted at zero. The centered increments
are bounded, with cross terms of expectation zero by summing on
prefixes. Their partial sums are $o(n)$ almost surely by Chebyshev
and Borel–Cantelli at square indices, then the bounded increments
between squares.

Use the following deterministic step. If
$X_{n+1}=(1-b/(n+\theta))X_n+a_n+\epsilon_{n+1}$ with $b>0$,
$a_n\to a$ and $\sum_{j\le n}\epsilon_j=o(n)$, then
$X_n/n\to a/(1+b)$. Subtract $na/(1+b)$ and also the partial sum
of the errors. The resulting recurrence has forcing $o(1)$ and
eventually has multiplier in $[0,1]$. Bound absolute values and sum.
Apply this step by induction on $k$ and intersect the probability-one
events. Restore the root and use total mass one to control the tails.

*Needs:* §§1.1–1.2; Mathlib second moments, Borel–Cantelli, summable series; Tau Ceti Yule–Simon masses.

**Checks.** At $\alpha=1/2$ the limiting leaf fraction is $2/3$ and
the fraction with one child is $1/6$. The Yule–Simon law starts at 1.
For the prefix $(0,1)$ the empirical leaf fraction including the root
is $1/3$, whereas dropping the root and renormalizing gives $1/2$.

### 4.2 Reinforcement and the persistent leader

Suppose $0<\alpha<1$. Prove (`reinforced_degrees`) that there is a
measurable sequence $D$ on histories such that almost surely
$$
 \sup_{i\ge0}|n^{-\alpha}d_i(n)-D_i|\longrightarrow0,\qquad
 D_i>0,\quad D_i\ne D_j\ (i\ne j),\quad D_i\longrightarrow0 .
$$
Deduce a unique label $J$ maximizing $D_i$. Eventually it is the
unique maximizer of the out-degrees, and their maximum divided by
$n^\alpha$ converges to $D_J$. Compare [C] Proposition 13.3 and
Theorem 13.4 for degree attachment. The following argument includes
the exceptional root and proves the generalization.

On the clock space use §3.5 and the random shifts $C_i$ of the
individual rows in birth order. Pointwise the limits are
$$
 D_i=\exp\{\alpha(L-\tau_i-C_i)\}.
$$
For $i<j$, cancel the common factor $e^{\alpha L}$. Both birth times
and $C_i$ are measurable from the rows before $j$, up to null sets.
The independent atomless shift $C_j$ excludes equality. Intersect
over all pairs.

For $i\ge1$ put $W_i=\sup_{k\ge1} k e^{-\alpha S_{u_i,k}}$.
By §3.2 and Borel–Cantelli, $i^{-\alpha}W_i\to0$ almost surely,
using $q>1/\alpha$ and thresholds $\varepsilon i^\alpha$ for
positive rational $\varepsilon$ (halve each threshold when passing
from a supremum to a witness). Since $\tau_n-\log n$ is bounded
for $n\ge1$, for a finite random $A$ and all $n\ge i\ge1$,
$$
 n^{-\alpha}d_i(n)\le A i^{-\alpha} W_i.
$$
This controls both tails uniformly, giving convergence in supremum
norm. A positive maximum of a null sequence with distinct entries
is separated from the rest by a positive gap. For transfer by §3.4
define $D_i$ on histories by the coordinate limit, with value zero
where that limit fails. Express uniform convergence by countable
tests. The same leader and maximum asymptotic hold for graph degree
by the bound of one on the change at each vertex.

*Needs:* §1.1, §§3.2–3.5; Mathlib Borel–Cantelli and measurable limits.

**Check.** At $(1/2,0)$ the two seed vertices have the same personal
rate $1/2$ at time zero. Their limiting degrees are nevertheless
distinct almost surely by the independent shifts.

### 4.3 Constant weights

Suppose $\alpha=0$ and $\theta>0$. Prove (`constant_degrees`) that
almost surely $d_i(n)/\log n$ tends to 1 for every fixed $i\ge1$ and
to $\theta$ for $i=0$, and that
$$
 \frac{\max_{0\le i\le n}d_i(n)}{\log n}\longrightarrow
 \max\left(\theta,\frac1{\log 2}\right).
$$
Use the Poisson renewal strong law and the elapsed times for fixed
vertices. [C] Theorem 10.4 and §12.2.2 treat the nonroot maximum at
$\theta=1$. The argument below permits arbitrary root weight.

For $i\ge1$, $n\ge i$ and $1<z<2$, the prefix recursion gives
$$
 \mathbb E z^{d_i(n)}
 =\prod_{j=i}^{n-1}(1+(z-1)/(j+\theta))
 \le C_z(n/i)^{z-1}.
$$
Summing over $i$ gives $O_z(n)$. For any $c>1/\log2$, choose $z$
with $c\log z>1$. Markov's inequality at level $z^{c\log n}$ gives
a summable bound along powers of two. Interpolate by monotonicity.

Conversely, fix $0<c<1/\log2$, $\rho=c/2$, $r=1-\rho$.
For small $\eta>0$ the first $\lfloor n^r\rfloor$ nonroot vertices
eventually all have age at least $(\rho-\eta)\log n$ almost surely.
At that **deterministic** age their personal counts are independent
Poisson variables. At $\lceil c\log n\rceil$ Stirling's formula gives
mass $n^{-I+o(1)}$, with
$$
 I=c\log(c/(\rho-\eta))-c+\rho-\eta<r
$$
by continuity since $r-I=1-c\log2$ at $\eta=0$.
The probability all those counts are smaller is bounded by
$\exp(-n^\varepsilon)$ for some $\varepsilon>0$ eventually. Apply
Borel–Cantelli and intersect with the eventual age bound without
conditioning on it. Use rational $c$ on each side.

*Needs:* §1.2, §§3.2–3.5; Mathlib Stirling's formula, Markov's inequality and Borel–Cantelli.

**Check.** For $\theta=2$ the root sets the leading constant 2.
Excluding the root would give $1/\log 2$.

## Layer 5: Depth and height

### 5.1 Latest and uniformly sampled depths

Write $H_i$ for the depth of vertex $i$. For all $n\ge0$ and real
$z$, prove (`depth_pgf`)
$$
 \mathbb E z^{H_{n+1}}
   = z\prod_{j=0}^{n-1}
       \left(1+\frac{\beta(z-1)}{j+1+\theta}\right).
$$
Indeed, the weighted profile $F_n=\sum_{i=0}^n w_i(n)z^{H_i}$ starts
at $F_1=\theta+\alpha+\beta z$. At $n\ge1$ the mean increment given
the prefix is $(\alpha+\beta z)F_n/(n+\theta)$, while the mean of
$z^{H_{n+1}}$ given the prefix is $zF_n/(n+\theta)$.

Thus $H_{n+1}$ has the law of one plus a sum of independent Bernoulli
variables of parameters $\beta/(j+1+\theta)$ for $0\le j<n$, by
comparison of polynomial coefficients. This is a marginal equality
at each size. See [C] Proposition 10.5 and Remark 10.1 for uniform
attachment. The profile argument gives the other parameters.

For $I_n=n$, and also for $I_n$ uniform on $\{0,\ldots,n\}$ independent
of the history, prove (`depth_clt`)
$$
 \frac{H_{I_n}-\beta\log n}{\sqrt{\beta\log n}}
 \ \xrightarrow{\ d\ }\ \mathcal N(0,1).
$$
For the latest vertex, mean and variance equal $\beta\log n+O(1)$
since the squared Bernoulli parameters are summable. Center the
summands and divide by $\sqrt{\beta\log n}$. The Lindeberg condition
holds by the vanishing uniform bound and the sum of variances tends
to one. For a uniform vertex average the distribution functions of
all labels. At fixed $0<\varepsilon<1$ and $\varepsilon n\le i\le n$
changing the normalization from $i$ to $n$ changes each fixed test
threshold by $o(1)$ uniformly. Squeeze between two fixed thresholds
using continuity of the Gaussian distribution, then send
$\varepsilon$ to zero to discard the earlier labels.

*Needs:* §§1.1–1.2; Mathlib finite products, polynomials, harmonic sums and weak convergence; Tau Ceti Lindeberg central limit theorem.

**Checks.** At $n=0$ the product is empty and the generating
function is $z$ since $H_1=1$. Omitting the prefactor $z$ would
give the constant 1, the generating function of depth zero.
At $(1/2,1/2)$ the probability of $H_2=2$ is $1/3$.

### 5.2 The birth-time transform and its speed

For $b>0,\alpha\ge0$, let $L_{b,\alpha}$ (`familyLaw`) be the law
of a family with displacements $S_1,S_2,\ldots$ from §3.2.
Prove it is a probability and compute the branching random walk
transform (`birth_transform`), for every real $s$,
$$
  m(s)=\mathbb E\sum_{k\ge1}e^{-sS_k}
   =\begin{cases} b/(s-\alpha)&s>\alpha,\\
      \infty&s\le\alpha .
    \end{cases}
$$
The expected count through time $t\ge0$ is $bt$ at slope zero,
and $b(e^{\alpha t}-1)/\alpha$ otherwise by the negative binomial
mean. Therefore the offspring intensity has density $b e^{\alpha t}$
on $t\ge0$, by uniqueness on bounded intervals and exhaustion.
Integrate its nonnegative exponential test, including divergence.

Return to $0\le\alpha<1$ and $b=\beta$. Prove (`speed_equation`)
that there is exactly one $c>\beta$ with
$$
 c\log(c/\beta)=c+\alpha,\qquad
 \sup_{s>\alpha}\frac{\log((s-\alpha)/\beta)}s=\frac1c .
$$
The difference of the two sides of the first equation is negative
at $\beta$, strictly increasing above it and tends to infinity.
The objective in the second equation is nonpositive up to
$s=\alpha+\beta$ and has its maximum at $s=c+\alpha$ by differentiation.

*Needs:* §3.2; BranchingRandomWalks §2.1, §5.1; Tau Ceti Poisson and negative binomial means; Mathlib measure uniqueness and calculus.

**Checks.** At $s=\alpha$ the integral diverges even though division
by zero in the reals would return zero. For $0\le\alpha<1$ and
$b=\beta$ one has $m(1)=1$.

### 5.3 Height with a distinguished root

Prove (`height_limit`) that almost surely
$$
  \frac{\max_{0\le i\le n}H_i}{\log n}\longrightarrow c
$$
for $c$ as in §5.2. See [C] Theorems 10.6 and 13.7 for uniform and
degree attachment. For the full parameter range use the following
two bounds, keeping the root's first birth separate.

- The descendant field at $[1]$ has the homogeneous branching random
  walk law with family $L_{\beta,\alpha}$, by reindexing an independent
  product. Its offspring mean is infinite, every generation is present,
  and $s=1$ is positive with finite nonzero transform. The speed theorem
  gives attained minima $M_k$ of birth times at relative depth $k$ with
  $M_k/k\to1/c$ almost surely. For any $0<a<c$, take
  $k=\lfloor a\tau_n\rfloor$. Eventually $M_k\le\tau_n$, so the height
  is at least $k+1$.
- In the whole field, for $k\ge1$ and $s>\alpha$ the expected sum of
  $e^{-sV(u)}$ at depth $k$ equals
  $$
    \left(1+\frac{\theta+\alpha}{s-\alpha}\right)
    \left(\frac{\beta}{s-\alpha}\right)^{k-1}.
  $$
  Condition on the first family and apply the homogeneous first moment
  in each child field, then sum by nonnegativity. At $s=c+\alpha$
  the second base is $e^{-s/c}$. For $0<a<1/c$ the probability of
  any birth at depth $k$ by time $ak$ is bounded by a constant times
  $e^{-s(1/c-a)k}$. Borel–Cantelli excludes this for all sufficiently
  large $k$, giving height at most $\tau_n/a$ eventually.

Intersect over rational test slopes, use $\tau_n/\log n\to1$ and
transfer by §3.4.

*Needs:* §§3.3–3.4, §5.2; BranchingRandomWalks §1.1, §§2.1–2.2, §5.3; Mathlib nonnegative integration, independent products and Borel–Cantelli.

**Checks.** At $\alpha=0$ one gets $c=e$. At $\alpha=1/2$ one gets
$c=1/(2\gamma)\approx1.79556$ for $\gamma e^{1+\gamma}=1$.
The reciprocal speed and the speed have different units, edges per
unit time and time per edge respectively.

## Scope and ownership

The objects here are increasing trees with one new edge per vertex,
rooted at the first label. The scope includes the law on histories,
its branch and permutation projections, chronological embedding, and
asymptotics for degrees and depths. The affine graph model in [H],
p. 259, (8.2.2), starts instead with two parallel edges. Its total
weight and early transition probabilities need their own seed convention.
General preferential attachment multigraphs and exchangeable limits of
unlabelled graphs lie outside this scope.

ExchangeablePartitions owns restaurant partitions, their frequency
laws and the comparison of permutation cycle partitions with Ewens laws.
Here the parent sequence determines the permutations themselves and
the connected components at every size. PolyaUrnsAndExchangeableSequences
treats general urns. The branch calculation here is a projection by
weights. BranchingRandomWalks owns the homogeneous field, transform and
speed theorem. Here the homogeneous field is used below the seed, and
the root has a different reproduction law. ContinuousTimeMarkovChains
treats finite state semigroups and StablePopulationTheory studies discrete
ages. The time construction here uses explicit independent birth clocks
with potentially unbounded rates.

### Prior Lean work

[Random Trees, `BGW/RandomGrowth` at revision `3fe0ebb`](https://github.com/igor-kortchemski/random-trees-lean/tree/3fe0ebb65a83f140bcdc288df6a00d659476cba3/BGW/RandomGrowth)
provides related constructions.

- `YuleIndividualClocks.lean` (`yuleClockGap_sequence_law`) and
  `YuleTerminal.lean` (`ae_tendsto_yulePopulation_terminalValue`,
  `yuleHoldingLaw_map_yuleTerminalValue`) treat Yule gaps and the
  terminal value. The rate-one specialization is the comparison in §3.5.
- `PlanePreferential.lean` (`PlaneCorner`) and `AttachmentMartingale.lean`
  (`LpamCorner`, `lpamCornerPmf_map_center`) distinguish the plane slots
  and the choices counted by graph degree. Section 1.2 compares the
  parent probabilities after forgetting order at a vertex. The addresses
  in §3.3 order children by birth.

These are mathematical comparisons. The proposed development uses its
own history law and the two supplier carriers below.

## Exact supplier contracts

### From ExchangeablePartitions

- §1.1 supplies `Part`, `restrictPart`, `blocks` and `sizes`. Section 2.1
  here uses the block containing each shifted tree label. The finite
  partitions retain singleton classes.
- §§2.1–2.3 supply ranked mass partitions, empirical ranks, block
  frequencies and their almost sure recovery under any invariant
  probability on partitions, including the recovery conclusions of
  Kingman's theorem.
- §3.1 supplies `FollowsSeating` and its unique exchangeable probability
  for $0\le\alpha<1,\theta>-\alpha$. Section 3.3 of ExchangeablePartitions
  supplies discovery in least-label order, the GEM and Poisson–Dirichlet
  laws and zero dust on precisely that range. Section 2.3 here applies
  them to the pushforward identified in §2.1.

### From BranchingRandomWalks

- §1.1 supplies `Address`, `Family`, `Environment`, `Present`, `position`,
  the concatenation identities and their measurability. These apply
  pathwise even to the exceptional root. The product field `fieldLaw`
  applies to each detached child field.
- §§2.1–2.2 supply the offspring intensity, the formula for `m` by
  integration, and `lintegral_population_exp` giving $m(s)^k$ for
  the homogeneous expected exponential sum at generation $k$.
- §§5.1 and 5.3 supply `speedSet` and `speed` for offspring mean
  greater than one and some positive $s$ with $0<m(s)<\infty$.
  The speed theorem uses `mean` and `Extinct` from BranchingRandomWalks §1.4
  and the generation minimum `minimum` from BranchingRandomWalks §2.3.
  Section 5.3 here checks both hypotheses and survival in the seed
  field. Section 5.2 identifies the supremum.

### From Tau Ceti

- For positive rates use `map_sub_cond_expMeasure`, `integral_id_expMeasure`,
  `variance_id_expMeasure` and `mgf_id_expMeasure` at negative arguments.
  Use `ae_exists_tendsto_partialSum_sub_integral_of_summable_variance`
  for the independent, square-integrable gaps with summable variances.
- Use `arrival` and `renewalCountNat` for nonnegative gaps. At constant
  positive rate use `hasLaw_renewalCountNat_poissonMeasure` under
  independence and `ae_tendsto_renewalCountNat_div_of_expMeasure`
  under pairwise independence, with the exponential laws after coercion.
- For §3.2 and §5.2 use `negativeBinomialMeasure_real_singleton` and
  `integral_id_map_cast_negativeBinomialMeasure` with shape $b/\alpha>0$
  and $0<p\le1$, and `integral_id_map_cast_poissonMeasure` with rate
  $bt\ge0$. Use the corresponding `memLp` results for integrability.
  Section 4.1 uses `yuleSimonMeasure_real_singleton` and
  `yuleSimonWeightReal_add_one` at shape 2.
- Section 5.1 uses `ProbabilityTheory.HasLaw.tendstoInDistribution_sum_of_lindeberg`
  for rowwise independent, centered square-integrable variables with
  limiting sum of variances one and vanishing Lindeberg sums.

### From Mathlib

Use simple graphs and their distances, finite permutations and same-cycle
relations, finite sums and products, and comparison of polynomial
coefficients. Use `Measure.pi`, `Measure.infinitePi`, independent
coordinate projections, pushforwards, uniqueness from cylinders,
integration of nonnegative sums, `expMeasure`, Poisson masses and
`gaussianReal`. Use Chebyshev and Markov inequalities, the first
Borel–Cantelli lemma, weak convergence, harmonic asymptotics
(`Real.tendsto_harmonic_sub_log`), Stirling's formula and real calculus.

## References

- [C] Nicolas Curien, [*A random walk among random graphs*](https://arxiv.org/abs/2412.19752v1),
  version 1 (2024), Chapters X–XIII.
- [D] Michael Drmota, [*Random Trees. An Interplay between Combinatorics
  and Probability*](https://doi.org/10.1007/978-3-211-75357-6), Springer,
  2009, §§1.3.1–1.3.2 and 6.1.1.
- [H] Remco van der Hofstad, [*Random Graphs and Complex Networks*,
  vol. I](https://rhofstad.win.tue.nl/NotesRGCN.pdf), author's 2018 text,
  §8.2.
- [KP] Markus Kuba and Alois Panholzer, [*On moment sequences and mixed
  Poisson distributions*](https://www.maths.tcd.ie/EMIS/journals/PS/images/getdoc764f.pdf?article=244&id=1168&mode=pdf),
  Probability Surveys **13** (2016), 89–155, Proposition 3 and Remark 11.
