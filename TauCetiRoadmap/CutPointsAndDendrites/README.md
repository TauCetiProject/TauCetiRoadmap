# Roadmap: cut points, arcs, circles and dendrites

**Summary.** A point of a connected space is a *cut point* when removing it disconnects the space.
Counting such points recognises the simplest one-dimensional spaces. This roadmap proves the two
classical recognition theorems and builds the theory of dendrites on them. A separable, compact,
connected T₁ space with exactly two non-cut points is homeomorphic to the closed unit interval. A
separable, compact, connected T₁ space with more than one point, in which the complement of every
two-point set is disconnected, is homeomorphic to the circle. The Hausdorff property is a conclusion
of both theorems, not a hypothesis.

A *dendrite* is a compact, connected, locally connected, metrizable space that contains no simple
closed curve. In a dendrite two distinct points are the ends of exactly one arc, every connected
subset contains the arc between any two of its points, every intersection of connected subsets is
connected or empty, and the complement of a point has at most `n` components exactly when the point
has arbitrarily small open neighbourhoods whose frontier has at most `n` points. Only countably many
points have order greater than two. The main characterisation says that a compact, connected,
metrizable space is a dendrite if and only if every two distinct points are separated by a third, if
and only if every two connected subsets have a connected or empty intersection, and if and only if
every point is a cut point or an *end point*, that is, a point with arbitrarily small open
neighbourhoods whose frontier has at most one point; local connectedness is a conclusion here.

Two general tools are proved on the way. *Boundary bumping* says that in a compact, connected
Hausdorff space the closure of every component of a proper subset meets the closure of the
complement; a second form replaces compactness and the Hausdorff property by local connectedness.
And every completely metrizable, locally connected space is locally path-connected, so that a
connected one is arcwise connected.

The roadmap takes from ArcwiseConnectedness the characterisation of the unit interval among ordered
spaces and the passage from paths to arcs, and from UnicoherentSpaces the lemma on the complement of
a connected set and the notion of a unicoherent space, to which it adds the dendrites as examples.
Simple closed curves are Tau Ceti's Jordan curves, and the results here apply to them directly.

Layer 0 is separation of points and the separation order. Layer 1 is boundary bumping, irreducible
subcontinua, and two criteria for local connectedness. Layer 2 is cut points and non-cut points.
Layer 3 is the arc, the circle and their monotone images. Layer 4 is arcwise connectedness of
locally connected, completely metrizable spaces. Layer 5 defines dendrites and proves their
structure. Layer 6 is the order of a point and the characterisations of dendrites.

## Conventions

- *Continuum* is used in prose only, for a compact connected space; each statement gives the
  separation axiom or metrizability it uses. A *subcontinuum* is a nonempty closed connected subset,
  and may be a point. No predicate is introduced for either.
- When a point of the space is given, connected and preconnected mean the same; the signatures then
  ask for `PreconnectedSpace`.
- `x` is a *cut point* when `{x}ᶜ` is not preconnected, and a *non-cut point* when
  `IsPreconnected {x}ᶜ`. Both are written out in the statements. The empty set is preconnected, so
  the point of a one-point space is a non-cut point.
- *Separation* is the relation `Set.Separates` of §0.1, a splitting of the complement. It is
  stronger than lying in different components of the complement; the two agree for closed sets in
  locally connected spaces, and not in general.
- "Component" means `connectedComponentIn`. The component of `x` in `s` is empty when `x ∉ s`.
- An *arc* from `x` to `y` is the range of an injective `γ : Path x y`; then `x ≠ y`. A *simple
  closed curve* is a set satisfying Tau Ceti's `TauCeti.IsJordanCurve`. No new predicate is
  introduced for arcs.
- A map is *monotone* when its fibres are preconnected. This has nothing to do with Mathlib's
  `Monotone`.
- A one-point space is a dendrite; the empty space is not.
- The order of a point is defined by frontiers of small neighbourhoods (§6.1), for natural numbers,
  as the relation "order at most `n`". The number of components of the complement is a different
  notion, and equal to it in dendrites by §6.2. An *end point* is a point of order at most `1`, a
  *branch point* one that does not have order at most `2`.

## Layer 0: separation

### 0.1 Sets that separate two points

Define `Set.Separates s p q`, for a set `s` and points `p`, `q` of a topological space: there are
sets `u ∋ p` and `v ∋ q` with `u ∪ v = sᶜ`, neither of which meets the closure of the other. Prove:

- `Set.separates_iff_exists_isClopen`: equivalently, `p` and `q` lie outside `s`, and some clopen
  subset of the subspace `sᶜ` contains `p` and not `q`.
- `Set.Separates.notMem_left`, `Set.Separates.notMem_right`, `Set.Separates.ne`: then `p ∉ s`,
  `q ∉ s` and `p ≠ q`.
- `IsClosed.separates_iff_exists_isOpen`: a closed set `s` separates `p` from `q` if and only if
  `sᶜ` is the union of two disjoint open sets, one containing `p` and the other `q`.
- `Set.Separates.symm`: the relation is symmetric in `p` and `q`.
- `Set.Separates.mono`: if `s` separates `p` from `q`, so does every larger set that contains
  neither.
- `Set.Separates.preimage`: if `f` is continuous and `t` separates `f p` from `f q`, then `f ⁻¹' t`
  separates `p` from `q`. In particular, separation in a space gives separation in every subspace
  that contains the two points.
- `Homeomorph.separates_image_iff`: it is invariant under homeomorphisms.
- `Set.Separates.inter_nonempty`: a preconnected set containing `p` and `q` meets every `s` that
  separates them.
- `not_isPreconnected_compl_iff_exists_separates`: `sᶜ` is not preconnected if and only if `s`
  separates some two points.
- `IsClosed.separates_iff_notMem_connectedComponentIn`: in a locally connected space, a closed set
  `s` separates two points `p`, `q` outside it if and only if `q` is not in the component of `p` in
  `sᶜ`. (That component is open, and so is the union of the others.)

Remark, not a target: by the last statement, for an open set `U` of a locally connected space, a
path `γ` with closed range and points of `U` off that range, Tau Ceti's `Path.SeparatesIn γ U` is
separation by the range within the subspace `U`.

*Needs:* Mathlib `connectedComponentIn`, `IsOpen.connectedComponentIn`,
`isPreconnected_iff_subset_of_disjoint`.

**Checks.**
- In `ℝ` the set `{0}` separates `p` from `q` if and only if `p` and `q` are not zero and have
  opposite signs.
- Without local connectedness the last bullet fails. In the plane let `X` consist of the points
  `(0, 0)`, `(0, 1)` and the segments `{1/n} × [0, 1]` for `n ≥ 1`. The empty set does not separate
  `(0, 0)` from `(0, 1)`, since a relatively clopen set containing one of them contains almost all
  the segments and so the other; but each of the two points is a component of `X`.

### 0.2 The separation order

Let `X` be preconnected and `p`, `q` points of `X`. Let `E` be the set of `p`, `q` and all points
`x` with `Set.Separates {x} p q`. Prove:

- `exists_linearOrder_separates`: `E` has a linear order in which `x < y` if and only if `x = p ≠ y`
  or `{x}` separates `p` from `y`. So `p` is the least element and `q` the greatest.
- `subtype_topology_le_topology_of_lt_iff_separates`: if `X` is moreover a T₁ space, the topology of
  this order is coarser than the subspace topology of `E`.

(Nadler, 6.11–6.13 and 6.15; Hocking–Young, Theorem 2-21.)

Route. For `x ∈ E` other than `p`, `q` choose a splitting `{x}ᶜ = u x ∪ v x` with `p ∈ u x` and
`q ∈ v x`. By UnicoherentSpaces §2.1, `u x ∪ {x}` and `v x ∪ {x}` are preconnected. Let `x ≠ y` be
two such points. If `y ∈ v x`, then `u x ∪ {x}` misses `y` and contains `p`, so it lies in `u y`,
and `x ∈ u y`; if `y ∈ u x`, then likewise `v x ∪ {x} ⊆ v y` and `x ∈ v y`. So exactly one of
`y ∈ v x`, `x ∈ v y` holds, and which one does not depend on the splittings chosen. If `y ∈ v x` and
`z ∈ v y`, then `x ∈ u y`, so `v y ∪ {y}` misses `x`; it contains `q`, so it lies in `v x`, and
`z ∈ v x`. This is the order. It agrees with separation: if `{x}` separates `p` from `y` by a
splitting whose first set contains `q`, moving the second set to the side of `q` in the splitting
`u x`, `v x` gives another splitting for `p` and `q` that has `y` on the side of `q`. And `q` is the
greatest element: for `y ∈ E` other than `p` and `q`, the preconnected set `u y ∪ {y}` contains `p`
and `y` and misses `q`, so `{q}` does not separate `p` from `y`. In a T₁ space `u x` and `v x` are
open, and they cut out the rays of `x` in `E`.

