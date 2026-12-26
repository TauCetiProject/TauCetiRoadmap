# Roadmap: analysis on the Sierpiński gasket

**Summary.** This roadmap builds Kigami's calculus on the Sierpiński gasket: renormalised graph
energies, harmonic functions, effective resistance between vertices and the Laplacian. The
gasket `K` is the attractor of the maps `Fᵢ x = (x + pᵢ)/2` of the plane, where `p₀, p₁, p₂` are
the corners of an equilateral triangle; the corners form its boundary `V₀`. The level-`m` graph
has as vertices the images `V_m` of the corners under the compositions of `m` maps, and as edges
the sides of the `3^m` small triangles. Its renormalised energy is
`E_m(f) = (5/3)^m ∑ (f(x) − f(y))²`, summed over the edges, each edge once. The energy of `f` is
`E(f) = lim E_m(f)`, and `μ` is the self-similar probability measure that gives each of the
`3^m` cells of level `m` mass `3^(−m)`. The main theorems are these.

- *Harmonic extension.* Among the extensions of a function on `V_m` to `V_(m+1)`, the least
  energy `E_(m+1)` equals `E_m`, and it is attained exactly by the `(2/5, 2/5, 1/5)` rule: on
  each cell, the new point on a side takes `2/5` of the values at the two ends of that side and
  `1/5` of the value at the opposite corner. Hence `E_m(f)` is nondecreasing in `m`, and
  `E(f) = (5/3) ∑ᵢ E(f ∘ Fᵢ)`.
- *Harmonic functions.* For every choice of values on the three corners there is exactly one
  harmonic function, continuous on `K`, with those values. It lies between its least and
  greatest corner value, its oscillation on a cell of level `m` is at most `(3/5)^m` times its
  oscillation on the corners, and it is Hölder of exponent `log(5/3)/log 2` in the Euclidean
  metric.
- *Effective resistance.* The effective resistance between two vertices in the level-`m`
  network with conductance `(5/3)^m` per edge does not depend on `m`. It is at most a constant
  times `|x − y|^(log(5/3)/log 2)`. Consequently every function of finite energy satisfies
  `|f(x) − f(y)| ≤ C √E(f) |x − y|^(log(5/3)/(2 log 2))` on the vertices and extends continuously
  to `K`.
- *The Laplacian.* Say `Δf = φ` when `(3/2) 5^m ∑_(y ∼ x) (f(y) − f(x)) → φ(x)` uniformly in the
  non-boundary vertices `x` of level `m`, with `f` and `φ` continuous on `K`. Then the normal
  derivatives `∂ₙf(pᵢ) = lim (5/3)^m ∑_(y ∼ pᵢ) (f(pᵢ) − f(y))` exist, and for every `u`
  continuous on `K` the level forms `E_m(u, f)` converge to `∑ᵢ u(pᵢ) ∂ₙf(pᵢ) − ∫ u Δf dμ` (the
  Gauss–Green formula). The Dirichlet problem `Δf = φ` with prescribed corner values has exactly
  one solution, and among functions continuous on `K` the solutions of `Δf = 0` are the harmonic
  ones.
- *Random walks on the level graphs.* The simple random walk on the level-`(n+1)` graph started at
  a vertex of level `n`, watched each time it reaches a vertex of level `n` other than the last
  one it reached, is the simple random walk on the level-`n` graph, and the times between these
  visits are independent of it and of each other, with law `ν{k} = (1/4)(3/4)^(k−2)` for `k ≥ 2`.
  Hence the time `τ_n` that the walk on the level-`n` graph started at `p₀` needs to reach `p₁` or
  `p₂` has the law of generation `n` of the Galton–Watson process with offspring law `ν`, with
  mean `5^n`; `5^(−n) τ_n` converges in law to a law of mean `1` and variance `3/5` without atom
  at `0`; and the mean time from one corner to another is `2 · 5^n`.

The gasket, its iterated function system and its self-similar measure are those of
FractalGeometry. The level graphs are finite electrical networks in the sense of
ElectricalNetworksAndRandomWalks, whose Dirichlet problem, Dirichlet's principle and metric
property of effective resistance are used here. Their random walks are Tau Ceti's walks of
networks and Markov chain path laws, and the scaling limit of their crossing times comes from
the limit theorem for supercritical Galton–Watson processes of PopulationDynamics.

Below, Layer 1 sets up the graphs and networks, Layer 2 the energies, Layer 3 harmonic
functions, Layer 4 effective resistance, Layer 5 the Laplacian and Layer 6 the random walks on
the level graphs.

## How to read the build

Layer 1 depends on no other layer. Layer 2 uses Layer 1. Layer 3 uses Layers 1 and 2. Layer 4 uses
Layers 1 and 2 and the density statement 1.2. Layer 5 uses Layers 1 to 3; 5.3 also uses 4.1, 4.2
and 4.4, and 5.4 also uses 4.1 and 4.2. Layer 6 uses 1.1, 1.3 and the corner vertices of 5.1,
and PopulationDynamics 1.5 for 6.7; inside it, 6.2 is a first-step computation on the level-1
graph, and 6.4 to 6.9 rest on the decimation theorem 6.3, a statement about path laws and
stopping times. Every target has a *Needs:* line, and every claim
carries a locator or says that it is proved here; a statement that specialises one of Kigami's
general theorems says which of his hypotheses the gasket meets, and the Conventions say why it
meets them. `Suggested.lean` states the headline theorems of every layer.

## Conventions

- **The plane and the corners.** `Plane` is `EuclideanSpace ℝ (Fin 2)`. The corners are
  `p₀ = (0, 0)`, `p₁ = (1, 0)`, `p₂ = (1/2, √3/2)`, and `Fᵢ x = midpoint(pᵢ, x)`. Indices of
  corners are read in `Fin 3`, so `p₃ = p₀`. An affine bijection of the plane carries all
  statements to any other nondegenerate triangle, with other constants in the Hölder estimates.
- **The gasket.** Every statement about the gasket is made for a set `K` that is an attractor of
  the Sierpiński system in the sense of FractalGeometry 1.1 (compact, nonempty and the union of
  its three images); 5.4 holds for any set `K`. FractalGeometry 1.3 gives one such set and only
  one; it is the set of FractalGeometry 5.2 for these three points. A *cell of level `m`* is
  `F_w(K)` for a word `w` of length `m`.
- **Words.** A word of length `m` is `w : Fin m → Fin 3`, and `F_w = F_(w 0) ∘ ⋯ ∘ F_(w (m−1))`:
  the first letter is applied last, as in FractalGeometry, and the empty word gives the identity.
- **Functions.** Functions are `f : Plane → ℝ`. A statement about the graphs uses only the values
  on the vertices; a statement about the gasket uses only the values on `K`. In particular a
  function on `V_*` "extends continuously to `K`" when some function continuous on `K` agrees
  with it on `V_*`.
- **Sums over edges.** The edges of level `m` form a finite set of unordered pairs of points, so a
  junction point (a vertex shared by two cells) is one vertex and every edge is counted once.
  ElectricalNetworksAndRandomWalks writes its energies as double sums over ordered pairs with a
  factor `1/2`; the two agree because the level networks have no loops.
- **Renormalisation.** Energies carry the factor `(5/3)^m`, so the conductance of an edge of level
  `m` is `(5/3)^m` and its resistance `(3/5)^m`. The Laplacian carries `5^m = (5/3)^m · 3^m`: the
  energy factor times the inverse of the mass `3^(−m)` of a cell; the further factor `3/2` is the
  inverse of `2/3`, the integral of a tent function at a junction point in units of `3^(−m)`
  (5.1).
- **The boundary.** `V₀ = {p₀, p₁, p₂}`. Harmonicity and the Laplacian are required at the
  vertices outside `V₀` only; the normal derivatives live on `V₀`.
- **Kigami's framework, specialised.** Kigami's paper (Kig93 below) treats a post-critically
  finite self-similar structure with a harmonic structure `(D, r)` and an admissible measure. For
  the gasket the data are those of Kig93, Example 8.2, p. 749: the three maps; the post-critical
  set consists of the three constant sequences, so the structure is post-critically finite
  (Definition 1.12, p. 725) and `V₀` is the set of corners (Definition 1.6, p. 724); `D` is the
  `3 × 3` matrix with `−2` on the diagonal and `1` elsewhere, `r = (1, 1, 1)`, and
  `λ = λ(D, r) = 5/3`. Each hypothesis is met for a stated reason:
  - *Self-similar structure* (Definition 1.3, p. 723): `K` is compact and the maps are injective
    similarities; the coding map of FractalGeometry 1.4 is a continuous surjection onto `K` with
    `π ∘ σᵢ = Fᵢ ∘ π`.
  - *Connectedness* (assumed from §2, p. 726, on): `K` is the closure of `V_*` (1.2) and `V_*`
    is connected by edges, each a segment in `K` (1.3).
  - *Quasi-harmonic structure* (Definition 2.1, p. 726): `D` is symmetric and irreducible, its rows
    sum to `0`, its off-diagonal entries are positive, and `r` is positive.
  - *Harmonic structure with `λ = 5/3`* (Definition 4.4, p. 734): the trace on `V₀` of the level-1
    graph with unit conductances is `(3/5) D`; this is the computation of 2.2 below.
  - *Regular* (Definition 4.4): every `rᵢ = 1` is less than `5/3`.
  - *Admissible measure* (Definition 5.5, p. 737): `μ` is a Borel probability measure on a compact
    metric space, hence regular; it charges every nonempty relatively open subset of `K`, which
    contains a cell of mass `3^(−m)`; it gives `V₀` mass `0`, because `pᵢ` lies in the cell
    `F_(i⋯i)(K)` of mass `3^(−m)` for every `m`; the integrability condition (4) holds for every
    measure under a regular harmonic structure (Kig93, remark after Definition 5.5, with
    Proposition 5.4, p. 737). The mass of a cell is Kig93, Lemma 1.13, p. 725.
  - *The difference operators* (Definition 2.2 and the remark after it, pp. 726–727): with
    `r = (1, 1, 1)`, Kigami's `H_m` is the graph Laplacian of the level-`m` graph with unit
    conductances, `H_m f (p) = ∑_(q ∼ p) (f(q) − f(p))`, so the Laplacian `L_m` of the level
    network of 1.3 is `−(5/3)^m H_m`, and Kigami's form `𝓔_m(u, v) = −λ^m ᵗu H_m v`
    (Kig93, Definition 6.6, p. 742) is `∑_x u(x) (L_m v)(x)`, which is `E_m` for `u = v`.
- **The walk (Layer 6).** In Layer 6 the level of a graph is `n` and `m ≤ n` is a lower level.
  `G_n` is the level-`n` graph, with vertices `V_n` and edges `edges n`, and `deg_n(y)` is the
  number of neighbours of `y` in it (`2` at the corners and `4` elsewhere, 1.1). The simple random
  walk on `G_n` moves from `x` to each neighbour with probability `1/deg_n(x)`; it is the walk of
  the level network of 1.3 (6.1), whose conductance is the same on every edge. Its path law from
  `x` is a probability measure on paths `ℕ → V_n`; `P_x` and `E_x`, or `P` and `E` when the start
  is fixed, are probability and expectation under it (this `E` is not the energy). Points of `V_m`
  are vertices of `G_n`, and paths on different levels are compared as paths in the plane.
- **Successive disjoint hits.** For a set `A` and a path `ω`, `σ₀` (not the shift maps `σᵢ` of
  the coding map) is the first time `t ≥ 0` with `ω t ∈ A`, and `σ_(k+1)` is the first time
  `t > σ_k` with `ω t ∈ A` and `ω t ≠ ω σ_k`. A time that does not exist is `∞`, and every later
  one is `∞`. The *skeleton* is `s_k = ω σ_k` and the *durations* are `D_k = σ_(k+1) − σ_k`. Junk
  values: the skeleton reads `ω 0` at an infinite `σ_k`, and a duration reads `0` when
  `σ_(k+1) = ∞`; for the walks of Layer 6 every `σ_k` is finite almost surely, so no law sees the
  junk.
- **Crossing time.** `τ_n` is the first time `t ≥ 0` at which the walk on `G_n` started at `p₀`
  is at `p₁` or at `p₂`, and `∞` if there is none (read as `0` after division by `5^n`, and in the
  mean and variance of 6.6; this happens with probability `0`). On `G₀` it is `1`.
- **Offspring law.** `ν` is the image of the geometric law on `{0, 1, 2, …}` with success
  probability `1/4` (mass `(3/4)^k (1/4)` at `k`) under `k ↦ k + 2`, so `ν{k} = (1/4)(3/4)^(k−2)`
  for `k ≥ 2`. Its generating function is `Ψ(s) = s²/(4 − 3s)` for `|s| ≤ 1`. `ν_n` is generation
  `n` of the Galton–Watson process with offspring law `ν` started from one individual (Tau Ceti's
  `n`-th power of the generation kernel applied at `1`); `ν₀` is the point mass at `1`,
  `ν₁ = ν`, and `ν^(∗c)` is the `c`-fold convolution power. Since `ν{0} = 0` the process never
  dies out.
- **Random objects.** In Layer 6, identities between random objects in Checks, routes and
  examples hold almost surely or in law, as the context says; the theorems are identities of
  laws or of numbers.

## Layer 1: The gasket and its approximating graphs

### 1.1 The Sierpiński system, vertices and edges

