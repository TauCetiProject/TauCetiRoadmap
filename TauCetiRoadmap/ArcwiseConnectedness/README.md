# Roadmap: arcwise connectedness

**Summary.** An *arc* in a topological space is the image of an injective path; in a Hausdorff
space this is the same as a subspace homeomorphic to the closed unit interval. A path between
two points may cross itself, retrace its steps or even fill a square, and a priori there need be
no arc between its ends. In a Hausdorff space there always is one: the self-intersections of a
path can be cut out. This roadmap proves that fact from first principles and develops what is
needed on the way, which is of independent use: the characterisation of the unit interval as an
ordered set and as a topological space, and the continuous monotone maps of the interval that
collapse a prescribed family of subintervals.

The headline theorems are these. A subset `D` of a linear order is *order-dense* when every
interval `(a, b)` with `a < b` contains an element of `D`.

- *Completion by cuts.* A linear order in which every set has a supremum is the Dedekind
  completion of each of its order-dense subsets. Consequently an order isomorphism between
  order-dense subsets of two such orders extends uniquely to an order isomorphism of the orders.
- *Cantor's characterisation of the interval.* A linear order with more than one element in
  which every set has a supremum and which has a countable order-dense subset is isomorphic as
  an ordered set to `[0, 1]`. Without a least and a greatest element, and with suprema of
  nonempty bounded sets only, it is isomorphic to the real line. A linearly ordered space with
  more than one point that is compact, connected and separable for its order topology is
  homeomorphic to `[0, 1]`.
- *Collapsing intervals.* For every family of pairwise disjoint closed subintervals of `[0, 1]`
  of positive length, other than the family consisting of `[0, 1]` alone, there is a continuous
  nondecreasing map of `[0, 1]` onto itself that is constant on each interval of the family and
  identifies no two points otherwise. The Cantor function is the case of the closures of the
  middle thirds.
- *Paths contain arcs.* If a path in a Hausdorff space joins two distinct points, there is an
  injective path joining the same two points whose image is contained in the image of the given
  path. The same holds in every space in which the image of each path is closed.
- *Arcwise connectedness.* A path-connected Hausdorff space is arcwise connected: any two
  distinct points are the ends of an arc. The same holds inside any set in which the two points
  are joined by a path, and locally in a locally path-connected Hausdorff space: every point has
  arbitrarily small open neighbourhoods any two points of which are joined by an arc inside the
  neighbourhood. A connected open subset of a locally path-connected Hausdorff space is
  arcwise connected.

The roadmap builds on Mathlib's paths (`Path`, `Joined`, `JoinedIn`, `Path.subpath`), on its
Dedekind cuts (`DedekindCut`) and its back-and-forth theorem for countable dense linear orders,
on the continuity of monotone surjections between ordered spaces, and on Zorn's lemma. From Tau
Ceti it takes the elementary calculus of injective paths (reversal, concatenation of two and of
three, the last point of a path in a closed set). It feeds the roadmap on the Poincaré–Bendixson
theorem (PoincareBendixson), where arcs inside local sections of a flow on a surface are closed
up to Jordan curves, and it supplies the arcs between points that the Jordan-curve material of
Tau Ceti (`TauCeti.IsJordanCurve`, arcs as ranges of injective paths) takes as input.

Layer 1 characterises the unit interval and the real line as ordered sets and as spaces.
Layer 2 constructs the collapsing maps. Layer 3 cuts the loops out of a path. Layer 4 completes
the calculus of arcs and proves the arcwise connectedness theorems.

## Conventions

- **Paths.** A path is Mathlib's `Path x y`, a continuous map from `unitInterval` with
  prescribed ends. `Joined x y` and `JoinedIn F x y` are Mathlib's; `PathConnectedSpace`,
  `IsPathConnected` and `LocallyPathConnectedSpace` likewise.
- **Arcs.** No predicate is introduced. An arc from `x` to `y` is given by an injective path:
  `γ : Path x y` with `Function.Injective γ`, and its underlying set is `Set.range γ`. This is
  the vocabulary of Tau Ceti (`TauCeti.isJordanCurve_range_union_range_of_inter_eq_pair`,
  `TauCeti.IsJordanCurve.subsingleton_or_exists_injective_path`, `Path.injective_trans`). 4.1
  proves that a subset `A` of a Hausdorff space is the range of an injective path if and only
  if `Nonempty (A ≃ₜ unitInterval)`, the orientation of Tau Ceti's
  `IsJordanCurve C := Nonempty (C ≃ₜ Circle)`, so statements phrased either way can be
  exchanged.
- **The interval.** `[0, 1]` is `unitInterval`, definitionally `Set.Icc (0 : ℝ) 1`, with its
  order and the subspace topology, which is its order topology
  (`orderTopology_of_ordConnected`).
- **Order density.** For a subset `D` of a linear order `α`, order-density is written out as
  `∀ a b, a < b → ∃ d ∈ D, a < d ∧ d < b`. It says that every interval `(a, b)` with `a < b`
  is met, so in particular that no such interval is empty: a linear order with an order-dense
  subset is densely ordered. It is not the topological `Dense D`, which presupposes a topology,
  although the two agree for the order topology of a nontrivial densely ordered set (Mathlib's
  `dense_iff_exists_between`); on a one-point order the empty set is order-dense and not dense.
  Mathlib has no predicate for it.
- **Suprema.** The primary statements of Layer 1 assume a `LinearOrder` together with the
  hypothesis `∀ s : Set α, ∃ a, IsLUB s a` (for the line: for nonempty sets that are bounded
  above), so that they apply to an order for which no lattice structure has been built. The
  forms with `CompleteLinearOrder` and `ConditionallyCompleteLinearOrder` are corollaries.
