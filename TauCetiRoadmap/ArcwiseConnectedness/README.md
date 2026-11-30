# Roadmap: arcwise connectedness

**Summary.** An *arc* in a topological space is the image of an injective path, that is, a
subspace homeomorphic to the closed unit interval. A path between two points may cross itself,
retrace its steps or even fill a square, and a priori there need be no arc between its ends.
In a Hausdorff space there always is one: the self-intersections of a path can be cut out. This
roadmap proves that fact from first principles and develops what is needed on the way, which is
of independent use: the characterisation of the unit interval as an ordered set, and the
continuous monotone maps of the interval that collapse a prescribed family of subintervals.

The headline theorems are these.

- *Cantor's characterisation of the interval.* A linear order with more than one element in
  which every set has a supremum, in which there is an element strictly between any two others,
  and which has a countable subset meeting every nonempty open interval, is isomorphic as an
  ordered set to `[0, 1]`; with its order topology it is homeomorphic to `[0, 1]`. Without a
  least and a greatest element, and with suprema of nonempty bounded sets only, it is isomorphic
  to the real line.
- *Collapsing intervals.* For every family of pairwise disjoint closed subintervals of `[0, 1]`
  of positive length, other than the family consisting of `[0, 1]` alone, there is a continuous
  nondecreasing map of `[0, 1]` onto itself that is constant on each interval of the family and
  identifies no two points otherwise. The Cantor function is the case of the closures of the
  middle thirds.
- *Paths contain arcs.* If a path in a Hausdorff space joins two distinct points, there is an
  injective path joining the same two points whose image is contained in the image of the given
  path.
- *Arcwise connectedness.* A path-connected Hausdorff space is arcwise connected: any two
  distinct points are the ends of an arc. The same holds inside any set in which the two points
  are joined by a path, and locally in a locally path-connected Hausdorff space: every point has
  arbitrarily small neighbourhoods any two points of which are joined by an arc inside the
  neighbourhood. A connected open subset of a locally path-connected Hausdorff space is
  arcwise connected.

The roadmap builds on Mathlib's paths (`Path`, `Joined`, `JoinedIn`, `Path.subpath`), on its
back-and-forth theorem for countable dense linear orders, on the continuity of monotone
surjections between ordered spaces, and on Zorn's lemma. It feeds the roadmap on the
Poincaré–Bendixson theorem (PoincareBendixson), where arcs inside local sections of a flow on a
surface are closed up to Jordan curves, and it supplies the arcs between points that the
Jordan-curve material of Tau Ceti (`TauCeti.IsJordanCurve`, arcs as ranges of injective paths)
takes as input.

Layer 1 characterises the unit interval and the real line as ordered sets. Layer 2 constructs
the collapsing maps. Layer 3 cuts the loops out of a path. Layer 4 collects the basic facts
about arcs and the arcwise connectedness theorems.

## Conventions

- **Paths.** A path is Mathlib's `Path x y`, a continuous map from `unitInterval` with
  prescribed ends. `Joined x y` and `JoinedIn F x y` are Mathlib's; `PathConnectedSpace`,
  `IsPathConnected` and `LocallyPathConnectedSpace` likewise.
- **Arcs.** No predicate is introduced. An arc from `x` to `y` is given by an injective path:
  `γ : Path x y` with `Function.Injective γ`, and its underlying set is `Set.range γ`. This is
  the vocabulary of Tau Ceti's Jordan-curve files
  (`TauCeti.isJordanCurve_range_union_range_of_inter_eq_pair`,
  `TauCeti.IsJordanCurve.subsingleton_or_exists_injective_path`). 4.1 proves that a subset of a
  Hausdorff space is the range of an injective path if and only if it is homeomorphic to
  `unitInterval`, so statements phrased either way can be exchanged.
- **The interval.** `[0, 1]` is `unitInterval`, definitionally `Set.Icc (0 : ℝ) 1`, with its
  order and the subspace topology, which is its order topology
  (`orderTopology_of_ordConnected`).
- **Order density.** For a subset `D` of a linear order `α`, the hypothesis "`D` meets every
  nonempty open interval" is written out as `∀ a b, a < b → ∃ d ∈ D, a < d ∧ d < b`. It is not
  the topological `Dense D`, which presupposes a topology, although the two agree for the order
  topology of a densely ordered set.
