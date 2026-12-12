# Roadmap: indecomposable continua

**Summary.** A continuum is a nonempty compact connected Hausdorff space. It is decomposable if
it is the union of two closed connected subsets, neither of them the whole space, and
indecomposable otherwise. The arc and the circle are decomposable; Knaster's buckethandle and the
other Knaster continua are classical indecomposable continua. The composant of a point is the
union of the proper closed connected subsets that contain it. This roadmap builds the basic
theory of indecomposable continua through their composants and constructs the Knaster continua as
inverse limits of intervals.

The headline theorems are these.

- *The interior criterion.* A connected space is decomposable exactly when some proper closed
  connected subset has nonempty interior.
- *Composants.* In a continuum with at least two points every composant is dense. In a space
  that is not decomposable, two composants are equal or disjoint.
- *Mazurkiewicz's theorem.* A metrizable indecomposable continuum with at least two points has
  exactly continuum many composants. Consequently a metrizable continuum with at least two
  points is indecomposable exactly when it has three points no two of which lie in a common
  proper closed connected subset.
- *Inverse limits.* The inverse limit of a sequence of continua and continuous maps is a
  continuum, and it is indecomposable when every bonding map is indecomposable: whenever its
  domain is the union of two closed connected sets, one of them is mapped onto the target. Every
  inverse limit of intervals whose bonding maps are Knaster's zigzag maps, each with at least two
  monotone pieces (the buckethandle is the case of the tent map), is an indecomposable continuum
  with at least two points.

The roadmap rests on Mathlib's connected components, Baire category and product topology, and on
Tau Ceti's descriptive set theory: the cardinality count of composants is Tau Ceti's
Kuratowski–Ulam theorem and its Mycielski theorem applied to the relation of lying in a common
composant, and the inverse limit theorem uses Tau Ceti's theorem that a directed intersection of
continua is a continuum. It sits beside the roadmaps on Peano continua and on arcwise
connectedness: the nondegenerate locally connected continua of the first are all decomposable.

Layer 1 proves boundary bumping and the interior criterion. Layer 2 studies composants: density,
disjointness, meagreness and their number. Layer 3 characterises indecomposability by three
points of irreducibility. Layer 4 builds inverse limits and the Knaster continua.

## Conventions

- A continuum is a space that is compact, Hausdorff and connected, written out as the three
  instances `CompactSpace`, `T2Space` and `ConnectedSpace`; Mathlib's `ConnectedSpace` and
  `IsConnected` include nonemptiness, while `IsPreconnected` allows the empty set. The roadmap
  gives the notion of continuum no Lean name. A continuum is nondegenerate if it has two points
  or more (`Nontrivial`).
- Subcontinua are closed connected subsets. In a compact Hausdorff space a subset is closed if
  and only if it is compact, so these are the nonempty compact connected subsets of the
  literature. A subset of a space is used as a space with the subspace topology.
- `IsDecomposable X` (1.2) says that `X` is the union of two closed connected subsets, neither
  equal to `X`. An indecomposable continuum is a continuum `X` with `¬ IsDecomposable X`. The
  one-point continuum is indecomposable: its only nonempty connected subset is the whole space.
  The empty space is not decomposable either, but it is not a continuum.
- `composant p` (2.1) is the union of the closed preconnected subsets that contain `p` and are
  not the whole space. In a T1 space with at least two points `{p}` is such a set, so `p` lies in
  its own composant; in the one-point space every composant is empty. A continuum `X` is
  irreducible between `a` and `b` when no proper subcontinuum contains both, that is, when `b`
  does not lie in `composant a`; the relation is symmetric.
- Metrizable is `TopologicalSpace.MetrizableSpace`. A compact metrizable space is second
  countable, and a compact Hausdorff space is metrizable when it is second countable.
- `inverseLimit f` (4.1), for spaces `X n` (`n ≥ 0`) and maps `f n : X (n + 1) → X n`, is the set
  of sequences `x` in the product `∀ n, X n` with `f n (x (n + 1)) = x n` for every `n ≥ 0`. The
  product carries the product topology and the inverse limit the subspace topology.
- `IsIndecomposableMap f` (4.2), for a map `f : X → Y`, says that whenever `X` is the union of two
  closed connected subsets, the image of one of them is all of `Y`. Taking both subsets equal to
  `X` shows that an indecomposable map out of a connected space is surjective.
- `I` is Mathlib's `unitInterval`, the closed interval `[0, 1]`. `knasterMap p` (4.3) is the map
  `x ↦ 1 − |1 − 2 fract(p x / 2)|` of `I`, packaged into `I` by `Set.projIcc`; its values already
  lie in `[0, 1]`. For `p ≥ 1` it is affine on each `[i/p, (i+1)/p]` with `0 ≤ i < p`, takes the
  value `0` at `i/p` for even `i` and `1` for odd `i`; `knasterMap 1` is the identity and
  `knasterMap 0` is constant `0`. `knasterMap 2` is the tent map `t ↦ 1 − |2t − 1|`, the map
  `tent` of ReLUNetworkExpressivity 5.1 on `[0, 1]`.

## Layer 1: decomposable continua

### 1.1 Boundary bumping

