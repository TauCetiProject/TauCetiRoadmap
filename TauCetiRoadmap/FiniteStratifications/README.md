# Roadmap: finite stratifications and entrance paths

**Summary.** A finite stratification divides a space into finitely many connected pieces, the
strata, ordered by which strata meet the closures of which. The order is read in the *entrance*
direction, from a generic stratum to the more special strata in its closure, and the stratification
is recorded by a continuous *characteristic map* to the index poset with its Alexandrov topology of
lower sets. This roadmap builds the finite theory: the incidence order of a finite connected
partition, the characterization of stratifications as quotient maps with connected fibres, the
stratified realization of a finite poset, stratified maps and their mapping
spaces, and the simplicial set of entrance paths. The headline theorems are these.

- *Incidence and quotients.* For a finite partition of a space into nonempty connected subsets, the
  relation "the closure of `X_s` meets `X_t`" generates a preorder; when it is a partial order the
  characteristic map is continuous for the topology of lower sets, the parts are locally closed,
  and the characteristic map is open exactly when the frontier condition holds. Stratifications
  are the same as quotient maps onto finite posets with nonempty connected fibres, and a continuous
  map to a finite poset whose fibres have finitely many components has a coarsest refinement with
  connected fibres.
- *Stratified realizations.* For a finite poset `P`, sending a point of the realization
  `|Δ(P)|` of the order complex to the least element of its support is a stratification with
  fundamental poset `P`, conical at every point. The open-cell stratification of a finite regular
  CW complex is isomorphic to the stratified realization of its fundamental poset.
- *Entrance paths.* The stratified maps from the stratified realizations of the simplices
  `[n]` form a simplicial set with a map to the nerve of the fundamental poset. For finite regular
  cell complexes and their constructible subsets, the unions of open cells, its homotopy category
  is equivalent to the fundamental poset: entrance paths up to homotopy form the poset. Moreover the
  map to the nerve is a categorical equivalence of quasicategories.

The roadmap builds on Mathlib's Alexandrov and upper/lower-set topologies, connectedness and
quotient maps, compact-open mapping spaces, simplicial sets and nerves, and on Tau Ceti's finite
stratifications (`TauCeti.FiniteStratification`, `TauCeti.IsStratification`), order complexes and
quasicategory theory. GeometricTopology supplies the dual cells of `|Δ(P)|`, the sets of points
with a given least support element, with their closures and their behaviour under monotone maps,
from which Layer 2 builds the stratified realization, and the cones and joins of its conical charts.
RegularCellComplexes supplies the reconstruction of regular cell complexes from their face posets
used in Layers 2 and 3. AlgebraicTopologyPartII §16.1a owns smooth
stratifications with the frontier condition; its incidence order of open simplices is the order
dual of the entrance order here. ImplicitAtlases §6.1 owns the cell-like stratifications from
which `TauCeti.IsStratification` comes.

- **Layer 1** defines finite connected stratifications, their incidence order and characteristic
  maps, and characterizes them as quotient maps; it constructs connected refinements and
  coarsenings.
- **Layer 2** constructs the stratified realization of a finite poset, compares regular cell
  complexes with it, and builds stratified mapping spaces and stratumwise bundles.
- **Layer 3** constructs the simplicial set of entrance paths, identifies its homotopy category
  for regular cell complexes with the fundamental poset, and then proves the comparison with the
  nerve as quasicategories. That last section, §3.3, is the hardest of the roadmap, at the level of
  current work on exit paths; nothing else in the roadmap uses it.

## Conventions

- *Entrance order.* Strata are indexed by a finite partial order in which `s ≤ t` means that `X_t`
  is more special than `X_s`: an arrow goes from a generic stratum to a stratum in its closure. For
  a cell complex it goes from a cell to its faces. The *face order* (or exit order), in which a
  face is below the cells it bounds, is the order dual, written `Pᵒᵈ`. Tau Ceti's
  `TauCeti.IsStratification σ`, whose preimages of `Iic s` are closed, is stated for the face
  order: a stratification here is `IsStratification` for the index `Pᵒᵈ`. AlgebraicTopologyPartII
  §16.1a orders strata by `i < j` iff `X_i ⊆ closure X_j`, also the face order.
