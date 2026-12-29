# Roadmap: The Brownian map and uniform quadrangulations

**Summary.** Take a uniform rooted planar quadrangulation with $n\ge1$
faces. Give its vertices equal masses summing to one and multiply graph
distances by $(9/(8n))^{1/4}$. Prove convergence in distribution for the
Gromov–Hausdorff–Prokhorov metric to the Brownian map. In particular,
forgetting mass gives Le Gall's Gromov–Hausdorff theorem for quadrangulations.

The Brownian map is a measured quotient of $[0,1]$. A standard normalized
Brownian excursion $e$ codes a real tree. Given $e$, use centered Brownian
labels $Z$ on this tree, with variance equal to tree distance for each
increment. Travel along either contour arc between two visits, paying the
sum of the endpoint labels minus twice the lowest label on the arc.
Changing visits at a single tree vertex is free. The infimum over finite
chains of such moves is $D^*$. Identify points at zero distance and push
forward Lebesgue measure. Prove the stronger joint convergence of contour,
labels and **all** interpolated pair distances to $(e,Z,D^*)$ in uniform
topology, using the tree of distances from an extra uniform vertex.

BrownianSnake supplies the ordered pair limit and the coupling with uniform
vertices. PlanarMaps supplies the finite bijection. BrownianSnakeExcursions
supplies crossing, occupation and first-hit estimates. PositiveLabelledTrees
gives the second encoding needed to classify geodesics.
GromovHausdorffProkhorov supplies the measured class space and its estimates.

Layer 1 builds the continuous distance and its law. Layer 2 extracts joint
limits including the distances after cutting along a geodesic. Layer 3
identifies the zero sets and compares the two metrics on the closed quotient.
Layer 4 classifies geodesics to the marked point. Layer 5 proves traversal
estimates across the cut. Layer 6 counts exceptional intervals, identifies
the metric and proves convergence.

## Conventions

- Use finite connected planar maps up to the oriented rooting convention of
  PlanarMaps, with no restriction of simplicity. Use unit edge lengths before
  scaling. Walks, cuts and sides use the embedded map with all darts, even
  where only the underlying simple graph is needed to evaluate a distance.
- Write $I=[0,1]$, $a_n=c n^{-1/4}$, $c=(9/8)^{1/4}$. A uniform labelled
  plane tree has $n$ edges and root label zero. Read its contour in $2n$
  steps. In U's notation take $p=2$ and suppress unary black vertices. White
  height in generations of the plane tree is half the original generation.
  Scale this height by $1/\sqrt{2n}$ and the labels by $a_n$.
- Use the BrownianSnake pair law, $T_e$, the tree projection $p_e$,
  $s_*=\operatorname{firstArgmin}Z$, $\Delta=-Z_{s_*}$. For a subsequential
  closed distance $D$, write $p$ for its projection, $x_*=p(s_*)$,
  $\rho=p(0)$ and $\lambda=p_*\mathrm{Leb}$. Write $\Pi$ for the factor map
  from the tree as soon as descent has been established.
- Use the sum convention for GHP, on the whole compact space. A geodesic
  has unit speed on the interval from zero to the distance of its endpoints.
  Statements about every geodesic or every time pair hold on a common
  event of probability one. Establish measurability for random variables
  and events below, using completed laws for universal measurability.
  A lift to times may jump even along a continuous quotient path.

## Layer 1: Chains and measured quotients

### 1.1 The two arcs and the chain distance

For a pair of continuous real functions $g,z$ on $I$ (`Code`), put
$m_f(s,t)=\min_{[s\wedge t,s\vee t]} f$
and $d_f(s,t)=f(s)+f(t)-2m_f(s,t)$. With $s\le t$ put

$$
A_z(s,t)=z(s)+z(t)-2\max\{m_z(s,t),\min(m_z(0,s),m_z(t,1))\}
$$

and use symmetry (`arcCost`). Prove joint continuity, homogeneity under
nonnegative label scaling, invariance under translation, and the bound
$4\|z-z'\|_\infty$ for changes of labels. Form $D^*_{g,z}$ (`star`) by taking an
infimum over $k+1$ pairs $(u_i,v_i)$, $0\le i\le k$, $k\ge0$, with
$u_0=s$, $v_k=t$, and $d_g(v_i,u_{i+1})=0$ at each join. The cost is
$\sum_i A_z(u_i,v_i)$, and `chainCosts` collects these costs at fixed $k$.
Prove `star_greatest`. The result is the greatest pseudometric below
$A_z$ vanishing on the fibres of $d_g$. Concatenate
and reverse chains, allowing zero-length paid segments at either end.
Every pseudometric below $A_z$ is continuous in the two times by
the triangle inequality, so it suffices to compare continuous
pseudometrics (`IsSurfaceMetric`). No continuity of the infimum in $g$
is assumed.

For a compatible labelled excursion, identify the resulting distance on
$T_g$ with the chain construction using the minimum arc cost over all
representatives of each vertex pair (U §2.4). Prove that $|z(s)-z(t)|$
is a lower bound, with equality when one time minimizes $z$
(`star_radial` at the first minimum).
Prove equivariance under cyclic rerooting with recentering.

*Needs:* BrownianSnake §§1.2, 3.2; ContinuumRandomTrees §§2.1–2.2.

**Check.** At the five equally spaced knots take piecewise linear
$g=(0,1,0,1,0)$ and $z=-g$. Between $0$ and $1/2$ the two arcs both
reach $-1$, giving cost two and chain distance zero. Between $1/4$ and
$3/4$ the heights agree but $d_g=2$. Replacing $z$ by the compatible
$(0,1,0,-1,0)$ gives chain distance two between these last visits.

To test `arcCost` alone, take $z=(0,0,-1,0,0)$ on the same knots.
Between $1/4$ and $3/4$ the direct arc reaches $-1$ and the arc through
the root stays at zero. Thus $A_z(1/4,3/4)=0$, whereas using just the
direct arc gives $d_z(1/4,3/4)=2$.

### 1.2 Random continuous distances

For fixed $k$ prove attainment and closedness of the joint sublevel set
in $(g,z,s,t)$ (`isClosed_chain_sublevel`) by projection from a compact
cube of witnesses. Deduce Borel measurability of $D^*$ at each pair
using **strict** sublevels, then into $C(I^2,\mathbb R)$ (`Surface`)
by evaluations on a countable dense set. Prove that exactly one map
on the whole product of path
spaces satisfies `IsStarMap` (`existsUnique_starMap`).

*Needs:* §1.1; Mathlib compact projection and Borel spaces of continuous maps.

### 1.3 Passing to measured classes

Continuous pseudometrics form a closed subset of the surface space.
Construct the metric quotient, prove compactness and that the projection
is a quotient map with full-support pushforward. Show that a surjective
distance presentation with this pushforward determines the same GHP class
(`Presents`). Couple each time to itself to prove that the class map
(`IsProjection`) is 1-Lipschitz on this domain in the uniform distance.
Extend measurably off the closed domain by a fixed singleton.
Prove `exists_projection` and `dist_projection_le`,
and define `IsBrownianMapLaw` by composing this projection with §1.2
and pushing forward the normalized pair law. Prove existence and uniqueness
of this law (`existsUnique_brownianMapLaw`). In `markedProjection` keep the
measured class together with the distance array on finitely many marked
times and a countable sample. Prove `marked_projection_spec`. This map
is jointly measurable in the surface and all times. For fixed times the
same correspondence preserves each mark and bounds every array entry
difference by the uniform distance between surfaces.

