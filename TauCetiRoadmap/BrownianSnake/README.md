# Roadmap: the Brownian snake, spatial trees and distances in quadrangulations

**Summary.** Take a Brownian excursion $e$ of duration one. At time $s$ the Brownian snake
is a path $W_s$ of length $e(s)$, starting from zero. Between visits $s\le t$ retain the path
up to the lowest lifetime reached in $[s,t]$. Given the lifetime function, grow an independent
Brownian path from there to length $e(t)$. The tip $Z_s=W_s(e(s))$ is conditionally centered
Gaussian with covariance $\min_{[s,t]}e$. We construct the law of this continuous family of
paths, recover the whole family continuously from the lifetime and tip on the space of
compatible pairs, and prove invariance under rerooting at any fixed contour time.
Two Hölder lifetime excursions agreeing through time $u$ give the same conditional
law of all paths observed through $u$. The occupation measure of the tip is
integrated super-Brownian excursion (ISE).

Give a uniform rooted plane tree with $n$ edges independent uniform edge increments in
$\{-1,0,1\}$, starting with label zero at the root. Read the heights $C_n$ and labels $L_n$
in contour order, interpolating the $2n$ steps over $[0,1]$. For $a_n=(9/(8n))^{1/4}$, prove

$$
(C_n/\sqrt{2n},\,a_n L_n)\ \Longrightarrow\ (e,Z)
$$

in the uniform topology, and convergence of the corresponding stopped paths uniformly
in exploration time. For a uniform rooted planar quadrangulation with $n$ faces and a
conditionally uniform vertex, the maximum distance from that vertex and the empirical
distribution of distances from it, with all distances multiplied by $a_n$, converge jointly to

$$
\left(\max Z-\min Z,\ (Z-\min Z)_*\mathrm{Leb}_{[0,1]}\right).
$$

The scaled distance between two conditionally independent uniform vertices converges in
law to $\max Z$. We also couple any fixed number $m$ of independent uniform contour
steps to independent uniform map vertices. With probability at least $1-2m/(n+2)$
each sampled vertex lies within two graph edges of its corresponding starting corner.

ContinuumRandomTrees supplies the coded real tree, the excursion law and the contour
limit. BienaymeGaltonWatsonTrees supplies the address walk and its Dyck word.
PlanarMaps supplies the labelled trees, their distribution and the
Cori–Vauquelin–Schaeffer (CVS) bijection. StochasticCalculus supplies continuity estimates
for processes indexed by a metric space. The pair limit preserves the contour order needed
to compare the two arcs between visits in the Brownian map construction.

Layer 1 identifies histories with codes. Layer 2 constructs the Gaussian law at a fixed
lifetime and proves the growth rule and prefix locality. Layer 3 mixes over the excursion
and studies symmetry and occupation. Layer 4 treats finite trees and tightness. Layer 5
proves both invariance principles and rerooting in law. Layer 6 passes to the pointed maps.

## Conventions

- $I=[0,1]$, $E=C(I,\mathbb R)$ with the uniform norm, and $\lambda$ is Lebesgue
  probability on $I$. Function spaces carry their Borel laws. Convergence of probability
  laws is tested against all bounded continuous real functions. In Lean, `I` is
  `unitInterval`, and `C(I, ℝ)` is the space of continuous maps.
- Write $[s,t]_{\rm ord}=[s\wedge t,s\vee t]$. Use `codingMin`, `codingDist` and
  `CodedTree.proj` from ContinuumRandomTrees §2.1, with
  $m_g(s,t)=\min_{[s,t]_{\rm ord}} g$,
  $d_g(s,t)=g(s)+g(t)-2m_g(s,t)$ and $p_g:I\to T_g$ the quotient projection.
  Root $T_g$ at $p_g(0)$ when $g$ is nonnegative with both endpoints zero.
- Brownian motion has variance one per unit length. The spatial tree here is **$T_e$**.
  The class `crtClass e` of ContinuumRandomTrees §4.4 uses $T_{2e}$.
  Doubling the lengths multiplies the covariance by two and the labels in law by $\sqrt2$.
- Use $n$ for edges of the tree and faces of its CVS map. The tree has $n+1$ vertices.
  The map has $n+2$. A pointed vertex and the origin of the root dart are separate marks.
  All finite uniform laws count elements of the specified set or isomorphism class space.
- The prototype uses the namespace `TauCetiRoadmap.BrownianSnake`. The README specifies
  the targets. Constants in moment estimates may depend on the displayed moment order.

## Layer 1: Stopped paths and the two continuous codes

### 1.1 The stopped-path space

Write $\mathcal W$ for `TauCeti.MoorePath ℝ`. A path $w$ has length $\zeta_w\ge0$ and is defined on
$[0,\infty)$, constant after $\zeta_w$. Its tip is $w(\zeta_w)$. Prove that `stoppedDist`

$$
d_{\mathcal W}(w,w')=|\zeta_w-\zeta_{w'}|+\sup_{a\ge0}|w(a)-w'(a)|
$$

is a complete metric inducing the existing topology (`exists_complete_metric_stoppedDist`).
Prove `isClosedEmbedding_stoppedPath` for the pair of length and continuous map. Use the
resulting Polish space with its Borel structure. This is the real continuous case of LG,
§IV.4, pp. 55–57.

For the closed image, pass $w(a)=w(a\wedge\zeta_w)$ to the limit by continuous
evaluation. Near a given length all paths are constant above one common finite bound, so
uniform convergence on that compact interval suffices. For a Cauchy sequence, the lengths
are bounded and the same argument gives the uniform limit, which is stopped. The closed
embedding gives `polishSpace_stoppedPath` independently of the choice of metric.

For continuous families $W_i,W:I\to\mathcal W$, prove
`tendsto_iff_uniform_stoppedDist`. Along any filter,

$$
W_i\longrightarrow W\text{ in }C(I,\mathcal W)
\quad\Longleftrightarrow\quad
\sup_{s\in I}d_{\mathcal W}(W_i(s),W(s))\longrightarrow0.
$$

Use the metric above locally with `MetricSpace.replaceTopology`. Compactness
of $I$ identifies the compact-open topology with uniform convergence. Apply
`ContinuousMap.dist_eq_iSup` to compute the distance between families.
For spatial translation use `MoorePath.map` with $y\mapsto x+y$. This keeps the
length and depends continuously on $(x,w)$ by `MoorePath.continuous_map_of_continuous_uncurry`.

*Needs:* Tau Ceti `MoorePath`, its length, target, embedding, evaluation and continuous mapping operations; Mathlib compact-open topology, completeness of continuous maps on a compact domain and Polish spaces.

**Check.** The paths constantly zero of lengths zero and one are at distance one. Their
tips and their constant extensions agree.

### 1.2 Codes and descent to the tree

`GoodContour g` means $g\in E$, $g\ge0$ and $g(0)=g(1)=0$. Write `Compatible g z` if
$z\in E$ and $d_g(s,t)=0$ implies $z(s)=z(t)$ for **all** $s,t$. For any $g\in E$,
a compatible $z$ factors uniquely as a continuous label on $T_g$ composed with $p_g$
(`Compatible.existsUnique_label`). Use that a continuous surjection from a compact space
onto a Hausdorff space is a quotient map.

Give `SnakeCode`, the pairs satisfying both conditions, the subspace topology of $E^2$.
Prove `isGδ_compatible`. For each positive integer $k$ impose the two closed conditions
$d_g(s,t)=0$ and $|z(s)-z(t)|\ge1/k$. Project the resulting closed set along the compact
square of witnesses. The union of these projections is failure of compatibility.
Here $m_g$ is continuous jointly in $g,s,t$ by uniform continuity in the endpoints and
the uniform norm bound in $g$. Together with `isClosed_goodContour` this gives
`isGδ_snakeCode` and `polishSpace_snakeCode`.