Prove `connectedComponentIn_closure_inter_frontier_nonempty`: let `X` be a continuum and `U` an
open subset other than `X`. For every point `x` of the closure of `U`, the connected component of
`x` in `closure U` meets the frontier of `U` (Bankston, Proposition 30.2; Sturm, Theorem 1.4 for a
variant).

**Checks.**
- For `U = ∅` the statement is vacuous, since `closure ∅` has no points.
- Compactness cannot be dropped. In the plane let `X` be the union of the segment `{0} × [0, 1]`,
  the segments `{1/n} × [0, 2]` for `n ≥ 1` and the segment `(0, 1] × {2}`. It is connected (the
  vertical segments at `1/n` and the top segment form a connected set whose closure contains
  `{0} × [0, 1]`) and Hausdorff, but not compact, since `(0, 2)` is a limit of points of `X`
  outside it. For the open set `U = X ∩ {y < 3/2}`, the closure of `U` in `X` is the union of
  `{0} × [0, 1]` and the segments `{1/n} × [0, 3/2]`; each segment `{1/n} × [0, 3/2]` is open and
  closed in it, so the component of `(0, 0)` is `{0} × [0, 1]`, while the frontier of `U` in `X`
  is the set of points `(1/n, 3/2)`.

Route. Put `F = closure U`, a compact set, and `C = connectedComponentIn F x`, and suppose that
`C` misses `frontier U = F \ U`. Inside the compact Hausdorff space `F`, the component of `x` is
the intersection of the clopen subsets of `F` containing `x` (Mathlib
`connectedComponent_eq_iInter_isClopen`, transported to `F` by `connectedComponentIn_eq_image`).
These clopen sets are closed in `X`, and their intersection misses the compact set `F \ U`, so
finitely many of them already have an intersection `Q` missing `F \ U`
(`IsCompact.elim_finite_subfamily_closed`). Then `Q` is clopen in `F`, contains `x` and lies in
`U`. It is closed in `X`, being closed in the closed set `F`. It is open in `X`: it is the trace
on `F` of an open set `O`, and since `Q ⊆ U ⊆ F` it equals `O ∩ U`. As `X` is connected and `Q`
is nonempty, `Q = X` (`isClopen_iff`), so `U = X`, a contradiction.

*Needs:* Mathlib `connectedComponent_eq_iInter_isClopen`, `connectedComponentIn_eq_image`,
`IsCompact.elim_finite_subfamily_closed`, `IsOpen.frontier_eq`, `isClopen_iff`.

### 1.2 Decomposable spaces and the interior criterion

Define `IsDecomposable X` as in the Conventions. Prove
`isDecomposable_iff_exists_interior_nonempty`: a connected space `X` is decomposable if and only if
some closed connected subset `K` other than `X` has nonempty interior (Bankston, Propositions 29.1
and 29.2, for Hausdorff continua; Sturm, Theorem 1.6). The statement asks for connectedness only.

**Checks.**
- The arc `[0, 1]` is decomposable, as `[0, 1/2] ∪ [1/2, 1]`; so is the circle, as the union of
  its closed upper and lower halves. In both, a proper subarc with two points or more has
  nonempty interior.
- Connectedness cannot be dropped. In the discrete space with three points, `{a}` is a proper
  closed connected subset with nonempty interior, but the space is not decomposable: connected
  subsets are single points, and two of them do not cover three points.

Route. If `X = A ∪ B` with `A` and `B` proper, closed and connected, the complement of `B` is a
nonempty open subset of `A`. Conversely let `K` be proper, closed and connected with nonempty
interior, and `P = X \ K`, a nonempty open set. If `P` is preconnected, `M = closure P` is closed
and connected, it misses the interior of `K` (`closure_compl`), so it is proper, and
`X = K ∪ M`. Otherwise `P` is the union of two disjoint nonempty sets `U` and `V`, each open in
`P` and hence in `X`. Then `K ∪ U = X \ V` is closed and proper. It is connected: if it were the
union of two disjoint nonempty sets `M` and `N`, each closed in `K ∪ U`, with `K ⊆ M` (as `K` is
connected), then `N ⊆ U` is closed in `X` (closed in the closed set `K ∪ U`) and open in `X` (it
is the trace on `K ∪ U` of an open set, and it lies in the open set `U`), contradicting the
connectedness of `X`. The same holds for `K ∪ V`, and `X = (K ∪ U) ∪ (K ∪ V)`.

*Needs:* Mathlib `closure_compl`, `IsPreconnected.closure`, `isClopen_iff`.

### Examples

- The interior criterion is the form in which indecomposability is used below: in a connected
  space that is not decomposable, every proper closed connected subset has empty interior, hence
  is nowhere dense (`IsClosed.isNowhereDense_iff`).
- A nondegenerate locally connected continuum is decomposable: around a point `p` take an open
  set whose closure misses another point; the component of `p` in it is open by local
  connectedness, and its closure is a proper closed connected set with nonempty interior.
- Monotone images. If `f` is a continuous surjection from an indecomposable continuum onto a
  Hausdorff space and every fibre `f⁻¹{y}` is connected, the image is not decomposable: `f` is a
  quotient map (`Topology.IsQuotientMap.of_surjective_continuous`), so the preimages of two
  proper closed connected sets covering the image are proper closed connected sets covering the
  domain (`Topology.IsCoinducing.isConnected_preimage_of_isClosed`). This is the fact stated by
  Darji and Kato (Fact 2.1(6)) for metric continua. Without monotonicity it fails: the first
  coordinate maps the buckethandle of 4.3 onto the decomposable arc.