- *Index topology.* A finite poset `P` carries the topology whose open sets are the lower sets,
  Mathlib's `Topology.WithLowerSet P`; it is Alexandrov discrete. A *characteristic map* is a
  continuous map `σ : X → WithLowerSet P`. The *open star* of `t` is `Iic t = {s : s ≤ t}`, the
  least open set containing `t`; the open sets are the unions of open stars, the lower sets.
- *Connected* means nonempty and connected (Mathlib `IsConnected`).
- *Order complexes* are Tau Ceti's `TauCeti.AbstractSimplicialComplex.orderComplex P`, faces the
  nonempty finite chains, realized with the weak topology. The *support* of a point of `|Δ(P)|` is
  the chain of its nonzero barycentric coordinates.
- *Simplices.* `[n]` is `Fin (n + 1)` with its order, and the stratified `n`-simplex is the
  stratified realization of `[n]`. Its strata are, for each `i`, the points whose least support
  element is `i`; the vertex `n` is the most special stratum.
- *Mapping spaces* carry the compact-open topology (`ContinuousMap`); exponential laws assume
  locally compact Hausdorff spaces, and the hypothesis is written.

## Layer 1: finite partitions and characteristic maps

### 1.1 Incidence

Let `X` be a topological space with a finite partition into connected parts `(X_s)_(s ∈ S)`. Let `≤`
be the preorder on `S` generated by `s → t` iff `closure X_s ∩ X_t ≠ ∅`. The partition is a **finite
connected stratification** if `≤` is antisymmetric; its *fundamental poset* is `(S, ≤)` and its
*characteristic map* sends `x` to the index of its part (Dorn–Douglas, *Framed combinatorial
topology*, Definitions C.1.6, C.1.8, C.1.10 and C.1.19). Prove:

- for any finite partition into connected parts, the characteristic map is continuous for the
  lower-set topology of the preorder: the union of the parts over an upper set is closed, since
  it contains the finitely many closures of its parts (Dorn–Douglas, Lemma C.1.21, and Lemma C.1.27
  for stratifications);