- **Separation.** Each statement names the hypothesis it uses. The calculus of injective paths
  in 4.1 holds in every topological space except where it says otherwise. A map
  `f : unitInterval → X` *permits loop deletion* when for all `s < t`: if for every `ε > 0`
  there are `s ≤ s' < t' ≤ t` with `s' − s < ε`, `t − t' < ε` and `f s' = f t'`, then
  `f s = f t`. This is the only property of the target space that Layer 3 uses; it holds for
  every continuous map into a Hausdorff space, and into a space in which the range of every
  path is closed (3.1). It is a hypothesis of two theorems and not a notion the library needs
  a definition for; `Suggested.lean` abbreviates it as `PermitsLoopDeletion`.
- **Degenerate cases.** An injective path has distinct ends, because `γ 0 = γ 1` contradicts
  injectivity; so no arc joins a point to itself, and every statement producing an arc from `x`
  to `y` assumes `x ≠ y`.

## Layer 1: the unit interval as an ordered set

### 1.1 Completion by cuts

Mathlib's `DedekindCut α` is the Dedekind–MacNeille completion of a preorder, a complete lattice
and for a linear order a `CompleteLinearOrder`, with `DedekindCut.principalEmbedding`, and with
`DedekindCut.factorEmbedding f : DedekindCut β ↪o α` for an order embedding `f : β ↪o α` into a
complete lattice, which sends a cut to the supremum of the image of its left side. Prove:

- *Suprema give the structure.* A `LinearOrder α` with `∀ s : Set α, ∃ a, IsLUB s a` carries a
  `CompleteLinearOrder` structure with the same order (Mathlib's `completeLatticeOfSup`
  supplies the lattice, and the order is linear). It has a least and a
  greatest element, the suprema of the empty set and of the whole order.
- *Functoriality.* An order isomorphism `e : α ≃o β` of preorders induces an order isomorphism
  `DedekindCut α ≃o DedekindCut β` that carries `DedekindCut.principal a` to
  `DedekindCut.principal (e a)` (`exists_dedekindCut_orderIso`).
- *A complete order is the completion of an order-dense subset*
  (`surjective_factorEmbedding_subtype`). Let `α` be a `CompleteLinearOrder` and `D ⊆ α`
  order-dense. Then
  `DedekindCut.factorEmbedding (OrderEmbedding.subtype D)` is surjective, hence an order
  isomorphism `DedekindCut D ≃o α` whose composite with `DedekindCut.principal` is the
  inclusion. Route: for `x : α` the set `L = {d ∈ D | d ≤ x}` is the left side of a cut of `D`.
  Its upper bounds in `D` are the `d ≥ x`, since for `d < x` there is `d' ∈ D` with
  `d < d' < x`; the lower bounds in `D` of these are the `d ≤ x`, since for `d > x` there is
  `d' ∈ D` with `x < d' < d`, and when no element of `D` is `≥ x` every element of `D` is
  `≤ x`. The supremum of `L` is `x`: for every `y < x` there is `d ∈ L` with `y < d`.
- *Extension* (`existsUnique_orderIso_extending`). Let `α` and `β` be `CompleteLinearOrder`s,
  `D ⊆ α` and `E ⊆ β` order-dense, and `ι : D ≃o E`. Then there is a unique `F : α ≃o β` with
  `F d = ι d` for all `d ∈ D`. (Compose the isomorphisms of the previous two bullets;
  uniqueness because an order isomorphism preserves suprema and every element is the supremum
  of the elements of `D` below it.)

**Checks.**
- For `α = Set.Icc (0 : ℝ) 1` and `D` the rationals of the open interval `(0, 1)`, the cuts of
  `D` with empty left side and with empty right side correspond to `0` and `1`: the completion
  adds the two ends although `D` has none.
- If `D` contains the least element `⊥` of `α`, no cut of `D` has an empty left side, and the
  cut with left side `{⊥}` corresponds to `⊥`. The statement holds for every order-dense `D`,
  whether or not it contains the ends.
- Order-density is needed: for `α = Set.Icc (0 : ℝ) 1` and `D = {0, 1}`, `DedekindCut D` has two
  elements.
- In the extension statement the ends take care of themselves: if `⊥ ∈ D` then `ι ⊥` is the
  least element of `E`, and order-density of `E` forces it to be the least element of `β`.

*Needs:* Mathlib `DedekindCut`, `DedekindCut.principal`, `DedekindCut.principalEmbedding`,
`DedekindCut.factorEmbedding`, `DedekindCut.factorEmbedding_principal`,
`DedekindCut.principal_sSup_left`, `completeLatticeOfSup`, `CompleteLinearOrder`. (Proved
here.)

### 1.2 Cantor's characterisation

Prove (Cantor, §9, theorem on p. 504, for the order type of the rationals, and §11, theorem on
p. 511, for that of the linear continuum `[0, 1]`; Hocking–Young, Chapter 2, for the arc as an
ordered continuum):

- *The interval* (`nonempty_orderIso_Icc_of_isLUB`). If `α` is a nontrivial `LinearOrder` with
  `∀ s : Set α, ∃ a, IsLUB s a` and `D ⊆ α` is countable and order-dense, there is an order
  isomorphism `α ≃o Set.Icc (0 : ℝ) 1`. The form for a `CompleteLinearOrder` is
  `nonempty_orderIso_Icc`.