*Needs:* §0.1; UnicoherentSpaces §2.1.

**Checks.**
- In `ℝ` with `p = 0`, `q = 1` the set `E` is `[0, 1]` with its usual order.
- In the circle no point separates two others, and `E = {p, q}`.
- For `p = q` no point separates `p` from `q`, and `E` has one element.

## Layer 1: boundary bumping

### 1.1 Compact connected Hausdorff spaces

Let `X` be compact, preconnected and Hausdorff, and `s ≠ univ`. Prove:

- `closure_connectedComponentIn_inter_closure_compl_nonempty`: for `x ∈ s`, the closure of the
  component of `x` in `s` meets the closure of `sᶜ`.
- `IsClosed.connectedComponentIn_inter_frontier_nonempty`: if `s` is closed, the component itself
  meets `frontier s`.
- `closure_connectedComponentIn_inter_frontier_nonempty`: for `x ∈ s`, the closure of the component
  meets `frontier s`.
- `connectedComponentIn_closure_inter_frontier_nonempty`: for `x ∈ closure s`, the component of `x`
  in `closure s` meets `frontier s`.
- `exists_isClosed_isConnected_ssuperset`: if `k ≠ univ` is a subcontinuum contained in an open set
  `u`, there is a subcontinuum `l` with `k ⊂ l ⊆ u`.

(Kuratowski, §47, III, Theorems 1, 2, 4 and 5; Hocking–Young, Theorem 2-16; Nadler, 5.4–5.7, for
metric spaces.)

Route. Let `c` be the component of `x` in `s` and suppose that `closure c` misses `closure sᶜ`. Then
`closure c ⊆ interior s`, so `closure c = c`. Choose an open `w` with `c ⊆ w` and
`closure w ⊆ interior s`. In the compact Hausdorff space `closure w` the component of `x` is `c`, so
there is a relatively clopen `e` with `c ⊆ e ⊆ w`. It is clopen in `X`, nonempty, and not all of `X`
because `s ≠ univ`: a contradiction. The second statement is a special case, and the third is the
same as the first, because `closure c ⊆ closure s`. In the fourth, if `closure s ≠ univ` apply the
second to `closure s`, whose frontier lies in `frontier s`; otherwise the component is `X`, and
`frontier s = (interior s)ᶜ` is not empty. For the last, choose a point `y` outside `k` and an open
`w` with `k ⊆ w` and `closure w ⊆ u \ {y}`, and take for `l` the component of `closure w` that
contains `k`; it meets the frontier of `closure w`, which `k` does not.

*Needs:* Tau Ceti `TauCeti.exists_isClopen_between_connectedComponent`,
`IsClosed.connectedComponentIn`; Mathlib `connectedComponentIn`, `normal_exists_closure_subset`.

**Checks.**
- `s ≠ univ` is needed: for `s = univ` the closure of the complement is empty.
- The Hausdorff property cannot be weakened to T₁. Let `X` consist of the points of the plane set
  `[0, 1] × {1} ∪ ⋃ₙ {1/n} × [0, 1]`, `n ≥ 1`, and one more point `p`. Put `q = (0, 1)`. Points
  other than `p` and `q` have their neighbourhoods in the plane set. The basic neighbourhoods of `p`
  are `{p}` with the parts of height less than `1/3` of all the segments `{1/n} × [0, 1]`, `n > N`;
  those of `q` are the points `(x, 1)` with `x < 1/(N + 1/2)` with the parts of height greater than
  `1/4` of the same segments. This space is compact, connected and T₁. In the closed set made of
  `p`, `q` and the parts of height at most `1/2` of all the segments, the component of `p` is `{p}`,
  and `p` is an interior point of the set.

### 1.2 Locally connected spaces

Prove `closure_connectedComponentIn_inter_closure_compl_nonempty_of_locallyConnectedSpace`: the
first statement of §1.1 holds in every preconnected, locally connected space, with no compactness
and no separation axiom. (Kuratowski, §49, II, Theorem 19; McDowell–Wilder, Proposition 19.)

This follows from Tau Ceti's `IsPreconnected.exists_mem_inter_closure_connectedComponentIn_sdiff`,
which says that if `u` is preconnected, `u \ t` is open and the component of `x` in `u \ t` is not
all of `u`, then the closure of that component meets `t ∩ u`. If `x ∈ closure sᶜ` there is nothing
to prove. Otherwise take `u = univ` and `t = closure sᶜ`: the component of `x` in `interior s` is
contained in the component of `x` in `s`.

*Needs:* Tau Ceti `IsPreconnected.exists_mem_inter_closure_connectedComponentIn_sdiff`; Mathlib
`connectedComponentIn_mono`.

**Checks.**
- One of compactness and local connectedness is needed, even for locally compact metric spaces. In
  the plane let `X = (0, 1] × {0} ∪ ⋃ₙ {1/n} × [0, 1] ∪ {0} × (1/2, 1]`, `n ≥ 1`. It is connected,
  and open in its closure, hence locally compact. In `s = {(x, y) ∈ X | y > 1/4}` the component of
  `(0, 1)` is `{0} × (1/2, 1]`, which is closed in `X` and misses the closure of `sᶜ`.

### 1.3 Irreducible subcontinua

Prove `exists_minimal_isClosed_isPreconnected`: in a compact Hausdorff space, let `l` be closed and
preconnected and `s ⊆ l`. Among the closed preconnected sets containing `s` there is a minimal one
contained in `l`. (Hocking–Young, Theorem 2-11; Willard, Theorem 28.4.)

Route: Zorn's lemma, with Tau Ceti's theorem that a directed intersection of compact preconnected
sets is preconnected.

*Needs:* Tau Ceti `TauCeti.isPreconnected_iInter_of_directed`; Mathlib `zorn_superset_nonempty`,
`Minimal`.

**Checks.**
- For `s = {a, b}` in the circle, with `a ≠ b`, both arcs from `a` to `b` are minimal: the set is
  not unique.
- For `s = ∅` the minimal set is empty.

### 1.4 Finite frontiers give local connectedness

Prove `locallyConnectedSpace_of_forall_finite_frontier`: a preconnected regular space in which every
point has arbitrarily small open neighbourhoods with finite frontier is locally connected.
(Kuratowski, §51, IV, Theorem 1, for metric spaces; Nadler, 10.16, for metric continua.)

Route. Given a neighbourhood `w` of `x`, choose `v ∋ x` open with finite frontier and
`closure v ⊆ w`, by regularity. If `v = univ` there is nothing to prove. Otherwise let `b` be a
nonempty, relatively clopen subset of `closure v`. If `b` missed `frontier v`, it would be contained
in `v`, hence be open and closed in the whole space, hence be `univ`, and so would `v`. So every
such `b` meets `frontier v`, and `closure v` is not the union of more disjoint nonempty relatively
clopen sets than `frontier v` has points. In a decomposition with the largest number of sets each
set is connected. The one that contains `x` is a connected neighbourhood of `x` inside `w`.

*Needs:* Mathlib `locallyConnectedSpace_iff_connected_subsets`, `isClopen_iff`,
`exists_mem_nhds_isClosed_subset`.

**Checks.**
- The converse fails: the square `[0, 1]²` is locally connected, and a small neighbourhood of a
  point in it has an infinite frontier.
- Connectedness is needed: every point of the subspace `{0} ∪ {1/n | n ≥ 1}` of `ℝ` has arbitrarily
  small neighbourhoods with empty frontier, and the space is not locally connected.

### 1.5 What failure of local connectedness gives

Prove `exists_nontrivial_forall_exists_isConnected_disjoint`: if a compact, preconnected Hausdorff
space is not locally connected, it has a subcontinuum `k` with more than one point such that, for
all open `u` and `v` that meet `k`, some connected set disjoint from `k` meets both `u` and `v`.
(For metric spaces this follows from the existence of a continuum of convergence: Nadler, 5.12.)