*Needs:* ContinuumRandomTrees §2.1; Mathlib compact projections, quotient maps and Polish subspaces.

**Check.** Put $q(t)=\min(t,1-t)$. The codes $(q/k,q)$, $k\ge1$, converge to $(0,q)$.
For the limit every pair of times represents the same vertex. Thus the compatible domain
need not be closed.

### 1.3 Reconstructing the historical paths

A `History` is a continuous map $s\mapsto W_s$ from $I$ to stopped paths, with
$\zeta_0=\zeta_1=0$ and $W_s(a)=W_t(a)$ for $0\le a\le m_\zeta(s,t)$ (`IsHistory`).
All paths share their starting value, which can be any real number. Prove
`isClosed_isHistory` by passing to limits at $a\wedge m_{\zeta_n}(s,t)$.
Read `lifetimeTrace` and `tipTrace` by `historyCode`.

Prove `exists_reconstruction`, a homeomorphism from `SnakeCode` to `History` satisfying
`IsReconstruction`. Its inverse is `historyCode`. For $0\le a\le g(s)$ the forward map is

$$
\tau_g(s,a)=\max\{u\le s:g(u)=a\},\qquad W_s(a)=z(\tau_g(s,a)).
$$

Existence of `lastVisit` follows from the intermediate value theorem and compactness
(`GoodContour.isGreatest_lastVisit`). The path is constant above $g(s)$.
The visits at height $a\le m_g(s,t)$ picked for $s,t$ have the same image in $T_g$.
Conversely the common prefix recovers the formula from any history. This adapts AL,
§2.2, Proposition 8, to a fixed observation interval, allowing a terminal interval of
zero lifetime. We do not track the end of the last positive excursion as a coordinate.

For continuity, let $(g_j,z_j,s_j,a_j)\to(g,z,s,a)$ through codes and clamp each height
to the corresponding lifetime. Any subsequential limit $v$ of the last visits satisfies
$v\le s$, $g(v)=a\wedge g(s)$ and $g\ge g(v)$ on $[v,s]$. Thus $v$ and the last visit
in the limit have equal labels. Compactness gives convergence of the evaluations,
then uniform convergence over $s$ and all heights up to a common bound. This also proves
continuity of each reconstructed history. The inverse uses continuous evaluation and
length. Deduce `polishSpace_history`.

*Needs:* §§1.1–1.2; ContinuumRandomTrees §2.1; Mathlib compactness and the intermediate value theorem.

**Check.** For $g=q$ of §1.2 and $z=-q$, $W_{1/2}(a)=-\min(a,1/2)$. The histories at
$1/4$ and $3/4$ are the same stopped path. A rule retaining only the current tip would
lose the value zero at height zero.

## Layer 2: Brownian labels at a fixed lifetime

### 2.1 Covariance and the admissible domain

Call $g$ `Admissible` if it is a good contour and is Hölder with some exponent $\gamma>0$
and a finite constant. Prove `measurableSet_admissible` by a countable union of closed
bounds with exponents $1/k$ and integer constants. Prove `codingMin_posSemidef` for
**every nonnegative** $g\in E$. At height $h>0$ group the sampled visits with
$g(s_i)\ge h$ by $m_g(s_i,s_j)\ge h$. The quadratic form for that indicator matrix
is the sum over blocks of the squared sums of the coefficients. Integrate over $h$.
LGM, Lemma 4.1, assumes a Hölder excursion. Its level-set proof needs neither endpoint
nor Hölder conditions and allows repeated sample times and singular matrices.

*Needs:* §1.2; ContinuumRandomTrees §2.1; Mathlib `HolderWith` and `Matrix.PosSemidef`.

**Check.** For the polygon with heights $0,2,1,3,0$ at the quarter mesh, the visits at
$1/4,3/4$ give diagonal entries $2,3$ and off-diagonal entry **one**. The smaller of
the two endpoint heights would give two.

### 2.2 A probability kernel on continuous labels

`IsLabelLaw g P` means that the evaluation process on $E$ under $P$ is centered Gaussian
with covariance $m_g$. This implies that $P$ is a probability law. For each admissible
$g$ prove `existsUnique_labelLaw`. Prove `existsUnique_labelKernel`, a Markov kernel
$K:E\to\mathcal P(E)$ with this law at **each** admissible input and $\delta_0$ elsewhere
(`IsLabelKernel`). The default fixes pointwise uniqueness. LGM, Definition 4.1 and the
preceding construction, give the fixed-contour prescription. The measurable family on
the uniform path space is part of this target.

1. Construct the coordinate Gaussian process on $\mathbb R^I$. Its increment variance
   is $d_g(s,t)\le 2C|s-t|^\gamma$ for a Hölder bound $(C,\gamma)$ on $g$.
   For an integer $k$ with $k\gamma>1$ the $2k$-moment is bounded by
   $(2k-1)!!(2C)^k|s-t|^{k\gamma}$. Clamp nonnegative time at one, use the
   continuous modification theorem and restrict to $I$. Transport the finite-dimensional
   laws to $E$. Coordinate measurability suffices for the pairs and the product process.
2. Center and covariance determine each finite Gaussian vector. Evaluation on a countable
   dense subset generates the Borel sets of $E$, so this proves uniqueness.
3. For each finite family of distinct dense times the covariance entries are continuous
   in $g$. Use measurability of `multivariateGaussian` in its parameters, including
   degenerate covariance, and insert the default on the Borel complement. A monotone
   class argument on the finite cylinders gives measurability of $g\mapsto K(g,A)$
   for every Borel $A$. This avoids choosing modifications jointly in $g$.

*Needs:* §2.1; Tau Ceti Gaussian field existence and uniqueness, continuous path laws and Kolmogorov continuity on nonnegative time; Mathlib `IsGaussianProcess`, `measurable_multivariateGaussian` and Markov kernels.

**Check.** At the zero contour all variances vanish, so the law is the point mass at
the zero function. For $g=q$ of §1.2 the labels at $1/4$ and $3/4$ are the same
nonconstant Gaussian variable, of variance $1/4$.

### 2.3 Simultaneous descent, Hölder bounds and branches

For admissible $g$ and $P$ satisfying `IsLabelLaw g P` prove `IsLabelLaw.ae_regular`.
On one event of probability one $z(0)=0$, $z$ is compatible, and for every
$0<\beta<1/2$ some finite $C_\beta$ satisfies

$$
|z(s)-z(t)|\le C_\beta\,d_g(s,t)^\beta\qquad (s,t\in I).
$$

Prove `IsLabelLaw.ae_compatible` separately for every $g$ carrying a label law.
Take a countable dense subset **of the closed relation**
$\{(s,t):d_g(s,t)=0\}$. Zero increment variance there and continuity suffice
(LGM, Remark 4.2). For admissible $g$ descend to $T_g$. To apply metric Kolmogorov–Chentsov, choose
one representative time for each vertex. These evaluations are measurable in $z$,
including in pairs. A time mesh of order $\varepsilon^{1/\gamma}$ covers $T_g$ by
$O_g(\varepsilon^{-1/\gamma})$ balls for $0<\varepsilon\le1$. In the constant case
one ball suffices. Use moments of order $2k$ with exponent $k>1/\gamma$ in tree
distance. The continuous version agrees with the descended label by equality on a
countable dense set. Let $k$ increase, use countably many exponents approaching $1/2$
and use compactness to lower the exponent. The event `TreeRegular` is Borel in the
pair by testing these exponents and integer constants on a countable dense set of
**all** time pairs.

