# Roadmap: real trees and the Brownian continuum random tree

**Summary.** This roadmap builds compact real trees and the Brownian continuum random tree (CRT),
and proves that large random plane trees, suitably rescaled, converge to it. A real tree is a
nonempty metric space in which any two distinct points are joined by a unique arc, and that arc is
a geodesic segment. Every continuous function `g ≥ 0` on `[0, 1]` with `g(0) = g(1) = 0` codes a compact
real tree `T_g`: the quotient of `[0, 1]` by the pseudometric
`d_g(s, t) = g(s) + g(t) − 2 min_{[s ∧ t, s ∨ t]} g`, rooted at the class of `0` and carrying the
image of Lebesgue measure. With edge length `a ≥ 0`, a plane tree with `n` vertices and uniform
vertex measure is within rooted Gromov–Hausdorff–Prokhorov distance `2a + 1/n` of the tree coded
by its contour multiplied by `a`. The CRT is `T_{2e}`, where `e` is the normalized Brownian
excursion, obtained from the Brownian bridge by cyclically shifting it to its minimum.

Headline theorems:

- **Coding.** `T_g` is a compact real tree, and `g ↦ T_g` is Lipschitz: the Gromov–Hausdorff
  distance between `T_g` and `T_h` is at most `2 ‖g − h‖∞`, and the rooted
  Gromov–Hausdorff–Prokhorov distance, with the mass measures, at most `6 ‖g − h‖∞`. A nonempty
  geodesic metric space is a real tree exactly when it satisfies the four-point condition, and
  compact real trees form a closed set for the Gromov–Hausdorff distance.
- **Vervaat's theorem.** The standard Brownian bridge on `[0, 1]` attains its minimum at a single
  time almost surely, and shifting it cyclically to that time gives a normalized Brownian
  excursion: a process whose marginals at times `0 < t_1 < ⋯ < t_p < 1` have the Itô–McKean
  densities.
- **Invariance principles.** Let `ν` be a critical offspring law with finite variance `σ² > 0`
  whose support generates `ℤ` (span `1`), and `T_n` the Bienaymé–Galton–Watson (BGW) tree of `ν`
  conditioned to have `n` vertices. Its Łukasiewicz path divided by `σ √n`, its height function
  divided by `√n` and its contour function divided by `√n`, all linearly interpolated, converge
  jointly in distribution in `C([0, 1])³` to `(e, (2/σ) e, (2/σ) e)`. Before the cyclic shift,
  `n` independent offspring numbers conditioned on adding up to `n − 1` give an interpolated
  Łukasiewicz path that, divided by `σ √n`, converges in distribution in `C([0, 1])` to the
  Brownian bridge.
- **Aldous's theorem.** `T_n` with graph distances multiplied by `n^(−1/2)`, rooted, with the
  uniform probability measure on its vertices, converges in distribution in the rooted
  Gromov–Hausdorff–Prokhorov space to `(2/σ) T_e = T_{(2/σ) e}`.

The roadmap builds on BienaymeGaltonWatsonTrees, whose plane trees, Łukasiewicz paths, height and contour
functions, discrete Vervaat transform and size-conditioned laws it rescales, and on
GromovHausdorffProkhorov, whose rooted class space and estimates for spaces parametrized by one
probability space are the state space and the main tool of Layers 2–5. StochasticCalculus supplies
the Brownian bridge, Wiener measure and Donsker's theorem in `C([0, 1])`, and LocalLimitTheorems
the lattice local limit theorem that turns Donsker's theorem into its conditioned forms. The
real trees of Layer 1 are, at `Λ = ℝ`, the `Λ`-trees of FreeGroupsAndLimitGroups, and their arcs
are those of ArcwiseConnectedness.

Layer 1 defines real trees, proves the four-point characterization, the ancestral order of a
rooted real tree, the bridge with `Λ`-trees and closedness under Gromov–Hausdorff limits. Layer 2
codes trees by continuous functions, with their mass measures, and proves the Lipschitz bounds and
the measurability of the coding. Layer 3 realizes rescaled plane trees as rooted measured metric
spaces and compares them with the trees coded by their contours. Layer 4 defines the continuous
Vervaat transform, obtains a Brownian bridge from Wiener measure, proves that the bridge has a
unique minimum, defines the normalized excursion through its marginals and the CRT. Layer 5 proves the conditioned invariance principles,
Aldous's theorem and Vervaat's theorem.

## How to read the build

Each numbered target ends with a *Needs:* line naming the targets and suppliers that its statement
and its route use; every claim carries a source locator in parentheses or says that it is proved
here. `LG` is Le Gall's survey, `LGM` the lecture notes of Le Gall and Miermont, `ADH` the article
of Abraham, Delmas and Hoscheit, `K` Kortchemski's article, `V` Vervaat's, `Ka` Kaigh's, `Li`
Liggett's, `A3` Aldous's third CRT article, `MM` the article of Marckert and Mokkadem and `DLG` the
monograph of Duquesne and Le Gall, all listed under References. Page numbers are the printed
journal pages for LG, V, Ka, Li, A3 and MM; for LGM, ADH and K they are those of the arXiv version
named in the References. For DLG, equation numbers, like page numbers, are those of the authors'
revised version; its theorem numbers agree with the monograph's. `Suggested.lean` states the headline
theorems of each layer and declares every Lean name that this README gives as the roadmap's own.

## Conventions

- **Real trees.** `IsRealTree T` for a Mathlib `MetricSpace T` is LG, Definition 2.1, p. 270,
  without its compactness clause: `T` is nonempty, for all `a, b` there is a unique isometry
  `f : [0, d(a, b)] → T` with `f 0 = a` and `f (d(a, b)) = b`, and every injective path (Mathlib's
  `Path a b`, injective) has the range of that isometry. Nonemptiness is part of the definition, as
  in Mathlib's `PathConnectedSpace` and in the `Λ`-tree axioms of FreeGroupsAndLimitGroups 9.2.
  Every theorem below that involves Gromov–Hausdorff distances, measures or coding assumes
  compactness. `treeSegment a b`, the set of `x` with `d(a, x) + d(x, b) = d(a, b)`, is the segment
  `[[a, b]]` of a real tree. A rooted real tree is a real tree with a point `ρ`; no structure bundles
  the two. Geodesic spaces are Tau Ceti's `TauCeti.IsGeodesicSpace`: any two points `x, y` are joined
  by `γ : ℝ → T` with `γ 0 = x`, `γ 1 = y` and `d(γ s, γ t) = |s − t| d(x, y)` on `[0, 1]`
  (`TauCeti.IsGeodesicSegment`). For `x ≠ y`, `u ↦ γ(u / d(x, y))` is an isometry from
  `[0, d(x, y)]` sending `0` to `x` and `d(x, y)` to `y`. Conversely, such an isometry `f` gives the
  geodesic path `s ↦ f(d(x, y) s)` on `[0, 1]`, and its extension to `ℝ` by Mathlib's `IccExtend`,
  constant outside `[0, 1]`, is a geodesic segment from `x` to `y`
  (`TauCeti.mem_geodesicPaths_iff_isGeodesicSegment`). For `x = y` the isometry from `[0, 0]` is
  the point `x`; a witness `γ` is then constrained only on `[0, 1]`, where it is constant, and is
  arbitrary outside.
- **Coding functions.** A coding function is an element of `C(I, ℝ)`, `I = [0, 1]`, with the
  uniform norm. `codingMin g s t` is `m_g(s, t)`, the minimum of `g` on `[s ∧ t, s ∨ t]`, and
  `codingDist g s t = g s + g t − 2 m_g(s, t)`; this is a pseudometric for every continuous `g`.
  `CodedTree g` is the separation quotient of `[0, 1]` for `d_g` (Mathlib's `SeparationQuotient`,
  which is a `MetricSpace`); `CodedTree.proj g` is `p_g`, `CodedTree.root g = p_g(0)` the root and
  `CodedTree.mass g` the image of Lebesgue measure under `p_g`. The real-tree statements assume
  `g ≥ 0` and `g(0) = g(1) = 0`, as LGM, §3.2, p. 16. LG, §2.2, p. 272, codes on `[0, ∞)` by
  functions of compact support; the restriction to `[0, 1]` of such a function supported in
  `[0, 1]` codes the same tree.
- **Plane trees** are BienaymeGaltonWatsonTrees' `PlaneTree`, with Ulam–Harris addresses (`vertices`,
  root `[]`), `size`, Łukasiewicz path `lukasiewiczPath`, height sequence `heights` and contour
  sequence `contour`, following LG, §1.1. The height function is `H_0, …, H_{n−1}` with `H_n = 0`
  (LG, p. 265), and the contour function `contourFunction t` runs the contour on `[0, 1]` at speed
  `2(n − 1)`. Rescaled paths: the Łukasiewicz path is divided by `σ √n` and interpolated at speed
  `n`, the height function divided by `√n` and interpolated at speed `n`, the contour function
  divided by `√n`. A3, Theorem 23, p. 280, numbers the raw contour values `C_0, …, C_{2(n−1)}` as
  `1, …, 2n − 1`, samples them at the times `i/(2n)`, sets the endpoint values `0` and interpolates
  linearly: with edge length `σ n^(−1/2)`, A3's path is
  `t ↦ σ n^(−1/2) C(clamp(2nt − 1, 0, 2(n − 1)))`, with `C` the interpolated raw contour, while
  `contourFunction t` at `t` is `C(2(n − 1)t)`. The two raw times differ by at most one step, and
  `C` is `1`-Lipschitz in raw time, so after the same amplitude scaling the two paths differ by at
  most `σ n^(−1/2)` in the uniform norm and have the same limits.
- **Rescaled plane trees.** `scaledTree t a` is the separation quotient of the vertices of `t` for
  `|a|` times the graph distance `addressDist`, rooted at `[]` (`scaledRoot`) and carrying the
  uniform probability measure on the vertices (`uniformVertex`). For `a ≠ 0` it is the vertex set
  with `|a| d_gr`; for `a = 0` it is a single point.
- **Classes.** Rooted measured classes live in GromovHausdorffProkhorov's `RootedGHPSpace`, with
  its conventions: the measure lives on the whole compact carrier, the cost is the sum of the
  Hausdorff distance, the Lévy–Prokhorov distance and the distance of the roots, and distances are
  real numbers. `codedTreeClass g` and `scaledTreeClass t a` are the classes of the two families
  above.
- **Offspring laws** follow BienaymeGaltonWatsonTrees and PopulationDynamics: `ν : Measure ℕ` with
  `[IsProbabilityMeasure ν]`, critical when `offspringMean ν = 1`, of finite variance
  `σ² = Var[fun k ↦ (k : ℝ); ν] > 0`, and aperiodic when `offspringSpan ν = 1`. These are the
  hypotheses of A3, Theorem 23, p. 280. The statements assume `0 < Var[fun k ↦ (k : ℝ); ν]` and no
  separate `MemLp (fun k ↦ (k : ℝ)) 2 ν`, which it implies: without a second moment the real
  variance is the junk value `0` (`memLp_of_variance_pos`, proved from Mathlib's
  `memLp_two_of_variance_ne_zero`). PopulationDynamics'
  `IsGaltonWatson` is the Bienaymé–Galton–Watson process; BienaymeGaltonWatsonTrees 3.3
  identifies it with the generation sizes of the BGW tree. A critical law with `σ² > 0` has
  `ν{0} > 0` and `ν{k} > 0` for some `k ≥ 2`, since a law of mean `1` without mass at `0` is `δ_1`.