- **Complete orders.** "Every set has a supremum" is Mathlib's `CompleteLinearOrder`; "every
  nonempty set that is bounded above has a supremum" is `ConditionallyCompleteLinearOrder`.
- **Degenerate cases.** An injective path has distinct ends, because `γ 0 = γ 1` contradicts
  injectivity; so no arc joins a point to itself, and every statement producing an arc from `x`
  to `y` assumes `x ≠ y`.

## Layer 1: the unit interval as an ordered set

### 1.1 Cantor's characterisation

Let `α` be a linear order and `D ⊆ α` countable with `∀ a b, a < b → ∃ d ∈ D, a < d ∧ d < b`.
Prove (Cantor's characterisation of the order type of the linear continuum; Hocking–Young,
Chapter 2, for the topological form):

- *The interval* (`nonempty_orderIso_Icc`). If `α` is a `CompleteLinearOrder`, densely ordered
  and nontrivial, then there is an order isomorphism `α ≃o Set.Icc (0 : ℝ) 1`. It maps the least
  element to `0` and the greatest to `1`.
- *The topological form* (`nonempty_homeomorph_unitInterval`). If moreover `α` carries its order
  topology, it is homeomorphic to `unitInterval`.
- *The line* (`nonempty_orderIso_real`). If `α` is a `ConditionallyCompleteLinearOrder`, densely
  ordered, nonempty, with no least and no greatest element, then there is an order isomorphism
  `α ≃o ℝ`; with the order topology, `α` is homeomorphic to `ℝ`.

Note that the density hypothesis on `D` already makes `α` densely ordered; it is listed
separately because Mathlib's instances are stated with `DenselyOrdered`.

Route for the interval. Let `D' = D \ {⊥, ⊤}`. As a linear order `D'` is countable, nonempty,
densely ordered and has no least and no greatest element: between `⊥` and `d ∈ D'` there is an
element of `D`, which is neither `⊥` nor `⊤`, and so on. The same holds for the rationals of the
open interval `(0, 1)`. Mathlib's `Order.iso_of_countable_dense` gives an order isomorphism `ι`
from `D'` onto those rationals. Define `F : α → Set.Icc (0 : ℝ) 1` by
`F x = sSup {ι d | d ∈ D', d ≤ x}`, the supremum being taken in the complete lattice
`Set.Icc (0 : ℝ) 1`, so that it is `0` for the empty set. Then:

1. `F` is strictly increasing: for `x < y` choose `d₁ < d₂` in `D'` with `x < d₁ < d₂ < y`; every
   `d ≤ x` has `ι d < ι d₁`, so `F x ≤ ι d₁ < ι d₂ ≤ F y`.
2. `F` is surjective: for `r ∈ [0, 1]` let `x = sSup {d ∈ D' | ι d ≤ r}`. If `d ∈ D'`, `d ≤ x` and
   `ι d > r`, take a rational `ι d₀` with `r < ι d₀ < ι d`; then `d₀ < d ≤ x`, so some `d₁` with
   `ι d₁ ≤ r` has `d₀ < d₁`, which contradicts `ι d₁ ≤ r < ι d₀`. Hence `F x ≤ r`. Conversely
   every rational `q` with `0 < q < r` is `ι d` for some `d ≤ x`, so `F x ≥ q`, and `F x ≥ r`.
3. `StrictMono.orderIsoOfSurjective` turns `F` into an order isomorphism, and
   `OrderIso.toHomeomorph` into a homeomorphism for the order topologies.

Route for the line: the same construction with `D` in place of `D'`, all rationals in place of
those of `(0, 1)`, and `sSup` in `ℝ` of a set that is nonempty and bounded above because `α` has
no least and no greatest element.

**Checks.**
- `Set.Icc (0 : ℝ) 1` itself satisfies the hypotheses with `D` the rationals of `[0, 1]`, and
  `ℝ` those of the line.
- The rationals of `[0, 1]` satisfy every hypothesis except completeness, and are countable, so
  not isomorphic to `[0, 1]`.
- `[0, 1] ∪ [2, 3]` with the order of `ℝ` is complete, with a countable subset meeting every
  nonempty open interval, but has no element between `1` and `2`; it has a pair of adjacent
  elements, which `[0, 1]` has not. The written-out hypothesis on `D` fails for `a = 1`,
  `b = 2`.
