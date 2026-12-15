# Roadmap: finite Steiner networks and the Euclidean Steiner ratio

**Summary.** How much length can be saved by introducing new junctions into
a network? For a finite set $P$ of terminals in a metric space, let $M(P)$
be the minimum length of a spanning tree on $P$. Let $S(P)$ be the infimum
when the tree may also use any finite set of points of the ambient space.
In a proper metric space this infimum is attained for every nonempty $P$.
In the Euclidean plane the target is the sharp Gilbert–Pollak inequality

$$
S(P) \ge \frac{\sqrt{3}}{2} M(P)
\qquad (2\le |P|<\infty).
$$

For the three vertices of an equilateral triangle of side $s>0$ the two
costs are $2s$ and $\sqrt{3}s$. Thus the minimum of the ratios
$S(P)/M(P)$ is $\sqrt{3}/2$. The proof develops a stronger inequality for
marked vertices of a triangulated disk. The essential choice is to let
chains between marks pass through **all** vertices of the disk.

*Spanning Trees and Shortest Paths* supplies weighted spanning forests
and the minimax property of their paths. Mathlib's metric geometry supplies
subspace distances and compactness in proper spaces. Its Euclidean geometry
supplies affine segments, the inner product and the planar norm used in
the disk argument. The threshold components here also describe the
single-linkage partitions used in *Topological Data Analysis*.

Layer 1 constructs the two costs and proves attainment. Layer 2 treats
chains and markings. Layer 3 builds the intrinsic disk and reduces a
possible counterexample to a regular extremum. Layer 4 determines the
active pairs at such an extremum. Layer 5 proves the marked inequality
using the triangular lattice. Layer 6 lifts planar networks and determines
the sharp constant.

## Conventions

- A network is a finite connected undirected simple graph. Each unordered
  edge contributes its length once. Lengths are real. No planarity condition
  is imposed on the graph. Crossing segments need not meet at a graph vertex.
- A terminal set is a `Finset X`. Every auxiliary vertex is a point of the
  same ambient space $X$. Set $M(\varnothing)=S(\varnothing)=0$.
  Statements asserting existence of a tree require a nonempty terminal set.
- Pseudometrics are allowed up to the point where separation is used.
  A labelling $p:V\to X$ on a finite type may repeat a point. A marking
  $A$ is a subset of $V$. Its image $p(A)$ is a set of points.
