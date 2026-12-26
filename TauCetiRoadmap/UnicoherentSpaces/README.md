# Roadmap: unicoherent spaces

**Summary.** A topological space is *unicoherent* when it is connected and, whenever two closed
connected sets cover it, their intersection is connected. The real line, the plane and every
nonempty convex set in a locally convex real topological vector space are unicoherent; the circle is
not, since its two closed half-circles meet in two points. Unicoherence is the form in which
point-set arguments use "the space has no hole": it gives connectedness of an intersection or of a
boundary without a Jordan curve theorem.

This roadmap introduces the predicate and proves the following. Two criteria: a connected space
is unicoherent if every double cover that is trivial over each of two open sets covering the
space is trivial (stated with locally constant functions to `ℤ/2`), and a connected normal space
is unicoherent if every continuous map to the circle has a continuous logarithm (Eilenberg).
Every simply connected, locally path-connected space is unicoherent; no separation axiom is
assumed. In a unicoherent space, a connected set with connected complement has a connected
frontier, and so does every component of the complement of a connected set. In a unicoherent,
locally connected space the Phragmén–Brouwer property holds: if `A` and `B` are disjoint closed
sets and two points lie in one component of the complement of `A` and in one component of the
complement of `B`, then they lie in one component of the complement of `A ∪ B`. It follows that
two open connected sets covering such a space have a connected intersection. The image of a
unicoherent space under a continuous closed surjection with connected fibres is unicoherent.

The converses are proved as well. A connected, locally connected space is unicoherent if and only if
every component of the complement of a closed connected set has a connected frontier, and if and
only if it has the Phragmén–Brouwer property (a connected normal space with that property is
unicoherent as well). In a unicoherent, locally connected space every cocycle for a cover by two
open sets, with values in a discrete abelian group, is a coboundary; for connected, locally
connected spaces this is again equivalent to unicoherence. From this: every continuous map from such
a space to the circle has a continuous logarithm, the product of two unicoherent, locally connected
spaces is unicoherent, and a retract of a unicoherent, locally connected space is unicoherent. No
separation axiom is used for products and retracts. Spheres of dimension at least two are
unicoherent because they are simply connected. Two statements on separation by a component are
included: in a unicoherent, locally path-connected space, if a closed set separates two points, so
does one of its components; and in a unicoherent, locally connected space, if the complement of an
open set is not connected, neither is the complement of one of its components.

It builds on Mathlib's connectedness, covering maps and simply connected spaces, and on Tau
Ceti's lemmas about frontiers of connected components. Tau Ceti's plane separation theory has
Janiszewski's theorems for closed subsets of the plane under boundedness hypotheses; the
Phragmén–Brouwer property here is the general-space form of the first one for disjoint closed
sets only. The plane theorems, which allow the two sets to meet, stay with Tau Ceti and are not
restated.

Layer 0 is the definition and its basic forms. Layer 1 is the criteria, the theorem on simply
connected spaces, and the examples. Layer 2 is the theorems on frontiers. Layer 3 is the
Phragmén–Brouwer property, its converse and separation by a component. Layer 4 is images under
closed monotone maps. Layer 5 is continuous logarithms, with products, retracts and spheres.

## Conventions

- `UnicoherentSpace X` is a class extending `ConnectedSpace X`. Its field is stated with
  `IsPreconnected`, so that an empty set needs no separate case; §0.2 gives the form with
  `IsConnected`.
- "Component" means `connectedComponentIn`. The component of `x` in `sᶜ` is empty when `x ∈ s`,
  and the statements of Layer 2 with conclusion `IsPreconnected` hold in that case as well; those
  with conclusion `IsConnected` assume `x ∉ s`.
- Hypotheses are those of the statements below and no more. No Hausdorff or compactness assumption
  appears anywhere. Normality appears only where a circle-valued or open-set separation of two
  closed sets is built: §1.5, the second statement of §3.5, and the equivalence of §5.3.