*Needs:* §1.2; BrownianSnake §3.1; GromovHausdorffProkhorov §§2.4, 3.2, 4.4, 7.1.

## Layer 2: Finite maps and compactness

### 2.1 Cutting open a successor path

For $n\ge1$ in the CVS (Cori–Vauquelin–Schaeffer) encoding, let $v_i,L_i$ denote
the address and label at visit $0\le i\le 2n$, repeating the root at the
end (`vertex` and `tag`). The extra vertex $\partial$ has label
$\min L-1=-d$, where $d$ is `depth`. Write $\gamma$
for the path of first visits to $0,-1,\ldots,1-d$ followed by $\partial$.
Cut along its edges. Construct this as a map with ordered boundary darts
and prove the following description on vertices (U §3.1).

Keep the $2n$ departing corners. For each, connect to the first strictly
later label one lower, testing through time $2n$ inclusive. On failure
connect to vertex $1-L_i$ on a new path $\gamma'$ of length $d$ from
the root to $\partial$, instead of wrapping. Include the edges of that
path. In `Node` use tree addresses and indices of new vertices. The
paths $\gamma,\gamma'$ are `left` and `right`, and `target` gives the
successor in each graph. Prove that the two boundary paths are
geodesics disjoint inside, that gluing recovers the original map and
cyclic successor arcs, and
that the extra boundary face has degree $2d$ with the other faces
quadrangular. For $d=1$ the same simple graph suffices for distances,
with a duplicated edge if the boundary face is retained.

Prove the two graph models in `graph` equivalent on active vertices to
the embedded constructions for shortest-path distance, for either CVS
sign. Show connectedness there. Prove `cut_bounds`. The two distances
from the root to $v_i$ agree, the distance from $v_i$ to $\partial$
is $L_i+d$ in both graphs, and
$$
d_{\rm gr}(v_i,v_j)\le\widetilde d_{\rm gr}(v_i,v_j)
\le L_i+L_j-2\min_{i\le k\le j} L_k+2,\qquad i\le j.
$$
For the root equality lift a shortest path using the last boundary
contact and the appropriate side. Give the boundary paths from any
corner by successive lower labels, switching to the added path on running
out of successors. Prove that every added vertex is within one edge of
an old vertex, using the root edge of the added path for index one
and the last original visit to the preceding level for larger indices.
Include analogous cuts on recentered subtrees. For a subtree of size zero
give both graphs the single auxiliary edge from the root to $\partial$.
This convention adds no map to the enumeration. Use boundary indices in
$[0,d]$ only. Larger indices on both sides name isolated vertices.

*Needs:* BienaymeGaltonWatsonTrees §2.3; PlanarMaps §§1.3, 1.5–1.7, 2.1–2.4; BrownianSnake §4.1.

**Check.** A root with two leaf children labelled $-1,0$ gives visits
$0,-1,0,0,0$. The children are adjacent after wrapping. In the cut
graph their distance is three, via the root, and also via $\partial$
and the new vertex. The mark is two steps from the root in both graphs.

### 2.2 Interpolating on the square

On the visit grid interpolate $a_n d_{\rm gr}$ and
$a_n\widetilde d_{\rm gr}$ bilinearly, cell by cell, using closed cells
including the final row and column (`IsGrid`). Prove existence and
uniqueness of the interpolants at all positive sizes (`Grids`,
`existsUnique_grids`), agreement on overlaps and measurability as
functions of the tree. Replacing both arguments by left endpoints
changes either value by at most $6a_n$ by §2.1. Improve to $4a_n$
for the closed graph using the two-edge
step bound. At time one take the last cell. Prove a common modulus bound
by controlling each endpoint change by twice the oscillation of scaled
labels over the time change enlarged by two mesh lengths, plus $2a_n$,
first on corners and then by convex combinations.

*Needs:* §2.1; BrownianSnake §§4.1, 6.1.

**Check.** At a cell's diagonal midpoint the value is half the scaled
distance of its two successive corners. No finite interpolant is required
to be a pseudometric.

### 2.3 Joint subsequential limits

Prove tightness in the uniform product space of contour, labels, closed
and cut surfaces (`Sample`). Apply the label limit, the modulus bound,
compactness by equicontinuity, Prokhorov and almost sure realization. Give the
subsequence theorem `subseq_limit` for every sequence tending to infinity.
In `IsLimitAlong` keep the strictly increasing index sequence $k$, with
sizes $k(m)+1$. In `IsLimit` quantify existentially over $k$. Only weak
convergence and probability normalization are imposed. Realize the actual trees in this
coupling by inversion on the finite support of the interpolated codes.

Write $(e,Z,D,\widetilde D)$ for any such limit. Prove the pair law
and `limit_bounds`. Both distances are continuous pseudometrics, with
$$
D\le D^*\le A_Z,\quad D\le\widetilde D\le d_Z,\quad
D(0,t)=\widetilde D(0,t),\quad
D(t,s_*)=\widetilde D(t,s_*)=Z_t+\Delta .
$$
For the bound $\widetilde D\le d_Z$ and the two identities, see
U Proposition 3.2(i)–(iii).
Pass the discrete inequalities first on the grid, using convergence of
all minimum times to $s_*$. Prove that $d_e(s,t)=0$ implies
$\widetilde D(s,t)=0$ and hence $D(s,t)=0$.
First show the excursion has distinct local minimum values on the
interior by absolute continuity with Brownian motion on interior compact
intervals. Each fibre thus has at most three visits. For three visits
use the triangle inequality and treat the two adjacent pairs. Between
consecutive visits the contour is strictly higher inside, so take first
and last visits around a fixed interior time to a common slightly higher
level and round the height to the mesh. The root pair is exact. Use §1.1
for maximality only after this step. See U Theorem 2.3 and Proposition 3.1.

*Needs:* §§1.1, 2.2; BrownianSnake §§4.1, 5.2; BrownianSnakeExcursions §6.1; ContinuumRandomTrees §§4.3–4.4; SkorokhodSpace §2.2; Mathlib Arzelà–Ascoli and Prokhorov.

## Layer 3: Common points and comparison of distances

### 3.1 Rerooting as measured spaces

For each limit prove `marked_law`. Given the realization take independent
uniform times. The infinite distance matrix (`matrix`) in $D$ starting with
$0,s_*$ followed by these times (`marked`) has the same distribution as
the matrix on the uniform times alone. Include any finite truncation.
G Theorem 8.1 gives rerooting for finitely many sampled points.
U (46) uses the three-point identity. Here establish the full array law
with both distinguished points by the following argument.

For the first point, uniform corner rotation preserves the tree law
and relabels the same closed map with its extra mark, up to changing
the rooting dart.
Use a uniform rotation and independent extra corners, then the corrected
sampling of BrownianSnake. For the mark use conditional uniformity given
the rooted map. Equivalently, on each finite map the mark and freshly
sampled vertices are exchangeable given the rooted map. Pass to the
limit first with finitely many indices. Prove existence of the iid
sequence used here by product measure.

Prove the reconstruction and transfer needed here. Almost surely the
sample is dense and empirical measures converge weakly. Complete the
countable pseudometric quotient and recover the marks, the full compact
space and the limiting empirical measure. To transfer an almost sure
geometric property couple two laws of arrays by disintegration over the
common array in its Polish space. Their realizations are then related by
the unique isometry on completions extending the sample matching. This
works also with just one mark, as used in §4.2. The rooting dart's tail
is within one edge of the tree root for either sign. The matching
isometry need not preserve the coding trees.