- *The line* (`nonempty_orderIso_real_of_isLUB`). If `α` is a nonempty `LinearOrder` with no
  least and no greatest element in which every nonempty set that is bounded above has a least
  upper bound, and `D ⊆ α` is countable and order-dense, there is an order isomorphism
  `α ≃o ℝ`. The form for a `ConditionallyCompleteLinearOrder` is `nonempty_orderIso_real`.
- *Topological forms.* If moreover `α` carries its order topology, the order isomorphisms are
  homeomorphisms (`OrderIso.toHomeomorph`): `nonempty_homeomorph_unitInterval`,
  `nonempty_homeomorph_real`. Under the additional hypothesis `[DenselyOrdered α]` the set `D`
  may be replaced by the hypothesis `TopologicalSpace.SeparableSpace α`, in both topological
  forms, since a countable dense set of a densely ordered space with the order topology is
  order-dense (`Dense.exists_between`).
- *The arc among ordered spaces* (`nonempty_homeomorph_unitInterval_of_compactSpace`). A
  nontrivial linear order with its order topology that is compact, connected and separable is
  homeomorphic to `unitInterval`. Route: every set has a least upper bound, because a nonempty
  set has the same upper bounds as its closure, which is compact
  (`IsCompact.exists_isLUB`), and the empty set has the least element of the compact space as
  its least upper bound. The order is dense, because for `a < b` with nothing between them
  `Set.Iic a = Set.Iio b` would be open, closed, nonempty and proper. Then apply the order
  form `nonempty_orderIso_Icc_of_isLUB` to a countable dense set, which is order-dense, and
  `OrderIso.toHomeomorph`.

Route for the interval. Give `α` the structure of 1.1. Let `D' = D \ {⊥, ⊤}`; it is countable
and still order-dense in `α`, and as a linear order it is nonempty, densely ordered and has no
least and no greatest element. The same holds for the set `E` of rationals of the open interval
`(0, 1)` inside `Set.Icc (0 : ℝ) 1`. Mathlib's `Order.iso_of_countable_dense` gives
`ι : D' ≃o E`, and the extension statement of 1.1 gives `α ≃o Set.Icc (0 : ℝ) 1`.

Route for the line. `WithBot (WithTop α)` is a nontrivial linear order in which every set has a
least upper bound (for a `ConditionallyCompleteLinearOrder` this is Mathlib's
`WithBot.WithTop.completeLinearOrder`), and the image of `D` in it is order-dense, because `α`
has no least and no greatest element. The interval statement gives an order isomorphism onto
`Set.Icc (0 : ℝ) 1`; it carries the two added ends to `0` and `1`, so it restricts to
`α ≃o Set.Ioo (0 : ℝ) 1`, and `Set.Ioo (0 : ℝ) 1 ≃o ℝ` by an affine map followed by Mathlib's
`orderIsoIooNegOneOne`.

**Checks.**
- `Set.Icc (0 : ℝ) 1` itself satisfies the hypotheses with `D` the rationals of `[0, 1]`, and
  `ℝ` those of the line.
- The rationals of `[0, 1]` have a countable order-dense subset and a least and a greatest
  element, but not all suprema; they are countable, so not isomorphic to `[0, 1]`.
- `[0, 1] ∪ [2, 3]` with the order of `ℝ` has all suprema, and a countable subset that meets
  every nonempty open interval, but the interval `(1, 2)` is empty, so no subset is order-dense
  in the sense of the Conventions. A hypothesis asking only that nonempty intervals be met
  would admit this order, which has a pair of adjacent elements and is not isomorphic to
  `[0, 1]`.
- The square `[0, 1] × [0, 1]` with the lexicographic order has all suprema and is densely
  ordered and nontrivial, but the open intervals `((x, 0), (x, 1))` are uncountably many,
  nonempty and pairwise disjoint, so no countable set is order-dense. It is compact and
  connected for its order topology and not separable: separability cannot be dropped from the
  last bullet.
- The half-open interval `[0, 1)` satisfies the hypotheses of neither statement: it has a least
  element and lacks the supremum of the whole set.

*Needs:* 1.1; Mathlib `Order.iso_of_countable_dense`, `OrderIso.toHomeomorph`,
`WithBot.WithTop.completeLinearOrder`, `orderIsoIooNegOneOne`, `Dense.exists_between`,
`IsCompact.exists_isLUB`, `exists_rat_btwn`, `TopologicalSpace.SeparableSpace`. (Proved here.)

## Layer 2: collapsing subintervals

### 2.1 Collapsing maps

Let `ι` be any type and `a b : ι → unitInterval` with `a i < b i` for all `i`, such that the
closed intervals `Set.Icc (a i) (b i)` are pairwise disjoint and none of them is all of
`unitInterval` (no `i` has `a i = 0` and `b i = 1`). Prove (`exists_collapsing`):

- There is `q : unitInterval → unitInterval`, continuous, nondecreasing and surjective, such
  that for all `s < t`: `q s = q t` if and only if `a i ≤ s` and `t ≤ b i` for some `i`.

Consequences to record: `q 0 = 0` and `q 1 = 1`; `q` is a quotient map
(`Topology.IsQuotientMap.of_surjective_continuous`); each fibre of `q` is a single point or one
of the intervals `Set.Icc (a i) (b i)`; the index set is necessarily countable; and if `q'` is a
second such map then `q' = h ∘ q` for an increasing homeomorphism `h` of `unitInterval`.