### Dependencies

1.1 uses Mathlib only. 1.2 uses Mathlib only.

## Layer 2: composants

### 2.1 Composants and their density

Define `composant p` as in the Conventions. Prove `dense_composant_of_nontrivial`: in a continuum
with at least two points, every composant is dense (Sturm, Theorem 1.13; Eberhart, Theorem 1.2).

**Checks.**
- In the one-point continuum the composant of the point is empty, so it is not dense: the
  hypothesis of two points is needed.
- In the arc `[0, 1]`, the composant of `0` is `[0, 1)`, that of `1` is `(0, 1]`, and that of any
  `t` with `0 < t < 1` is the whole arc, as `[0, t] ∪ [t, 1]` shows. All three are dense; the
  composants of `0` and of `1/2` meet without being equal, so disjointness in 2.2 needs its
  hypothesis.
- A wrong variant that also allows `A = X` in the union would give `composant p = X` for every
  `p`, also in the arc; the definition must exclude `X`.

Route. Let `V` be a nonempty open set. If `p ∈ V`, the set `{p}` is closed (`X` is Hausdorff),
preconnected and proper (`X` has two points), so `p ∈ composant p ∩ V`. Otherwise pick `q ∈ V`
and, `X` being regular, an open `W ∋ q` with `closure W ⊆ V`. The open set `U = (closure W)ᶜ`
contains `p` and is not `X`. By 1.1 the component `C` of `p` in `closure U` meets
`frontier U ⊆ closure W ⊆ V`. The set `C` is closed (Tau Ceti `IsClosed.connectedComponentIn`)
and preconnected, contains `p`, and is proper: `closure U` misses `W`, which contains `q`. So `C`
lies in `composant p` and meets `V` (`dense_iff_inter_open`).

*Needs:* 1.1; Mathlib `dense_iff_inter_open`, `exists_mem_nhds_isClosed_subset`,
`isClosed_singleton`, `isPreconnected_singleton`, `isPreconnected_connectedComponentIn`,
`mem_connectedComponentIn`; Tau Ceti `IsClosed.connectedComponentIn`.

### 2.2 Composants of an indecomposable space

Prove `composant_eq_or_disjoint_of_not_isDecomposable`: in any topological space `X` that is not
decomposable, two composants are equal or disjoint (Sturm, Theorem 1.8; Bankston, Exercise 28(6)
asks for it with no separation hypothesis).

**Checks.**
- In the arc the composants of `0` and of `1/2` are `[0, 1)` and `[0, 1]`: they meet and differ,
  as the arc is decomposable.

Route. Suppose `z` lies in `composant p` and in `composant q`, through proper closed preconnected
sets `A ∋ p, z` and `B ∋ q, z`. Their union is closed and preconnected (`IsPreconnected.union`
at `z`), and it is proper, since otherwise `A` and `B` would decompose `X`. For a point `w` of
`composant p`, lying in a proper closed preconnected `C ∋ p`, the set `C ∪ (A ∪ B)` is closed,
preconnected (they share `p`) and proper for the same reason, and it contains `q` and `w`; so
`w ∈ composant q`. By symmetry the two composants are equal.

*Needs:* Mathlib `IsPreconnected.union`.

### 2.3 Composants are meagre

Prove `isMeagre_composant_of_not_isDecomposable`: in a second-countable connected space that is
not decomposable, in particular in a metrizable indecomposable continuum, every composant is
meagre (Sturm, Theorems 1.6 and 1.11, for metric continua).

**Checks.**
- Connectedness cannot be dropped. The discrete space with three points is compact, metrizable
  and not decomposable (see 1.2), and the composant of each point is that point, an open set,
  which is not meagre in this Baire space.
- Neither compactness nor a separation axiom is assumed. The Sierpiński space on `{0, 1}`, with
  open sets `∅`, `{1}` and `{0, 1}`, is connected, second countable and not decomposable (its only
  proper closed set with a point is `{0}`); the composant of `0` is `{0}`, a closed set with empty
  interior, and that of `1` is empty, so both are meagre.

Route. Take a countable basis `𝓑` of nonempty open sets (Mathlib
`TopologicalSpace.exists_countable_basis`). Then `composant p` is the union over `B ∈ 𝓑` of
`connectedComponentIn Bᶜ p`. Indeed, for a proper closed preconnected `A ∋ p` the complement
`Aᶜ` is a nonempty open set, which contains some `B ∈ 𝓑`, so `A ⊆ connectedComponentIn Bᶜ p`
(`IsPreconnected.subset_connectedComponentIn`). Conversely each `connectedComponentIn Bᶜ p` is
closed (Tau Ceti `IsClosed.connectedComponentIn`), preconnected, and misses `B`, so it is proper;
when `p ∉ Bᶜ` it is empty. By 1.2 each of these sets has empty interior, so it is nowhere dense
(`IsClosed.isNowhereDense_iff`), and the countable union is meagre (`isMeagre_iUnion`).