Route. There are a point `p` and a closed neighbourhood `f` of `p` such that the component `d` of
`p` in `f` is not a neighbourhood of `p`. So every neighbourhood of `p` contains a point `x ∈ f`
whose component `c x` in `f` is not `d`, hence is disjoint from `d`. Since `f ≠ univ`, each `c x`
meets `frontier f` by §1.1. By compactness of the space of nonempty compact subsets with the
Vietoris topology, the sets `c x` have a cluster point `k` as `x` tends to `p`. It is connected: if
disjoint open sets `a`, `b` covered `k` and both met it, some connected `c x` would lie in `a ∪ b`
and meet both. It contains `p`, since otherwise `p` and `k` would have disjoint open neighbourhoods,
while `x ∈ c x`. It meets `frontier f` and lies in `f`, because these are closed conditions; so
`k ⊆ d`, and `k` has more than one point because `p ∉ frontier f`. If open sets `u`, `v` meet `k`,
they both meet some `c x`.

*Needs:* §1.1; Tau Ceti `IsClosed.connectedComponentIn`; Mathlib
`TopologicalSpace.NonemptyCompacts`, `locallyConnectedSpace_iff_connected_subsets`.

**Checks.**
- In the closure of the graph of `sin (1/x)`, `0 < x ≤ 1`, the segment `{0} × [-1, 1]` is such a
  `k`.

## Layer 2: cut points and non-cut points

### 2.1 Existence of non-cut points

Let `X` be a compact connected T₁ space. Prove:

- `exists_mem_isPreconnected_compl_singleton`: if `{x}ᶜ` is the union of two disjoint open sets `u`
  and `v`, and `u` is not empty, then `u` contains a non-cut point of `X`.
- `exists_ne_isPreconnected_compl_singleton`: if `X` has more than one point, it has two distinct
  non-cut points.
- `IsPreconnected.eq_univ_of_forall_isPreconnected_compl_singleton`: a preconnected set that
  contains all the non-cut points is `univ`.

(Hocking–Young, Theorems 2-18 and 2-19 and Corollary 2-20; Nadler, 6.6 and 6.7.)

Route. Suppose that every `y ∈ u` is a cut point. Call `(y, a)` a *side* when `y ∈ u` and `{y}ᶜ` is
the union of disjoint nonempty open sets `a` and `b` with `x ∈ b`. By UnicoherentSpaces §2.1,
`a ∪ {y}` is preconnected; it misses `x` and meets `u`, so it lies in `u`. It is closed, being the
complement of `b`. Order the sides by `(y', a') < (y, a)` when `a' ∪ {y'} ⊆ a`, and take a maximal
chain. The sets `a ∪ {y}` of the chain are closed and nested, so they have a common point; if the
chain has a least member, choose this point in its set `a`. The chosen point `z` lies in the set `a`
of every member. Let `{z}ᶜ` be the union of disjoint nonempty open sets `r` and `t` with `x ∈ t`.
For each member, `b ∪ {y}` is preconnected, contains `x` and misses `z`, so it lies in `t`; hence
`r ∪ {z} ⊆ a`. So `(z, r)` lies below the whole chain, which was maximal: a contradiction. This does
not use that `v` is nonempty. The second statement follows: if there is a cut point `x`, apply the
first to both sets of a splitting of `{x}ᶜ`, and otherwise take any two points. For the third, let
`x` lie outside the set. It is a cut point, and the set, contained in `{x}ᶜ`, meets both sets of a
splitting of `{x}ᶜ`.

*Needs:* UnicoherentSpaces §2.1; Tau Ceti `IsOpen.not_isPreconnected_iff`; Mathlib `zorn_subset`,
`IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`.

**Checks.**
- The interval `[0, 1]` has exactly the two non-cut points `0` and `1`.
- Compactness is needed: every point of `ℝ` is a cut point, and `[0, 1)` has one non-cut point.
- More than one point is needed for the second statement.

### 2.2 Countably many points cut the space without cutting a subset

Prove `countable_setOf_not_isPreconnected_compl_and_isPreconnected_sdiff`: in a separable,
preconnected T₁ space `X`, for every set `m`, only countably many `x ∈ m` are cut points of `X` for
which `m \ {x}` is preconnected. (Zarankiewicz, Théorème 9, for connected subsets of Euclidean
spaces; Nadler, Exercise 6.29 (d), for connected subsets of separable metric spaces.)

Route. For such an `x` let `{x}ᶜ` be the union of disjoint nonempty open sets `u x` and `v x`, with
`m \ {x} ⊆ v x`. If `x ≠ y` are two such points, `u x ∪ {x}` is preconnected by UnicoherentSpaces
§2.1 and misses `y`, and `x ∈ m \ {y} ⊆ v y`; so `u x ⊆ v y`, and `u x` is disjoint from `u y`.
Disjoint nonempty open sets are countably many in a separable space.

*Needs:* UnicoherentSpaces §2.1; Tau Ceti `IsOpen.not_isPreconnected_iff`; Mathlib
`Set.PairwiseDisjoint.countable_of_isOpen`.

**Checks.**
- Let `X` be a circle with countably many disjoint segments attached to it at different points, and
  `m` the circle. The points of attachment are the points in question.
- Separability is needed. Attach a segment to every point of a circle, with the metric of lengths of
  paths. All the points of the circle cut the space, and none of them cuts the circle.

### 2.3 Disjoint closed cuttings

Prove `exists_isOpen_union_eq_compl_of_uncountable`: in a separable preconnected space let `c i` be
uncountably many pairwise disjoint closed sets, none of which has a preconnected complement. Then
for some `i` there are disjoint open sets `u` and `v` with union `(c i)ᶜ`, each of which meets some
`c j`. (Nadler, Exercise 6.29 (a), for separable metric spaces.)

Route. Suppose not. Then for each `i` there is a splitting of `(c i)ᶜ` into disjoint nonempty open
sets `u i` and `v i` with `c j ⊆ v i` for all `j ≠ i`. For `i ≠ j` the closure of `u i ∩ u j` lies
in `(u i ∪ c i) ∩ (u j ∪ c j)`, which is `u i ∩ u j`. This set is clopen and misses `v i`, which is
not empty, so it is empty. The sets `u i` are then uncountably many disjoint nonempty open sets.

*Needs:* Tau Ceti `IsOpen.not_isPreconnected_iff`; Mathlib `isClopen_iff`,
`Set.PairwiseDisjoint.countable_of_isOpen`.

**Checks.**
- For the one-point sets of `(0, 1)` in `[0, 1]` every index has the property.
- Uncountability is needed. In the union of the segments from the origin of the plane to the points
  `(1/n, 1/n²)`, `n ≥ 1`, take the midpoints of the segments: each midpoint has all the others on
  one side.

## Layer 3: the arc and the circle

### 3.1 The order theorem

Prove `exists_linearOrder_orderTopology_of_forall_isPreconnected_compl_iff`: let `X` be a compact
connected T₁ space and `a`, `b` points such that the non-cut points of `X` are exactly `a` and `b`.
Then the topology of `X` is the order topology of a linear order with least element `a` and greatest
element `b`. (Nadler, 6.10 and 6.16.)

Route. If `x` is neither `a` nor `b`, each side of a splitting of `{x}ᶜ` contains a non-cut point by
§2.1, so `{x}` separates `a` from `b`. So `X` is the set `E` of §0.2 for `a` and `b`, and the order
topology is coarser than the topology of `X`. An order topology is Hausdorff, and a continuous
bijection from a compact space to a Hausdorff space is a homeomorphism.

*Needs:* §§0.1–0.2, §2.1; Mathlib `Continuous.homeoOfEquivCompactToT2`, `OrderTopology`.

**Checks.**
- The T₁ property is needed. On `{0, 1, 2}` with the open sets `∅`, `{0}`, `{2}`, `{0, 2}` and the
  whole set, the non-cut points are exactly `0` and `2`; the space is compact and connected, and not
  Hausdorff.
- The square `[0, 1]²` with the topology of the lexicographic order satisfies the hypotheses, with
  `a = (0, 0)` and `b = (1, 1)`.

### 3.2 The arc

Prove `exists_homeomorph_unitInterval_of_forall_isPreconnected_compl_iff`: if the space of §3.1 is
moreover separable and `a ≠ b`, there is a homeomorphism onto the unit interval that sends `a` to
`0` and `b` to `1`. (Hocking–Young, Theorem 2-27, Nadler, 6.17, and Willard, Theorem 28.13, for
metric spaces.)

Route: §3.1 and ArcwiseConnectedness §1.2 give a homeomorphism. It carries non-cut points to non-cut
points, and those of the interval are its ends, so it sends `{a, b}` to `{0, 1}`; compose with
`unitInterval.symmHomeomorph` if necessary.