Copy verbatim from FractalGeometry 1.1 the structure `IFS`, its coercion to a family of maps and
the predicate `IFS.IsAttractor`. Define `Plane`, the corners `corner`, the maps `cellMap i`, and
the system `sierpinskiIFS : IFS (Fin 3) Plane` whose maps are `cellMap` with ratio `1/2` (its
Lipschitz field is Mathlib's `dist_midpoint_midpoint_le`). Define `wordMap m w`, the map `F_w`
of a word of length `m`; the vertex set `vertices m`, the finite set of points `F_w pᵢ`; the edge
set `edges m`, the finite set of unordered pairs `{F_w pᵢ, F_w pᵢ₊₁}`; and `vertexSet = ⋃ₘ V_m`.

*Design.* The graphs are realised by points of the plane, not by words. There are three natural
representations:

- words in `Fin 3` with the three corners, `V_m` being a quotient of `(Fin m → Fin 3) × Fin 3`
  in which two pairs are identified when they name the same junction point (Kigami's shift space
  with its map `π`); this keeps the combinatorics intrinsic but needs the identification as an
  explicit equivalence relation, a second description of the gasket, and a map from it to the
  plane for every statement about continuity on `K`;
- a `SimpleGraph Plane` whose adjacency is "two corners of one cell of level `m`"; sums over its
  edges need a separate finiteness argument for every `m`;
- (chosen) finite sets of points and of unordered pairs of points, as images of the finite set of
  words. Two words that give the same junction point give the same element of `vertices m`, so
  identification is equality in the plane; an edge is an element of `Finset (Sym2 Plane)`, so no
  edge is counted twice in a sum; a function on the plane can be evaluated on `V_*` and on `K`,
  so the continuous extension to `K` of a function given on `V_*` is a statement about one
  function. The level network of 1.3 is indexed by the finite type of points of `vertices m`.

Facts used below, each proved here from one lemma. Let `T` be the closed solid triangle, and
write `λ(x) = (λ₀, λ₁, λ₂)` for the barycentric coordinates of `x` with respect to
`p₀, p₁, p₂`. Since `λ(Fᵢ x) = (λ(x) + eᵢ)/2`, induction on `m` gives the lemma: for a word `w`
of length `m`, `F_w(T) = {x : λⱼ(x) ≥ kⱼ/2^m for j = 0, 1, 2}` with
`kⱼ = ∑ 2^(m−1−l)` over the positions `l` with `w l = j` (the first letter, applied last, gives
the leading binary digit); so `k₀ + k₁ + k₂ = 2^m − 1`, the map
`w ↦ k` is injective (binary digits), and the corners of `F_w(T)` are the points with
`λ = (k + eⱼ)/2^m`. On `F_w(T)` also `λⱼ = 1 − ∑_(i≠j) λᵢ ≤ (kⱼ + 1)/2^m`. Now let `w ≠ v` have
vectors `k ≠ k'`; since both sum to `2^m − 1`, some `j` has `k'ⱼ ≥ kⱼ + 1`.
- If some `j` has `|k'ⱼ − kⱼ| ≥ 2`, say `k'ⱼ ≥ kⱼ + 2` (exchange `w` and `v` otherwise), then
  `λⱼ ≤ (kⱼ + 1)/2^m` on `F_w(T)` and `λⱼ ≥ (kⱼ + 2)/2^m` on `F_v(T)`. Two lines `λⱼ = a` and
  `λⱼ = b` are at Euclidean distance `(√3/2)|a − b|`, `√3/2` being the height of `T`, so `F_w(T)`
  and `F_v(T)` are at distance at least `(√3/2) 2^(−m)`: *disjoint cells of level `m` are at
  least `(√3/2) 2^(−m)` apart.*
- Otherwise `k' − k = eⱼ − eᵢ` for some `i ≠ j`, since its three entries lie in `{−1, 0, 1}`,
  sum to `0` and are not all `0`. A common point has `λⱼ = (kⱼ + 1)/2^m`, which
  forces `λ = (k + eⱼ)/2^m = (k' + eᵢ)/2^m`: the cells meet in exactly one point, a corner of
  both.
Hence two different cells of level `m` meet in at most one point, a corner of both, and if they
share no corner they are at least `(√3/2) 2^(−m)` apart. Consequences: `V_m ⊆ V_(m+1)`; an edge
of level `m` lies in exactly one cell of level `m`; the edges of level `m + 1` are the images
under `F₀`, `F₁`, `F₂` of the edges of level `m`, the three images being disjoint; the points of
`V_(m+1)` outside `V_m` are the midpoints of the edges of level `m`, one for each edge (such a
midpoint lies in one cell only, since it is not a corner of it); a vertex of `V_m` outside `V₀`
is a corner of exactly two cells of level `m` and has exactly four neighbours, and a corner `pᵢ`
lies in the single cell `F_(i⋯i)(T)` and has two. For `pᵢ`: `λ(pᵢ) = eᵢ ≥ k/2^m` forces
`k = (2^m − 1) eᵢ`, the vector of the word `i⋯i`. For `x ∈ V_m \ V₀`, induct on `m` (for
`m = 0` there is no such `x`): the cells and edges of level `m + 1` are the images under `F₀`,
`F₁`, `F₂` of those of level `m`, and by the case `m = 1` the copies `Fᵢ(T)` meet only in the
three points `midpoint(pᵢ, pⱼ) = Fᵢ pⱼ = Fⱼ pᵢ`. A point `Fᵢ y` with `y ∈ V_m \ V₀` lies in no
other copy and has the two cells and four neighbours of `y`; a point `midpoint(pᵢ, pⱼ)` is a
corner in two copies, with one cell and two neighbours in each, the neighbours different because
the copies share no other point.

**Checks.**
- `|V_m| = (3^(m+1) + 3)/2` and `|edges m| = 3^(m+1)`: `3, 6, 15, 42, 123, 366` vertices and
  `3, 9, 27, 81, 243, 729` edges for `m = 0, …, 5`. Counting `3 · 3^m` pairs `(w, i)` without
  identifying junction points would give `9` vertices at level 1 instead of `6`.
- Every vertex of `V_m`, `m ≤ 5`, outside `V₀` has four neighbours and every corner two.
- The least distance between two disjoint cells of level `m` is exactly `(√3/2) 2^(−m)` for
  `m = 2, …, 5` (the squared distance times `4^m` is `3/4`), so the bound proved above is
  attained; at level 1 the three cells pairwise meet. For `m ≤ 5` every pair of different
  cells falls in one of the two cases above as stated.

*Needs:* FractalGeometry 1.1; Mathlib `EuclideanSpace`, `midpoint`, `midpoint_self`,
`dist_midpoint_midpoint_le`, `LipschitzWith.of_dist_le_mul`, `Finset.image`, `Sym2`. (Proved
here; Kig93, Example 8.2, p. 749, for the system and Definition 1.6, p. 724, for `V_m`.)

### 1.2 The vertices are dense in the gasket

Prove `closure_vertexSet`: if `K` is an attractor of `sierpinskiIFS`, then `K` is the closure of
`V_*`.

Route: `pᵢ` is the fixed point of `Fᵢ`; for `x ∈ K` the iterates `Fᵢⁿ x` stay in `K` and
converge to `pᵢ`, so `pᵢ ∈ K` because `K` is closed; then `F_w pᵢ ∈ F_w(K) ⊆ K`, so `V_* ⊆ K`
and its closure too. Conversely `K = ⋃_(|w| = m) F_w(K)`, each `F_w(K)` has diameter at most
`2^(−m) diam K` and contains the vertex `F_w p₀`, so every point of `K` is within
`2^(−m) diam K` of `V_m`.

**Checks.**
- The solid triangle `T` is compact, nonempty and contains `V_*`, but `F₀(T) ∪ F₁(T) ∪ F₂(T)`
  misses the open triangle with corners `q₀, q₁, q₂`, so `T` is not an attractor, and `T` is not
  the closure of `V_*`: the attractor hypothesis is needed.

*Needs:* 1.1; FractalGeometry 1.1; Mathlib `closure`, `IsCompact.isClosed`,
`LipschitzWith.ediam_image_le`. (Proved here.)

### 1.3 The level networks

Copy verbatim from ElectricalNetworksAndRandomWalks 1.1, 1.2, 2.1 and 2.2 the structure `Network`
and its `Network.weight`, `Network.graph`, `Network.IsHarmonicAt`, `Network.laplacian`,
`Network.groundedLaplacian`, `Network.voltage`, `Network.effResistance` and
`Network.dirichletEnergy`. Define `levelNetwork m`, the network on the finite type of points of
`V_m` with conductance `(5/3)^m` on the pairs in `edges m` and `0` elsewhere. Prove
`connected_levelNetwork`: its graph is connected for every `m`.

- Its graph is the level-`m` graph of 1.1 and it has no loops.
- `(levelNetwork m).laplacian` is `(5/3)^m` times Mathlib's `SimpleGraph.lapMatrix` of the level
  graph.

Route for connectivity: by induction on `m`. The graph of level `m + 1` is the union of the images
under `F₀`, `F₁`, `F₂` of the graph of level `m` (1.1), each connected by the induction
hypothesis, and the images under `Fᵢ` and `Fⱼ` share the vertex `midpoint(pᵢ, pⱼ)`.

*Needs:* 1.1; ElectricalNetworksAndRandomWalks 1.1, 1.2, 2.1, 2.2 (definitions); Mathlib
`SimpleGraph.Connected`, `SimpleGraph.fromRel`, `SimpleGraph.lapMatrix`. (Proved here.)

### Examples

At level 1 the six vertices are the corners and the midpoints `qᵢ` of the sides opposite them;
the midpoints are the junction points, each in two cells. At level 2 the fifteen vertices include
nine new points, three in each cell of level 1.

### Dependencies

FractalGeometry 1.1 (copied definitions); ElectricalNetworksAndRandomWalks 1.1, 1.2, 2.1, 2.2
(copied definitions); Mathlib `EuclideanSpace`, `midpoint`, `midpoint_self`,
`dist_midpoint_midpoint_le`, `LipschitzWith.of_dist_le_mul`, `LipschitzWith.ediam_image_le`,
`Finset.image`, `Sym2`, `closure`, `IsCompact.isClosed`, `SimpleGraph.Connected`,
`SimpleGraph.fromRel`, `SimpleGraph.lapMatrix`. No other layer.

## Layer 2: Renormalised energies and harmonic extension

### 2.1 The level energies

Define `energy m f`, written `E_m(f)`, as the Dirichlet energy of `levelNetwork m` at the values
of `f` on `V_m`; it equals `(5/3)^m ∑ (f(x) − f(y))²` over the edges of level `m`, each once.

- `E_m` depends only on the values on `V_m`, is a nonnegative quadratic form, and vanishes
  exactly at the functions constant on `V_m` (1.3, connectivity).
- *Self-similar identity at a finite level*: `E_(m+1)(f) = (5/3) ∑ᵢ E_m(f ∘ Fᵢ)`, because the
  edges of level `m + 1` are the disjoint images of those of level `m` (1.1). Iterated,
  `E_m(f) = (5/3)^m ∑_(|w| = m) E₀(f ∘ F_w)`, which is Kig93, Lemma 6.13.1, p. 743, for the
  gasket.

**Checks.**
- The function with corner values `(1, 0, 0)` has `E₀ = 2`.
- The first coordinate `x ↦ x₁` has `E_m = (3/2)(5/4)^m` (`3/2, 15/8, 75/32, …`), which tends to
  infinity: a linear function of the plane has infinite energy on the gasket.

*Needs:* 1.1, 1.3. (Proved here; Kig93, Lemma 6.13.1, p. 743.)

### 2.2 Renormalisation

Prove `isLeast_energy_succ`: for every `m` and `f`, the least value of `E_(m+1)(g)` over the
functions `g` equal to `f` on `V_m` is `E_m(f)`. Consequently `E_m(f) ≤ E_(m+1)(f)` for every
`f` (take `g = f`), so `E_m(f)` is nondecreasing in `m` (Kig93, Corollary 6.14, p. 744;
Strichartz, eqs. (3)–(5), pp. 1200–1201).

Route: by the self-similar identity of 2.1 and the disjointness of the new points of different
cells (1.1), the minimisation splits into one problem per cell of level `m`, each the image under
`F_w` of the problem at level 1. At level 1 the three new points `q₀, q₁, q₂` each have four
neighbours, and the minimiser is harmonic there; solving the `3 × 3` system gives
`f(qᵢ) = (2/5)(f(pᵢ₊₁) + f(pᵢ₊₂)) + (1/5) f(pᵢ)`. Substituting, the unrenormalised level-1
minimum is `(3/5) ∑_(i<j) (f(pᵢ) − f(pⱼ))²`, which is the statement that the trace of the
level-1 network with unit conductances on `V₀` is `(3/5)` times the level-0 one: Kigami's
`T − ᵗJ X⁻¹ J = λ⁻¹ D` with `λ = 5/3` (Definition 4.1, p. 733, and Definition 4.4, p. 734; the
value `λ = 5/3` is stated in Example 8.2, p. 749). With the factor `5/3` this minimum is `E₀`.

**Checks.**
- For corner values `(1, 0, 0)`: `E₀ = 2`, the unrenormalised level-1 minimum is `6/5 = (3/5)·2`,
  and `E₁` of the minimiser is `2`. With a factor `c` in place of `5/3` the level-1 minimum is
  `c · 6/5`, which equals `E₀ = 2` only for `c = 5/3`; `c = 2` would give `12/5`.
- For `f(a p₁ + b p₂) = a² − 3b + 5ab` the energies `E₀, …, E₅` are
  `26, 205/6, 8275/192, 165625/3072, 3310625/49152, 22059375/262144`, strictly increasing.
- For `m ≤ 4` and that `f`, the extension of `f|V_m` by the rule has
  `E_(m+1) = E_m(f)`.

*Needs:* 1.1, 1.3, 2.1. (Proved here; Kig93, Corollary 6.14, p. 744, and Example 8.2, p. 749.)

### 2.3 The (2/5, 2/5, 1/5) rule

Prove `energy_succ_eq_iff`: `E_(m+1)(g) = E_m(g)` holds exactly when, for every word `w` of
length `m` and every `i`, the value of `g` at `F_w(midpoint(pᵢ₊₁, pᵢ₊₂))` is
`(2/5)(g(F_w pᵢ₊₁) + g(F_w pᵢ₊₂)) + (1/5) g(F_w pᵢ)` (Strichartz, p. 1200, the "(2/5, 1/5) law";
for the gasket, Kigami's matrices `A_s` of (2.2), p. 728, are these weights).

Route: the level-1 problem of 2.2 is a strictly convex quadratic minimisation (its Hessian is the
grounded Laplacian of the level-1 graph, positive definite by connectivity), so its minimiser is
unique; on each cell the energy defect `E_(m+1)(g) − E_m(g)` is `(5/3)^(m+1)` times the
quadratic form of the deviation of `g` from the rule, which is positive definite.

**Checks.**
- For `m ≤ 4`, adding `1/7` to the value of the rule extension at one new point of level `m + 1`
  makes `E_(m+1)` strictly larger than `E_m`.
- The rule is affine and reproduces constants: weights `2/5 + 2/5 + 1/5 = 1`.
- The plausible wrong rule "average of the two ends of the side" (weights `1/2, 1/2, 0`), the
  rule of linear interpolation, gives for corner values `(1, 0, 0)` the level-1 energy
  `(5/3)(3/2) = 5/2 > 2` (the values `1/2, 1/2, 0` at `q₂, q₁, q₀` make six of the nine edges
  differ by `1/2`).

*Needs:* 1.1, 1.3, 2.1, 2.2. (Proved here; Strichartz, p. 1200.)

### 2.4 The energy and its self-similarity

Define `energyLimit f`, written `E(f)`, as `⨆ₘ E_m(f)` in `[0, ∞]`; by 2.2 it is the limit of
`E_m(f)`. Its domain is the set of `f` with `E(f) < ∞`; it contains every function that follows
the rule of 2.3 above some level (Kig93, Proposition 7.2, p. 745), and the energy vanishes exactly
on functions constant on `V_*`. Prove `energyLimit_eq_sum`: `E(f) = (5/3) ∑ᵢ E(f ∘ Fᵢ)`
(Strichartz, eq. (6), p. 1201).

Route: take the supremum over `m` in the self-similar identity of 2.1; the three sequences are
nondecreasing, so the supremum of the sum is the sum of the suprema (Mathlib
`ENNReal.finsetSum_iSup_of_monotone`, `ENNReal.mul_iSup`), and the term `m = 0` on the left does
not change the supremum since `E₀ ≤ E₁`.

**Checks.**
- The function with corner values `(1, 0, 0)` extended by the rule at every level has
  `E_m = 2` for `m ≤ 5`, so `E = 2`; its restrictions to the three cells, renormalised, give
  `(5/3)(E(h₀) + E(h₁) + E(h₂))` with the cell restrictions having corner values `(1, 2/5, 2/5)`,
  `(2/5, 0, 1/5)` and `(2/5, 1/5, 0)` and energies `18/25, 6/25, 6/25`: the sum is
  `(5/3)(30/25) = 2`.
- The first coordinate has `E = ∞` (2.1), so the identity reads `∞ = ∞`.

*Needs:* 2.1, 2.2; Mathlib `ENNReal.finsetSum_iSup_of_monotone`, `ENNReal.mul_iSup`.
(Proved here; Strichartz, eq. (6), p. 1201.)

### Examples

The harmonic functions of Layer 3 have `E = E₀`; the first coordinate has `E = ∞`; a function
equal to the rule extension of its values on `V_m` has `E = E_m`.

### Dependencies

Layer 1 (1.1, 1.3); Mathlib `ENNReal.finsetSum_iSup_of_monotone`, `ENNReal.mul_iSup`.

## Layer 3: Harmonic functions

### 3.1 Harmonic functions

Define `IsHarmonic f`: for every `m`, `f` is harmonic in `levelNetwork m`, in the sense of
ElectricalNetworksAndRandomWalks 1.2 (`Network.IsHarmonicAt`), at every vertex of `V_m` outside
`V₀`. This is Kig93, Definition 2.4, p. 727, for the gasket, except that continuity on `K` is
stated separately in each theorem.

**Checks.**
- A constant is harmonic; the first coordinate is not: at `q₀ = midpoint(p₁, p₂)`, of first
  coordinate `3/4`, the level-1 neighbours `p₁, p₂, q₁, q₂` have first coordinates
  `1, 1/2, 1/4, 1/2`, whose sum `9/4` is not `4 · 3/4 = 3`. (At `q₂` the sum `0 + 1 + 3/4 + 1/4`
  is `4 · 1/2`, so a test at one point does not suffice.)

*Needs:* 1.3; ElectricalNetworksAndRandomWalks 1.2 (definition). (Kig93, Definition 2.4, p. 727.)

### 3.2 Harmonic means energy-minimising

Prove `isHarmonic_iff`: `f` is harmonic exactly when `E_m(f) = E₀(f)` for every `m` (Kig93,
Corollary 6.14, p. 744, with Lemma 4.5, p. 734).

Route: if `E_m(f)` is constant, 2.3 gives the rule at every level. A function following the rule
from level `m` to `m + 1` is harmonic at the new points of level `m + 1` (the rule solves the
level-1 harmonic system of 2.2 on each cell), and at a vertex `x ∈ V_m \ V₀` its level-`(m+1)` sum
`∑_(y ∼ x) (f(y) − f(x))` is `3/5` of its level-`m` sum (Kig93, Lemma 4.5, with `λ = 5/3`), so
harmonicity at old points passes up. Conversely, harmonicity at the new points of level `m + 1`
is the level-1 system on each cell, whose unique solution is the rule; so 2.3 gives
`E_(m+1)(f) = E_m(f)`.

**Checks.**
- The rule extension of corner values `(1, 0, 0)` to `V₅` is harmonic at every vertex of
  `V₅ \ V₀` in the level-5 graph, and its energies are all `2`.
- The function equal to that extension on `V₁` and to `0` on `V₂ \ V₁` has
  `E₂ > E₁ = E₀`: harmonicity is required at every level.

*Needs:* 2.2, 2.3, 3.1. (Kig93, Corollary 6.14 and Lemma 4.5.)

### 3.3 The boundary value problem

Prove `existsUnique_isHarmonic`: for an attractor `K` and values `b` on the corners there is a
harmonic `f`, continuous on `K`, with `f(pᵢ) = bᵢ`; and two harmonic functions with the same
corner values agree on `V_*`. With 1.2, two such functions that are continuous on `K` agree on
`K`, so the harmonic functions continuous on `K` form a three-dimensional space, parametrised by
the corner values (Kig93, Theorem 4.7, p. 734; Strichartz, p. 1201). The statement is about the
gasket `K`; the route uses `hK` through 1.2, that `K` is the closure of `V_*`, to extend the
function from `V_*` to a function continuous on `K`.

Route: uniqueness: on `V_m` both are solutions of the Dirichlet problem of `levelNetwork m` with
boundary `V₀`, which has one solution (ElectricalNetworksAndRandomWalks 1.2, Dirichlet problem,
with 1.3 for connectivity). Existence: extend `b` level by level by the rule (2.3); by 3.2 the
result is harmonic. Continuity: the oscillation argument of 3.5 runs on the vertices alone (the
vertices of `V_*` in a cell `F_w(K)` are images under `F_w` of vertices, and the matrices `Aᵢ`
contract oscillation by `3/5`), so with the distance bound of 1.1 the function is uniformly
continuous on `V_*`; by 1.2 it extends to a function continuous on `K` (Mathlib
`IsDenseInducing.extend`, `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`), which
agrees with it on `V_*` and is therefore harmonic too.

**Checks.**
- Corner values `(1, 1, 1)` give the constant `1`.
- Corner values `(1, 0, 0)` give `2/5, 2/5, 1/5` at `q₂, q₁, q₀` and `E = 2`.

*Needs:* 1.1, 1.2, 1.3, 2.3, 3.1, 3.2; ElectricalNetworksAndRandomWalks 1.2
(existsUnique_isHarmonicAt); Mathlib `IsDenseInducing.extend`,
`uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`. (Kig93, Theorem 4.7, p. 734.)

### 3.4 The maximum principle

Prove `inf'_le_and_le_sup'_of_isHarmonic`: a harmonic function continuous on `K` takes at every
point of `K` a value between its least and its greatest corner value (Kig93, Theorem 2.9, p. 730,
with Lemma 4.6, p. 734).

Route: on `V_m` this is the maximum principle of ElectricalNetworksAndRandomWalks 1.2 applied to
`f` and `−f` with `B = V₀`; continuity and 1.2 carry it to `K`.

**Checks.**
- Corner values `(1, 0, 0)`: all values on `V₅` lie in `[0, 1]`, and the value `0` is attained
  only at `p₁`, `p₂` among the vertices of level 1.

*Needs:* 1.2, 1.3, 3.1; ElectricalNetworksAndRandomWalks 1.2 (exists_mem_le_of_isHarmonicAt).
(Kig93, Theorem 2.9, p. 730.)

### 3.5 Oscillation decay

Prove `abs_sub_le_of_isHarmonic`: if `f` is harmonic and continuous on `K`, then for every word
`w` of length `m` and all `x, y ∈ F_w(K)`, `|f(x) − f(y)| ≤ (3/5)^m (max f(pᵢ) − min f(pᵢ))`.
(Proved here.)

Route: `f ∘ F_w` follows the rule at every level, so it is harmonic (3.2), and it is continuous
on `K` because `F_w(K) ⊆ K`; so by 3.4 its oscillation on `K` is its
oscillation on the corners of the cell. The corner values of `f ∘ F_(w i)` are `Aᵢ` applied to
those of `f ∘ F_w`, where `Aᵢ` is the matrix of the rule (row `i` the unit vector, the other rows
`(2/5, 2/5, 1/5)` with `1/5` at the opposite corner). Every `Aᵢ` reproduces constants and
contracts the oscillation `max − min` by `3/5`: the oscillation of `Aᵢ x` is a convex function of
`x`, invariant under adding constants and homogeneous, so it suffices to check the vectors with
entries in `{0, 1}`, where the largest ratio is `3/5`. Induct on `m`.

**Checks.**
- For corner values `(1, 0, 0)`, the largest oscillation on the corners of a cell of level `m` is
  exactly `(3/5)^m` for `m = 0, …, 4` (`1, 3/5, 9/25, 27/125, 81/625`), so the factor is sharp.
- The factor `1/2` of linear interpolation would be wrong already at level 1: corner values
  `(1, 0, 0)` give the values `1, 2/5, 2/5` on the corners of `F₀(K)`, of oscillation `3/5`.

*Needs:* 1.1, 2.3, 3.2, 3.4. (Proved here.)

### 3.6 Hölder continuity of harmonic functions

Prove `exists_abs_sub_le_of_isHarmonic`: for an attractor `K` there is `C` such that every
harmonic `f` continuous on `K` satisfies
`|f(x) − f(y)| ≤ C (max f(pᵢ) − min f(pᵢ)) |x − y|^β` on `K`, with `β = log(5/3)/log 2`.
(Proved here.)

Route: let `x ≠ y` in `K`. If `|x − y| ≥ √3/2`, then 3.4 gives the bound with `C ≥ (2/√3)^β`.
Otherwise choose `m ≥ 0` with `(√3/2) 2^(−m−1) ≤ |x − y| < (√3/2) 2^(−m)`. The cells of level
`m` containing `x` and `y` are not disjoint, by the distance bound of 1.1 (disjoint cells of
level `m` are at distance at least `(√3/2) 2^(−m)`, since `F_w(K) ⊆ F_w(T)` (`K ⊆ T` by 1.2)
and two cells `F_w(T)`, `F_v(T)` without a common corner are that far apart, while a common
corner `F_w pᵢ` lies in `F_w(K)` because `pᵢ ∈ K`). So they share a point `z`, and 3.5 gives
`|f(x) − f(y)| ≤ 2 (3/5)^m osc`. Since `3/5 = 2^(−β)` and `2^(−m) ≤ (4/√3)|x − y|`,
`(3/5)^m = (2^(−m))^β ≤ ((4/√3)|x − y|)^β`, and `C = 2 (4/√3)^β` works; it is at least
`(2/√3)^β`, so it covers the first case too, and `x = y` is trivial.

**Checks.**
- `β = log(5/3)/log 2 ≈ 0.737 < 1`. The harmonic function with corner values `(1, 0, 0)` takes
  at `F₀^m p₁`, the point of the side `p₀p₁` at distance `2^(−m)` from `p₀`, the value
  `1 − (3/5)^m` (`2/5` for `m = 1`, `16/25` for `m = 2`, by the rule applied to the corner values
  `(1, 2/5, 2/5)` of `F₀(K)`), so `|f(p₀) − f(x)| = |p₀ − x|^β` along that sequence: no larger
  exponent works.

*Needs:* 1.1 (distance of disjoint cells), 1.2, 3.4, 3.5. (Proved here.)

### Examples

The harmonic function with corner values `(1, 0, 0)`; the constants; the harmonic functions with
corner values `(0, 1, −1)`, which are odd under the reflection exchanging `p₁` and `p₂`.

### Dependencies

Layers 1 and 2 (1.1, 1.2, 1.3, 2.2, 2.3); ElectricalNetworksAndRandomWalks 1.2
(existsUnique_isHarmonicAt, exists_mem_le_of_isHarmonicAt); Mathlib `IsDenseInducing.extend`,
`uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`.

## Layer 4: The resistance metric

### 4.1 Consistency of effective resistances

Define `resistance x y`, written `R(x, y)`, as the inverse in `[0, ∞]` of the infimum of `E(f)`
over the functions with `f(x) = 1` and `f(y) = 0`; it is `0` for `x = y`, where no such function
exists (Strichartz, p. 1203, describes `d_R(x, y)` as the infimum of the energy of an `f` with
`f(x) = 0` and `f(y) = 1`, without the reciprocal). Prove
`resistance_eq_effResistance`: for `x, y ∈ V_m`, `R(x, y)` is the effective resistance between
`x` and `y` in `levelNetwork m`, in the sense of ElectricalNetworksAndRandomWalks 2.1. In
particular that effective resistance does not depend on
`m` (Strichartz, p. 1203, stated without proof). (Proved here.)

- `R` is symmetric, satisfies the triangle inequality and is positive off the diagonal on `V_*`,
  because by the theorem it is the effective resistance of one network for any two or three
  vertices (ElectricalNetworksAndRandomWalks 2.5); so `R` is a metric on `V_*`.
- *The resistance estimate*: for `x, y ∈ V_*`, `(f(x) − f(y))² ≤ R(x, y) E(f)`. For
  `f(x) ≠ f(y)`, the function `(f − f(y))/(f(x) − f(y))` is admissible in the definition of `R`
  and has energy `E(f)/(f(x) − f(y))²`.

Route: let `x ≠ y` in `V_m`. For `f` with `f(x) = 1`, `f(y) = 0`, `E(f) ≥ E_m(f) ≥ 1/R_m(x, y)`
by 2.2 and Dirichlet's principle (ElectricalNetworksAndRandomWalks 2.2, isLeast_dirichletEnergy,
with 1.3 for connectivity). The minimiser of Dirichlet's principle, extended level by level by the
rule, has `E = E_m = 1/R_m(x, y)` by 2.2 and 2.3. So the infimum is `1/R_m(x, y)`, which is
positive and finite (ElectricalNetworksAndRandomWalks 2.5, effResistance_pos).

**Checks.**
- `R(pᵢ, pⱼ) = 2/3` for `i ≠ j`, computed as the effective resistance of `levelNetwork m` for each
  `m = 0, …, 4`. Without renormalisation (unit conductances) the level-`m` value is
  `(2/3)(5/3)^m` (`2/3, 10/9, 50/27, 250/81`), which tends to infinity: the conductance factor
  `(5/3)^m` of the level networks is exactly what keeps the effective resistance constant.
- On `V₁`: corner to corner `2/3`, a corner to the midpoint of an adjacent side `11/30`, a corner
  to the midpoint of the opposite side `1/2`, midpoint to midpoint `4/15`; for each of the
  fifteen pairs the effective resistance of `levelNetwork m` is the same for `m = 1, 2, 3, 4`.
- `R(x, x) = 0`: the set of admissible functions is empty, its infimum is `∞`.

*Needs:* 1.3, 2.2, 2.3, 2.4; ElectricalNetworksAndRandomWalks 2.1, 2.2 (isLeast_dirichletEnergy),
2.5 (effResistance_pos). (Proved here.)

### 4.2 Comparison with the Euclidean metric

Prove `exists_resistance_le`: there is `C` with `R(x, y) ≤ C |x − y|^β` for all `x, y ∈ V_*`,
where `β = log(5/3)/log 2`. (Proved here.)

Route:
- *Two corners of a cell.* If `a`, `b` are corners of a cell `F_w(T)` of level `k` (`T` the
  solid triangle of 1.1), then `R(a, b) ≤ (2/3)(3/5)^k`. Every `f` with `f(a) = 1`,
  `f(b) = 0` has, for `n ≥ k`,
  `E_n(f) ≥ (5/3)^k E_(n−k)(f ∘ F_w) ≥ (5/3)^k E₀(f ∘ F_w) ≥ (5/3)^k · 3/2`, by the self-similar
  identity of 2.1 restricted to one cell, by 2.2, and because `1 + t² + (1 − t)² ≥ 3/2`.
- *A vertex and a corner of its cell.* If `x ∈ V_* ∩ F_w(T)` with `|w| = k`, then
  `R(x, F_w pᵢ) ≤ (5/3)(3/5)^k`: if `x` is not a corner of that cell, then `x = F_u pⱼ` for a word
  `u` of length `n` extending `w` (write `x = F_u pⱼ` with `|u| = n ≥ k`, as `V_k ⊆ V_n`; then
  `x ∈ F_(u|k)(T) ∩ F_w(T)`, and if `u|k ≠ w`, 1.1 makes `x` a corner of `F_w(T)`). The points
  `c_l = F_(u|l)(p_(u l))`, `k ≤ l < n`, where `u|l` is the prefix of length `l` and `u l` the
  letter in position `l`, are corners of both `F_(u|l)(T)` and `F_(u|(l+1))(T)`. So
  `F_w pᵢ, c_k` are corners of a cell of level `k`, `c_l, c_(l+1)` of one of level `l + 1`, and
  `c_(n−1), x` of one of level `n`; the triangle inequality (4.1) and the previous bullet give
  `R ≤ (2/3)((3/5)^k + ∑_(l>k) (3/5)^l) = (5/3)(3/5)^k`.
- *Conclusion.* For `0 < |x − y| < √3/2`, choose `m ≥ 0` with
  `(√3/2) 2^(−m−1) ≤ |x − y| < (√3/2) 2^(−m)`; every vertex lies in a cell `F_w(T)` of level `m`
  (a vertex `F_u pⱼ` with `|u| ≥ m` lies in `F_(u|m)(T)`, and one of `V_m` is a corner of a cell),
  and by the distance bound of 1.1 the cells of level `m` containing `x` and `y` share a corner
  `z`, and `R(x, y) ≤ R(x, z) + R(z, y) ≤ (10/3)(3/5)^m ≤ (10/3)(4/√3)^β |x − y|^β`, since
  `2^(−m) ≤ (4/√3)|x − y|` and `3/5 = 2^(−β)`.
  For `|x − y| ≥ √3/2`, the previous bullet with `k = 0` gives
  `R(x, y) ≤ R(x, p₀) + R(p₀, y) ≤ 10/3 ≤ (10/3)(4/√3)^β |x − y|^β`; for `x = y`, `R(x, x) = 0`
  (4.1). So `C = (10/3)(4/√3)^β` works.

**Checks.**
- The first bullet is an equality for `k = 0` and strict for every pair of corners of every cell
  of level `k = 1, 2` (effective resistances of `levelNetwork 3`), because the rest of the gasket
  offers further paths: for the cell `F₀(K)` the resistance between its corners `p₀` and `q₂` is
  `11/30 < 2/5 = (2/3)(3/5)`, and between the corners `q₁`, `q₀` of `F₂(K)` it is `4/15`.
- `R(p₀, q₂) = 11/30 ≤ (5/3)(3/5) = 1` for the vertex `q₂ = midpoint(p₀, p₁)` of the cell
  `F₀(K)` and its corner `p₀`.

*Needs:* 1.1 (distance of disjoint cells), 2.1, 2.2, 4.1; ElectricalNetworksAndRandomWalks 2.5
(effResistance_triangle). (Proved here.)

### 4.3 Finite energy implies Hölder continuity

Prove `exists_abs_sub_le_of_energyLimit_ne_top`: there is `C` such that every `f` with
`E(f) < ∞` satisfies `|f(x) − f(y)| ≤ C √E(f) |x − y|^(β/2)` for `x, y ∈ V_*`, where
`β/2 = log(5/3)/(2 log 2)`. (Proved here.)

Route: the resistance estimate of 4.1 and 4.2: `(f(x) − f(y))² ≤ R(x, y) E(f) ≤
C' |x − y|^β E(f)`; take square roots.

**Checks.**
- The exponent is half that of 3.6: `β/2 ≈ 0.368`. The harmonic functions have the better
  exponent `β`; the estimate here holds for every function of finite energy.
- For `f` the rule extension of `(1, 0, 0)` and `x = p₀`, `y = p₁`: `1 ≤ R(p₀, p₁) E(f) = (2/3) · 2
  = 4/3`.

*Needs:* 4.1, 4.2. (Proved here.)

### 4.4 Functions of finite energy are continuous

Prove `exists_continuousOn_eqOn_of_energyLimit_ne_top`: for an attractor `K` and `f` with
`E(f) < ∞`, some `g` continuous on `K` agrees with `f` on `V_*`; by 1.2 it is unique on `K`
(Kig93, Theorem 7.4 (1), p. 745, with Lemma 7.4.4, p. 746, where the domain `𝓕` of the energy
is shown to lie in the continuous functions). The statement is about the gasket `K`; the route
uses `hK` through 1.2, that `K` is the closure of `V_*`, to extend `f` from `V_*` to `K`.

Route: by 4.3, `f` is Hölder on `V_*` (Mathlib `HolderOnWith`), hence uniformly continuous on
`V_*` (`HolderOnWith.uniformContinuousOn`). Since `V_*` is dense in `K` (1.2), the inclusion of
`V_*` in `K` is a dense uniform inducing map and `f` extends to a uniformly continuous function on
`K` (Mathlib `IsDenseInducing.extend`, `uniformContinuous_uniformly_extend`,
`uniformly_extend_of_ind`); extend it arbitrarily off `K`.

**Checks.**
- For the indicator of `{p₀}`, equal to `1` at `p₀` and `0` elsewhere, `E_m = 2 (5/3)^m → ∞`,
  consistent with its discontinuity: finite energy is needed.

*Needs:* 1.2, 4.3; Mathlib `HolderOnWith`, `HolderOnWith.uniformContinuousOn`,
`IsDenseInducing.extend`, `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`. (Kig93,
Theorem 7.4 (1), p. 745.)

### Examples

`R(p₀, p₁) = 2/3`; the resistances on `V₁` listed in 4.1; the bound `R(x, F_w pᵢ) ≤ (5/3)(3/5)^k`
for vertices of a cell of level `k`.

### Dependencies

Layers 1 and 2 (1.1, 1.2, 1.3, 2.1–2.4); ElectricalNetworksAndRandomWalks 2.1, 2.2, 2.5;
Mathlib `HolderOnWith`, `HolderOnWith.uniformContinuousOn`, `IsDenseInducing.extend`,
`uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`.

## Layer 5: The Laplacian

### 5.1 The Laplacian

Define `cornerVertex m i`, the corner `pᵢ` as a point of `V_m`, and `IsLaplacianOn K f u`: `f`
and `u` are continuous on `K`, and for every `ε > 0` there is `M` such that for `m ≥ M` and every
`x ∈ V_m \ V₀`,

    |(3/2) 5^m ∑_(y ∼_m x) (f(y) − f(x)) − u(x)| ≤ ε,

where the sum is `−(3/5)^m (L_m f)(x)` for the Laplacian `L_m` of `levelNetwork m`. Write `Δf = u`.

This is Kigami's Laplacian `Δ_μ` for the gasket and the measure `μ` (Kig93, Definition 6.1,
p. 741; Strichartz, eq. (9), p. 1201): Kigami's level operator is `λ^m μ_(m,p)⁻¹ H_(m,p) f` with
`μ_(m,p) = ∫ ψ_p^m dμ`, the integral of the piecewise harmonic tent function at `p`. For the
gasket, `μ_(m,p) = (2/3) 3^(−m)` at every `p ∈ V_m \ V₀` (proved here): `p` lies in exactly two
cells of level `m` (1.1), on each of which `ψ_p^m ∘ F_w` is the harmonic function with corner
values a unit vector; `μ` gives the cell mass `3^(−m)` and
`∫ g dμ = 3^(−m) ∑_(|w| = m) ∫ g ∘ F_w dμ`
(the invariance of `μ`, iterated with Mathlib `MeasureTheory.integral_map`); and the integral of
a harmonic function is the mean of its corner values, because the vector `c` of integrals of the
three basic harmonic functions satisfies `c = (1/3) ∑ᵢ ᵗAᵢ c` and `ᵗ((1/3) ∑ᵢ Aᵢ)` fixes only the
multiples of `(1/3, 1/3, 1/3)`, normalised by `∫ 1 dμ = 1`. So
`λ^m μ_(m,p)⁻¹ = (5/3)^m (3/2) 3^m = (3/2) 5^m`.