*Needs:* 1.2; Mathlib `TopologicalSpace.exists_countable_basis`,
`IsPreconnected.subset_connectedComponentIn`, `IsClosed.isNowhereDense_iff`,
`IsNowhereDense.isMeagre`, `isMeagre_iUnion`; Tau Ceti `IsClosed.connectedComponentIn`.

### 2.4 Exactly continuum many composants

Prove `mk_range_composant_eq_continuum`: a metrizable indecomposable continuum with at least two
points has exactly `𝔠` composants, that is, the set of its composants has cardinality `𝔠`. The
theorem is Mazurkiewicz's (as stated and attributed by Lipham, p. 2); Bankston's Proposition 28.4
states the weaker count "uncountably many". The route below does not follow Mazurkiewicz's proof.

**Checks.**
- In the one-point continuum the only composant is the empty set, so there is one composant: the
  hypothesis of two points is needed.
- In the discrete space with three points, which is compact, metrizable and not decomposable,
  there are three composants: connectedness is needed.
- For the arc there are three composants, `[0, 1)`, `(0, 1]` and `[0, 1]`, so indecomposability is
  needed.

Route.
1. Fix a compatible metric (`TopologicalSpace.metrizableSpaceMetric`). Then `X` is complete
   (`complete_of_compact`), so completely metrizable (`MetricSpace.toIsCompletelyMetrizableSpace`),
   and second countable. It has no isolated point: an open singleton would be clopen, hence equal
   to `X` by connectedness, against the two points; so `X` is a `PerfectSpace`.
2. The relation `E`, where `x E y` means `y ∈ composant x`, is an equivalence relation: reflexive
   because `{x}` is a proper closed preconnected set, symmetric by the definition, transitive by
   2.2. Moreover `composant x = composant y` exactly when `x E y` (by 2.2 and reflexivity), so
   `x ↦ composant x` induces a bijection from the quotient by `E` onto the set of composants.
3. The graph `G = {(x, y) | y ∈ composant x}` is a countable union of closed subsets of
   `X × X`, hence Borel and so Baire measurable (`MeasurableSet.baireMeasurableSet`, for the Borel
   σ-algebra on `X × X`). With `𝓑` as
   in 2.3, `G` is the union over `B ∈ 𝓑` of the sets `G_B` of pairs `(x, y)` with `x ∈ Bᶜ` and
   `y ∈ connectedComponentIn Bᶜ x`, by the two inclusions shown there. Each `G_B` is closed: on the
   space `F = Bᶜ`, compact as a closed subset (`isCompact_iff_compactSpace`) and Hausdorff, the
   pairs in a common component are the preimage of the diagonal under the continuous map to
   `ConnectedComponents F × ConnectedComponents F`, whose target is Hausdorff
   (`ConnectedComponents.t2`), so they form a closed set (`isClosed_eq`); the inclusion
   `F × F → X × X` is a closed embedding (`Topology.IsClosedEmbedding.subtypeVal`,
   `Topology.IsClosedEmbedding.prodMap`), and Tau Ceti's
   `ConnectedComponents.coe_eq_coe_iff_connectedComponentIn_eq` identifies the image with `G_B`.
4. Each section `{y | (x, y) ∈ G} = composant x` is meagre by 2.3, so `G` is meagre by Tau Ceti's
   Kuratowski–Ulam theorem `BaireMeasurableSet.isMeagre_of_forall_isMeagre_curry_left`.
5. Tau Ceti's `Setoid.hasCantorAntichainOn_univ_of_isMeagre` (a consequence of Mycielski's
   theorem) gives a Cantor antichain for `E`, and
   `Setoid.HasCantorAntichainOn.continuum_le_mk_quotient` gives at least `𝔠` classes, hence at
   least `𝔠` composants by step 2.
6. In the other direction the set of composants is the range of a map on `X`
   (`Cardinal.mk_range_le`), and `#X ≤ 𝔠` for a second-countable T0 space (Tau Ceti
   `TauCeti.mk_le_continuum_of_secondCountableTopology`).

*Needs:* 2.2, 2.3; Mathlib `TopologicalSpace.metrizableSpaceMetric`, `complete_of_compact`,
`MetricSpace.toIsCompletelyMetrizableSpace`, `PerfectSpace.mk`, `isClopen_iff`,
`MeasurableSet.baireMeasurableSet`, `IsClosed.measurableSet`, `MeasurableSet.iUnion`,
`isCompact_iff_compactSpace`, `ConnectedComponents.t2`, `ConnectedComponents.continuous_coe`,
`isClosed_eq`, `Topology.IsClosedEmbedding.subtypeVal`, `Topology.IsClosedEmbedding.prodMap`,
`Cardinal.mk_range_le`, `Cardinal.mk_congr`; Tau Ceti
`ConnectedComponents.coe_eq_coe_iff_connectedComponentIn_eq`,
`BaireMeasurableSet.isMeagre_of_forall_isMeagre_curry_left`,
`Setoid.hasCantorAntichainOn_univ_of_isMeagre`,
`Setoid.HasCantorAntichainOn.continuum_le_mk_quotient`,
`TauCeti.mk_le_continuum_of_secondCountableTopology`.

### Examples