*Needs:* §3.1; ArcwiseConnectedness §1.2; Mathlib `isPreconnected_iff_ordConnected`,
`unitInterval.symmHomeomorph`.

**Checks.**
- Separability is needed: the lexicographic square of §3.1 is not separable.
- The converse holds by the first Check of §2.1.

### 3.3 The circle

Prove `nonempty_homeomorph_circle_of_forall_not_isPreconnected_compl_pair`: let `X` be a separable
compact connected T₁ space with more than one point, such that `{x, y}ᶜ` is not preconnected for all
`x ≠ y`. Then `X` is homeomorphic to `Circle`. (Illanes, 5.5; Kuratowski, §47, V, Theorem 2;
Hocking–Young, Theorem 2-28; all for metric spaces.)

Route, following Illanes.

1. `X` has no cut point. Suppose `{x}ᶜ` is the union of disjoint nonempty open sets `u` and `v`.
   Then `u ∪ {x}` and `v ∪ {x}` are compact connected T₁ spaces with more than one point, so by §2.1
   they have non-cut points `p ∈ u` and `q ∈ v`. The sets `(u ∪ {x}) \ {p}` and `(v ∪ {x}) \ {q}`
   are connected and share `x`, so their union `{p, q}ᶜ` is connected: a contradiction.
2. Fix `p ≠ q` and disjoint nonempty open sets `u`, `v` with union `{p, q}ᶜ`. By UnicoherentSpaces
   §2.1 in the connected spaces `{p}ᶜ` and `{q}ᶜ`, the sets `u ∪ {q}` and `u ∪ {p}` are connected.
   So `k = u ∪ {p, q}` is a subcontinuum, `p` and `q` are non-cut points of `k`, and both lie in the
   closure of `u`. The same holds for `l = v ∪ {p, q}`.
3. One of `k`, `l` has no non-cut points other than `p` and `q`: if `x ∈ u` were one of `k` and
   `y ∈ v` one of `l`, then `k \ {x}` and `l \ {y}` would be connected and share `p`, so `{x, y}ᶜ`
   would be connected. Say this is `k`. It is separable, because a dense subset of `X` meets the
   open set `u` in a dense subset of `u`, and `u` is dense in `k`. By §3.2 it is an arc from `p` to
   `q`.
4. If `y ∈ v` were a non-cut point of `l`, take `x ∈ u`. Each of the two components of `k \ {x}`
   contains `p` or `q`, so meets the connected set `l \ {y}`, and `{x, y}ᶜ` would be connected. So
   `l` too is an arc from `p` to `q`.
5. Map `k` and `l` onto the two closed arcs between two points of the circle, the ranges of
   `Circle.path a b` and `Circle.path b a`, so that the maps agree at `p` and `q`. The result is a
   continuous bijection from a compact space onto the circle.

*Needs:* §2.1, §3.2; UnicoherentSpaces §2.1; Tau Ceti `IsOpen.not_isPreconnected_iff`; Mathlib
`Circle.path_injective_of_ne`,
`Circle.range_path_union_range_path`, `Circle.range_path_inter_range_path`,
`ContinuousOn.union_of_isClosed`, `Continuous.homeoOfEquivCompactToT2`,
`isPreconnected_iff_ordConnected`.

**Checks.**
- The hypothesis holds vacuously in a one-point space, which is not a circle.
- The circle satisfies the hypothesis: Mathlib's `Circle.not_isPreconnected_compl_pair`.
- The interval does not: removing its two ends leaves a connected set.
- Separability is needed: identify the two ends of the lexicographic square of §3.1.

### 3.4 Monotone images of the arc and of the circle

Let `Y` be a Hausdorff space with more than one point. Prove:

- `exists_homeomorph_unitInterval_of_isPreconnected_fiber`: if `f : unitInterval → Y` is continuous
  and surjective with preconnected fibres, there is a homeomorphism from `Y` onto the unit interval
  that sends `f 0` to `0` and `f 1` to `1`.
- `nonempty_homeomorph_circle_of_isPreconnected_fiber`: if `f : Circle → Y` is continuous and
  surjective with preconnected fibres, `Y` is homeomorphic to `Circle`.

(Whyburn, Chapter IX, (1.1), for metric spaces.)

Route. `Y` is compact, connected and separable, and `f` is a closed map, so preimages of connected
sets are connected. In the first statement `f 0 ≠ f 1`, since otherwise the fibre of `f 0` is the
whole interval. If `y` is neither `f 0` nor `f 1`, its fibre is a closed interval inside `(0, 1)`,
whose complement is not connected; so `y` is a cut point. The complement of `f 0` is the image of an
interval, so `f 0` is a non-cut point, and so is `f 1`. Apply §3.2. In the second, if `{x, y}ᶜ` is
preconnected with `x ≠ y`, it is not empty, because a connected Hausdorff space does not have
exactly two points; so its preimage, the complement of two disjoint nonempty closed connected
subsets of the circle, is connected. That is false: take `a` in the first set and `b` in the second.
The circle is the union of two closed arcs from `a` to `b` that meet only in `a` and `b`. A
connected set without `a` and `b` misses one of the arcs, which is then a connected subset of the
union of two disjoint closed sets and meets both. Apply §3.3.

*Needs:* §3.2, §3.3; Tau Ceti `IsClosedMap.isConnected_preimage`; Mathlib
`isPreconnected_iff_ordConnected`, `Circle.range_path_union_range_path`,
`Circle.range_path_inter_range_path`.

**Checks.**
- A constant map has connected fibres; its image is a point.
- Connected fibres are needed: the map from the interval to the circle that identifies the two ends
  has a fibre with two points, and its image is not an arc.

## Layer 4: locally connected complete metric spaces

### 4.1 Local path connectedness

Prove `locallyPathConnectedSpace_of_isCompletelyMetrizableSpace`: a completely metrizable, locally
connected space is locally path-connected. (Kuratowski, §50, II, Theorem 1; Hocking–Young, Theorem
3-17, for arcwise connectedness of connected spaces of this kind.)

Route. An open subset of the space is again completely metrizable and locally connected, so it is
enough to join two points `a`, `b` of a connected space of this kind by a path. Fix a complete
metric.

1. *Refinement.* Let `v` be open and connected, `x`, `y ∈ v` and `ε > 0`. The connected open subsets
   of `v` of diameter less than `ε` cover `v`, so a finite chain of them, each meeting the next,
   joins `x` to `y`. Choosing a point in each intersection gives a finite sequence of points from
   `x` to `y` in which any two neighbours lie in a common connected open subset of `v` of diameter
   less than `ε`.
2. *Stages.* Applying this again and again gives partitions `Pₙ` of `[0, 1]` into finitely many
   intervals, each refining the one before, points of the space at the division points, unchanged at
   later stages, and for each interval `i` of `Pₙ`, `n ≥ 1`, a connected open set `vᵢ` of diameter
   less than `2⁻ⁿ` that contains the points at the ends of `i` and the sets belonging to the later
   intervals inside `i`.
3. *Limit.* Let `fₙ` take on each half-open interval `[s, t)` of `Pₙ` the value chosen at `s`, and
   at `1` the value `b`. Then `fₙ` and `fₘ`, for `m ≥ n ≥ 1`, differ by less than `2⁻ⁿ`, so they
   converge uniformly to a function `f` that has the chosen values at the division points and maps
   each interval `i` of `Pₙ` into the closure of `vᵢ`. A point of `[0, 1]` has a neighbourhood
   covered by at most two adjacent closed intervals of `Pₙ`, and the images of these share the value
   at the common end; so `f` is continuous.

*Needs:* Mathlib `TopologicalSpace.IsCompletelyMetrizableSpace`,
`IsOpen.isCompletelyMetrizableSpace`, `locallyConnectedSpace_iff_hasBasis_isOpen_isConnected`; Tau
Ceti `TauCeti.reflTransGen_inter_nonempty_of_isOpen_cover`.

**Checks.**
- Completeness is needed: there is a connected, locally connected subset of the plane with more than
  one point that contains no arc (R. L. Moore; quoted by Hocking–Young, p. 118).
- Local connectedness is needed: the closure of the graph of `sin (1/x)`, `0 < x ≤ 1`, is compact
  and connected and not path-connected.

### 4.2 Arcs

Let `X` be locally connected and completely metrizable, and `x ≠ y`. Prove:

- `exists_injective_path_of_isCompletelyMetrizableSpace`: if `X` is connected, there is an arc from
  `x` to `y`.