**Checks.**
- The integral of the harmonic function with corner values `(1, 0, 0)` is `1/3`: the matrix
  `(1/3) ∑ᵢ Aᵢ` has `(1/3, 1/3, 1/3)` as left fixed vector.
- For `u` with `Δu = 1` and `u = 0` on `V₀`, the level-`m` equations
  `(3/2) 5^m ∑_(y ∼ x) (u(y) − u(x)) = 1` on `V_m \ V₀` have solutions whose restrictions agree
  for `m = 1, …, 4`, with `u(q₂) = −1/15` at every level; with the factor `5^m` replaced by `4^m`
  (the factor of the interval's dyadic grid squared) the restrictions would not agree.

*Needs:* 1.1, 1.3, 2.3, 3.3; FractalGeometry 1.5; Mathlib `MeasureTheory.integral_map`,
`Matrix.mulVec`. (Kig93, Definition 6.1, p. 741; the value of `μ_(m,p)` proved here.)

### 5.2 Normal derivatives and the Gauss–Green formula

Let `μ` be a Borel probability measure on the plane with `μ = ∑ᵢ (1/3) (Fᵢ)_* μ`, the
self-similar measure of FractalGeometry 1.5 for the weights `1/3`; it gives `K` mass `1`
(FractalGeometry 1.5, IFS.measure_attractor_eq_one). Prove `exists_tendsto_energyForm`: if
`Δv = φ`, then for each corner the sequence
`(L_m v)(pᵢ) = (5/3)^m ∑_(y ∼_m pᵢ) (v(pᵢ) − v(y))` converges to a number `∂ₙv(pᵢ)` (Kig93,
Definition 6.2 and Lemma 6.4, p. 741), and for every `u` continuous on `K` the level forms
`E_m(u, v) = ∑_(x ∈ V_m) u(x) (L_m v)(x)` converge to
`∑ᵢ u(pᵢ) ∂ₙv(pᵢ) − ∫_K u φ dμ` (Kig93, Lemma 6.8, p. 742; for `u` of finite energy the limit is
`E(u, v)`, Proposition 7.3, p. 745; Strichartz, eq. (10), p. 1201, and Theorem 1, p. 1202).
Strichartz's eq. (10) prints the difference as `f(y) − f(x)`; his Gauss–Green formula needs the
sign used here, as the first Check below shows.

- *Gauss–Green*: for `Δu = ψ` and `Δv = φ`,
  `∫_K (u φ − v ψ) dμ = ∑ᵢ (u(pᵢ) ∂ₙv(pᵢ) − v(pᵢ) ∂ₙu(pᵢ))`, by the symmetry
  `E_m(u, v) = E_m(v, u)` (Kig93, Theorem 6.5, p. 742). With `u = 1`,
  `∫_K φ dμ = ∑ᵢ ∂ₙv(pᵢ)`.
- `∂ₙv(pᵢ)` is the outward derivative: Kigami's `(dv)_p = lim −λ^m H_(m,p) v`, and
  `−λ^m H_(m,p) = L_m` at `p` (Conventions).

Route: Kig93, Lemmas 6.3, 6.4 and 6.8, pp. 741–742, specialised by the Conventions (the gasket
meets every hypothesis, and `μ` is admissible) and by 5.1 (the level operator). The level form
identity `∑_x u(x)(L_m v)(x) = −λ^m ᵗu H_m v` is Kigami's Definition 6.6; his Lemma 6.7, p. 742,
writes the double sum over ordered pairs without the factor `1/2` it needs, which is not used here.

**Checks.**
- For `Δu = 1`, `u = 0` on `V₀` (5.1): `(L_m u)(p₀) = 2/9, 8/27, 26/81, 80/243` for
  `m = 1, …, 4`, that is `1/3 − 3^(−m−1)`, so `∂ₙu(pᵢ) = 1/3` for each corner by symmetry and
  `∑ᵢ ∂ₙu(pᵢ) = 1 = ∫_K 1 dμ`, the case `u = 1` of Gauss–Green. With the constant `1` in place of
  `3/2` in 5.1 the solution is multiplied by `3/2` and the sum of the normal derivatives would be
  `3/2 ≠ 1`: the constant `3/2` is forced by `μ`.
- For `v` harmonic with corner values `(1, 0, 0)`: `Δv = 0`; the level-`m` neighbours of `p₀`
  have the value `1 − (3/5)^m` (3.6), so `(L_m v)(p₀) = (5/3)^m · 2 (3/5)^m = 2` at every level;
  at `p₁` the level-1 neighbours have the values `2/5` and `1/5`, so `(L₁ v)(p₁) = −1`, and the
  value does not change with `m` (Kig93, Lemma 4.5, for the harmonic `v`). Thus
  `∂ₙv = (2, −1, −1)`, summing to `0 = ∫_K Δv dμ`.
- The invariance equation is linear, so `2μ` satisfies it too. Take `v` the solution of `Δv = 1`
  above and the test function `1`: the level forms `∑_x (L_m v)(x)` are `0` (the rows of `L_m`
  sum to `0`), and with `μ` the right side is `1 − 1 = 0`, but with `2μ` it would be
  `1 − 2 = −1`: the normalisation to a probability measure is needed.

*Needs:* 1.1, 1.3, 3.3, 5.1; FractalGeometry 1.4, 1.5 (IFS.existsUnique_selfSimilarMeasure,
IFS.measure_attractor_eq_one); Mathlib `MeasureTheory.Measure.map`,
`ContinuousOn.integrableOn_compact`, `dotProduct`. (Kig93, Lemmas 6.4 and 6.8, pp. 741–742.)

### 5.3 The Dirichlet problem for Poisson's equation

Prove `existsUnique_isLaplacianOn`: for an attractor `K`, `φ` continuous on `K` and corner values
`b`, there is `f` with `Δf = φ` and `f(pᵢ) = bᵢ`, and two such functions agree on `K` (Kig93,
Theorem 6.9, p. 743). Kigami's solution is `∑ᵢ bᵢ ψᵢ − G_μ φ`, with `ψᵢ` the harmonic functions
of 3.3 and `G_μ` the Green operator of his §5, whose defining property is Theorem 5.8 (2), p. 738:
`λ^m H_(m,p)(G_μ φ) = −∫ ψ_p^m φ dμ` at every `p ∈ V_m \ V₀`. The route below obtains a function
with that property, up to sign, level by level, without the Green function.

Route. Let `μ` be the measure of 5.2 (FractalGeometry 1.5, IFS.existsUnique_selfSimilarMeasure,
with `μ K = 1` by IFS.measure_attractor_eq_one); `Δ` does not mention `μ`, which enters only the
proof. Write `E_n(u, v) = ∑_(z ∈ V_n) u(z) (L_n v)(z)`, the symmetric bilinear form with
`E_n(u, u) = E_n(u)` (Conventions).

- *Tent functions.* For `x ∈ V_m` let `ψ_x^m` be the indicator of `x` on `V_m`, extended by the
  rule (2.3) to every level above `m`. Its energies are constant from level `m` on (2.3), so
  `E(ψ_x^m) = E_m(ψ_x^m) < ∞` (2.4), and by 4.4 it is continuous on `K` (we use that version).
  The rule has nonnegative weights and reproduces constants, so on `V_*`, and by continuity and
  1.2 on `K`, `ψ_x^m ≥ 0` and `∑_(x ∈ V_m) ψ_x^m = 1`. On a cell `F_w(K)` of level `m` of which
  `x` is not a corner, `ψ_x^m` is `0` at the vertices, hence on the cell (`F_w(K)` lies in the
  closure of `F_w(V_*) ⊆ V_*`), so `ψ_x^m(y) ≠ 0` with `y ∈ K` forces `|y − x| ≤ 2^(−m)` (cells
  of level `m` have diameter at most `2^(−m)`, as `K ⊆ T` by 1.2). For `x ∉ V₀`,
  `∫ ψ_x^m dμ = (2/3) 3^(−m)` (5.1). Both `ψ_x^m` and `∑_(y ∈ V_(m+1)) ψ_x^m(y) ψ_y^(m+1)`
  follow the rule from level `m + 1` on and agree on `V_(m+1)`, so they are equal on `V_*`, and
  on `K` by continuity and 1.2.
- *Level solutions.* For each `m` there is exactly one `g_m` on `V_m`, `0` on `V₀`, with
  `−(L_m g_m)(x) = ∫_K ψ_x^m φ dμ` for `x ∈ V_m \ V₀`: the map sending a function on `V_m \ V₀`,
  extended by `0` on `V₀`, to the restriction of its `L_m` to `V_m \ V₀` is a linear endomorphism
  of a finite-dimensional space, and injective because an element of its kernel is harmonic off
  `V₀` with zero values on `V₀`, hence `0` (ElectricalNetworksAndRandomWalks 1.2,
  existsUnique_isHarmonicAt, with `B = V₀` and 1.3); so it is surjective (Mathlib
  `LinearMap.injective_iff_surjective`, for an endomorphism of a finite-dimensional space).
- *Consistency: `g_(m+1) = g_m` on `V_m`.* If `h` follows the rule from level `m` to `m + 1`, then
  `E_(m+1)(h, u) = E_m(h, u)` for every `u`. Indeed `h` minimises `E_(m+1)` among the functions
  equal to it on `V_m` (by 2.2 the least value is `E_m(h)`, and `E_(m+1)(h) = E_m(h)` by 2.3), so
  `E_(m+1)(h, d) = 0` when `d = 0` on `V_m`. Write `u = ũ + d` with `ũ` the rule extension of `u`
  from `V_m` and `d = 0` on `V_m`; the quadratic forms `E_(m+1)` and `E_m` agree on the linear
  space of functions following the rule from `m` to `m + 1` (2.3), hence so do their bilinear
  forms, and `E_(m+1)(h, u) = E_(m+1)(h, ũ) = E_m(h, ũ) = E_m(h, u)`. Now let `x ∈ V_m \ V₀`;
  `ψ_x^m` vanishes on `V₀`, so by the last property of the tent functions
  `E_(m+1)(ψ_x^m, g_(m+1)) = −∑_y ψ_x^m(y) ∫_K ψ_y^(m+1) φ dμ = −∫_K ψ_x^m φ dμ`, and by the
  identity just proved this is `E_m(ψ_x^m, g_(m+1)) = (L_m g_(m+1))(x)`. So `g_(m+1)` restricted to
  `V_m` solves the level-`m` system, and equals `g_m` by uniqueness.
- *Bounded energy.* Let `g` be `g_m` on each `V_m` and `0` off `V_*`. Then
  `E_m(g) = ∑_(x ∈ V_m) g(x) (L_m g)(x) = −∫_K (∑_(x ∈ V_m) g(x) ψ_x^m) φ dμ ≤ ‖g‖_m ‖φ‖_K`, with
  `‖g‖_m = max_(V_m) |g|` and `‖φ‖_K = sup_K |φ|` (the terms at `V₀` vanish since `g = 0` there,
  and `|∑_x g(x) ψ_x^m| ≤ ‖g‖_m` on `K` since the tents are nonnegative with sum `1`). As in 5.4,
  Dirichlet's principle in `levelNetwork m` (ElectricalNetworksAndRandomWalks 2.2,
  isLeast_dirichletEnergy, with 1.3), 4.1 and 4.2 give
  `g(x)² = (g(x) − g(p₀))² ≤ R(x, p₀) E_m(g) ≤ (5/3) E_m(g)`. Hence `‖g‖_m ≤ (5/3) ‖φ‖_K` and
  `E_m(g) ≤ (5/3) ‖φ‖_K²` for every `m`, so `E(g) < ∞` (2.4), and 4.4 gives `g̃` continuous on `K`
  equal to `g` on `V_*`.