Route. Declare `s ∼ t` when `s = t` or both lie in the same `Set.Icc (a i) (b i)`. This is an
equivalence relation because the intervals are pairwise disjoint, and its classes are single
points or closed intervals, in particular they are convex and each has a least and a greatest
element. On the quotient `Q` put `[s] ≤ [t]` when `s ≤ t` or `s ∼ t`. Then:

1. `Q` is a linear order and the quotient map `π` is nondecreasing and surjective. `Q` is
   nontrivial: `π 0 ≠ π 1` because no interval of the family contains both `0` and `1`.
2. The images of the rationals are order-dense in `Q`: if `u < v` in `Q`, let `s` be the
   greatest element of the class `u` and `t` the least element of the class `v`; then `s < t`,
   and a rational `m` with `s < m < t` has a class different from `u` and from `v`, hence
   strictly between them.
3. Every subset `S` of `Q` has a least upper bound, namely `π (sSup (π ⁻¹' S))`. It is an
   upper bound because `π` is nondecreasing. If `π t` is an upper bound of `S` and `t'` is the
   greatest element of the class of `t`, every `s ∈ π ⁻¹' S` has `s ≤ t'`, so
   `sSup (π ⁻¹' S) ≤ t'` and `π (sSup (π ⁻¹' S)) ≤ π t' = π t`.
4. By the interval statement of 1.2, in its form with least upper bounds, there is an order
   isomorphism `e : Q ≃o unitInterval`. Put `q = e ∘ π`. It is nondecreasing and surjective,
   hence continuous by `Monotone.continuous_of_surjective`, and `q s = q t` exactly when
   `s ∼ t`.

Two closed intervals that share an endpoint are not disjoint, so adjacent intervals are excluded
by the hypothesis; this is what makes the classes of `∼` the intervals themselves.

**Checks.**
- For the single interval `[1/3, 2/3]`, the piecewise linear map that is `3t/2` on `[0, 1/3]`,
  `1/2` on `[1/3, 2/3]` and `(3t − 1)/2` on `[2/3, 1]` is a collapsing map.
- For the closures of the middle-third intervals removed in the construction of the Cantor set,
  the Cantor function, Tau Ceti's `TauCeti.cantorFunction` restricted to `[0, 1]`, is a
  collapsing map. Here the complement of the union of the intervals has measure zero, so the
  map cannot in general be obtained by integrating the indicator function of that complement.
- For the family consisting of `[0, 1]` alone every map constant on it is constant, hence not
  surjective: the excluded case is necessary.
- The intervals `[0, 1/2]` and `[1/2, 1]` are not disjoint. A nondecreasing map constant on both
  is constant.
- For the empty family the identity is a collapsing map.

*Needs:* 1.2; Mathlib `Monotone.continuous_of_surjective`, `orderTopology_of_ordConnected`,
`Topology.IsQuotientMap.of_surjective_continuous`, `exists_rat_btwn`. (Proved here.)

## Layer 3: cutting loops out of a path

In this layer `X` is a topological space and `f : unitInterval → X` is a map, continuous where a
statement says so.

### 3.1 Maximal loop cancellations

For a closed set `A ⊆ unitInterval` containing `0` and `1`, a *gap* of `A` is a pair `s < t` of
points of `A` with `Set.Ioo s t ∩ A = ∅`; the complement of `A` is the disjoint union of the
open intervals `Set.Ioo s t` over its gaps. Prove:

- *Loop deletion.* Every continuous map `f : unitInterval → X` into a Hausdorff space permits
  loop deletion in the sense of the Conventions (`permitsLoopDeletion_of_t2Space`, by
  `tendsto_nhds_unique`). So does every continuous `f` when the range of every path in `X` is
  closed (`permitsLoopDeletion_of_isClosed_range`). (Brazas, Remark 1 and Lemma 5.)
  Route for the second: such a space is `T1`, constant paths having closed range. Let
  `s ≤ sₙ < tₙ ≤ t` with `sₙ → s`, `tₙ → t` and `f sₙ = f tₙ = xₙ`; then `xₙ` converges to
  `f s` and to `f t`. If `sₙ = s` and `tₙ = t` for some `n` there is nothing to prove.
  Otherwise, exchanging the roles of the two ends if necessary, pass to a subsequence with
  `sₙ > s` decreasing. Each `f '' Set.Icc s sₙ` is the range of a path, hence closed, and
  contains `xₘ` for `m ≥ n`, hence contains `f t`. So `f rₙ = f t` for some `rₙ ∈ [s, sₙ]`,
  and `rₙ → s` gives `f s ∈ closure {f t} = {f t}`.
- *Maximal loop cancellation* (`exists_isClosed_forall_eq_iff`; Brazas, Lemma 3 and
  Proposition 2, dualised from families of open intervals to their closed complements). If `f`
  permits loop deletion, continuous or not, there is a closed `A ⊆ unitInterval` with `0 ∈ A`
  and `1 ∈ A` such that for all `s < t` in `A`: `f s = f t` if and only if
  `Set.Ioo s t ∩ A = ∅`.

So `f` takes equal values at the two ends of every gap of `A`, and at no other pair of distinct
points of `A`.

Route for the second bullet. Let `𝒮` be the collection of closed sets `A` containing `0` and
`1` with `f s = f t` for every gap `s < t` of `A`. It contains `unitInterval`, which has no
gaps.

