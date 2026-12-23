# Roadmap: positive labelled plane trees and the conditioned Brownian snake

**Summary.** Le Gall's description of geodesics to the root of the Brownian map
uses the joint scaling limit of the contour and label paths of positive labelled
trees and a conditional bound on the drop in contour height. We develop both
results for the trees that encode uniform rooted quadrangulations.

Take a uniform plane tree with $n$ edges and independent uniform label
increments in $\{-1,0,1\}$. Start the root at one and condition on all labels being
strictly positive. Write $C_n$ for height and $\Lambda_n$ for label along the contour,
interpolating the $2n$ steps over $[0,1]$. Prove joint convergence in the uniform topology,

$$
\left(\frac{C_n}{\sqrt{2n}},\left(\frac{9}{8n}\right)^{1/4}\Lambda_n\right)
\ \Longrightarrow\ (e^+,Z^+).
$$

Here $(e^+,Z^+)$ is a normalized Brownian excursion with Brownian labels on its tree,
rerooted at the unique time of minimum label. Heights become distances from that vertex,
contour order rotates and the minimum label is subtracted. Prove convergence of the
whole family of ancestral paths too. This is the encoding of a uniform rooted planar
quadrangulation by distances **from the root vertex**.

We also bound the probability of a small height drop when looking backwards from a visit
with the future contour and labels revealed. Fix $\eta,\beta,\delta>0$. Suppose the height
is at least $\eta\sqrt n$ and the ancestral labels at depths at least $\eta\sqrt n/2$
are all at least $\beta n^{1/4}$. For each $\alpha>0$ and all sufficiently large $n$,
uniformly at deterministic times $u\in[\delta,1]$ rounded down to the grid, the conditional
probability of staying above or at the current height minus $\alpha\sqrt n$ throughout
the previous interval of length $\delta$ (also rounding its left endpoint down) is at
most $K_{\eta,\beta,\delta}\alpha$.

PlanarMaps supplies the discrete bijections and counts. BrownianSnake supplies the
unrestricted limit, while BrownianSnakeExcursions identifies the continuous conditioning.
Layer 1 compares two choices of root. Layer 2 extracts a large subtree whose starting
label is on the scale of the fluctuations. Layer 3 counts completions of a revealed
contour segment and proves the conditional estimate.

## Conventions

Let $I=[0,1]$, $E=C(I,\mathbb R)$ with the uniform norm, and give $E^2$ the maximum
metric. Use $P_n$ for the uniform law on `LabelledTree n`. It stores a label $\ell$
equal to zero at the root and off the vertices. At start $i\in\mathbb N$, the actual
label of a vertex $v$ is $i+\ell(v)$. Size $m$ always counts edges. A fringe tree of
size $m$ has $m+1$ vertices. Contour visits are indexed from 0 through
$2n$. Corners omit the last visit. Use

$$
a_n=(9/(8n))^{1/4},\quad
X_n=(G_n,Y_n)=(C_n/\sqrt{2n},a_n L_n),\quad X_n^i=(G_n,Y_n+a_n i),
$$

where $L_n$ interpolates the stored labels and hence $\Lambda_n=L_n+1$. At $n=0$
the scale factors are zero. Write $R_t$ for BrownianSnake's `reroot` on the pair, and
$R_*(e,Z)=R_{\arg\min Z}(e,Z)$, choosing the first minimizer on ties.
All limits in law can be tested by bounded continuous real functions.

## Layer 1: Conditioning and the choice of a minimum

### 1.1 The positive tree law and the mark at the root

Define `positive n i` to be the event of strictly positive actual labels. Use
`positiveLaw n i`, written $Q_{n,i}$, for the uniform measure on this event, and
`shifted i` for $X_n^i$. Write $Q_n=Q_{n,1}$. At $i=0$ the measure is zero. For
$i\ge1$ constant labels witness nonemptiness. Prove `positiveLaw_spec`, the conditional
law identity $Q_{n,i}=P_n(\cdot\mid\min L_n>-i)$ for $n>0$ and the same identity
on the vertex event for all $n$, with