- The square `[0, 1] × [0, 1]` with the lexicographic order is complete, densely ordered and
  nontrivial, but the open intervals `((x, 0), (x, 1))` are uncountably many, nonempty and
  pairwise disjoint, so no countable set meets them all. The countability hypothesis cannot be
  dropped.
- The half-open interval `[0, 1)` satisfies the hypotheses of neither statement: it has a least
  element and is not complete.

*Needs:* Mathlib `Order.iso_of_countable_dense`, `StrictMono.orderIsoOfSurjective`,
`OrderIso.toHomeomorph`, `CompleteLinearOrder`, `ConditionallyCompleteLinearOrder`,
`DenselyOrdered`, the `CompleteLinearOrder` instance on `Set.Icc a b`
(`Mathlib.Order.CompleteLatticeIntervals`), `exists_rat_btwn`. (Proved here.)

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
2. `Q` is densely ordered and the images of the rationals meet every nonempty open interval: if
   `u < v` in `Q`, let `s` be the greatest element of the class `u` and `t` the least element of
   the class `v`; then `s < t`, and a rational `m` with `s < m < t` has a class different from
   `u` and from `v`, hence strictly between them.
3. Every subset `S` of `Q` has a supremum, namely `π (sSup (π ⁻¹' S))`. It is an upper bound
   because `π` is nondecreasing. If `π t` is an upper bound of `S` and `t'` is the greatest
   element of the class of `t`, every `s ∈ π ⁻¹' S` has `s ≤ t'`, so `sSup (π ⁻¹' S) ≤ t'` and
   `π (sSup (π ⁻¹' S)) ≤ π t' = π t`.
4. By 1.1 there is an order isomorphism `e : Q ≃o unitInterval`. Put `q = e ∘ π`. It is
   nondecreasing and surjective, hence continuous by `Monotone.continuous_of_surjective`, and
   `q s = q t` exactly when `s ∼ t`.

Two closed intervals that share an endpoint are not disjoint, so adjacent intervals are excluded
by the hypothesis; this is what makes the classes of `∼` the intervals themselves.

**Checks.**
- For the single interval `[1/3, 2/3]`, the piecewise linear map that is `3t/2` on `[0, 1/3]`,
  `1/2` on `[1/3, 2/3]` and `(3t − 1)/2` on `[2/3, 1]` is a collapsing map.
- For the closures of the middle-third intervals removed in the construction of the Cantor set,
  the Cantor function is a collapsing map. Here the complement of the union of the intervals has
  measure zero, so `t ↦ λ([0, t] ∖ ⋃ᵢ [aᵢ, bᵢ])` normalised is not available: the map cannot in
  general be obtained by integrating an indicator function.
- For the family consisting of `[0, 1]` alone every map constant on it is constant, hence not
  surjective: the excluded case is necessary.
- The intervals `[0, 1/2]` and `[1/2, 1]` are not disjoint. A nondecreasing map constant on both
  is constant.
- For the empty family the identity is a collapsing map.

*Needs:* 1.1; Mathlib `Monotone.continuous_of_surjective`, `orderTopology_of_ordConnected`,
`Topology.IsQuotientMap.of_surjective_continuous`, `exists_rat_btwn`. (Proved here.)

## Layer 3: cutting loops out of a path

In this layer `X` is a Hausdorff space and `f : unitInterval → X` is continuous.

### 3.1 Maximal loop cancellations