- Every point lies in its own composant once the continuum has two points, so by 2.1 and 2.2 the
  composants of a nondegenerate indecomposable continuum partition it into dense sets; by 2.3 and
  the Baire category theorem none of them is the whole space when the continuum is metrizable.
- Metrizability is needed in 2.4: Bankston (Remark 28.5) records Bellamy's indecomposable
  Hausdorff continua with exactly one and exactly two composants, which are not metrizable.

### Dependencies

2.1 uses 1.1. 2.2 uses the definitions only. 2.3 uses 1.2. 2.4 uses 2.2 and 2.3, and Tau Ceti's
Kuratowski–Ulam and Mycielski theorems.

## Layer 3: irreducibility

### 3.1 Three points of irreducibility

Prove `not_isDecomposable_iff_exists_three`: a metrizable continuum `X` is indecomposable if and
only if it has points `a`, `b`, `c` such that `X` is irreducible between each two of them, that
is, `b` and `c` lie outside `composant a` and `c` lies outside `composant b` (Sturm, Theorem
1.15, with Theorem 1.11 for metric continua; Bankston, Exercises 27(2) and 28(4)). When `X` has two
points or more, such `a`, `b`, `c` are distinct, since each point lies in its own composant; in
the one-point continuum `a = b = c` is allowed and both sides hold.

**Checks.**
- The arc is decomposable and has no such triple: the composant of an interior point is the
  whole arc, and the only pair of points between which the arc is irreducible is `{0, 1}`.
- In Bellamy's indecomposable continua with one or two composants (Bankston, Remark 28.5) there
  is no such triple, since points between which the space is irreducible lie in different
  composants: metrizability is needed for "only if".

Route. If `X` were the union of two proper closed connected sets, two of `a`, `b`, `c` would lie
in one of them, against irreducibility; this direction uses no hypothesis on `X`. Conversely, if
`X` is a single point take `a = b = c`, whose composant is empty. Otherwise 2.4 gives at least
three composants; pick points `a`, `b`, `c` with pairwise different composants. Different
composants are disjoint by 2.2, and each point lies in its own composant, so `b ∉ composant a`,
`c ∉ composant a` and `c ∉ composant b`.

*Needs:* 2.2, 2.4.

### Examples

- Bankston's nested-intersection example of an indecomposable plane continuum (Lecture 27)
  comes with three points between each two of which it is irreducible, as he shows.

### Dependencies

3.1 uses 2.2 and 2.4.

## Layer 4: inverse limits and Knaster continua

### 4.1 The inverse limit of continua

Define `inverseLimit f` as in the Conventions. Prove `isCompact_inverseLimit_and_isConnected`: for
continua `X n` and continuous maps `f n : X (n + 1) → X n`, the inverse limit is compact and
connected, in particular nonempty (Eberhart, Theorem 2.1, for metric continua and continuous
surjections; neither metrizability nor surjectivity is used).

**Checks.**
- With every `X n` the arc and every `f n` the identity, the inverse limit is the set of constant
  sequences, an arc.
- With every `f n` constant at a point `c n` of `X n`, the inverse limit is the single point
  `(c 0, c 1, …)`, a degenerate continuum.

Route. For `m ≥ 0` let `S m` be the set of sequences with `f n (x (n + 1)) = x n` for all
`n < m`. These sets decrease, so they form a directed family, and their intersection is the
inverse limit. Each `S m` is closed (`isClosed_eq`, the `X n` being Hausdorff) in the compact
product (`isCompact_univ_pi`), hence compact. Each `S m` is the image of the connected product
`∀ n, X n` under the continuous map that keeps the coordinates `n ≥ m` and replaces the
coordinate `n < m` by the image of `x m` under the composite `f n ∘ ⋯ ∘ f (m − 1)`; this map fixes
`S m` pointwise, so its image is exactly `S m`, which is nonempty and connected. Tau Ceti's
`TauCeti.isConnected_iInter_of_directed` concludes that the intersection is connected, and it is
compact as a closed subset of the compact product.

*Needs:* Mathlib `isClosed_eq`, `isCompact_univ_pi`, `IsCompact.of_isClosed_subset`,
`IsPreconnected.image`, `isPreconnected_univ_pi`; Tau Ceti
`TauCeti.isConnected_iInter_of_directed`.

### 4.2 Indecomposable bonding maps

Define `IsIndecomposableMap f` as in the Conventions. Prove `not_isDecomposable_inverseLimit`:
if the `X n` are continua and every `f n` is continuous and indecomposable, the inverse limit is
not decomposable; by 4.1 it is then an indecomposable continuum (Eberhart, Theorem 2.3).

**Checks.**
- The identity of the arc is not an indecomposable map (`[0, 1/2]` and `[1/2, 1]` cover the arc
  and neither maps onto it), and the inverse limit of identities of 4.1 is an arc, which is
  decomposable.
- The identity of an indecomposable continuum is an indecomposable map, and the constant
  inverse system on it has inverse limit homeomorphic to it.

Route. Write `L` for the inverse limit and `π n : L → X n` for the projections.
1. Each `f n` is surjective (take both sets equal to `X (n + 1)`), so each `π n` is surjective:
   given `y ∈ X n`, choose preimages upwards and apply the bonding maps downwards.