- Theorems about `IsPreconnected` and `IsConnected` sets are stated in those namespaces, for dot
  notation.

## Layer 0: the definition

### 0.1 The class
Define `UnicoherentSpace X`: `X` is connected, and for closed preconnected sets `s`, `t` with
`s ∪ t = univ` the set `s ∩ t` is preconnected. The class field has its own name
(`isPreconnected_inter` in `Suggested.lean`); prove from it the theorem
`IsPreconnected.inter_of_union_eq_univ`, which is the form to use, in dot notation.

*Needs:* Mathlib `ConnectedSpace`, `IsPreconnected`.

### 0.2 Connected sets
Prove `IsConnected.inter_of_union_eq_univ`: for closed connected `s`, `t` with `s ∪ t = univ` in a
unicoherent space, `s ∩ t` is connected; the intersection is nonempty because the space is
connected. Prove `unicoherentSpace_iff_isConnected_inter`: `X` is unicoherent if and only if it is
connected and every two closed connected sets covering it have a connected intersection.

*Needs:* §0.1.

### 0.3 Homeomorphisms
Prove `Homeomorph.unicoherentSpace` and `Homeomorph.unicoherentSpace_iff`: unicoherence is
invariant under homeomorphisms.

*Needs:* §0.1.

### 0.4 The form used in proofs
Prove `IsClosed.isPreconnected_iff_forall_disjoint`: a closed set is preconnected if and only if
it is not the union of two disjoint nonempty closed sets. This is Mathlib's
`isPreconnected_iff_subset_of_fully_disjoint_closed` restated in the form used below; prove it
from that lemma or from `isPreconnected_closed_iff`. Prove
`UnicoherentSpace.of_forall_not_disjoint`: a connected space is unicoherent if the intersection
of two closed preconnected sets covering it is never such a union. Every criterion in this
roadmap is proved through this statement.

*Needs:* §0.1; Mathlib `isPreconnected_iff_subset_of_fully_disjoint_closed`.

## Layer 1: criteria and examples

### 1.1 The cocycle criterion
Prove `UnicoherentSpace.of_forall_exists_continuousOn_eq_add`. Let `X` be connected. Suppose that
for all open `U`, `V` with `U ∪ V = univ` and every `g : X → ZMod 2` continuous on `U ∩ V` there
are `a`, `b : X → ZMod 2`, continuous on `U` and on `V`, with `b = a + g` on `U ∩ V`. Then `X` is
unicoherent.

Proof. Let `s`, `t` be closed and preconnected with `s ∪ t = univ`, and suppose `s ∩ t` is the
union of disjoint closed sets `C`, `D`, both nonempty. Take `U = Dᶜ`, `V = Cᶜ` and `g` the
indicator of `t \ s`, which is locally constant off `s ∩ t`, hence on `U ∩ V`. With `a`, `b` as in
the hypothesis, the function equal to `a` off `D` and to `b` on `D` is continuous on `s`, and the
function equal to `a` off `D` and to `b + 1` on `D` is continuous on `t`. Each is constant on its
preconnected set. Comparing the values at a point of `C` and at a point of `D` gives `0 = 1`.

*Needs:* §0.1, §0.4.

### 1.2 Simply connected spaces
Prove `exists_continuousOn_eq_add_of_simplyConnectedSpace`: a simply connected, locally
path-connected space satisfies the hypothesis of §1.1. The functions `g` on `U ∩ V` are the
transition functions of a double cover of `X` that is trivial over `U` and over `V`; by the
lifting criterion for covering maps the identity of `X` lifts to it, and the section read in the
two trivialisations gives `a` and `b`. Deduce the instance `SimplyConnectedSpace.unicoherentSpace`
with low priority.

*Needs:* §1.1; Mathlib `SimplyConnectedSpace`, `LocallyPathConnectedSpace`, `FiberBundleCore`,
`IsCoveringMap.existsUnique_continuousMap_lifts`.