- The plane has the Euclidean norm. Write $\rho=\sqrt{3}/2$.
  The numbering of Theorems 1 and 2, Proposition 9 and Lemma 10 is that of
  [the version 3 preprint](https://zenodo.org/records/25219998).

## Layer 1: finite networks

### 1.1 Complete graphs and spanning cost

For a finite nonempty type $V$ and $w:\operatorname{Sym}^2 V\to\mathbb R$,
take the infimum of `SimpleGraph.totalWeight w T` over trees $T$ on $V$.
Prove it is a minimum and that the minimizers are precisely the minimum
spanning forests of the complete graph. Use the existing edge-finset
formula for total weight. Derive invariance under weight-preserving
equivalences, monotonicity in $w$, homogeneity for nonnegative scalars
and a perturbation bound. If the weights differ by at most $\varepsilon$
on each edge, the minima differ by at most $(|V|-1)\varepsilon$.

For $P\subseteq X$ finite, use the distance on the subtype $P$ for the
weight. This defines $M_X(P)$. Show that every connected graph on $P$
has length at least $M_X(P)$ by passing to a spanning tree. Prove the
empty and singleton formulas, including agreement with the real infimum
convention in the Lean prototype.

*Needs:* SpanningTreesAndShortestPaths §1.1, §2.1

**Check.** For three vertices with edge weights $1,1,1$ there are three
minimizers, each of weight $2$. Counting oriented edges gives the wrong
answer.

### 1.2 Competitors, images and the Steiner cost

Define $S_X(P)$ as the infimum of the lengths of trees on finite
$Q\supseteq P$ in $X$. Show that this equals the infimum of $M_X(Q)$
over such $Q$, and also the infimum over connected competitors. Build
networks from single points and edges by taking unions at a common vertex,
counting each occurrence of an edge. Show that every tree has such a
representation of the same length and every such network yields a tree
on its vertices of at most that length. After applying a map, removing
loops, duplicate edges and cycle edges can only decrease the cost.

Prove $0\le S_X(P)\le M_X(P)$, monotonicity of $S_X$ in $P$, and
subadditivity for two terminal sets meeting at a point. A nonexpansive
map on $X$ decreases both costs weakly on the image. For $M$ it suffices
to define the map on the terminals. Deduce invariance of $S$ under
surjective isometries and invariance under passage to a nonexpansive
retract containing $P$. Every competitor costs at least the distance
between any two terminals. Deduce the two-point formula and, in a metric
space, positivity of both costs for at least two terminals.

*Needs:* §1.1

**Check.** The three leaves of a unit tripod cost $4$ to span. Adding the
centre to the required vertices lowers $M$ to $3$. In the whole tripod
$S$ is $3$ in both cases. This also distinguishes the ambient Steiner
cost from the cost computed in the three-point subspace.

### 1.3 Rooted networks, stability and attainment

Put $R(A,x)=S_X(A\cup\lbrace x\rbrace)$. Prove $R(\varnothing,x)=0$,
$R(\lbrace a\rbrace,x)=d(x,a)$ and the 1-Lipschitz bound in $x$.
For $|A|\ge2$, split a tree at the first branch or first required terminal
reached from $x$. A terminal there can form a singleton branch of length
zero. After shortening the initial path, prove

$$
R(A,x)=\inf_{A=B\sqcup C,\ B,C\ne\varnothing,\ z\in X}
  \bigl(d(x,z)+R(B,z)+R(C,z)\bigr).
$$

For the reverse inequality join two nearly minimizing rooted networks to
the stem $xz$. Prove that $m\ge1$ required points admit arbitrarily close
approximations using at most $2m-1$ stems with a prescribed root. Deduce
that changing a pseudometric on a fixed carrier uniformly by at most
$\varepsilon$ changes rooted cost by at most $(2m-1)\varepsilon$.

In a proper metric space each split attains its infimum. Indeed a trial
value bounds $d(x,z)$, so minimize a continuous function on a closed ball
and take the best of finitely many splits. Induct on $|A|$ to construct an
attaining tree. Apply this with $x\in P$ to obtain attainment of $S_X(P)$.

*Needs:* §1.2

**Check.** Delete the centre of a unit tripod and keep the inherited
metric. The three leaves have Steiner cost $3$. For any finite superset of
the leaves let $r_i>0$ be the nearest radius to the missing centre on arm
$i$. The minimum costs $3+\min_i r_i$. Indeed one joins consecutive
points on each arm and connects the three nearest points by their two
cheapest edges. The cuts along each arm force the consecutive edges.
Thus no finite superset attains the infimum.

## Layer 2: bottleneck distances and marked vertices

### 2.1 Threshold graphs and the minimax formula

For a finite labelling $p:V\to X$ write $d(i,j)=d_X(p_i,p_j)$.
Let $b(i,j)$ be the infimum of $r\ge0$ for which a chain from $i$ to $j$
has every step at most $r$. Include the empty chain from $i$ to itself.
Prove that $b(i,j)\le r$ is precisely this reachability condition, including
the sign condition on $r$. For $i\ne j$ prove both formulas for $b$.

- Maximize, over cuts separating $i,j$, the least weight of a crossing edge.
- Take the largest weight on the $i$–$j$ path in any minimum spanning tree.

Use the threshold component of $i$ for the first formula and the spanning
forest minimax theorem for the second. Deduce that $b$ is the greatest
pseudoultrametric dominated by $d$, commutes with nonnegative scaling and
changes by at most $\varepsilon$ under a uniform perturbation of that size.

*Needs:* §1.1, SpanningTreesAndShortestPaths §2.4

**Check.** For $p=(0,1,2)$ on the real line the endpoint value is $1$.
At threshold $1$ the endpoints are already connected. A strict comparison
at the threshold fails this test.

### 2.2 Restriction to marks and transport

Let $B_p(A)$ be the minimum weight of a tree **on** $A$ for the restriction
of $b$ computed on $V$. Establish the empty, singleton and two-mark
values. Prove that $B_p(A)$ increases weakly under inclusion of marks.
Inserting a label into a nonempty marking increases cost strictly when its
bottleneck distance to every old mark is positive. One proof deletes the
new vertex from a minimizing tree and reconnects its neighbours through
the nearest one using the strong triangle inequality.

Prove $B_p(V)=M_X(p(V))$. Compare the threshold partitions of $d$ and
$b$ at every edge weight, hence the multiplicities of the edge weights in
the two minimum spanning trees. Merge coincident labels along zero edges.
For a map $f:V\to W$ with $d_Y(q_{f(i)},q_{f(j)})\le d_X(p_i,p_j)$
for every pair, show $B_q(f(A))\le B_p(A)$. Prove equality for a
surjection preserving all pair distances. Deduce the bound
$M_Y(Q)\le B_p(A)$ when $f$ takes all labels into the finite set $Q$
and the marks onto $Q$, with its inherited metric.

*Needs:* §§1.1–1.2, §2.1

**Check.** Mark just the endpoints in §2.1. The marked cost is $1$.
Recomputing the chains on the marks alone gives $2$. A map specified
only on those two marks can therefore violate the transport bound.

### 2.3 Combining marked inequalities

Call a labelling good if $\rho B_p(A)\le S_X(p(A))$ for every nonempty
marking. Prove the following transfer rules.

- A surjective identification of labels preserving their pair distances
  transfers goodness back along a nonexpansive ambient map realizing the
  identification.
- Suppose a retained piece has a nonexpansive retraction from the original
  space, and its label inclusion is nonexpansive. Goodness on the retained
  piece gives the inequality for every marking supported there.
- Suppose projections into two good pieces have the sum of their two
  distances bounded by the original distance for every pair of points.
  Both projections send labels to labels. Suppose nonexpansive label maps
  back take the two projected markings to sets covering the original
  marking. Require that their images meet, or that one image alone
  contains the marking. Prove the inequality by projecting each competitor
  and joining the marked trees. The projected Steiner costs sum to at most
  the original cost.

*Needs:* §1.2, §2.2

## Layer 3: marked polygonal disks

### 3.1 The intrinsic pseudometric

Use a triangulation of an abstract polygon with $n\ge3$ cyclically ordered
boundary labels and no interior vertices. Specify it by a maximal set of
pairwise noncrossing diagonals together with the sides. Recover the faces,
the two subpolygons cut off by a diagonal and the ordered fan at each
vertex. Prove the equivalence with recursive subdivision along a diagonal,
including the counts $n-2$ faces and $2n-3$ edges. A strictly convex
reference polygon realizes this combinatorics.

Place the labels in the plane so that every face in its positive cyclic
order has nonnegative signed area. Extend affinely over each face.
The carrier consists of barycentric vectors on the label set supported
on a face. Shared edges have the same coordinates on both faces.
The map to the plane is the development. Define intrinsic distance $D$
as the infimum of sums of developed lengths of segments, each joining two
points of a single face. Prove that $D$ is a pseudometric, dominates
developed distance and agrees with it on a face.

Prove that a shortest chain exists. A repeated face can be shortcut, so
minimize over finitely many face sequences and compact sets of intermediate
points. Prove compactness of the carrier for $D$, separation when every
face has positive area, and local Euclidean or half-plane charts away from
vertices in that case. Show that a shortest path from a vertex develops
straight until the next vertex or the endpoint.

*Needs:* Mathlib finite types, convex combinations, compact sets, Euclidean spaces and pseudometrics

**Check.** A face developed onto a line can contain distinct points at
distance zero. Conversely, equality of developed coordinates alone does
not identify points on distinct faces. Use two triangles sharing a side
and developed onto the same segment, with the shared side collapsed
to one endpoint and both opposite vertices at the other. The opposite
vertices have intrinsic distance twice the length of the segment.

### 3.2 The marked inequality and dependence on the development

Write $v$ for the vertex labelling of the carrier. With $A$ the marks,
put $B=B_v(A)$ and $S=S_D(v(A))$. The target of Theorem 2 is
$\rho B\le S$ for every such disk and every marking. In this formula the
auxiliary vertices for $S$ can lie anywhere on the carrier. Prove the
cases of at most two marks, invariance under translation and homogeneity
under scaling. The full inequality is proved in §5.2.

For a fixed triangulation of $f$ faces, moving each developed vertex by at
most $\delta$ changes any intrinsic distance by at most $2f\delta$.
Compare the same barycentric chains in the two presentations. Prove
continuity of both costs, using the bound on stems for $S$ so the estimate
is uniform in the number of auxiliary vertices.

*Needs:* §§1.2–1.3, §§2.1–2.2, §3.1

### 3.3 Flat faces and smaller polygons

Assume the marked inequality for all smaller label counts. Prove that a
violating presentation can be replaced, at the same vertex positions and
with the same marks, intrinsic vertex distances and marked Steiner cost,
by one with strictly positive face areas.

For a flat triangle with third vertex strictly between the endpoints of
its long side, replace that internal side by the other diagonal of the
incident pair when the opposite triangle has positive area, or when its
third vertex also lies on the long side. Prove that this exchange preserves
the induced distances and costs by transporting face segments across the
two presentations. It strictly decreases the sum of the perimeters of the
flat faces. Treat a side of length zero by identifying its ends and splitting
the incident fans. If no exchange applies, take a longest side among the
flat faces. In the absence of zero sides, a flat neighbour extending past
either endpoint would have a longer side. The selected side must therefore
lie on the boundary.

In that boundary case split the long side at the middle vertex. Retain the
two subpolygons on the shorter sides, allowing a single segment as a piece.
Construct projections by collapsing the opposite piece to the middle
vertex and clipping the coordinate on the long side to the two subsegments.
Prove the sum-of-distances estimate of §2.3 on each face, hence on chains.
In the zero-side case prove the corresponding estimate on the retained
fans and identify labels at distance zero. Prove that the projected
markings cover and either meet after identification or already lie on one
side. This gives the induction step for the remaining flat presentations.

*Needs:* §2.3, §§3.1–3.2

### 3.4 Boundedness and choice of an extremum

Assume failure at the smallest number $n$ of labels. Translate a fixed
label to the origin and use $S\le1$. A violating marking has $S>0$.
Call a label supported if a line through its developed position
places all distinct other positions strictly on one side. Several labels
can occupy that position. Prove that every supported label of a positive-area
violating presentation must be marked. Order the triangles in its fan. Exchange internal spokes while a shorter fan with positive
faces is possible. Prove the separation property of each chord in the
abstract disk. Use it to retract to the subpolygon on the opposite arc
by projecting onto the chord and clipping to its endpoints. When several
arcs meet, split at a spoke and combine the two estimates along the chain
opposite the vertex. Apply §2.3 to the retained arcs. An unmarked supported
vertex would give the inequality by the smaller-label hypothesis.

A vertex farthest in the development from a fixed mark is supported by a
circle. Every such vertex is therefore within distance $1$ of that mark.
The anchored coordinates have norm at most $2$. Use §3.3 to extend the
bound to every violation. Maximize $B$ over $S\le1$ in this closed box
and over the finitely many triangulations and markings. Among maximizers
minimize the number of marks and then maximize the sum of squared norms
of the anchored coordinates. Scale to see $S=1$. The bound on *all*
violations makes these choices valid against perturbations even at the
edge of the box. Apply §3.3 to choose a positive-area representative.

*Needs:* §§3.1–3.3

## Layer 4: variations of a regular extremum

### 4.1 Reduced networks and allowable motions

At the extremum of §3.4, prove that a minimizing network cannot visit an
unmarked vertex. Adding that mark would strictly increase $B$ at unchanged
$S$. Prove that a marked vertex cannot split the minimizer into two
branches each containing another mark. For each smaller marking with at
least two elements the ratio of marked cost to Steiner cost is strictly
smaller by the tie rule. Join their marked trees at the common label to
obtain a contradiction. Both arguments use the same ambient bottleneck
distances throughout.

Construct an attaining rooted tree. Remove unneeded leaves, suppress
degree-two auxiliary vertices and straighten the resulting paths away from
labels. In a local chart prove the angle bound of $120^\circ$ between
distinct incident rays by comparing with a nearby junction. Deduce that
an auxiliary branch has three rays at $120^\circ$. Rule out branching
on the straight part of the boundary. Show that, for arbitrary small linear
motions of the labels, the junctions in a rooted binary branch can be
moved by intersecting the translated lines of its two child edges. Prove
that paths passing across face seams still realize the resulting length
upper bounds for small motions, using charts along each compact subpath.

Impose four scalar equations. Two fix the anchor. The other two keep the
last stem parallel to its original direction and the total length constant.
Prove that the resulting linear space $U$ has dimension at least $2n-4$.
For each $w\in U$ prove $S(p+tw)\le1$ for all sufficiently small $|t|$.
A first derivative bound by itself is insufficient here.

*Needs:* §1.3, §2.2, §3.1, §3.4

### 4.2 Active chords and their number

Call an unordered pair of distinct labels active when its intrinsic
distance equals its bottleneck distance. Denote the active pairs by $E$.
Every edge of a minimum spanning tree is active, so they connect all labels.
An active shortest path cannot pass through another vertex internally,
since its two shorter parts would give a better bottleneck. Thus it
develops straight.

Show that two active pairs cannot alternate on the abstract boundary.
For alternating endpoints $i,j,k,l$ the two paths must meet. Prove this
in the convex reference polygon using the facewise identification.
Exclude shared initial directions and tangencies by local straightness
and the absence of intermediate vertices. Shortcuts at a transverse
intersection give both strict inequalities comparing the two possible
sums of opposite side lengths with $D(i,k)+D(j,l)$. Use the strong
triangle inequality for $b$ to rule out simultaneous activity. Complete
the active chords to a triangulation. In particular $|E|\le 2n-3$.

*Needs:* §2.1, §3.1, §3.4

**Check.** The crossing test is in the abstract polygon. Two disjoint
paths can have intersecting planar images when the development overlaps.

### 4.3 The length levels

Let $k$ count the distinct lengths of active pairs. Prove
$\dim U+k\le |E|$ (Proposition 9). For each active pair take the linear
first variation of its developed length. Mod out by the subspace of
vectors that are constant on each of the $k$ length classes. Prove that
the map from $U$ to this quotient is injective.

For the injectivity step, suppose the slopes depend only on the active
length. Use the supporting affine bound for the norm of each developed
edge. The intrinsic distance dominates that norm. The finitely many
strict gaps at inactive pairs persist for small $|t|$. Deduce that the
new bottleneck dominates the old one with each level shifted by its
slope times $t$, fixing level zero. Prove that these order-preserving
shifts retain a common minimizing tree for both signs of $t$. Its shifted
weight gives an affine lower bound on the new marked cost, exact at $t=0$.
Maximality for both signs forces zero slope and equality. Strict convexity of the sum of squared norms along
any nonzero motion now contradicts the last tie rule.

Conclude that $k=1$ and $|E|=2n-3$. The active graph triangulates the
abstract polygon and has a single length $a>0$. Prove that every pair of
distinct labels has intrinsic distance at least $a$ and bottleneck
distance exactly $a$. Propagating equilateral triangles from a single
edge puts the developed vertices on a triangular lattice of mesh $a$.

*Needs:* §§4.1–4.2, §2.2

## Layer 5: lattice coordinates and the marked disk inequality

### 5.1 Localized vertex functions

Use lattice coordinates $(u,v)$ in a basis of length $a$ with angle
$60^\circ$. The hat at the origin is

$$
h(u,v)=\max\bigl(0,1-\max(|u|,|v|,|u+v|)\bigr).
$$

On a unit lattice triangle its translates at the three corners are the
barycentric coordinates and all other translates vanish. Deduce that the
sum over any finite set of sites is $1/(\rho a)$-Lipschitz in the plane,
by checking the affine restrictions and subdividing a segment.

At label $i$ use the hat at its developed site, pulled back to the open
intrinsic ball $D(v_i,x)<a$ and set to zero elsewhere. Call this function
$\mu_i$. Prove that the hat vanishes on the intrinsic sphere of radius $a$
using the straight-path alternative of §3.1. Distinct labels at the same
site are at intrinsic distance at least $2a$, since a shortest path must
then pass through an intermediate vertex. Thus hats with the same site
cannot both contribute at a point. Prove $\mu_i(v_j)$ is the Kronecker
delta. For any subset $I$ of labels establish

$$
\rho a\left|\sum_{i\in I}\mu_i(x)-\sum_{i\in I}\mu_i(y)\right|
 \le D(x,y).
$$

Locally retain the indices active at the moving endpoint. Finiteness and
vanishing on the sphere ensure the sum at the fixed endpoint is unchanged.
Pass from the local estimate to the global one along intrinsic segments.
This is the sheet separation required in Lemma 10.

*Needs:* §3.1, §4.3

### 5.2 A network lower bound and closure of the induction

For functions indexed by a finite label set satisfying the subset-sum
estimate of §5.1 with constant $c\ge0$ in place of $\rho a$, root a
competing tree at a mark. Bound each coordinate maximum on the tree by
its value at the root plus the sum of its positive increments on the
oriented edges. For each edge apply the estimate to exactly the indices
whose increments are positive. If the functions take the coordinate unit
vectors at the marks, the sum of the maxima is at least the number of
marks and the sum at the root is $1$. Hence every such tree has length at
least $c(|A|-1)$.

Apply this with $c=\rho a$. Since $B=a(|A|-1)$, the extremum cannot
violate the inequality. Close the induction on the number of labels,
including the flat presentations of §3.3, to prove Theorem 2.

*Needs:* §1.2, §§3.2–3.4, §4.3, §5.1

**Check.** The proof uses the sum at the root. Requiring the localized
coordinates to sum to one throughout the disk would add an unjustified
hypothesis.

## Layer 6: passage to the Euclidean plane

### 6.1 Empty triangles and lifting a segment

Fix a nonempty terminal set $P$ and a finite connected competitor on
$Q\supseteq P$. Choose $R>0$ with $Q$ in the ball of radius $R$ about
the origin. Adjoin to $P$ the three sites
$(-m,-m),(3m,-m),(-m,3m)$ for $m=4R+1$. Prove that their triangle
surrounds the ball. A positive triangle of sites is empty if its closed
convex hull contains no other site. Construct an empty triangle incident
to a chosen terminal, and an empty triangle across a side whenever a site
lies strictly on the other side. Minimize positive area, resolving points
on the boundary by subdivision.

Starting with one empty triangle, extend a triangulated disk by attaching
empty triangles along boundary edges, allowing repeated developed sites.
Prove the old carrier embeds by a map preserving the development and
weakly decreasing its intrinsic distances. For a point $x$ of the disk
and a point $y$ in the ball, construct a finite extension containing a
lift of $y$ at intrinsic distance at most the length of the straight
segment from the development of $x$ to $y$.

For the proof parameterize the segment by $[0,1]$. At a side cross into
the adjacent triangle or attach one. At a vertex order exit rays by the
finitely many site directions and decrease the number between the current
side and the target direction. Show that any attainable parameter below
$1$ can be increased. To prove attainment of a maximal parameter,
group visits by the finitely many ordered triples of developed sites.
Each visited closed triangle admits travel up to its last intersection
with the segment. Take the greatest of these exit parameters. This avoids
assuming a bound on the number of copies of a site.

*Needs:* §3.1

### 6.2 Lifting a network

Root a terminal-spanning competitor at a terminal after passing to a tree.
Lift stems using §6.1. At a fork lift one branch first, transport the
common root and the existing lift into the extension, then lift the other
branch. Prove that the lifted network costs at most the original one.
Emptiness ensures that every lifted point over a terminal is a vertex.
Mark the lifted network vertices over terminals.

Send each terminal label to its developed terminal and each auxiliary site
label to the fixed root terminal. The map is nonexpansive on **all**
labels. Distinct terminal images are at distance at most $2R$, while an
auxiliary site lies at distance at least $2R$ from any terminal.
The marked image is exactly $P$. Conclude, for every connected competitor
$G$ on every finite $Q\supseteq P$,

$$
\rho M(P)\le \rho B_v(A)\le S_D(v(A))\le \operatorname{length}(G).
$$

Taking the infimum proves the lower bound in Theorem 1.

*Needs:* §§1.1–1.2, §2.2, §5.2, §6.1

### 6.3 Equality and the sharp constant

For three planar points with all pairwise distances $s>0$, show that
every spanning tree has length $2s$. Compute each distance to the centroid
as $s/\sqrt{3}$. The centroid star and §6.2 give $S=\sqrt{3}s$.
Exhibit such a triple, for example $(2,0),(-1,\sqrt{3}),(-1,-\sqrt{3})$.

Form the set of all $S(P)/M(P)$ for $2\le |P|<\infty$ in the plane.
Prove that $\rho$ is its least element and hence its infimum. Prove also
that $\rho$ is the greatest real $c$ with the following property. For
each such $P$, each finite $Q\supseteq P$ and every connected graph $G$
on $Q$, some tree $T$ on $P$ satisfies
$c \operatorname{length}(T)\le\operatorname{length}(G)$.
Use a minimizing tree for the forward implication and the centroid star
to rule out every larger constant.

*Needs:* §§1.1–1.3, §6.2

**Check.** For the displayed triple the two lengths are $4\sqrt{3}$ and
$6$. For two distinct terminals the ratio is $1$. Admitting a singleton
would introduce $0/0$, which evaluates to zero in Lean.

## Scope and ownership

This roadmap owns the two metric costs, the marked bottleneck cost, the
disk comparison and the planar sharp constant. It gives the equilateral
equality case. Classification of all minimizers, sharp constants in
higher dimensions and algorithms for constructing optimal networks are
outside its scope.

[SpanningTreesAndShortestPaths](../SpanningTreesAndShortestPaths/README.md)
owns general weighted forests, exchange, minimax paths and Kruskal's
theorem. [TopologicalDataAnalysis](../TopologicalDataAnalysis/README.md)
§4.5 owns the persistence interpretation of single linkage. Its filtration
uses edge threshold $2r$ at scale $r$. The threshold in §2.1 here is the
edge length itself. The vertex labels in this roadmap carry a fixed
pseudometric through the entire restriction to marks.

## Exact supplier contracts

### From SpanningTreesAndShortestPaths

- §1.1 and §2.1 supply `SimpleGraph.IsSpanningForest`,
  `SimpleGraph.Connected.isSpanningForest_iff_le_and_isTree`,
  `SimpleGraph.totalWeight`, `SimpleGraph.totalWeight_eq_sum_edgeFinset`,
  `SimpleGraph.IsMinSpanningForest` and
  `SimpleGraph.exists_isMinSpanningForest` for §1.1.
- §2.4 supplies `SimpleGraph.IsMinSpanningForest.exists_le_of_mem_edges`
  for §2.1 and `SimpleGraph.IsMinSpanningForest.ncard_weight_eq` for
  comparison of minimizers in §2.2. The Lean prototype imports the
  `MinSpanningForest.Minimax` and `MinSpanningForest.Weights` modules.

### From Mathlib

- `SimpleGraph.IsTree`, `SimpleGraph.Connected`, `SimpleGraph.completeGraph`,
  `SimpleGraph.IsTree.card_edgeFinset` and `Sym2.lift` give the finite
  graph representation of §1.1. `Relation.ReflTransGen` expresses the
  chain condition of §2.1.
- `PseudoMetricSpace`, `LipschitzWith`, `ProperSpace` and compact closed
  balls give the metric setting of Layer 1. `EuclideanSpace ℝ (Fin 2)`,
  finite sums, inner products, finite-dimensional rank and nullity, and
  compactness of finite products support Layers 3–6. The intrinsic
  distance, chart, variation and lifting theorems are targets here.

## References

The roadmap follows [*The Steiner ratio of the Euclidean plane is
$\sqrt{3}/2$*, v3](https://zenodo.org/records/25219998). Theorem 1
gives the planar result. All three versions state the marked disk
inequality as Theorem 2. The main proof file, `GilbertPollak.lean`, is
identical in v2 and v3.

In v3, §2 treats the bottleneck construction, §§3–5 the extremal argument,
Proposition 9 the rank count, Lemma 10 the lattice estimate, and §§7–8
the passage to planar networks and the graph formulation.

| Zenodo record | Record created (UTC) | Lean 4 proof |
| --- | --- | --- |
| [v1](https://zenodo.org/records/25110118) | 2026-12-12 02:00:18.484578 | No |
| [v2](https://zenodo.org/records/25132127) | 2026-12-12 17:21:07.344376 | Yes |
| [v3](https://zenodo.org/records/25219998) | 2026-12-15 03:07:52.439590 | Yes |

- E. N. Gilbert and H. O. Pollak, [*Steiner minimal trees*](https://doi.org/10.1137/0116001),
  SIAM J. Appl. Math. **16** (1968), 1–29. Formulation of the planar problem.
- D.-Z. Du and F. K. Hwang, [*A proof of the Gilbert–Pollak conjecture on the
  Steiner ratio*](https://doi.org/10.1007/BF01758755), Algorithmica **7**
  (1992), 121–135. The triangular lattice argument and the issue with
  splitting a tree at a terminal are discussed in light of
  [Ivanov and Tuzhilin (2012)](https://doi.org/10.1007/s00453-011-9508-3).
- P. O. de Wet, [*Geometric Steiner minimal trees*](https://hdl.handle.net/10500/1981),
  PhD thesis, University of South Africa, 2008, Chapter 7. Intrinsic
  formulation of the polygon problem.
- Ji Zeng, [*On the Steiner ratio conjecture of Gilbert and Pollak*](https://hexagonmath.org/2612.01790v1),
  Hexagon, 13 December 2026. A separate proposed proof of the sharp
  inequality.

### Reference formalization

The [Lean development](https://github.com/ad-he-nx/gilbert-pollak-lean/tree/738705d43b74dd3577b23b6feb992b02df645be8)
provides a proof to consult. The definitions and results above specify
the mathematical interfaces. The following locators identify proofs of
the less elementary steps.

| Sections | Reference declarations |
| --- | --- |
| §§1.1–1.3 | `Net.toTree`, `TreePrice.toNet`, `Rooted.first_branch`, `rooted_attained` |
| §§2.1–2.3 | `Weights.full`, `Weights.marked_map`, `merge_marks`, `Assembly.good` |
| §§3.1–3.4 | `Flip.metric`, `Flip.decrease`, `polygon_regular_counterexample`, `polygon_bounded` |
| §§4.1–4.3 | `Family.Maximum.motions`, `ExtremalFamily.dimension`, `Family.Maximum.saturate` |
| §§5.1–5.2 | `Lift.control`, `Lift.lower`, `Polygon.all_marks` |
| §§6.1–6.3 | `Sheet.travel`, `lift_plane_net`, `Carries.bound`, `SteinerRatio.theorem_one`, `SteinerRatio.best_constant` |