2. For `A ⊆ L`, `π n '' A = f n '' (π (n + 1) '' A)`. So if `π (n + 1) '' A = X (n + 1)`, then
   `π n '' A = X n`.
3. A closed `A ⊆ L` with `π n '' A = X n` for infinitely many `n`, hence by step 2 for all `n`, is
   all of `L`: a basic neighbourhood of `x ∈ L` restricts finitely many coordinates `k < N`; a
   point `a ∈ A` with `a N = x N` agrees with `x` in all coordinates `k ≤ N`, by the bonding
   relations, so it lies in that neighbourhood, and `x ∈ closure A = A` (Mathlib `nhds_pi`).
4. Let `L = A ∪ B` with `A`, `B` proper, closed and connected. By step 3 there is `n₁` with
   `π n₁ '' A ≠ X n₁`, and by step 2 the same holds for every `n ≥ n₁`; likewise for `B` from some
   `n₂`. With `n = max n₁ n₂`, the sets `π (n + 1) '' A` and `π (n + 1) '' B` are compact (`L` is
   compact by 4.1) and connected, hence closed, and they cover `X (n + 1)` by step 1. By
   indecomposability of `f n` one of `π n '' A`, `π n '' B` is `X n` (step 2), a contradiction.

*Needs:* 4.1; Mathlib `nhds_pi`, `IsCompact.image`, `IsCompact.isClosed`, `IsPreconnected.image`.

### 4.3 Knaster continua

Define `knasterMap p` as in the Conventions. Prove `knaster_inverseLimit`: for a sequence
`p n ≥ 2`, the inverse limit of copies of `I` with bonding maps `knasterMap (p n)` is connected,
has at least two points and is not decomposable; by 4.1 it is a nondegenerate indecomposable
continuum. With `p n = 2` for all `n` this is the buckethandle
(Eberhart, Corollary 2.5; Charatonik, Krupski and Pyrih, Examples in Continuum Theory, §3.2.1
"Knaster continua", where the class is defined and the buckethandle is the case
`f_n(t) = 1 − |2t − 1|`).

**Checks.**
- `knasterMap 2` is `t ↦ 1 − |2t − 1|` on `I`, and `knasterMap 3` is the double buckethandle map,
  equal to `3t`, `2 − 3t` and `3t − 2` on the three thirds of `I`: for `0 ≤ t < 2/3` the number
  `3t/2` lies in `[0, 1)` and is its own fractional part, and for `2/3 ≤ t ≤ 1` the fractional part
  is `3t/2 − 1`.
- The bound `p n ≥ 2` is needed: with every `p n = 1` the bonding maps are identities and the
  inverse limit is an arc, which is decomposable; with every `p n = 0` the inverse limit is the
  single point `(0, 0, …)`.
- The tent map fixes `0` and `2/3`, so the constant sequences at `0` and at `2/3` are two points
  of the buckethandle.

Route. `knasterMap p` is continuous: `t ↦ 1 − |1 − 2t|` is continuous on `[0, 1]` with equal
values `0` at `0` and `1`, so its composite with `Int.fract` is continuous
(`ContinuousOn.comp_fract''`), and `Set.projIcc` is continuous (`continuous_projIcc`). Connectedness
follows from 4.1. Two points: `knasterMap p 0 = 0` gives the zero sequence, and by step 1 of 4.2
some point of the inverse limit has first coordinate `1`. Indecomposability follows from 4.2 once
`knasterMap p` is an indecomposable map for `p ≥ 2`. A closed connected subset of `I` is a closed
interval (`isPreconnected_iff_ordConnected`). If `I = A ∪ B` with `A`, `B` closed intervals, one of
them contains `0` and one contains `1`. If one contains both it is `I`, mapped onto `I`. Otherwise
`A = [0, a]` and `B = [b, 1]` with `b ≤ a`. If `a ≥ 1/p` then `A ⊇ [0, 1/p]`, which `knasterMap p`
maps onto `I` (it is `t ↦ p t` there). If `a < 1/p` then `B ⊇ [1/p, 2/p]`, using `2/p ≤ 1`, which
is mapped onto `I` (it is `t ↦ 2 − p t` there).

*Needs:* 4.1, 4.2; Mathlib `ContinuousOn.comp_fract''`,
`continuous_projIcc`, `isPreconnected_iff_ordConnected`, `intermediate_value_Icc`.

### Examples

- The inverse limit of circles under the squaring map is the dyadic solenoid, also indecomposable
  by 4.2 (Eberhart, Corollary 2.4); the circle is not an interval, so it is not covered by 4.3.
- The Knaster continua are metrizable, as subspaces of a countable product of copies of `I`; by
  2.1 every composant of the buckethandle is dense, and by 2.4 there are `𝔠` of them.

### Dependencies

4.1 uses Tau Ceti's directed intersection theorem. 4.2 uses 4.1. 4.3 uses 4.1 and 4.2.

## Scope and ownership

This roadmap owns the decomposability predicate, composants, sequential inverse limits with
indecomposable bonding maps and the Knaster maps of the interval.