- *Conclusion.* Let `f = g̃ + h_b`, with `h_b` the harmonic function of 3.3 with corner values `b`;
  `f(pᵢ) = bᵢ`, and `(L_m h_b)(x) = 0` for `x ∉ V₀`. At `x ∈ V_m \ V₀`,
  `(3/2) 5^m ∑_(y ∼ x) (f(y) − f(x)) = (3/2) 3^m ∫_K ψ_x^m φ dμ`, so, by the properties of the
  tent functions, it differs from `φ(x)` by at most
  `(3/2) 3^m ∫_K ψ_x^m |φ − φ(x)| dμ ≤ sup {|φ(y) − φ(x)| : y ∈ K, |y − x| ≤ 2^(−m)}`, which is
  at most `ε` for large `m`, uniformly in `x`, because `φ` is uniformly continuous on the compact
  set `K` (Mathlib `IsCompact.uniformContinuousOn_of_continuous`).

Uniqueness comes from Gauss–Green: the difference of two solutions satisfies `Δd = 0` with
`d = 0` on `V₀`, so by 5.2 with `u = v = d` the energies `E_m(d)` tend to `0`; they are
nondecreasing (2.2), so all vanish and `d` is constant, hence `0`, on every `V_m` (2.1); and `d = 0`
on `K` by continuity and 1.2.