1. *Chains have lower bounds.* The empty chain is bounded below by `unitInterval`. Let
   `𝒞 ⊆ 𝒮` be a nonempty chain for inclusion and `A∞` its intersection, a closed set
   containing `0` and `1`. Let `s < t` be a gap of `A∞`, and let `0 < η < (t − s)/2`. The
   compact interval `[s + η, t − η]` is covered by the complements of the members of `𝒞`,
   which form a chain of open sets, so it is disjoint from a single `A ∈ 𝒞`
   (`IsCompact.elim_directed_cover`). Let `s_η` be the greatest element of `A ∩ [s, s + η]` and
   `t_η` the least element of `A ∩ [t − η, t]`; these sets contain `s` and `t`, since
   `A∞ ⊆ A`. Then `s_η < t_η` is a gap of `A`, so `f s_η = f t_η`, with `s ≤ s_η ≤ s + η` and
   `t − η ≤ t_η ≤ t`. Since `f` permits loop deletion, `f s = f t`. So `A∞ ∈ 𝒮`.
2. By Zorn's lemma (`zorn_superset`) `𝒮` has a minimal element `A`.
3. *Minimality gives the equivalence.* Let `s < t` in `A` with `f s = f t`, and put
   `A' = A \ Set.Ioo s t`. It is closed and contains `0` and `1`. A gap `u < v` of `A'` is
   either a gap of `A`, or contains a point of `A ∩ Set.Ioo s t` and then, since `s` and `t`
   belong to `A'` and do not lie strictly between `u` and `v`, equals the pair `s < t`. In both
   cases `f u = f v`, so `A' ∈ 𝒮`, and minimality gives `A' = A`, that is,
   `Set.Ioo s t ∩ A = ∅`. The converse implication is the definition of `𝒮`.

Record also: for the set `A` of the statement, if `f 0 ≠ f 1` the closed intervals
`Set.Icc s t` over the gaps `s < t` of `A` are pairwise disjoint and none is all of
`unitInterval` (Brazas, Remark 2). (If two of them shared an endpoint, `s < t` and `t < u`,
then `f s = f t = f u` while `t ∈ Set.Ioo s u ∩ A`.)

**Checks.**
- If `f` is injective, `A = unitInterval` is the only possibility. If `f 0 = f 1`, the set
  `A = {0, 1}` qualifies: the whole path is one loop.
- The set `A` is not unique. For the path in `ℝ` that runs from `0` to `1`, back to `0` and
  again to `1` at constant speed, so that `f (1/3) = f 1 = 1` and `f 0 = f (2/3) = 0`, both
  `A = [0, 1/3] ∪ {1}` and `A = {0} ∪ [2/3, 1]` satisfy the statement.
- For the path `f t = e^(i (2π + θ) t)` on the unit circle with `0 < θ < 2π`, every admissible
  `A` has exactly one gap, whose two ends differ by `2π / (2π + θ)`: one full turn is removed.
  For total angle `4π + θ` there are admissible sets with one gap of two turns and admissible
  sets with two gaps of one turn each.
- A closed set whose gaps carry loops need not satisfy the equivalence: for the path of the
  second Check, `A = unitInterval` has no gaps, but `f 0 = f (2/3)`. Minimality is what removes
  every loop.
- Loop deletion can fail. In the line with two origins `0₁`, `0₂` (`ℝ` with the point `0`
  doubled), the map `f` with `f 0 = 0₁`, `f 1 = 0₂` and `f t = min t (1 − t)` for `0 < t < 1`
  is continuous, and `f ε = f (1 − ε)` for every small `ε > 0`, but `f 0 ≠ f 1`.