For any good contour carrying a label law, take finitely many oriented segments in
$T_g$ meeting pairwise in at most one point. Prove `IsLabelLaw.branch_increments`.
The oriented label differences are independent centered normals with variances the
segment lengths. Subdivide the finite subtree spanned by the root and their endpoints
at the endpoints and pairwise common ancestors. Run independent normal increments on
these edges. Path sums have covariance $m_g$, hence the required joint law. Segments
of length zero contribute the constant zero.

**Minima on the tree.** For any $g$ carrying a label law and two fixed nonempty
compact sets $A,B\subset I$ with $d_g(s,t)>0$ for every $s\in A,t\in B$, prove
`IsLabelLaw.ae_distinct_minima`. The minima of $z$ on these sets differ almost
surely. Deduce `IsLabelLaw.ae_minimizers_same_vertex`. On one full event every two
visits minimizing $z$ on $I$ have tree distance zero.

Here is a direct Gaussian argument from §2.2. At a fixed $(s,t)\in A\times B$
put $X=z(t)-z(s)$ and $b(r)=\operatorname{Cov}(z(r),X)/d_g(s,t)$. This continuous
function satisfies $b(t)-b(s)=1$. On sufficiently small closed relative
neighborhoods $A',B'$ in $A,B$ we have $\min_{B'}b>\max_{A'}b$. The continuous
residual $y=z-bX$ is independent of $X$ by zero covariance on finite sets and
generation by evaluations. For each fixed $y$ the difference

$$
\min_{B'}(y+bx)-\min_{A'}(y+bx)
$$

increases by at least $h(\min_{B'}b-\max_{A'}b)$ when $x$ increases by $h>0$.
Thus its zero set has probability zero under the
nondegenerate Gaussian law of $X$. The minima are continuous functionals, so
Fubini applies. Choose a finite cover of $A\times B$ by the relative interiors
of these rectangles. Equal minima on $A,B$ would give equal minima on one of
them. Finally take the countable family of pairs of closed intervals with rational
endpoints separated by positive tree distance. Any two visits with positive tree
distance lie in such a pair, including at the endpoints of $I$.

*Needs:* §§1.2, 2.2; ContinuumRandomTrees §§1.1–1.2, §§2.1–2.2; StochasticCalculus §1.1; Tau Ceti Gaussian increment moments and continuous path laws; Mathlib Gaussian vectors, independence, compact extrema and Fubini.

**Check.** In §2.1 the two labels have covariance one. Subtract the label at time
$1/2$ from each. The two increments are independent with variances one and two.
At $g=0$ the label is identically zero almost surely. All times minimize it,
and they represent a single vertex. Disjoint time intervals alone do not ensure
distinct minima.

### 2.4 Erasing and growing a Brownian path