**Checks.**
- `φ = 1`, `b = 0`: the solution `u` of 5.1, with `u(q₂) = −1/15`; it is negative at every
  vertex outside `V₀`, since at a vertex where it attained a value `≥ 0` maximal among its
  neighbours the level sum could not be positive.
- `φ = 0`, `b = (1, 0, 0)`: the harmonic function of 3.3.
- The consistency step needs the integrals `∫_K ψ_x^m φ dμ`, not samples of `φ`. Take `φ =
  ψ_(q₂)^1` (not harmonic at `q₂`) and `b = 0`. The integrals are exact: for harmonic `h`, `h'`
  with corner values `c`, `c'`, `∫ h h' dμ = (3 c·c' + 4 (∑ cᵢ)(∑ c'ᵢ))/45`. This is the unique
  solution of `M = (1/3) ∑ᵢ ᵗAᵢ M Aᵢ` normalised by `∫ 1 dμ = 1`, with `Aᵢ` the matrices of 3.5,
  and each `ψ_x^m φ ∘ F_w` with `|w| = m ≥ 1` is such a product. The level solutions `g_m`, `m = 1,
  …, 4`, restrict to one another, with `g_m(q₂) = −1/45`. With the right sides `(2/3) 3^(−m) φ(x)`
  they do not: `g_m(q₂) = −1/25, −29/1125, −43/1875, −629/28125`. At `q₂` the level sum `(3/2) 3^m
  ∫ ψ_(q₂)^m φ dμ` differs from `φ(q₂) = 1` by `−(8/15)(3/5)^(m−1)`, which tends to `0`. For
  harmonic `φ` the two right sides coincide.

*Needs:* 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 2.4, 3.3, 4.1, 4.2, 4.4, 5.1, 5.2;
ElectricalNetworksAndRandomWalks 1.2 (existsUnique_isHarmonicAt), 2.2 (isLeast_dirichletEnergy);
FractalGeometry 1.5 (IFS.existsUnique_selfSimilarMeasure, IFS.measure_attractor_eq_one); Mathlib
`LinearMap.injective_iff_surjective`, `IsCompact.uniformContinuousOn_of_continuous`,
`ContinuousOn.integrableOn_compact`. (Kig93, Theorem 6.9, p. 743, and Theorem 5.8 (2), p. 738;
the route is proved here.)

### 5.4 Harmonic functions solve Laplace's equation

Prove `isLaplacianOn_zero_iff`: for any set `K` and `f` continuous on `K`, `Δf = 0` holds
exactly when `f` is harmonic (Kig93, Corollary 6.10, p. 743, for the gasket); `K` is any set on
which `f` is continuous, the gasket being the case of interest. `IsLaplacianOn K f 0` mentions
`K` only through `ContinuousOn f K` and `ContinuousOn 0 K`, so no attractor hypothesis is needed.

Route: a harmonic function has `(L_m f)(x) = 0` at every `x ∈ V_m \ V₀` (the level networks have
no loops), so the vertex condition of `Δf = 0` holds with margin `0` at every level. Conversely,
let `h` be the extension of the corner values of `f` by the rule (2.3), harmonic by 3.2, and
`d = f − h`, so `d = 0` on `V₀` and `(L_m d)(x) = (L_m f)(x)` on `V_m \ V₀`. Given `ε > 0`, for
`m ≥ M` every `x ∈ V_m \ V₀` has `|(L_m d)(x)| ≤ (2/3) 3^(−m) ε`, and there are
`(3^(m+1) − 3)/2 ≤ (3/2) 3^m` such `x`, so `E_m(d) = ∑_(x ∈ V_m \ V₀) d(x) (L_m d)(x) ≤
ε max_(V_m) |d|`. For `x ∈ V_m`, Dirichlet's principle in `levelNetwork m` and 4.1 give
`d(x)² = (d(x) − d(p₀))² ≤ R(x, p₀) E_m(d)`, and `R(x, p₀) ≤ 5/3` by 4.2 (the vertex bound with
`k = 0`). Hence `(max_(V_m) |d|)² ≤ (5/3) ε max_(V_m) |d|`, so `|d| ≤ (5/3) ε` on `V_m` for every
`m ≥ M`. As `ε` is arbitrary and `V_n ⊆ V_m` for `n ≤ m`, `d = 0` on `V_*`, and `f = h` there is
harmonic.

**Checks.**
- The solution `u` of `Δu = 1` (5.1) is not harmonic: at level 1 its sum
  `∑_(y ∼ q₂) (u(y) − u(q₂))` is `1/((3/2) · 5) = 2/15 ≠ 0`.

*Needs:* 1.1, 1.3, 2.1, 2.3, 3.1, 3.2, 4.1, 4.2, 5.1; ElectricalNetworksAndRandomWalks 2.2
(isLeast_dirichletEnergy). (Kig93, Corollary 6.10, p. 743.)

### Examples

The solution of `Δu = 1` with zero boundary values, its value `−1/15` at the midpoints of the
sides and its normal derivatives `1/3`; the harmonic functions with their normal derivatives.

### Dependencies

Layers 1 to 3 (1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2, 3.3) and, for 5.3, 4.1, 4.2 and 4.4, for
5.4, 4.1 and 4.2; ElectricalNetworksAndRandomWalks 1.2, 2.2; FractalGeometry 1.4, 1.5; Mathlib
`MeasureTheory.Measure.map`, `MeasureTheory.integral_map`, `ContinuousOn.integrableOn_compact`,
`Matrix.mulVec`, `dotProduct`, `LinearMap.injective_iff_surjective`,
`IsCompact.uniformContinuousOn_of_continuous`.

## Layer 6: Random walks on the level graphs

### 6.1 The walk, successive disjoint hits and the crossing time

The walk of ElectricalNetworksAndRandomWalks 1.1 is implemented in Tau Ceti as
`TauCeti.ElectricalNetwork.walk`, on the network structure `TauCeti.ElectricalNetwork`, whose
three fields are those of the copied `Network` of 1.3. So that no declaration of Layers 1 to 5
changes, define `levelElectricalNetwork n`, the network of that structure on the points of `V_n`
with the conductances of `levelNetwork n`, and use its walk. Define `walkLaw n x`, the path law
from `x` of that walk (Tau Ceti's `TauCeti.Probability.markovChainLaw` of the point mass at
`x`); `levelSet m n`, the points of `V_m` as vertices of `G_n`; `disjointHits A ω`,
`skeleton A ω` and `durations A ω`, the successive disjoint hits of `A` with the skeleton and
durations of the Conventions; `crossingTime n`; `scaledCrossingTime n`, the crossing time divided
by `5^n`; and `crossingLaw`, the law `ν`. (Definitions; the bullets are proved here.)

- The walk of `levelElectricalNetwork n` is the simple random walk on `G_n`: the conductance is
  the same on every edge and there are no loops, since the two ends of an edge are different
  corners of a cell (1.1), so from `x` it moves to each neighbour with probability `1/deg_n(x)`
  (Tau Ceti `TauCeti.ElectricalNetwork.walk_apply_singleton`).
- On `G_n` from `x ∈ V_n`, the successive disjoint hits of `V_n` are `σ_k = k`: every step moves
  to a different vertex.
- *The path lemma.* Let `ω` be a path whose successive disjoint hits `σ_k` of a set `A` are all
  finite, with skeleton `s`. For `σ_k ≤ t < σ_(k+1)`, if `ω t ∈ A` then `ω t = s_k`, by the
  definition of `σ_(k+1)`; before `σ₀` the path is not in `A`; and `σ_k` increases strictly, so
  every time lies before `σ₀` or in one of these intervals. Hence for `B ⊆ A` the first time at
  which `ω` is in `B` is `σ_N`, where `N` is the first `k` with `s_k ∈ B`, and both are infinite
  together.
- *Stopping times.* For a set `A` of vertices of `G_n`, every `σ_k` is a stopping time of the
  coordinate filtration. For `k = 0` it is a first hitting time (Mathlib
  `MeasureTheory.Adapted.isStoppingTime_hittingAfter`). For `k + 1` the set `A \ {ω σ_k}`
  depends on the path; the event `{σ_(k+1) ≤ t}` is the union, over `s < t` and over the finitely
  many vertices `y`, of the intersections of `{σ_k = s}`, `{ω s = y}` and the event that
  `ω r ∈ A \ {y}` for some `r` with `s < r ≤ t`, and each of these is determined by the path up to
  time `t`.