*Needs:* §2.3; BrownianSnake §§4.2, 6.1; PlanarMaps §§2.3, 4.5; PositiveLabelledTrees §1.1; GromovHausdorffProkhorov §7.3; Mathlib product measures, regular conditional distributions and strong law.

### 3.2 Ball volumes before identifying the zero sets

For each $0<\delta<1$ prove `ball_bounds`. Uniformly over centres and
$0<r<1$, the closed $D$-ball has mass at most $Cr^{4-\delta}$ and
the open $D^*$-ball has mass at least $cr^{4+\delta}$ for finite positive
random constants (U (38)–(39), proof of Proposition 6.1). Each ball
here means its inverse image in $I$.

For the upper bound adapt the occupation argument of G Corollary 6.2
to the pointed coding. Transfer all occupation moments at $x_*$ by §3.1
to a uniform centre. A ball of mass greater than $b$ forces a set of centres
of mass greater than $b$ to have double-radius balls of mass greater than
$b$. Markov's inequality at moment $k$ therefore costs $b^{-(k+1)}$.
Take $b=r^{4-\delta}$, use the occupation estimate with loss $\delta/2$
and choose $k$ so $(k+1)\delta-4-\delta/2>0$. Sum over dyadic radii.
For the lower bound use a one-sided interval and the time Hölder exponent
$1/(4+\delta)$ of $Z$. In particular the $D$-volume is diffuse and every
rectifiable path has zero mass. This order of proof makes the upper bound
available in the zero-set argument.

*Needs:* §§1.1, 2.3, 3.1; BrownianSnake §3.1; BrownianSnakeExcursions §6.2.

### 3.3 Identification of the zero sets

Prove `zero_sets` simultaneously for every time pair.
$$
D(s,t)=0\iff d_e(s,t)=0\ \text{or}\ A_Z(s,t)=0,\qquad
\widetilde D(s,t)=0\iff d_e(s,t)=0\ \text{or}\ d_Z(s,t)=0.
$$
In particular $D$ and $D^*$ have the same zero classes and induce the
same compact topology there. Prove that, on the circle, classes have
at most three visits. Establish that each nontrivial class consists of
visits to one tree vertex or a label identification of leaves. Use
distinct interior local minimum values of the excursion to bound tree
multiplicity, and of the labels on the minimizing arcs to bound leaf
multiplicity. Derive the excursion assertion by local absolute
continuity with Brownian motion on interior intervals. Exclude mixed
identifications by the absence of common one-sided increases.
Show a uniform time has a singleton class almost surely, by the same
local absolute continuity for the excursion and rerooting for the labels.

Prove the following bridges in the almost sure coupling, including the
pointed adaptation of L §§3–4 referred to in U Theorem 2.3. To put the
minimum at the seam in the closed argument, rotate at a discrete
minimum and translate the labels, transporting distances by cyclic
indexing. The rotated pair converges pathwise to the snake rerooted at
the minimum. The same closed map and uniform volume bound apply. This
does not assign a uniform positive tree law to the rotated finite tree.

- For $D$-equivalent endpoints, all labels on their tree segment are at
  least the common endpoint label $b$. Approximate a putative lower
  interior ancestor by discrete separators. A path of length
  $o(n^{1/4})$ has all scaled labels $b+o(1)$ and cannot leave the
  descendants across such a separator by the successor rule. Exclude
  the minimum separately by uniqueness.
- Exclude distinct equivalent ancestor and descendant, then prove for
  incomparable equivalent vertices that some choice of visits has an
  arc never going below $b$. In each contradiction argument prove the
  following subtree selection and crossing statements, as in L Propositions
  4.2 and 4.3. If both sides dip, locate an off-segment excursion below
  $b$ based at an interior attachment with label above $b$. Use the
  no-increase lemma at a repeated visit, nonmonotonicity of labels on
  every nontrivial tree segment and binary branching to separate the
  attachment. For the incomparable case first exclude intersections of
  short paths with the ancestral line above the attachment towards the
  root by the ancestor case. Include both contour orientations.
- Approximate the selected graft by the corresponding run of discrete
  subtrees at the ancestor, with convergence of both endpoints. Prove
  the short-path crossing lemma of L §4, equations (20)–(23). In the
  ancestor case distinguish which side of the line the path last leaves,
  selecting the graft on that side. Along a further subsequence the
  vertices in the graft below $b+\varepsilon$ whose ancestral labels
  from its attachment stay above $b+\varepsilon/8$ project into a
  $D$-ball of radius $C\varepsilon$ at the common endpoint. Follow
  successors until meeting the short path, using the ancestral bound
  to prevent escape. Widen the band slightly and lower its ancestral
  threshold by a fixed factor when passing to the discrete trees. Pass with the uniform contour-time
  measure. This forces mass at least $c'\varepsilon^2$ for all small
  widths and contradicts §3.2. In this application use labels relative
  to $\partial$, subtracting the common shift everywhere. On the
  circle interchange first and last visits across the seam when
  necessary. A zero pair involving the contour root can be treated by
  rerooting the tree at a uniform corner *jointly with the closed field*,
  as in §3.1.
- For the cut case a residual identification via the complementary arc
  alone would cross the minimizing visit. A short cut path must meet
  the mark or the ancestral line of that visit. Pass to the limit and
  exclude both by uniqueness of the minimum and the leaf classification
  (U Proposition 3.1).

*Needs:* §§2.1, 2.3, 3.1–3.2; BrownianSnake §§2.3, 5.4; BrownianSnakeExcursions §§5.3, 6.1; ContinuumRandomTrees §§2.2, 4.3.

### 3.4 Geodesics and comparison

Prove both limiting quotients geodesic (`geodesic`) by approximate
midpoints on successively finer finite paths and compactness.
In `Travels` an arbitrary time representative at each parameter suffices.
Prove `holder_comparison`. For every $0<\delta<1$ there is a finite
random $C_\delta>0$ with $D^*\le C_\delta D^{1-\delta}$ on all pairs.
For $l=D(x,y)>0$ small, take successive last exits along a $D$-geodesic
from open $D^*$-balls of radius $l$, ending with the terminal piece.
The centres before the endpoint are $l$-separated in $D^*$, and their
half-radius balls lie in the $D$-ball of radius $2l$ at $x$.
Apply §3.2 with loss $\delta/2$ on each side and sum the costs
(U Proposition 6.1).

*Needs:* §§2.1, 2.3, 3.2–3.3.

## Layer 4: Geodesics to the distinguished point

### 4.1 Simple geodesics