### 1.3 Convex sets
Prove `Convex.unicoherentSpace`: a nonempty convex set in a locally convex real topological vector
space is unicoherent, as a subtype.

*Needs:* §1.2; Mathlib `Convex.contractibleSpace`, `Convex.locallyPathConnectedSpace`.

**Checks.** `UnicoherentSpace ℝ` and `UnicoherentSpace ℂ` are found by instance search.

### 1.4 The circle
Prove `not_unicoherentSpace_circle`: `Circle` is not unicoherent. The images of `[0, π]` and
`[-π, 0]` under `Circle.exp` are closed, connected and cover the circle, and their intersection
is `{1, -1}`.

*Needs:* §0.1; Mathlib `Circle.exp`.

**Checks.** This is the test that the predicate is not vacuous: a connected, locally
path-connected space that fails it.

### 1.5 Eilenberg's criterion
Prove `UnicoherentSpace.of_forall_exists_exp_eq`: let `X` be connected and normal, and suppose
every continuous `f : X → Circle` is `Circle.exp ∘ g` for a continuous `g : X → ℝ`. Then `X` is
unicoherent.

Proof. Let `s`, `t` be closed and preconnected with `s ∪ t = univ`, and suppose `s ∩ t` is the
union of disjoint closed sets `C`, `D`, both nonempty. Urysohn's lemma gives a continuous
`φ : X → ℝ` equal to `0` on `C` and `1` on `D`. The map equal to `exp (π φ)` on `s` and to
`exp (-π φ)` on `t` is well defined and continuous. If `g` is a logarithm of it, then
`(g - π φ) / 2π` is integer-valued on `s` and `(g + π φ) / 2π` on `t`, so each is constant on its
set. Comparing a point of `C` with a point of `D` gives `π = -π`.

*Needs:* §0.1, §0.4; Mathlib `exists_continuous_zero_one_of_isClosed`, `Circle.exp`.

Neither this criterion nor §1.1 is stated as a consequence of the other. §1.1 asks for no
separation axiom; §1.5 needs normality, to build the circle-valued map.

## Layer 2: frontiers

### 2.1 Complements of complementary components
Prove `IsPreconnected.compl_connectedComponentIn_compl`: in a preconnected space, if `s` is
preconnected then the complement of each component of `sᶜ` is preconnected. It follows from
`IsPreconnected.union_of_compl_eq_union`: if `c` is preconnected in a preconnected space and `cᶜ`
is the union of two sets `a`, `b`, neither meeting the closure of the other, then `c ∪ b` is
preconnected. Neither statement uses unicoherence.

*Needs:* Mathlib `connectedComponentIn`.

### 2.2 Sets with connected complement
Prove `IsPreconnected.frontier_of_compl`: in a unicoherent space, if `s` and `sᶜ` are
preconnected then `frontier s` is preconnected. Proof: `frontier s = closure s ∩ closure sᶜ`, and
the two closures are closed, preconnected and cover the space.

*Needs:* §0.1.

### 2.3 Frontiers of complementary components
Prove `IsPreconnected.frontier_connectedComponentIn_compl`: in a unicoherent space, if `s` is
preconnected then the frontier of each component of `sᶜ` is preconnected, by §2.1 and §2.2.
Neither closedness of `s` nor local connectedness of the space is assumed. Prove
`IsConnected.frontier_connectedComponentIn_compl`: if moreover `s` is nonempty and `x ∉ s`, the
frontier of the component of `x` is connected.

*Needs:* §2.1, §2.2; Tau Ceti `TauCeti.nonempty_frontier_connectedComponentIn_compl`.

**Checks.** In `ℂ` with `s` a closed disc, the only component of `sᶜ` has the circle as frontier.
In `Circle` the conclusion fails: for `s` a closed arc with more than one point which is not
the whole circle, `sᶜ` is an open arc and its frontier is
two points. So unicoherence cannot be dropped.