- *The offspring law.* `ν` has mean `2 + (3/4)/(1/4) = 5`, variance `(3/4)/(1/4)² = 12` and
  moments of every order, because `∑_k k^j (3/4)^k` converges for every `j` (Mathlib
  `ProbabilityTheory.integral_geometricMeasure`, `summable_pow_mul_geometric_of_norm_lt_one`); its
  generating function is `Ψ(s) = s²/(4 − 3s)` for `|s| ≤ 1`, so `Ψ(0) = 0`, `Ψ(1) = 1`,
  `Ψ′(1) = 5` and `Ψ″(1) = 32`.

*Needs:* 1.1, 1.3; Tau Ceti `TauCeti.ElectricalNetwork`, `TauCeti.ElectricalNetwork.walk`,
`TauCeti.ElectricalNetwork.walk_apply_singleton`, `TauCeti.Probability.markovChainLaw`; Mathlib
`MeasureTheory.hittingAfter`, `MeasureTheory.Adapted.isStoppingTime_hittingAfter`,
`ProbabilityTheory.geometricMeasure`, `ProbabilityTheory.integral_geometricMeasure`,
`summable_pow_mul_geometric_of_norm_lt_one`.

**Checks.**
- On the path `p₀, p₁, p₀, p₂, …` of `G₀` and `A = V₀`, the disjoint hits are `0, 1, 2, 3, …`.
  On the path of `G₁` that goes `p₀, q₁, p₀, q₁, q₀, p₁` and then alternates between `p₁` and
  `q₀`, the disjoint hits of `V₀` are `σ₀ = 0`, `σ₁ = 5` and `σ_k = ∞` for `k ≥ 2`: the return to
  `p₀` at time `2` is not a hit, because it is at the last point reached. Counting every visit to
  `A` instead would give `0, 2, 5, 7, …`.
- `ν{2} = 1/4`, `ν{3} = 3/16`, `ν{4} = 9/64`, and `ν{0} = ν{1} = 0`.

### 6.2 The level-one crossing

Prove `map_crossingTime_one`: the crossing time `τ₁` of `G₁` for the walk started at `p₀` has law
`ν` (Barlow, Lemma 2.16, p. 15). Equivalently `E s^(τ₁) = Ψ(s)`, so `τ₁ − 2` is geometric with
success probability `1/4`.

- `E τ₁ = Ψ′(1) = 5` and `Var τ₁ = 32 + 5 − 25 = 12`.
- The point where the crossing ends is `p₁` or `p₂` with probability `1/2` each, independently
  of the crossing time.

*Needs:* 5.1, 6.1; Tau Ceti `TauCeti.ElectricalNetwork.walk_apply_singleton`,
`MeasureTheory.Measure.markovChainLaw_setOf_forall_apply_eq`.

**Checks.**
- `P(τ₁ = 2) = 1/4`, `P(τ₁ = 3) = 3/16`, `P(τ₁ = 4) = 9/64`, and for every `d ≤ 14` the
  probability of ending at `p₁` at time `d` is `ν{d}/2`, computed exactly from the transition
  probabilities of `G₁`.
- The wrong law `ν{k} = (1/4)(3/4)^(k−1)` for `k ≥ 1` (geometric started at `1`) would give
  mean `4`, not `5`.