Already in the libraries and not targets: that a directed intersection of continua is a
continuum (Tau Ceti, used in 4.1), and that a sequential inverse limit of nonempty compact
Hausdorff spaces is nonempty (Tau Ceti `TauCeti.exists_forall_map_succ_eq_of_compact_t2`), the
nonemptiness part of 4.1; the Kuratowski–Ulam theorem, Mycielski's theorem and its
Cantor antichains, and the bound `#X ≤ 𝔠` for second-countable T0 spaces (Tau Ceti, used in 2.4);
that the components of a compact Hausdorff space are intersections of clopen sets, and the
connected preimages of closed connected sets under quotient maps with connected fibres (Mathlib,
used in 1.1 and in the Examples of Layer 1).

Related roadmaps. PeanoContinuaAndHahnMazurkiewicz treats the locally connected continua, which are
decomposable when nondegenerate (Examples of Layer 1), and leaves indecomposable continua out.
ArcwiseConnectedness treats arcs and paths and leaves continuum theory out. PlanarTopology states
no continuum theory: it describes continuum theory and wild plane topology as the subject of a
separate future roadmap and lists what such a roadmap would build (Peano continua,
Hahn–Mazurkiewicz, boundary bumping, characterisations of the arc and the circle, decompositions);
of that list only the boundary-bumping lemma is here, as 1.1, and indecomposable continua are not
on it. ReLUNetworkExpressivity defines the tent map on `ℝ` for depth separation of networks; 4.3
uses the same map on `[0, 1]` as a bonding map and does not use that roadmap.

Not treated here: hereditarily indecomposable continua, including the existence of a nondegenerate
one in the plane and the pseudo-arc with Bing's homogeneity and uniqueness theorems, solenoids
beyond the Example of Layer 4, the Lakes of Wada and the plane separation properties of
indecomposable continua, Bellamy's non-metrizable examples, chainability and arc-like continua,
hyperspaces and Whitney maps, and the Todorov–Valov theorem on partitions of metric
indecomposable continua.

What later work each layer is for: Layer 1 is the toolkit (boundary bumping, the interior
criterion) for any argument about subcontinua; Layer 2 supplies composants with their density,
disjointness and number, which are the standard invariants of indecomposable continua; Layer 3 is
the link to irreducible continua; Layer 4 supplies inverse limits of continua and the
indecomposability criterion for bonding maps, used for Knaster continua and for solenoids.

**Prior formalization.** A. F. Ramos, D. B. Hulak and R. J. G. B. de Queiroz have proved several
statements of Layers 1 and 2 in Lean, for compact Hausdorff continua with subcontinua defined as
compact connected sets and indecomposability as a universally quantified predicate; neither
repository has the count of 2.4 or any target of Layers 3 and 4. These proofs are credited here;
the theorems remain targets of this roadmap, stated in its own definitions.