### 2.4 The two sides of a closed set
Prove `exists_isClosed_sides`: in a connected, locally connected space let `s` be a nonempty
closed set and `h`, `k` disjoint closed subsets of `s` such that the frontier of every component
of `sᶜ` lies in `h` or in `k`. Then there are disjoint closed sets `a`, `b` with `sᶜ ⊆ a ∪ b`,
`a ∩ s = h` and `b ∩ s = k`.

Proof. Let `a` be `h` together with the components of `sᶜ` whose frontier lies in `h`. Its
complement is open: a point of `s \ h` has a connected open neighbourhood `N` missing `h`, and a
component `W` of the first kind meeting `N` would give a point of `N ∩ frontier W ⊆ h`; a point
of a component of the other kind has that component as a neighbourhood. The frontier of a
component is nonempty, so no component is of both kinds.

*Needs:* Mathlib `nonempty_frontier_iff`, `IsPreconnected.subset_of_closure_inter_subset`.

### 2.5 The converse of the frontier theorem
Prove `UnicoherentSpace.of_forall_isPreconnected_frontier`: a connected, locally connected space in
which every component of the complement of a closed preconnected set has a preconnected frontier is
unicoherent; and the equivalence `unicoherentSpace_iff_forall_isPreconnected_frontier`. Both follow
from `exists_not_isPreconnected_frontier_connectedComponentIn_compl`: in a connected, locally
connected space, if `s`, `t` are closed and cover the space, `t` is preconnected and `s ∩ t` is the
union of disjoint nonempty closed sets `h`, `k`, then some component of `sᶜ` has a frontier which is
not preconnected. Proof: otherwise each such frontier lies in `h` or in `k`, and §2.4 splits `t`
into two closed pieces.

*Needs:* §0.4, §2.3, §2.4; Tau Ceti `TauCeti.frontier_connectedComponentIn_compl_subset_frontier`.

### 2.6 Complements of open sets
Prove `exists_not_isPreconnected_compl_connectedComponentIn`: in a unicoherent, locally connected
space, if a closed set `s` is not preconnected then `(connectedComponentIn sᶜ x)ᶜ` is not
preconnected for some `x ∉ s`. Proof: §2.5 with `t = univ`, then §2.2.

*Needs:* §0.4, §2.2, §2.5.

## Layer 3: separation

**Hypotheses.** §§3.1–3.4 assume a unicoherent, locally connected space; §3.5 and §3.6 state
their own hypotheses.

### 3.1 The Phragmén–Brouwer property
Prove `mem_connectedComponentIn_compl_union`: let `a`, `b` be disjoint closed sets and `x`, `y`
points. If `y` is in the component of `x` in `aᶜ` and in the component of `x` in `bᶜ`, then `y`
is in the component of `x` in `(a ∪ b)ᶜ`.

Proof. Suppose not. Let `u` be the component of `x` in `(a ∪ b)ᶜ`; it is open and its frontier lies
in `a ∪ b`. Since `y ∉ u` and `y ∉ a ∪ b`, and `closure u = u ∪ frontier u`, `y ∉ closure u`. Let
`v` be the component of `y` in `(closure u)ᶜ`; it is open, `x ∉ v`, and its frontier lies in
`frontier u ⊆ a ∪ b`. By §2.3 applied to `closure u`, `frontier v` is preconnected, so it lies in
`a` or in `b`, say in `a`. Then `v ∩ aᶜ` is closed and open in `aᶜ`, so the component of `x` in
`aᶜ`, which contains `y ∈ v`, lies in `v`; this contradicts `x ∉ v`.

*Needs:* §2.3; Tau Ceti `TauCeti.frontier_connectedComponentIn_compl_subset_frontier`.

### 3.2 Unions of non-separating closed sets
Prove `IsPreconnected.compl_union`: if `a`, `b` are disjoint closed sets and `aᶜ`, `bᶜ` are
preconnected, then `(a ∪ b)ᶜ` is preconnected.