Route (proved here; Barlow writes the equations). The neighbours of `p₀` in `G₁` are `q₁` and
`q₂`; the reflection fixing `p₀` exchanges them and preserves `{p₁, p₂}`. Write
`g_x(s) = E_x s^(τ₁)` for `|s| ≤ 1`, a sum over the paths of the walk weighted by their
probabilities (Tau Ceti's cylinder formula), and let `q` stand for `q₁` or `q₂`. Conditioning on
the first step gives `g_(p₀) = s g_q`, `g_q = (s/4)(g_(p₀) + g_q + g_(q₀) + 1)` (from `q₁` the
neighbours are `p₀`, `q₂`, `q₀` and `p₂`) and `g_(q₀) = (s/2)(g_q + 1)`. Substituting and
multiplying by `4` gives `g_q (4 − s − (3/2)s²) = s (1 + s/2)`; since
`4 − s − (3/2)s² = (4 − 3s)(1 + s/2)`, `g_q = s/(4 − 3s)` and `g_(p₀) = s²/(4 − 3s) = Ψ(s)`. A
law on `ℕ ∪ {∞}` whose generating function on `[0, 1)` is that of a probability measure on `ℕ`
is that measure. The exit point: the reflection fixing `p₀` exchanges `p₁` and `p₂` and preserves
the law of the path stopped at `τ₁`.

### 6.3 Decimation

Prove `map_skeleton_durations_succ`: let `x ∈ V_n` and run the walk on `G_(n+1)` from `x`. Watch
it at its successive disjoint hits of `V_n`. The pair (skeleton, durations) has the law of the
product of the path law of the walk on `G_n` from `x` and the infinite product of copies of `ν`
(Barlow, Lemma 2.15, p. 14, for the skeleton; the paragraph after Lemma 2.16, p. 16, for the
durations). The skeleton and the durations are compared as a path in the plane and a sequence of
natural numbers.

- Every disjoint hit is finite almost surely, and `σ₀ = 0` because `x ∈ V_n`.
- From `y ∈ V_n` the next point of the skeleton is a neighbour of `y` in `G_n`, each with
  probability `1/deg_n(y)`, and it is independent of the duration of the excursion, whose law
  is `ν`.

*Needs:* 1.1, 6.1, 6.2; Tau Ceti
`MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate`,
`MeasureTheory.Measure.markovChainLaw_setOf_forall_apply_eq`; Mathlib
`MeasureTheory.Measure.infinitePi`, `MeasureTheory.isPiSystem_measurableCylinders`,
`MeasureTheory.generateFrom_measurableCylinders`.

**Checks.**
- For `n = 0, 1, 2`, every `y ∈ V_n`, every neighbour `z` of `y` in `G_n` and every `d ≤ 12`,
  the probability that the walk on `G_(n+1)` from `y` first reaches `V_n \ {y}` at time `d` and
  at `z` is `ν{d}/deg_n(y)`, and it reaches no other point first; computed exactly by
  propagating the distribution of the walk killed on `V_n \ {y}`.
- For `y` outside `V₀` the four exits are equally likely, and for a corner `y = pᵢ` the two
  exits are.

Route (proved here; Barlow gives the symmetry argument in a few lines).

1. *Local structure.* For `y ∈ V_n`, let `U(y)` be the union of the six-point sets `F_w(V₁)`
   over the cells `F_w(T)` of level `n` with corner `y`: one cell if `y` is a corner `pᵢ`, two
   otherwise (1.1). By induction on `n` from the definition of `F_w`, `F_(w j) = F_w ∘ F_j` for
   the word `w j` with last letter `j`, so the vertices and edges of level `n + 1` are the
   images under the `F_w`, `|w| = n`, of those of level `1`. Since two different cells of level
   `n` meet at most in a common corner (1.1), a point `F_w(q)` with `q ∈ V₁ \ V₀` lies in one
   cell of level `n` only, is not in `V_n`, and has its four neighbours in `F_w(V₁)`. Hence
   `U(y) ∩ V_n` consists of `y` and its neighbours in `G_n`, the subgraph on `U(y)` is one or two
   copies of `G₁` glued at `y`, and the walk from `y` stays in `U(y)` until it reaches
   `V_n \ {y}`.
2. *The excursion.* Fold `U(y)` onto `V₁` by sending `F_w(z)` to `g_w(z)`, where `g_w` is a
   symmetry of the triangle that takes to `p₀` the corner `pᵢ` with `F_w(pᵢ) = y`; each `g_w` maps
   `V₁` and the level-1 edges onto themselves, since `g ∘ F_j = F_(θ j) ∘ g` for the permutation
   `θ` of the corners induced by `g`. Until the exit, the folded path is the walk on `G₁` from
   `p₀`: at `y` each of the two neighbours of `p₀` receives total probability `1/2`, and inside a
   cell the fold is a graph isomorphism. So the excursion lasts a time of law `ν` (6.2). The
   reflections inside each cell fixing `y`, and the exchange of the two cells when there are two,
   are automorphisms of the subgraph on `U(y)` fixing `y`. They need not preserve the degrees of
   the exits (for `n = 1` and `y = q₁` the reflection of `F₀(T)` fixing `q₁` exchanges `p₀`, of
   degree `2` in `G₂`, with `q₂`, of degree `4`), but the law of the path stopped at the exit
   depends only on the steps taken from the points of `U(y)` that are not exits: `y` itself and
   the points `F_w(q)`, `q ∈ V₁ \ V₀`. By step 1 these have all their neighbours in `G_(n+1)`
   inside `U(y)`, and the maps fix `y` and carry the others, all of degree `4`, to one another. So
   the maps preserve the law of the stopped path, and they act transitively on the exits. Hence
   `P_y(exit at z, duration d) = ν{d}/deg_n(y)` for every neighbour `z` of `y` in `G_n`.
3. *Strong Markov property.* The `σ_k` are stopping times (6.1), finite almost surely by
   induction on `k` (step 2). Given `s_k`, the path from `σ_k` on is the walk from `s_k`,
   independent of the past up to `σ_k`; without the condition it is not, since `s_k` is seen both
   by the past and at time `0` of that path. The strong Markov property is applied to the events
   `{s₁ = y₁, …, s_k = y_k, D₀ = d₀, …, D_(k−1) = d_(k−1)}`, which lie in the σ-algebra of `σ_k`
   because `σ_j ≤ σ_k` for `j ≤ k`, and which fix `s_k = y_k` (`s₀ = x` when `k = 0`). The next
   skeleton point and the duration are functions of the future path. By step 2 and induction on `k`,
   `P(s₁ = y₁, …, s_k = y_k, D₀ = d₀, …, D_(k−1) = d_(k−1))` is the product over `j < k` of
   `1/deg_n(y_j)` (zero unless `y_(j+1)` is a neighbour of `y_j`) and of `ν{d_j}`, with
   `y₀ = x`. These are the cylinder values of the product law. Both laws live on paths in the
   finite set `V_n` and sequences in `ℕ`; cylinders form a π-system generating the product
   σ-algebra, so the laws agree. The map from `V_n` to the plane is injective, so comparing the
   skeletons as paths in the plane loses nothing.

### 6.4 The crossing time is a Galton–Watson generation

Prove `map_crossingTime`: for every `n`, `τ_n` has law `ν_n`, generation `n` of the Galton–Watson
process with offspring law `ν` started from one individual (Barlow, p. 16, the paragraph after
Lemma 2.16, (2.10), and Proposition 2.17). In particular `τ_n` is finite almost surely and
`τ₀ = 1`; 6.2 is the case `n = 1`. Equivalently `E s^(τ_n) = Ψ^[n](s)` for `|s| ≤ 1`.

*Needs:* 5.1, 6.1, 6.3; Tau Ceti `MeasureTheory.Measure.gwKernel`,
`MeasureTheory.Measure.gwKernel_apply`; Mathlib `ProbabilityTheory.Kernel.comp_apply`.

**Checks.**
- For `n = 2, 3` and every `t ≤ 24`, `P(τ_n = t)` computed from the walk on `G_n` equals
  `ν_n{t}` computed by convolving `ν`: for instance `P(τ₂ = 4) = 1/64`, `P(τ₂ = 5) = 3/128`,
  `P(τ₂ = 6) = 15/512`, and `P(τ₃ = 8) = 1/16384`.
- `τ_n ≥ 2^n`, the graph distance from `p₀` to `{p₁, p₂}`, and `ν_n{t} = 0` for `t < 2^n`.

Route (proved here). Run the walk on `G_(n+1)` from `p₀` and apply the path lemma of 6.1 to its
disjoint hits of `V_n` and `B = {p₁, p₂}`: `τ_(n+1) = D₀ + ⋯ + D_(C−1)`, where `C` is the crossing
time of the skeleton. By 6.3 the skeleton is the walk on `G_n` from `p₀`, so `C` has the law of
`τ_n`, and it is independent of the durations, which are independent with law `ν`. Hence
`P(τ_(n+1) = t) = ∑_c P(τ_n = c) ν^(∗c){t}`: the law of `τ_(n+1)` is the law of `τ_n` followed by
one step of the generation kernel. Starting from `τ₀ = 1` and writing the kernel's `(n+1)`-st
power as one step after the first `n`, induction gives the law `ν_n`.

### 6.5 Nesting across levels

Prove `map_skeleton_durations`: for `m ≤ n` and `x ∈ V_m`, the walk on `G_n` from `x` watched at
its successive disjoint hits of `V_m` has skeleton and durations with the law of the product of
the path law of the walk on `G_m` from `x` and the infinite product of copies of `ν_(n−m)`
(Barlow, (2.9), p. 15, for the skeleton, and Proposition 2.17, p. 16, for the durations, stated
there on a space carrying all levels at once and without proof). For `m = n − 1` this is 6.3;
for `m = n` the skeleton is the path itself and every duration is `1`.

*Needs:* 6.1, 6.3, 6.4; Tau Ceti `MeasureTheory.Measure.gwKernel`; Mathlib
`MeasureTheory.Measure.infinitePi`.

**Checks.**
- For `(m, n) = (0, 2), (1, 3), (0, 3)`, every `y ∈ V_m`, every neighbour `z` of `y` in `G_m`
  and every `d ≤ 20`, the walk on `G_n` from `y` first reaches `V_m \ {y}` at time `d` and at
  `z` with probability `ν_(n−m){d}/deg_m(y)`.
- Watching on the corners: for `m = 0` the skeleton is the walk on the triangle, which at every
  step moves to one of the two other corners with probability `1/2`.

Route (proved here; induction on `n − m`). For `m = n` use the second bullet of 6.1. For
`m < n`, write `(s, D)` for the skeleton and durations of the walk on `G_n` on `V_(n−1)`; by 6.3
they are independent, `s` is the walk on `G_(n−1)` from `x` and `D` is independent with law `ν`.
By induction, the skeleton `s′` and durations `D′` of `s` on `V_m` are independent, `s′` the
walk on `G_m` from `x` and `D′` independent with law `ν_(n−1−m)`. *A path lemma:* the disjoint
hits of `V_m` by the walk on `G_n` are `σ_(S_j)`, where `σ` are its disjoint hits of `V_(n−1)`
and `S` the disjoint hits of `V_m` by `s`. Indeed both start at `0`; a time after `σ_(S_j)` at
which the walk is in `V_m` and away from its last point lies in some `[σ_k, σ_(k+1))` and the walk
is then at `s_k` with `k > S_j`, so the least such time is `σ_k` for the least `k > S_j` with
`s_k ∈ V_m \ {s_(S_j)}`, which is `S_(j+1)`. So the skeleton on `V_m` is `s′` and the `j`-th
duration is `Y_j = D_(S_j) + ⋯ + D_(S_(j+1)−1)`, a sum of `D′_j` of the `D`. Since `D` is
independent of `s` and its entries are independent with law `ν`, for every event `Q` of `s′` and
every `e₀, …, e_J`,
`P(s′ ∈ Q, Y₀ = e₀, …, Y_J = e_J) = E[1_Q(s′) ∏_j ν^(∗D′_j){e_j}]
= P(s′ ∈ Q) ∏_j ∑_c ν_(n−1−m){c} ν^(∗c){e_j} = P(s′ ∈ Q) ∏_j ν_(n−m){e_j}`, using the
independence of `s′` and `D′` and the kernel step of 6.4.

### 6.6 Mean and variance of the crossing time

Prove `integral_crossingTime_and_variance`: `E τ_n = 5^n` and
`Var τ_n = (3/5)(25^n − 5^n)`, which is `3 · 5^(n−1) (5^n − 1)` for `n ≥ 1` and `0` for `n = 0`
(Barlow, p. 16, states the mean; the variance is proved here).

*Needs:* 5.1, 6.1, 6.4; Tau Ceti `MeasureTheory.Measure.integral_gwKernel_pow_apply`,
`MeasureTheory.Measure.variance_gwKernel_pow_apply`,
`MeasureTheory.Measure.memLp_gwKernel_pow_apply`.

**Checks.**
- `(E τ_n, Var τ_n) = (1, 0), (5, 12), (25, 360), (125, 9300)` for `n = 0, 1, 2, 3`, computed by
  solving the linear systems for the first two moments of the hitting time on `G_n`.
- If the number of level-1 crossings making up `τ₂` were fixed at its mean `5`, the variance
  would be `5 · 12 = 60`, not `360`; the missing `300` is the squared mean `25` of `ν` times the
  variance `12` of that number.

Route (proved here). By 6.4, `τ_n` has law `ν_n`; `ν` has mean `5`, variance `12` and a second
moment (6.1). The pinned Galton–Watson moment formulas give mean `5^n` and variance
`12 (5^(n−1) + 5^n + ⋯ + 5^(2n−2)) = 12 · 5^(n−1) (5^n − 1)/4 = (3/5)(25^n − 5^n)` for `n ≥ 1`,
and the empty sum `0` for `n = 0`.

### 6.7 The scaling limit

Prove `exists_tendstoInDistribution_scaledCrossingTime`: there is a probability measure `ρ` on
`ℝ` such that `5^(−n) τ_n` converges in distribution to `ρ`, with `∫ x dρ = 1`,
`∫ x² dρ = 8/5` (so variance `3/5`) and `ρ{0} = 0` (Barlow, p. 16, from the limit theorem for
supercritical branching processes). The limit theorem itself is PopulationDynamics 1.5; what this
section adds is its transfer to the crossing times through the equality of laws of 6.4, so it
is a corollary of 6.4 and PopulationDynamics 1.5.

- `ρ` is carried by `[0, ∞)`, as a weak limit of laws carried by that closed set.
- The convergence holds in law only: the walks on different levels live on different spaces.

*Needs:* 5.1, 6.1, 6.4; PopulationDynamics 1.5; Tau Ceti
`MeasureTheory.Measure.isGaltonWatson_coord`, `MeasureTheory.Measure.IsGaltonWatson.hasLaw`,
`MeasureTheory.Measure.extinctionProb_eq_iSup`; Mathlib
`MeasureTheory.tendstoInMeasure_of_tendsto_ae`,
`MeasureTheory.TendstoInMeasure.tendstoInDistribution`, `MeasureTheory.integral_map`.

**Checks.**
- `E (5^(−n) τ_n)² = 1 + (3/5)(1 − 5^(−n))`: `37/25, 197/125, 997/625` for `n = 1, 2, 3`,
  increasing to `8/5`.
- `ν{0} = 0`, so the extinction probability is `0` and `ρ{0} = 0`. For an offspring law with a
  mass at `0` the limit has an atom there: for `¼ δ₀ + ¼ δ₁ + ½ δ₂` (mean `5/4`) the extinction
  probability is `1/2`, which is the mass of `{W = 0}` in PopulationDynamics 1.5.

Route. Let `Z` be the coordinate process under the path law of the Galton–Watson chain with
offspring law `ν` started at `1`. By the pinned statements it is a Galton–Watson process and
`Z_n` has law `ν_n`; it is one also in the sense of PopulationDynamics 1.2, whose generation
kernel, Galton–Watson predicate and extinction probability have the same bodies as the pinned
ones. `ν` has a second moment and mean `5 > 1` (6.1), so PopulationDynamics 1.5 gives `W` in
`L²` with `M_n = Z_n / 5^n → W` almost surely, `E W = 1`, `Var W = 12/(5 · 4) = 3/5`, hence
`E W² = 8/5`, and `P(W = 0)` equal to the extinction probability. That probability is the
supremum of the iterates `Ψ^[n](0)` (Tau Ceti `MeasureTheory.Measure.extinctionProb_eq_iSup`),
and `Ψ(0) = ν{0} = 0`, so it is `0`. Almost sure convergence gives convergence in measure and
then in distribution to the law `ρ` of `W`; the integrals of `x` and `x²` against `ρ` are `E W`
and `E W²`, and `ρ{0} = P(W = 0)`. By 6.4, `τ_n` is finite almost surely and `5^(−n) τ_n` has the
law of `M_n`; convergence in distribution depends on the variables only through their laws, so
it holds for `5^(−n) τ_n`.

### 6.8 The functional equation of the Laplace transform

Prove `laplace_functional_equation`: if `5^(−n) τ_n` converges in distribution to `ρ` and
`Φ(u) = ∫ e^(−ux) dρ(x)`, then `Φ(5u) = Ψ(Φ(u)) = Φ(u)²/(4 − 3Φ(u))` for every `u ≥ 0`, and `Φ`
has right derivative `−1` at `0` (Barlow, (2.11), p. 16, stated without proof).

*Needs:* 5.1, 6.1, 6.4, 6.7; Tau Ceti `MeasureTheory.Measure.isGaltonWatson_coord`,
`MeasureTheory.Measure.IsGaltonWatson.pgf_eq_iterate`; Mathlib
`MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`,
`MeasureTheory.ProbabilityMeasure.t2Space`.

**Checks.**
- Differentiating `Φ(5u) = Ψ(Φ(u))` at `0` gives `5 Φ′(0) = Ψ′(1) Φ′(0)`, consistent with
  `Ψ′(1) = 5`; `Ψ(1) = 1` matches `Φ(0) = 1`.
- For the finite levels, `E e^(−5u M_(n+1)) = Ψ(E e^(−u M_n))` exactly, where `M_n` has law
  `ν_n` scaled by `5^(−n)`: both sides are `Ψ^[n+1](e^(−u/5^n))`.

Route (proved here). Let `Γ_n(s) = E s^(Z_n) = Ψ^[n](s)` for `|s| ≤ 1` (pinned), with `Z` the
coordinate process of 6.7. With `Φ_n(u) = E e^(−u M_n) = Γ_n(e^(−u/5^n))`, the iterate identity
gives `Φ_(n+1)(5u) = Γ_(n+1)(e^(−u/5^n)) = Ψ(Γ_n(e^(−u/5^n))) = Ψ(Φ_n(u))`; by 6.4, `M_n` has the
law of `5^(−n) τ_n`. For `u ≥ 0` the function
`x ↦ e^(−u max(x, 0))` is bounded and continuous, and it equals `e^(−ux)` on `[0, ∞)`, which
carries every law of `M_n` and, by the closed-set inequality for weak limits, `ρ`; so
`Φ_n(u) → Φ(u)` and `Φ_(n+1)(5u) → Φ(5u)`. Since `Φ(u) ∈ [0, 1]` and `Ψ` is continuous on
`[0, 1]` (its pole is at `4/3`), `Φ(5u) = Ψ(Φ(u))`. Weak limits of probability measures are
unique (the space of probability measures on `ℝ` is Hausdorff), so `ρ` is the law of 6.7 and
`∫ x dρ = 1`. For `u > 0`, `(1 − Φ(u))/u = ∫ (1 − e^(−ux))/u dρ`, the integrand lies between `0`
and `x` on `[0, ∞)` and tends to `x` as `u ↓ 0`; dominated convergence gives the right derivative
`−1` at `0`, with `Φ(0) = 1`.

### 6.9 Hitting times between corners

Prove `meanHittingTime_cornerVertex`: for `i ≠ j`, the mean hitting time of `pⱼ` by the walk on
`G_n` started at `pᵢ` is `2 · 5^n`. (Proved here.)

- The commute time between two corners is `4 · 5^n`.
- The hitting time of `pⱼ` from `pᵢ` has the law of a sum of `N` independent copies of `τ_n`,
  with `N` independent of them and `P(N = c) = 2^(−c)` for `c ≥ 1`.

*Needs:* 5.1, 6.1, 6.5, 6.6; Tau Ceti `ProbabilityTheory.Kernel.meanHittingTime`,
`ProbabilityTheory.Kernel.meanHittingTime_eq_lintegral`.

**Checks.**
- `2, 10, 50, 250` for `n = 0, 1, 2, 3` and every pair `i ≠ j`, by solving the hitting-time
  linear system on `G_n`.
- The commute time identity of ElectricalNetworksAndRandomWalks 3.2 gives the same commute time:
  with the conductances `(5/3)^n` of the level network the total weight is
  `2 · 3^(n+1) (5/3)^n`, each of the `3^(n+1)` edges counted twice, and the effective resistance
  between two corners is `2/3` (4.1); the product is `4 · 5^n` (`4, 20, 100, 500`).
- The mean time to reach either other corner, `5^n`, is half the mean time to reach a given
  one.

Route (proved here). By 6.5 with `m = 0`, the walk on `G_n` from `pᵢ` watched on `V₀` is the
walk on the triangle from `pᵢ`, independent of its durations, which are independent with law
`ν_n`. By the path lemma of 6.1 with `B = {pⱼ}`, the hitting time `η` of `pⱼ` is the sum of the
first `N` durations, where `N` is the hitting time of `pⱼ` by the walk on the triangle; at each
step that walk reaches `pⱼ` with probability `1/2`, so `P(N = c) = 2^(−c)` and `E N = 2`. By
independence and monotone convergence (all terms are nonnegative),
`E η = ∑_c P(N = c) · c · 5^n = 2 · 5^n`, using the mean `5^n` of `ν_n` (6.6).

### Examples

On `G₁` the crossing from `p₀` takes `2` steps with probability `1/4` (to `q₁` or `q₂`, then
straight on to `p₂` or `p₁`) and `5` steps on average; on `G₂` it takes at least `4` steps and
`25` on average. The mean time from one corner to another is `10` on `G₁` and `50` on `G₂`.

### Dependencies

6.1 uses 1.1 and 1.3; 6.2 uses 5.1 (the corner vertices) and 6.1; 6.3 uses 1.1, 6.1 and 6.2;
6.4 uses 5.1, 6.1 and 6.3; 6.5 uses 6.1, 6.3 and 6.4; 6.6 uses 5.1, 6.1 and 6.4; 6.7 uses 5.1,
6.1, 6.4 and PopulationDynamics 1.5; 6.8 uses 5.1, 6.1, 6.4 and 6.7; 6.9 uses 5.1, 6.1, 6.5 and
6.6. Tau Ceti: the network walk, Markov chain path laws with the cylinder formula and the strong
Markov property, the Galton–Watson kernel with its moments, process predicate, generating
functions and extinction probability, and mean hitting times. Mathlib: `MeasureTheory.hittingAfter`
and its stopping-time lemma, the geometric law, infinite product measures and cylinders,
convergence in measure and in distribution, the closed-set inequality for weak limits,
`ProbabilityTheory.Kernel.comp_apply` and `MeasureTheory.integral_map`.

## Scope and ownership

This roadmap owns, for the Sierpiński gasket: the vertex and edge sets of the approximating graphs
and their networks, the renormalised energies with the renormalisation and the `(2/5, 2/5, 1/5)`
rule, the energy and its self-similarity, harmonic functions with their boundary value problem,
maximum principle, oscillation decay and Hölder continuity, the resistance on `V_*` with its
consistency, its Euclidean upper bound and the continuity of functions of finite energy, and the
Laplacian with normal derivatives, the Gauss–Green formula and the Dirichlet problem. It owns
also the simple random walks on the level graphs: the successive disjoint hits of a set with
their skeleton and durations, the crossing times and the offspring law `ν`, decimation and
nesting across levels, the crossing times as Galton–Watson generations with their mean and
variance, their scaling limit and the functional equation of its Laplace transform, and the mean
hitting times between corners.

Taken from other roadmaps and not restated:

- FractalGeometry owns iterated function systems, their attractors (existence and uniqueness,
  1.3), the coding map (1.4) and self-similar measures (1.5), and the Hausdorff dimension
  `log 3 / log 2` of the gasket (5.2). The structure `IFS` and the predicate `IFS.IsAttractor` are
  copied verbatim; the gasket of this roadmap is an attractor of a system of that structure, and
  `μ` is given by the invariance equation of 1.5.
- ElectricalNetworksAndRandomWalks owns finite networks, harmonic functions on them, the maximum
  principle and the Dirichlet problem (1.2), effective resistance (2.1), Dirichlet's principle
  (2.2) and the metric property of effective resistance (2.5). The structure `Network` and the
  definitions of 1.3 above are copied verbatim; the level networks are instances, and Layer 4
  consumes the theorems. Its random walk (1.1) is implemented in Tau Ceti, and Layer 6 uses the
  pinned walk; its commute time identity (3.2) enters a Check of 6.9 only. Pinned Tau Ceti has
  the same structure, with the same three fields, as `TauCeti.ElectricalNetwork`, together with
  its `weight`, `graph`, `laplacian`, `groundedLaplacian`, `voltage`, `effResistance` and
  `dirichletEnergy`, and has `IFS`, `Plane`, `corner` and `cellMap` as `TauCeti.IFS` and
  `TauCeti.SierpinskiGasket.Plane`, `corner` and `cellMap`. Layers 1 to 5 are stated on the
  copies; 6.1 carries `levelNetwork` over to the pinned structure, conductance for conductance,
  so that Layer 6 uses the pinned walk.
- PopulationDynamics owns the Galton–Watson process and the convergence of `Z_n / m^n` almost
  surely and in `L²` for a supercritical offspring law with a second moment (1.5); 6.7 applies
  it to the crossing times. Its generation kernel, Galton–Watson predicate and extinction
  probability have the same bodies as the pinned ones.
- Tau Ceti implements the walk of a network, Markov chain path laws with the cylinder formula and
  the strong Markov property, the Galton–Watson generation kernel with its moments, generating
  functions and extinction probability, and mean hitting times; Layer 6 states its theorems on
  these objects and does not restate them.
- Mathlib's `SimpleGraph.lapMatrix` is the unit-conductance Laplacian; the Laplacian of a level
  network is `(5/3)^m` times it, and the gasket Laplacian of 5.1 is a different object, a limit
  over levels.

Outside this roadmap: spectral decimation and the eigenvalues of the Laplacian (Fukushima and
Shima; Strichartz, eq. (18), p. 1202, states the relation `λ_m = λ_(m+1)(5 − λ_(m+1))`); the lower
bound `R(x, y) ≥ c |x − y|^β` and the extension of `R` to a metric on `K`; the Dirichlet form
properties of the energy (closedness, the Markov and local properties, regularity: Kig93, Theorem
7.4 (2), (4), (5)); the Green function `g(x, y)`, the Green operator `G_μ` and their explicit
formulas (5.3 constructs its solution level by level without them); the converse of 5.2, that the
weak equation `E(u, v) = −∫ φ v dμ` for all `v` vanishing on `V₀` implies `Δu = φ`; other
post-critically finite sets and harmonic structures; energy measures, heat kernels, Brownian motion
on the gasket and the spectral dimension. The simple random walks on the level graphs are Layer
6; the construction of all their levels on one probability space, the almost sure convergence of
`5^(−n) τ_n` on such a space and Brownian motion as their limit are outside.

Prior formalization. google-deepmind/formal-papers-2024, `arxiv/2406.19510`, `Conjectures.lean`
(Apache-2.0): `sgWalkDimension`, defined as `log 5/log 2`, with `2 < sgWalkDimension` and
`(2^(−m))^(−sgWalkDimension) = 5^m` for `m ∈ ℕ`, identities between real numbers with no walk.
Nero-17/IGS-RWDL-LEAN (Apache-2.0) is, by its own README, a formalisation, not complete, of
random walks, resistance and diffusion limits for edge iterated graph systems (*Iterated Graph
Systems (I)*, arXiv 2603.13798), in which every edge is replaced by a rule graph. The gasket
graphs are not an edge substitution system, and the README describes no exact crossing law,
decimation identity or branching identity.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/InnerProductSpace/PiL2.lean`: `EuclideanSpace`, the notation `!₂[x, y]`.
- `Mathlib/LinearAlgebra/AffineSpace/Midpoint.lean`: `midpoint`, `midpoint_self`
  (`midpoint R x x = x`). `Mathlib/Analysis/Normed/Affine/AddTorsor.lean`:
  `dist_midpoint_midpoint_le` (in a real normed space, the distance of two midpoints is at most
  half the sum of the distances of their ends).
- `Mathlib/Topology/MetricSpace/Lipschitz.lean`: `LipschitzWith.of_dist_le_mul`.
  `Mathlib/Topology/EMetricSpace/Lipschitz.lean`: `LipschitzWith.ediam_image_le`.
- `Mathlib/Data/Sym/Sym2.lean`: `Sym2` and the notation `s(x, y)` for unordered pairs;
  `Finset.image` for the finite sets of vertices and edges.
- `Mathlib/Combinatorics/SimpleGraph/Basic.lean`: `SimpleGraph.fromRel`.
  `Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`: `SimpleGraph.Connected`.
  `Mathlib/Combinatorics/SimpleGraph/LapMatrix.lean`: `SimpleGraph.lapMatrix`.
- `Matrix.mulVec` (notation `*ᵥ`) and `dotProduct` (notation `⬝ᵥ`), in
  `Mathlib/Data/Matrix/Mul.lean`.
- `Mathlib/Topology/MetricSpace/Holder.lean`: `HolderOnWith` (for `C r : ℝ≥0`, the edistance of
  images is at most `C` times the edistance to the power `r` on a set);
  `HolderOnWith.uniformContinuousOn` (for `0 < r`).
- `Mathlib/Topology/DenseEmbedding.lean`: `IsDenseInducing.extend`.
  `Mathlib/Topology/UniformSpace/UniformEmbedding.lean`: `uniformContinuous_uniformly_extend` and
  `uniformly_extend_of_ind` (for a uniform inducing map with dense range into a space, a uniformly
  continuous map to a complete space extends to a uniformly continuous map agreeing on the image).
- `Mathlib/Topology/Defs/Basic.lean`: `closure`. `Mathlib/Topology/Separation/Hausdorff.lean`:
  `IsCompact.isClosed` (a compact set in a Hausdorff space is closed).
- `Mathlib/MeasureTheory/Measure/Map.lean`: `MeasureTheory.Measure.map`.
  `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`: `MeasureTheory.integral_map` (for an
  a.e.-measurable map and an a.e.-strongly measurable integrand).
  `Mathlib/MeasureTheory/Function/LocallyIntegrable.lean`: `ContinuousOn.integrableOn_compact` (a
  function continuous on a compact set is integrable on it for a locally finite measure).
- `Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean`: `LinearMap.injective_iff_surjective` (an
  endomorphism of a finite-dimensional vector space is injective exactly when it is surjective).
  `Mathlib/Topology/UniformSpace/HeineCantor.lean`: `IsCompact.uniformContinuousOn_of_continuous`
  (a function continuous on a compact set is uniformly continuous on it).
- `Mathlib/Basic/ENNReal/Inv.lean`: `ENNReal.mul_iSup`. `Mathlib/Basic/ENNReal/BigOperators.lean`:
  `ENNReal.finsetSum_iSup_of_monotone` (a finite sum of suprema of monotone families over a
  directed order is the supremum of the sums).
- `Mathlib/Probability/Process/HittingTime.lean`: `MeasureTheory.hittingAfter` (the first index
  `≥ n` at which a process is in a set, in `WithTop ι`, `⊤` when there is none) and
  `MeasureTheory.Adapted.isStoppingTime_hittingAfter` (for an adapted process with values in a
  measurable space and a measurable set, with a countable, well-founded, conditionally complete
  linear index, it is a stopping time).
- `Mathlib/Probability/Distributions/Geometric.lean`: `ProbabilityTheory.geometricMeasure` (for
  `p ≠ 0`, mass `(1 − p)^k p` at `k`; for `p = 0`, the point mass at `0`) and
  `ProbabilityTheory.integral_geometricMeasure` (for `p ≠ 0`, integrals against it are the
  corresponding series). `Mathlib/Analysis/SpecificLimits/Normed.lean`:
  `summable_pow_mul_geometric_of_norm_lt_one` (`∑ k^j r^k` converges for `‖r‖ < 1`).
- `Mathlib/Probability/ProductMeasure.lean`: `MeasureTheory.Measure.infinitePi` (the product of a
  family of probability measures). `Mathlib/MeasureTheory/Constructions/Cylinders.lean`:
  `MeasureTheory.isPiSystem_measurableCylinders` and
  `MeasureTheory.generateFrom_measurableCylinders` (measurable cylinders form a π-system
  generating the product σ-algebra).
- `Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`:
  `MeasureTheory.TendstoInDistribution` (almost everywhere measurable variables whose laws
  converge in `ProbabilityMeasure E`) and `MeasureTheory.TendstoInMeasure.tendstoInDistribution`
  (convergence in probability implies convergence in distribution, in a pseudo-metric Borel space
  along a countably generated filter). `Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean`:
  `MeasureTheory.tendstoInMeasure_of_tendsto_ae` (almost everywhere convergence of almost
  everywhere strongly measurable functions implies convergence in measure for a finite measure).
- `Mathlib/MeasureTheory/Measure/Portmanteau.lean`:
  `MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto` (for weakly converging
  probability measures and a closed set, the limsup of the masses is at most the mass of the
  limit). `Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`:
  `MeasureTheory.ProbabilityMeasure.t2Space` (weak limits of probability measures on `ℝ` are
  unique).
- `Mathlib/Probability/Kernel/Composition/Comp.lean`: `ProbabilityTheory.Kernel.comp_apply`
  (`(η ∘ₖ κ) a` is `κ a` bound with `η`); with the monoid structure of kernels,
  `κ ^ (n + 1) = κ ∘ₖ κ ^ n`.

### From Tau Ceti

- `TauCeti/Combinatorics/ElectricalNetwork/Basic.lean`, `.../RandomWalk.lean`:
  `TauCeti.ElectricalNetwork` (a symmetric nonnegative conductance function, the fields `cond`,
  `symm`, `nonneg`), `TauCeti.ElectricalNetwork.walk` (its random walk, a Markov kernel on a
  finite type with measurable singletons) and `TauCeti.ElectricalNetwork.walk_apply_singleton`
  (from a vertex of positive weight `c(x)` the walk steps to `y` with probability
  `c(x, y)/c(x)`).
- `TauCeti/Probability/Process/MarkovChain.lean`: `TauCeti.Probability.markovChainLaw` (the path
  law of the chain with an initial measure and a Markov kernel).
- `TauCeti/Probability/MarkovChain/Cylinder.lean`:
  `MeasureTheory.Measure.markovChainLaw_setOf_forall_apply_eq` (with measurable singletons, the
  probability of prescribed states at nondecreasing times is the mass of the first state under the
  law at the first time, times the product of the transition probabilities over the gaps, an empty
  product being `1`).
- `TauCeti/Probability/MarkovChain/StrongMarkov/Basic.lean`:
  `MeasureTheory.Measure.markovChainLaw_restrict_map_stoppedValue_shift_iterate` (for a finite
  initial measure, a stopping time `τ` of the coordinate filtration and a set `A` of the
  σ-algebra of `τ`, the law of the path after `τ` on `A ∩ {τ < ∞}` is the chain law started from
  the law of the position at `τ` on that event).
- `TauCeti/Probability/GaltonWatson/Kernel.lean`: `MeasureTheory.Measure.gwKernel` and
  `MeasureTheory.Measure.gwKernel_apply` (from `n` individuals, the next generation has the
  `n`-fold convolution power of the offspring law).
- `TauCeti/Probability/GaltonWatson/Process.lean`: `MeasureTheory.Measure.isGaltonWatson_coord`
  (for a probability offspring law, the coordinate process under the chain law started at `1` is
  a Galton–Watson process), `MeasureTheory.Measure.IsGaltonWatson.hasLaw` (generation `n` has law
  `(κ ^ n) 1`), `MeasureTheory.Measure.IsGaltonWatson.pgf_eq_iterate` (on `[−1, 1]` its
  generating function is the `n`-th iterate of the offspring one),
  `MeasureTheory.Measure.integral_gwKernel_pow_apply` (the mean of `(κ ^ n) j` is `j m^n`),
  `MeasureTheory.Measure.memLp_gwKernel_pow_apply` and
  `MeasureTheory.Measure.variance_gwKernel_pow_apply` (for an offspring law with a second
  moment, `(κ ^ n) j` has one, with variance `j σ² (m^(n−1) + ⋯ + m^(2n−2))`).
- `TauCeti/Probability/GaltonWatson/Extinction.lean`:
  `MeasureTheory.Measure.extinctionProb_eq_iSup` (the extinction probability is the supremum of
  the iterates of the offspring generating function at `0`).
- `TauCeti/Probability/MarkovChain/MeanHittingTime/Basic.lean`:
  `ProbabilityTheory.Kernel.meanHittingTime` (the lower integral of the first entrance time of a
  set under the chain law, in `[0, ∞]`) and `ProbabilityTheory.Kernel.meanHittingTime_eq_lintegral`
  (for a measurable set, the mean hitting time from an initial measure is the integral of those
  from its points).

### From TauCetiRoadmap.FractalGeometry

- 1.1: the structure `IFS` (maps with prescribed ratios in `(0, 1)` and Lipschitz bounds), its
  coercion to the family of maps, and `IFS.IsAttractor` (compact, nonempty, union of its images);
  copied verbatim.
- 1.3: IFS.existsUnique_isAttractor, which makes the attractor `K` of the Sierpiński system exist
  and be unique, so that the statements above are about one set.
- 1.4: the coding map onto the attractor, used in the Conventions for Kigami's self-similar
  structure.
- 1.5: IFS.existsUnique_selfSimilarMeasure (the measure `μ` with weights `1/3` exists and is
  unique) and IFS.measure_attractor_eq_one (it gives `K` mass `1`); the bullets that `μ` is the
  image of the product measure under the coding map and that `μ(F_w(K)) ≥ 3^(−m)` for a word of
  length `m`, used in the Conventions. Equality, also used there, needs one more step, because the
  coding map of the gasket is not injective (a junction point has two codes): the preimage of
  `F_w(K)` is the cylinder of `w` together with finitely many sequences, and the product measure
  has no atoms (the argument of Kig93, Lemma 1.13, p. 725).

### From TauCetiRoadmap.ElectricalNetworksAndRandomWalks

- 1.1, 1.2, 2.1, 2.2: the definitions `Network`, `Network.weight`, `Network.graph`,
  `Network.IsHarmonicAt`, `Network.laplacian`, `Network.groundedLaplacian`, `Network.voltage`,
  `Network.effResistance`, `Network.dirichletEnergy`; copied verbatim.
- 1.2: existsUnique_isHarmonicAt (on a connected network, a function on a nonempty set `B` has
  exactly one extension harmonic outside `B`) and exists_mem_le_of_isHarmonicAt (the maximum
  principle); used in 3.3, 3.4 and 5.3 with `B = V₀`.
- 2.2: isLeast_dirichletEnergy (on a connected network, for `a ≠ z`, the least Dirichlet energy
  of a function equal to `1` at `a` and `0` at `z` is `1/R(a ↔ z)`); used in 4.1, 5.3 and 5.4.
- 2.5: effResistance_pos, effResistance_comm and effResistance_triangle; used in 4.1 and 4.2.

### From TauCetiRoadmap.PopulationDynamics

- 1.5: IsGaltonWatson.exists_tendsto_eLpNorm_two (for a Galton–Watson process with an offspring
  law that has a second moment and mean `m > 1`, there is `W` in `L²` with `Z_n / m^n → W`
  almost surely and in `L²`, `E W = 1`, `Var W = σ²/(m (m − 1))` and `P(W = 0)` equal to the
  extinction probability); used in 6.7.

## References

- [Kig93] Jun Kigami, Harmonic calculus on p.c.f. self-similar sets, Transactions of the American
  Mathematical Society 335 (1993), no. 2, 721–755, doi:10.1090/S0002-9947-1993-1076617-1; free on
  the publisher's page, [the article page][kig93].
  Numbering and pages as printed (journal pages 721–755).
- Robert S. Strichartz, Analysis on fractals, Notices of the American Mathematical Society 46
  (1999), no. 10, 1199–1208, on the publisher's page,
  [fea-strichartz.pdf](https://www.ams.org/notices/199910/fea-strichartz.pdf). A survey: it states
  the formulas cited above and sketches their proofs.
- M. T. Barlow, Diffusions on fractals, lecture notes of the Saint-Flour summer school 1995, in
  Lectures on probability theory and statistics, Lecture Notes in Mathematics 1690, Springer, 1998,
  1–121; the author's copy, [stfr.pdf][stfr]. Cited in Layer 6 for §2: Definition 2.14 and Lemma
  2.15 (p. 14), (2.9) and Lemma 2.16 with its proof (p. 15), (2.10), (2.11) and Proposition 2.17
  (p. 16); numbering and pages of the author's copy.

[kig93]: https://www.ams.org/journals/tran/1993-335-02/S0002-9947-1993-1076617-1/
[stfr]: https://personal.math.ubc.ca/~barlow/preprints/stfr.pdf