*Needs:* Mathlib `zorn_superset`, `IsCompact.elim_directed_cover`, `tendsto_nhds_unique`.
(Proved here, after Brazas. Börger proves the theorem of 3.2 by a different argument, with a
decreasing sequence of closed sets and without Zorn's lemma.)

### 3.2 A path contains an arc

Prove (Brazas, Theorem 1 and Theorem 7 and their proof; Willard, Corollary 31.6, for Hausdorff
spaces by another route):

- *General form* (`exists_injective_path_range_subset_of_loopDeletion`). If `γ : Path x y`
  permits loop deletion and `x ≠ y`, there is `γ' : Path x y` with `Function.Injective γ'` and
  `Set.range γ' ⊆ Set.range γ`.
- *Hausdorff spaces* (`exists_injective_path_range_subset`). The same conclusion for every path
  between distinct points of a Hausdorff space.
- *Spaces with closed path images* (`exists_injective_path_range_subset_of_isClosed_range`). The
  same conclusion in a space in which the range of every path is closed. In such a space an
  injective path is a closed embedding (Brazas, Lemma 6: a closed subset of `unitInterval` is a
  countable intersection of finite unions of closed intervals, the image of each such interval
  is the range of a path, and an injective map commutes with intersections).

Route for the general form. Apply 3.1 to `f = γ` and let `A` be the resulting set. Since
`γ 0 ≠ γ 1`, 2.1 applies to the family of intervals `Set.Icc s t` over the gaps of `A`, and
gives a collapsing map `q`. Define `f̃ : unitInterval → X` to be `γ` on `A` and, on each
`Set.Icc s t` over a gap, the constant `γ s = γ t`.

1. `f̃` is continuous. On the open interval of a gap it is constant. At `t₀ ∈ A`, given a
   neighbourhood `V` of `γ t₀`, choose `δ > 0` with `γ t ∈ V` for `|t − t₀| < δ`; if such a `t`
   lies in the open interval of a gap `s < u`, then one of `s`, `u` lies between `t₀` and `t`,
   so `f̃ t = γ s = γ u ∈ V`.
2. `f̃` is constant on the fibres of `q`, and `q` is a quotient map, so `f̃ = g ∘ q` for a
   continuous `g : unitInterval → X` (`Topology.IsQuotientMap.continuous_iff`).
3. `g` is injective. Every fibre of `q` contains a point of `A` (for the fibre `Set.Icc s t` of
   a gap, the point `s`). If `g (q s) = g (q t)` with `s < t` in `A`, then `γ s = γ t`, so
   `s < t` is a gap of `A` by 3.1, and `q s = q t`.
4. `g 0 = g (q 0) = γ 0 = x` and `g 1 = y`, and the range of `g` is `γ '' A`.

**Checks.**
- For the path of the second Check of 3.1 the two choices of `A` both give the arc `[0, 1]` of
  `ℝ`, parametrised differently. For a path that runs along one arc from `x` to `y`, back along
  it, and then along a second arc from `x` to `y` meeting the first only at the ends, one choice
  gives the first arc and another the second: the arc is not determined by the path.
- For a space-filling path `[0, 1] → [0, 1]²` from one corner to the opposite one, the theorem
  gives an arc in the square between the corners; its image is a proper subset of the image of
  the path.
- A hypothesis on the space is needed. In the line with two origins, the path that runs from
  `0₁` to `1` and back to `0₂` joins the two origins. No injective path does: its composition
  with the folding map to `ℝ` would vanish only at the two ends, hence have constant sign in
  between and take some value twice, at two points where the folding map is injective.
- The one-point compactification of `ℚ` is not Hausdorff, but the image in it of every compact
  Hausdorff space is closed; so there are spaces to which the third bullet applies and the
  second does not. (Brazas, Example 4, where a path connected example is obtained by attaching
  arcs; that further assertion is cited from there.)

*Needs:* 2.1, 3.1; Mathlib `Topology.IsQuotientMap.continuous_iff`. (Proved here, after
Brazas.)

## Layer 4: arcs and arcwise connectedness

### 4.1 Arcs

Tau Ceti has, in two modules later than the revision this repository pins (see the supplier
contracts below), for a path in an arbitrary topological space: `Path.injective_symm_iff` (a path
is injective if and only if its reverse is); `Path.injective_trans` (if `α : Path x y` and
`β : Path y z` are injective and `Set.range α ∩ Set.range β = {y}`, then `α.trans β` is
injective); `Path.injective_trans_trans` (the same for three paths);
`Path.image_Ioo_eq_range_sdiff_endpoints`; and `Path.exists_last_mem_of_isClosed` (a path that
meets a closed set has a last parameter in it). For a Hausdorff space it has
`Path.closure_image_Ioo` and `Path.exists_homeomorph_range_closedBall` (the range of an
injective path is homeomorphic to the closed unit ball of a one-dimensional normed space, the
ends corresponding to the unit sphere). These are used and not restated. The targets below
live beside them. No separation hypothesis is assumed unless stated. Prove:

- *Subarcs* (`injective_subpath`). If `γ : Path x y` is injective and `s ≠ t` in
  `unitInterval`, then `γ.subpath s t` is an injective path from `γ s` to `γ t`; for `s ≤ t`
  its range is `γ '' Set.Icc s t` (`Path.range_subpath_of_le`). Consequently
  (`exists_injective_path_range_subset_of_mem_range`) any two distinct points `p`, `q` of
  `Set.range γ` are joined by an injective `δ : Path p q` with `Set.range δ ⊆ Set.range γ`.
- *Chains* (`exists_injective_path_of_chain`). Let `c : Fin (n + 2) → X` and, for
  `i : Fin (n + 1)`, let `γ i : Path (c i.castSucc) (c i.succ)` be injective, such that for
  `i < j` the ranges of `γ i` and `γ j` meet exactly in `{c i.succ}` when `j = i + 1` and are
  disjoint otherwise. Then there is an injective `γ' : Path (c 0) (c (Fin.last (n + 1)))` whose
  range is the union of the ranges of the `γ i`. Route: induction on `n`, each step being
  `Path.injective_trans` with `Path.trans_range`. (Mathlib's `Path.concat` starts with a
  constant path and is not injective, so the statement is existential.)
- *First hitting* (`exists_first_mem_of_isClosed`). If `γ : Path x y`, `K ⊆ X` is closed
  and `Set.range γ` meets `K`, there is `t : unitInterval` with `γ t ∈ K` and `γ r ∉ K` for all
  `r < t`: this is `Path.exists_last_mem_of_isClosed` for `γ.symm`. Consequently
  (`exists_injective_subpath_inter_eq_singleton`), if moreover `γ` is injective and `x ∉ K`,
  there are `z ∈ K` and an injective `γ' : Path x z` with `Set.range γ' ⊆ Set.range γ` and
  `Set.range γ' ∩ K = {z}`, namely `γ.subpath 0 t`.
- *Embedding.* In a Hausdorff space an injective path `γ : Path x y` is a closed embedding
  (`Continuous.isClosedEmbedding`), and induces a homeomorphism `Set.range γ ≃ₜ unitInterval`
  carrying `x` to `0` and `y` to `1`.
- *Arcs are the copies of the interval* (`exists_injective_path_range_eq_iff`). For a
  homeomorphism `e : A ≃ₜ unitInterval` from a subset `A` of any topological space there is an
  injective `γ : Path (e.symm 0 : X) (e.symm 1)` with `Set.range γ = A`
  (`exists_injective_path_range_eq_of_homeomorph`). Conversely, in a
  Hausdorff space the range `A` of an injective path has `Nonempty (A ≃ₜ unitInterval)`. So in a
  Hausdorff space `A` is the range of an injective path if and only if
  `Nonempty (A ≃ₜ unitInterval)`.

**Checks.**
- A constant path is not injective, and a loop `γ : Path x x` never is.
- The figure eight is not an arc: every point of it other than the double point can be removed
  without disconnecting it, whereas an arc has exactly two points with that property, its ends.
- In `Path.injective_trans` the hypothesis on the intersection is needed: `γ.trans γ.symm` is a
  loop. In the statement on chains the hypothesis on non-consecutive paths is needed: the
  three sides of a triangle, of which the first and third share a vertex, concatenate to a
  loop.
- In the first-hitting statement `x ∉ K` is needed for the injective piece: if `x ∈ K` then
  `t = 0` and `γ.subpath 0 0` is constant.
- The embedding statement needs a separation hypothesis: for the set `unitInterval` with the
  indiscrete topology, the identity map from `unitInterval` with its usual topology is an
  injective path that is not an embedding.

*Needs:* Mathlib `Continuous.isClosedEmbedding`, `Path.subpath`, `Path.range_subpath_of_le`,
`Path.trans_range`, `Path.symm`; Tau Ceti `Path.injective_symm_iff`, `Path.injective_trans`,
`Path.exists_last_mem_of_isClosed`. (Proved here.)

### 4.2 Arcwise connectedness

In this subsection `X` is a Hausdorff space. Prove (Willard, Corollary 31.6; Brazas,
Theorem 1):

- If `Joined x y` and `x ≠ y`, there is an injective `γ : Path x y`
  (`Joined.exists_injective_path`).
- If `JoinedIn F x y` and `x ≠ y`, there is an injective `γ : Path x y` with `Set.range γ ⊆ F`
  (`JoinedIn.exists_injective_path`). In particular any two distinct points of a set `F` with
  `IsPathConnected F` are joined by an arc inside `F`.
- A path-connected Hausdorff space is arcwise connected: for `[PathConnectedSpace X]` and
  `x ≠ y` there is an injective `γ : Path x y` (`exists_injective_path`).
- *The local form* (`exists_isOpen_forall_exists_injective_path`). If `X` is moreover a
  `LocallyPathConnectedSpace`, then for every `x` and every neighbourhood `U` of `x` there is
  an open `V` with `x ∈ V ⊆ U` such that any two distinct points of `V` are joined by an
  injective path with range in `V`. Route: `V` is the path component of `x` in the interior of
  `U`, which is open (`IsOpen.pathComponentIn`) and path-connected
  (`isPathConnected_pathComponentIn`); then the second bullet.
- If `X` is a `LocallyPathConnectedSpace` and `U ⊆ X` is open and connected, any two distinct
  points of `U` are joined by an injective path with range in `U`
  (`IsOpen.exists_injective_path_of_isConnected`). Route:
  `IsOpen.isConnected_iff_isPathConnected` and the second bullet.

Each is 3.2 applied to a path that the hypothesis supplies; the range of the arc lies in the
range of that path.

**Checks.**
- The closed topologist's sine curve, the closure in `ℝ²` of the graph of `sin (1/x)` on
  `(0, 1]`, is connected, compact and Hausdorff, but the point `(0, 0)` is joined to
  `(1, sin 1)` by no path, hence by no arc: connectedness cannot replace path-connectedness.
- The Warsaw circle, the closed topologist's sine curve with an arc added from `(0, −1)` to
  `(1, sin 1)` meeting it only at these points, is path-connected and Hausdorff, hence arcwise
  connected, but not locally path-connected: a point of the limit segment and a nearby point of
  the graph are joined only by arcs that leave every small neighbourhood. The local form needs
  its hypothesis.
- In `ℝⁿ` the theorems give nothing new for convex sets, where segments are arcs; they do for
  sets that contain no segment, for instance the unit circle of `ℝ²`, inside which the second
  bullet joins any two distinct points by an arc.
- The line with two origins is path-connected and locally path-connected, and its two origins
  are joined by no arc (3.2): a separation hypothesis is needed.

*Needs:* 3.2, 4.1; Mathlib `Joined`, `JoinedIn`, `IsPathConnected`, `PathConnectedSpace`,
`LocallyPathConnectedSpace`, `IsOpen.pathComponentIn`, `isPathConnected_pathComponentIn`,
`IsOpen.isConnected_iff_isPathConnected`. (Proved here.)

## Scope and ownership

This roadmap owns: the identification of a complete linear order with the Dedekind completion
of an order-dense subset; Cantor's order characterisations of `[0, 1]` and of `ℝ` and the
characterisation of `[0, 1]` among compact connected separable ordered spaces; collapsing maps
of the interval; the theorem that a path between distinct points contains an arc between them,
for Hausdorff spaces and for spaces in which path images are closed; its direct consequences for
path-connected and locally path-connected Hausdorff spaces; and the part of the calculus of
injective paths that Tau Ceti does not have (subarcs, chains, first hitting, the comparison
with homeomorphisms onto `unitInterval`). The arc API lives beside Tau Ceti's
`TauCeti/Topology/Path/Basic.lean` and `TauCeti/Topology/Path/Arc.lean`.

It introduces no predicate for arcs. All statements about arcs in Tau Ceti are phrased with
injective paths, no roadmap in this repository defines an arc predicate, and the last bullet of
4.1 is the comparison that any such predicate, defined as a subset homeomorphic to
`unitInterval`, needs in order to use every statement here.

Generality. Layer 3 is stated under the hypothesis it uses, loop deletion, and proved for
Hausdorff spaces and for spaces with closed path images, which include the weakly Hausdorff
spaces of homotopy theory. Layer 4.2 is stated for Hausdorff spaces only.

Not in this roadmap: the Hahn–Mazurkiewicz theorem and Peano continua (a compact connected
locally connected metric space is a continuous image of the interval, and is arcwise connected
without a path being given); the characterisations of the arc and of the simple closed curve by
cut points, and the endpoints of an arc defined without a parametrisation; the arcwise
connectedness of connected open subsets of locally connected complete metric spaces; and
dendrites and other one-dimensional continua. These are continuum theory, and none is used
here.

## Exact supplier contracts

### From Mathlib

- `DedekindCut`, `DedekindCut.principal`, `DedekindCut.principalEmbedding`,
  `DedekindCut.factorEmbedding`, `DedekindCut.factorEmbedding_principal`,
  `DedekindCut.principal_sSup_left` and the `CompleteLinearOrder` instance on the cuts of a
  linear order (`Mathlib.Order.Completion`); `completeLatticeOfSup`
  (`Mathlib.Order.CompleteLattice.Defs`).
- `Order.iso_of_countable_dense` (`Mathlib.Order.CountableDenseLinearOrder`): two countable,
  nonempty, densely ordered linear orders without least or greatest element are order
  isomorphic.
- `OrderIso.toHomeomorph`, `Monotone.continuous_of_surjective`
  (`Mathlib.Topology.Order.MonotoneContinuity`); `orderTopology_of_ordConnected`;
  `Dense.exists_between`; `IsCompact.exists_isLUB` (`Mathlib.Topology.Order.Compact`).
- `WithBot.WithTop.completeLinearOrder` (`Mathlib.Order.ConditionallyCompleteLattice.Basic`);
  `orderIsoIooNegOneOne` (`Mathlib.Order.Interval.Set.IsoIoo`); `exists_rat_btwn`.
- `zorn_superset` (`Mathlib.Order.Zorn`); `IsCompact.elim_directed_cover`;
  `tendsto_nhds_unique`.
- `Topology.IsQuotientMap.of_surjective_continuous`, `Continuous.isClosedEmbedding`
  (`Mathlib.Topology.Separation.Hausdorff`); `Topology.IsQuotientMap.continuous_iff`
  (`Mathlib.Topology.Maps.Basic`).
- `unitInterval`, `Path`, `Path.symm`, `Path.trans`, `Path.trans_range`
  (`Mathlib.Topology.Path`); `Path.subpath`, `Path.range_subpath_of_le`
  (`Mathlib.Topology.Subpath`).
- `Joined`, `JoinedIn`, `IsPathConnected`, `IsPathConnected.joinedIn`, `PathConnectedSpace`,
  `isPathConnected_pathComponentIn` (`Mathlib.Topology.Connected.PathConnected`);
  `LocallyPathConnectedSpace`, `IsOpen.pathComponentIn`,
  `IsOpen.isConnected_iff_isPathConnected`
  (`Mathlib.Topology.Connected.LocallyPathConnected`).

### From Tau Ceti

- `Path.injective_symm_iff`, `Path.injective_trans`, `Path.injective_trans_trans`,
  `Path.image_Ioo_eq_range_sdiff_endpoints`, `Path.exists_last_mem_of_isClosed`
  (`TauCeti.Topology.Path.Basic`); `Path.closure_image_Ioo`,
  `Path.exists_homeomorph_range_closedBall` (`TauCeti.Topology.Path.Arc`): the calculus of
  injective paths described at the head of 4.1.
- `TauCeti.cantorFunction` with `TauCeti.monotone_cantorFunction` and
  `TauCeti.image_cantorFunction_cantorSet` (`TauCeti.Analysis.SpecialFunctions.CantorFunction`),
  used in a Check of 2.1 only.
- The two `Path` modules are later than the Tau Ceti revision pinned by this repository, so
  `Suggested.lean` does not import them and states no target that needs them. The
  Cantor-function module is at the pin.
- The vocabulary of arcs as ranges of injective paths is also that of
  `TauCeti.isJordanCurve_range_union_range_of_inter_eq_pair`
  (`TauCeti.Topology.JordanCurve.Path`) and
  `TauCeti.IsJordanCurve.subsingleton_or_exists_injective_path`
  (`TauCeti.Topology.JordanCurve.Subcontinuum`), which are at the pin; nothing is consumed from
  them.

## References

- J. Brazas, *Constructing arcs from paths using Zorn's Lemma*, arXiv:2207.07242; published as
  *Constructing arcs from paths by collapsing subloops*, Rocky Mountain J. Math. 54 (2024),
  no. 4, 965–974. Theorem 1, Remarks 1 and 2, Proposition 2, Lemma 3, Lemmas 5 and 6, Theorem 7
  (numbering of the arXiv version).
- R. Börger, *How to make a path injective*, in: Recent Developments of General Topology and
  its Applications, International Conference in Memory of Felix Hausdorff (Berlin, 1992),
  57–59.
- S. Willard, *General Topology*, Addison-Wesley, 1970. Corollary 31.6.
- J. G. Hocking, G. S. Young, *Topology*, Addison-Wesley, 1961. Chapter 2 (the arc as an
  ordered continuum) and Chapter 3 (arcwise connectedness).
- S. B. Nadler, *Continuum Theory: An Introduction*, Marcel Dekker, 1992. Theorem 8.23.
- G. Cantor, *Beiträge zur Begründung der transfiniten Mengenlehre*, Math. Ann. 46 (1895),
  481–512: §9 (the order type of the rationals, theorem on p. 504) and §11 (the order type of
  the linear continuum, theorem on p. 511).