- for a stratification, every part is locally closed, the intersection of the open union over
  `Iic s` with the closed union over `Ici s`; the parts form a `TauCeti.FiniteStratification`, and
  the characteristic map, read in `Sᵒᵈ`, satisfies `TauCeti.IsStratification`
  (`TauCeti.isStratification_iff_continuous`, through Mathlib's `WithUpperSet.toDualHomeomorph`);
- the entrance order is the least partial order on `S` for which the characteristic map is
  continuous: for every partial order `≤'` with `σ : X → WithLowerSet (S, ≤')` continuous, `s ≤ t`
  implies `s ≤' t`;
- **frontier.** The frontier condition, `closure X_s ∩ X_t ≠ ∅ → X_t ⊆ closure X_s`, holds iff the
  characteristic map is open; then `closure X_s` is the union of the `X_t` with `s ≤ t`, and `s ≤ t`
  iff `X_t ⊆ closure X_s` (Dorn–Douglas, Lemma C.2.10, where the frontier condition is
  frontier-constructibility, Definition C.1.25);
- for a lower set `L ⊆ S`, the parts over `L` form a stratification of their union, an open
  subset, whose entrance order is the restriction of `≤` to `L`; the products `X_s × Y_u` of the
  parts of two stratifications form a stratification of `X × Y` indexed by the product order
  (Dorn–Douglas, Construction C.2.22).

*Needs:* Mathlib `Topology.WithLowerSet`, `Topology.IsLowerSet`, `AlexandrovDiscrete`,
`IsConnected`, `IsLocallyClosed`, `closure`, `Relation.ReflTransGen`; Tau Ceti
`TauCeti.FiniteStratification`, `TauCeti.IsStratification`,
`TauCeti.isStratification_iff_continuous`.

**Checks.**

- *Cut interval.* `(0, 1)` with parts `(0, 1/2)`, `{1/2}`, `(1/2, 1)` has fundamental poset the
  cospan `a → p ← b`: two generic strata and one point in both closures.
- *Disconnected part.* For `[0, 1]` with parts `{0, 1}` and `(0, 1)` the parts are not all
  connected, and the partition is not a stratification in this sense although `{0, 1} ∪ (0, 1)` with
  the order `(0, 1) < {0, 1}` gives a continuous map; §1.2 splits it.
- *No frontier condition.* In `ℝ²` take the parts `A = {(x, sin (1/x)) : x > 0}`, the segment
  `B = {0} × [−2, 2]` and the complement `C` of `A ∪ B`, which is connected. Then
  `closure A ∩ B = {0} × [−1, 1]` is not all of `B`: the entrance order `C < A < B` exists and the
  characteristic map is not open.
- *Cycle.* Two arcs of a circle, half-open in opposite directions, `[0, π)` and `[π, 2π)`, each meet
  the closure of the other; the generated preorder identifies them, so this partition is not a
  stratification.

### 1.2 Quotients, connected refinements and coarsenings

Prove:

- a continuous surjection `f : X → WithLowerSet P` onto a finite poset is a quotient map iff it
  *realizes covers*: for every cover `s ⋖ t` in `P`, `closure (f⁻¹ {s})` meets `f⁻¹ {t}`
  (Dorn–Douglas, Lemma C.1.35);
- finite connected stratifications of `X` correspond, up to a unique isomorphism of index posets,
  to quotient maps from `X` onto finite posets whose fibres are connected (Dorn–Douglas,
  Lemma C.1.40);
- **connected refinement.** For a continuous `f : X → WithLowerSet P` onto a finite poset whose
  fibres have finitely many connected components, the partition of `X` into the components of the
  fibres is a stratification, with a monotone map of fundamental posets to `P` through which `f`
  factors; it is the coarsest such: every stratification `τ′` through whose characteristic map `f`
  factors by a monotone map has its parts contained in these components, so that the
  characteristic map of the refinement is `k ∘ τ′` for a unique monotone `k` (Dorn–Douglas,
  Construction C.1.45 and Lemma C.1.46(1));
- **coarsenings.** For a stratification with fundamental poset `P`, a monotone surjection
  `h : P → Q` defines a stratification with characteristic map `h ∘ σ` iff each fibre of `h` is
  connected in the graph of the relation `→` restricted to it and every cover `q ⋖ q′` of `Q` has
  `p ≤ p′` in `P` with `h p = q` and `h p′ = q′` (Dorn–Douglas, Remark C.1.36 and
  Lemma C.2.12); coarsenings compose (Dorn–Douglas, Observation C.1.41), and the
  coarsening is functorial in `h`.

*Needs:* §1.1; Mathlib `Topology.IsQuotientMap`, `connectedComponentIn`, `IsConnected.union`.

**Checks.**

- The map `[0, 1] → {g < p}` sending `(0, 1)` to `g` and `{0, 1}` to `p` has fibres with one and
  two components; its connected refinement has fundamental poset `{g} < {p₀, p₁}`, the face poset
  dual of the interval with two endpoints.
- The constant map of a circle to a point is a stratification with one stratum; the map of the
  circle onto `{g < p}` with `p` a single point is a stratification with fundamental poset
  `g < p`.

## Layer 2: realization and local geometry

### 2.1 Stratified realizations and regular cells

For a finite poset `P`, the **stratified realization** of `P` is
`λ_P : |Δ(P)| → WithLowerSet P`, sending a point to the least element of its support, its least
vertex in the sense of GeometricTopology §11.1b. The fibre over `p` is the dual cell of `p` there,
the points of the open vertex star of `p` supported in `P_≥p` (Dorn–Douglas, Construction C.1.52).
By GeometricTopology §11.1b the dual cells partition `|Δ(P)|`, the cell of `p` contains the vertex
`p`, the union of the cells over a lower set is open, and the closure of the cell of `p` is the
realization of the full subcomplex on `P_≥p`; so `λ_P` is continuous and surjective, and
`closure (λ_P⁻¹ {s})` meets `λ_P⁻¹ {t}` iff `s ≤ t`. By the same section, for a monotone
`g : P → Q` the realization `|Δ(g)|` of `TauCeti.AbstractSimplicialComplex.orderComplexMap g` sends
the least vertex of a point to `g` of its least vertex, that is `λ_Q ∘ |Δ(g)| = g ∘ λ_P`; with Tau
Ceti's `TauCeti.AbstractSimplicialComplex.orderComplexMap_id`,
`TauCeti.AbstractSimplicialComplex.orderComplexMap_comp`,
`PreAbstractSimplicialComplex.SimplicialMap.realizationMap_id` and
`PreAbstractSimplicialComplex.SimplicialMap.realizationMap_comp` this makes the stratified
realization functorial in monotone maps (Dorn–Douglas, Construction C.2.14). Prove:

- every fibre of `λ_P` is connected, each point of the fibre over `p` being joined to the vertex `p`
  by a segment inside the fibre; with the closure relation above and §1.2, `λ_P` is a quotient map
  and a finite connected stratification whose fundamental poset is `P` by the identity
  (Dorn–Douglas, Construction C.1.52 and Observation C.2.16);
- **conicality.** Every point of the fibre over `p` has an open neighbourhood homeomorphic, as a
  stratified space, to the product of the open cone on `|Δ(P_>p)|`, unstratified, with the open cone
  on `|Δ(P_<p)|`, stratified by its cone point and the stratified realization of `P_<p`; the
  homeomorphism is the identification of the open star of `p` with the open cone on the join
  `Δ(P_<p) ∗ Δ(P_>p)` and the product decomposition of the cone on a join. The two open cones are
  the open stars of `p` in `|Δ(P_≥p)|` and in `|Δ(P_≤p)|` (Dorn–Douglas, Proposition C.3.8,
  there for locally finite posets);
- a *constructible subset* is a union of strata; a constructible subset is open iff its index set
  is a lower set, and the stratified realization restricts to it;
- **regular cells.** For a finite regular CW complex with face poset `F`, the open cells form a
  stratification with fundamental poset `Fᵒᵈ` and the frontier condition, and the reconstruction
  homeomorphism of RegularCellComplexes §2.1, `|Δ(F)| ≃ₜ X`, is an isomorphism of stratified spaces
  from the stratified realization of `Fᵒᵈ` (since `Δ(Fᵒᵈ) = Δ(F)`, with least and greatest
  support elements exchanged) to the open-cell stratification (Dorn–Douglas, Proposition 1.3.15(3),
  whose proof refers to Björner 1984, §3);
- for a finite abstract simplicial complex, the open simplices of its realization are connected
  and, by AlgebraicTopologyPartII §16.1a, satisfy the frontier condition with incidence order the
  strict face order; by the frontier bullet of §1.1 they form a stratification with the frontier
  condition whose fundamental poset is the order dual of the face poset.

*Needs:* §§1.1–1.2; RegularCellComplexes §2.1; AlgebraicTopologyPartII §16.1a; Tau Ceti
`TauCeti.AbstractSimplicialComplex.orderComplex`,
`TauCeti.AbstractSimplicialComplex.orderComplexMap`,
`TauCeti.AbstractSimplicialComplex.orderComplexMap_id`,
`TauCeti.AbstractSimplicialComplex.orderComplexMap_comp`,
`PreAbstractSimplicialComplex.SimplicialMap.realizationMap`,
`PreAbstractSimplicialComplex.SimplicialMap.realizationMap_id`,
`PreAbstractSimplicialComplex.SimplicialMap.realizationMap_comp`,
`AbstractSimplicialComplex.openStarRealization`,
`AbstractSimplicialComplex.puncturedClosedStarHomeomorph`, `AbstractSimplicialComplex.starToCone`,
`PreAbstractSimplicialComplex.closedStarJoinHomeomorph`; GeometricTopology §§11.1 and 11.1b.

**Checks.**

- For `P = [1]` the stratified realization is the closed interval with strata `[0, 1)` and the
  endpoint `{1}`. For the cospan `a → p ← b` it is the closed interval `[a, b]` with strata
  `[a, p)`, `{p}` and `(p, b]`: it has the fundamental poset of the cut interval of §1.1 and is not
  homeomorphic to it, being compact, so a stratification is not determined by its fundamental poset.
- *Triangle.* For the closed `2`-simplex with its seven open faces the fundamental poset is the
  dual of the poset of nonempty subsets of a three-element set, and the stratification is isomorphic
  to the stratified realization of that poset.
- *Bigon.* The `2`-disk with two vertices, two edges and one `2`-cell has fundamental poset with the
  `2`-cell below both edges and each edge below both vertices; the two edges are distinguished
  strata with the same incidences.

### 2.2 Stratified maps, mapping spaces and bundles

A **stratified map** from `(X, σ)` to `(Y, τ)` is a continuous map `f` with a monotone map `φ` of
fundamental posets such that `τ ∘ f = φ ∘ σ` (Dorn–Douglas, Definition C.2.1). Prove:

- stratified maps over a fixed `φ` form a subspace `C_φ(X, Y)` of `C(X, Y)` with the compact-open
  topology (compare Dorn–Douglas, Notation C.2.17, where hom-spaces are topologized in
  compactly generated spaces); for `X`, `Y` locally compact Hausdorff,
  composition and evaluation are continuous, and for a locally compact Hausdorff `Z`, currying is
  a homeomorphism from the continuous maps `F : Z × X → Y` with `τ ∘ F = φ ∘ σ ∘ pr₂` onto
  `C(Z, C_φ(X, Y))` (Dorn–Douglas, Construction C.2.23);
- a **stratumwise locally trivial bundle** is a stratified map `p : E → B` over a monotone map of
  fundamental posets such that for every stratum `B_b` the restriction of `p` to `p⁻¹(B_b)` is
  locally trivial: every point of `B_b` has a neighbourhood `W` in `B_b` and a stratified space `F`
  with a homeomorphism `p⁻¹(W) ≃ₜ W × F` over `W` carrying the connected components of the traces
  `E_e ∩ p⁻¹(W)` of the strata of `E` onto the products of the connected components of `W` with the
  strata of `F` (Dorn–Douglas, Definition C.2.24, with the restricted stratification of Definition
  C.2.7);
- for such a bundle `p` and a stratified map `G : B′ → B`, the pullback `E ×_B B′` is partitioned
  into the connected components of the sets `E_e ×_B B′_b′` (Dorn–Douglas, Definition C.2.26). When
  the strata of `B` or those of `B′` are locally connected, these components are finitely many,
  since for a clopen subset `C` of `E_e ×_B B′_b′` the number of components of the fibre of
  `E_e ×_B B′_b′` over `y ∈ B′_b′` that lie in `C` is locally constant, hence constant, on the
  connected stratum `B′_b′`, so that `E_e ×_B B′_b′` has at most as many components as one of these
  fibres; they form the connected refinement (§1.2) of the map from `E ×_B B′` onto its image in the
  product poset `P_E × P_B′`. The projection to `B′` is then stratumwise locally trivial with the
  fibres of `p` (Dorn–Douglas, Observation C.2.28). Without the hypothesis on the strata there can
  be infinitely many components;
- **conical charts.** The stratified spaces of finite regular cell complexes, of finite products of
  them and of their constructible subsets are conical at every point: the charts are those of
  §2.1, transported along the homeomorphisms of that section, and on a constructible subset their
  traces, whose links are the constructible subsets of the links over the strata it contains
  (Dorn–Douglas, Observation C.3.5, Proposition C.3.25 and Observation C.3.26, where the open-cell
  stratifications and their constructible substratifications are the cellular stratifications,
  Definition C.3.20).

*Needs:* §§1.2 and 2.1; Mathlib `ContinuousMap`, `ContinuousMap.curry`,
`ContinuousMap.continuous_comp'`, `ContinuousEval`, `FiberBundle`, `Trivialization`.

**Checks.**

- For `X = Y = [1]` stratified as in §2.1, `C_id(X, Y)` is the space of continuous self-maps of the
  interval fixing `1` and mapping `[0, 1)` into itself; it is contractible, by the straight-line
  homotopy to the identity.
- The projection of the triangle `{0 ≤ y ≤ x ≤ 1}` onto the first coordinate, both with a single
  stratum, is stratified and not stratumwise locally trivial: the fibre over `0` is a point and the
  other fibres are intervals. With the base stratified by `(0, 1]` and `{0}`, and the triangle by
  the preimages of these strata, it is stratumwise locally trivial.
- The connected double cover of the circle, both circles with one stratum, is stratumwise locally
  trivial with fibre two points: over an arc the trace of the total space has two components, one
  over each point of the fibre.
- *Infinite pullback.* Let `T ⊂ ℝ²` be the closed topologist's sine curve, the graph `Γ` of
  `sin(1/x)` over `(0, 1]` with the segment `J = {0} × [−1, 1]`. The identity from `T` stratified
  by `Γ` and `J` to `T` with one stratum is stratumwise locally trivial with fibre a point, since
  each component of the trace on `T` of a small ball lies in `Γ` or in `J`. Let `B′ ⊂ ℝ³` be the
  union of `T × {0}` and the graphs `Γ_k = {(x, sin(1/x), x/k) : 0 < x ≤ 1}` for `k ≥ 1`, compact
  and connected, with one stratum, mapped to `T` by forgetting the last coordinate. In the pullback
  the trace of `Γ` has the infinitely many components `Γ × {0}` and `Γ_k`.

## Layer 3: path comparison

### 3.1 Entrance paths and their simplicial set

An **entrance path** of a stratification `X` is a continuous `γ : [0, 1] → X` with `γ` mapping
`[0, 1)` into one stratum `X_s` and `γ(1) ∈ X_t`; then `s ≤ t` (Dorn–Douglas, Definition C.1.5). The
**fundamental simplicial set** `Entr X` has as `n`-simplices the stratified maps from the stratified
`n`-simplex to `X` (over any monotone map `[n] → P`), with simplicial operators given by
precomposition with the realized monotone maps of §2.1 (Dorn–Douglas, Definition C.3.10, the
fundamental ∞-category). Prove:

- `Entr X` is a simplicial set, functorial in stratified maps; its `1`-simplices are, up to the
  parametrization of the stratified `1`-simplex by `[0, 1]`, the entrance paths;
- reading the index of each vertex is a map of simplicial sets `Entr X ⟶ nerve P` (Mathlib
  `CategoryTheory.nerve` of the poset `P` as a category);
- the *exit simplicial set*, defined with the stratified simplices reversed, is the opposite
  simplicial set of `Entr X`, with its map to `nerve Pᵒᵈ` (Lurie, *Higher Algebra*, Definition A.6.2
  and Remark A.6.3, p. 1428);
- for the stratified simplex itself, `Entr [n] ⟶ nerve [n]` has the right lifting property against
  every boundary inclusion `∂Δ[m] ⟶ Δ[m]`: a stratified map on the boundary of the stratified
  `m`-simplex over a monotone `φ : [m] → [n]` extends over the simplex, the strata of `|Δ([n])|`
  being convex.

*Needs:* §§2.1–2.2; Mathlib `SSet`, `CategoryTheory.nerve`, `SimplexCategory`.

**Checks.**

- For the cut interval, the `1`-simplices of `Entr X` from `a` to `p` are the paths leaving `a` and
  ending at the cut point, and there is no `1`-simplex from `p` to `a`.
- *A single noncontractible stratum.* For the circle with one stratum, `Entr S¹ → nerve (point)` is
  not a categorical equivalence: `Entr S¹` is the singular simplicial set of the circle, whose
  homotopy category is the fundamental groupoid, with automorphism group `ℤ` at each point.
- *The stratified simplex.* By the last bullet, `Entr [n] ⟶ nerve [n]` is a trivial fibration, the
  boundary inclusions generating the monomorphisms; as `nerve [n]` is a quasicategory, so is
  `Entr [n]`, and a trivial fibration of quasicategories is a categorical equivalence. This case is
  not one of §3.3: the stratified simplex is not stratified by the open cells of a regular cell
  complex, its strata for `n = 1` being `[0, 1)` and `{1}`.

### 3.2 Regular cell complexes: the homotopy category

Prove that for a finite regular CW complex `X`, stratified by its open cells, and for every
constructible subset `U` of it, the homotopy category of `Entr U` (Mathlib `SSet.hoFunctor`) is
equivalent to the fundamental poset `P_U` of `U` as a category, compatibly with the map to
`nerve P_U`: for points `x ∈ U_s` and `y ∈ U_t` there is an entrance path from `x` to `y` iff
`s ≤ t`, and any two are homotopic through the `2`-simplices of `Entr U`. Route: each stratum of a
stratified simplex maps into the stratum of one of its vertices, so `Entr U` is the full simplicial
subset of `Entr X` on the points of `U`, and by the frontier condition (§2.1) `P_U` is the full
subposet of `P_X` on the strata of `U`; so it suffices to take `U = X`. Then reduce to the open star
of the stratum of `y`, which is the open cone of §2.1 and in which entrance paths contract radially;
every stratum of `X` is an open cell, hence contractible, which gives uniqueness within a stratum.
The statement is the homotopy category of the equivalence of Dorn–Douglas, Observation C.3.31, which
deduces it from Lemma C.3.16 for the stratified realization of the face poset.

*Needs:* §§2.1 and 3.1; RegularCellComplexes §2.1; Mathlib `SSet.hoFunctor`,
`CategoryTheory.nerve`, `CategoryTheory.Equivalence`.

**Checks.**

- For the triangle the homotopy category of `Entr` is equivalent to the dual of the poset of
  nonempty subsets of a three-element set; for the bigon the two edges give two inequivalent
  objects with the same incidences.
- The cut interval of §1.1 is the open constructible subset of the closed interval subdivided at
  its midpoint (three vertices, two edges) over the two edges and the midpoint; its homotopy
  category is equivalent to the cospan `a → p ← b`.

### 3.3 Regular cell complexes: the quasicategory comparison

Prove that for `X` and `U` as in §3.2, `Entr U` is a quasicategory (Mathlib `SSet.Quasicategory`)
and `Entr U ⟶ nerve P_U` is a categorical equivalence of quasicategories
(`SSet.QCat.IsCategoricalEquivalence`; Dorn–Douglas, Lemma C.3.16 and Observation C.3.31; for
simplicial complexes, Lurie, *Higher Algebra*, Theorem A.6.10, p. 1435, in the exit convention).
Route: as in §3.2 it suffices to take `U = X`, since a full simplicial subset of a quasicategory is
a quasicategory with the same mapping spaces, and `nerve P_U` is the full simplicial subset of
`nerve P_X` on the strata of `U`. Fill inner horns through the conical charts of §2.2 (Lurie,
*Higher Algebra*, Theorem A.6.4, p. 1428, in the exit convention); for strata `s ≤ t` prove the
mapping space from a point of `X_s` to a point of `X_t` in `Entr X` contractible, by reduction to
the open star of `t`, which is a cone, and for `s ≰ t` empty; compare the mapping spaces used with
Tau Ceti's model (`TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/*`) explicitly. The
equivalence of homotopy categories of §3.2 does not imply this: the map from the singular
simplicial set of the `2`-sphere, with one stratum, to `Δ[0]` induces an equivalence of homotopy
categories and is not a categorical equivalence.

*Needs:* §§2.2 and 3.2; Tau Ceti `SSet.QCat.IsCategoricalEquivalence`,
`TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/*`; Mathlib `SSet.Quasicategory`,
`CategoryTheory.nerve`.

## Worked examples

- The closed interval subdivided at its midpoint, with three vertices and two edges; the cut
  interval as its open constructible subset over the two edges and the midpoint.
- The closed triangle with its seven open faces, and its open star of a vertex as an open
  constructible subset.
- The circle with one stratum, where the comparisons of §§3.2–3.3 fail.

## Scope and ownership

- This roadmap owns finite connected stratifications of topological spaces, their entrance order,
  characteristic maps and quotient characterization, connected refinements and coarsenings, the
  stratified realization of a finite poset as a stratification and its conical structure, the
  open-cell stratification of finite regular cell complexes, stratified maps and their mapping
  spaces, stratumwise locally trivial bundles, the fundamental simplicial set, and the comparison
  of entrance paths with the fundamental poset for finite regular cell complexes and their
  constructible subsets, both through the homotopy category and as quasicategories.
- AlgebraicTopologyPartII §§16.1a–16.1e own smooth stratifications, Whitney's condition (b), control
  data and Thom's isotopy lemma; ImplicitAtlases §6.1 owns cell-like stratifications. Neither is
  restated here; §2.1 above takes the frontier condition of open simplices from
  AlgebraicTopologyPartII §16.1a.
- GeometricTopology §11.1b owns the least vertex of a point of the realization of an order complex
  and the dual cells: that they partition the realization, that their unions over lower sets are
  open, their closures, and that realized monotone maps send least vertices along the map. §2.1
  above takes these from there and does not restate them; that the realization of monotone maps
  is functorial is already in Tau Ceti (`TauCeti.AbstractSimplicialComplex.orderComplexMap_id`,
  `TauCeti.AbstractSimplicialComplex.orderComplexMap_comp`,
  `PreAbstractSimplicialComplex.SimplicialMap.realizationMap_id`,
  `PreAbstractSimplicialComplex.SimplicialMap.realizationMap_comp`).
- Not treated here: infinite stratifications; exit-path ∞-categories of general conically smooth or
  conical stratifications and the exodromy equivalence with constructible sheaves; homotopy links;
  mesh bundles and framed stratifications; smooth control data; labels in ∞-categories.

## Exact supplier contracts

### From Mathlib

- `Topology.WithLowerSet`, `Topology.WithUpperSet`, `WithUpperSet.toDualHomeomorph`,
  `Topology.IsLowerSet`, `AlexandrovDiscrete` (`Mathlib/Topology/Order/UpperLowerSetTopology.lean`,
  `Mathlib/Topology/AlexandrovDiscrete.lean`): Layer 1.
- `IsConnected`, `connectedComponentIn`, `IsLocallyClosed`, `Topology.IsQuotientMap`, `closure`:
  Layer 1.
- `Topology.CWComplex`, `Topology.RelCWComplex.Finite`, `Topology.RelCWComplex.map`,
  `Topology.RelCWComplex.openCell`, `Topology.RelCWComplex.closedCell`: the finite regular CW
  complexes of §§2.1 and 3.2.
- `ContinuousMap` with the compact-open topology, `ContinuousMap.curry`, `FiberBundle`,
  `Trivialization`: §2.2.
- `SSet`, `CategoryTheory.nerve`, `SimplexCategory`, `SSet.hoFunctor`
  (`Mathlib/AlgebraicTopology/SimplicialSet/HomotopyCat.lean`): §§3.1–3.2.
- `SSet.Quasicategory` (`Mathlib/AlgebraicTopology/Quasicategory/Basic.lean`): §3.3.

### From Tau Ceti

- `TauCeti.FiniteStratification` (`TauCeti/Topology/Stratification/Finite.lean`),
  `TauCeti.IsStratification`, `TauCeti.isStratification_iff_continuous`
  (`TauCeti/Topology/Stratification/CellLike.lean`): §1.1.
- `TauCeti.AbstractSimplicialComplex.orderComplex`,
  `TauCeti.AbstractSimplicialComplex.orderComplexMap`,
  `TauCeti.AbstractSimplicialComplex.orderComplexMap_id`,
  `TauCeti.AbstractSimplicialComplex.orderComplexMap_comp`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex.lean`),
  `PreAbstractSimplicialComplex.SimplicialMap.realizationMap`,
  `PreAbstractSimplicialComplex.SimplicialMap.realizationMap_id`,
  `PreAbstractSimplicialComplex.SimplicialMap.realizationMap_comp`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Map.lean`),
  `AbstractSimplicialComplex.openStarRealization`,
  `AbstractSimplicialComplex.puncturedClosedStarHomeomorph`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Star/Basic.lean`),
  `AbstractSimplicialComplex.starToCone`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Star/Cone.lean`),
  `PreAbstractSimplicialComplex.closedStarJoinHomeomorph`
  (`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Star/Join.lean`): §2.1.