- `exists_injective_path_range_eq_univ_of_forall_isClosed`: if `X` is connected and `univ` is the
  only closed preconnected set containing `x` and `y`, then `X` is an arc from `x` to `y`.
- `exists_injective_path_range_subset_of_isOpen`: if `x` and `y` lie in a connected open set `u`,
  there is an arc from `x` to `y` inside `u`.

(Hocking–Young, Theorems 3-15 and 3-17 for the first statement and 3-16 for the third, where 3-15
and 3-16 are for compact `X`; Kuratowski, §50, II, Theorem 6, for the second.) By §4.1 a connected
`X` is path-connected, and ArcwiseConnectedness §4.2 turns paths into arcs. For the second
statement, an arc from `x` to `y` is closed and connected, so it is `univ`. The third is
ArcwiseConnectedness §4.2 for connected open subsets of a locally path-connected Hausdorff space.

*Needs:* §4.1; ArcwiseConnectedness §4.2; Mathlib `pathConnectedSpace_iff_connectedSpace`.

**Checks.**
- The closure of the graph of `sin (1/x)`, `0 < x ≤ 1`, satisfies the hypothesis of the second
  statement for `x = (0, 1)` and `y = (1, sin 1)`, except that it is not locally connected, and it
  is not an arc.

## Layer 5: dendrites

### 5.1 The class

Define the class `DendriteSpace X`: `X` is compact, connected, locally connected and metrizable, and
no subset of `X` satisfies `TauCeti.IsJordanCurve`. Prove:

- `Homeomorph.dendriteSpace`: the property is invariant under homeomorphisms.
- `DendriteSpace.of_subsingleton`, `dendriteSpace_unitInterval`: a one-point space and the unit
  interval are dendrites.
- `DendriteSpace.isCompletelyMetrizableSpace`, `DendriteSpace.locallyPathConnectedSpace`,
  `DendriteSpace.pathConnectedSpace`: instances. So §4.1 and §4.2 apply to dendrites.

(Ważewski, Part C, p. 33; Nadler, 10.1; Kuratowski, §51, VI.)

A compact metrizable space is completely metrizable, as a second countable, locally compact
Hausdorff space. The other two instances follow by §4.1. A simple closed curve in `[0, 1]` would be
an interval `[a, b]` with `a < b`, being compact and connected, and `[a, b]` without `a` and `b` is
connected, which is false for a simple closed curve.

*Needs:* §4.1; Tau Ceti `TauCeti.IsJordanCurve`,
`TauCeti.IsJordanCurve.not_isPreconnected_sdiff_pair`,
`TauCeti.isCompletelyMetrizableSpace_of_weaklyLocallyCompactSpace`; Mathlib
`TopologicalSpace.MetrizableSpace`, `LocallyConnectedSpace`, `Homeomorph.locallyConnectedSpace`,
`pathConnectedSpace_iff_connectedSpace`.

**Checks.**
- A one-point space and the interval `[0, 1]` are dendrites; the empty space and the circle are not.
- The union of the segments from the origin of the plane to the points `(1/n, 1/n²)`, `n ≥ 1`, is a
  dendrite, and the complement of the origin in it has infinitely many components.
- The union of the segments from `(0, 1)` to the points `(1/n, 0)`, `n ≥ 1`, and `(0, 0)` contains
  no simple closed curve, and is not a dendrite, since it is not locally connected.

### 5.2 Arcs are determined by their ends

Prove `range_eq_of_forall_not_isJordanCurve`: in a Hausdorff space that contains no simple closed
curve, two arcs with the same ends are equal as sets. (Ważewski, Part C, §1; Kuratowski, §51, VI,
Corollary 2.)

Route. Let `γ` and `δ` be injective paths from `x` to `y` and let `γ t ∉ range δ`. Let `r < t` be
the last parameter before `t`, and `s > t` the first one after `t`, at which `γ` is in `range δ`.
The part of `γ` from `r` to `s` and the part of `δ` between the points `γ r ≠ γ s` meet exactly in
these two points, so their union is a simple closed curve: a contradiction. So `range γ ⊆ range δ`,
and equality holds by symmetry.

*Needs:* ArcwiseConnectedness §4.1; Tau Ceti `Path.exists_last_mem_of_isClosed`,
`Path.exists_first_mem_of_isClosed`, `TauCeti.isJordanCurve_range_union_range_of_inter_eq_pair`.

**Checks.**
- The circle has two arcs between any two distinct points.
- The statement assumes neither compactness nor local connectedness; it applies to the last example
  of §5.1.

### 5.3 Arcs and separation

Let `X` be a dendrite. Prove:

- `DendriteSpace.range_eq_setOf_separates`: the arc from `x` to `y` consists of `x`, `y` and the
  points `z` for which `{z}` separates `x` from `y`.
- `DendriteSpace.range_subset_of_isPreconnected`: a preconnected set that contains `x` and `y`
  contains the arc from `x` to `y`. So connected subsets of a dendrite are arcwise connected.

(Illanes, 7.5 and 7.6; Nadler, 10.9.)

Route. Let `z` be a point of the arc other than `x` and `y`. If `{z}` does not separate `x` from
`y`, then by §0.1 they lie in one component of the open set `{z}ᶜ`. This component is open, so by
§4.2 it contains an arc from `x` to `y`, which misses `z` and contradicts §5.2. Conversely a point
that separates `x` from `y` lies in every preconnected set containing them, by §0.1. Both statements
follow.

*Needs:* §0.1, §4.2, §§5.1–5.2.

**Checks.**
- In `[0, 1]` the first statement says that the points of `[x, y]` other than the ends are those
  that separate `x` from `y`.
- In the circle no point separates `x` from `y`, and the first statement fails.

### 5.4 Intersections and subspaces

Let `X` be a dendrite. Prove:

- `DendriteSpace.isPreconnected_sInter`: the intersection of any family of preconnected sets is
  preconnected.
- `DendriteSpace.locallyConnectedSpace_subtype`: every preconnected subset is locally connected.
- `DendriteSpace.subtype`: every subcontinuum is a dendrite.
- An instance: a dendrite is a `UnicoherentSpace` in the sense of UnicoherentSpaces §0.1. By the
  third statement so is each of its subcontinua.

(Nadler, 10.6 and 10.10; Illanes, Exercises 7.34 and 7.38.)

Route. By §5.3 two points of the intersection are joined by an arc that lies in every member of the
family. For the second statement let `s` be preconnected and `x ∈ s`. The connected open
neighbourhoods `v` of `x` in `X` form a basis, and each `v ∩ s` is preconnected by the first
statement. A simple closed curve in a subcontinuum is one in `X`.

*Needs:* §4.2, §5.1, §5.3; UnicoherentSpaces §0.1; Mathlib `isPreconnected_of_forall_pair`,
`locallyConnectedSpace_iff_connected_subsets`.

**Checks.**
- The intersection can be empty, so the statement is about preconnected sets.
- In the circle the two closed half-circles meet in two points.
- In `[0, 1]²`, which is a locally connected continuum, the second and third statements fail: the
  square contains the third example of §5.1.

### 5.5 Disjoint connected sets and finite frontiers

Let `X` be a dendrite. Prove:

- `DendriteSpace.subsingleton_closure_inter`: if `s` and `t` are disjoint preconnected sets,
  `closure s ∩ t` has at most one point.
- `DendriteSpace.exists_isOpen_isConnected_finite_frontier`: every point has arbitrarily small
  connected open neighbourhoods with finite frontier.

(Kuratowski, §51, VI, Theorem 4, and Nadler, 10.20, give the second without connectedness of the
neighbourhoods.)

Route. If `a ≠ b` lie in `closure s ∩ t`, then `s ∪ {a, b}` is preconnected, so by §5.3 the arc from
`a` to `b` lies in `(s ∪ {a, b}) ∩ t = {a, b}`: a contradiction, since an arc is infinite. For the
second statement let `w` be an open neighbourhood of `x`. The compact set `wᶜ` is covered by
finitely many connected open sets whose closures `kᵢ` miss `x`. Let `v` be the component of `x` in
the complement of `⋃ᵢ kᵢ`. It is open and contained in `w`, its frontier lies in `⋃ᵢ kᵢ`, and it
meets each `kᵢ` in at most one point by the first statement.

*Needs:* §4.2, §5.3; Tau Ceti `TauCeti.frontier_connectedComponentIn_subset_compl`; Mathlib
`IsPreconnected.subset_closure`, `IsCompact.elim_finite_subcover`.