*Needs:* §3.1.

### 3.3 Open covers
Prove `IsPreconnected.inter_of_isOpen_of_union_eq_univ`: two open preconnected sets `s`, `t` with
`s ∪ t = univ` have a preconnected intersection. Apply §3.2 to `sᶜ` and `tᶜ`.

*Needs:* §3.2.

### 3.4 Disjoint sets with nested frontiers
Prove `IsPreconnected.frontier_of_frontier_subset`: if `s`, `t` are disjoint and preconnected and
`frontier s ⊆ frontier t`, then `frontier s` is preconnected. Proof: for `t` nonempty,
`frontier s` equals the frontier of the component of `sᶜ` containing `t`.

*Needs:* §2.3; Tau Ceti `TauCeti.frontier_connectedComponentIn_compl_subset_frontier`.

### 3.5 The converse
Prove `UnicoherentSpace.of_forall_mem_connectedComponentIn_compl_union_of_locallyConnectedSpace`:
a connected, locally connected space with the property of §3.1 is unicoherent; with §3.1 this is
the equivalence `unicoherentSpace_iff_forall_mem_connectedComponentIn_compl_union`. Proof: by
§2.5 it is enough that the frontier of a component `w` of the complement of a closed connected
set is not the union of disjoint nonempty closed sets `h`, `k`. Let `e` be a component of the
complement of `closure w`; its frontier lies in `h ∪ k`. If it met both, say at `z₁ ∉ h` and
`z₂ ∉ k`, the connected set `w ∪ {z₁} ∪ e` would join `w` to `e` off `h` and `w ∪ {z₂} ∪ e`
off `k`, so they would be joined off `h ∪ k`, which is the frontier of `w`. So §2.4 applies to
`closure w` and splits the connected set `wᶜ` (§2.1) into two closed pieces.

*Needs:* §2.1, §2.4, §2.5, §3.1; Tau Ceti
`TauCeti.frontier_connectedComponentIn_compl_subset_frontier`.

Prove `UnicoherentSpace.of_forall_mem_connectedComponentIn_compl_union`: a connected normal space
with the property of §3.1 is unicoherent. Proof: if `s ∩ t` is the union of disjoint closed sets
`c ∋ x` and `d ∋ y`, take disjoint open `u ⊇ c`, `v ⊇ d`. The closed sets `s \ (u ∪ v)` and
`t \ (u ∪ v)` are disjoint; `t` joins `x` to `y` off the first and `s` joins them off the
second, but the complement of their union is `u ∪ v`. Local connectedness is not used.

*Needs:* §0.4; Mathlib `normal_separation`.

### 3.6 Separation by a component
Prove `exists_isPreconnected_notMem_connectedComponentIn_compl`: in a unicoherent, locally
path-connected space, if a closed set `s` separates `x` from `y` then some closed preconnected
`k ⊆ s` separates them; hence (`exists_notMem_connectedComponentIn_compl_connectedComponentIn`)
some connected component of `s` does. Proof: by Zorn's lemma take a minimal closed subset of `s`
separating `x` from `y`; the intersection of a chain still separates them, because a path from
`x` to `y` missing the intersection is compact and so misses a member of the chain. By §3.1 a
minimal separating set is not the union of two disjoint nonempty closed sets.

*Needs:* §0.4, §3.1; Mathlib `zorn_superset_nonempty`, `IsOpen.isConnected_iff_isPathConnected`.

## Layer 4: maps

### 4.1 Closed monotone images
Prove `UnicoherentSpace.of_isClosedMap`: if `X` is unicoherent and `f : X → Y` is a continuous
closed surjection whose fibres are preconnected, then `Y` is unicoherent. Proof: `f` is a
quotient map with connected fibres, so preimages of closed connected sets are connected; apply
unicoherence of `X` to the two preimages and take the image.