$$
P_n(\min_v\ell(v)\ge0)=\frac{2}{n+2}.
$$

Indeed $P_n$ is also obtained from a Bienaymé–Galton–Watson tree with offspring mass
$2^{-k-1}$ at $k$, conditioned to have $n+1$ vertices, and independent uniform
increments. At start one, adding one on the vertices and keeping zero elsewhere
identifies the event with `WellLabelledTree n`. Apply the two counts of PlanarMaps.
The arguments of `positive n i` are the edge count then the start. In
`positiveLabelCount i n` the start comes first. The check `card_positive`
identifies the two counts by definition. For $n>0$ the conditioning on
the interpolated minimum is an intermediate step. Each linear piece attains
its minimum at an endpoint, and every vertex is visited. At size zero work
with the vertex label since the scaled inequality $0>-a_0 i$ fails.

At start one use `visit x k` for the pair of raw integer height and label
at visit $k$, and `ancestor x k j` for the actual label at depth $j$ along
that branch, held constant above the tip.

For $n\ge1$ and any Cori–Vauquelin–Schaeffer (CVS) equivalence satisfying `IsCVSEquiv`,
prove `cvs_atRoot`. On $Q_n$, use the ascending sign `true`. Its image is uniform on the
pointed classes `atRoot` whose mark is the root tail. Forgetting the mark gives the
uniform rooted law since each rooted class has just one such pointing. Indeed the
tree root has distance $1-\min\ell$ from the mark, and the ascending dart ends at that
tree root. Its tail is the mark exactly when $\min\ell=0$. Each minimum corner gives
one edge to the mark by the successor rule. Thus the degree of the root tail counts
minimum corners with multiplicities, retaining separate visits in `minima`.

Define `RootedQuad` on the same $4n$ darts as `PointedQuad` and `forgetMark`
by projecting the pointed representative onto its map. A relabelling that
respects the root and mark respects the root, so the projection descends.
Prove `atRoot_mk` and `rootDegree_mk`. On every representative, the mark
is at the root tail exactly when the marked dart lies on the rotation cycle
of dart 0, and the degree is the length of that cycle. The degree statement
holds for any rooted class with its own root dart by conjugacy of rotations.
Prove `existsUnique_rootEquiv`. Restrict `forgetMark` to `atRoot`. The inverse
marks the vertex of dart 0, so both composites are the identity on classes.
Transport the uniform measure across this equivalence.

*Needs:* BienaymeGaltonWatsonTrees §§1.1, 2.3, 4.4; PlanarMaps §§1.3, 2.1, 2.2, 2.3, 2.4, 3.2; BrownianSnake §§4.1, 6.1; Mathlib finite uniform measures and conditioning.

**Check.** At one edge the cases with actual child label 1 or 2 have root-tail
degrees 2 and 1 respectively. With descending sign the root dart starts at the
tree root, at distance 1 even though both trees are positive.

### 1.2 A moment bound by planar duality

For $n\ge1$ let $M$ count the `minima` among the $2n$ corners. Let $B_n$ count
rooted planar maps with $n$ edges, loops and multiple edges allowed. Prove
`root_corner_count_le` and `mean_minima_le`,

$$
\sum_{m\text{ rooted planar},\ |E(m)|=n}\deg_m(\text{root tail})\le B_{n+1},
\qquad
\mathbb E_{Q_n}M\le \frac{B_{n+1}}{B_n}=\frac{6(2n+1)}{n+3}<12 .
$$

We derive both bounds here from the map counts and recurrence in PlanarMaps.
By planar duality the sum is the sum of the root face degrees over rooted
planar maps of size $n$. Write $a(n,j)$ for the number with root face degree
$j$. In the Tutte recurrence of PlanarMaps §3.5, evaluation at one yields
$B_{n+1}$ on the left. The non-bridge contribution alone on the right is
$\sum_j (j+1)a(n,j)$, since each of the $j+1$ insertion positions gives
one term. This bounds $\sum_j j a(n,j)$ as required.
Tutte's quadrangulation of a map preserves the root-tail degree because its old
vertex rotations are unchanged. Combine with §1.1 and Tutte's formula.