For a visit $s$, take $\phi_s(r)$ to be the first cyclic visit after or
at $s$ with label $Z_s-r$, $0\le r\le Z_s+\Delta$ (`descend`, U §2.6).
Prove `simple_geodesic`. The path $p(\phi_s(r))$ is a geodesic
to $x_*$ for both distances by the radial lower bound and the arc
upper bound. Prove that changing visits within a
leaf class gives the same path. Distinct visits to a skeleton point
give distinct paths which separate immediately at their start. Identify
the skeleton with the points admitting more than one such path, and prove
it has zero volume. In particular with $S_r,S'_r$ the first and last
hits of $-r$, $\Gamma(r)=p(S_r)=p(S'_r)$ for $0\le r\le\Delta$
(U p. 8 and §2.6). The arc through zero has minimum $-r$, so the two
hits project to the same point.

*Needs:* §§1.1, 2.3, 3.3; BrownianSnakeExcursions §6.1.

### 4.2 Geodesics in the positive encoding

Take uniform root-one well-labelled plane trees, stored with zero-root
labels and conditioned to be nonnegative under `positiveLaw n 1`. Read
distances from the mark at the tail of the rooting dart. As in §2.3,
from any strictly increasing $k$ extract a further subsequence $k\circ l$
along which the contour, labels and closed field converge jointly
(`subseq_rootLimit`). Write $(g,z,B)$ for a sample of such a limit
(`IsRootLimitAlong`).
Adding back $a_n$ to the scaled labels has no effect on the limit. The
limiting pair is the snake rerooted at its minimum, and $B(0,s)=z(s)$.

Prove `root_matrix_transfer`. Given a §2.3 limit along $k$ and a positive
limit along $k\circ l$, the array for $B$ on $0,U_0,U_1,\ldots$ has
the law of the array for $D$ on $s_*,U_0,U_1,\ldots$, with the $U_i$
independent uniform times independent of the respective codes and fields.
Use `prependMark` for each array's initial point.
Compare first at each common size. Both encodings give the uniform rooted
map after forgetting the extra vertex. In each, use the rooting dart's
tail and fresh independent uniform vertices given this map. The tree
root is at distance at most one from that tail. Apply the corrected
sampling bound to every finite block. Passing to the limit matches
$0$ with $0$. Use `marked_law` of §3.1 to replace the latter by $s_*$.

Conversely, for any `IsRootLimit` extract the §2.3 limit along a further
subsequence of its sizes and use the same comparison there. Transfer
the volume bound by §3.1, including finite moments of its random upper
constant obtained by increasing the occupation moment in §3.2. Repeat
the closed zero-set argument of §3.3 for the positive encoding, using
the linear interval between visits. The two endpoints of the contour
are the only minima and represent the same point.

Prove the extremal-lift theory of G §§4–7, with the following targets.

- From the root to a visit $U$, take the pointwise infimum of lifts
  valued in $[0,U]$ (`lowerLift`) and the supremum of lifts valued in $[U,1]$.
  Prove these project to geodesics using closure under pairwise minima
  of lifts taking smallest representatives, and its maximum counterpart.
  Prove monotonicity and the appropriate one-sided continuity.
- Fix $0<U<1$, $0<u_0<U/2$, $0<\delta<u_0/2$ and $\eta>0$. Uniformly for
  $u_0\le u<v\le U$, $\alpha>0$, let $V$ mean the minimal lift visits
  $(u,v]$ (`visits`). Prove `visit_bound` (G Lemma 5.1, (10)).
  $$
  \Pr(V,\ g_u>\eta,\ \min_{[\eta/2,g_u]} W_u>\eta,\
             m_g(u-\delta,u)>g_u-\alpha)\le C\alpha\Pr(V),
  $$
  with $W_u$ the reconstructed history. Prove the reversed statement for
  the maximal lift. Build the discrete suffix-measurable approximations:
  use the restricted extremal paths and intermediate level tests of
  G Lemmas 5.2–5.4, their upper and lower limiting inclusions, and
  positive-tree completion probabilities on each observation atom.
  For the discrete height, label and drop thresholds in units of
  $\sqrt n,n^{1/4},\sqrt n$ use $\sqrt2\eta,\eta/c,\sqrt2\alpha$.
  Preserve the lower endpoint $\eta/2$ of the ancestral interval.
  Pass first along the size subsequence, then through a dense set of
  levels and the slack in the inequalities. Do not assume measurability
  of $V$ from the limiting suffix.
- As in G Proposition 6.3, bound the number of dyadic contour cells
  meeting the minimal range using the volume estimate and label
  regularity. Combine with the last estimate to exclude left-increase
  times of $g$ in the closure of this range for each fixed interior $U$.
  Establish the right-hand dual. Deduce uniqueness for paths admitting
  a one-sided lift by excluding jumps over a lower label. Upgrade from
  rational $U$ to all endpoints outside the corresponding increase set
  via ancestral approximations (G Propositions 7.1–7.2).
- Prove avoidance of the skeleton in the interior, uniqueness off the
  skeleton, and exactly the simple paths at its points (G Theorems
  7.4 and 7.6). In particular prove `no_split`. Two geodesics from one
  point towards the root agreeing for a positive initial time coincide
  throughout.

*Needs:* §§2.2–2.3, 3.1–3.4, 4.1; PositiveLabelledTrees §§1.1, 2.3–2.4, 3.1, 3.3; BrownianSnake §§2.4, 6.1; BrownianSnakeExcursions §§5.3, 6.1.

### 4.3 From the root to a uniform point

For each `IsLimit` take its witnessing $k$. Apply `subseq_rootLimit`
and `root_matrix_transfer`, then couple by §3.1 to transport `no_split` to
$x_*$. This precedes uniqueness of the limiting metric law. A geodesic that meets
the skeleton in its interior could continue along two distinct simple
paths. Exclude this, and prove that every such geodesic is simple
(`all_simple`, U Theorem 2.4). At each positive time replace the remaining
path by a simple continuation. No splitting forces agreement throughout.
Let the time decrease to zero and take a converging subsequence of
starting representatives. Prove convergence of the cyclic first-hit rule
modulo zero classes at each fixed positive drop, since any skipped
plateau has endpoints identified by the arc rule.
Deduce `typical_unique`. The geodesic is unique up to choice of time
representatives (`UniqueRoute`) both for $\rho,x_*$ and for two
independent volume points.

*Needs:* §§3.1, 3.3–3.4, 4.1–4.2.

## Layer 5: Traversal through subtrees

### 5.1 Separation in the cut map

Write $R_n(i,j)=\widetilde d_{\rm gr}(\gamma(i),\gamma'(j))$,
$\bar R_n(i,j)=R_n(d-i,d-j)$, $h=n^{1/4}$. Thus `across` indexes the
banks from the root. The function `crossing` indexes them from the mark,
using $\bar R_n$ for `false` and its transpose for `true`. Prove convergence
along the joint realizations of the two parametrized boundaries to the
images of first and last hits of $-r$ in the cut quotient.
Use the last occurrence of the preceding level to approximate a new
vertex, first for deterministic interior levels and then by equicontinuity.
Prove that the two limiting geodesics have disjoint interiors
(U Proposition 3.2(iv)) using §3.3 and the no-increase lemma.
Prove `separation`. There are $\epsilon,\eta>0$ such that, for every
sufficiently large $n$, with probability at least $\eta$,
$$
10h\le d\le11h,\qquad
\min_{h\le i,j\le9h} R_n(i,j)\ge\epsilon h .
$$
Argue by subsequences, using full support of $\Delta$ and compactness
of interior segments (U Lemma 3.4). Include the conditional version for
a uniform tree given a random size in $[v^4n,2v^4n]$, fixed $v>0$,
with common interior range $[2^{1/4}vh,9vh]$, depth range
$[10vh,15vh]$ and lower bound $\epsilon vh$.

*Needs:* §§2.1, 2.3, 3.3, 4.1; BrownianSnakeExcursions §6.1.

### 5.2 The two traversal lemmas

Prove `traversal` (U Lemmas 4.1–4.3). For some $a_0>0$, whenever
$0<a<a_0$ and $15a<b<c'$ there are $\eta>0$ and $\delta_n\downarrow0$
such that each of the following events, intersected with $bh<d<c'h$,
has probability at least $\eta$ for all sufficiently large $n$.
Here $i=\lfloor ah\rfloor$, $j=\lfloor ah/3\rfloor$.

$$
R_n(i,i)=R_n(j,j)+2(i-j),\qquad
\bar R_n(i,i)\ge\bar R_n(j,j)+(4a/3-\delta_n)h .
$$

On the second event prove U (17) and its transpose with the same
$\delta_n$. For $j\le k\le i$ and $0\le l\le i$ the bound is

$$
\bar R_n(k,l)\ge\bar R_n(j,l)+k-j-\delta_n h-2 .
$$

Build these ingredients of the proof.

- At the halfway visit expose the ancestral line and the intervals
  comprising all right children at each ancestor. Obtain the event of
  U Lemma 4.1 (a)–(d) and its discrete approximation with a prescribed
  finite number $N$ of ordered right subtrees, each of size between
  $a^4n$ and $2a^4n$, attached at heights between $\sqrt n/2$ and
  $\sqrt n$ with labels between $3ah$ and $4ah$, and relative minimum
  between $-15ah$ and $-10ah$. Keep the outer contour above $-ah/6$
  up to the last and from the next visit to $\sqrt n/2$ around the
  halfway time. Take $N\epsilon>2$ before choosing $a_0$ small enough.
  Prove positive probability by open excursion constraints and
  conditional Gaussian support. Prove this support step by prescribing
  labels on a finite reduced tree of branches, conditioning on its
  vertices and using Brownian bridges and positive small-ball
  probability for the continuous Gaussian remainder. Control the
  full minimum separately in the remaining middle contour.
- Order the candidate intervals by the exploration and prove the
  resampling rule after fixing their positions and sizes and imposing
  the minimum restrictions. By §5.1 force separation inside each.
  A shortest crossing avoiding the low part of the ancestral line
  would spend more than $2ah$ in the separated subtrees. Give the
  entry and exit comparison with their cut graphs, then route from the
  low line along both simple paths through height index $j$.
- On the same map couple two uniform rootings and pointings, swapping
  origin and mark up to bounded graph distance with error probability
  tending to zero. Sample a second oriented edge uniformly, using its
  generating corner and the corrected child sample for the new mark.
  For the opposite mark use the inverse encoding from the second
  rooting with a fresh uniform vertex. Prove convergence in probability
  of the two scaled seam paths to one another after reversal by
  uniqueness of the typical geodesic.
- Prove the admissible-loop comparison of U §4, equations (18)–(22).
  In the embedded graph a crossing between opposite copies projects to
  a loop. Away from the endpoints extract a separating loop by removing
  excursions returning to the same bank and replacing those pieces by
  boundary segments. Conversely open an admissible loop at its base on
  the seam. Prove the separation criterion by cyclic orders, or by
  parity against a joining path in a planar subdivision. Preserve
  endpoint avoidance in these replacements. Join corresponding bases
  of the two seams by short connectors. Treat crossings near an endpoint
  by the radial bound instead. Prove the positive liminf with each
  fixed tolerance first and choose $\delta_n$ by diagonalization.
- Deduce (17) from the second diagonal bound. For $l\ge j$ use the
  triangle inequalities along the two banks and $2(i-j)\le 4ah/3+2$.
  For $l<j<k$ shortest paths for $(k,l)$ and $(j,j)$ meet because
  their endpoints alternate on the boundary. Splicing at a meeting
  point gives
  $\bar R_n(k,l)+\bar R_n(j,j)\ge\bar R_n(k,j)+\bar R_n(j,l)$,
  reducing the claim to $l=j$. Exchange the banks for the transpose.

*Needs:* §§2.1, 3.1, 4.3, 5.1; BrownianSnake §§2.2–2.3, 5.2, 6.1; PlanarMaps §§1.2–1.4, 2.3, 4.5; ContinuumRandomTrees §4.3.

### 5.3 Favourable scales along a first-hit path

Fix $0<m<1/2$, $A>m$, $0<\kappa<1/4$, $m\le r\le A$. All levels in
§§5.3–5.5 are relative to the starting label. Thus $-r$ stands for
$Z_0-r$ on a general continuous code. On the snake law $Z_0=0$.
For a hit $S_r$ let $\eta_d$ be the first time $t\ge S_r$ with
$e_t=m_e(S_r,t)$ and $Z_t=-r+d$. Define $\eta'_d$ by running backwards
from $S'_r$. Use $0<d\le r$ (`ancestorHit`).

For $0<\alpha<1/10$ choose positive constants $a,b,b',w,l,h',\lambda$
and integer $K\ge2$ (`Scales`) satisfying `Scales.Valid`.
$$
2a+w<\alpha,\quad b<a,\quad 2<l<h'<4,\quad Kb'\ge a,\quad
0<\lambda<1,\quad
(1+\lambda)^{1/4}\alpha/3<b-b',\quad
(1+\lambda)^{1/4}(b+h')<a+l .
$$
Prove feasibility by choosing $b$ strictly between $\alpha/3$ and
$a<\alpha/2$, then small $b',w,h'-l,\lambda$ and large $K$.
The last inequality ensures a nonempty depth window common to **all**
sizes in the prescribed band. In U p. 43 the factor $(1+\lambda)^{1/4}$
multiplies the upper endpoint instead. That condition alone does not
give the common window used in the proof of U Lemma 5.2, (28).

For $d=K^{-k}$ with $K^2d<m$, define $E_k$ (`GoodScale`) by $S_r<1-\kappa$ and
existence of a right graft $(u,v)$ above the running minimum from
$S_r$, so $e_u=e_v=m_e(S_r,v)$ with strictly higher interior. Require

1. $\eta_{Kd}<u<v<\eta_{K^2d}<1-\kappa/2$.
2. $(b+h')d<Z_u-m_Z(u,v)<(a+l)d$.
3. $-r+ld<Z_u<-r+h'd$.
4. The minimum over $[S_r,u]\cup[v,\eta_{K^2d}]$ exceeds $-r-b'd$.
5. On the ancestral line between the attachment and the vertex at
   $\eta_{K^2d}$ there is a label below $-r+wd$.
6. $d^4<v-u<(1+\lambda)d^4$.

Prove measurability of $E_k$ (`measurable_goodScale`) and uniqueness
of the witness. Enumerate the components
above the running infimum by an interior rational time. Find both ends by
the last and first returns to the infimum at this time. For test 5 exhaust
the strict label inequality by closed sublevels and test a minimum on a
compact interval. Two distinct candidate components are disjoint, and the
depth and attachment constraints on one violate test 4 for the other.
Deduce that the weight in `good_scales` is measurable and bounded by one,
hence integrable under the normalized probability. For every $t\in(0,1)$
there are $C<\infty$ and $0<\theta<1$, independent of $r$, such that
for every $L$ with $K^{2-\lfloor L/2\rfloor}<m$,
$$
\mathbb E[{\bf1}_{\{S_r<1-\kappa\}}
 t^{\sum_{k=\lfloor L/2\rfloor}^{L}{\bf1}_{E_k}}]\le C\theta^L .
$$
For the reversed version apply all the tests to the reversed code, starting
from the original last hit. Use reversal of the joint law. Both orientations
are included in `scaleWeight` (U Lemma 5.1 and Appendix, (64)–(70)).

Pass to the excursion law using the prefix through $1-\kappa/2$.
Control overrun of the largest window exponentially in $L$ using Bessel
scaling and the Brownian lifetime hitting tail. Along the reversed hit
path use first passages of BES(7) to consecutive powers of $K^{-1}$.
Prove independent positive-probability successes for disjoint blocks of
the spine, testing the other grafts of the same block in condition 4.
Use a block of $q$ scales and test every $q$th scale. Prove success
bounded below uniformly for large $q$ by the Poisson formula, positive
probability of a Bessel path tube and joint positivity for the duration
and minimum band by disintegration. Bound interference from the inner
blocks: for $j$ specified tested blocks prove the joint failure bound
$K^{-qj}$ of (69) by splitting at the next tested block and using the
graft tail bound $C K^{-2i}/x^2$ for drops at least $x$ before the
Bessel hit of $K^{-i}$. Sum over subsets after fixing $q$ large, and
apply the binomial lower-tail estimate to the independent successes.
Prove the conversion from the resulting exponential tail to `good_scales`.

*Needs:* §§2.3, 4.1; BrownianSnake §3.2; BrownianSnakeExcursions §§2.1–2.3, 3.1, 4.1–4.2, 6.1.

### 5.4 Transferring a whole window to finite trees

Choose also $\alpha/c<a_0$ of §5.2. Put $r_n=\lfloor r/a_n\rfloor$,
$\sigma_n$ the first visit to label $-r_n$ (`hitIndex`), and $\psi(z)$
the deepest ancestor height with label greater than $-r_n+z/a_n$. Write $\Psi(z)$
for its last visit. Require a hit. For height $j$ strictly below the
height of the hit vertex, take the branch made of that ancestor and
**all** the children after the one leading to the hit, with their
descendants. Its interval $[i,i+2M]$ runs from the first return to
height $j$ after the hit to the last visit of that ancestor. Recenter
the branch to a tree $y$ with $M$ edges. Prove the interval and
reconstruction properties of `rightBranch`.

Use the six finite tests in `succeeds` (U §5, (a′)–(f′)). Require
$\psi(K^2d)<j<\psi(Kd)$. In tests 2 and 3 use the scaled depth
$a_n(1-\min L_y)$ and scaled attachment label relative to $-r_n$.
In test 4 use the visits from $\sigma_n$ to $i$ and from $i+2M$ to
$\Psi(K^2d)$. In test 5 use the heights from $\psi(K^2d)$ through
$j-1$, with the same scaling and reference label. In test 6 use $M/n$.
Show eventual occurrence at every fixed successful continuum scale,
with convergence of the two ends of the interval. Use immediate crossing
at deterministic levels and regular crossing on the reversed ancestral
Bessel path at the finitely many thresholds. Prove stability of the
visits selected by these thresholds, excluding a graft at the exact
threshold by the diffuse spinal intensity.

With $u=\lfloor(1+\lambda)^{1/4}\alpha d/(3a_n)\rfloor$,
$v=\lfloor\alpha d/a_n\rfloor$, impose also
$$
\bar R_M(j_1,j_2)\ge\bar R_M(u,j_2)+j_1-u
                 -\delta_{\lfloor d^4 n\rfloor}n^{1/4}-2
\quad(u<j_1\le v,\ 0\le j_2\le v)
$$
in the branch. Call this combined event $F_{n,k}$. Prove `traversal_window`:
the limsup as $n\to\infty$ of the probability of $\sigma_n\le(1-\kappa)2n$
and no such success for $\lfloor L/2\rfloor\le k\le L$ is bounded by
$C\theta^L$ with new constants as in §5.3. Give the dual with left
branches at last hits and transposed distances.

More precisely, in the dual let $\sigma'_n$ be the **last** hit, require
$2n-\sigma'_n\le (1-\kappa)2n$ and use the ancestral line at that visit.
At height $j$, let $i$ be the last visit at that height before
$\sigma'_n$. The left branch (`leftBranch`) contains the children preceding
the active child. It runs from the first visit of this ancestor at $i-2M$
through $i$. Keep the original order of the children inside the branch.
For test 4 take the first visit to the ancestor at $\psi(K^2d)$ through
$i-2M$, together with $[i,\sigma'_n]$. Swap the arguments of $\bar R_M$
in the crossing test (`crossing`). The conditional count uses the same
uniform law on ordered trees with the prescribed size and depth. Reversing
the contour exchanges the two families of eligible intervals, but can change
successor edges. Use the transposed triangle estimate of §5.2 on the actual
ordered branch. The constants can be common to both orientations by taking
the weaker bounds.

Prove independence of the selected trees given the pattern of eligible
scales, their exterior and sizes. Count completions after erasing
their interiors. Check invariance of the failed tests at the other
scales, using $Kb'\ge a$ for the nested minimum restrictions. The
conditional laws are uniform under the respective depth restrictions.
Apply §5.2 at parameters $\alpha/c,(b+h')/c,(a+l)/(c(1+\lambda)^{1/4})$.
Uniform positivity survives conditioning since the new depth band is
contained in the required one. Use the same sequence $\delta$ as in
§5.2. Write $i_M,j_M$ for the indices in §5.2 at size $M$. The size
band gives $j_M\le u$ and $v\le i_M$. Increase the lower index from
$j_M$ to $u$ by the boundary triangle inequality. Since
$\lfloor d^4 n\rfloor\le M\le n$ and $\delta$ decreases to zero,
the error $\delta_M M^{1/4}$ is at most
$\delta_{\lfloor d^4 n\rfloor}n^{1/4}$ in either orientation.
Apply §5.3 with $t$ an upper bound
strictly below one for the conditional failure probability. Hold $L$
fixed through the size limit (U Lemma 5.2).

*Needs:* §§2.1, 2.3, 5.2–5.3; BrownianSnakeExcursions §§3.1, 4.2, 6.1.

### 5.5 Local obstruction estimate

Write $T_u$ for the tree descendants at visit $u$ (`descendants`) and
$J$ for the ancestral line of the minimizing vertex. Require $S_{r+\varepsilon}$
to exist, $s_*\in(\eta_m,\eta'_m)\cap(\kappa,1-\kappa)$ and
$$
\operatorname{dist}_D(\Pi T_u,\Pi J)>
\max_{x\in\Pi T_u}D(x,\Gamma(r))\quad (u=\eta_m,\eta'_m).
$$
Call the displayed condition `Separated` at each end. Prove `local_failure`.
For $0<\varepsilon<m$ the probability of these conditions
and the existence of $z\in p([\eta_m,\eta'_m])$ with
$$
D(z,\Gamma(r))<D(z,\Gamma(r\pm\varepsilon))+\varepsilon
\quad\text{for both signs}
$$
is at most $C\varepsilon^\beta$ with $C<\infty$, $0<\beta<1$
uniform in $r\in[m,A]$ (U Lemma 5.3). Here `Bad` tests both strict
inequalities and `LocalFailure` is the full event. This uses only
positive levels.

Build the following steps of U (30)–(37).

- Exclude oscillations above $-r+\sqrt\varepsilon$ between the hits of
  $r-\varepsilon$ and $r+\varepsilon$ on either side, with a polynomial
  error. Partition the level window into eight equal steps of width
  $\varepsilon/4$. For small $\varepsilon$ each threshold from the
  oscillation lemma is below $-r+\sqrt\varepsilon$. Use the union
  bound on the hit event through the required prefix.
- By the contour separation at $S_r,S'_r$, move $z$ along a shortest
  path until in one of the two specified subtrees, retaining both strict
  inequalities. Use uniqueness along $\Gamma$ and the separation from
  $\Pi J$. Prove confinement of the approximating paths to that side
  up to contact with the seam. Work on the actual finite graphs, with
  both choices of direction.
- Take $K^{-L-1}<\sqrt\varepsilon\le K^{-L}$. At any fixed successful
  scale of the window, locate the last entrance and the next exit
  across the branch. Identify the crossing in its cut graph. Bound
  both boundary indices from the mark by
  $(2a+w)d/a_n+O(1)$ via test 5, the first entrance into the corresponding
  ancestor subtree and the contour upper bound. Use the inequality
  in §5.4 when the exit index exceeds $u$. Otherwise use the boundary
  directly. The resulting label is below the intervening labels
  by $b-b'>(1+\lambda)^{1/4}\alpha/3$. Trace the successor arcs to
  obtain a detour through level $r+\varepsilon$ costing $o(n^{1/4})$.
  For the opposite crossing use the other bank and allow bounded
  endpoint errors. Last-hit representatives of two levels differ in
  graph distance by at most the level difference plus two via the
  complementary arc. Prove this version directly with the transposed
  estimate, without assuming reversal preserves the discrete closed graph.
- This contradicts strictness after scaling. Thus outside the oscillation
  error the event requires eventual failure throughout one of the two
  windows. Use Fatou and §5.4 to obtain the power bound.

*Needs:* §§3.3, 4.3, 5.3–5.4; BrownianSnakeExcursions §4.3.

## Layer 6: Identification and convergence

### 6.1 Exceptional indices on the canonical geodesic

For a path $g$ of length $L$, point $z$, cutoff $u>0$ and mesh
$\epsilon=2^{-k}$, count the indices (`badIndices`)
$\lfloor u/\epsilon\rfloor<i<\lfloor L/\epsilon\rfloor$
satisfying both strict inequalities of §5.5 with $g$ in place of
$\Gamma$, $r=i\epsilon$. For $\Gamma$ and an independent uniform volume
point $z$, prove almost surely that the count is
$o(2^{(1-\beta')k})$ for some $\beta'\in(0,1)$ (`sparse_canonical`).

First count only the localized events, with fixed $m,\kappa,A$ and
$r\le A$. Sum the estimates, choose $0<\beta'<\beta$, and apply
Borel–Cantelli. Prove the localization removal of U Lemma 7.1:

- A strict pair forces $z$ between the first and last hits at $r-\epsilon$
  in contour order, by simple descent. The two outer strips from
  $r-\epsilon$ to $r$ each cost at most one index per mesh, by the
  singleton property of a uniform representative.
- Away from zero and $\Delta$, prove uniform shrinking in $D$ of the
  two descendant subtrees as $m$ decreases. Use subsequences of first
  and last hit times, including both one-sided limits. Such limit
  visits are one-sided increases of the labels and hence leaves. A
  nontrivial limiting ancestral piece with labels staying below the
  hit label plus $o(1)$ is excluded by the first-hit minimum on
  ancestral prefixes and nonconstancy on every segment. Thus the
  corresponding strips up to $\eta_m,\eta'_m$ shrink onto a zero-mass
  arc. Establish uniform separation from $\Pi J$ on this interior
  range by compactness, §3.3 and skeleton avoidance.
- Treat levels approaching $\Delta$ using the shrinking time interval
  between first and last hits and uniqueness of the minimizing time.
  Let $A$ increase and $\kappa,m$ decrease along countable sequences.
  Prove that with probability arbitrarily close to one the omitted
  count is bounded uniformly in all fine meshes. The existential
  saving in `Sparse` permits dependence on the chosen localization.

*Needs:* §§3.2–3.3, 4.1, 4.3, 5.5; BrownianSnakeExcursions §6.1.

### 6.2 Equality of the metrics

Transfer §6.1 to the unique geodesic between two iid volume points with
reference point $x_*$ (`sparse_typical`). Use the triples
$(\rho,x_*,z)$ and $(y,y',x_*)$ in the measured space and §3.1.
Only distances in $D$ and uniqueness enter this transfer.
For measurability recover the point at any specified interior radius
by a sequence of sample points satisfying both distance equalities to
within $1/j$ at stage $j$. Compactness and uniqueness force convergence.

Call a mesh edge exceptional if the radial increment in absolute value is
strictly smaller than $\epsilon$. Between two consecutive exceptional
edges there must be a counted vertex, so their number is at most the
count plus one. Indeed, after a nonsaturated increment, avoiding a counted
vertex forces the next increment to be $-\epsilon$, and this propagates.
For every saturated edge concatenate a shortest segment and a radial
geodesic to $x_*$. By §4.3 it is simple, giving $D^*$-length exactly
$\epsilon$ on that edge. Bound exceptional costs by
$C_\delta\epsilon^{1-\delta}$ with rational $0<\delta<\beta'$.
Sum and take the mesh to zero, then a countable sequence of cutoffs
down to zero. Use the common topology at both ends. Conclude equality
for the sampled pair and hence simultaneously everywhere by continuity
and full support (`identification`, U Theorem 7.2).

*Needs:* §§3.1, 3.3–3.4, 4.1, 4.3, 6.1.

**Check.** Unit-mesh increments $0,-1,+1,0$ have two exceptional edges
and one counted vertex. A bound by the vertex count alone fails.

### 6.3 Uniform quadrangulations

Deduce joint convergence of the two scaled contours and the closed
distance surface to $(e,Z,D^*)$ by the subsequence criterion
(`tendsto_distances`). Construct the scaled vertex class with uniform
probability on all $n+2$ vertices and prove invariance under relabelling
and change of mark (`IsQuadMap`, `existsUnique_quadMap`). Give the finite
classes `RootedQuad` the discrete measurable structure
(`rootedQuadMeasurableSpace`). Prove unique descent along `forgetMark`
to a family `RootedMaps` satisfying `IsRootedQuadMap`
(`existsUnique_rootedQuadMap`). Every fibre has cardinality $n+2$
by rigidity of rooted maps. Thus forgetting the extra vertex sends
the uniform pointed law to the uniform rooted law.

For any continuous pseudometric $B$ on times and interpolated closed
field $D_n$, prove `finite_comparison`:
$$
d_{\rm GHP}\big((V_n,a_nd_{\rm gr},\mathrm{unif}),Q(B)\big)
 \le \|D_n-B\|_\infty+8a_n+2/(n+2).
$$
Use the relation pairing a time to all vertices within two edges of
its starting corner, on the last cell at time one. This covers the mark
by a minimum visit. The corrected sample has mass outside at most
$2/(n+2)$. Distortion costs at most $4a_n$ for the two displaced
endpoints, $4a_n$ for interpolation and the displayed surface difference.
Use the sum-cost correspondence bound. Apply the estimate on an almost
sure realization with $B=D^*$ to prove `tendsto_brownianMap`. Deduce
`tendsto_rootedQuad_brownianMap` with limit `IsBrownianMapLaw`, then
`tendsto_rootedQuad_gh` by the Lipschitz map forgetting the measure.
The prototype uses $n+1$ faces and hence vertex weights $1/(n+3)$.
This adds measure convergence to the quadrangulation case of U Theorem 1.1.

*Needs:* §§1.3, 2.1–2.3, 6.2; BrownianSnake §6.1; PositiveLabelledTrees §1.1; PlanarMaps §§1.3, 2.3, 3.2, 4.5; GromovHausdorffProkhorov §§3.1, 6.1; SkorokhodSpace §2.2.

### 6.4 A criterion for other encodings

Prove `pair_law` (U Corollary 7.3). For independent uniform times $U,V$
independent of the snake, $D^*(U,V)\overset d= Z_U-\min Z$.
For **any** joint law of this snake and a continuous surface $D'$ with
$D'\le D^*$ almost surely, prove that equality of the sampled
$D'(U,V)$ law with the same radial law implies almost sure equality
everywhere (`identification_of_pair_law`). Use independent sampling from
the entire joint law, a bounded strictly increasing test and full support.
This criterion requires no coupling with the quadrangulations.

*Needs:* §§1.2, 3.1, 6.2; BrownianSnake §3.1.

## Scope and ownership

The area covers the Brownian map as a measured quotient and Le Gall's
metric identification for quadrangulations, including the cut graph,
the two codings of geodesics and the traversal estimates. The sphere
homeomorphism, other face degrees, infinite-volume limits, and other
surface topologies lie outside it. PlanarMaps owns the finite CVS
bijection and its disk slices. The cut used here splits one seam into
two paths of **equal** length joining the same endpoints. BrownianSnake
owns the radius, profile and discrete two-vertex limit. Section 6.4
identifies a law for the continuum chain distance.

## Exact supplier contracts

### From Mathlib

Use simple graphs and their distances on connected components, continuous
functions on compact domains, finite uniform measures, countable product
laws, conditional distributions on standard Borel spaces, tightness and
weak convergence. Include the elementary reductions to test functions,
dense evaluations, empirical measures and completions in the consuming
sections. Use metric separation quotients for continuous pseudometrics.
No existing metric on the time interval is replaced globally.

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

Section 2.3 supplies the address contour with the terminal root visit.

### From TauCetiRoadmap.PlanarMaps

Sections 1.2–1.7 supply planar rotations, rooting, relabelling, Euler
counts, graph distances and tree contours. Sections 2.1–2.4 give
`LabelledTree`, successor closure, `IsCVSEquiv`, radial distances and the
contour bound. Sections 3.2 and 4.5 give counts and the uniform pointed
law with its sign.

### From TauCetiRoadmap.ContinuumRandomTrees

Sections 2.1–2.2 supply the coded tree, projections and ancestry, §4.3
the excursion law and prefix comparison, and §4.4 the relation between
the two height conventions. Use the undoubled excursion throughout.

### From TauCetiRoadmap.BrownianSnake

Sections 1.2, 2.2–2.4 and 3.1–3.2 supply compatible codes, conditional
Gaussian labels, branch increments, ancestral values, regularity and
rerooting. Sections 4.1–4.2 and 5.2, 5.4 supply `scaledContours`,
finite rotations, joint convergence and invariance. Section 6.1 supplies
`PointedQuad` and the corrected iid coupling including the two-edge
bound. The prototype imports these definitions and their exact carriers.

### From TauCetiRoadmap.BrownianSnakeExcursions

- Sections 2.1–2.3, 3.1 and 4.1–4.2 give the duration-one projection
  `unit_code`, the bounded prefix density, the joint restart with the
  frozen past, the post-hit grafts with their order, and the hitting mass.
  Use `hitPath_reversal` on Moore paths up to the **last** visit, and
  `radial_passages`, `radial_blocks` and `radial_block_scale` for the
  segments between **first** passages.
- Section 4.3 gives `code_oscillation` with uniform constants on each compact
  positive interval of levels in both directions. The event is cut off
  when the deeper hit is later than $1-\kappa$ in that orientation. In
  §5.5 apply this to each of the eight shorter steps in
  $[r-\varepsilon,r+\varepsilon]$, using $[m/2,A+m]$ for sufficiently
  small $\varepsilon$. The two terminal hits are within the required
  prefixes by the location of the minimum.
- Section 5.3 gives `crossing_mass_subtrees` simultaneously for **all**
  strictly crossed levels and all excursion subintervals of the lifetime
  in both the original and the minimum-rooted code. It gives at least
  $c\varepsilon^2$ for all sufficiently small $\varepsilon$, with local
  positive $c$, retaining the full ancestral barrier of $\varepsilon/8$.
- Section 6.1 gives the increase and minimum properties, including the
  interior version after rooting at the minimum, immediate crossing at
  each fixed negative level, and the diffuse depth law with support
  $[0,\infty)$. In §6.2, `nearMinMass_moment` under `IsSnakeLaw` gives
  $C_{k,\eta}\varepsilon^{4k-\eta}$ for every integer $k\ge1$ and
  every $0<\eta\le1$. In particular the loss can be fixed independently
  of $k$. The six tests of §5.3 above are constructed in BrownianMap.

### From TauCetiRoadmap.PositiveLabelledTrees

Sections 1.1 and 2.3–2.4 use `LabelledTree n` with stored root zero.
The law `positiveLaw n 1` is uniform on trees with $1+L(v)>0$ at every
vertex. The ascending sign in `cvs_atRoot` gives the uniform root-tail
mark. Forgetting this mark identifies the rooted classes. The label shift
in `shifted 1` is precisely $a_n$. Use `tendsto_positiveHistory` for
joint convergence on `History`. At visit $k/(2n)$, `history_grid` reads
ancestor $j$ at height $j/\sqrt{2n}$ as $a_n(1+L(v_j))$ for $n>0$.
BrownianSnake §2.4 (`IsReconstruction.apply_eq_ancestralValue`) identifies
these evaluations with `ancestralValue` on the corresponding ordered code.

In §§3.1 and 3.3, `atom k (2*n) x` records **every** height and shifted
label on the full suffix, and `atom 0 k x` does the same on the prefix.
For `suffix_estimate` and `prefix_estimate` require saturation on the
positive support and the indicated ancestral lower bounds. The bound is
$K\alpha$ times the event probability, with $K$ fixed before the choice
of $\alpha$ and the size threshold chosen afterwards. Both window
endpoints are rounded down in the original contour direction.

### From TauCetiRoadmap.GromovHausdorffProkhorov

Sections 2.4, 3.1–3.2, 4.4, 6.1, 7.1 and 7.3 supply the class space
`GHPSpace`, couplings, common parametrizations, Polish and Borel
structures, comparison with GH and sampling of distance matrices.
The prototype imports the measured representatives and class metric.
For a correspondence of distortion $2\eta$ and coupling error $b$ use
the bound $\eta+\max(\eta,b)$.

### From TauCetiRoadmap.SkorokhodSpace

Section 2.2 supplies almost sure realization on the fixed Polish
product of continuous-function spaces.

## References

- **U.** J.-F. Le Gall, [Uniqueness and universality of the Brownian map](https://arxiv.org/pdf/1105.4842v2),
  *Ann. Probab.* **41** (2013), 2880–2960. Use the linked arXiv v2,
  §§2–7 and Appendix, in particular Theorems 2.3, 2.4 and 7.2, with $p=2$.
- **L.** J.-F. Le Gall, [The topological structure of scaling limits of large planar maps](https://arxiv.org/pdf/math/0607567v2),
  *Invent. Math.* **169** (2007), 621–670. See arXiv v2, §§2–4,
  especially Lemma 2.4, Theorem 3.4 and Propositions 4.2–4.3.
  The source uses positive labels. Section 3.3 includes the pointed
  adaptation and uses the continuum volume upper bound.
- **G.** J.-F. Le Gall, [Geodesics in large planar maps and in the Brownian map](https://arxiv.org/pdf/0804.3012v2),
  *Acta Math.* **205** (2010), 287–360. See arXiv v2, §§4–8,
  especially Lemmas 5.1–5.5, Corollary 6.2, Proposition 6.3,
  Theorems 7.4, 7.6, 8.1 and Corollary 8.3(i).