- [indecomposable-continuum-lean](https://github.com/Arthur742Ramos/indecomposable-continuum-lean)
  (Apache-2.0; read at commit a5a85f8), file `Solution.lean`, namespace `IndecomposableContinuum`:
  `indecomposable_iff_empty_interior` and `indecomposable_iff_nowhere_dense`, the interior
  criterion 1.2 for compact Hausdorff connected spaces; `connected_compl_of_proper_subcontinuum`
  and `connected_compl_singleton`, the connectedness of the complement of a proper subcontinuum
  and of a point.
- [Math-Formalization](https://github.com/Arthur742Ramos/Math-Formalization) (Apache-2.0; read at
  commit 713ee0f), folder `topology/composants`, namespace `Composants`: in `Foundations.lean`,
  `dense_composant` (2.1 at the same generality), `composants_eq_or_disjoint` (2.2 for composants
  built from compact connected sets), `isMeagre_composant` (2.3 for compact Hausdorff
  second-countable continua), `uncountably_many_composants` (uncountably many composants, weaker
  than 2.4) and a lemma writing each composant as a countable union of proper subcontinua; in `Boundary.lean`,
  `closed_component_meets_frontier`, boundary bumping for a proper closed subset, which gives 1.1
  when `closure U` is not the whole space (when it is, 1.1 is immediate); in `Alexandroff.lean`,
  `alexandroff_continua`, the Todorov–Valov theorem, not a target here; `Interior.lean` repeats the
  interior criterion of `indecomposable-continuum-lean`.

The atlas-lean collection (facebookresearch/atlas-lean, read at commit f99a5a5dc) has, in
`MathlibExt/Topology/InverseLimit.lean`, inverse limits over a preorder (`InverseLimit.carrier`)
with proofs that they are closed and compact (`InverseLimit.isClosed_carrier`,
`InverseLimit.isCompact_carrier`), the compactness half of 4.1; it has no connectedness statement.

## Exact supplier contracts

### From Mathlib

- `connectedComponent_eq_iInter_isClopen` (`Mathlib.Topology.Separation.Regular`): in a compact
  Hausdorff space the component of a point is the intersection of the clopen sets containing it.
- `connectedComponentIn_eq_image`, `IsPreconnected.subset_connectedComponentIn`,
  `isPreconnected_connectedComponentIn`, `mem_connectedComponentIn`, `IsPreconnected.union`,
  `IsPreconnected.closure`, `IsPreconnected.image`, `isPreconnected_singleton`
  (`Mathlib.Topology.Connected.Basic`); `isClopen_iff` (`Mathlib.Topology.Connected.Clopen`), for a
  preconnected space.
- `ConnectedComponents.t2` (`Mathlib.Topology.Separation.Regular`), for compact Hausdorff spaces;
  `ConnectedComponents.coe_eq_coe`, `ConnectedComponents.continuous_coe`.
- `Topology.IsQuotientMap.of_surjective_continuous` (`Mathlib.Topology.Separation.Hausdorff`), from
  a compact space to a Hausdorff one; `Topology.IsCoinducing.isConnected_preimage_of_isClosed`
  (`Mathlib.Topology.Connected.Clopen`), for maps with connected fibres; both in an Example only.
- `isPreconnected_univ_pi` (`Mathlib.Topology.Connected.Basic`), for a product of preconnected
  sets.
- `IsCompact.elim_finite_subfamily_closed`, `isCompact_univ_pi`, `IsCompact.image`,
  `IsCompact.isClosed`, `IsCompact.of_isClosed_subset`, `isClosed_eq`, `isClosed_singleton`,
  `IsOpen.frontier_eq`, `closure_compl`, `dense_iff_inter_open`, `exists_mem_nhds_isClosed_subset`,
  `nhds_pi`, `Topology.IsClosedEmbedding.subtypeVal`, `Topology.IsClosedEmbedding.prodMap`.
- `TopologicalSpace.exists_countable_basis`, `TopologicalSpace.metrizableSpaceMetric`,
  `complete_of_compact`, `MetricSpace.toIsCompletelyMetrizableSpace`, `PerfectSpace.mk`.
- `IsClosed.isNowhereDense_iff`, `IsNowhereDense.isMeagre`, `isMeagre_iUnion`,
  `MeasurableSet.baireMeasurableSet` (`Mathlib.Topology.Baire.BaireMeasurable`),
  `IsClosed.measurableSet`, `MeasurableSet.iUnion`.
- `Cardinal.mk_range_le`, `Cardinal.mk_congr`.
- `isPreconnected_iff_ordConnected`, `intermediate_value_Icc`
  (`Mathlib.Topology.Order.IntermediateValue`), `continuous_projIcc`,
  `ContinuousOn.comp_fract''` (`Mathlib.Topology.Algebra.Order.Floor`), for a function on `[0, 1]`
  with equal values at `0` and `1`.

### From Tau Ceti

- `TauCeti.isConnected_iInter_of_directed` (`TauCeti.Topology.Continuum`): in a Hausdorff space,
  the intersection of a downward directed family, indexed by a nonempty type, of nonempty compact
  preconnected sets is connected.
- `IsClosed.connectedComponentIn` (`TauCeti.Topology.ConnectedComponents`): a component of a
  closed set is closed.
- `BaireMeasurableSet.isMeagre_of_forall_isMeagre_curry_left`
  (`TauCeti.Topology.Baire.KuratowskiUlam`): a Baire measurable subset of `X × Y`, with `Y` second
  countable, all of whose sections `{y | (x, y) ∈ s}` are meagre is meagre.
- `Setoid.hasCantorAntichainOn_univ_of_isMeagre` (`TauCeti.Topology.Baire.Mycielski`): an
  equivalence relation with meagre graph on a nonempty perfect completely metrizable space has a
  Cantor antichain; `Setoid.HasCantorAntichainOn.continuum_le_mk_quotient`
  (`TauCeti.SetTheory.Descriptive.Antichain`): it then has at least `𝔠` classes.
- `TauCeti.mk_le_continuum_of_secondCountableTopology` (`TauCeti.Topology.Bases`): a
  second-countable T0 space has at most `𝔠` points.

## References

- P. Bankston, *Metric Topology: A First Course*, lecture notes, Marquette University, author's
  page: Lectures 27–30, Propositions 28.4, 29.1, 29.2 and 30.2, Remark 28.5,
  Exercises 27(2), 28(4) and 28(6). https://www.mscsnet.mu.edu/~paul/Paper/4450102text.pdf
- J. J. Charatonik, P. Krupski and P. Pyrih, *Examples in Continuum Theory*, online edition
  (2001), §3.2.1 "Knaster continua". https://karlin.mff.cuni.cz/~pyrih/e/e2001v2/c/ect/node42.html
- U. B. Darji and H. Kato, *Chaos and indecomposability*, arXiv:1504.08341v1, Fact 2.1(6).
- C. Eberhart, *Bucket handles and solenoids*, notes, University of Kentucky (2004): Theorems 1.2,
  2.1 and 2.3, Corollaries 2.4 and 2.5.
  https://www.ms.uky.edu/~carl/communicating_math/Buckets_and_Coils.pdf
- D. Lipham, *Large widely-connected spaces*, arXiv:1611.02303v3, pp. 1–2 (the density and
  disjointness of composants, and Mazurkiewicz's count of composants).
- S. Mazurkiewicz, *Sur les continus indécomposables*, Fund. Math. 10 (1927), 305–310, cited
  through Lipham.
- F. Sturm, *Indecomposable and Chainable Continua*, Master's thesis, Auburn University (2009):
  Theorems 1.4, 1.6, 1.8, 1.11, 1.13 and 1.15.
  https://etd.auburn.edu/bitstream/handle/10415/1827/Sturm-ThesisComplete.pdf