Fix a good contour $g$ with a label law $P$ and deterministic $s\le t$. Write
$W_t(a)$ for `ancestralValue`, the last-visit formula clamped at $g(t)$. Prove
`IsReconstruction.apply_eq_ancestralValue` for every history at all $a\ge0$
by applying §1.3 at $a\wedge g(t)$ and using the Moore stopping rule. With
$m=m_g(s,t)$ and $b=g(t)-m$, prove `IsLabelLaw.regrowth`. The process
$X_a=W_t(m+a)-W_t(m)$, $a\ge0$, is centered Gaussian with covariance
$\min(a,a',b)$, independent of the family $(z(r))_{r\le s}$. This is Brownian motion
stopped at $b$. At $s=0$ it describes the entire path at $t$. For admissible contours
the prefix through $m$ is retained by §1.3, and the earlier histories are recovered
from the earlier labels. This is the deterministic-lifetime transition in LG, §IV.1,
pp. 46–47, specialized to a trivial initial path and Brownian spatial motion.

The selected times are deterministic. For two heights on the branch their covariance
is the smaller clamped height. For any $r\le s$ and any selected height $h\ge m$ up
to $g(t)$, the common height of $p_g(r)$ with the ancestor at $h$ is
$\min(h,m_g(r,t))=m_g(r,t)$. Subtraction gives zero cross-covariance. Apply Gaussian
independence on finite sets and extend to the two product σ-algebras. The fixed-$g$
descent argument in §2.3 uses only continuity and zero variance on the relation, so
the formula also gives continuous stopped paths whenever a label law exists.

*Needs:* §§1.3, 2.2–2.3; ContinuumRandomTrees §2.2; Mathlib independence on product σ-algebras.

**Check.** On the polygon of §2.1 with $s=1/4,t=3/4$, erase one unit of the earlier
path and append a fresh Brownian path of length two. Thus $\operatorname{Var}(X_3)=2$. When $s=t$, the process of displacements is identically zero.

### 2.5 The conditional law up to a fixed time

For $u\in I$ let `stopHistory` send $W$ to $s\mapsto W_{s\wedge u}$ in
$C(I,\mathcal W)$. Use continuous precomposition (`continuous_stopHistory`).
Prove `IsReconstruction.stopHistory_eq`. Codes agreeing in both coordinates on
$[0,u]$ give identical stopped families. The lengths coincide and the clamped
last visit for $s\le u$ uses only values on $[0,s]$.

Given a label kernel $K$ of §2.2, prove `IsLabelKernel.exists_historyKernel`.
Construct a Markov kernel $L$ from $E$ to `History` such that, for every admissible
$g$, the lifetime is $g$ almost surely under $L(g)$ and the tip law is $K(g)$
(`IsHistoryKernel`). Allow arbitrary probability laws off this domain. Extend
the reconstruction measurably to $E^2$ by a constant history outside the Borel
code domain. Push forward $\delta_g\otimes K(g)$ by this extension. Compatibility
almost surely gives both conclusions.

For any such $K,L$ and admissible $g,h$ equal on $[0,u]$, prove
`IsLabelKernel.map_stopAt` and `IsHistoryKernel.map_stopHistory`,

$$
(\mathrm{stopAt}_u)_*K(g)=(\mathrm{stopAt}_u)_*K(h),\qquad
(\mathrm{stopHistory}_u)_*L(g)=(\mathrm{stopHistory}_u)_*L(h).
$$

Here `stopAt` freezes a real path at $u$ (ContinuumRandomTrees §4.2). In the
first equality all finite Gaussian vectors agree since the covariance uses only
interval minima through $u$. For the second, observe lengths on a countable dense
set of times and path values there at a countable dense set of heights. These
observations embed $C(I,\mathcal W)$ measurably into a countable product by
continuity, injectivity and Polishness. For each fixed lifetime the observed
values are evaluations of the stopped tip at deterministic last visits by §2.4.
They use the same evaluation times for both lifetimes. Apply the first equality
and injectivity of pushforward along the embedding.

*Needs:* §§1.1–1.3, §§2.2–2.4; ContinuumRandomTrees §4.2; Tau Ceti Gaussian process and continuous path law uniqueness; Mathlib kernel products, measurable extensions and embeddings of Polish spaces.

**Check.** At $g=q$ of §1.2 and $u=1/2$ the stopped family ends at length
$1/2$, so it lies outside `History`. The stopped lifetime also lies outside
`Admissible`. Substituting it into $K$ would give the zero label path, although
the tip at $u$ under $K(q)$ has variance $1/2$.

## Layer 3: The normalized excursion and its labels

### 3.1 The joint law and its historical realization

`IsSnakeLaw μ` prescribes $\mu(de,dz)=\nu(de)K(e,dz)$ on $E^2$, where $\nu$ makes
the coordinate process a normalized Brownian excursion and $K$ satisfies §2.2.
Prove `existsUnique_snakeLaw` and `IsSnakeLaw.regularity`. This is a probability
measure. Almost surely the excursion is admissible and Hölder of every positive order
below $1/2$. The tip starts at zero, is compatible, is Hölder of every positive order
below $1/2$ in tree distance and below $1/4$ in time. Prove `IsSnakeLaw.existsUnique_history`,
a unique measure on `History` whose image by `historyCode` is $\mu$. It too has mass one.
See LGM, §4.3, and U, §2.4.

Use the Vervaat transform of the continuous Brownian bridge and uniqueness from the
excursion densities. The bridge increment variance for a time gap $r$ is $r(1-r)$.
As in §2.2, take arbitrarily large even moments and identify continuous versions on
a dense set. Rotation at the minimum preserves the Hölder exponents by splitting
intervals at the seam. Integrate the Borel events of §2.3 against $\nu$ and apply
$d_e(s,t)\le 2C|s-t|^\gamma$. Finally restrict the pair law to the Borel domain of
§1.2 and use the homeomorphism of §1.3 in both directions. Equivalently, integrate
any history kernel of §2.5 against $\nu$. Its image by `historyCode` is $\mu$
by the two marginal prescriptions at each admissible lifetime. The conditional
growth rule in §2.4 applies for almost every sampled lifetime.

*Needs:* §§1.2–1.3, §§2.2–2.5; ContinuumRandomTrees §§4.1–4.3, §5.5; Tau Ceti Kolmogorov continuity; Mathlib `Measure.compProd`.

### 3.2 Changing the root and reversing time

For $u\in I$ write $u\oplus t=\{u+t\}$, with braces denoting fractional part.
On compatible codes define `reroot` by

$$
g^{[u]}(t)=d_g(u,u\oplus t),\qquad z^{[u]}(t)=z(u\oplus t)-z(u).
$$

Prove `continuous_reroot` jointly in $u,g,z$ for the following total extension.
Apply `cyclicShift` to `distanceTrace` $t\mapsto d_g(u,t)$ and to $z$. This first
removes linear endpoint drift and then rotates and subtracts the value at $u$.
On a code both inputs are loops. For joint continuity use the uniform bound
$|d_g-d_h|\le4\|g-h\|_\infty$, continuity in the times and translation of continuous
periodic functions.

For every code $p=(g,z)$ prove `reroot_mem`, `reroot_reroot` and
`reroot_endpoints`. Write $R_u p$ for the new pair. It is a code with label
zero at the root and satisfies

$$
R_v(R_u p)=R_{u\oplus v}p,\qquad
R_1p=R_0p=(g,z-z(0)).
$$

Indeed the rerooting isometry in ContinuumRandomTrees §2.2 (LGM, Lemma 3.3)
transports $d_{g^{[u]}}(s,t)$ to $d_g(u\oplus s,u\oplus t)$. This gives
compatibility and the contour composition formula. The two label shifts telescope.
For $u=1$ use equality of the endpoint values of each loop. Thus on codes with
$z(0)=0$ the rotations form a circle action, with inverse $R_{1-u}$
(`reroot_inverse`).

For admissible $g$ and any $u$, prove `IsLabelLaw.reroot`. The new contour is admissible
and the image of its old label law under the indicated label shift is the label law
at $g^{[u]}$. Use the same isometry and polarize the variances of the recentered
Gaussian labels. The distance to a fixed point is 1-Lipschitz in the tree.
Split at the seam for Hölder continuity. Section 5.4 gives invariance of the mixed law.

Prove `IsSnakeLaw.map_reverseCode`. Simultaneous time reversal $t\mapsto1-t$ preserves
$\mu$. Reverse the bridge using its covariance. Its minimum is almost surely unique,
so rotating the reversed bridge to its minimum reverses the excursion. Reflecting the
interval defining $m_e$ gives the reversed conditional covariance.

*Needs:* §§1.2, 2.2–2.3, 3.1; ContinuumRandomTrees §§2.1–2.2, §§4.1–4.2, §5.5; Mathlib Gaussian linear images.

**Check.** Take $g=q,z=-q$ from §1.2 and $u=1/2$. The new contour is $q$ and the
new labels are $q$. Merely rotating the old contour would start it at $1/2$.
With zero contour and constant label one, either endpoint gives the code $(0,0)$.
The original starting value cannot be recovered from recentered labels.

### 3.3 Occupation and the mean of ISE

Define `occupation z` as $z_*\lambda$ and `centerAtMin z` as $z-\min z$. For every $z\in E$
prove `continuous_occupation` in the weak topology and `support_occupation`, with
support $[\min z,\max z]$. Test bounded continuous functions and use that every nonempty
relatively open subset of $I$ has positive measure.

ISE in our convention is `occupation Z`. For every bounded continuous $f:\mathbb R\to\mathbb R$
prove `IsSnakeLaw.mean_occupation`, with $N(0,h)$ of variance $h$,

$$
\mathbb E\!\left[\int f\,d\mathrm{ISE}\right]
=\int_0^\infty 4h\,e^{-2h^2}\left(\int f(x)\,N(0,h)(dx)\right)\,dh.
$$

Condition at a uniform time independent of the pair. For $0<t<1$ the excursion density
at $h>0$ is $\sqrt{2/\pi}\,h^2[t(1-t)]^{-3/2}\exp(-h^2/(2t(1-t)))$.
Substitute $y=(2t-1)/\sqrt{t(1-t)}$ to integrate over $t$. Then
$dy/dt=1/(2[t(1-t)]^{3/2})$ and $1/(t(1-t))=y^2+4$.
Use Fubini with the bound on $f$. Compare LG, §IV.6, Proposition 10 with one sample.

*Needs:* §§2.2, 3.1; ContinuumRandomTrees §4.3; Mathlib probability measures, support, Fubini and Gaussian integrals.

**Check.** The mixing density integrates to one. Its mean $\sqrt{\pi/8}$ gives the
second moment of the mean occupation measure by truncating $x^2$. The convention
$T_{2e}$ would double that value.

## Layer 4: Labelled plane trees and tightness

### 4.1 The interpolated pair and arbitrary visits

Use `LabelledTree n` of PlanarMaps §2.1, with integer labels $\ell$ on addresses, zero at
the root and off the tree. Each edge changes the label by at most one. Write
$v_i$ for `contourAddr T i`, including the root at $i=2n$. For $n>0$, interpolate
$C_n(i/(2n))=|v_i|$ and $L_n(i/(2n))=\ell(v_i)$ linearly. Use `contourFunction` and
`labelContour`, set `labelScale` $a_n=(9/(8n))^{1/4}$, and define `scaledContours` by
$(G_n,Y_n)=(C_n/\sqrt{2n},a_nL_n)$. At $n=0$ the unique tree has zero paths and
we set both scale factors to zero.

Prove `labelContour_grid` and `contourAddr_codingDist`. At any two mesh times $i,j$,
$d_{C_n}(i/(2n),j/(2n))$ equals `addressDist` applied to $v_i,v_j$. Indeed the visits in a
subtree form an interval from first arrival to last departure. Between the two visits
the walk stays in the subtree of the longest common prefix. It visits that prefix,
either at an endpoint or when changing child subtrees. Hence the minimum height is
the prefix length. This extends the first-visit identity of BienaymeGaltonWatsonTrees §2.3.

Prove `scaledContours_mem`. At integer raw height the identity just proved handles all
fibres. At a noninteger height $h$, two visits equivalent for $d_{C_n}$ lie on the two
traversals of the same edge if distinct. Between them the walk cannot go below $h$,
so the child subtree above the crossing is fixed. Both interpolations give the same
label there. Prove `scaledContours_injective` at each size. Recover the Dyck word and
all vertex labels at visits, then use the off-tree convention. At size zero use the
unique tree and labelling directly.

*Needs:* §1.2; BienaymeGaltonWatsonTrees §§1.1, 2.3; ContinuumRandomTrees §§2.1, 3.1, 4.1; PlanarMaps §§1.7, 2.1.

**Check.** The three-edge tree with contour $0,1,2,1,0,1,0$ and labels
$0,1,0,1,0,-1,0$ revisits its first child at steps 1 and 3. At steps $1.5$ and
$2.5$ the raw labels both equal $1/2$. These visits lie inside an edge.

### 4.2 Cyclic rerooting as a permutation

For $0\le k<2n$ put `cornerTime` $u=k/(2n)$. Prove `exists_cornerReroot`.
There is a unique permutation $R_k$ of `LabelledTree n` with

$$
(G_n,Y_n)(R_k x)=\operatorname{reroot}_u((G_n,Y_n)(x)).
$$

Read the same plane tree starting at corner $k$, retaining the cyclic order around
each vertex, and subtract $\ell(v_k)$ from every vertex label. Formally rotate the
contour map by the corresponding dart shift and recover the rooted plane tree by
PlanarMaps §1.7. On the grid, distance from $v_k$ is the new height by §4.1.
It changes linearly along an edge because $v_k$ is a vertex. The labels interpolate
with the same parameter. The labels start at zero, so `reroot_inverse` gives the
inverse rotation $(-k)\bmod 2n$. Injectivity in §4.1 gives uniqueness. This lifts LGM, equation (4), p. 14,
to recentered labels. There are $2n$ corners and $n$ edges.

*Needs:* §§3.2, 4.1; PlanarMaps §§1.7, 2.1.

**Check.** On a single edge labelled $0,1$, rotating one step gives labels $0,-1$
from the new root. Rotating twice restores the original labelled tree.

### 4.3 Uniform increment bounds

Use the uniform law on `LabelledTree n`. Prove `contourAddr_moment` and
`labelContour_moment`. For each integer $p\ge1$ a finite constant $K_p$ works for
all $n$, $0\le i\le j\le2n$ and $s,t\in I$,

$$
\mathbb E[d_T(v_i,v_j)^{2p}]\le K_p(j-i)^p,\qquad
\mathbb E[|Y_n(s)-Y_n(t)|^{4p}]\le K_p|s-t|^p.
$$

Prove `isTightMeasureSet_scaledLabels` on $E$. Use the following route from
LGM, Lemmas 2.13 and 4.4. At $n=0$ both bounds hold with left side zero.

1. The underlying tree is uniform. Reroot at $i$ to replace the distance by the
   height after $j-i$ steps, treating $i=2n$ separately. By reversal it suffices to
   bound the height $H_i$ at $1\le i\le n$ of a uniform Dyck path. Write $S$ for
   simple symmetric walk from zero, $m=2n+1-i$, $r=\lfloor m/2\rfloor$.
   Reverse a nonnegative $k$-step path from zero to $h$, lift it by one and append
   a down-step. This bijects such paths with paths from $h+1$ first hitting zero at
   $k+1$. The hitting-time identity and symmetry of the fair signs give probability
   $2(h+1)\Pr(S_{k+1}=h+1)/(k+1)$ for a nonnegative $k$-step walk ending at $h$.
   Use this for $k=i$ and the reversed final $k=2n-i$ steps. Divide their product
   by the value for $k=2n,h=0$ to obtain the formula of LGM, p. 15,

   $$
   \Pr(H_i=h)=\frac{2(2n+1)(h+1)^2}{(i+1)m}\,
   \frac{\Pr(S_{i+1}=h+1)\Pr(S_m=h+1)}{\Pr(S_{2n+1}=-1)},\qquad h\ge0.
   $$

   With $b_j=\Pr(S_{2j}=0)$, the last two probabilities in the ratio satisfy
   $\Pr(S_m=h+1)\le b_r$ and $\Pr(S_{2n+1}=-1)=b_{n+1}$.
   The ratio $b_r/b_{n+1}=\prod_{k=r+1}^{n+1}2k/(2k-1)\le(n+1)/r\le3$.
   Thus the mass is at most $12(h+1)^2\Pr(S_{i+1}=h+1)/(i+1)$.
   In the moment of order $2p+2$ of the walk only terms with at most $p+1$
   distinct indices survive. This gives the first bound, including the zero gaps.
2. Conditional on the tree, subtracting two labels cancels the shared edges. A sum
   over $d$ remaining independent symmetric increments has $4p$-moment at most
   $c_p d^{2p}$ by the same expansion. Use $a_n^{4p}=(9/(8n))^p$ for $n>0$.
   Within one cell of length $\delta=1/(2n)$, the increment is at most
   $a_n|s-t|/\delta$. Since $(|s-t|/\delta)^{4p}\le(|s-t|/\delta)^p$ there, the
   same bound holds. If the endpoints belong to different cells, use the two partial cells and
   the intervening grid interval.
3. Choose $p>1$ and $0<\alpha<(p-1)/(4p)$. On dyadic edges of length $2^{-j}$
   use the Kolmogorov edge estimate with parameters $(4p,p)$. It bounds the expected
   supremum of the $4p$-powers of the increments divided by $2^{-4p\alpha j}$
   uniformly in $n$ by a constant times $\sum_j2^{(1-p+4p\alpha)j}$. This follows
   by summing the expectations over all edges. Approximate both endpoints by dyadics
   from the scale of their separation onward. The geometric tails give a uniform
   moment bound for the Hölder constant. Use Markov's inequality, $Y_n(0)=0$
   and Arzelà–Ascoli.

*Needs:* §§4.1–4.2; BienaymeGaltonWatsonTrees §2.3; PlanarMaps §§2.1, 4.5; Tau Ceti simple walk endpoints, hitting times and Kolmogorov edge estimate; Mathlib tightness and Arzelà–Ascoli.

## Layer 5: The invariance principle

### 5.1 Conditional characteristic functions

For **any deterministic sequence** of trees $T_n$ with $n+1$ vertices such that
$G_n\to g$ uniformly, condition the uniform labelled tree of size $n$ edges on its
tree being $T_n$. This event has positive mass. For every finite list of times
$s_i\in I$ and real coefficients $\theta_i$ prove `tendsto_condLabel_charFun`,

$$
\mathbb E\!\left[\exp\!\left(\mathrm i\sum_i\theta_i Y_n(s_i)\right)
       \,\middle|\, T_n\right]
\longrightarrow
\exp\!\left(-\tfrac12\sum_{i,j}\theta_i\theta_j m_g(s_i,s_j)\right).
$$

No regularity beyond uniform convergence is required of the limiting contour here.
Round times down to the grid at a cost at most $a_n\sum_i|\theta_i|$ in the phase.
For each edge $b$ on a sampled ancestral line let $c_b$ be the sum of coefficients
of descendants sampled below it. The characteristic function on the grid is the
product of $(1+2\cos(a_nc_b))/3$ over these edges. For large $n$ all factors are
positive and their logarithms are $-a_n^2 c_b^2/3+O(a_n^4c_b^4)$. Only
$O(\sqrt n)$ edges occur by boundedness of the scaled heights. The total error
is $O(n^{-1/2})$. Expanding $\sum_b c_b^2$ counts common edges with multiplicities
and produces the contour minima of §4.1. Pass to the limit by uniform convergence
and the continuity of the minimum in both endpoints. LGM, proof of Theorem 4.3,
works out one and two samples. The edge expansion above treats every finite list.

*Needs:* §§1.2, 4.1; PlanarMaps §§2.1, 4.5; Mathlib characteristic functions and Taylor bounds.

**Check.** An increment has variance $2/3$ and $a_n^2(2/3)\sqrt{2n}=1$ for $n>0$.
Two equal sample times with coefficients $1,-1$ give one on both sides. Treating the
two ancestral lines as independent would generally fail this test.

### 5.2 The joint contour and label limit

Prove `tendsto_scaledContours`. Under the uniform labelled tree law
$(G_n,Y_n)\Rightarrow(e,Z)$ in $E^2$ for the law of §3.1 (LGM, Theorem 4.3, p. 24).
Use a **real** second coordinate. The printed nonnegative product space in that
statement cannot contain the signed labels.

The tree has the Bienaymé–Galton–Watson law with offspring probabilities $2^{-k-1}$
conditioned on $n+1$ vertices. The offspring law has mean one and variance two by
the geometric moment formulas. Its support contains zero and one, so its span is one.
ContinuumRandomTrees §5.3 gives $C_n/\sqrt{n+1}\Rightarrow\sqrt2\,V(b)$ for a standard
bridge $b$. Multiply by $\sqrt{(n+1)/(2n)}$ and use Vervaat's theorem.

Realize the convergent contours on a common probability space with almost sure
uniform convergence. At each size the contour determines the tree by the Dyck word.
Decode on its finite support, choosing a fixed tree of that size elsewhere. On one
full event the realized sequence thus satisfies §5.1. Multiply its conditional
characteristic function by any bounded continuous test of the contour and pass
to expectations by dominated convergence. The limit is the corresponding mixed test
under §3.1. By §4.3 and tightness of a weakly convergent sequence of contour laws,
the joint laws are tight. Every subsequential limit agrees on these tests by continuity.
Taking exponentials of linear combinations of contour evaluations gives all joint
finite-dimensional characteristic functions. Uniqueness on the continuous path space
and Prokhorov compactness conclude the proof.

*Needs:* §§2.2, 3.1, 4.1, 4.3, 5.1; BienaymeGaltonWatsonTrees §§2.3, 4.4; ContinuumRandomTrees §§4.2, 5.3, 5.5; PlanarMaps §4.5; SkorokhodSpace §2.2; Tau Ceti geometric moments and continuous path laws; Mathlib Prokhorov compactness and characteristic function uniqueness.

### 5.3 Convergence of the historical paths

Prove `existsUnique_scaledHistory` and `tendsto_scaledHistory`. Each finite pair
is the code of exactly one history. For any choice of these histories their laws
converge on `History` to the unique historical law of §3.1. Here the topology is
uniform convergence in $d_{\mathcal W}$ over the whole observation interval.

Realize §5.2 almost surely on a common probability space. By §§3.1 and 4.1 the
limit and all the approximations lie in `SnakeCode` on a **single** full event.
Restrict to that event and apply §1.3. The law of each reconstructed history is
identified by its code. Bounded continuous tests then converge by dominated
convergence. The counterexample of §1.2 explains why continuity relative to the
domain is important.

*Needs:* §§1.1–1.3, 3.1, 4.1, 5.2; SkorokhodSpace §2.2; Mathlib dominated convergence.

### 5.4 Rerooting the normalized snake

For every fixed $u\in I$ prove `IsSnakeLaw.map_reroot`, equality in law of
$(e^{[u]},Z^{[u]})$ and $(e,Z)$. For $u<1$ and $n>0$ rotate by
$k_n=\lfloor 2nu\rfloor$. This preserves the discrete law by §4.2. In the common
realization of §5.2 take the limit using joint continuity in §3.2. At $u=1$ use
$u=0$. The remark after LW, Theorem 2.3, derives the fixed-time identity from the
integrated rerooting formula and continuity. This route uses the finite permutations.

*Needs:* §§3.1–3.2, 4.2, 5.2; SkorokhodSpace §2.2.

**Check.** A time chosen from the path can behave differently. At a minimum of the
tip, all recentered labels are nonnegative. At any fixed interior time the original
tip is negative with probability $1/2$ by its conditional Gaussian law and positivity
of the excursion there.

## Layer 6: Distances from a uniform vertex

### 6.1 Vertex sampling, radius and profile on pointed classes

For $n\ge1$ use `PointedQuad`, the rooted pointed planar quadrangulation classes on
$4n$ darts. Write $v_*$ for the distinguished vertex. On each representative define
`pointedStatsRep` by

$$
R_n=a_n\max_{v} d(v_*,v),\qquad
P_n=\frac1{n+2}\sum_{v}\delta_{a_n d(v_*,v)}.
$$

Use `uniformValues` to retain multiplicities. Prove `pointedStats_mk`, so `pointedStats`
on the quotient agrees with these formulas on every representative. Relabelling
induces a graph isometry, and changing the pointing dart within its vertex leaves
the base point fixed.

For every equivalence satisfying `IsCVSEquiv` and either sign prove `pointedStats_cvs`.
Write $z=Y_n$ and $z_{\min}=\min z$. On the image of the labelled tree the statistics are

$$
R_n=\max z-z_{\min}+a_n,\qquad
P_n=\frac{1}{n+2}\left(\delta_0+\sum_{v\in T}\delta_{a_n(\ell(v)+1)-z_{\min}}\right).
$$

Apply the CVS vertex correspondence and its distance formula (LGM, Proposition 5.8).
Every tree vertex appears on the contour and linear interpolation preserves the extrema.

**Sampling before taking distances.** For step $i$ from $v_i$ to $v_{i+1}$
let `stepChildCorner` choose the corner at the deeper endpoint. Use $i+1$
modulo $2n$ on an ascent and $i$ on a descent. Prove `stepChildCorner_spec`.
The selected address $c_i$ is a nonroot vertex and every nonroot vertex is
selected twice, once on each traversal of its parent edge. For all $s$ with
$2ns\in[i,i+1]$ we have $|L_n(s)-\ell(c_i)|\le1$ by linear interpolation.

Work in the CVS closure $Q$ of the contour map, before numbering the darts.
Write $b_i$ for the map vertex at the outgoing end of corner $i$ and $b(c_i)$
for the vertex at the selected corner. Prove `cvsSampleVertex_spec`. First,
$d_Q(b_i,b(c_i))\le2$. On a descent the displacement is zero. On an ascent
with equal endpoint labels apply the directed contour estimate of PlanarMaps
§2.4 at one step (LGM, Proposition 5.9(i)). For unequal labels use whichever
traversal of this edge goes from higher to lower label. The next corner
is the successor, so the two endpoints are adjacent in $Q$.

For any minimal corner $d_0$, the arriving end of its arc represents $v_*$.
Let `cvsSampleVertex` take a uniform step $i$ and an independent uniform integer
$j\in\{0,\ldots,n+1\}$. Return $v_*$ for $j=0$, the tree root $b_0$ for $j=1$
and $b(c_i)$ otherwise. Every vertex has exactly $2n$ preimages. For $m\ge0$
independent input pairs $(i_k,j_k)$ prove that the outputs $V_k$ have the uniform
law on $V(Q)^m$, with replacement, and

$$
\Pr\{\exists k:\ d_Q(b_{i_k},V_k)>2\}\le\frac{2m}{n+2}.
$$

Use the product count and the union bound on the replacements. A uniform
time $U$ supplies the uniform step $i=\min(\lfloor 2nU\rfloor,2n-1)$.
Then $2nU\in[i,i+1]$ even at $U=1$.
Relabelling the darts for either root orientation transports this coupling
isometrically. In particular every pairwise distance changes by at most four
on the simultaneous good event.

Prove `profile_le_cvs`, the deterministic Lévy–Prokhorov bound

$$
d_{\rm LP}(P_n,(z-z_{\min})_*\lambda)\le 2a_n+\frac{2}{n+2}.
$$

Use the one-mark coupling with $U$. Outside the replacements, the selected child's
scaled label differs from $z(U)$ by at most $a_n$ by `stepChildCorner_spec`.
The pointed distance has one additional shift $a_n$. The replacement probability
is $2/(n+2)$. Apply both neighborhood inequalities with an arbitrarily small
extra radius and pass to the infimum.

*Needs:* §§3.3, 4.1; BienaymeGaltonWatsonTrees §2.3; ContinuumRandomTrees §3.1; PlanarMaps §§1.3, 1.5–1.7, 2.1–2.4; Mathlib finite uniform measures and Lévy–Prokhorov distance.

**Checks.** With one edge and both labels zero the three raw distances are $0,1,1$.
Both corners point to $v_*$, so the step from the root to the child attains the
two-edge bound. Of the six pairs $(i,j)$, two give each vertex. With labels $0,1$
the distances from $v_*$ are $0,1,2$. On a star with $n$ leaves the root takes half
the starting corners of contour steps but only $1/(n+1)$ of the uniform tree mass.

### 6.2 Joint limit of the two statistics

For a uniform rooted planar quadrangulation with $n$ faces and a conditionally uniform
point $v_*$ prove `tendsto_pointedStats`,

$$
(R_n,P_n)\ \Longrightarrow\ (\max Z-\min Z,\ (Z-\min Z)_*\lambda)
\quad\text{in }\mathbb R\times\mathcal P(\mathbb R).
$$

The Lean sequence starts at one face by using $n+1$ throughout the finite sample.
LGM, Theorem 6.1(i),(iii), gives the two marginal conclusions. For the joint claim,
use PlanarMaps §4.5 to work with a uniform labelled tree and independent fair sign.
Realize the codes of §5.2 with almost sure uniform convergence. At each size recover
the labelled tree from its code by §4.1 on its finite support. Both statistics are
independent of the choice of sign by §6.1. The extrema are continuous in uniform norm.
Apply §3.3 to the translated labels and use the two vanishing errors of §6.1.
This gives simultaneous convergence in that realization, hence the joint assertion.

*Needs:* §§3.3, 4.1, 5.2, 6.1; PlanarMaps §§2.3, 4.5; SkorokhodSpace §2.2; Mathlib Lévy–Prokhorov metrization of weak convergence.

### 6.3 Two independent uniform vertices

Under the law of §6.2 sample $v_{**}$ independently of $v_*$ given the quadrangulation,
uniformly with replacement. Prove `tendsto_dist_uniform_pair`,

$$
a_n d(v_*,v_{**})\ \Longrightarrow\ \max Z .
$$

Indeed the conditional integral of any bounded continuous test given the pointed map
is its integral against $P_n$. By §6.2 the limiting expectation is that of the test
at $Z(U)-\min Z$ for an independent uniform $U$. For fixed $u$, $Z(u)-\min Z$ is
the negative minimum of the recentered labels. Use §5.4 and then the symmetry
$Z\overset d=-Z$ from the centered conditional Gaussian law. Integrate over $u$
(LGM, Theorem 6.1(ii)).

*Needs:* §§2.2, 3.1–3.2, 5.4, 6.2; PlanarMaps §4.5; Mathlib weak convergence and Fubini.

**Check.** The conditional mass at distance zero is $1/(n+2)$. Sampling distinct
vertices would discard it.

## Downstream consumers

- The Brownian map construction needs the **ordered** pair of §5.2. It uses both
  contour arcs for comparisons of distances and the fibres of $d_e$ for tree
  identifications. Neither arc can be recovered solely from the marginal law of a label.
  The coupling of §6.1 compares distances among several marks. The radius and
  two-point law of §§6.2–6.3 provide tests for a proposed metric limit. The
  corresponding two-point identity for the candidate chain metric in U,
  Corollary 7.3, uses the metric identification for quadrangulations.
- To study a path reaching a prescribed spatial level, §1.3 gives the whole ancestral
  path and §5.3 provides a topology controlling it. Continuity of a first hitting
  time at the paths in question needs a separate argument.
- A duration disintegration of snake excursions can specify its duration-one law by
  §3.1. Section 2.5 gives the conditional locality needed to lift comparisons of
  lifetime laws on fixed prefixes to the observed histories.

## Scope and ownership

This roadmap treats one-dimensional spatial Brownian motion, a normalized excursion
and the uniform labelled trees used by CVS. The deterministic statements allow
intermediate zeros and flat pieces. Only the deterministic transition conditional
on a fixed lifetime is claimed in §2.4. Restart from an arbitrary stopped path needs
the old path below all heights subsequently visited. The σ-finite excursion law,
exit measures, the special Markov property at a spatial boundary, positive conditioning
and rerooting at a random minimum lie outside this scope. Section 2.3 identifies
a unique minimizing vertex. Uniqueness of the minimizing time under the normalized
law is a separate question. Identifying all limiting map distances and proving
convergence of the metric spaces also remain separate.

The individual path is the existing Moore path, with zero lifetime allowed.
DGFloer §2.1 concerns Moore loops and fibrations. Here the additional structures are
the stopped metric, its Borel space and continuous families satisfying the prefix
condition. SecondOrderRandomFields §1.2 supplies the general Gaussian construction
through the implemented coordinate theorem. GaussianFieldsSupremaAndExcursions
§§1.1–2.3 studies general covariance metrics and entropy criteria. Here the new
estimate uses the coding map and a covering bound on its quotient. The occupation
law agrees with ClassicalErgodicTheory §3.4a at length one by extending the function
constantly beyond the endpoints and pushing restricted Lebesgue measure through
the inclusion of $I$. The Gaussian mixture and the translated map profile are specific
to this roadmap.

ContinuumRandomTrees §3.2 uses the two traversals per child to compare tree
measures in tree distance. Section 6.1 here controls the displacement in the
quadrangulation and samples the full vertex set, including the extra point.
The finite tree and all CVS structures keep their supplier meanings. At the level
of the underlying ordered tree, the recursive identification with `TauCeti.PlaneTree Unit`
puts `()` at each node and maps the ordered child list recursively. Forgetting the unit
labels inverts it. Both vertex enumerations put the root first and prefix the children
by $1,2,\ldots$, so the same address function carries the integer labels. The
discrete results here concern their **joint** convergence with the contour, with
no second definition of the contour or the bijection.

## Exact supplier contracts

### From Mathlib

- `ContinuousMap` with the compact-open topology, `MetricSpace.replaceTopology`,
  `ContinuousMap.dist_eq_iSup`, Borel structures, compactness, `HolderWith`,
  Polish spaces and the Arzelà–Ascoli theorem for the path arguments.
- `Matrix.PosSemidef`, `ProbabilityTheory.IsGaussianProcess`, `gaussianReal` with
  nonnegative variance, `measurable_multivariateGaussian`, `IndepFun` and `iIndepFun`
  for Gaussian laws and independence. Use `Kernel`, `IsMarkovKernel` and
  `Measure.compProd` to combine the conditional law with the excursion. Use
  `MeasurableEmbedding.exists_measurable_extend`, `Kernel.id_prod_apply'`,
  `Kernel.map_apply` and `Continuous.measurableEmbedding` for §2.5.
- `uniformOn` and `cond` for finite laws, `Measure.uniformOfFinset` for empirical
  probabilities, `charFun` and its uniqueness theorem for the conditional limit,
  plus Fubini, dominated convergence and change of variables.
- `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`,
  `isCompact_closure_of_isTightMeasureSet` and `isTightMeasureSet_of_isCompact_closure`
  for weak convergence and tightness on the Polish path spaces. Use
  `levyProkhorovDist` and `LevyProkhorov.probabilityMeasureHomeomorph` on the real line.

### From Tau Ceti

- `TauCeti.Topology.PathSpace.Moore` has `MoorePath`, `MoorePath.apply_min_length`,
  `MoorePath.isEmbedding_length_toContinuousMap`, `MoorePath.continuous_iff`
  and continuous length, target and evaluation. Use these for §§1.1, 1.3 and
  2.5, and `MoorePath.map` with `MoorePath.continuous_map_of_continuous_uncurry`
  for translation in §1.1.
- `TauCeti.Probability.RandomField.GaussianField.Basic` has
  `TauCeti.exists_isGaussianProcess_coord` for a positive semidefinite covariance and
  `TauCeti.map_eq_of_isGaussianProcess` for equality of product laws with equal means
  and covariances. For continuous paths use `TauCeti.Probability.Process.PathLaw.Continuous`,
  in particular `TauCeti.existsUnique_continuousMap_measure_forall_finset_map_restrict_eq`,
  `TauCeti.continuousMap_measure_ext_of_forall_finset_map_restrict_eq` and
  `ContinuousMap.borel_eq_iSup_comap_eval_of_dense`.
- Under `TauCeti.Probability.Process.Kolmogorov` use `Basic` for
  `ProbabilityTheory.isKolmogorovProcess_of_hasLaw_sub_gaussianReal` on tree vertices,
  `Chentsov` for `ProbabilityTheory.IsKolmogorovProcess.exists_continuous_modification`
  on nonnegative time, and `Edges` for
  `ProbabilityTheory.IsAEKolmogorovProcess.lintegral_iSup_edist_div_pow_rpow_le`.
  In §4.3 take $2^j$ edges of length $2^{-j}$ with weight $2^{-\alpha j}$.
  The increment parameters are $(4p,p)$.
- In the namespace `TauCeti.Probability`, use `IsSimpleRandomWalk.hasLaw_steps_fin`
  and `IsSimpleRandomWalk.measure_partialSum_eq` from `TauCeti.Probability.RandomWalk.Simple`
  and `TauCeti.Probability.RandomWalk.Endpoints`, and `natCast_mul_measure_firstHit_eq`
  from `TauCeti.Probability.RandomWalk.HittingTime`.
  Apply them to independent fair signs on the product space in §4.3. The steps
  are identically distributed and bounded below by $-1$.
  `TauCeti.Probability.Distributions.Geometric.Basic` gives
  `integral_id_map_cast_geometricMeasure` and `variance_id_map_cast_geometricMeasure`
  for §5.2.

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

- §1.1 supplies the finite ordered trees, their size and vertices in address order.
- §2.3 supplies the address walk `contourAddresses`, its depth interpolation
  `contourFunction`, reversal, `commonPrefixLength` and the equivalence with Dyck
  words of semilength the edge count. The arbitrary-visit proof is in §4.1 here.
- §4.4 identifies geometric offspring conditioned on $n+1$ vertices with uniform
  plane trees. We take the parameter $1/2$.

### From TauCetiRoadmap.ContinuumRandomTrees

- §§1.1–1.2 supply segments and the rooted intersection and distance formulas.
  §§2.1–2.2 supply `codingMin`, `codingDist`, the compact quotient `CodedTree` and
  its continuous projection, the real-tree and common-ancestor results for good
  contours, and the isometry for a deterministic rotation of the root.
- §3.1 supplies `TreeVertex` and `addressDist`. §4.1 supplies interpolation and the
  cyclic shift with drift correction, as well as the Vervaat transform.
- §4.2 supplies `stopAt` on $E$ for §2.5. §§4.2–4.3 supply the centered bridge
  of covariance $s\wedge t-st$, its unique
  minimum almost surely, `IsNormalizedExcursion` and uniqueness from the densities.
  §5.5 identifies the Vervaat transform of the bridge with this law.
- §5.3 supplies the contour component of `tendsto_lukasiewicz_height_contour` for
  critical offspring with positive finite variance and span one, using a standard
  bridge. We use the geometric law and convert vertex scaling to edge scaling in §5.2.

### From TauCetiRoadmap.PlanarMaps

- §§1.3, 1.5–1.7 supply `PointedRootedClass`, the quadrangulation predicate, graph
  distance, `contourAddr` and the correspondence of plane trees with rooted tree
  maps, with vertices identified by contour addresses.
- §2.1 supplies `LabelledTree` and the bijection from labels to edge increments.
  §§2.2–2.4 supply the closure, `IsCVSEquiv`, `exists_cvs_equiv`, the decomposition
  of vertices into tree vertices and one point, `closureMap_tree_dist` and
  `closureMap_tree_dist_le_contour_min`. Section 6.1 uses the successor arcs
  on the closure and the graph isometry under transport.
- §4.5 supplies the tree marginal of a uniform labelled tree and the uniform pointed
  law, both as the CVS image with an independent sign and as a uniform rooted
  quadrangulation with a uniform vertex. The conditional product law for labels
  follows on a fixed tree by §2.1 since the two signs have identical weights.

### From TauCetiRoadmap.StochasticCalculus

§1.1 supplies metric-parameter Kolmogorov–Chentsov with measurable pairs and complete
target. The parameter space in §2.3 is compact, the target is real, the covering
exponent is $1/\gamma$, and the moment parameters $(2k,k)$ give all exponents
below $(k-1/\gamma)/(2k)$ for $k>1/\gamma$.

### From TauCetiRoadmap.SkorokhodSpace

§2.2 supplies `exists_tendsto_ae_of_tendsto` for weak convergence on a Polish space.
Use it on $E$ in §5.2, then on $E^2$ in §§5.3–5.4 and §6.2.

## Prior work

The proof of §4.1 can also use the arbitrary-visit argument in
[Random trees in Lean, `BGW/Tree/ContourMetric.lean`, revision `2c870a6`](https://github.com/igor-kortchemski/random-trees-lean/blob/2c870a62a4ce3c51a451342f7d4431b7d3a559c1/BGW/Tree/ContourMetric.lean#L187-L209),
`BGW.PlaneTree.lca_visit_between_contour_visits` and
`BGW.PlaneTree.lca_prefix_vertexContour_between_visits`. The target here is stated
on the suppliers' address walk and interpolated functions.

## References

- **LGM.** J.-F. Le Gall and G. Miermont,
  [Scaling limits of random trees and planar maps](https://arxiv.org/pdf/1101.4856v2),
  arXiv:1101.4856v2 (2012). Equation (4) and Lemma 2.13, pp. 14–15, Lemma 3.3,
  p. 18, Lemma 4.1, Definition 4.1, Remark 4.2, Theorem 4.3 and Lemma 4.4,
  pp. 22–27, Theorem 5.5, Corollary 5.7 and Proposition 5.8, pp. 33–34,
  Proposition 5.9(i), p. 35, and Theorem 6.1 and proof, pp. 37–38.
- **LG.** J.-F. Le Gall,
  [Spatial branching processes, random snakes and partial differential equations](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Book-Zurich.pdf),
  ETH Zürich lectures, Birkhäuser (1999), author's version. Chapter IV, §1,
  pp. 45–47, §4, Proposition 5, pp. 55–57, and §6, Proposition 10, pp. 63–64.
- **AL.** C. Abraham and J.-F. Le Gall,
  [Excursion theory for Brownian motion indexed by the Brownian tree](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/excursion-theory-final.pdf#page=10),
  final author version, §2.2, Proposition 8, pp. 9–10.
- **U.** J.-F. Le Gall,
  [Uniqueness and universality of the Brownian map](https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/AOP792.pdf#page=13),
  Annals of Probability 41 (2013), 2880–2960, §2.4, pp. 2891–2893,
  and Corollary 7.3 and proof, pp. 2938–2939.
- **LW.** J.-F. Le Gall and M. Weill,
  [Conditioned Brownian trees](https://arxiv.org/pdf/math/0501066v1#page=11),
  arXiv:math/0501066v1 (2005), §2.3, Theorem 2.3 and the remark on normalized
  excursions, pp. 11–12.