- **Brownian objects.** Laws of continuous processes are laws on `C(I, ℝ)` with the Borel
  σ-algebra of the uniform norm (Mathlib's `ContinuousMap.measurableSpace`). The standard
  Brownian bridge is StochasticCalculus 1.4's; the statements take it as a random variable
  `b : Ω → C(I, ℝ)` that is a centred Gaussian process (Mathlib's `IsGaussianProcess`) with
  covariance `s ∧ t − s t`. `Suggested.lean` abbreviates this hypothesis as `IsBrownianBridge`; it
  is not a definition of this roadmap. It does not ask for `IsProbabilityMeasure P`, which the
  Gaussian clause gives (`IsBrownianBridge.isProbabilityMeasure`, proved from Mathlib's
  `IsGaussianProcess.isProbabilityMeasure`). Theorems about limits in law are stated for every such
  `b`, on every probability space. One exists (`exists_isBrownianBridge`, 4.2): the coordinate
  process under the image of StochasticCalculus 1.2's Wiener measure by `ω ↦ (t ↦ ω(t) − t ω(1))`
  on `[0, 1]`. In the same way, `IsBrownianOnUnit B P'` abbreviates a standard Brownian motion on
  `[0, 1]`: a centred Gaussian process `B : Ω' → C(I, ℝ)` with covariance `s ∧ t`; the restriction
  to `[0, 1]` of Wiener measure gives one (4.2).
- **The Vervaat transform** (`vervaat`) first removes the linear drift,
  `ĝ(s) = g(s) − s (g(1) − g(0))`, then shifts `ĝ` cyclically to the first time `τ` at which it
  attains its minimum:
  `V g (t) = ĝ({τ + t}) − ĝ(τ)`, with `{x}` the fractional part. For a bridge (`g(0) = g(1)`) the
  drift is `0` and this is V, p. 144, `π(f)`. The drift correction makes `V g` continuous for
  every `g`; it is what turns the discrete Vervaat transform into an exact identity (4.1).
- **The normalized excursion and the CRT.** `IsNormalizedExcursion e P` says that the marginals of
  `e` have the densities of LGM, (1), p. 11. Throughout, `e = V(b)`; 5.5 proves that it is a
  normalized excursion. The CRT is `crtClass e = codedTreeClass (2 e)`, Aldous's normalization;
  LG's `T_e` (LG, Remark, p. 277) is `crtClass` with distances halved.
- **Convergence in distribution** of random elements of a topological space means convergence of
  `∫ F` for every bounded continuous real `F` (Mathlib's `BoundedContinuousFunction`), as in
  BienaymeGaltonWatsonTrees; for laws it is the topology of Mathlib's `ProbabilityMeasure`.
- **Junk values.** Real division by `0` is `0`; `Real.sqrt 0 = 0`; for `n = 0` every rescaled path
  is junk and the limit statements concern `n → ∞`. The size-conditioned law is the zero measure
  when `P(|T| = n) = 0` (BienaymeGaltonWatsonTrees 4.2). For a critical law with `σ² > 0` and span
  `1` this happens for finitely many `n` only: such a law has the two support properties above, and
  BienaymeGaltonWatsonTrees 4.2 (`bgwLaw_vertexCount_ne_zero`) applies. The span alone does not
  suffice: `δ_1` has span `1`, and its tree is an infinite line.

## Layer 1: real trees

### 1.1 Real trees and segments

Define `IsRealTree` and `treeSegment` as in the Conventions. Prove:

- in a real tree the range of the isometry from `a` to `b` is `treeSegment a b`
  (`IsRealTree.range_eq_treeSegment`); for `a ≠ b` the reparametrization of that isometry by
  `[0, 1]` is an injective path from `a` to `b`, the only one up to reparametrization: any two
  distinct points are joined by an arc, and all arcs between them have the same range (for `a = b`
  the reparametrized path is constant, and no injective path from `a` to `a` exists);
- a real tree is path connected and locally path connected (balls are path connected: the segment
  from the centre to a point of the ball stays in the ball), and it is a geodesic space
  (`TauCeti.IsGeodesicSpace`, through the reparametrization of the Conventions);
- if `S ⊆ T` is connected and `a, b ∈ S`, then `treeSegment a b ⊆ S`; hence a nonempty connected
  subset of a real tree, with the restricted metric, is a real tree (a subtree), and a nonempty
  closed connected subset of a compact real tree is a compact real tree.

(LG, Definition 2.1, p. 270, for the definition. The other statements are proved here. The
inclusion `treeSegment a b ⊆ S` is the argument of LG, proof of Theorem 2.2, p. 275: removing an
interior point `c` of `[[a, b]]` separates `a` from `b`, because `{x | c ∈ [[a, x]]}` minus `c` and
its complement are open. A subset is then a real tree because its arcs are arcs of `T`; arcs inside
a set are obtained from paths by ArcwiseConnectedness 4.2.)

**Checks.**

- `[0, 1]` and every nonempty closed interval of `ℝ` are real trees (`Set.Icc (1 : ℝ) 0` is empty,
  hence not one); the tripod, three segments of length `1` glued at one end with the path metric,
  is a real tree.
- The plane `ℝ²` with the Euclidean metric has unique geodesic segments, but the injective path
  along two sides of a triangle is not the segment between its ends: (ii) fails. A definition by
  uniqueness of geodesics alone would accept it.
- The circle of length `2π` with the arc-length metric: two antipodal points are joined by two
  isometries, so (i) fails.
- The two-point space `{0, 1}` with `d = 1` has no isometry from `[0, 1]`: it is not a real tree.
- The empty space satisfies the two path clauses vacuously; without the nonemptiness clause it
  would be a real tree that is not path connected in Mathlib's sense.

*Needs:* Mathlib `Path`, `Isometry`, `Set.Icc`, `IsConnected`, `PathConnectedSpace`; Tau Ceti
`TauCeti.IsGeodesicSpace`; ArcwiseConnectedness 4.1 (`injective_subpath`), 4.2
(`JoinedIn.exists_injective_path`).

### 1.2 Rooted real trees

For a point `ρ` of a metric space, define `IsAncestor ρ a b` by `a ∈ treeSegment ρ b`. By the
metric axioms alone, it is a partial order with least element `ρ` (`isPartialOrder_isAncestor`,
proved here, for the partial order). In a real tree, prove that for all `a, b` there is a unique `c` with
`[[ρ, a]] ∩ [[ρ, b]] = [[ρ, c]]`, the most recent common ancestor `a ∧ b`
(`IsRealTree.existsUnique_treeSegment_inter`), and that
`d(a, b) = d(ρ, a) + d(ρ, b) − 2 d(ρ, a ∧ b)`. (LG, p. 270, states the definitions and the
existence of `a ∧ b`; proved here.) Route: with each of its points `u`, the closed set
`[[ρ, a]] ∩ [[ρ, b]]` contains `[[ρ, u]]`, which is the sub-arc of both segments from `ρ` to `u`
by uniqueness of segments; so it is an initial sub-arc `[[ρ, c]]` of `[[ρ, a]]`. For `a = b` the
distance formula reads `0 = 0`, since `c = a`. For `a ≠ b` the segments `[[c, a]]` and `[[c, b]]`
meet only at `c`, and one of them may reduce to the point `c`; their union is then an arc from `a`
to `b` (ArcwiseConnectedness 4.1's chains), equal to `[[a, b]]` by (ii), which gives the distance
formula.

**Checks.**

- `[0, 1]` rooted at `0`: the ancestral order is the usual order and `a ∧ b = min a b`. Rooted at
  `½`: `0 ∧ 1 = ½`.
- The tripod rooted at its centre: two distinct leaves have the centre as their most recent
  common ancestor, at distance `2` from each other.

*Needs:* 1.1; ArcwiseConnectedness 4.1 (`exists_injective_path_of_chain`).

### 1.3 The four-point condition

Define `FourPointCondition T`: for all `x, y, z, w`,
`d(x, y) + d(z, w) ≤ max (d(x, z) + d(y, w)) (d(x, w) + d(y, z))`. Prove:

- every real tree satisfies it (`IsRealTree.fourPointCondition`);
- a nonempty geodesic space (`TauCeti.IsGeodesicSpace`) is a real tree if and only if it satisfies
  the four-point condition (`isRealTree_iff_fourPointCondition`).

(ADH, p. 5, equation (7), states that complete real trees are the complete connected spaces with
the four-point condition; LGM, Remark 3.4, p. 19, points to the proof of Theorem 3.1 through it.
The form here, for geodesic spaces, is proved here.) Write `(u | v)_x` for Mathlib's Gromov product
`Metric.gromovProduct x u v = (d(x, u) + d(x, v) − d(u, v))/2`, base point first. Expanding the
three pairings, the condition at `(x, y, z, w)` says `(z | w)_x ≥ min ((y | z)_x, (y | w)_x)`
(`fourPointCondition_iff_gromovProduct`, proved here); so the largest two pairings coincide, and
the third is at most them (all three are equal for the four leaves of a star with four unit edges).

Buneman's theorem characterizes, by the same four-point inequality, the symmetric zero-diagonal
dissimilarities on a finite set that are path distances on a finite tree with positive edge
lengths. atlas-lean proves it as
[`isTreeMetric_iff_fourPointCondition`](https://github.com/facebookresearch/atlas-lean/blob/6d86aab/MathlibExt/Combinatorics/SimpleGraph/TreeMetric.lean#L750).

Route. `⇒`: root the tree at `x`; by 1.2, `(u | v)_x = d(x, u ∧ v)`. The points `y ∧ z` and `y ∧ w`
lie on the arc `[[x, y]]`, so one is an ancestor of the other. If `y ∧ w` is an ancestor of
`y ∧ z`, it lies on `[[x, z]]` and on `[[x, w]]`, hence on `[[x, z ∧ w]]`, and
`(z | w)_x ≥ (y | w)_x`; otherwise symmetrically `(z | w)_x ≥ (y | z)_x`.
`⇐`: the geodesic segments give, by the reparametrization of the Conventions, isometries from
`[0, d(a, b)]`. (i) The condition at `(a, b, f t, f' t)` for two such isometries `f, f'` from `a` to
`b` gives `d(f t, f' t) = 0`. (ii) *Separation*: let `c ≠ a` with `(a | p)_c = 0`. The sets
`{q ≠ c : (a | q)_c > 0}` and `{q ≠ c : (a | q)_c = 0}` partition the complement of `c`; the first is
open by continuity. The second is open because, for `d(q, q') < d(c, q)`, the condition at the
points `c, a, q, q'` gives `(a | q)_c ≥ min ((a | q')_c, (q | q')_c)` with `(q | q')_c > 0`. The
first set contains `a` and the second `p` (for `p ≠ c`), so every path from `a` to `p` visits `c`. Hence an
injective path `q` from `a` to `b` visits every point of `range f`. It cannot leave `range f`:
if `q(s) = p ∉ range f`, let `c = f(δ)` with `δ = (p | b)_a`. The condition gives
`(c | p)_a ≥ min ((c | b)_a, (b | p)_a) = δ`, so `c ∈ [[a, p]]`, and symmetrically `c ∈ [[p, b]]`;
by separation `q` visits `c ≠ p` both before and after time `s`, which contradicts injectivity.

**Checks.**

- The four-cycle example with integer segments of FreeGroupsAndLimitGroups 9.2 has
  `d(x_1, x_3) + d(x_2, x_4) = 4`, while both other pairings give `2`. With real segments it fails
  the geodesic clause, since a finite set receives no isometry from a nondegenerate interval.
- The four corners of a unit square in `ℝ²`: the diagonals give `2√2 > 2`.
- The four leaves of a star with four unit edges: all three pairings equal `4`. The condition says
  that the maximum of the three pairings is attained at least twice; here it is attained three
  times, so the reading "exactly two are equal and the third is smaller" would be false.
- `{0, 1, 2, 3} ⊆ ℝ` satisfies the four-point condition (it lies in the real tree `ℝ`) but is not a
  real tree: the geodesic hypothesis of the second statement is needed.

*Needs:* 1.1, 1.2; Mathlib `Metric.gromovProduct`; Tau Ceti `TauCeti.IsGeodesicSpace`,
`TauCeti.IsGeodesicSegment`.

### 1.4 The bridge with `Λ`-trees

Define `IsSegment x y S`: `S` is the range of an isometry from `[0, d(x, y)]` sending `0` to `x`
and `d(x, y)` to `y`. These are the segments of FreeGroupsAndLimitGroups 9.2 at `Λ = ℝ`, images of
isometries from intervals `[a, b]`, with the interval translated to start at `0`. On a nonempty
metric space, `isRealTree_iff_lambdaTree_axioms` identifies Le Gall's real-tree predicate with the
`Λ`-tree axioms of FreeGroupsAndLimitGroups 9.2 at `Λ = ℝ` and `d = dist`. The Lean statement spells
out the geodesic clause and axioms (T2) (two segments meeting only at a common endpoint have a
segment as union) and (T3) (two segments with a common endpoint meet in a segment).

The reverse implication uses 9.2's conclusion that every `Λ`-tree is zero-hyperbolic. At `Λ = ℝ`
this gives the four-point condition, so 1.3 applies. In the forward direction, (T3) is 1.2 with
root `x`. For (T2), the union of `[[x, y]]` and `[[y, z]]` meeting only at `y` is an arc
(ArcwiseConnectedness 4.1's chains), hence equal to `[[x, z]]` by (ii). If one segment is a
singleton, the union is the other segment.

**Checks.**

- `ℝ` with `|a − b|` is a real tree and a `Λ`-tree, the real instance of the ordered-group example
  of FreeGroupsAndLimitGroups 9.2.
- The circle of length `2π` with its arc-length metric is geodesic, and (T3) fails: the two
  half-circles from a point to its antipode are segments with a common endpoint, and they meet in
  the two endpoints, which is not a segment. Four points at quarter turns give `2π > π` in the
  four-point condition.
- In the four-cycle, every real segment is a singleton. Two such segments with a common endpoint
  intersect in that singleton. Distinct vertices admit no real segment, so the geodesic clause
  fails while (T3) holds.

*Needs:* 1.1, 1.2, 1.3; FreeGroupsAndLimitGroups 9.2 (`Λ`-tree axioms and zero-hyperbolicity);
ArcwiseConnectedness 4.1 (`exists_injective_path_of_chain`).

### 1.5 Closedness under Gromov–Hausdorff limits

Prove that the classes of compact real trees form a closed subset of Mathlib's
`GromovHausdorff.GHSpace` (`isClosed_setOf_isRealTree_ghSpace`), and that the rooted measured
classes whose carrier is a real tree form a closed subset of `RootedGHPSpace`
(`isClosed_setOf_isRealTree_rootedGHPSpace`). (LG, p. 277, quoting Evans, Pitman and Winter for the
fact that real trees are closed among compact metric spaces; ADH, Corollary 3.2, p. 5, for the
locally compact measured case. Proved here for compact spaces.) Route: along a convergent sequence
take correspondences of distortion tending to `0` (TopologicalDataAnalysis 5.4,
`ghDist_eq_iInf_distortion`); the four-point condition passes to the limit, and so does the
existence of midpoints, which in a compact space gives geodesic segments by repeated bisection
(`TauCeti.IsGeodesicSpace`); the carriers are nonempty; then 1.3.
The rooted statement follows through the forgetful maps, which are `1`-Lipschitz
(GromovHausdorffProkhorov 6.1), and the invariance of `IsRealTree` under isometries.

**Checks.**

- The sets `{0, 1/n, …, 1}` are not real trees and converge to `[0, 1]`, which is one: the set of
  real trees is closed, not open.
- Circles of length `1/n` are not real trees and converge to a point, which is one: the set of
  spaces that are not real trees is not closed.

*Needs:* 1.3; TopologicalDataAnalysis 5.4; GromovHausdorffProkhorov 5.3, 6.1; Mathlib
`GromovHausdorff.GHSpace`, `GromovHausdorff.ghDist`; Tau Ceti `TauCeti.IsGeodesicSpace`.

### Examples

- The tripod, the star with `k` edges of length `1` and every finite plane tree with edges of length
  `1` are compact real trees; the last one is the tree coded by the contour function (3.1).
- `ℝ` and the tree of Ulam–Harris words with unit edges are noncompact real trees; no theorem below
  is about them.

### Dependencies

Layer 1 uses Mathlib's metric spaces, paths, Gromov products and Gromov–Hausdorff space, Tau Ceti's
geodesic spaces, ArcwiseConnectedness 4.1 and 4.2, FreeGroupsAndLimitGroups 9.2,
TopologicalDataAnalysis 5.4 and GromovHausdorffProkhorov 5.3 and 6.1. Inside the layer, 1.2 uses
1.1, 1.3 uses 1.1 and 1.2, 1.4 uses 1.1–1.3, and 1.5 uses 1.3.

## Layer 2: trees coded by continuous functions

### 2.1 Coded trees and their mass measure

Define `codingMin`, `codingDist`, the type synonym `CodingPseudo g` with the pseudometric `d_g`,
`CodedTree g`, `CodedTree.proj`, `CodedTree.root`, `CodedTree.mass` and `codedTreeClass`, as in the
Conventions. Prove: `d_g` satisfies the triangle inequality for every continuous `g`
(`codingDist_triangle`), so it is a pseudometric (`codingDist_self` and `codingDist_comm` are
proved in `Suggested.lean`); `p_g` is continuous, since `d_g(s, t) ≤ 2 ω_g(|s − t|)` with `ω_g`
the modulus of continuity of `g` (`continuous_codedTreeProj`), so `T_g` is compact
(`compactSpace_codedTree`, proved in `Suggested.lean` from it); `mass` is a probability measure
whose support is all of `T_g`. By definition `dist (p_g s) (p_g t) = d_g(s, t)`
(`dist_codedTreeProj`, a check). (LG, §2.2, p. 272, for `d_g`, the triangle
inequality and compactness; LGM, §3.2, pp. 16–17, on `[0, 1]`; ADH, p. 6, for the pushforward
of Lebesgue measure on the coding interval, taken here to be `[0, 1]`.)

**Checks.**

- `g = 0`: `T_g` is a point.
- The tent `g(s) = 1 − |2s − 1|`: `p_g(s) = p_g(1 − s)`, `T_g` is isometric to `[0, 1]` rooted at
  `0`, and `p_g(h/2)` is the point at height `h`. The mass of `[[ρ, p_g(h/2)]]` is the Lebesgue
  measure of `{s | g(s) ≤ h} = [0, h/2] ∪ [1 − h/2, 1]`, which is `h`, so the mass measure is
  Lebesgue measure on `[0, 1]`. Reading `[[ρ, p_g(h)]]` instead would give mass `2h` for `h ≤ ½`,
  and `1` at `h = ½`.
- Two tents of height `½` on `[0, ½]` and `[½, 1]`: the two points at height `½` are at distance
  `1`. The plausible variant `|g(s) − g(t)|`, which forgets the minimum, puts them at distance `0`.
- A triangular spike of height `1` and base width `1/n` has `L¹` norm `1/(2n)` and codes a segment
  of length `1`: closeness of coding functions must be measured in the uniform norm.

*Needs:* Mathlib `SeparationQuotient` (with `SeparationQuotient.instMetricSpace`),
`ContinuousMap`, `unitInterval` (Lebesgue measure, a probability measure), `MeasureTheory.Measure.map`;
GromovHausdorffProkhorov 5.3 (`toRootedGHPSpace`).

### 2.2 Coded trees are real trees

For `g ≥ 0` with `g(0) = g(1) = 0` prove:

- `T_g` is a compact real tree (`isRealTree_codedTree`) (LG, Theorem 2.2, p. 272; LGM, Theorem 3.1,
  p. 17). The statement keeps these theorems' hypotheses on `g`, under which the route below works;
  the conclusion holds for every continuous `g`, since `T_g = T_{g − min g}` embeds isometrically,
  with connected image, in the tree coded by `g − min g` preceded and followed by linear pieces
  to `0` (time rescaled to `[0, 1]`), and 1.1 applies;
- `d(ρ, p_g(s)) = g(s)` (`dist_root_codedTreeProj`); `p_g(s)` is an ancestor of `p_g(t)` exactly
  when `m_g(s, t) = g(s)`, and `p_g(s) ∧ p_g(t) = p_g(r)` for any `r` at which `g` attains its
  minimum between `s` and `t` (LG, proof of Theorem 2.2, p. 274);
- re-rooting: for `s₀ ∈ [0, 1)`, with `g'(s) = g(s₀) + g({s₀ + s}) − 2 m_g(s₀, {s₀ + s})`,
  `d_{g'}(s, t) = d_g({s₀ + s}, {s₀ + t})`, and `s ↦ p_g({s₀ + s})` induces an isometry of `T_{g'}`
  onto `T_g` sending the root to `p_g(s₀)` and the mass measure to the mass measure (LG, Lemma 2.3,
  p. 273; LGM, Lemma 3.3, p. 18; the measure statement is proved here, by the invariance of Lebesgue
  measure under rotation of `[0, 1)`). So the rooted class of `(T_g, p_g(s₀), mass)` is
  `codedTreeClass g'`.

Route: the four-point condition holds for `d_g` (for four times, the three pairings are computed
from the minima of `g` between them, and the largest two coincide), and the segment from `ρ` to
`p_g(s)` is `a ↦ p_g(sup {r ≤ s | g(r) = a})` (LGM, p. 19); re-rooting carries this to every pair
of points, so `T_g` is a geodesic space, and 1.3 applies. This is the route of LGM, Remark 3.4,
p. 19; LG, pp. 274–275, proves (ii) directly.

**Checks.**

- The tent: `T_g = [0, 1]`; two tents of height `½`: a segment of length `1` with the root at its
  midpoint, and the two ends have `ρ` as most recent common ancestor.
- `g ≡ 1`: `d_g ≡ 0`, `T_g` is a point, and `d(ρ, p_g(s)) = 0 ≠ g(s)`: the root formula needs
  `g(0) = 0`. And `g(s) = −s` has `g(0) = 0` but `d(ρ, p_g(1)) = 0 − 1 + 2 = 1 ≠ g(1)`: it needs
  `g ≥ 0` too.

*Needs:* 1.2, 1.3, 2.1.

### 2.3 Lipschitz bounds

For all `g, h ∈ C(I, ℝ)` prove:

- `GromovHausdorff.ghDist (CodedTree g) (CodedTree h) ≤ 2 ‖g − h‖∞` (`ghDist_codedTree_le`)
  (LG, Lemma 2.4, p. 276; LGM, Corollary 3.7, p. 20, for the pointed distance);
- `dist (codedTreeClass g) (codedTreeClass h) ≤ 6 ‖g − h‖∞` in `RootedGHPSpace`
  (`dist_codedTreeClass_le`). For nonnegative excursions of duration one, this is ADH,
  Proposition 3.3, (8), p. 6. ADH pushes forward Lebesgue measure on `[0, σ_f]`, where
  `σ_f = sup {t | f(t) > 0}`. Here both measures use the full unit interval, and the common
  parametrization below gives the bound for all continuous `g, h`.

Route: the parametrizations `p_g` and `p_h` of the two trees by `([0, 1], Lebesgue)` have dense
(indeed full) ranges and `|d_g(s, t) − d_h(s, t)| ≤ 4 ‖g − h‖∞`, since each of `g(s)`, `g(t)`,
`m_g(s, t)` moves by at most `‖g − h‖∞`. The correspondence `{(p_g t, p_h t)}` has distortion at most
`4 ‖g − h‖∞`, which gives the first bound by TopologicalDataAnalysis 5.4; the second is
GromovHausdorffProkhorov 5.4 (`rootedGHPDist_le_of_denseRange`) with `2η = 4 ‖g − h‖∞` and the
common root parameter `0`, which gives `3η`. The two mass measures are images of the same measure,
so the Prokhorov term costs nothing beyond the distortion.

**Checks.**

- `g` the tent and `h = 0`: `[0, 1]` and a point are at Gromov–Hausdorff distance `½`, below `2`.
- For `ε ≥ 0`, `g ≥ 0` with `g(0) = g(1) = 0` and `h = (1 + ε) g`, `T_h` is `T_g` with distances
  multiplied by `1 + ε`; the bounds are `2ε‖g‖` and `6ε‖g‖`, while the identity correspondence
  gives Gromov–Hausdorff distance at most `ε diam(T_g)/2 ≤ ε‖g‖`. To test the absolute value
  for negative `ε`, take the unit tent and `ε = −½`. Then `h = g/2` and `‖g − h‖∞ = ½`,
  giving bounds `1` and `3`. Using `ε` in place of `|ε|` gives `−1` and `−3`.

*Needs:* 2.1; TopologicalDataAnalysis 5.4 (`IsCorrespondence`, `distortion`,
`ghDist_eq_iInf_distortion`); GromovHausdorffProkhorov 5.3, 5.4.

### 2.4 Measurability and scaling

By the bound of 2.3, `codedTreeClass : C(I, ℝ) → RootedGHPSpace` is `6`-Lipschitz
(`lipschitzWith_codedTreeClass`), hence Borel measurable (`measurable_codedTreeClass`); both are
proved in `Suggested.lean`. So for a random continuous function `g` on `(Ω, P)` the class of `T_g`
is a random variable and its law is `P.map (codedTreeClass ∘ g)`. Prove that for `a ≥ 0` the
rooted class of `a • g` is
GromovHausdorffProkhorov's rooted scaling of that of `g`,
`codedTreeClass (a • g) = RootedGHPSpace.scale a (codedTreeClass g)` (`codedTreeClass_smul`), and,
forgetting the root, `codedTreeClass (a • g)` is `GHPSpace.scale a` of `codedTreeClass g`
(`forgetRoot_codedTreeClass_smul`). (LG, p. 277, and ADH, p. 6, after Proposition 3.3, for
measurability; scaling proved here.) Route for the scaling: for `a ≥ 0`, `m_{a g} = a m_g`, so
`d_{a g} = a d_g`, and `p_g(s) ↦ p_{a g}(s)` is a well-defined map `T_g → T_{a g}`. It is
surjective, multiplies all distances by `a`, sends the root `p_g(0)` to the root `p_{a g}(0)` and
the mass measure, the image of Lebesgue measure under `p_g`, to the image under `p_{a g}`, which
is the mass measure of `T_{a g}`. GromovHausdorffProkhorov 5.4
(`RootedGHPSpace.scale_toRootedGHPSpace`) then gives the rooted identity, and 3.7
(`GHPSpace.scale_toGHPSpace`) the unrooted one. At `a = 0` the same map is the constant map onto
the point `T_0`, which multiplies distances by `0`: both sides are the one-point class, so the
identity also holds when the scaled tree collapses.

**Checks.**

- `a = 0`: `T_0` is a point, and `RootedGHPSpace.scale 0` and `GHPSpace.scale 0` give the one-point
  class.
- `a = 2`, the tent: a segment of length `2` with uniform mass, rooted at an end.

*Needs:* 2.3; GromovHausdorffProkhorov 3.7 (`GHPSpace.scale`, `GHPSpace.scale_toGHPSpace`), 5.3,
5.4 (`RootedGHPSpace.scale`, `RootedGHPSpace.scale_toRootedGHPSpace`), 7.1; Mathlib
`LipschitzWith.continuous`, `Continuous.measurable`, `ContinuousMap.measurableSpace`.

### Examples

- A function with `g(0) = g(1) = 0` that increases on `[0, s₀]` and decreases on `[s₀, 1]` codes a
  segment of length `g(s₀)` rooted at an end. A nonnegative function vanishing at
  `0 = r_0 < r_1 < ⋯ < r_k = 1`, unimodal on each `[r_{i−1}, r_i]` with a strictly positive maximum there, codes a
  star with `k` branches, of lengths the `k` maxima. Pieces on which `g` vanishes identically add
  no branch: `g = 0` on every piece codes a point for every `k`. A flat maximum, attained on a whole
  interval, still gives one branch, since its maximum times are identified in `T_g`.
- For a continuous excursion `g`, the height of `T_g` is `max g` and its diameter is
  `max_{s ≤ t} (g(s) + g(t) − 2 m_g(s, t))`.

### Dependencies

Layer 2 uses Layer 1 (1.2, 1.3), Mathlib's separation quotients, continuous maps and Lebesgue
measure on `[0, 1]`, TopologicalDataAnalysis 5.4 and GromovHausdorffProkhorov 3.7, 5.3, 5.4 and 7.1.

## Layer 3: plane trees as coded trees

### 3.1 Rescaled plane trees

With BienaymeGaltonWatsonTrees 2.3's `commonPrefixLength u v`, the length of the longest common
prefix of two words, define
`addressDist u v = |u| + |v| − 2 commonPrefixLength u v`, the graph distance between the vertices
with addresses `u` and `v` (the path goes through their most recent common ancestor, whose address
is that prefix). Prove that it is a metric on words (`addressDist_self`, `addressDist_comm`,
`addressDist_triangle`; positivity off the diagonal is immediate). Define `TreeVertex t`, the
subtype of `vertices t`, and `ScaledVertexPseudo t a`, `scaledTree t a`, `scaledVertex`,
`scaledRoot`, `uniformVertex` (from Mathlib's `Measure.uniformOfFinset`, a probability measure by
`isProbabilityMeasure_uniformOfFinset_univ`, proved in `Suggested.lean`) and `scaledTreeClass t a`,
as in the Conventions.
By definition `dist = |a| d_gr` (`dist_scaledVertex`, a check). Prove, for `a ≥ 0`, with `n = |t|`,
`b_i = 2i − H_i` the first visit of the `i`-th vertex (BienaymeGaltonWatsonTrees 2.3,
`PlaneTree.contourAddresses_spec`: the address of that vertex first occurs in the address-valued
contour at step `b_i`; `PlaneTree.contour_spec` gives only its depth there, which siblings share)
and `C = contourFunction t`:

the map sending the `i`-th vertex to `p_{a C}(b_i / (2(n − 1)))` (to the root when `n = 1`) is an
isometry from `scaledTree t a` into `T_{a C}`, and every point of `T_{a C}` is within distance `a`
of its image.

(LG, p. 277, and LGM, proof of Theorem 3.9, p. 21: the tree coded by the rescaled contour is a union
of segments of length `a` with the genealogy of `t`. Proved here: with `C_k` the raw contour
sequence, `C(b/(2(n−1))) = C_b` at integer times, and `C` is linear in between, so
`d_{aC}(b_i/(2(n−1)), b_j/(2(n−1))) = a (H_i + H_j − 2 min_{b_i ≤ k ≤ b_j} C_k)` for `i ≤ j`; by
BienaymeGaltonWatsonTrees 2.3 (`PlaneTree.isLeast_contour_commonAncestor`) that minimum is
`commonPrefixLength` of the two addresses, the depth of their most recent common ancestor, so the
distance is `a · addressDist`.)

**Checks.**

- `leaf`: `scaledTree` is a point for every `a`.
- The cherry `node [leaf, leaf]`, `a = 1`: the two leaves `[1]` and `[2]` are at distance `2`, each at
  distance `1` from the root. Measuring through the root, `|u| + |v|`, gives the same here but `4`
  instead of `2` for `[1, 1]` and `[1, 2]` in `node [node [leaf, leaf]]`.
- `a = 0`: without the separation quotient the vertex set with distance `0` would be a pseudometric
  space, not a metric space, as soon as `t` has two vertices.

*Needs:* BienaymeGaltonWatsonTrees 1.1 (`PlaneTree.vertices`, `PlaneTree.size`), 2.2
(`PlaneTree.heights`), 2.3 (`PlaneTree.contour`, `PlaneTree.contourAddresses`,
`PlaneTree.contourFunction`, `PlaneTree.contourAddresses_spec`, `commonPrefixLength`,
`PlaneTree.isLeast_contour_commonAncestor`); 2.1; Mathlib `SeparationQuotient`,
`MeasureTheory.Measure.uniformOfFinset`, `Finite.compactSpace`.

### 3.2 The discrete tree against its coded tree

Prove `dist_scaledTreeClass_codedTreeClass_le`: for `a ≥ 0` and `n = |t|`,

`dist (scaledTreeClass t a) (codedTreeClass (a • contourFunction t)) ≤ 2a + 1/n`.

(Proved here; LGM, (8), p. 21, is the Gromov–Hausdorff part for uniform trees.) Route: apply
GromovHausdorffProkhorov 5.4 (`rootedGHPEDist_le_of_approx`, the rooted form of 3.3, with bound
`3δ + r + p`) to the isometric embedding `f` of 3.1, which sends root to root and is measurable
since its domain is finite: the distortion is `0` (`δ = 0`), every point is within `r = a` of the
image, and the Lévy–Prokhorov distance between the image of the uniform measure and the mass
measure is at most `p = a + 1/n`, so the rooted distance is at most `0 + a + (a + 1/n)`
(`dist_toRootedGHPSpace` converts it to the class distance). For the bound on `p`, the contour spends time `2` out of
`2(n − 1)` on the two traversals of the edge above each non-root vertex `v`, at distance at most `a`
from `v`; this couples the mass measure with the uniform measure on the `n − 1` non-root vertices
within distance `a`, and that measure is within total variation `1/n` of the uniform measure on all
`n` vertices.

**Checks.**

- `n = 1`: both classes are the one-point class and the bound `2a + 1` holds trivially.
- `node [leaf]`, `a = 1`: two points at distance `1` with masses `½`, against a segment of length
  `1` with uniform mass; the bound is `5/2`.

*Needs:* 3.1, 2.1; GromovHausdorffProkhorov 5.3 (`dist_toRootedGHPSpace`), 5.4
(`rootedGHPEDist_le_of_approx`); Mathlib `MeasureTheory.levyProkhorovDist`.

### Examples

- LGM, Theorem 3.9, p. 21, counts edges (LGM, p. 6: `|τ| = #τ − 1`): for the uniform plane tree
  with `n` vertices it scales by `(2(n − 1))^(−1/2)`, and 3.2 with `a = (2(n − 1))^(−1/2)` gives
  the Gromov–Hausdorff–Prokhorov form of its bound (8).

### Dependencies

Layer 3 uses Layer 2 (2.1), BienaymeGaltonWatsonTrees 1.1, 2.2, 2.3, GromovHausdorffProkhorov 5.3,
5.4, and Mathlib's separation quotients, uniform measures on finite sets and Lévy–Prokhorov
distance. Inside the layer, 3.2 uses 3.1.

## Layer 4: the Vervaat transform, the Brownian excursion and the CRT

### 4.1 Interpolation and the continuous Vervaat transform

Define `interpolate n f`, the piecewise linear function on `[0, 1]` with value `f k` at `k/n`, for
`0 ≤ k ≤ n`. Define `driftCorrected`, `firstArgmin` (the infimum of the set of minimum points, which
is closed and nonempty, hence its least element), `cyclicShiftFun`, `cyclicShift` (continuous by
`continuous_cyclicShiftFun`, since the drift-corrected path takes the same value at `0` and `1`) and
`vervaat`, as in the Conventions. Prove:

- BienaymeGaltonWatsonTrees' `contourFunction t` is the interpolation at speed `2(|t| − 1)` of the contour
  sequence (`contourFunction_eq_interpolate`);
- `V g ≥ 0`, `V g 0 = V g 1 = 0` (`vervaat_nonneg_zero_one`);
- `V` is continuous at every `g` with `g(0) = g(1)` that attains its minimum over `[0, 1)` at a
  single time (`continuousAt_vervaat`) (V, p. 144, for paths with a single minimum); more precisely,
  if `g_k → g` uniformly and `u_k` is an
  `ε_k`-minimum time of `ĝ_k` with `ε_k → 0`, then `cyclicShift g_k u_k → V g` (proved here: `u_k`
  converges to the unique minimum time on the circle `[0, 1)`, and `(h, u) ↦ cyclicShift h u` is
  jointly continuous at `(g, τ)`);
- `firstArgmin` and `V` are Borel measurable on all of `C(I, ℝ)` (`measurable_firstArgmin`,
  `measurable_vervaat`). Route (proved here): the minimum set is closed and contains its infimum,
  so `{f | firstArgmin f ≤ r} = {f | min_{[0, r]} f = min_{[0, 1]} f}`, and both minima are
  `1`-Lipschitz functionals; `driftCorrected` is continuous and `(g, u) ↦ cyclicShift g u` is
  jointly continuous, because the drift-corrected path extends to a continuous `1`-periodic
  function. Continuity on the set of paths with a unique minimum would only give measurability for
  the completed law of the bridge, not on paths with several minima;
- **the discrete and the continuous Vervaat transforms**: for a word `w` of length `n` with
  `w.sum + 1 = w.length` (so `n ≥ 1`) and `c > 0`, `V` of the interpolated path `k ↦ W_k(w)/c`
  is the interpolated path of `w.rotate (vervaatIndex w % n)` plus `t ↦ t/c`
  (`vervaat_interpolate_lukasiewiczPath`), where
  `vervaatIndex` is BienaymeGaltonWatsonTrees 2.5's (the first time `M ∈ [1, n]` at which `W`
  attains its minimum). Route (proved here): the drift-corrected path is `(W_{ns} + s)/c`, linear
  between grid points, so its first minimum is at a grid point. If `M < n`, it is at `M/n`: `W` takes
  integer values and `k/n < 1`, so `W_M + M/n < W_M + 1 ≤ 0`, while the other grid values are larger.
  If `M = n`, then `W_k ≥ 0` for `k < n` and the first minimum is at `0`, with value `0`, as at `1`.
  In both cases it is at `(M mod n)/n`. The cyclic shift by `(M mod n)/n` of a path that is linear
  between grid points is again linear between them, and at `k/n` it equals `(W'_k + k/n)/c` with
  `W'` the path of the rotated word `w' = w.rotate m`, `m = M mod n`. Indeed `w'_i = w_{m+i}` for
  `i < n − m` and `w'_i = w_{m+i−n}` otherwise, so `W'_k = W_{m+k} − W_m` for `k ≤ n − m`, and
  `W'_k = (W_n − W_m) + W_{m+k−n} = −1 − W_m + W_{m+k−n}` for `k > n − m`, across the wrap. In the
  first case the shift reads `ĝ((m + k)/n) − ĝ(m/n) = (W_{m+k} − W_m + k/n)/c`; in the second the
  fractional part is `(m + k − n)/n` and it reads
  `(W_{m+k−n} + (m + k − n)/n − W_m − m/n)/c = (W'_k + k/n)/c`. At `k = n − m` the two expressions
  agree, since `ĝ(0) = ĝ(1) = 0`.
  BienaymeGaltonWatsonTrees 2.5 (`isForestCode_one_rotate_iff`) then identifies `w'` as the only
  rotation of `w` that codes a tree.

*Comparison with SkorokhodSpace 3.4.* SkorokhodSpace 3.4 owns the Vervaat transform
`CadlagUnit.vervaat` on `D([0,1];ℝ)`, with its first-minimum time and its measurability. It proves
the transform continuous (`CadlagUnit.continuousAt_vervaat`) at a càdlàg path `f` with `f(0) = 0`,
continuous at `1`, whose infimum is reached, as a value or a left limit, at a single time, which
lies in `(0, 1)` and at which `f` is continuous. Its scope leaves out the transform on `C([0,1])`.
Prove that the two agree: for every `g ∈ C(I, ℝ)`, the càdlàg path
(`CadlagUnit.ofContinuous`, SkorokhodSpace 1.3) of `V g` is `CadlagUnit.vervaat` of the càdlàg path
of `driftCorrected g`. (Proved here: for the continuous loop `ĝ = driftCorrected g`, the time `g₁`
of SkorokhodSpace 3.4 is `firstArgmin ĝ`, and since `ĝ(0) = ĝ(1)` its two cases read
`ĝ({g₁ + t}) − ĝ(g₁)`.) Through the closed embedding of SkorokhodSpace 1.3, the measurability of `V`
on all of `C(I, ℝ)` would also follow from SkorokhodSpace 3.4, and so would its continuity at a loop
`g` (`g(0) = g(1)`) with a unique interior minimum: apply `CadlagUnit.continuousAt_vervaat` to the
càdlàg path of `ĝ − ĝ(0)`, which starts at `0`, is continuous, and has the same minimizing times and
the same Vervaat transform as `ĝ`, since subtracting a constant changes neither. The routes above
prove both directly, without the Skorokhod space. What 4.1 adds is the drift
correction, continuity when the minimum is at `0 ≡ 1`, and the identity with the discrete transform
for interpolated paths.

**Checks.**

- `g(s) = sin(2πs)`: the minimum is at `¾`, and `V g (t) = sin(2π(¾ + t)) + 1 = 1 − cos(2πt)`.
- `g` piecewise linear through `(0, 1), (¼, 0), (½, 2), (¾, 0), (1, 1)` has two minimum times; `V g`
  takes the values `0, 2, 0, 1, 0` at `t = 0, ¼, ½, ¾, 1`. Adding `1/k` times a bump supported near
  `¼` moves the minimum to `¾`, and the limit of the transforms takes the values `0, 1, 0, 2, 0`:
  `V` is not continuous at `g`, and the hypothesis of a unique minimum is needed.
- `w = [0, 1]`: the path is `0, −1, −1`, `vervaatIndex w = 1`, and the rotated word `[1, 0]` codes
  `node [leaf]`, with path `0, 0, −1`. With `c = 1`, `V` of the interpolated path `0, −1, −1` is the
  tent `t ↦ ½ − |t − ½|`, which is the interpolated path `0, 0, −1` plus `t`. Without the drift
  term the right side would end at `−1`, while `V g (1) = 0`.
- `w = [1, 0]`, the endpoint case: `W = 0, 0, −1` first attains its minimum at `M = 2 = n`. The
  drift-corrected grid values are `0, ½, 0`, whose first minimum is at `0`, not at `M/n = 1`; the
  index `M mod n = 0` gives `w` itself, which codes `node [leaf]`.

*Needs:* Mathlib `ContinuousMap`, `Int.fract`, `Set.projIcc`, `sInf` on `unitInterval`,
`measurable_of_Iic`, `ContinuousMap.measurableSpace`;
BienaymeGaltonWatsonTrees 2.1 (`lukasiewiczPath`), 2.3 (`PlaneTree.contourFunction`), 2.5
(`vervaatIndex`, `isForestCode_one_rotate_iff`); SkorokhodSpace 1.3 (`CadlagUnit.ofContinuous`) and
3.4 (`CadlagUnit.vervaat`), for the comparison only.

### 4.2 The Brownian bridge before time `a` and its minimum

*Existence.* Prove `exists_isBrownianBridge`: there is a probability measure `P` on `C(I, ℝ)` with
`IsBrownianBridge (fun ω ↦ ω) P`, so the statements of Layers 4 and 5 are about an actual process.
(Proved here; StochasticCalculus 1.4 specifies the bridge law and its covariance, with no
declaration.) Route: StochasticCalculus 1.2 (`exists_wienerMeasure`) gives a probability measure `W`
on `C(ℝ≥0, ℝ)` whose coordinate process `X_t(ω) = ω(t)` satisfies Mathlib's `IsBrownianReal`, so it
is a centred Gaussian process with covariance `s ∧ t` (`IsPreBrownianReal.isGaussianProcess`,
`IsPreBrownianReal.integral_eval`, `IsPreBrownianReal.covariance_eval`). Let `β ω` be the path
`t ↦ ω(t) − t ω(1)` on `[0, 1]`. The map `β` is continuous from the compact-open topology to the
uniform one (restriction to the compact `[0, 1]` and evaluation at `1` are continuous), hence Borel
measurable; put `P = W.map β`, a probability measure. Under `P` the coordinate process has the law of
`β` under `W`, whose value at `t` is a linear combination of `X_t` and `X_1`. So it is Gaussian
(`IsGaussianProcess.of_isGaussianProcess`), centred, and for `s, t ∈ [0, 1]` its covariance is
`s ∧ t − s (t ∧ 1) − t (s ∧ 1) + s t = s ∧ t − s t`. Without the term `t ω(1)`, the same route shows
that the restriction to `[0, 1]` of the coordinate process of `W` satisfies `IsBrownianOnUnit`.

Let `b` be a Brownian bridge on `(Ω, P)` in the sense of the Conventions. Prove that `b` is an
almost everywhere measurable random path (`IsBrownianBridge.aemeasurable`): each evaluation is
almost everywhere measurable (Mathlib's `HasGaussianLaw` carries this), the Borel σ-algebra of
`C(I, ℝ)` is generated by the evaluations at rational times (StochasticCalculus 0.1), and modifying
`b` on one null set makes all of them measurable.

*The bridge before time `a`.* Define `heatKernel t x y = p_t(x, y)`, Mathlib's
`gaussianPDFReal x t y` (mean `x`, variance `t > 0`), and `stopAt a f`, the path `t ↦ f(t ∧ a)`.
Let `B` be a standard Brownian motion on `[0, 1]`, taken as a random variable `B : Ω' → C(I, ℝ)`
that is a centred Gaussian process with covariance `s ∧ t` (`IsBrownianOnUnit`, a statement
abbreviation like `IsBrownianBridge`; the restriction of StochasticCalculus 1.2's Wiener measure
provides one, by the existence route above). Prove
`IsBrownianBridge.map_stopAt_eq_withDensity`: for every `a ∈ [0, 1)`, the law of `stopAt a b` is
the law of `stopAt a B` with density `f ↦ p_{1−a}(f(a), 0)/p_1(0, 0)`. In other words, on `[0, a]`
the bridge has density `p_{1−a}(B_a, 0)/p_1(0, 0)` with respect to Wiener measure. (Proved here.
StochasticCalculus 1.4 specifies the bridge covariance and a conditional endpoint kernel through
disintegration. A disintegration determines the kernel only for almost every endpoint, and the
standard bridge is its value at the single endpoint `0`, so the kernel does not give this identity.)
Route: an own Gaussian computation on cylinder functions, followed by measure extension.

- *Cylinders.* Fix times `0 < t_1 < ⋯ < t_k = a`. The vector `(B_{t_1}, …, B_{t_k}, B_1)` has
  density `∏_{i ≤ k} p_{t_i − t_{i−1}}(x_{i−1}, x_i) · p_{1−a}(x_k, y)`, with `t_0 = 0` and `x_0 = 0`,
  because its increments are independent. Divide its value at `y = 0` by the density `p_1(0, 0)` of
  `B_1` at `0`. Completing the square gives the centred Gaussian density with the Schur-complement
  covariance `t_i ∧ t_j − t_i t_j`, the covariance of `(b_{t_1}, …, b_{t_k})`. A finite set of times
  in `(0, a]` is handled by adding the time `a` and integrating out the coordinates not in the set. For `a = 0` both sides
  are the constant path `0` almost surely, and the density is `1`.
- *Extension.* Both measures live on stopped paths, whose value at a time `t ≥ a` is their value at
  `a`. So agreement on cylinder sets at times in `[0, a]` gives agreement on all cylinder sets. These
  form a π-system that generates the Borel σ-algebra of `C(I, ℝ)` (StochasticCalculus 0.1's
  evaluation generation). The total masses agree:
  `E[p_{1−a}(B_a, 0)] = p_1(0, 0)` by Chapman–Kolmogorov. Mathlib's `ext_of_generate_finite` concludes.

*The minimum.* Prove that almost surely `b` attains its minimum over `[0, 1]` at a single time
(`IsBrownianBridge.ae_existsUnique_argmin`). In particular, almost surely the set of minimum
times in `[0, 1)` is a subsingleton (`IsBrownianBridge.ae_subsingleton_argmin`) (V, Lemma 0, p. 144).
Almost surely `V` is continuous at the sampled bridge path `b` (by `continuousAt_vervaat`, 4.1),
and `V b` is positive on `(0, 1)` (`IsBrownianBridge.ae_pos_vervaat`). Route
(proved here). On `[0, a]` with `a < 1`, the law of the bridge has a density with respect to Wiener
measure (`IsBrownianBridge.map_stopAt_eq_withDensity`), so null events of Brownian motion that
depend only on the path up to time `a` are null for `b`. For Brownian motion the minimum over
`[r, s]` minus `B_r` is independent of the path before `r` (StochasticCalculus 6.1,
`brownian_strongMarkov`, at the deterministic time `r`). It has a law without atoms, that of
`−|B_{s−r}|` by the reflection principle (StochasticCalculus 6.2, `brownian_reflection`).

- *Interior minimizers.* `b(0) = b(1) = 0` almost surely (variance `0`). The minimum is negative
  almost surely: `{b ≥ 0 on [0, ½]}` depends on the path up to time `½`, and for Brownian motion it
  has probability `P(min_{[0, ½]} B = 0) = P(|B_{½}| = 0) = 0`. So every minimizer lies in
  `(0, 1)`, and the minimizers over `[0, 1)` are those over `[0, 1]`.
- *Separation.* If `u < v` are two minimizers, choose rationals `q < r < s` with
  `u < q < r < v < s < 1`. Then the minima of `b` over `[0, q]` and over `[r, s]` are equal. This event depends only
  on the path up to time `s < 1`. For Brownian motion it is null: given the path before `r`, the
  minimum over `[r, s]` is `B_r` plus an independent variable without atoms, and the minimum over
  `[0, q]` is a function of that path. The density transfers each of these countably many null
  events to `b`. Comparing `[0, q]` with `[r, 1]` instead would involve the path up to time `1`,
  where no density exists (Checks), and reversing time does not help, since one of the two
  intervals still ends at `1`.

**Checks.**

- In the route of `exists_isBrownianBridge`, at `s = t = 1` the covariance is `1 − 1 − 1 + 1 = 0`.
  Without the term `t ω(1)` it would be `1`, Brownian motion's variance at time `1`: the image would
  satisfy `IsBrownianOnUnit`, not `IsBrownianBridge`.
- The Brownian bridge has `Var b(t) = t(1 − t)`, which vanishes only at `0` and `1`.
- At the single time `a`, for `0 < a < 1`: the bridge marginal `N(0, a(1 − a))` divided by the
  Brownian marginal `N(0, a)` is the ratio of their Lebesgue densities,
  `(1 − a)^(−1/2) exp(−x²/(2(1 − a)))` at `x`. This is `p_{1−a}(x, 0)/p_1(0, 0)`. At `a = 0` there
  are no Lebesgue densities: both stopped laws are the Dirac mass at the path `0`, and the density
  `p_1(f(0), 0)/p_1(0, 0)` is `1` on that path.
- Start from the Gaussian bridge kernel, which sends an endpoint `y` to the law of the bridge from
  `0` to `y`, and change its value at `y = 0` alone, for instance to Wiener measure. Both kernels
  give the same disintegration of Wiener measure, since `{0}` is null for `N(0, 1)`. Only the first
  has the bridge at `0`. This is why the identity is proved from the covariance, not read from a
  kernel.
- At `a = 1` no density exists: `b(1) = 0` almost surely, an event of Wiener measure `0`. The
  hypothesis `a < 1` is needed.
- A deterministic path such as `g = 0` has infinitely many minimum times; the statement is
  probabilistic.

*Needs:* 4.1; StochasticCalculus 0.1 (evaluation generation), 1.2 (`exists_wienerMeasure`, for
`exists_isBrownianBridge` and for a process with `IsBrownianOnUnit`), 1.4 (Brownian bridge law and
covariance), 6.1 (`brownian_strongMarkov`), 6.2 (`brownian_reflection`);
Mathlib `ProbabilityTheory.IsGaussianProcess`, `ProbabilityTheory.IsGaussianProcess.of_isGaussianProcess`,
`ProbabilityTheory.HasGaussianLaw`, `covariance`, `ProbabilityTheory.gaussianPDFReal`,
`MeasureTheory.Measure.withDensity`, `MeasureTheory.ext_of_generate_finite`, `ProbabilityTheory.IsBrownianReal`,
`ProbabilityTheory.IsPreBrownianReal`.

### 4.3 The normalized Brownian excursion

With 4.2's `heatKernel t x y = p_t(x, y)`, define `killedHeatKernel t x y = p_t(x, y) − p_t(x, −y)`,
`hittingDensity t x = q_t(x) = x (2π t³)^(−1/2) exp(−x²/2t)`, which for `x > 0` is the density at
`t` of the hitting time of `0` from `x` (StochasticCalculus 6.2; it is negative for `x < 0`, where
`excursionDensity` is not used) and, for times `t_0 < ⋯ < t_p` in `(0, 1)`,

`excursionDensity t x = 2√(2π) q_{t_0}(x_0) ∏_{i < p} p*_{t_{i+1} − t_i}(x_i, x_{i+1}) q_{1 − t_p}(x_p)`.

Define
`IsNormalizedExcursion e P`: for all such times the law of `(e(t_0), …, e(t_p))` has density
`excursionDensity` on `(0, ∞)^(p+1)`. Prove `IsNormalizedExcursion.map_eq`: two normalized
excursions, almost everywhere measurable, have the same law on `C(I, ℝ)`. The almost everywhere
measurability follows from the marginal conditions, since the one-time marginal is a nonzero law
without atoms, while `Measure.map` of a map that is not almost everywhere measurable is `0` or a
Dirac mass; it stays a hypothesis so that the statement does not rest on that convention. No
probability hypothesis
on their spaces is needed: the one-time marginal has total mass `1` (Checks), so an almost everywhere
measurable normalized excursion lives on a probability space. (LGM, Proposition 2.9 and
(1), p. 11, for the densities, which are those of the Itô–McKean process; Ka, (2.5), pp. 116–117,
for the transition densities of the signed excursion, whose absolute value is the excursion here.
Uniqueness is StochasticCalculus 0.1's uniqueness from finite-dimensional laws, at the times of
`(0, 1)`: their evaluations generate the Borel σ-algebra of `C(I, ℝ)` (its evaluation generation),
the finite marginals form a π-system, and Mathlib's `ext_of_generate_finite` concludes.)

**Checks.**

- `p = 0`, `t_0 = ½`: the density is `(8√2/√π) x² e^(−2x²)`, of total mass `1`, since
  `∫_0^∞ x² e^(−2x²) dx = √π/(8√2)`. Without the factor `2√(2π)` the mass would be
  `1/(2√(2π))`.
- LGM, (1), p. 11, prints the last time difference as `t_p − t_1`; it is `t_p − t_{p−1}`, as the
  product of transition densities requires and as `excursionDensity` writes it.
- With the free kernel `p` in place of the killed kernel `p* < p`, the two-time marginal density
  would have total mass larger than `1`.

*Needs:* 4.2 (`heatKernel`); StochasticCalculus 0.1, 6.2 (the hitting density); Mathlib
`ProbabilityTheory.gaussianPDFReal`,
`MeasureTheory.Measure.withDensity`, `MeasureTheory.Measure.pi`, `MeasureTheory.ext_of_generate_finite`, `ContinuousMap.measurableSpace`.

### 4.4 The Brownian continuum random tree

Define `crtClass e = codedTreeClass (2 • e)`. For a Brownian bridge `b`, the CRT is the random
rooted class `crtClass (V b)`; its law on `RootedGHPSpace` is `P.map (crtClass ∘ V ∘ b)`, where
`crtClass ∘ V` is Borel measurable (2.4, 4.1) and `b` almost everywhere measurable (4.2). This law
does not depend on `(Ω, P, b)`: the law of `b` on `C(I, ℝ)` is determined by its covariance
(StochasticCalculus 1.4). For every continuous path `g`, `CodedTree (2 • vervaat g)` is a compact
real tree (`isRealTree_codedTree_two_smul_vervaat`, proved here from 4.1 and 2.2), so the CRT is a
compact real tree for every `ω`, not only almost surely. (LG, Definition 2.2,
p. 277; LGM, Definition 3.2, p. 20, for `T_e`; A3, Theorem 23, p. 280, and LG, Remark, p. 277, for
Aldous's normalization `T_{2e}`.) The distance from the root to `p(s)` is `2 e(s)`, the height is
`2 max e`, and the mass measure has full support, by 2.1 and 2.2.

**Checks.**

- LG's `T_e` and Aldous's `T_{2e}` differ by the factor `2` in all distances. The limit in 5.4 is
  `T_{(2/σ) e}`: for `σ = 1` (Poisson offspring of mean `1`) it is Aldous's CRT `crtClass e`, and
  for every `σ` it is LG's `T_e` with distances multiplied by `2/σ`.
- For the uniform plane tree (geometric offspring with `p = ½`, `σ² = 2`) the limit of 5.4 is
  `T_{√2 e}`, `1/√2` times `T_{2e}`, as in LG, Theorem 2.5, p. 278, which scales by `(2n)^(−1/2)` and
  obtains `T_e`.

*Needs:* 2.1, 2.2, 2.4, 4.1, 4.2, 4.3.

### Examples

- With `g = V(b)` for a bridge path, `T_{2g}` is the CRT path by path; the height of the CRT has the
  law of `2 max e`.

### Dependencies

Layer 4 uses Layer 2 (2.1, 2.2, 2.4), StochasticCalculus 0.1, 1.2, 1.4, 6.1 and 6.2,
BienaymeGaltonWatsonTrees 2.1, 2.3 and 2.5, SkorokhodSpace 1.3 and 3.4 (for the comparison of 4.1),
and Mathlib's Gaussian processes and measures with density.

## Layer 5: invariance principles and Aldous's theorem

Throughout, `ν` is critical, of finite variance `σ² > 0`, with `offspringSpan ν = 1` (steps 1 and 2
of 5.3 do not use the span), and `b` is a Brownian bridge on `(Ω, P)`. Two tools of
MathematicalStatisticsAsymptotic 2.2 are used, for
measurable maps through its bridge to Mathlib (`tendstoInOuterDistribution_iff_tendstoInDistribution`):
the extended continuous mapping theorem, and Slutsky's lemma
(`TendstoInOuterDistribution.of_tendstoInProbability_dist`), for random elements at a distance
tending to `0` in probability from a convergent sequence. The extended theorem is a target of that
README's 2.2, which cites van der Vaart, Theorem 18.11 (i), and has no declaration in its
`Suggested.lean`. With `gₙ = g = V` and `D₀` the set of paths at which `V` is continuous, it
applies because, almost surely, `V` is continuous at the sampled bridge path (4.2). The
continuous mapping theorem `TendstoInOuterDistribution.comp` of that `Suggested.lean` assumes `g`
continuous everywhere, so it covers the continuous maps used here, such as `codedTreeClass` in
5.4, as does Mathlib's
`ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`, but not `V`. The limits here are laws on
the separable spaces `C(I, ℝ)` and `RootedGHPSpace`. SkorokhodSpace 2.1 states the case `gₙ = g`
alone, for laws on metric spaces, with a declaration (`tendsto_map_of_ae_continuousAt`), and could
replace the extended theorem for `V`; the routes cite MathematicalStatisticsAsymptotic 2.2, which
also supplies Slutsky's lemma.

### 5.1 The Łukasiewicz bridge

Prove `tendsto_lukasiewiczBridge`: under the product law `ν^(⊗n)` conditioned on
`x_1 + ⋯ + x_n = n − 1` (Mathlib's `Measure.pi` and `ProbabilityTheory.cond`), the interpolated path
`k ↦ W_k(x)/(σ √n)` converges in distribution in `C(I, ℝ)` to `b`. (Li, §1, p. 559, conditions sums
in the domain of attraction of a stable law on the event that the `n`-th partial sum lies in a given
interval. Li, Theorem 4, p. 564, gives
the conditioned invariance principle in `D[0, 1]` from the unconditioned one and a local limit
theorem. V, Theorem 2, p. 144, quotes the Bernoulli case. Ka, §1, p. 115, treats analogous
conditioning on a late return.) The route here works directly with continuous interpolation.

1. The steps `x_i − 1` have mean `0`, variance `σ²` and law of maximal span `1` on `ℤ`
   (LocalLimitTheorems 1.1), since `offspringSpan ν = 1` and `ν{0} > 0`; `ν{0} > 0` holds because
   `ν` is critical and `σ² > 0`.
2. Fix `0 ≤ a < 1` and put `k = ⌈an⌉`, which is at most `n − 1` once `n(1 − a) ≥ 1`; `S_m = Σ_{i ≤ m} (x_i − 1)` is
   the free walk of independent offspring numbers. The interpolated path on
   `[0, a]` is a function of `(W_j)_{j ≤ k}`. When `an` is not an integer it is not a function of
   `(W_j)_{j ≤ ⌊an⌋}`, since its value at `a` lies between `W_{⌊an⌋}` and `W_{⌈an⌉}`. By the Markov
   property at time `k`, the law of `(W_j)_{j ≤ k}` under the conditioning has density
   `D_n(W_k) = P(S_{n − k} = −1 − W_k) / P(S_n = −1)` with respect to the free walk.
   LocalLimitTheorems 1.4 (`localLimit_lattice`) makes `D_n`, as a function of `y = W_k/(σ √n)`,
   converge to `D(y) = φ_{1−a}(y)/φ_1(0)` uniformly in `y`, with `φ_s(y) = p_s(y, 0)` the centred
   Gaussian density of variance `s`, since `n − k ∼ (1 − a) n`. It also bounds `D_n` uniformly:
   `P(S_m = x) ≤ C/√m` uniformly in `x`, and `P(S_n = −1) ≥ c/√n`.
3. Donsker's theorem in `C([0, 1])` (StochasticCalculus 1.5) gives the convergence of the free path
   `k ↦ W_k/√n` to `σ B`, so of the path `X_n` of this statement to a standard Brownian motion `B`.
   For a bounded continuous `F` on `C(I, ℝ)`, the conditioned mean of `F(stopAt a X_n)` is the free
   mean of `F(stopAt a X_n) D_n(W_k)`. Here `W_k/(σ √n) = X_n(k/n)` differs from `X_n(a)` by at most
   `|x_k − 1|/(σ √n)`, one step of finite variance divided by `σ √n`, which tends to `0` in
   probability. `D` is bounded and Lipschitz, so the free mean of `F(stopAt a X_n) D_n(W_k)` has the
   same limit as that of `F(stopAt a X_n) D(X_n(a))`, a bounded continuous function of `X_n`. Its
   limit is `E[F(stopAt a B) D(B_a)] = E[F(stopAt a b)]` by 4.2
   (`IsBrownianBridge.map_stopAt_eq_withDensity`). So `stopAt a X_n` converges in law to
   `stopAt a b` under the conditioning.
4. The reversed path `k ↦ −1 − W_{n−k}` has the same conditioned law (the increments are
   exchangeable), and `b(1 − ·)` is a bridge; so the convergence also holds on `[1 − a, 1]`.
   Taking `a > ½`, the two windows give tightness in `C([0, 1])`, and the windows `[0, a]` with
   `a → 1` give the finite-dimensional laws (the value at `1` is `−1/(σ√n) → 0`).

**Checks.**

- Geometric offspring with `p = ½`: `σ² = 2`, and the conditioned word is uniform on the words of
  length `n` and sum `n − 1`.
- `ν = ½ δ_0 + ½ δ_2` has span `2`: `W_n = −1` forces `n` odd, the conditioning is on a null event
  for even `n`, and the statement assumes span `1`.
- Without the conditioning, the path `k ↦ W_k/(σ √n)` converges to a standard Brownian motion
  `B`, not to `b`: at time `1` its variance is exactly `n σ²/(σ² n) = 1`, against `0` for the
  bridge. For geometric offspring with `p = ½` it is also `1`, not `σ² = 2`, because the path is
  already divided by `σ`.
- The likelihood ratio is taken at `⌈an⌉`, not at `⌊an⌋`. For `n = 3` and `a = ½`, the words
  `[1, 0, 1]` and `[1, 1, 0]` have sum `2 = n − 1` and paths `0, 0, −1, −1` and `0, 0, 0, −1`. They
  agree through `⌊an⌋ = 1`, but at time `a` the interpolated paths, before division by `σ √n`, take
  the values `−½` and `0`.

*Needs:* 4.1, 4.2; StochasticCalculus 1.4, 1.5; LocalLimitTheorems 1.1, 1.4; BienaymeGaltonWatsonTrees 2.1,
4.2 (`offspringSpan`); PopulationDynamics 1.1 (`offspringMean`); Mathlib `MeasureTheory.Measure.pi`,
`ProbabilityTheory.cond`, `MeasureTheory.MemLp`, `variance`, `ProbabilityTheory.memLp_two_of_variance_ne_zero`.

### 5.2 The Łukasiewicz path of the conditioned tree

Prove `tendsto_lukasiewicz_sizeConditionedLaw`: under `sizeConditionedLaw ν n`, the interpolated
path `k ↦ W_k(t)/(σ √n)` of the depth-first word of `t` converges in distribution to `V(b)`. (MM,
Proposition 1, p. 1659, where the Łukasiewicz path is the depth-first queue process; the route
through the bridge is that of V, §2, p. 144.) Route (proved here): by
BienaymeGaltonWatsonTrees 4.2 (`sizeConditionedLaw_degrees_eq`, with `bgwLaw_vertexCount_ne_zero` for the
positivity of `P(|T| = n)` at every large `n`, under the support properties of the Conventions),
the word of the conditioned tree has the law of the conditioned word of 5.1 rotated at
`vervaatIndex`; by 4.1 its interpolated path is `V` of the bridge path minus `t/(σ√n)`; by 5.1, 4.2
and the continuity of `V` at paths with a unique minimum (4.1), the extended continuous mapping
theorem applies (MathematicalStatisticsAsymptotic 2.2), and the term `t/(σ√n)` is removed by
Slutsky's lemma.

**Checks.**

- Geometric offspring with `p = ½`: the conditioned tree is uniform on the `catalan (n − 1)` plane
  trees (BienaymeGaltonWatsonTrees 4.4), and its Łukasiewicz path divided by `√(2n)` converges to `V(b)`.
- The limit is nonnegative and vanishes at `0` and `1`, while the bridge of 5.1 is not: the cyclic
  shift is what turns the bridge into an excursion.

*Needs:* 4.1, 4.2, 5.1; BienaymeGaltonWatsonTrees 2.5, 4.2, 4.4; MathematicalStatisticsAsymptotic
2.2.

### 5.3 Height and contour functions

Prove `tendsto_lukasiewicz_height_contour`: under `sizeConditionedLaw ν n`,

`(W/(σ √n), H/√n, C/√n) → (V(b), (2/σ) V(b), (2/σ) V(b))`

jointly in distribution in `C(I, ℝ)³`, where `W` and `H` are interpolated at speed `n` (with
`H_n = 0`) and `C` is `contourFunction`. (A3, Theorem 23, p. 280, for the contour, with
`σ n^(−1/2)` as edge length and limit `2B`; MM, Theorems 1 and 2, p. 1659, and Theorem 3, p. 1660,
for the contour and the height and their comparison with the Łukasiewicz path, under an exponential
moment (MM, Introduction); K, Theorem 3, pp. 12–14, for height and contour in the stable case,
which contains the finite-variance case; LG, Theorem 1.15, p. 265, for the height under a small
exponential moment.)

Notation: `S` is the walk `Σ_{i < k} (ξ_i − 1)` of independent offspring numbers, the Łukasiewicz
path of a forest of independent BGW trees; `I_k = min_{j ≤ k} S_j` (`walkInf w k` for a word `w`);
`ζ_j` is the first time `S`
hits `−j`; `φ_p(j) = P(ζ_j = p)` and `φ*_p(j) = P(ζ_j ≥ p)`. The tree's word is `S` stopped at
`ζ_1` (BienaymeGaltonWatsonTrees 3.4, `bgwLaw_degrees_eq`), and under `sizeConditionedLaw ν n` it
has the law of the first `n` steps given `ζ_1 = n` (BienaymeGaltonWatsonTrees 4.2,
`map_sizeConditionedLaw`). Heights are read from the walk, `H_k = walkHeight w k` (LG, (1),
p. 254; BienaymeGaltonWatsonTrees 2.2, `PlaneTree.heights_getD_eq` for a tree), and the same
formula gives the height process of a forest (BienaymeGaltonWatsonTrees 2.2,
`PlaneForest.heights_getD_eq`; DLG, (2.4), p. 46). Route (K, proof of Theorem 3, at index `2`,
with the forest and survival-conditioned estimates made explicit):

1. *Forest* (`tendsto_walkHeight_sub_forest`). For every integer `A ≥ 1`, under the law of `An`
   independent offspring numbers, `max_{k ≤ An} |H_k − (2/σ²)(S_k − I_k)|/√n → 0` in probability.
   With Donsker's theorem for `S`, this is equivalent to the joint convergence in `C([0, A])²` of
   the walk and the height, `S/(σ√n)` and `H/√n` interpolated at speed `n`, to
   `(B, (2/σ)(B − I^B))`, with `I^B` the running infimum of `B`: by Slutsky's lemma, since the
   running infimum is `1`-Lipschitz for the uniform norm. (DLG, Corollary 2.5.1, p. 59, states the
   convergence of walk, height and contour in `D(ℝ₊, ℝ³)` under the assumptions of DLG,
   Theorem 2.3.1, p. 52, which hold for a fixed law once the walk converges, by DLG, Theorem 2.3.2,
   p. 53; DLG, (1.7), p. 25, gives `H = (2/σ²)(X − I)` for `X = σB`. LG, Theorem 1.8, p. 254,
   states the height convergence in `D(ℝ₊, ℝ₊)` under a finite variance, and proves its
   functional part, p. 257, under an exponential moment.) Route (proved here, in the uniform
   topology, without the Skorokhod space and without forest contours): let `D_n` be the
   interpolation at speed `n` of `k ↦ (H_k − (2/σ²)(S_k − I_k))/√n` on `[0, A]`, and `ω(f, η)` the
   modulus of continuity on `[0, A]`. Since `D_n` is linear between grid points, for every `η > 0`,
   `max_{t ≤ A} |D_n(t)| ≤ max_{i ≤ A/η} |D_n(iη)| + ω(H/√n, η) + (2/σ²) ω((S − I)/√n, η)`, all
   three paths interpolated. Each term is small in probability:
   - *Fixed times.* For each `t`, `D_n(t) → 0` in probability (LG, Lemmas 1.9 and 1.10,
     pp. 255–256, which use only a finite variance). By time reversal at `k`, `(S_k − I_k, H_k)` has
     the law of `(M_k, K_k)`, the maximum of `S` on `[0, k]` and its number of weak record times
     in `[1, k]`; `M_k` is the sum of the first `K_k` weak ladder heights, which are independent,
     of mean `σ²/2` (LG, Lemma 1.9). The law of large numbers gives `K_k − (2/σ²) M_k = o(K_k)`
     almost surely as `K_k → ∞`; `M_k/√n` is tight by Donsker's theorem, hence so is `K_k/√n`.
   - *Walk.* `ω((S − I)/√n, η) ≤ 2 ω(S/√n, η)`, and `lim_{η→0} limsup_n P(ω(S/√n, η) > ε) = 0` by
     Donsker's theorem in `C([0, A])` (StochasticCalculus 1.5, after a change of time scale) and the
     portmanteau theorem, `ω(·, η)` being continuous on `C([0, A])`.
   - *Height.* `lim_{η→0} limsup_n P(ω(H/√n, η) > ε) = 0`. This is property (ii) in DLG, proof of
     Theorem 2.3.1, pp. 53–57, with time scale `n` and height scale `√n` (DLG's `pγ_p` and `γ_p`
     at `γ_p = p`). The discrete argument uses the fixed-time estimate and Donsker's theorem
     to control increments at the grid times (DLG's `A_1`). Between grid times it uses the times
     `τ_k` at which `H` exceeds by `ε/5` its minimum since `τ_{k−1}`. Their successive gaps are
     independent and identically distributed (DLG, Lemma 2.3.4, p. 55). At a stopping time `τ` of
     the walk, write `X_i = S_{τ+i} − S_τ`. DLG, Lemma 2.3.5, p. 55, identifies
     `H_{τ+j} − min_{τ ≤ k ≤ τ+j} H_k` with the number of indices `0 ≤ i < j` such that
     `X_i = min_{i ≤ l ≤ j} X_l`. Equivalently, `j − i` is a weak upper record time of the reversed
     walk `k ↦ X_j − X_{j−k}`. This is the height formula for `X`, so the process of differences
     is independent of the walk up to `τ` and has the law of `(H_j)_{j ≥ 0}`. Each gap
     `τ_k − τ_{k−1}` is the first time this process at `τ = τ_{k−1}` exceeds `ε/5`.
     DLG, Lemma 2.3.3, p. 54, bounds the probability of a short gap before time `A` using the
     distribution of the first gap. Bound `P(τ_1 ≤ x)` by the probability
     that `H` exceeds `ε√n/5` before the first passage `T` of `S` at `−⌊η√n⌋`, plus `P(T ≤ xn)`,
     which Donsker's theorem controls. Before `T` the walk codes `⌊η√n⌋` independent trees, and
     their maximal height is the extinction time minus `1` of a BGW process started from
     `⌊η√n⌋` individuals (BienaymeGaltonWatsonTrees 3.3, `isGaltonWatson_generationSize`;
     PopulationDynamics 1.2, `IsGaltonWatson.pgf_eq_iterate`). This is DLG's condition (2.28),
     p. 52, which at finite variance follows from `q_m = P(Z_m > 0) ≤ 1/(c m)` for the process
     started from one individual (proved here; DLG, proof of Theorem 2.3.2, pp. 57–58, obtains
     (2.28) in the stable case through Slack's theorem). This bound is weaker than Kolmogorov's
     estimate `m P(Z_m > 0) → 2/σ²`, which KestenStigumAndCriticalBranching 4.1 owns and which
     implies it for large `m`. Only the bound is used, and it is proved here directly, so that
     roadmap is not a supplier of this one. By criticality, and since `ν{k₀} > 0`
     for some `k₀ ≥ 2` (Conventions), the generating function satisfies
     `f(1 − x) ≥ 1 − x + c x²` on `[0, 1]` for some `c > 0`; so `q_{m+1} = 1 − f(1 − q_m) ≤ q_m − c q_m²`,
     `1/q_{m+1} ≥ 1/q_m + c`, and `q_m ≤ 1/(c m)`. From `⌊η√n⌋` individuals the survival
     probability at time `m = ⌈ε√n/5⌉` is at most `⌊η√n⌋ q_m ≤ 5η/(c ε)`, small as `η → 0`.
     Finally the positive jumps of `H/√n` are `1/√n`, so the oscillation control of the step path
     gives that of the interpolated path.
2. *Conditioned on survival* (`tendsto_walkHeight_sub_survival`): under `P(· | ζ_1 ≥ n)`,
   `max_{k < n} |H_k − (2/σ²) S_k|/√n → 0` in probability (`I = 0` before `ζ_1`). (K, Theorem 2,
   p. 10, states the joint convergence of `(S, H)` under `ζ_1 ≥ n`, which implies this at index `2`;
   K cites the remark after DLG, Proposition 2.5.2, p. 62, which leaves its proof to the reader.)
   Route (proved here, by the method of DLG, proof of Proposition 2.5.2, pp. 61–62): in the forest
   of step 1, the first tree with at least `n` vertices has the law `P(· | ζ_1 ≥ n)`; its walk and
   heights are those of the forest after its starting time `m`, where `I` stays equal to `S_m`; so
   its discrepancy is at most that of the forest on `[0, m + n]`. Its index `J` is geometric with
   parameter `P(ζ_1 ≥ n) ≥ c n^(−1/2)` (BienaymeGaltonWatsonTrees 4.5), so `J ≤ δ√n` with
   probability at least `1 − e^(−cδ)`, and then `m ≤ ζ_{⌊δ√n⌋}`, which exceeds `An` with
   probability at most `P(min_{[0, A]} σB > −δ) + o(1)` (Donsker), small for `A` large.
3. *Transfer to `ζ_1 = n`* (K, Lemma 2, (5), p. 7, with the truncation of K, proof of Lemma 4,
   pp. 10–11). Fix `0 < a < 1`, as in K, Lemma 2, `k = ⌊an⌋` and `α > 1`. (At `a = 0` the window
   below fails, since `S_0 + 1 = 1 < √n/α` for large `n`; there the result is `H_0 = W_0 = 0`.)
   For `F` a function of `(S_0, …, S_k)`, the Markov
   property at time `k` gives `E[F | ζ_1 = n] = E[F R_n(S_k + 1) | ζ_1 ≥ n]` with
   `R_n(j) = (φ_{n−k}(j)/φ_n(1)) / (φ*_{n−k}(j)/φ*_n(1))`. On the window
   `S_k + 1 ∈ [√n/α, α√n]`, `R_n ≤ C_α` for large `n`:
   `φ_{n−k}(j) = (j/(n − k)) P(S_{n−k} = −j) ≤ C α/n` by BienaymeGaltonWatsonTrees 3.5 (Kemperman's formula for forests) and LocalLimitTheorems
   1.4 (`P(S_m = x) ≤ C/√m` uniformly in `x`); `φ*_{n−k}(j) ≥ φ*_{n−k}(⌈√n/α⌉)`, whose lower limit
   is positive by Donsker's theorem; and `φ*_n(1)/φ_n(1) ≤ C n` by BienaymeGaltonWatsonTrees 4.5.
   (K, Lemma 3 and (12), p. 10, give the limits; only these bounds are needed.) Take for `F` the
   indicator that `max_{j ≤ k} |H_j − (2/σ²) S_j| > ε√n` times the indicator of the window: its
   conditional expectation given `ζ_1 = n` is at most `C_α` times a probability that tends to `0` by
   step 2. Leaving the window has small probability for large `α`: by 5.2, `S_k/(σ√n)` converges
   under `ζ_1 = n` to `V(b)(a)`, which is almost surely positive (4.2). Result: under
   `sizeConditionedLaw ν n`, `max_{j ≤ an} |H_j − (2/σ²) W_j|/√n → 0` in probability. Relative to
   the forest law the density is `1_{ζ_1 > k} φ_{n−k}(S_k + 1)/φ_n(1)`, of order `√n` on the window;
   an error of probability `o(1)` under the forest law could survive that factor, which is why step
   2 conditions on survival.
4. *Contour against height, on the raw clock* (K, (18)–(20), pp. 12–13, with K's limit
   `b_{⌊an⌋}/n → 2a` after (19), p. 13). Let `C_u`, `0 ≤ u ≤ 2(n − 1)`, be the raw contour,
   interpolated linearly, extended by `C_u = 0` on `[2(n − 1), 2n]` as in K, Definition 3, p. 4,
   so that `C_{2nt}` is defined for `t ∈ [0, 1]`, and `b_i = 2i − H_i` its first visit of vertex
   `i < n`. Write `H_{nt}` for the height interpolated at speed `n`. Raw time `2nt` is in general
   not the first visit of vertex `nt` (Checks), so the vertex is read off an inverse clock. Fix
   `0 < a < a′ < 1`, put `m = ⌊a′n⌋` and `M_n = max_{j ≤ m} H_j`, and take `n` so large that
   `an < m`; `m < n` holds since `a′ < 1`.
   - *Strict prefix.* By step 3 at `a′` and 5.2, `M_n/√n` is tight, so `M_n/n → 0` in probability
     and `b_m = 2m − H_m ≥ 2a′n − 2 − M_n > 2an` with probability tending to one.
   - *Inverse clock.* The first visits increase strictly, `b_{j+1} − b_j = 2 − (H_{j+1} − H_j) ≥ 1`,
     since the next vertex in depth-first order is at most one level deeper, and `b_0 = 0`. On the
     event `b_m > 2an`, every `t ≤ a` has a unique `i` with `b_i ≤ 2nt < b_{i+1}`, and `i < m`. So
     `i + 1 ≤ m < n = t.size`, which is the hypothesis of BienaymeGaltonWatsonTrees 2.3,
     `PlaneTree.abs_contour_sub_heights_le`. From `2i − H_i ≤ 2nt < 2i + 2 − H_{i+1}`,
     `|i − nt| ≤ M_n/2 + 1`, uniformly in `t ≤ a`.
   - *Comparison.* The two integers around `2nt` lie in `[b_i, b_{i+1}]`, so that lemma gives
     `|C_{2nt} − H_i| ≤ |H_{i+1} − H_i| + 1`. The times `t`, `i/n` and `(i + 1)/n` lie in `[0, m/n]`.
     With `ω_m` the modulus of continuity on `[0, m/n]`, this gives
     `max_{t ≤ a} |C_{2nt} − H_{nt}|/√n ≤ 1/√n + 2 ω_m(H/√n, (M_n + 2)/n)`.
   - *Limit.* By step 3 at `a′`, `H/√n − (2/σ)(W/(σ√n)) → 0` uniformly on `[0, m/n]`, and
     `W/(σ√n)` converges in `C([0, 1])` by 5.2. So the modulus of `H/√n` on `[0, m/n]` at a scale
     tending to `0` in probability tends to `0` in probability. Since `(M_n + 2)/n → 0` in
     probability, `max_{t ≤ a} |C_{2nt} − H_{nt}|/√n → 0` in probability (K, (20)).

   On the event `b_m > 2an`, every raw time `2nt` with `t ≤ a` is below `b_m ≤ b_{n−1}`. So neither
   the final descent from the last vertex to the root, raw times `[b_{n−1}, 2(n − 1)]`, nor the
   constant-zero extension on `[2(n − 1), 2n]` (K, Definition 3, p. 4) is used on this prefix. The
   declared `contourFunction t s` is `C_{2(n−1)s}`, compared with `H` at
   `(n − 1)s`, within one step of the speed-`n` clock. (K's `g̃_n(t) → t/2` compares `C_{nt}`, not
   `C_{2nt}`, with `H_{n g̃_n(t)}`.)
5. *Whole interval* (K, (21), p. 13, and the argument after it, with (22), pp. 13–14). Write
   `𝒞 = contourFunction t`, so `𝒞(s) = C_{2(n−1)s}`, and take `n > 1`.
   - *Contour.* The contour of the mirror tree, which reverses the order of the children of every
     vertex, is the reversed contour `u ↦ C_{2(n−1)−u}`: BienaymeGaltonWatsonTrees 2.3,
     `PlaneTree.mirror_spec`, gives `t.mirror.size = t.size` and
     `t.mirror.contour = t.contour.reverse`, and linear interpolation at speed `2(n − 1)` takes the
     reversed list to the time-reversed function. The size-conditioned law is invariant under
     mirroring, because the product weights are: `sizeConditionedLaw ν n` unfolds to
     `simplyGeneratedLaw (fun k ↦ ν {k}) n`, to which BienaymeGaltonWatsonTrees 4.1,
     `map_mirror_simplyGeneratedLaw`, applies. By steps 3 and 4 and 5.2, `𝒞/√n` converges
     in law on `[0, a]` for every `a < 1`. Mirroring gives the same on `[1 − a, 1]`. With `a > ½`
     the two windows overlap, so `𝒞/√n` is tight in `C([0, 1])` (K, (21)).
   - *Height.* Mirroring does not reverse the height function (Checks), so the height needs its own
     argument. For `i < n`, `H_i = C_{b_i} = 𝒞(b_i/(2(n − 1)))` with `b_i = 2i − H_i`
     (BienaymeGaltonWatsonTrees 2.3, `PlaneTree.contour_spec`), and `H_n = 0 = 𝒞(1)`. The normalized
     first-visit time satisfies `b_i/(2(n − 1)) − i/n = i/(n(n − 1)) − H_i/(2(n − 1))`. Its absolute
     value is at most `δ_n = (max H + 2)/(2(n − 1))`, since `i/(n(n − 1)) ≤ 1/n`. On
     `[i/n, (i + 1)/n]` the interpolated height is a convex combination of `H_i` and `H_{i+1}`.
     These are values of `𝒞` at times within `δ_n + 1/n` of every point of that interval, so
     `max_{s ∈ [0, 1]} |H(s) − 𝒞(s)|/√n ≤ ω(𝒞/√n, δ_n + 1/n)`, with `ω` the modulus of continuity
     on `[0, 1]`.
   - *Conclusion.* The contour visits every vertex and no other depth, so `max H = max 𝒞`:
     BienaymeGaltonWatsonTrees 2.3, `PlaneTree.foldr_max_contour`, identifies the largest contour
     term with `t.height`, the largest preorder height, and linear interpolation preserves the
     maximum of both sequences (with `H_n = 0`). Since
     `max 𝒞/√n` is tight, `δ_n → 0` in probability. Tightness of `𝒞/√n` in `C([0, 1])` gives
     `lim_{η→0} limsup_n P(ω(𝒞/√n, η) > ε) = 0` (Arzelà–Ascoli). Hence
     `max_{[0, 1]} |H − 𝒞|/√n → 0` in probability, up to the endpoint `H_n = 𝒞(1) = 0`. K's
     argument after (21) runs the same bound through his clock `g̃_n` and the gaps `b_{k+1} − b_k`.
6. *Joint limit.* By 5.2, `W/(σ√n) → V(b)`. By step 3, `H/√n − (2/σ)(W/(σ√n)) → 0` uniformly on every
   `[0, a]`, `a < 1`: the interpolated paths on `[0, a]` use indices up to `⌈an⌉ ≤ a′n` for any
   `a < a′ < 1` and large `n`, which step 3 at `a′` covers. By step 5, `C/√n − H/√n → 0` uniformly
   on `[0, 1]` and all three are tight. A
   joint limit point `(W', H', C')` has `C' = H'`, and `H' = (2/σ) W'` on `[0, 1)`, hence on
   `[0, 1]` by continuity, so it is `(V b, (2/σ) V b, (2/σ) V b)` in law.

**Checks.**

- For the offspring word `[2, 2, 0, 0]`, the walk is `0, 1, 2, 1, 0`. Among the indices
  `i < 4`, only `i = 0` attains the minimum on `[i, 4]`, so `walkHeight` gives `1`. Counting
  weak upper records of the forward walk at positive times gives `2`, at times `1` and `2`.
- Geometric offspring with `p = ½`, `σ² = 2`: the contour of the uniform tree is a Dyck path of length
  `2(n − 1)`, and `C/√n → √2 V(b)`; with LGM's scaling `(2(n − 1))^(−1/2)` (LGM counts edges) the
  limit is `V(b)`, as in LGM, Theorem 2.10, p. 12.
- In the limit `H ≈ (2/σ²) W`: for geometric offspring with `p = ½` (`σ² = 2`) the height and the
  Łukasiewicz path coincide, and for Poisson offspring of mean `1` (`σ = 1`) the height is twice the
  Łukasiewicz path. The factor `σ/2` in place of `2/σ` would give `H ≈ W/2` in the Poisson case.
- `H_n = 0` is the exact endpoint convention (LG, p. 265), which makes the interpolated height a
  function vanishing at `0` and `1`. The depth `H_{n−1}` of the last vertex can be positive (it is
  `1` for `node [leaf]`), but by 5.3 `H_{n−1}/√n → 0` in probability, so the convention does not
  change the limit.
- The forest's density `1_{ζ_1 > k} φ_{n−k}(S_k + 1)/φ_n(1)` with `S_k + 1 ≈ √n`: by Kemperman's
  formula and the local limit theorem `φ_{n−k}(√n) ≍ n^(−1)` and `φ_n(1) ≍ n^(−3/2)`, so the ratio is
  of order `√n`, unbounded; the ratio `R_n` of step 3 stays bounded on the window.
- With the clock `g_n(t) → t/2` applied to `C_{2nt}`, the contour would be compared with `H_{nt/2}`
  and the limit would be `(2/σ) e(t/2)`, which does not vanish at `t = 1`.
- Mirroring reverses the contour, not the height function. `node [node [leaf], leaf]` has heights
  `0, 1, 2, 1` (then `H_4 = 0`) and contour `0, 1, 2, 1, 0, 1, 0`. Its mirror `node [leaf, node [leaf]]`
  has the reversed contour `0, 1, 0, 1, 2, 1, 0` but heights `0, 1, 1, 2`. Reversing `0, 1, 2, 1, 0`
  gives `0, 1, 2, 1, 0` again, not `0, 1, 1, 2, 0`.
- First visits in the same tree: `b_i = 0, 1, 2, 5` and `C_{b_i} = 0, 1, 2, 1 = H_i`. The normalized
  times `b_i/6 = 0, 1/6, 1/3, 5/6` differ from `i/4 = 0, 1/4, 1/2, 3/4` by `0, −1/12, −1/6, 1/12`.
  These match `i/(n(n − 1)) − H_i/(2(n − 1))` and lie within `δ_4 = 4/6`.
- Inverse clock in the same tree (`n = 4`), at `t = ¼`: raw time `2nt = 2` is `b_2`, the first visit
  of vertex `2`, at height `2`, while `nt = 1` has `H_1 = 1`. So raw time `2nt` is not the first
  visit of vertex `nt`. With `a = ¼` and `a′ = ¾`, step 4 has `m = 3`, so `an = 1 < m < n = 4`, and
  `b_m = b_3 = 5 > 2an = 2`. Step 4's index is `i = 2`, since `b_2 = 2 ≤ 2 < b_3 = 5`, so
  `i + 1 = 3 ≤ m < 4 = t.size`, and `|i − nt| = 1 ≤ M_n/2 + 1 = 2`; then
  `|C_2 − H_2| = 0 ≤ |H_3 − H_2| + 1 = 2`. Here `m = n − 1`: the prefix reaches the last vertex.

*Needs:* 4.2, 5.2; BienaymeGaltonWatsonTrees 2.2 (`PlaneTree.heights_getD_eq`,
`PlaneForest.heights_getD_eq`), 2.3 (`PlaneTree.contour_spec`, `PlaneTree.abs_contour_sub_heights_le`,
`PlaneTree.foldr_max_contour`, `PlaneTree.mirror_spec`), 3.3, 3.4, 3.5, 4.1
(`map_mirror_simplyGeneratedLaw`), 4.2, 4.5; PopulationDynamics 1.2 (`IsGaltonWatson.pgf_eq_iterate`); LocalLimitTheorems 1.4;
StochasticCalculus 1.5; MathematicalStatisticsAsymptotic 2.2.

### 5.4 Aldous's theorem

Prove `tendsto_scaledTreeClass_sizeConditionedLaw`: under `sizeConditionedLaw ν n`,
`scaledTreeClass t n^(−1/2)` converges in distribution in `RootedGHPSpace` to
`codedTreeClass ((2/σ) V(b))`, the CRT scaled by `σ⁻¹`: by 2.4 (`codedTreeClass_smul` with
`a = σ⁻¹` and `g = 2 V(b)`), it is `RootedGHPSpace.scale σ⁻¹ (crtClass (V b))`, root included.
(A3, Theorem 23, p. 280, in Aldous's own
topology on trees; LGM, Theorem 3.9, p. 21, for uniform plane trees in the pointed
Gromov–Hausdorff space; K, Remark 2, p. 14, for the Gromov–Hausdorff form in the stable case.)
Route (proved here, as LGM, proof of Theorem 3.9): by 5.3,
`codedTreeClass (n^(−1/2) contourFunction) → codedTreeClass ((2/σ) V b)` in distribution, by the
continuity of `codedTreeClass` (2.4) and the continuous mapping theorem; by 3.2 the distance from
`scaledTreeClass t n^(−1/2)` is at most `2 n^(−1/2) + 1/n → 0`, uniformly in `t`, and Slutsky's
lemma (MathematicalStatisticsAsymptotic 2.2) concludes.

**Checks.**

- Uniform plane trees: `σ² = 2`, the limit is `T_{√2 e}`; LG, Theorem 2.5, p. 278, obtains `T_e` from
  `(2n)^(−1/2)` times the tree, which agrees, `(2n)^(−1/2) = 2^(−1/2) n^(−1/2)`.
- Without the measures the statement projects, by GromovHausdorffProkhorov 6.1, to the convergence of
  the rescaled trees to `T_{(2/σ) e}` in Mathlib's `GHSpace`.
- With distances scaled by `n^(−1/2)` and offspring of variance `σ²`, the limit height is
  `(2/σ) max e`; a scaling by `σ n^(−1/2)/2` makes the limit `T_e` for every law.

*Needs:* 2.4, 3.2, 4.4, 5.3; GromovHausdorffProkhorov 5.3, 5.4 (`RootedGHPSpace.scale`), 6.1 (for
the second Check), 7.1; MathematicalStatisticsAsymptotic 2.2.

### 5.5 Vervaat's theorem

Prove `IsBrownianBridge.isNormalizedExcursion_vervaat`: for a Brownian bridge `b`, `V(b)` is a
normalized Brownian excursion. (V, Theorem 1, p. 143, where the excursion is defined from Brownian
motion between the zeros around time `1`.) Route (proved here, through the uniform plane tree): take
`ν = geometricMeasure ½`, `σ² = 2`, so that the size-conditioned tree is uniform
(BienaymeGaltonWatsonTrees 4.4) and its contour is a simple random walk excursion of length `2(n − 1)`
conditioned on first hitting `−1` at time `2n − 1` (LGM, proof of Theorem 2.10, p. 12). For that
walk LGM proves that, scaled by `(2(n − 1))^(−1/2)`, the one-time marginal converges to the density
of LGM, (1) ((2), pp. 12–13), sketches the two-time marginal (pp. 13–14) and leaves the higher ones
as the same computation, which is proved here: its two ingredients are the local
limit theorem for the simple random walk (LGM, Lemma 2.11, p. 12; LocalLimitTheorems 1.5 for laws of
span `2`) and Kemperman's formula `P_ℓ(T = n) = ((ℓ + 1)/n) P_ℓ(S_n = −1)` (LGM, Lemma 2.12, p. 12;
BienaymeGaltonWatsonTrees 3.5 for the offspring law `½ δ_0 + ½ δ_2`, whose Łukasiewicz steps are `±1`), with
the reflection principle for the killed transition probabilities (LGM, p. 14): for `x, y > 0`, the
walk from `x` reaches `y` at time `m` without hitting `0` with probability
`P(S_m = y − x) − P(S_m = y + x)`, by RandomWalkFluctuationTheory 1.2
(`measure_exists_le_walk_and_walk_eq`) applied to `−S` with `a = x ≥ 1`, `b = x − y ≤ a`, and the symmetry
of the walk. The contour walk is killed at `−1`, not at `0`: shifting by one unit, at
`x = ℓ + 1` and `y = r + 1`, the contour walk from height `ℓ ≥ 0` reaches height `r ≥ 0` at time
`m` without hitting `−1` with probability `P(S_m = r − ℓ) − P(S_m = ℓ + r + 2)`, LGM's formula
on p. 14. (From height `1` back to `1` in two steps this is `½ − 0 = ½`, the paths through `2` and
through `0`; killing at `0` would give `¼`.) On the other hand 5.3 gives
`C/√n → √2 V(b)`, hence the convergence of the same marginals to those of `V(b)`. The two limits
agree, so `V(b)` has the marginals of LGM, (1).

**Checks.**

- At `t = ½`, `V(b)(½)` has density `(8√2/√π) x² e^(−2x²)` (4.3), mean `√(2/π)`, while `b(½)` is
  centred Gaussian of variance `¼`.
- The marginals of LGM, (1), are invariant under `t ↦ 1 − t`, and so is the law of `V(b)`, since the
  reversed bridge is a bridge and reversal commutes with `V` at paths with a unique minimum.

*Needs:* 4.3, 5.3; BienaymeGaltonWatsonTrees 3.5, 4.4; LocalLimitTheorems 1.5;
RandomWalkFluctuationTheory 1.2.

### Examples

- Uniform plane trees (`ν` geometric with `p = ½`): `n^(−1/2)` times the tree converges to `T_{√2 e}`.
- Uniform binary trees with `2m + 1` vertices come from `½ δ_0 + ½ δ_2`, of span `2`, and are outside
  the statements here; Cayley trees come from Poisson offspring of mean `1`, `σ = 1`, and the limit of
  the ordered trees is `T_{2e}`, Aldous's CRT.

### Dependencies

Layer 5 uses Layers 2–4 (2.4, 3.2, 4.1–4.4), BienaymeGaltonWatsonTrees 2.1, 2.2, 2.3, 2.5, 3.3, 3.4,
3.5, 4.1, 4.2, 4.4 and 4.5, PopulationDynamics 1.1 and 1.2, StochasticCalculus 1.4 and 1.5,
LocalLimitTheorems 1.1, 1.4 and 1.5, MathematicalStatisticsAsymptotic 2.2, RandomWalkFluctuationTheory
1.2 and GromovHausdorffProkhorov 5.3, 5.4, 6.1 and 7.1. Inside the layer, 5.2 uses 5.1, 5.3 uses 5.2,
and 5.4 and 5.5 use 5.3. It does not
use the Skorokhod space: every path here is continuous, and the forest estimate of 5.3, step 1, is
proved for interpolated paths in `C([0, A])`, from an estimate at fixed times, Donsker's theorem in
`C` and a modulus bound for the discrete height process; DLG's theorem in `D(ℝ₊, ℝ³)` is cited as
the source statement only.

## Downstream consumers

Roadmaps on the geometry of the CRT (its finite-dimensional marginals and Aldous's binary trees, its
leaves and Hausdorff dimension, re-rooting invariance, cut trees and fragmentations), on random
planar maps and the Brownian map (whose construction starts from the CRT and labels on it), on
Brownian motion indexed by trees, and on stable trees and looptrees would build on Layers 1, 2 and 4.
Invariance principles for other families of conditioned trees build on Layer 5.

## Scope and ownership

This roadmap owns: real trees in a Mathlib metric space (`IsRealTree`, `treeSegment`), the
four-point characterization, rooted real trees and most recent common ancestors, the bridge with
`Λ`-trees at `Λ = ℝ` and closedness under Gromov–Hausdorff and rooted Gromov–Hausdorff–Prokhorov
limits (Layer 1); trees coded by continuous functions on `[0, 1]`, their mass measures, re-rooting,
the Lipschitz bounds and the measurability and scaling of the coding (Layer 2); plane trees with
rescaled graph distance and uniform measure as rooted measured metric spaces, and their comparison
with coded trees (Layer 3); the continuous Vervaat transform and its exact relation with the discrete
one, the existence of a process with the bridge hypothesis (an image of Wiener measure), the density
of the Brownian bridge on `[0, a]`, `a < 1`, with respect to Wiener measure, the
uniqueness of the minimum of the Brownian bridge, the normalized excursion through its
marginals and the CRT `T_{2e}` (Layer 4); the conditioned invariance principles in `C([0, 1])` for
critical aperiodic offspring laws of finite variance, Aldous's theorem in the rooted
Gromov–Hausdorff–Prokhorov space and Vervaat's theorem (Layer 5). The definitions listed in
`Suggested.lean` are this roadmap's, except the statement abbreviations `IsBrownianBridge` and
`IsBrownianOnUnit`.

Stated elsewhere and used here:

- BienaymeGaltonWatsonTrees owns plane trees, their addresses, the Łukasiewicz path, height and contour
  sequences, the contour function on `[0, 1]`, the discrete Vervaat transform, the BGW law, the
  size-conditioned law, the span and the `n^(−3/2)` asymptotics; Layers 3 and 5 rescale them and
  define no tree or coding of their own.
- GromovHausdorffProkhorov owns compact metric probability spaces, the rooted and unrooted
  distances, the class spaces, their Polish structure, the estimates for correspondences,
  parametrizations and approximate isometries, scaling of unrooted and rooted classes and the Borel structure of
  random classes; Layers 2, 3 and 5 apply them to trees.
- StochasticCalculus owns path laws on `C(I, ℝ)`, their generation by evaluations and their
  uniqueness from finite-dimensional laws (0.1), Wiener measure (1.2), the Brownian bridge (1.4),
  Donsker's theorem in `C([0, 1])` (1.5), the Markov property (6.1) and the reflection principle
  with the hitting density (6.2); 4.2 only realizes the bridge hypothesis of this roadmap as an
  image of 1.2's Wiener measure (`exists_isBrownianBridge`). LocalLimitTheorems owns maximal span
  (1.1) and the lattice local limit theorems (1.4, 1.5); RandomWalkFluctuationTheory owns the
  reflection principle of the simple random walk (1.2); MathematicalStatisticsAsymptotic owns the
  extended continuous mapping theorem and Slutsky's lemma (2.2); PopulationDynamics owns
  `offspringMean`; ArcwiseConnectedness owns arcs in Hausdorff spaces; FreeGroupsAndLimitGroups 9.2
  owns `Λ`-trees; TopologicalDataAnalysis 5.4 owns correspondences and the distortion formula for
  `ghDist`; the Hopf–Rinow roadmap, Layer 4, owns length and geodesic spaces, pinned in Tau Ceti as
  `TauCeti.IsGeodesicSpace`.
- Kemperman's formula for forests is consumed from BienaymeGaltonWatsonTrees 3.5 only. That item's
  route uses the hitting-time theorem of BranchingProcessesAndRandomGraphs 1.1; this roadmap uses
  nothing from BranchingProcessesAndRandomGraphs directly.
- SkorokhodSpace 3.4 owns the Vervaat transform on `D([0,1];ℝ)` and its identity for step paths;
  4.1 owns the transform on `C([0,1])`, with the drift correction and the identity for interpolated
  paths, and states that the two agree.

SpectrallyPositiveLevyProcesses 5.2 and 6.1–6.3 own, for `1 < α ≤ 2`, the stable bridge, the
uniqueness of its minimum, Vervaat's theorem and the normalized excursion `N^{(1)}`; their case
`α = 2`, where the process is `√2` times Brownian motion, is `√2` times 4.2, 4.3 and 5.5 here. The
statements kept here differ in carrier (random variables in `C([0, 1])`, not laws on `D([0,1];ℝ)`),
in the definition of the excursion (through its marginals, not through Itô's measure) and in the
route (through uniform plane trees). The comparison at `α = 2` is stated in
SpectrallyPositiveLevyProcesses; this roadmap uses nothing from it.

CATZeroSpaces, Layer 1, Examples, observes that a geodesic space satisfying Gromov's four-point
condition is CAT(0).

Not treated here: stable trees, the height process of a Lévy process, Lévy trees and looptrees;
the asymptotics of the survival probability of the critical BGW process (Kolmogorov's estimate,
owned by KestenStigumAndCriticalBranching 4.1; 5.3, step 1, proves and uses only the weaker bound
`P(Z_m > 0) ≤ 1/(cm)`);
cut trees and fragmentations; the Brownian snake; local convergence of noncompact trees and the
pointed Gromov–Hausdorff–Prokhorov distance for locally finite measures; curvature bounds of real
trees (CAT(0) and CAT(κ) properties); the Itô excursion measure; the finite-dimensional marginals of
the CRT; trees conditioned on other quantities than their number of vertices; offspring laws of
infinite variance or of span larger than `1`; and convergence in the Skorokhod space.

## Exact supplier contracts

### From Mathlib

- `Path`, `Isometry`, `IsometryEquiv`, `PathConnectedSpace`, `IsConnected`, `Set.Icc`,
  `Set.projIcc`, `Int.fract`, `unitInterval` (`Mathlib/Topology/UnitInterval.lean`) with its
  `MeasureTheory.MeasureSpace` instance and `IsProbabilityMeasure (volume : Measure I)`
  (`Mathlib/MeasureTheory/Constructions/UnitInterval.lean`).
- `Metric.gromovProduct x y z = (dist x y + dist x z − dist y z)/2`, base point first, with
  `Metric.gromovProduct_eq`, `Metric.gromovProduct_comm` and `Metric.gromovProduct_nonneg`
  (`Mathlib/Topology/MetricSpace/GromovProduct.lean`): the Gromov products of 1.3.
- `SeparationQuotient` and `SeparationQuotient.instMetricSpace`, the metric space of a pseudometric
  space (`Mathlib/Topology/MetricSpace/Basic.lean`); `SeparationQuotient.surjective_mk`.
- `GromovHausdorff.GHSpace`, `GromovHausdorff.GHSpace.Rep`, `GromovHausdorff.ghDist`
  (`Mathlib/Topology/MetricSpace/GromovHausdorff.lean`).
- `ContinuousMap` with the uniform norm on a compact space, and `ContinuousMap.measurableSpace`, the
  Borel σ-algebra (`Mathlib/MeasureTheory/Constructions/BorelSpace/ContinuousMap.lean`);
  `BoundedContinuousFunction`; `LipschitzWith`.
- `MeasureTheory.Measure.uniformOfFinset` (`Mathlib/Probability/Distributions/Uniform.lean`), with
  no probability instance: `isProbabilityMeasure_uniformOfFinset_univ` above supplies it for the
  vertex set. `MeasureTheory.Measure.map` of a probability measure is a probability measure
  (`Mathlib/MeasureTheory/Measure/Typeclasses/Probability.lean`).
- `ProbabilityTheory.IsGaussianProcess`
  (`Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean`), with
  `ProbabilityTheory.IsGaussianProcess.isProbabilityMeasure` and
  `ProbabilityTheory.IsGaussianProcess.of_isGaussianProcess` (a process whose values are linear
  combinations of finitely many values of a Gaussian process is Gaussian)
  (`Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Basic.lean`), whose finite
  restrictions satisfy `ProbabilityTheory.HasGaussianLaw` with its `aemeasurable` field
  (`Mathlib/Probability/Distributions/Gaussian/HasGaussianLaw/Def.lean`),
  `ProbabilityTheory.covariance`, `ProbabilityTheory.IsBrownianReal`, which extends
  `ProbabilityTheory.IsPreBrownianReal`, with `IsPreBrownianReal.isGaussianProcess`,
  `IsPreBrownianReal.integral_eval` and `IsPreBrownianReal.covariance_eval`
  (`Mathlib/Probability/BrownianMotion/Basic.lean`),
  `ProbabilityTheory.gaussianPDFReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`).
- `MeasureTheory.Measure.pi`, `ProbabilityTheory.cond`, `MeasureTheory.MemLp`, `ProbabilityTheory.variance` with
  `ProbabilityTheory.memLp_two_of_variance_ne_zero` (`Mathlib/Probability/Moments/Variance.lean`),
  `MeasureTheory.Measure.withDensity`, `MeasureTheory.ext_of_generate_finite`, `measurable_of_Iic`
  (`Mathlib/MeasureTheory/Constructions/BorelSpace/Order.lean`); `MeasureTheory.ProbabilityMeasure` with the
  topology of weak convergence, `MeasureTheory.ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`, and the
  portmanteau theorem (`Mathlib/MeasureTheory/Measure/Portmanteau.lean`); `MeasureTheory.levyProkhorovDist`.

### From Tau Ceti

- `TauCeti.IsGeodesicSegment` and `TauCeti.IsGeodesicSpace`
  (`TauCeti/Topology/MetricSpace/Length.lean`), with
  `TauCeti.isGeodesicSpace_iff_exists_mem_geodesicPaths`, the equivalent form by geodesic paths
  on `[0, 1]`, including coincident endpoints, and `TauCeti.mem_geodesicPaths_iff_isGeodesicSegment`
  (a geodesic path extended by Mathlib's `Set.IccExtend` is a geodesic segment)
  (`TauCeti/Topology/MetricSpace/GeodesicPath.lean`): the hypothesis of 1.3. `Suggested.lean`
  imports `TauCeti.Topology.MetricSpace.Length`.
- Through GromovHausdorffProkhorov: `TauCeti.IsMetricCoupling`
  (`TauCeti/Topology/EMetricSpace/MetricCoupling.lean`) and `TauCeti.gromovProkhorovEDist`
  (`TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovProkhorov.lean`).

### From TauCetiRoadmap.BienaymeGaltonWatsonTrees

Items are cited as "layer.item" of BienaymeGaltonWatsonTrees; `Suggested.lean` imports its `Suggested.lean`.

- 1.1: `PlaneTree` (`node : List PlaneTree → PlaneTree`), `PlaneTree.vertices` (Ulam–Harris
  addresses in depth-first order, root `[]`), `PlaneTree.size`.
- 2.1: `lukasiewiczPath w k = Σ_{i < k} (w_i − 1)`, `PlaneTree.degrees`.
- 2.2: `PlaneTree.heights` (`H_0, …, H_{n−1}`), `PlaneTree.heights_getD_eq` (heights of a tree
  read from its Łukasiewicz path, for `n < t.size`), `PlaneForest.heights_getD_eq` (the same
  formula for the height function and the path of a forest).
- 2.3: `PlaneTree.contour`, `PlaneTree.contourAddresses` (the address-valued contour),
  `PlaneTree.contourFunction : C(unitInterval, ℝ)` (speed `2(n − 1)`, zero for `leaf`),
  `PlaneTree.contour_spec` (length `2n − 1` of the contour, and the depth `H_i` at step `2i − H_i`),
  `PlaneTree.contourAddresses_spec` (the `i`-th vertex in depth-first order first occurs in the
  address-valued contour at step `2i − H_i`), `commonPrefixLength`,
  `PlaneTree.isLeast_contour_commonAncestor` (for `i ≤ j < n`, the least contour value between the
  first visits of the `i`-th and `j`-th vertices is `commonPrefixLength` of their addresses, the
  depth of their most recent common ancestor), `PlaneTree.abs_contour_sub_heights_le`
  (for an interior index, `i + 1 < t.size`, `|C_k − H_i| ≤ |H_{i+1} − H_i| + 1` for
  `2i − H_i ≤ k ≤ 2(i + 1) − H_{i+1}`), `PlaneTree.foldr_max_contour` (the largest contour term is
  `t.height`, the largest of the preorder heights) and `PlaneTree.mirror_spec` (`mirror` is an
  involution, preserves the size, permutes the degrees and reverses the contour list).
- 2.5: `vervaatIndex`, `isForestCode_one_rotate_iff`.
- 3.3: `isGaltonWatson_generationSize` (the bridge with PopulationDynamics' `IsGaltonWatson`).
- 3.4: `bgwLaw_degrees_eq` (the word of the tree is the walk stopped at its first passage).
- 3.5: `natCast_mul_bgwForestLaw` (Kemperman's formula for forests).
- 4.1: `simplyGeneratedLaw`, `map_mirror_simplyGeneratedLaw` (a simply generated law is invariant
  under `PlaneTree.mirror`).
- 4.2: `sizeConditionedLaw` (by definition `simplyGeneratedLaw (fun k ↦ ν {k}) n`),
  `map_sizeConditionedLaw`, `offspringSpan`, `bgwLaw_vertexCount_ne_zero`,
  `sizeConditionedLaw_degrees_eq` (the Vervaat representation).
- 4.4: `sizeConditionedLaw_geometric`; 4.5: `tendsto_bgwLaw_vertexCount`.

### From TauCetiRoadmap.GromovHausdorffProkhorov

Items are cited as "layer.item"; `Suggested.lean` imports its `Suggested.lean`.

- 3.7: `GHPSpace.scale`, `GHPSpace.scale_toGHPSpace` (scaling computed on any presentation by a
  surjection multiplying distances by `a ≥ 0`).
- 5.3: `RootedGHPSpace`, `toRootedGHPSpace X x₀ μ`, `RootedGHPSpace.forgetRoot`,
  `dist_toRootedGHPSpace`, the `MetricSpace` instance.
- 5.4: `rootedGHPDist_le_of_denseRange` (measurable dense parametrizations `p` and `q` from a
  common probability space `(S, m)`, with roots `p s₀`, `q s₀` and distortion at most `2η`, give
  rooted GHP distance at most `3η` between the pushforwards `m.map p` and `m.map q`);
  `rootedGHPEDist_le_of_approx` (the rooted form of 3.3's `ghpEDist_le_of_approx`: a measurable
  map sending root to root, of distortion at most `2δ`, with `r`-dense image and pushed measure
  within Lévy–Prokhorov distance `p`, gives rooted distance at most `3δ + r + p`);
  `RootedGHPSpace.scale` and `RootedGHPSpace.scale_toRootedGHPSpace` (rooted scaling computed on any
  presentation, the root sent along).
- 6.1: `GHPSpace.lipschitzWith_toGHSpace`, `RootedGHPSpace.lipschitzWith_forgetRoot`.
- 7.1: the Borel σ-algebras of the class spaces (the instances `MeasurableSpace RootedGHPSpace`
  and `BorelSpace RootedGHPSpace`).

### From TauCetiRoadmap.PopulationDynamics

- 1.1 supplies `offspringMean` and 1.2 supplies `IsGaltonWatson.pgf_eq_iterate`
  (`E[s^(Z_n)] = f^[n] s`). Imported through BienaymeGaltonWatsonTrees.

### From TauCetiRoadmap.StochasticCalculus

- 0.1: on `C(I, ℝ)` with the uniform topology, the generation of the Borel σ-algebra by evaluations
  at a dense set of times, and the uniqueness of a law given its finite-dimensional laws.
- 1.2: `exists_wienerMeasure` (Wiener measure on `C(ℝ≥0, ℝ)`, whose coordinate process satisfies
  Mathlib's `IsBrownianReal`). Its image under `ω ↦ (t ↦ ω(t) − t ω(1))` on `[0, 1]` gives
  `exists_isBrownianBridge`, and its restriction to `[0, 1]` a process with `IsBrownianOnUnit` (4.2).
- 1.4: the Brownian bridge law and its covariance `s ∧ t − s t / T` (here `T = 1`). Its conditional
  endpoint kernel is not used: the density of the bridge on `[0, a]`, `a < 1`, with respect to Wiener
  measure is proved here (4.2) from the covariance.
- 1.5: Donsker's theorem: the polygonal path of a centred walk of variance `σ²`, divided by `√n`,
  converges in law in `C([0, 1])` to `σ B`.
- 6.1: `brownian_strongMarkov` (restart at a stopping time, here a deterministic one).
- 6.2: `brownian_reflection`, `P(∃ s ≤ t, B_s ≥ a) = 2 P(B_t ≥ a)` for `a > 0`, and the hitting
  density `|a − x| exp(−(a − x)²/(2t))/√(2π t³)`.

### From TauCetiRoadmap.RandomWalkFluctuationTheory

- 1.2: `measure_exists_le_walk_and_walk_eq`, the reflection principle of the simple random walk:
  `P(∃ k ≤ n, a ≤ S_k, and S_n = b) = P(S_n = 2a − b)` for a natural number `a` (so `a ≥ 0`) and an
  integer `b ≤ a`. The sign condition is needed: at `n = 2`, `a = −1`, `b = −2` the two sides are `1/4`
  and `1/2`. It is cited for its mathematics, and `Suggested.lean` here does not import it.

### From TauCetiRoadmap.MathematicalStatisticsAsymptotic

- 2.2: `TendstoInOuterDistribution.comp` (continuous mapping, for `g` continuous everywhere); the
  extended continuous mapping theorem, a README target of 2.2 with no declaration in its
  `Suggested.lean`, used for `V` (Layer 5); `TendstoInOuterDistribution.of_tendstoInProbability_dist` (Slutsky's lemma) and
  `tendstoInOuterDistribution_iff_tendstoInDistribution` (Mathlib's form for measurable maps).

### From TauCetiRoadmap.LocalLimitTheorems

- 1.1: `HasMaximalSpanOne`; 1.4: `localLimit_lattice` (Gnedenko's lattice local limit theorem,
  uniform in the lattice point); 1.5: `localLimit_lattice_real` (laws of any span).

### From TauCetiRoadmap.ArcwiseConnectedness

- 4.1: `injective_subpath`, `exists_injective_path_of_chain`; 4.2: `JoinedIn.exists_injective_path`.

### From TauCetiRoadmap.SkorokhodSpace

- 1.3: `CadlagUnit.ofContinuous` (a continuous path as a càdlàg path); the remark after the
  comparison of 4.1 also cites `CadlagUnit.isClosedEmbedding_ofContinuous`.
- 3.4: `CadlagUnit.vervaat`, compared with `vervaat` in 4.1; the same remark cites
  `CadlagUnit.continuousAt_vervaat` and the measurability of `CadlagUnit.vervaat`.
- 2.1: `tendsto_map_of_ae_continuousAt`, noted in Layer 5 as an alternative to
  MathematicalStatisticsAsymptotic 2.2 for `V`; not used by the routes.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- 9.2 supplies the `Λ`-tree axioms (geodesicity, (T2), (T3)) and the conclusion that every
  `Λ`-tree is zero-hyperbolic. `isRealTree_iff_lambdaTree_axioms` writes the axioms at `Λ = ℝ`
  in Mathlib's vocabulary. The Checks use 9.2's ordered-group example and its four-cycle example
  with integer segments.

### From TauCetiRoadmap.TopologicalDataAnalysis

- 5.4: `IsCorrespondence`, `distortion`, `ghDist_eq_iInf_distortion`.

## Prior work

This section is secondary: it records an existing formalization as a cited source and does not
specify the targets above. random-trees-lean (github.com/igor-kortchemski/random-trees-lean), tag
`v1.0.1`, commit `3fe0ebb65a83f140bcdc288df6a00d659476cba3`, Apache-2.0, formalizes much of this
material in its own vocabulary. Its real trees are defined through
`BGW.ContinuumTrees.RealTree.IsRealTree`, its measured spaces through its own `BGW.MetricMeasure`
modules, its standard excursion as the radius of three independent Brownian bridges (a
three-dimensional Bessel bridge), identified with the Vervaat image of its bridge law, and its
finite-variance contour theorem is the index-`2` case of a stable-tree development. Declarations,
with their modules (`docs/RESULT_INDEX.md` where listed):

| Item | Declarations | Module |
|---|---|---|
| 1.1, 1.3 | `BGW.ContinuumTrees.RealTree.IsRealTree`, `BGW.ContinuumTrees.RealTree.mem_image_of_isSegment` (separation from the four-point condition), `BGW.ContinuumTrees.RealTree.isRealTree_of_fourPoint` (complete, four-point, midpoints) | `BGW.ContinuumTrees.RealTree` (not listed in `RESULT_INDEX.md`) |
| 2.1 | `BGW.ContinuumTrees.Coding.mass`, `BGW.ContinuumTrees.Coding.root`, `BGW.ContinuumTrees.Coding.rootedCompactMeasuredSpace` | `BGW.ContinuumTrees.CodingMeasure` |
| 2.2 | `BGW.ContinuumTrees.Coding.isRealTree`, `BGW.ContinuumTrees.Coding.fourPoint`, `BGW.ContinuumTrees.Coding.hasMidpoints` | `BGW.ContinuumTrees.CodingRealTree` |
| 2.3 | `BGW.ContinuumTrees.Coding.ghDist_le_two_mul_norm`, `BGW.ContinuumTrees.Coding.lipschitzWith_two_toGHSpace` | `BGW.ContinuumTrees.CodingGH` |
| 2.3, 2.4 | `BGW.ContinuumTrees.Coding.lipschitzWith_rootedMeasuredGHSpace` | `BGW.ContinuumTrees.CodingStability` |
| 3.1 | `BGW.ContinuumTrees.FiniteTree.vertexEmbedding`, `BGW.ContinuumTrees.FiniteTree.isometry_vertexEmbedding`, `BGW.ContinuumTrees.FiniteTree.contourFunction_vertexTime` | `BGW.ContinuumTrees.ContourEmbedding` |
| 3.1 | `BGW.ContinuumTrees.FiniteTree.map_sampleVertex_volume` | `BGW.ContinuumTrees.UniformVertexSampling` |
| 4.1 | `BGW.Skorokhod.continuousAt_vervaatD`, `BGW.Skorokhod.vervaatD_zero_of_continuousAt` (on the Skorokhod space) | `BGW.Skorokhod.VervaatContinuity` |
| 4.1 | `BGW.ContinuumTrees.Vervaat.firstMinimum`, `BGW.ContinuumTrees.Vervaat.firstMinimum_le_iff` (the Borel selector identity), `BGW.ContinuumTrees.Vervaat.vervaat` (on continuous loops) | `BGW.ContinuumTrees.Vervaat` (not listed in `RESULT_INDEX.md`) |
| 4.2 | `BGW.StableTrees.stableBridgeLaw_ae_existsUnique_continuous_minimizer`, `BGW.StableTrees.stableBridgeLaw_ae_vervaatD_pos` | `BGW.StableTrees.StableBridgeMinimum` |
| 4.2 | `BGW.ContinuumTrees.BrownianBridge.ae_existsUnique_isMin` (on continuous paths) | `BGW.ContinuumTrees.BrownianBridgeUniqueMinimum` (not listed in `RESULT_INDEX.md`) |
| 4.3 | `BGW.ContinuumTrees.StandardBrownianExcursion.Identification.map_eval_law_eq_withDensity` (the marginals on every strictly increasing interior grid, with the killed Gaussian kernels, the first-passage endpoint factors and the normalization `2/p_1(0) = 2√(2π)` of `excursionDensity`), `BGW.ContinuumTrees.StandardBrownianExcursion.Identification.radialGridDensity` | `BGW.ContinuumTrees.StandardBrownianExcursion`, `BGW.ContinuumTrees.StandardBrownianExcursionAuxDefs` (an `Aux` module, the only home of the density) |
| 4.4, 5.5 | `BGW.ContinuumTrees.BrownianBridge.law`, `BGW.ContinuumTrees.VervaatBridge.law`, `BGW.ContinuumTrees.StandardBrownianExcursion.law`, `BGW.ContinuumTrees.StandardBrownianExcursion.law_eq_vervaatBridge` (Vervaat's identification), `BGW.ContinuumTrees.StandardBrownianExcursion.treeLaw_eq_vervaatBridge` | `BGW.ContinuumTrees.BrownianBridge`, `BGW.ContinuumTrees.VervaatBridge`, `BGW.ContinuumTrees.StandardBrownianExcursion` |
| 5.3 | `BGW.StableTrees.ExactContour.tendsto_exactContour_finiteVariance`, `BGW.StableTrees.ExactContour.tendsto_exactHeightContour_finiteVariance` | `BGW.StableTrees.FiniteVarianceContour` |
| 5.3 | `BGW.StableTrees.ExactContour.tendsto_exactHeightContourLaw_of_aperiodic` | `BGW.StableTrees.ExactContourAperiodic` |
| 5.4 | `BGW.ContinuumTrees.FiniteTree.tendsto_rooted_laws_of_contour` | `BGW.ContinuumTrees.ContourLawConvergence` |
| 5.4 | `BGW.StableTrees.BrownianIdentification.stableTreeLaw_two`, `BGW.StableTrees.BrownianIdentification.rootedMeasuredGHSpace_sqrt_two_smul` | `BGW.StableTrees.FiniteVarianceContour` |

The library's route to 5.3 goes through the Skorokhod space and the stable case; the route above
stays in `C([0, 1])`. Its Vervaat identification goes through the radial construction, not through
uniform plane trees as in 5.5. The library has no statement of 1.4 or 1.5.

**What this roadmap takes from the library.** The library's author is the author of this roadmap,
and the library is released under Apache-2.0.

- *Names.* Comparing final identifiers, with the root namespace ignored (`BGW` there,
  `TauCetiRoadmap.ContinuumRandomTrees` here), some declarations of `Suggested.lean` share their name
  with a library declaration.
  - Some name the same notion: `IsRealTree` (`BGW.ContinuumTrees.RealTree.IsRealTree`), and
    `codingDist`, `codingDist_self`, `codingDist_comm` and `codingDist_triangle` (namespace
    `BGW.ContinuumTrees.Coding`).
  - Some name the same notion in another namespace: `CodedTree.root` and `CodedTree.mass` are
    `BGW.ContinuumTrees.Coding.root` and `BGW.ContinuumTrees.Coding.mass` there.
  - `vervaat` is the same transform on a different domain: `BGW.ContinuumTrees.Vervaat.vervaat` is
    defined on loops `{g // g 0 = g 1}` without the drift correction.
  - Others name different objects there. `BGW.ContinuumTrees.RealTree.IsSegment` is a predicate on
    a parametrization `ℝ → X`, where `IsSegment` here is a predicate on a set. The library's
    `codedTreeClass` and `measurable_codedTreeClass` are private helpers of the module
    `BGW.Fragmentation.BrownianCutTree` for the class of the tree coded by `2 • e`, the object of
    `crtClass` here. `BGW.StableTrees.LeafConditioning.cyclicShift` acts on integer lists.
- *Statements.* The table records the results supplied by the library. For 5.3 it proves joint
  height–contour convergence. This roadmap includes the Łukasiewicz walk in the same joint law.
  For 5.4 the library supplies the transfer from contour convergence to rooted tree-law
  convergence and the Brownian identification. Its real-tree predicate uses paths given as
  functions on `[0, 1]` and allows empty carriers. Its `isRealTree_of_fourPoint` assumes
  completeness and midpoints, and its `BGW.ContinuumTrees.Coding.isRealTree` proves that every
  continuous `g`, without the hypotheses of 2.2, codes a compact real tree. Its 4.1 results concern Skorokhod paths or continuous loops, and the
  first row for 4.2 concerns stable bridges.
- *Code.* The proofs in `Suggested.lean` cover:
  - the ancestor partial order and the Vervaat-coded tree;
  - `d_g(s, s) = 0`, and the distance formulas of the coded and the scaled tree, which hold by
    definition;
  - the compactness of coded trees, and the Lipschitz and measurable class map, from the distance
    bound of 2.3;
  - the `[0, 1)` uniqueness of the bridge's minimum, from 4.2's uniqueness on `[0, 1]`;
  - three other short lemmas and two checks.

  The remaining theorems use `sorry`.
  - `codingDist_comm` has the statement of the library's `BGW.ContinuumTrees.Coding.codingDist_comm`,
    and its proof has the same shape (unfold, then rewrite by commutativity; here followed by
    `ring`).
  - `fourPointCondition_iff_gromovProduct` and `nil_mem_vertices` have no library counterpart with
    the same statement; the library's `BGW.PlaneTree.isVertex_nil` says that the root is a vertex in
    its own encoding, with a different proof.
  - The checks `IsBrownianBridge.isProbabilityMeasure` and `memLp_of_variance_pos` are one-line
    applications of Mathlib lemmas and have no library counterpart.
  - `isPartialOrder_isAncestor` has no library counterpart.
  - `isRealTree_codedTree_two_smul_vervaat` corresponds to the library's
    `BGW.ContinuumTrees.VervaatBridge.isRealTree`, stated there for the Vervaat images of the
    library's bridge paths only and proved by applying `BGW.ContinuumTrees.Coding.isRealTree`; here
    the proof checks the three hypotheses of 2.2 from 4.1.

  `Suggested.lean` neither imports nor calls the library. These definition bodies have the same
  form as the library's, each being the direct formula for its object:
  - `codingDist` (`g s + g t − 2` times the interval minimum);
  - `codingMin` (the infimum of `g` over the interval between `s` and `t`, the library's
    `BGW.ContinuumTrees.Coding.intervalMin`);
  - `CodedTree` (Mathlib's `SeparationQuotient` of a carrier of `d_g`: a type synonym of `I` here,
    the one-field structure `BGW.ContinuumTrees.Coding.Point` there, whose pseudometric instance has
    the same fields as the one on `CodingPseudo` here);
  - `CodedTree.proj` (`SeparationQuotient.mk`, the library's `BGW.ContinuumTrees.Coding.projection`);
  - `CodedTree.root` (the projection of `0`);
  - `CodedTree.mass` (the image of Lebesgue measure under the projection);
  - `FourPointCondition` (the formula of the library's `BGW.ContinuumTrees.RealTree.FourPoint`).

  `uniformVertex` is the image on the scaled tree of the measure of the library's
  `BGW.ContinuumTrees.FiniteTree.mass`, Mathlib's `Measure.uniformOfFinset Finset.univ`.
  `cyclicShiftFun` uses the same rotation `Int.fract (u + t)` as the library's
  `BGW.ContinuumTrees.Vervaat.rotate`, applied to the drift-corrected path.

## References

- J.-F. Le Gall, Random trees and applications, *Probability Surveys* 2 (2005), 245–311;
  arXiv:math/0511515v1, https://arxiv.org/abs/math/0511515, which carries the journal's page
  numbers (LG).
- J.-F. Le Gall and G. Miermont, Scaling limits of random trees and planar maps, in *Probability and
  statistical physics in two and more dimensions*, Clay Mathematics Proceedings 15 (2012), 155–211;
  arXiv:1101.4856v2, https://arxiv.org/abs/1101.4856v2; page numbers are those of this arXiv
  version (LGM).
- R. Abraham, J.-F. Delmas and P. Hoscheit, A note on the Gromov–Hausdorff–Prokhorov distance between
  (locally) compact metric measure spaces, *Electronic Journal of Probability* 18 (2013), no. 14,
  1–21; arXiv:1202.5464v1, https://arxiv.org/abs/1202.5464v1; page numbers are those of this arXiv
  version (ADH).
- I. Kortchemski, A simple proof of Duquesne's theorem on contour processes of conditioned
  Galton–Watson trees, *Séminaire de Probabilités XLV*, Lecture Notes in Mathematics 2078 (2013),
  537–558; arXiv:1109.4138v3, https://arxiv.org/abs/1109.4138v3; page numbers are those of this
  arXiv version (K).
- W. Vervaat, A relation between Brownian bridge and Brownian excursion, *Annals of Probability* 7
  (1979), 143–149 (V).
- W. D. Kaigh, An invariance principle for random walk conditioned by a late return to zero, *Annals
  of Probability* 4 (1976), 115–121 (Ka).
- T. M. Liggett, An invariance principle for conditioned sums of independent random variables,
  *Journal of Mathematics and Mechanics* 18 (1968), 559–570 (Li).
- D. Aldous, The continuum random tree III, *Annals of Probability* 21 (1993), 248–289 (A3).
- J.-F. Marckert and A. Mokkadem, The depth first processes of Galton–Watson trees converge to the
  same Brownian excursion, *Annals of Probability* 31 (2003), 1655–1678 (MM).
- T. Duquesne and J.-F. Le Gall, *Random trees, Lévy processes and spatial branching processes*,
  Astérisque 281 (2002); equation and page numbers are those of the authors' revised version, and
  theorem numbers agree with the monograph's,
  https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Mono-revised.pdf (DLG).