**Checks.**
- In the circle, a half-circle without its ends and the complementary closed half-circle are
  disjoint, and the closure of the first meets the second in two points.
- The number of points of the frontier is not bounded: at the origin in the second example of §5.1,
  it tends to infinity as the neighbourhoods shrink.

### 5.6 Monotone images of dendrites

Prove `DendriteSpace.of_isPreconnected_fiber`: a Hausdorff space that is the image of a dendrite
under a continuous map with preconnected fibres is a dendrite. (Whyburn, Chapter VIII, (6.21);
Nadler, Exercise 10.52.)

Route. Let `f : X → Y` be the map. `Y` is compact, connected and locally connected. It has a
countable basis, because `f` is a proper surjection, and a compact Hausdorff space with a countable
basis is metrizable. Suppose `Y` contains a simple closed curve `c`, and let `y ≠ z` be points of
`c`. An arc in `X` from a point of the fibre of `y` to a point of the fibre of `z` contains an arc
from some `a` in the first fibre to some `b` in the second that has no other points in these fibres.
Let `p` be a point of it other than `a` and `b`; then `f p` is neither `y` nor `z`. The set
`c \ {f p}` is connected and contains `y` and `z`, so its preimage is connected, by the theorem on
closed maps with connected fibres. The preimage contains `a` and `b` and misses `p`, which
contradicts §5.3.

*Needs:* §4.2, §§5.1–5.3; ArcwiseConnectedness §4.1; Tau Ceti `Path.exists_last_mem_of_isClosed`,
`Path.exists_first_mem_of_isClosed`, `IsClosedMap.isConnected_preimage`,
`IsProperMap.secondCountableTopology`, `TauCeti.locallyConnectedSpace_of_continuous_surjective`,
`TauCeti.IsJordanCurve.isPathConnected_sdiff_singleton`; Mathlib `Continuous.isProperMap`,
`TopologicalSpace.metrizableSpace_of_t3_secondCountable`.

**Checks.**
- Connected fibres are needed: the circle is a continuous image of `[0, 1]`.
- The Hausdorff property of the image is needed: the indiscrete space with two points is an image of
  `[0, 1]` under the map with fibres `{0}` and `(0, 1]`.

## Layer 6: the order of a point, and characterisations of dendrites

### 6.1 The order of a point

Define `HasMengerOrderLE x n`, for a point `x` of a topological space and `n : ℕ`: every
neighbourhood of `x` contains an open set `v ∋ x` whose frontier has at most `n` points. Prove:

- `HasMengerOrderLE.mono`: order at most `m` implies order at most `n` for `m ≤ n`.
- `HasMengerOrderLE.subtype`: if `x ∈ s` has order at most `n` in the space, it has order at most
  `n` in the subspace `s`.
- `IsOpen.hasMengerOrderLE_subtype_iff`: in a regular space, a point of an open subspace has the
  same order in the subspace as in the space.
- `Homeomorph.hasMengerOrderLE_iff`: the order is invariant under homeomorphisms.
- `not_hasMengerOrderLE_zero`: in a preconnected T₁ space with more than one point no point has
  order at most `0`.

(Menger, *Kurventheorie*, pp. 96–99; Kuratowski, §51, I and II.)

For open subspaces `u`, a neighbourhood whose closure in the space lies in `u` has the same frontier
in both.

*Needs:* Mathlib `frontier`, `Set.encard`, `isClopen_iff`, `exists_mem_nhds_isClosed_subset`.

**Checks.**
- In `[0, 1]` the points `0` and `1` have order at most `1`, and the others have order at most `2`
  and not at most `1`.
- Every point of the circle has order at most `2` and not at most `1`, while its complement is
  connected: order and number of complementary components differ in general.
- In the second example of §5.1 the origin has order at most `n` for no `n`, although it has
  arbitrarily small neighbourhoods with finite frontier.
- The point of a one-point space has order at most `0`.

### 6.2 Order and complementary components

Prove:

- `HasMengerOrderLE.enatCard_connectedComponents_le`: in a compact preconnected Hausdorff space, if
  `x` has order at most `n`, then `{x}ᶜ` has at most `n` components.
- `DendriteSpace.hasMengerOrderLE_iff`: in a dendrite the converse holds as well.

So a point of a dendrite has order at most `n` for no `n` if and only if its complement has
infinitely many components. The components are counted as points of `ConnectedComponents` of the
subspace `{x}ᶜ`, by an extended natural number. (Illanes, 7.12; Kuratowski, §51, VI, Theorem 6,
and Nadler, 10.12 and 10.13, for finitely many components.)

Route. By §1.1 the closure of each component of `{x}ᶜ` contains `x`. Given `n + 1` components,
choose a point in each, and let `v ∋ x` be an open set that contains none of the chosen points. Each
of the components meets `v` and is not contained in it, so it meets `frontier v` by Tau Ceti's
`IsPreconnected.inter_frontier_nonempty`, and the frontier has at least `n + 1` points.

For the second statement let `c₁, …, cₘ`, `m ≤ n`, be the components of `{x}ᶜ`, which are open, and
let `w` be an open neighbourhood of `x`. Each `cᵢ ∪ {x}` is closed, so `cᵢ \ w` is compact. Tau
Ceti's `TauCeti.exists_isCompact_isPreconnected_between` gives a compact preconnected set `kᵢ` with
`cᵢ \ w ⊆ kᵢ ⊆ cᵢ`; it applies because `X` is locally path-connected by §4.1. Let `v` be the
component of `x` in the complement of `⋃ᵢ kᵢ`. It is open and contained in `w`, its frontier lies in
`⋃ᵢ kᵢ`, and by §5.5 it has at most one point in each `kᵢ`.

*Needs:* §1.1, §4.1, §5.1, §5.5, §6.1; Tau Ceti
`TauCeti.frontier_connectedComponentIn_subset_compl`, `IsPreconnected.inter_frontier_nonempty`,
`TauCeti.exists_isCompact_isPreconnected_between`,
`ConnectedComponents.carrierIn_eq_connectedComponentIn`, `ConnectedComponents.iUnion_carrierIn`;
Mathlib `ConnectedComponents`, `ENat.card`.

**Checks.**
- For `n = 0` the statement says that the complement of `x` is empty if and only if `x` has order at
  most `0`.
- The circle shows that the second statement fails for locally connected continua in general.

### 6.3 End points and branch points

Let `X` be a dendrite. Prove:

- `DendriteSpace.hasMengerOrderLE_one_iff_isPreconnected`: `x` is an end point if and only if it is
  a non-cut point.
- `DendriteSpace.hasMengerOrderLE_one_iff_forall_path`: `x` is an end point if and only if it is an
  end of every arc that contains it.
- `DendriteSpace.exists_ne_hasMengerOrderLE_one`: if `X` has more than one point, it has two
  distinct end points.
- `DendriteSpace.countable_setOf_not_hasMengerOrderLE_two`: the set of branch points is countable.

(Nadler, Exercise 10.44 and 10.23; Illanes, 7.8 and 7.14; Kuratowski, §51, VI, Theorem 7; Ważewski,
Part G, §47.)

Route. The first statement is §6.2 for `n = 1`, and with §2.1 it gives the third. For the second, if
`x` lies on an arc and is not an end of it, it separates the ends by §5.3; if `x` is a cut point, an
arc between points of different components of `{x}ᶜ` contains `x`. For the last, let `d` be a
countable dense set. If `x` is a branch point, `{x}ᶜ` has at least three components by §6.2, and
they are open; choose a point of `d` in each of three of them. The triple determines `x`: if
`x' ≠ x`, at least two points of the triple lie in components of `{x}ᶜ` that do not contain `x'`;
the closures of these components contain `x` by §1.1, so the union of the two and `{x}` is
connected; it misses `x'`, so the two points lie in one component of `{x'}ᶜ`.

*Needs:* §0.1, §1.1, §2.1, §4.2, §5.3, §§6.1–6.2; Tau Ceti
`TauCeti.preconnectedSpace_iff_subsingleton_connectedComponents`.

**Checks.**
- In `[0, 1]` the end points are `0` and `1`, and there is no branch point.
- The point of a one-point space is an end point.
- A dendrite can have uncountably many end points, so the last statement has no analogue for them.
  (Nadler, 10.39.)

### 6.4 Characterisations among metric continua

Let `X` be compact, connected and metrizable. Prove that each of the following is equivalent to
`DendriteSpace X`:

- `dendriteSpace_iff_forall_exists_separates`: every two distinct points are separated by a third.
- `dendriteSpace_iff_forall_isPreconnected_inter`: the intersection of any two preconnected subsets
  is preconnected.
- `dendriteSpace_iff_forall_not_isPreconnected_or_hasMengerOrderLE_one`: every point is a cut point
  or an end point.

(Whyburn, Chapter V, (1.1); Nadler, 10.2, 10.10 and 10.7; Illanes, 7.7 and 7.9.)

Route. A dendrite has the three properties by §5.3, with an arc from §4.2, by §5.4 and by §6.3. For
the converses, `X` must be shown to be locally connected and to contain no simple closed curve.

1. *Separation.* Let `w` be an open neighbourhood of `p`. For each `y ∉ w` there are a point `z` and
   disjoint open sets `u ∋ p` and `v ∋ y` with union `{z}ᶜ`. Finitely many of the sets `v` cover
   `wᶜ`. The intersection of the corresponding sets `u` is an open neighbourhood of `p` contained in
   `w`, and its frontier consists of points `z` belonging to these finitely many sets. So `X` is
   locally connected by §1.4. A simple closed curve minus a point is connected, so no point
   separates two points of the curve.
2. *Intersections.* If `X` is not locally connected, take `k` from §1.5 and a continuous
   `f : X → [0, 1]` with values `0` and `1` at two points of `k`. For `0 < t < 1` let
   `c t = k ∩ f⁻¹(t)`. These sets are closed, disjoint and not empty, and `k \ c t` is not
   connected. This set is the intersection of `k` with the complement of `c t`, so the complement of
   `c t` is not connected. By §2.3 there are `t` and disjoint open sets `u` and `v` with union
   `(c t)ᶜ`, both of which meet `k`. By §1.5 a connected set disjoint from `k` meets both: a
   contradiction. A simple closed curve is the union of two arcs that meet exactly in their ends.
3. *Cut points and end points.* If `X` is not locally connected, take `k` from §1.5. No point `q` of
   `k` is an end point of `X`: otherwise there is an open `v ∋ q` whose frontier has at most one
   point and whose closure does not contain `k`. Since `k` is connected, it meets `frontier v`, so
   `frontier v` is a point of `k`. By §1.5 a connected set disjoint from `k` meets `v` and the
   complement of its closure, so it meets `frontier v`: a contradiction. So all points of `k` are
   cut points of `X`. They are uncountably many, since a countable subset of a metrizable space is
   totally disconnected, and §2.3 applied to them contradicts §1.5 as before. Suppose now that `X`
   contains a simple closed curve `c`. No point `q` of `c` has order at most `1` in `c`: a small
   open `v ∋ q` in `c` whose frontier is contained in `{z}` would split the connected set `c \ {z}`
   into its nonempty intersections with `v` and with the complement of `closure v`. So by §6.1 none
   is an end point of `X`, and all are cut points of `X`. By §2.2 all but countably many of them are
   cut points of `c`, but `c` is uncountable and has no cut points.

*Needs:* §0.1, §§1.4–1.5, §§2.2–2.3, §4.2, §§5.1–5.4, §6.1, §6.3; Tau Ceti
`IsPreconnected.inter_frontier_nonempty`, `TauCeti.IsJordanCurve.isPathConnected_sdiff_singleton`,
`TauCeti.IsJordanCurve.exists_injective_path_range_union_eq_and_inter_eq_pair`; Mathlib
`exists_continuous_zero_one_of_isClosed`, `IsPreconnected.intermediate_value`,
`Set.Countable.isTotallyDisconnected`.

**Checks.**
- A one-point space satisfies all three conditions.
- The closure of the graph of `sin (1/x)`, `0 < x ≤ 1`, contains no simple closed curve, and two
  points of the segment `{0} × [-1, 1]` are not separated by any point.
- Removing one point from a circle leaves a connected set, and no point of the circle has order at
  most `1`: the circle satisfies none of the three.

### 6.5 Characterisations among locally connected metric continua

Let `X` be compact, connected, locally connected and metrizable. Prove that each of the following is
equivalent to `DendriteSpace X`:

- `dendriteSpace_iff_forall_range_eq`: two arcs with the same ends are equal as sets.
- `dendriteSpace_iff_forall_isClosed_isPreconnected_inter`: the intersection of any two closed
  preconnected sets is preconnected. Prove also that, in any topological space, this condition holds
  if and only if every nonempty closed connected subset is a `UnicoherentSpace`; for two sets that
  meet, apply unicoherence to their union.

(Whyburn, Chapter V, (1.2), for arcs; Nadler, 10.35, for unicoherence; Menger, *Kurventheorie*, p.
306, for both.) A dendrite has these properties by §5.2 and §5.4; a simple closed curve is the union
of two arcs that meet exactly in their ends, and violates both.

*Needs:* §§5.1–5.2, §5.4; UnicoherentSpaces §0.1; Tau Ceti
`TauCeti.IsJordanCurve.exists_injective_path_range_union_eq_and_inter_eq_pair`.

**Checks.**
- Local connectedness is needed in both: the closure of the graph of `sin (1/x)`, `0 < x ≤ 1`, has
  both properties and is not a dendrite.

## Scope and ownership

This roadmap owns the relation `Set.Separates` and the separation order; boundary bumping in compact
connected Hausdorff spaces and in connected, locally connected spaces, irreducible subcontinua, and
the two criteria for local connectedness of §§1.4–1.5; the theorems on cut points and non-cut points
of Layer 2; the characterisations of the arc and the circle by cut points, and their monotone
images; local path connectedness of completely metrizable, locally connected spaces, and arcs in
them and in their connected open subsets; the class `DendriteSpace` with the results of Layer 5; and
the order of a point with the results of Layer 6.

It does not own the following.

- The characterisation of the unit interval among ordered spaces, the passage from paths to arcs,
  and operations on arcs: ArcwiseConnectedness.
- The class `UnicoherentSpace` and theorems about unicoherent spaces: UnicoherentSpaces.
- Jordan curves and their parametrisations: the modules under `TauCeti/Topology/JordanCurve/`.
- Real trees, their segments and their metrics: ContinuumRandomTrees. A dendrite carries no chosen
  metric.

The Hahn–Mazurkiewicz theorem, the theory of dimension, absolute retracts, the fixed point property
of dendrites, universal dendrites, cyclic elements, and trees in compact Hausdorff spaces without
metrizability are not targets, and nothing here uses them.

## Exact supplier contracts

### From Mathlib

`IsPreconnected`, `IsConnected`, `connectedComponentIn`, `ConnectedComponents`,
`LocallyConnectedSpace`, `LocallyPathConnectedSpace`, `IsOpen.connectedComponentIn`,
`isPreconnected_iff_subset_of_disjoint`, `isPreconnected_of_forall_pair`,
`IsPreconnected.subset_closure`, `isClopen_iff`, `exists_mem_nhds_isClosed_subset`,
`locallyConnectedSpace_iff_connected_subsets`,
`locallyConnectedSpace_iff_hasBasis_isOpen_isConnected`, `pathConnectedSpace_iff_connectedSpace`,
`Homeomorph.locallyConnectedSpace`, `normal_exists_closure_subset`,
`exists_continuous_zero_one_of_isClosed`, `IsPreconnected.intermediate_value`,
`Set.Countable.isTotallyDisconnected`, `isPreconnected_iff_ordConnected`,
`Circle.path_injective_of_ne`, `Circle.range_path_union_range_path`,
`Circle.range_path_inter_range_path`, `Circle.not_isPreconnected_compl_pair`, `OrderTopology`,
`Preorder.topology`, `Continuous.homeoOfEquivCompactToT2`, `Continuous.isProperMap`,
`ContinuousOn.union_of_isClosed`, `IsCompact.elim_finite_subcover`,
`IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`,
`Set.PairwiseDisjoint.countable_of_isOpen`, `TopologicalSpace.SeparableSpace`,
`TopologicalSpace.MetrizableSpace`, `TopologicalSpace.IsCompletelyMetrizableSpace`,
`IsOpen.isCompletelyMetrizableSpace`, `TopologicalSpace.metrizableSpace_of_t3_secondCountable`,
`TopologicalSpace.NonemptyCompacts` with its Vietoris topology and compactness, `Path`,
`unitInterval`, `unitInterval.symmHomeomorph`, `connectedComponentIn_mono`, `Circle`, `zorn_subset`,
`zorn_superset_nonempty`, `Minimal`, `frontier`, `Set.encard`, `ENat.card`.

### From Tau Ceti