*Needs:* §1.1; PlanarMaps §§1.3, 1.4, 3.1, 3.2, 3.5.

**Check.** For a single edge and a single loop the respective numbers of marks are
1 and 2, totaling 3. The two-edge root-face polynomial $2u+2u^2+3u^3+2u^4$ predicts 23 minimum
corners in total on the nine positive trees.

### 1.3 Rotation bias and tightness

For $n\ge1$ draw a tree from $P_n$ and choose a minimum corner uniformly among all
its minima. Rotate to that corner and subtract the minimum. Denote the resulting tree
law by $D_n$, and the law of its $X_n$ by `rotatedLaw n`. Derive the
two intermediate counting identities for the comparison,

$$
\mathbb E_{P_n}M=\frac{4n}{n+2},\qquad
D_n(y)=\frac{\mathbb E_{P_n}M}{M(y)}Q_n(y)\quad(y\text{ in the support of }Q_n).
$$

For each fixed corner, rotation permutes the unrestricted trees. A corner is minimal
exactly when its rotation belongs to the positive event at start one. Inverting each
of the $2n$ rotations at $y$ gives $2n$ marked inputs, all with the same $M(y)$.
This counts pairs even in the presence of rotational symmetries.
For any Borel $A\subset E^2$ prove `positive_comparison`,

$$
Q_n(X_n\in A)^2\le
\frac{\mathbb E_{Q_n}M}{\mathbb E_{P_n}M}D_n(X_n\in A)
\le 9D_n(X_n\in A).
$$