*Needs:* §0.1; Mathlib `Topology.IsCoinducing.isConnected_preimage_of_isClosed`,
`IsClosedMap.isQuotientMap`.

## Layer 5: cocycles and continuous logarithms

### 5.1 The sides of a component
Prove `exists_isClosed_sides_connectedComponentIn_compl_union`: in a unicoherent, locally
connected space let `p`, `q` be disjoint closed sets and `c` a component of `(p ∪ q)ᶜ`. Then
`cᶜ` is the union of disjoint closed sets `a`, `b` with `closure c ∩ a ⊆ p` and
`closure c ∩ b ⊆ q`. Proof: §2.4 for `closure c`, whose complementary components have connected
frontiers by §2.3.

*Needs:* §2.3, §2.4; Tau Ceti `TauCeti.frontier_connectedComponentIn_compl_subset_frontier`,
`Set.closure_connectedComponentIn_inter_self`.

### 5.2 The cocycle theorem
Prove `UnicoherentSpace.exists_continuousOn_eq_add`: in a unicoherent, locally connected space
let `U`, `V` be open sets covering the space, `G` an abelian group with the discrete topology and
`g : X → G` continuous on `U ∩ V`. Then there are `a`, `b : X → G`, continuous on `U` and on `V`,
with `b = a + g` on `U ∩ V`. With §1.1 this gives
`unicoherentSpace_iff_forall_exists_continuousOn_eq_add` for connected, locally connected spaces,
stated with `G = ZMod 2`: such a space is unicoherent if and only if every `ZMod 2`-valued cocycle
of a cover by two open sets is a coboundary.

Proof. Let `p = Uᶜ`, `q = Vᶜ`. Fix a base point `x₀`; exchanging `p` and `q` (and `g` and `-g`) if
necessary, `x₀ ∉ p`. A *pair* on a set `o` is given by `a`, `b : X → G` with `a` continuous on
`o \ p`, `b` continuous on `o \ q` and `b = a + g` on `o \ (p ∪ q)`; it is *normalised* if
`a x₀ = 0` and, when `x₀ ∉ q`, `b x₀ = g x₀`. Call an open connected set `o ∋ x₀` admissible if
every point `w` of `o` satisfies `w ∉ p` with its component in `pᶜ` inside `o`, or `w ∉ q` with its
component in `qᶜ` inside `o`, and there is a normalised pair on `o`. The component of `x₀` in `pᶜ`
is admissible, with the pair `0`, `g`. Admissible sets are closed under unions of chains: the
difference of two normalised pairs is a locally constant function on the smaller set, which is
connected. Let `o` be maximal (Zorn) and suppose `z ∈ closure o \ o`, say `z ∉ p`; let `c` be the
component of `z` in `pᶜ` and `x ∈ c ∩ o`. Then `x ∉ q`: otherwise the component of `x` in `pᶜ`,
which is `c`, would lie in `o`, and `z ∉ o`. Let `k` be the component of `x` in `(p ∪ q)ᶜ` and `a'`,
`b'` its sides (§5.1). The connected set `c` meets `k` and misses `closure k ∩ p`, so it misses
`a'`; `o` meets `k` and misses `closure k ∩ q` (a point of `q` in `o ∩ closure k` has its component
of `pᶜ` in `o`, and that component would be `c`), so it misses `b'`. Also `k ⊆ c` and `k ⊆ o`, since
`k` lies in the components of `x` in `pᶜ` and in `qᶜ`, one of which is inside `o`. Hence `c ∩ o = k`
is connected, `a` is constant on it, and the pair extends to `o ∪ c`. So `o` is closed, hence the
whole space.

*Needs:* §1.1, §5.1; Mathlib `zorn_subset_nonempty`, `IsPreconnected.constant`; Tau Ceti
`Set.closure_connectedComponentIn_inter_self`.