`TauCeti.Topology.Continuum`: `TauCeti.isPreconnected_iInter_of_directed`.

`TauCeti.Topology.ConnectedComponents`: `TauCeti.exists_isClopen_between_connectedComponent`,
`TauCeti.frontier_connectedComponentIn_subset_compl`, `IsClosed.connectedComponentIn`,
`ConnectedComponents.carrierIn_eq_connectedComponentIn`, `ConnectedComponents.iUnion_carrierIn`,
`TauCeti.preconnectedSpace_iff_subsingleton_connectedComponents`,
`IsPreconnected.exists_mem_inter_closure_connectedComponentIn_sdiff`.

`TauCeti.Topology.Frontier`: `IsPreconnected.inter_frontier_nonempty`.

`TauCeti.Topology.Connected.LocallyPathConnected`:
`TauCeti.exists_isCompact_isPreconnected_between`.

`TauCeti.Topology.Connected.Basic`: `IsOpen.not_isPreconnected_iff`,
`IsClosedMap.isConnected_preimage`,
`TauCeti.reflTransGen_inter_nonempty_of_isOpen_cover`.

`TauCeti.Topology.Maps.Proper.SecondCountable`: `IsProperMap.secondCountableTopology`.

`TauCeti.Topology.LocallyConnected`: `TauCeti.locallyConnectedSpace_of_continuous_surjective`.

`TauCeti.Topology.MetricSpace.Polish.LocallyCompact`:
`TauCeti.isCompletelyMetrizableSpace_of_weaklyLocallyCompactSpace`.

`TauCeti.Topology.Path.Basic`: `Path.exists_last_mem_of_isClosed`,
`Path.exists_first_mem_of_isClosed`.

`TauCeti.Topology.Path.Separation`: `Path.SeparatesIn`, used only in the remark of §0.1.

`TauCeti.Topology.JordanCurve.Basic`, `.Path` and `.Separation`: `TauCeti.IsJordanCurve`,
`TauCeti.isJordanCurve_range_union_range_of_inter_eq_pair`,
`TauCeti.IsJordanCurve.exists_injective_path_range_union_eq_and_inter_eq_pair`,
`TauCeti.IsJordanCurve.isPathConnected_sdiff_singleton`,
`TauCeti.IsJordanCurve.not_isPreconnected_sdiff_pair`.

### From TauCetiRoadmap.ArcwiseConnectedness

§1.2: a nontrivial, compact, connected, separable linear order with its order topology is
homeomorphic to the unit interval. §4.1: subarcs of an arc. §4.2: in a path-connected Hausdorff
space distinct points are the ends of an arc, and in a locally path-connected Hausdorff space so are
distinct points of a connected open set, inside that set.

### From TauCetiRoadmap.UnicoherentSpaces

§0.1: the class `UnicoherentSpace`. §2.1: in a preconnected space, if `c` is preconnected and `cᶜ`
is the union of two sets neither of which meets the closure of the other, then the union of `c` and
either set is preconnected.

## References

- S. B. Nadler, *Continuum Theory: An Introduction*, Dekker, 1992. Chapter V: 5.4–5.7 (§1.1), 5.12
  (§1.5). Chapter VI: 6.6 and 6.7 (§2.1), 6.10 and 6.16 (§3.1), 6.11–6.13 and 6.15 (§0.2), 6.17
  (§3.2), Exercise 6.29 (§§2.2–2.3). Chapter X: 10.1 (§5.1), 10.2, 10.7 and 10.10 (§6.4), 10.6, 10.9
  and 10.10 (§§5.3–5.4), 10.12 and 10.13 (§6.2), 10.16 (§1.4), 10.20 (§5.5), 10.23, 10.39 and
  Exercise 10.44 (§6.3), 10.35 (§6.5), Exercise 10.52 (§5.6). A continuum is metric there unless the
  text says otherwise, and may be a point. The proofs of 10.2, 10.7 and 10.10 go through continua of
  convergence and hereditary local connectedness; §6.4 replaces these by §§1.4–1.5.
- A. Illanes, *Continuum Theory*, Springer, 2025. 5.5 (§3.3); 7.5 and 7.6 (§5.3); Exercises 7.34 and
  7.38 (§5.4); 7.12 (§6.2); 7.7 and 7.9 (§6.4); 7.8 and 7.14 (§6.3), where 7.14 counts the points
  that are tops of simple triods. Continua are metric and have more than one point there.
- K. Kuratowski, *Topology*, Volume II, Academic Press and PWN, 1968. §47, III (§1.1); §47, V,
  Theorem 2 (§3.3), where "more than one point" is not stated and is needed; §49, II, Theorem 19
  (§1.2); §50, II, Theorems 1 and 6 (§§4.1–4.2); §51, I and II (§6.1), IV, Theorem 1 (§1.4), and VI
  (§§5.1–5.2, §5.5, §§6.2–6.3). "Separating point" there is "cut point" here; "cut" has another
  meaning there.
- J. G. Hocking and G. S. Young, *Topology*, Addison-Wesley, 1961. Theorems 2-11 (§1.3), 2-16
  (§1.1), 2-18 and 2-19 with Corollary 2-20 (§2.1), 2-21 (§0.2), 2-27 (§3.2), 2-28 (§3.3), 3-15 to
  3-17 (§§4.1–4.2). Theorem 2-16 needs a proper open set, and 2-28 more than one point.
- G. T. Whyburn, *Analytic Topology*, AMS Colloquium Publications 28, 1942. Chapter V, (1.1) and
  (1.2) (§§6.4–6.5); Chapter VIII, (6.21) (§5.6); Chapter IX, (1.1) (§3.4).
- S. Willard, *General Topology*, Addison-Wesley, 1970. Theorems 28.4 (§1.3) and 28.13 (§3.2).
- K. Menger, *Kurventheorie*, Teubner, 1932; reprinted by Chelsea, 1967. Pp. 96–99 (§6.1), p. 306
  (§6.5).
- T. Ważewski, *Sur les courbes de Jordan ne renfermant aucune courbe simple fermée de Jordan*,
  thesis, Université de Paris; Imprimerie de l'Université, Cracow, 1923. Part C, p. 33 and §1
  (§§5.1–5.2); Part G, §47 (§6.3).
- C. Zarankiewicz, *Sur les points de division dans les ensembles connexes*, Fund. Math. 9 (1927),
  124–171. Théorème 9, p. 140 (§2.2).
- E. L. McDowell and B. E. Wilder, *Boundary bumping in connected topological spaces*, pp. 237–244
  of *Continuum Theory: Proceedings of the Special Session in Honor of Professor Sam B. Nadler,
  Jr.'s 60th Birthday*, edited by A. Illanes, S. Macías and W. Lewis, Lecture Notes in Pure and
  Applied Mathematics 230, Dekker, 2002. Proposition 19, p. 242 (§1.2).
- The books state the theorems of §§3.2–3.3 for metric spaces. The T₁ forms, and the statements of
  §§1.5, 2.2 and 2.3 in the generality given, are proved by the routes above.
- Other Lean developments, independent of this roadmap. `vltanh/lean4-continuum-theory` (Apache
  2.0): boundary bumping for compact Hausdorff spaces, non-cut points for T₁ spaces, the arc theorem
  for separable Hausdorff spaces, local connectedness from finite frontiers for compact Hausdorff
  spaces, §§4.1–4.2 for compact metric spaces, the Hahn–Mazurkiewicz theorem, and parts of the
  theory of dendrites, including the countability of branch points. `google-deepmind/formal-papers`
  (Apache 2.0), `PaperLib/Topology`: boundary bumping, non-cut points, the arc theorem for second
  countable spaces, §4.1 for compact metric spaces, the Hahn–Mazurkiewicz theorem, and dendrites.
  `DRMacIver/topology-by-example` (Apache 2.0): boundary bumping, non-cut points, a subcontinuum
  irreducible between two points (§1.3 for a two-point set), the arc and circle theorems for
  separable Hausdorff spaces, and dendrites, including §5.6 and the equivalence with hereditary
  unicoherence for locally connected metric continua (§6.5).
  `formal-network-science/lean4-menger1927` (Apache 2.0): Menger's paper of 1927 on the order of
  points of a curve, with the theorem on `n` arcs and universal trees.
  `Arthur742Ramos/non-cut-points-lean` and `Arthur742Ramos/boundary-bumping-lean` (Apache 2.0): the
  theorems in their names.
- HOL Light, `Multivariate/metric.ml`: `BOUNDARY_BUMPING_THEOREM`, the first statement of §1.1.