We derive this comparison here for uniform labelled trees. Apply Cauchy–Schwarz
under $Q_n$ to $\sqrt M$ and $\mathbf 1_{\{X_n\in A\}}/\sqrt M$, then use the
identity for $D_n$ and §1.2. The corresponding step in [C, Lemma 6.2,
p. 17](#references) bounds expectations under an auxiliary tree law
with a remainder term.

Prove `tendsto_rotated`, convergence of `rotatedLaw n` to the law of $R_*(e,Z)$.
Couple unrestricted codes converging uniformly almost surely. The finite code
determines the tree and every chosen minimum corner is a minimizer of the interpolated
labels. Every limit point of such times minimizes the limit label, almost surely at
a unique time. Apply joint continuity of rerooting. This works for **every** selection
of minimizing corner, so also for the uniform mixture. The comparison gives tightness
of $X_n$ under $Q_n$, and thus of $X_n^1$ by the deterministic shift.
For every $0<s<1/2$ prove `interior_positivity`,

$$
\lim_{\rho\downarrow0}\limsup_{n\to\infty}
 Q_n\left(\min_{[s,1-s]}Y_n\le\rho\right)=0 .
$$

Apply the comparison to this closed event, then use strict interior positivity of
the rerooted limiting label, a consequence of uniqueness of the minimizing time.

*Needs:* §§1.1, 1.2; BrownianSnake §§3.2, 4.1, 4.2, 5.2; BrownianSnakeExcursions §6.1; ContinuumRandomTrees §4.1; SkorokhodSpace §2.2; Mathlib tightness and portmanteau.

**Check.** At two edges there are 18 unrestricted and 9 positive trees. Two in
each set have constant labels. Rotation to any minimum preserves that event in
both directions, so $D_2$ gives it probability $1/9$ and $Q_2$ gives it $2/9$.
In particular convergence under rotation alone cannot identify the conditioned law.

## Layer 2: The large fringe subtree and the limit

### 2.1 Stopping at a label

Fix an integer $b>1$. Call $u$ a `firstHit` if its actual label is $b$ and all
its strict ancestors have labels below $b$, at start one. These vertices are
incomparable. Define `hasFringe` by equality of the ordered subtree at $u$ with
a specified tree $y$ and equality of labels after subtracting the label at $u$.
Prove `firstHit_law`. Given that a fixed address $u$ is a first hit with $m$ fringe
edges, the stored fringe has law $Q_{m,b}$ under $Q_n$. The prototype multiplies
through by the conditioning probability. Derive this fixed-address law here
by counting all the fringes together and then summing out the others.

The simultaneous form corresponds to [C, Corollary 5.2, p. 16](#references).
Here the increments have size at most one, so every first crossing hits $b$
exactly, and a fringe with $m$ edges has $m+1$ vertices.
Given the tree pruned below all first hits (including their labels) and the edge
counts of their fringes on a nonempty fibre, the stored fringes are independent
with the corresponding $Q_{m,b}$ laws. Replacing a fringe by grafting preserves
the pruned tree and the first hits, and each collection of replacements has exactly
one preimage. Use the same argument for one fixed address with the entire exterior held fixed.

For $a>0$ set $b_n(a)=\lfloor a/a_n\rfloor$ at positive sizes. Prove `giant_firstHit`.
For all $\delta,\varepsilon>0$, for all sufficiently small $a>0$, and then all
sufficiently large $n$, with probability at least $1-\varepsilon$ a first hit of
$b_n(a)$ has at least $(1-\delta)n$ fringe edges. Derive this from §1.3 by
the contour argument of [C, pp. 22–23](#references) at the integer level
$b_n(a)$. Indeed $b_n(a)>1$ eventually.
Take $0<s<\min(1/2,\delta/2)$. With the stated probability, §1.3 puts all grid labels
in $[s,1-s]$ strictly above the level. The walk between these grid visits cannot
change first-hit ancestor without revisiting the level. This one fringe contains
at least $2n(1-2s)-2$ steps and has twice as many steps as edges. For $\delta<1/2$
there is at most one qualifying fringe. The existence event depends only on the list
of hits and fringe sizes. The stronger high-label event used to bound its probability
need not have this property.

*Needs:* §§1.1, 1.3; BienaymeGaltonWatsonTrees §§1.1, 2.3; PlanarMaps §2.1; BrownianSnake §4.1.

**Check.** On a chain with three vertices labelled $1,2,2$ the level 2 has one
first hit. Its fringe has one edge. Under $Q_{1,2}$ the child may be 1, 2 or 3,
each with probability $1/3$. Requiring positivity after subtracting the hit label
would exclude legitimate replacements.

### 2.2 A positive starting height on the fluctuation scale

For integers $i_n$ with $a_n i_n\to a>0$ prove `tendsto_shifted_macroscopic`,

$$
\mathcal L_{Q_{n,i_n}}(X_n^{i_n})\Longrightarrow
H_a=\mathcal L((e,Z+a)\mid\min Z>-a).
$$

The result holds along arbitrary edge counts tending to infinity. Couple the
unrestricted codes using BrownianSnake's joint convergence. The minimum over all
vertices is the interpolated minimum, and the limit minimum has no atom at $-a$.
Hence the conditioning indicators converge almost surely and their expectations
have a positive limit. Divide the convergent bounded continuous test integrals.
As intermediate steps for the random fringe size, deduce continuity of
$H_a$ for $a>0$ by the same argument and uniformity on compact intervals.
For every fixed
bounded continuous test the error against $H_{a_n i}$ tends uniformly to zero
when $a_n i$ ranges in a compact subinterval of $(0,\infty)$, by sequential
compactness. See [C, Lemma 7.1, p. 21](#references).

*Needs:* §1.1; BrownianSnake §5.2; BrownianSnakeExcursions §6.1; SkorokhodSpace §2.2; Mathlib dominated convergence.

### 2.3 The conditional invariance principle

Prove `tendsto_positive`, the joint path limit in the Summary ([C, Theorem 2.2,
p. 8 and p. 27](#references), specialized to geometric offspring and uniform
increments with root one). The offspring and increment variances are 2 and $2/3$.
The comparison in §§1.2–1.3 replaces the general comparison estimates in C.

Test by a bounded Lipschitz function. Fix $0<\delta<1/2$ and use the unique large
fringe of §2.1 when it exists. Write $m$ for its number of edges, $\lambda=m/n$,
$t_0$ for the first visit to its root divided by $2n$ and $b=b_n(a)$.
Its own code $X_m^b$ at time $t$ is exactly

$$
\left(\lambda^{-1/2}\big(G_n(t_0+\lambda t)-G_n(t_0)\big),
\ \lambda^{-1/4}\big(Y_n(t_0+\lambda t)+a_n\big)\right).
$$

Here $0\le t_0\le1-\lambda\le\delta$ and $|t_0+\lambda t-t|\le\delta$.
Tightness of $X_n^1$ from §1.3 gives uniform boundedness and equicontinuity
on a compact set of arbitrarily high probability. Since $G_n(0)=0$, these
identities make the two tested values uniformly close there as $\delta\downarrow0$.
This comparison holds whatever the choice of $a$ giving a qualifying fringe.

For the expectation of the fringe test, sum over its address and size using
`firstHit_law`. No further conditioning inside that fringe is allowed. At fixed
$a,\delta$, all possible $a_m b$ lie eventually in
$[a/2,2a]$. Replace the conditional expectations by tests of $H_{a_m b}$ via
§2.2, uniformly over $m$. BrownianSnakeExcursions gives $H_c\Rightarrow
\mathcal L(R_*(e,Z))$ as $c\downarrow0$, since adding $c$ to the conditioned
tip vanishes in uniform norm. Thus choose $\delta$ small for the comparison,
then $a$ small for the continuous conditioning and the fringe probability, then
$n$ large for §2.2 and §2.1. Bound the discarded events by the test norm times
their probabilities. Extend to bounded continuous tests by tightness and uniform
Lipschitz approximation on compact sets.

*Needs:* §§1.3, 2.1, 2.2; BrownianSnakeExcursions §6.3; ContinuumRandomTrees §4.1; Mathlib compactness and weak convergence.

### 2.4 Historical paths of the rooted encoding

Prove `exists_positiveHistory` and `tendsto_positiveHistory`. Each $X_n^1$ has
a unique lift to a continuous family of stopped paths by reconstruction. The
rerooted limit law has a unique historical lift. Under $Q_n$ the lifted paths
converge in law to it, uniformly in contour time for lifetime difference plus
the uniform distance of the constantly extended paths. The same holds for
the inverse CVS coding of a uniform rooted quadrangulation pointed at its root tail,
after dropping the ascending sign. This is an equality of discrete laws by §1.1.

Adding a constant preserves compatibility with the coding tree. The history
condition fixes the endpoint lifetimes and the agreement on shared prefixes.
It allows the common starting value $a_n$. Rerooting the limiting code
also preserves compatibility. Restrict a Skorokhod realization of §2.3 to the common
full event of compatible codes, and use continuity of reconstruction on that subspace.
For $n\ge1$ let $v_k$ be the vertex at contour step $0\le k\le2n$ and
$v_k|_j$ its ancestor at depth $j$, including $j=0$ and $j=|v_k|$.
For any lift $W$ of $X_n^1$, prove `history_grid` by the last-visit formula,
$$
 |W_{k/(2n)}|=|v_k|/\sqrt{2n},\qquad
 W_{k/(2n)}(j/\sqrt{2n})=a_n(1+\ell(v_k|_j)).
$$
For $n=0$ the scaled history is the trivial path at zero.

*Needs:* §§1.1, 2.3; BrownianSnake §§1.1, 1.2, 1.3, 3.1, 3.2, 4.1; SkorokhodSpace §2.2.

## Layer 3: Revealing one side of the contour

### 3.1 Ancestral labels and forest counts

For $n\ge1$ let `visit` at $k$ be the pair $(C_k,\Lambda_k)$ of integer height
and actual label at start one. In this layer subscripts indicate raw grid times.
Let $\mathcal G(i,j)$ be generated by these pairs at all indices $i,\ldots,j$.
The `atom` through a tree fixes these observations. Write $h=C_k$ and let
$W_k(l)$ be the actual label at the ancestor of depth $l\le h$, extended by
the tip for $l>h$ (`ancestor`). Prove `ancestor_determined`. Either
$\mathcal G(0,k)$ or $\mathcal G(k,2n)$ determines $W_k$ by reading the last
visit to depth $l$ through $k$ or the first such visit starting at $k$.
Prove `exists_contourReverse`. Recursively reversing sibling orders and
transporting labels is an involution $R$ preserving $Q_n$. The observation
at $k$ after reversal is the old observation at $2n-k$. Thus $R$ sends the
prefix atom at $k$ to the suffix atom at $2n-k$ of the reflected tree.

Prove `count_prefix`. For a prefix through $k$ occurring under $Q_n$, let
$A_i(m)$ be `positiveLabelCount i m` of PlanarMaps, exactly the cardinal of
`positive m i`. Then the number of positive completions is

$$
\sum_{m_0,\dots,m_h\ge0,\ k+h+2\sum m_j=2n}
\prod_{j=0}^h A_{W_k(j)}(m_j).
$$

Construct the bijection giving this count. The height steps determine the
explored tree with its active chain. Along it, retain the children yet to be
explored as one ordered tree per chain vertex, with that vertex as root and
labels stored relative to it. Complete by exploring these trees from depth $h$
down to 0, with one return step between successive trees. Each such completion
gives one positive tree in the atom. Hence the sizes have weights given by the
summands, and given the sizes the trees are independent with the respective
shifted positive laws. Prove `count_suffix` by reversal. For a suffix from
$k$ through $2n$ use the same summands with $h+2\sum_j m_j=k$ since the
prehistory to be filled has length $k$. This specializes the
forest decomposition of [G, pp. 57–58](#references) to one-type trees.

*Needs:* §1.1; BienaymeGaltonWatsonTrees §§1.1, 2.3; PlanarMaps §§2.1, 3.2; BrownianSnake §4.1.

**Check.** At $n=2$, a first step ending at label 1 leaves $h=1$ and one
unexplored edge. It can be in either of two trees starting at 1. There are
$2+2=4$ completions. A single unexplored subtree at the tip would miss half of them.

### 3.2 Cost of positivity at high starting labels

Prove `positive_lower_bound`. For every $\beta>0$ there is $K_\beta>0$ such that
for every $m\ge0$ and integer $i\ge1$ with $i\ge\beta m^{1/4}$,

$$
P_m(\min_v\ell(v)>-i)\ \ge\ \exp(-K_\beta m/i^4).
$$

For $m>0$ the left side is uniformly bounded below by a positive constant.
Use monotonicity at $\lceil\beta m^{1/4}\rceil$, the unrestricted limit, and the
atomless full-support law of $-\min Z$ on $[0,\infty)$. At finitely many small
sizes use constant labels. Next prove $\mathbb E_{P_m}\|Y_m\|_\infty^4\le C$.
The eighth-moment increment bound from BrownianSnake gives an eighth moment
at most $C 2^{-j}$ for the maximum absolute increment over the $2^j$ dyadic
steps of mesh $2^{-j}$, by summing their moments. Chain the steps from zero,
including the unit step, and sum their $L^8$ norms. Use continuity to pass to
the supremum. The failure probability is therefore at most $C' m/i^4$.
Since the success probability is bounded away from zero, its negative log is
bounded by a constant times the failure probability. The case $m=0$ gives equality.
For $m>0$ this is the exponential bound following (45) in the appendix
of [G, pp. 54–56](#references), with $p=2$ and $x=i/m^{1/4}$.
Le Gall applies it on p. 59.

*Needs:* §1.1; BrownianSnake §§4.3, 5.2; BrownianSnakeExcursions §6.1; Mathlib moment inequalities and portmanteau.

### 3.3 A conditional height drop

Prove `conditional_drop` under $Q_n$. Fix $\beta>0$. At an integer $0\le k\le2n$,
suppose $1\le q\le h=C_k$ and
$W_k(j)\ge\beta n^{1/4}$ at the $q$ depths $h-q<j\le h$. For integers $0\le r<q$
and $1\le d\le k$,

$$
Q_n\left(\min_{k-d\le l\le k} C_l\ge h-r\ \middle|\ \mathcal G(k,2n)\right)
 \le \exp(K_\beta/\beta^4)\,\frac{2n(r+1)}{dq}
$$

on every such suffix atom of positive probability. Prove the forward form on
prefix atoms with interval $[k,k+d]$ for $1\le d\le2n-k$.

For the forward inequality keep the total size constraint of §3.1 and relax
positivity in the top $q$ unexplored trees only. At fixed sizes $m_j$, positivity
there costs a factor at least

$$
\prod_{h-q<j\le h}\exp(-K_\beta m_j/W_k(j)^4)
\ \ge\ \exp(-K_\beta/\beta^4)
$$

by §3.2 and $\sum m_j\le n$. Sum over the sizes to compare event probabilities.
In this auxiliary count the top $q$ sizes are exchangeable, since the unrestricted
counts are independent of their starting labels. The times $2m_j+1$ to explore
those trees and return one step have sum at most $2n$. If the height has yet to
drop by $r+1$ through time $k+d$, the sum of the first $r+1$ such times exceeds
$d$. Bound its expectation by $2n(r+1)/q$ and apply Markov's inequality. Reverse
the contour to get the backward estimate. This argument uses symmetry of the
one-type tree law.

Prove `suffix_estimate`, the Summary's bound in event form. Put
$k=\lfloor 2nu\rfloor$, $d=k-\lfloor2n(u-\delta)\rfloor$. Take any event
$A$ whose intersection with the positive trees is a union of suffix atoms
restricted to those trees. Assume the two protection conditions of the Summary
only on this intersection. Then

$$
Q_n\big(A\cap\{\min_{k-d\le l\le k} C_l\ge C_k-\alpha\sqrt n\}\big)
  \le K_{\eta,\beta,\delta}\alpha Q_n(A).
$$

Prove `prefix_estimate` for $0\le u\le1-\delta$ with the corresponding
restriction to prefix atoms. Replace the interval by
$[k,\lfloor 2n(u+\delta)\rfloor]$, taking its length as $d$. Apply the
finite estimate to the actual endpoints in each direction since reversing
a rounded time interchanges floor and ceiling.

Use $q=\lfloor\eta\sqrt n/2\rfloor$ and $r=\lfloor\alpha\sqrt n\rfloor$ when
$\alpha<\eta/4$. For sufficiently large $n$ depending on $\eta,\delta,\alpha$,
$r<q$, $q\ge\eta\sqrt n/4$, $r+1\le 2\alpha\sqrt n$ and $d\ge n\delta$.
Sum the atom bounds. For larger $\alpha$ enlarge the constant and use probability
at most one. This proves [G, Lemma 5.5](#references) at $p=2$, with uniformity
also over $u\in[\delta,1]$ from the finite estimate. The threshold on $n$ may
depend on $\alpha$.

To apply these bounds to `history_grid`, use discrete thresholds
$\sqrt2\,\eta$ and $\sqrt2\,\alpha$ for a scaled height threshold $\eta$
and allowed drop $\alpha$, and $(8/9)^{1/4}\beta$ for a scaled label threshold
$\beta$. In particular the protected lower depth is exactly $\eta/2$
on the scaled path.

*Needs:* §§3.1, 3.2; Mathlib Markov's inequality.

**Check.** At $n=2$ reveal a first step up to height and label 1. With $r=0$,
$d=1$ the forward no-drop probability is $1/2$ by §3.1. Dropping the $+1$ in
$r+1$ would give zero even when $q=1$ and $\beta=1/2$.

**Check.** At $n=2$ give the two children of the root actual labels $1,1$.
Changing only the first label to 0 preserves the suffix from visit 3 and
leaves the positive support. The positive part of this suffix atom is
itself an admissible observed event with $\eta=\beta=1/2$, although the
whole atom contains inadmissible trees.

## Downstream consumers

For a uniform rooted planar quadrangulation the extra CVS vertex is the root
tail and each tree vertex has its actual label as distance to that tail.
Sections 2.3–2.4 give the positive coding limit. Section 3.3 permits a test by
any suffix event on the stated region. In transferring this to geodesics one
needs a suffix-measurable approximation of a distance event. Even if both
endpoints are in the suffix, a shortest path can use earlier corners. The
geometric approximation and passage to the limit belong with the metric argument
([G, §§4–5](#references)).

## Scope and ownership

The finite laws here use uniform ordered trees with one spatial coordinate and
increments in $\{-1,0,1\}$. This scope gives the special symmetry and enumeration
used in §§1.2 and 3.3. The fixed-start limit concerns root label one. Section 2.2
also treats starting labels of order $n^{1/4}$. The general offspring and spatial
laws of C, face degrees other than four, and the limiting map metric are outside
this scope. PlanarMaps owns the classes, bijections and refined counts.
BrownianSnake owns unrestricted codes and distances from a uniform vertex.
The new objects here are the positive laws on the stored trees, their minimum
bias, their conditional limit and the conditional estimates for their contours.

## Exact supplier contracts

### From Mathlib

Use finite measures and `uniformOn`, finite conditional probability, the integral
inequalities of Cauchy–Schwarz, Minkowski and Markov, dominated convergence,
and weak convergence of probability measures on Polish spaces, including
tightness and the closed-set inequality.

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

Sections 1.1 and 2.3 supply plane trees, addresses, fringe extraction and grafting,
and contour visits. Section 4.4 gives the uniform plane tree after geometric
offspring conditioning at $n+1$ vertices.

### From TauCetiRoadmap.PlanarMaps

Sections 1.3–1.4 supply rooted relabelling classes, rigidity and duality. Section 2.1 supplies the two label
conventions and the unrestricted count. Sections 2.2–2.4 supply the all-corner
CVS closure, ascending sign, extra vertex and distance formula. Section 3.1
supplies Tutte's bijection preserving the old vertex rotations. Section 3.2
supplies both rooted counts, the well-labelled count and `positiveLabelCount`.
Section 3.5 supplies the disk perimeter recurrence, including the two monogon
insertions. The positive counts and the Schaeffer bijection are used unchanged.

### From TauCetiRoadmap.ContinuumRandomTrees

Section 4.1 supplies `firstArgmin` and its measurability on continuous paths.

### From TauCetiRoadmap.BrownianSnake

Sections 1.1–1.3 supply the stopped-path topology, compatible codes and their
continuous reconstruction. Sections 3.1–3.2 give the duration-one pair law,
regularity, rerooting on codes and its joint continuity. Sections 4.1–4.3
supply the finite codes, corner permutations and increment moments. Section 5.2
supplies unrestricted joint convergence. Section 6.1 supplies `PointedQuad` on
$4n$ darts with root dart 0.

### From TauCetiRoadmap.BrownianSnakeExcursions

Section 6.1 supplies a unique minimizing time and the atomless minimum depth
with support $[0,\infty)$. Section 6.3 identifies the limit of conditioning
the normalized tip to stay above $-a$ as $a\downarrow0$ with rerooting and
recentering at the minimum.

### From TauCetiRoadmap.SkorokhodSpace

Section 2.2 supplies the almost sure realization of weak convergence on Polish
spaces, applied to $E^2$.

## References

- **C.** J.-F. Le Gall, [*A conditional limit theorem for tree-indexed random
  walk*](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Invar.pdf),
  author's version, Theorem 2.2, p. 8, Corollary 5.2, p. 16, Lemma 6.2, p. 17,
  Lemma 7.1, p. 21, the large subtree argument on pp. 22–23 and the
  specialization on p. 27.
- **G.** J.-F. Le Gall, [*Geodesics in large planar maps and in the Brownian
  map*](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/GeoFinal.pdf),
  author's version, §§2.7 and 5, in particular the fields on p. 28, Lemma 5.5
  on p. 32 and its proof in the appendix on pp. 54–60.