### 5.3 Continuous logarithms
Prove `exists_continuous_forall_exists_intCast` (the gluing theorem): in a unicoherent, locally
connected space let `p`, `q` be disjoint closed sets and `u`, `v` real functions, continuous on `pᶜ`
and on `qᶜ`, with `v - u` an integer at every point of `(p ∪ q)ᶜ`. Then there is a continuous `g`
with `g - u` an integer on `pᶜ` and `g - v` an integer on `qᶜ`. This is §5.2 for `G = ℤ`.
Prove `Circle.exists_continuousOn_exp_eq`: the circle minus a point has a continuous logarithm.
Prove `UnicoherentSpace.exists_exp_eq`: every continuous map `f` from a unicoherent, locally
connected space to the circle is `Circle.exp ∘ g` for a continuous `g`; apply the gluing theorem
to `p = f ⁻¹' {1}`, `q = f ⁻¹' {-1}` and the two logarithms divided by `2π`, which differ by
integers, and multiply the glued function by `2π`. Prove
`unicoherentSpace_iff_forall_exists_exp_eq` for connected, locally connected, normal spaces.

*Needs:* §1.5, §5.2; Mathlib `Circle.exp_arg`, `Complex.continuousAt_arg`.

**Checks.** The identity map of `Circle` has no continuous logarithm, and `Circle` is not
unicoherent (§1.4). So unicoherence cannot be dropped in `UnicoherentSpace.exists_exp_eq`.

### 5.4 Retracts
Prove `UnicoherentSpace.of_retraction`: if `X` is unicoherent and locally connected and
`r : C(X, Y)` has a continuous right inverse `i`, then `Y` is unicoherent. Proof: pull a cocycle
back along `r`, solve it on `X` (§5.2), compose with `i`, and apply §1.1.

*Needs:* §1.1, §5.2.

### 5.5 Products
Prove `exists_continuousOn_eq_add_prod`: fix an abelian group `G` with the discrete topology. If
every cocycle with values in `G` for a cover by two open sets of `X` and of `Y` is a coboundary and
`Y` is preconnected and locally connected, the same holds for `X × Y`. Proof: solve the cocycle on
the slice `y = y₀`, then on each slice `{x} × Y` with the values prescribed at `y₀`; for fixed `x`
the set of `y` at which the resulting pair is continuous is open, closed and contains `y₀`, because
on a box with connected second factor the functions do not depend on `y`. Prove the instance
`UnicoherentSpace.prod`: the product of two unicoherent, locally connected spaces is unicoherent.

*Needs:* §1.1, §5.2.

### 5.6 Spheres
Prove `unicoherentSpace_sphere_euclideanSpace`: the unit sphere of
`EuclideanSpace ℝ (Fin (n + 1))` is unicoherent for `2 ≤ n`.

*Needs:* §1.2; Tau Ceti `TauCeti.simplyConnectedSpace_sphere_euclideanSpace`; Mathlib
`ChartedSpace.locallyPathConnectedSpace`.

## Scope and ownership

This roadmap owns the predicate `UnicoherentSpace`, its equivalent form with connected sets, its
invariance under homeomorphisms, the criterion with disjoint closed sets (§0.4), the cocycle
criterion, unicoherence of simply connected locally path-connected spaces and of convex sets, the
non-example of the circle, Eilenberg's criterion, the two lemmas on complements of preconnected sets
(§2.1), connectedness of frontiers in unicoherent spaces and its converse, complements of open sets
(§2.6), the two-sides lemmas (§2.4, §5.1), the Phragmén–Brouwer property with its converse, unions
of non-separating closed sets (§3.2), the open-cover form, disjoint sets with nested frontiers
(§3.4), separation by a component, closed monotone images, the cocycle theorem (§5.2), the gluing
theorem (§5.3), the continuous logarithm on the circle minus a point (§5.3), continuous logarithms
of circle-valued maps on unicoherent locally connected spaces, and unicoherence of products,
retracts and spheres.