For a closed set `A ⊆ unitInterval` containing `0` and `1`, a *gap* of `A` is a pair `s < t` of
points of `A` with `Set.Ioo s t ∩ A = ∅`; the complement of `A` is the disjoint union of the
open intervals `Set.Ioo s t` over its gaps. Prove (`exists_isClosed_forall_eq_iff`; Brazas,
Lemma 3 and Proposition 2, in the dual language of families of open intervals; the closed-set
form is Börger's):

- There is a closed `A ⊆ unitInterval` with `0 ∈ A` and `1 ∈ A` such that for all `s < t` in
  `A`: `f s = f t` if and only if `Set.Ioo s t ∩ A = ∅`.

So `f` takes equal values at the two ends of every gap of `A`, and at no other pair of distinct
points of `A`.

Route. Let `𝒮` be the collection of closed sets `A` containing `0` and `1` with `f s = f t` for
every gap `s < t` of `A`. It contains `unitInterval`, which has no gaps.

1. *Chains have lower bounds.* Let `𝒞 ⊆ 𝒮` be a nonempty chain for inclusion and `A∞` its
   intersection, a closed set containing `0` and `1`. Let `s < t` be a gap of `A∞`, and let
   `0 < η < (t − s)/2`. The compact interval `[s + η, t − η]` is covered by the complements of
   the members of `𝒞`, which form a chain of open sets, so it is disjoint from a single `A ∈ 𝒞`.
   Let `s_η` be the greatest element of `A ∩ [s, s + η]` and `t_η` the least element of
   `A ∩ [t − η, t]`; these sets contain `s` and `t`, since `A∞ ⊆ A`. Then `s_η < t_η` is a gap
   of `A`, so `f s_η = f t_η`. As `η → 0`, `s_η → s` and `t_η → t`; by continuity of `f` and
   uniqueness of limits in the Hausdorff space `X`, `f s = f t`. So `A∞ ∈ 𝒮`.
2. By Zorn's lemma (`zorn_superset`) `𝒮` has a minimal element `A`.
3. *Minimality gives the equivalence.* Let `s < t` in `A` with `f s = f t`, and put
   `A' = A \ Set.Ioo s t`. It is closed and contains `0` and `1`. A gap `u < v` of `A'` is
   either a gap of `A`, or contains a point of `A ∩ Set.Ioo s t` and then, since `s` and `t`
   belong to `A'` and do not lie strictly between `u` and `v`, equals the pair `s < t`. In both
   cases `f u = f v`, so `A' ∈ 𝒮`, and minimality gives `A' = A`, that is,
   `Set.Ioo s t ∩ A = ∅`. The converse implication is the definition of `𝒮`.

Record also: for the set `A` of the statement, if `f 0 ≠ f 1` the closed intervals
`Set.Icc s t` over the gaps `s < t` of `A` are pairwise disjoint and none is all of
`unitInterval`. (If two of them shared an endpoint, `s < t` and `t < u`, then
`f s = f t = f u` while `t ∈ Set.Ioo s u ∩ A`.)

**Checks.**
- If `f` is injective, `A = unitInterval` is the only possibility. If `f 0 = f 1`, the set
  `A = {0, 1}` qualifies: the whole path is one loop.
- The set `A` is not unique. For the path in `ℝ` that runs from `0` to `1`, back to `0` and
  again to `1` at constant speed, so that `f (1/3) = f 1 = 1` and `f 0 = f (2/3) = 0`, both
  `A = [0, 1/3] ∪ {1}` and `A = {0} ∪ [2/3, 1]` satisfy the statement.
- For a path that winds twice around a circle from `p` to `q ≠ p`, each admissible `A` omits an
  open interval of parameters on which the path makes one full turn.
- A closed set whose gaps carry loops need not satisfy the equivalence: for the path of the
  second Check, `A = unitInterval` has no gaps, but `f 0 = f (2/3)`. Minimality is what removes
  every loop.

*Needs:* Mathlib `zorn_superset`, `IsCompact.elim_directed_cover`, `tendsto_nhds_unique`.
(Proved here, after Brazas and Börger.)

### 3.2 A path contains an arc

Prove (`exists_injective_path_range_subset`; Brazas, Theorem 1 and its proof; Willard,
Corollary 31.6, by another route):

- If `γ : Path x y` in a Hausdorff space and `x ≠ y`, there is `γ' : Path x y` with
  `Function.Injective γ'` and `Set.range γ' ⊆ Set.range γ`.

Route. Apply 3.1 to `f = γ` and let `A` be the resulting set. Since `γ 0 ≠ γ 1`, 2.1 applies to
the family of intervals `Set.Icc s t` over the gaps of `A`, and gives a collapsing map `q`.
Define `f̃ : unitInterval → X` to be `γ` on `A` and, on each `Set.Icc s t` over a gap, the
constant `γ s = γ t`.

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
- The Hausdorff hypothesis is needed. In the line with two origins, `ℝ` with the point `0`
  doubled into `0₁` and `0₂`, the path that runs from `0₁` to `1` and back to `0₂` joins the two
  origins. No injective path does: its composition with the folding map to `ℝ` would vanish
  only at the two ends, hence have constant sign in between and take some value twice, at two
  points where the folding map is injective.

*Needs:* 2.1, 3.1; Mathlib `Topology.IsQuotientMap.continuous_iff`. (Proved here, after
Brazas.)

## Layer 4: arcs and arcwise connectedness

In this layer `X` is a Hausdorff space.

### 4.1 Arcs

Prove:

- *Embedding.* An injective path `γ : Path x y` is a closed embedding
  (`Continuous.isClosedEmbedding`); it induces a homeomorphism `unitInterval ≃ₜ Set.range γ`
  carrying `0` to `x` and `1` to `y`, and `x ≠ y`.
- *Arcs are the copies of the interval.* A set `A ⊆ X` is the range of an injective path if and
  only if `Nonempty (unitInterval ≃ₜ A)` (`exists_injective_path_range_eq_iff`). The path
  reversed, `γ.symm`, is injective when `γ` is.
- *Subarcs.* If `γ : Path x y` is injective and `s < t` in `unitInterval`, then
  `γ.subpath s t` is an injective path from `γ s` to `γ t` with range `γ '' Set.Icc s t`
  (`Path.range_subpath_of_le`).
- *Concatenation.* If `γ : Path x y` and `δ : Path y z` are injective and
  `Set.range γ ∩ Set.range δ = {y}`, then `γ.trans δ` is injective, with range
  `Set.range γ ∪ Set.range δ` (`Path.trans_range`). By induction, a finite chain of injective
  paths, consecutive ones meeting only at the common end and the others not at all, concatenates
  to an injective path.
- *First hitting.* If `γ : Path x y` is injective, `K ⊆ X` is closed, `x ∉ K` and
  `Set.range γ` meets `K`, then there are `z ∈ K` and an injective `γ' : Path x z` with
  `Set.range γ' ⊆ Set.range γ` and `Set.range γ' ∩ K = {z}`
  (`exists_injective_subpath_inter_eq_singleton`). Route: `t₀` is the least element of the
  closed nonempty set `γ ⁻¹' K`, it is positive, and `γ' = γ.subpath 0 t₀`.

**Checks.**
- A constant path is not injective, and a loop `γ : Path x x` never is.
- The figure eight is not an arc: removing its double point leaves four components, removing
  an interior point of an arc leaves two.
- In the concatenation statement the hypothesis on the intersection is needed: `γ.trans γ.symm`
  is a loop.
- In the first-hitting statement `x ∉ K` is needed: if `x ∈ K` the only candidate is the constant
  path at `x`.

*Needs:* Mathlib `Continuous.isClosedEmbedding`, `Path.subpath`, `Path.range_subpath_of_le`,
`Path.trans_range`, `Path.symm`. (Proved here.)

### 4.2 Arcwise connectedness

Prove (Willard, Corollary 31.6; Brazas, Theorem 1):

- If `Joined x y` and `x ≠ y`, there is an injective `γ : Path x y`
  (`Joined.exists_injective_path`).
- If `JoinedIn F x y` and `x ≠ y`, there is an injective `γ : Path x y` with `Set.range γ ⊆ F`
  (`JoinedIn.exists_injective_path`). In particular any two distinct points of a set `F` with
  `IsPathConnected F` are joined by an arc inside `F`.
- A path-connected Hausdorff space is arcwise connected: for `[PathConnectedSpace X]` and
  `x ≠ y` there is an injective `γ : Path x y` (`exists_injective_path`).
- *The local form.* If `X` is moreover a `LocallyPathConnectedSpace`, then for every `x` and
  every neighbourhood `U` of `x` there is a neighbourhood `V ⊆ U` of `x` such that any two
  distinct points of `V` are joined by an injective path with range in `V`
  (`exists_mem_nhds_forall_exists_injective_path`). Route: Mathlib's basis of path-connected
  neighbourhoods and the second bullet.
- If `X` is a `LocallyPathConnectedSpace` and `U ⊆ X` is open and connected, any two distinct
  points of `U` are joined by an injective path with range in `U`
  (`IsOpen.isConnected_iff_isPathConnected`).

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
  images of paths, for instance in a Peano curve's image.
- The line with two origins is path-connected and locally path-connected, and its two origins
  are joined by no arc (3.2): the Hausdorff hypothesis is needed throughout.

*Needs:* 3.2, 4.1; Mathlib `Joined`, `JoinedIn`, `IsPathConnected`, `PathConnectedSpace`,
`LocallyPathConnectedSpace`, `IsOpen.isConnected_iff_isPathConnected`. (Proved here.)

## Scope and ownership

This roadmap owns: Cantor's order characterisations of `[0, 1]` and of `ℝ`; collapsing maps of
the interval; the theorem that a path between distinct points of a Hausdorff space contains an
arc between them; and its direct consequences for path-connected and locally path-connected
Hausdorff spaces, together with the elementary calculus of injective paths (subarcs,
concatenation, first hitting).

It introduces no predicate for arcs. Tau Ceti's existing statements about arcs are phrased with
injective paths, and 4.1 proves the equivalence with "homeomorphic to `unitInterval`", so that a
library that names that property can use every statement here.

Not in this roadmap: the Hahn–Mazurkiewicz theorem and Peano continua (a compact connected
locally connected metric space is a continuous image of the interval, and is arcwise connected
without a path being given); the characterisations of the arc and of the simple closed curve by
cut points; the arcwise connectedness of connected open subsets of locally connected complete
metric spaces; dendrites and other one-dimensional continua; and the weakening of the Hausdorff
hypothesis to the closedness of images of paths. These are continuum theory, and none is used
here.

## Exact supplier contracts

### From Mathlib

- `Order.iso_of_countable_dense` (`Mathlib.Order.CountableDenseLinearOrder`): two countable,
  nonempty, densely ordered linear orders without least or greatest element are order
  isomorphic.
- `StrictMono.orderIsoOfSurjective` (`Mathlib.Order.Hom.Set`); `OrderIso.toHomeomorph`,
  `Monotone.continuous_of_surjective` (`Mathlib.Topology.Order.MonotoneContinuity`);
  `orderTopology_of_ordConnected`.
- `CompleteLinearOrder`, `ConditionallyCompleteLinearOrder`, `DenselyOrdered`, and the
  `CompleteLinearOrder` instance on `Set.Icc a b` (`Mathlib.Order.CompleteLatticeIntervals`);
  `exists_rat_btwn`.
- `zorn_superset` (`Mathlib.Order.Zorn`); `IsCompact.elim_directed_cover`;
  `tendsto_nhds_unique`.
- `Topology.IsQuotientMap.of_surjective_continuous`, `Continuous.isClosedEmbedding`
  (`Mathlib.Topology.Separation.Hausdorff`); `Topology.IsQuotientMap.continuous_iff`
  (`Mathlib.Topology.Maps.Basic`).
- `unitInterval`, `Path`, `Path.symm`, `Path.trans`, `Path.trans_range`
  (`Mathlib.Topology.Path`); `Path.subpath`, `Path.range_subpath_of_le`
  (`Mathlib.Topology.Subpath`).
- `Joined`, `JoinedIn`, `IsPathConnected`, `IsPathConnected.joinedIn`, `PathConnectedSpace`
  (`Mathlib.Topology.Connected.PathConnected`); `LocallyPathConnectedSpace`,
  `IsOpen.isConnected_iff_isPathConnected`
  (`Mathlib.Topology.Connected.LocallyPathConnected`).

### From Tau Ceti

- Nothing is consumed. The vocabulary of arcs as ranges of injective paths is that of
  `TauCeti.isJordanCurve_range_union_range_of_inter_eq_pair`
  (`TauCeti.Topology.JordanCurve.Path`) and
  `TauCeti.IsJordanCurve.subsingleton_or_exists_injective_path`
  (`TauCeti.Topology.JordanCurve.Subcontinuum`).

## References

- J. Brazas, *Constructing arcs from paths using Zorn's Lemma*, arXiv:2207.07242; published as
  *Constructing arcs from paths by collapsing subloops*, Rocky Mountain J. Math. 54 (2024),
  no. 4, 965 ff. Theorem 1, Remark 2, Proposition 2, Lemma 3 (numbering of the arXiv version).
- R. Börger, *How to make a path injective*, in: Recent Developments of General Topology and
  its Applications, International Conference in Memory of Felix Hausdorff (Berlin, 1992),
  57–59.
- S. Willard, *General Topology*, Addison-Wesley, 1970. Corollary 31.6.
- J. G. Hocking, G. S. Young, *Topology*, Addison-Wesley, 1961. Chapter 2 (the arc as an
  ordered continuum) and Chapter 3 (arcwise connectedness).
- S. B. Nadler, *Continuum Theory: An Introduction*, Marcel Dekker, 1992. Theorem 8.23.
- G. Cantor, *Beiträge zur Begründung der transfiniten Mengenlehre*, Math. Ann. 46 (1895),
  481–512 (the order types of the rationals and of the linear continuum).