- `SSet.QCat.IsCategoricalEquivalence`
  (`TauCeti/AlgebraicTopology/Quasicategory/CategoricalEquivalence.lean`),
  `TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/*`: §3.3.

### From TauCetiRoadmap.RegularCellComplexes

- §2.1, the homeomorphism from the order complex of the face poset onto a finite regular CW complex
  carrying closed cells to subcomplexes: §§2.1, 3.2.

### From TauCetiRoadmap.GeometricTopology

- §11.1, cones on realizations and the join laws for stars.
- §11.1b, the least vertex of a point of the realization `|Δ(P)|` of the order complex of a finite
  poset and the dual cells: they partition `|Δ(P)|` and the cell of `p` contains the vertex `p`;
  their union over a lower set is open; the closure of the cell of `p` is the realization of the
  full subcomplex on `P_≥p`; the realization of a monotone `g : P → Q` sends the least vertex of
  a point to `g` of its least vertex: §2.1.

### From TauCetiRoadmap.AlgebraicTopologyPartII

- §16.1a, the open simplices of an abstract simplicial complex: they satisfy the frontier
  condition, with incidence order the strict face order: §2.1.

## References

- C. Dorn and C. L. Douglas, *Framed combinatorial topology*, Mathematical Surveys and Monographs,
  American Mathematical Society, 2026, cited by its chapter.section.item numbering
  (arXiv:2112.14700 is an earlier version, numbered differently, in which this appendix is
  Appendix B): Proposition 1.3.15 and Appendix C (stratifications and their
  fundamental posets, characteristic maps, frontier-constructibility, stratified realizations,
  stratified bundles, conicality, fundamental ∞-categories of stratified realizations and of
  cellular stratifications). The book states several of these results for locally finite posets
  and stratifications; this roadmap needs only the finite case.
- J. Lurie, *Higher Algebra* (version of September 2017 on the author's page), Appendix A.6 (exit
  paths of conical stratifications).
- A. Björner, *Posets, regular CW complexes and Bruhat order*, European J. Combin. 5 (1984).