Janiszewski's second theorem for the plane ("if `s`, `t` are closed connected, `s ∩ t` is bounded
and `(s ∪ t)ᶜ` is connected, then `s ∩ t` is connected", in
`TauCeti.Analysis.Complex.PlaneSeparation.Basic`) is not a consequence of unicoherence: in the
closed unit disc, two closed half-circles have a connected complement of their union and meet in two
points. So this roadmap does not own Janiszewski's theorems for the plane or anything stated with
bounded subsets of `ℂ` (the modules under `TauCeti/Analysis/Complex/PlaneSeparation/`), the Jordan
curve theorem, or continuous logarithms of `ℂˣ`-valued maps on subsets of the plane (the modules
under `TauCeti/Analysis/Complex/ContinuousLog/`). The boundary with that theory: Tau Ceti's
`HasContinuousLogOn g S` is about a complex-valued `g` and a complex logarithm on a subset `S`, and
`IsSimplyConnected.hasContinuousLogOn` gives it for a continuous nonvanishing `g` on an open simply
connected subset of a locally path-connected space. §5.3 is stated for `C(X, Circle)` and a real
logarithm on the whole of a unicoherent, locally connected space, with no simple connectedness, and
no target here is stated with `HasContinuousLogOn`.

## Exact supplier contracts

### From Mathlib
`ConnectedSpace`, `IsPreconnected`, `IsConnected`, `connectedComponentIn`,
`LocallyConnectedSpace`, `SimplyConnectedSpace`, `LocallyPathConnectedSpace`, `FiberBundleCore`,
`IsCoveringMap`, `IsCoveringMap.existsUnique_continuousMap_lifts`, `Convex.contractibleSpace`,
`Convex.locallyPathConnectedSpace`, `Circle.exp`,
`isPreconnected_iff_subset_of_fully_disjoint_closed`, `isPreconnected_closed_iff`,
`exists_continuous_zero_one_of_isClosed`, `Topology.IsCoinducing.isConnected_preimage_of_isClosed`,
`IsClosedMap.isQuotientMap`, `normal_separation`, `zorn_subset_nonempty`, `zorn_superset_nonempty`,
`IsOpen.isConnected_iff_isPathConnected`, `Complex.continuousAt_arg`, `Circle.exp_arg`,
`ChartedSpace.locallyPathConnectedSpace`, `nonempty_frontier_iff`,
`IsPreconnected.subset_of_closure_inter_subset`, `IsPreconnected.constant`.

### From Tau Ceti
`TauCeti.Topology.ConnectedComponents`:
`TauCeti.frontier_connectedComponentIn_compl_subset_frontier`,
`TauCeti.nonempty_frontier_connectedComponentIn_compl`,
`Set.closure_connectedComponentIn_inter_self`.

`TauCeti.AlgebraicTopology.Sphere.SimplyConnected`:
`TauCeti.simplyConnectedSpace_sphere_euclideanSpace`.

## References

- Isabelle/HOL, `HOL-Analysis.Further_Topology`, sections "Unicoherence (closed)", "Several common
  variants of unicoherence" and "Some separation results": versions for subsets of Euclidean space
  of §0.1, §0.3, §1.2, §1.3, §1.5, §2.2, §2.3, §2.6, §§3.1–3.4, §3.6 and §4.1 (`unicoherent`,
  `homeomorphic_unicoherent`, `simply_connected_imp_Borsukian`, `Borsukian_imp_unicoherent`,
  `convex_imp_unicoherent`, `connected_frontier_simple`, `connected_frontier_component_complement`,
  `connected_frontier_disjoint`, `separation_by_Un_closed_pointwise`, `separation_by_Un_closed`,
  `open_unicoherent_UNIV`, `unicoherent_monotone_image_compact`,
  `separation_by_component_closed_pointwise`, `separation_by_component_open`). These lemmas do not
  cover the converses (§2.5, §3.5) or Layer 5.
