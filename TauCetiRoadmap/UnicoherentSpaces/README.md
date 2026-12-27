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
included, both for unicoherent, locally connected spaces: if a closed set separates two points, so
does one of its components; and if the complement of an open set is not connected, neither is the
complement of one of its components. In such a space, a closed set which is minimal among the
closed sets separating two points is connected.

The definition can be given with open sets: a connected, locally connected space is unicoherent if
and only if two open connected sets covering it always have a connected intersection (Stone). In a
unicoherent, locally connected space, two open connected sets which meet and have disjoint
frontiers have a connected intersection. Two theorems on unions close the list: a space covered by
two closed, or two open, unicoherent locally connected subspaces with a connected intersection is
unicoherent, and so is a locally connected space covered by a nonempty directed family of open
unicoherent subspaces.

It builds on Mathlib's connectedness, covering maps and simply connected spaces, and on Tau
Ceti's lemmas about frontiers of connected components. Tau Ceti's plane separation theory has
Janiszewski's theorems for closed subsets of the plane under boundedness hypotheses; the
Phragmén–Brouwer property here is the general-space form of the first one for disjoint closed
sets only. The plane theorems, which allow the two sets to meet, stay with Tau Ceti and are not
restated.

Layer 0 is the definition and its basic forms. Layer 1 is the criteria, the theorem on simply
connected spaces, and the examples. Layer 2 is the theorems on frontiers. Layer 3 is the
Phragmén–Brouwer property, its converse, separation by a component and the definition with open
sets. Layer 4 is images under closed monotone maps. Layer 5 is continuous logarithms, with
products, retracts, spheres and unions.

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

Two facts about a component `C` of `sᶜ` are used below and are not targets. The *frontier
inclusion*: in a locally connected space `frontier C ⊆ frontier s`, for every set `s`. Indeed Tau
Ceti's `TauCeti.frontier_connectedComponentIn_subset_compl_interior`, applied to `sᶜ`, gives
`frontier C ⊆ closure s`, and `C ⊆ sᶜ` gives `frontier C ⊆ closure sᶜ`. The *nonempty frontier*:
in a preconnected space, if `s` is nonempty and `C` is the component of a point outside `s`, then
`frontier C` is nonempty, by Mathlib's `nonempty_frontier_iff`, since `C` is nonempty and misses
`s`.

*Needs:* Mathlib `connectedComponentIn`, `nonempty_frontier_iff`; Tau Ceti
`TauCeti.frontier_connectedComponentIn_subset_compl_interior`.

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

*Needs:* §2.1 (also for the nonempty frontier), §2.2.

**Checks.** In `ℂ` with `s` a closed disc, the only component of `sᶜ` has the circle as frontier.
In `Circle` the conclusion fails: for `s` a closed arc with more than one point which is not
the whole circle, `sᶜ` is an open arc and its frontier is
two points. So unicoherence cannot be dropped.

### 2.4 The two sides of a closed set
Prove `exists_isClosed_sides`: in a connected, locally connected space let `s` be a closed
set and `h`, `k` disjoint closed subsets of `s` such that the frontier of every component
of `sᶜ` lies in `h` or in `k`. Then there are disjoint closed sets `a`, `b` with `sᶜ ⊆ a ∪ b`,
`a ∩ s = h` and `b ∩ s = k`.

Proof. Let `a` be `h` together with the components of `sᶜ` whose frontier lies in `h`. Its
complement is open: a point of `s \ h` has a connected open neighbourhood `N` missing `h`, and a
component `W` of the first kind meeting `N` would give a point of `N ∩ frontier W ⊆ h`; a point
of a component of the other kind has that component as a neighbourhood. If `s` is nonempty,
the frontier of a component is nonempty (§2.1), so no component is of both kinds. If `s` is empty,
take `a = univ` and `b = ∅`.

*Needs:* §2.1 (the nonempty frontier); Mathlib `IsPreconnected.subset_of_closure_inter_subset`.

### 2.5 The converse of the frontier theorem
Prove `UnicoherentSpace.of_forall_isPreconnected_frontier`: a connected, locally connected space in
which every component of the complement of a closed preconnected set has a preconnected frontier is
unicoherent; and the equivalence `unicoherentSpace_iff_forall_isPreconnected_frontier`. Both follow
from `exists_not_isPreconnected_frontier_connectedComponentIn_compl`: in a connected, locally
connected space, if `s`, `t` are closed and cover the space, `t` is preconnected and `s ∩ t` is the
union of disjoint nonempty closed sets `h`, `k`, then some component of `sᶜ` has a frontier which is
not preconnected. Proof: otherwise each such frontier lies in `h` or in `k`, and §2.4 splits `t`
into two closed pieces.

*Needs:* §0.4, §2.1 (the frontier inclusion), §2.3, §2.4.

### 2.6 Complements of open sets
Prove `exists_not_isPreconnected_compl_connectedComponentIn`: in a unicoherent, locally connected
space, if a closed set `s` is not preconnected then `(connectedComponentIn sᶜ x)ᶜ` is not
preconnected for some `x ∉ s`. Proof: §2.5 with `t = univ`, then §2.2.

*Needs:* §0.4, §2.2, §2.5.

## Layer 3: separation

**Hypotheses.** §§3.1–3.4 and §§3.6–3.8 assume a unicoherent, locally connected space; §3.5 and
§3.9 state their own hypotheses.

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

*Needs:* §2.1 (the frontier inclusion), §2.3.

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

*Needs:* §2.1 (the frontier inclusion), §2.3.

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

*Needs:* §2.1 (also for the frontier inclusion), §2.4, §2.5, §3.1.

Prove `UnicoherentSpace.of_forall_mem_connectedComponentIn_compl_union`: a connected normal space
with the property of §3.1 is unicoherent. Proof: if `s ∩ t` is the union of disjoint closed sets
`c ∋ x` and `d ∋ y`, take disjoint open `u ⊇ c`, `v ⊇ d`. The closed sets `s \ (u ∪ v)` and
`t \ (u ∪ v)` are disjoint; `t` joins `x` to `y` off the first and `s` joins them off the
second, but the complement of their union is `u ∪ v`. Local connectedness is not used.

*Needs:* §0.4; Mathlib `normal_separation`.

### 3.6 Separation by a component
Prove `exists_isPreconnected_notMem_connectedComponentIn_compl`: if a closed set `s` separates `x`
from `y` then some closed preconnected `k ⊆ s` separates them; hence
(`exists_notMem_connectedComponentIn_compl_connectedComponentIn`) some connected component of `s`
does. Proof: if `x ∈ s` take `k = closure {x}`, and likewise for `y`. Otherwise let `u` be the
component of `x` in `sᶜ` and `v` the component of `y` in the complement of `closure u`, as in the
proof of §3.1. Then `v` is open, contains `y` and not `x`, and `frontier v` lies in `s` and is
preconnected by §2.3. Take `k = frontier v`: the component of `x` in `kᶜ` does not meet `v`, because
a preconnected set that meets the open set `v` and misses its frontier lies in `v`.

*Needs:* §2.1 (the frontier inclusion), §2.3; Mathlib
`IsPreconnected.subset_of_closure_inter_subset`.

### 3.7 Irreducible separators
Prove `isPreconnected_of_minimal_notMem_connectedComponentIn_compl`: a closed set which separates
`x` from `y` and is minimal, for inclusion, among the closed sets separating them is preconnected.
The hypothesis is stated with Mathlib's `Minimal`. Proof: §3.6 gives a closed preconnected subset
separating the two points, and it is the whole set by minimality.

*Needs:* §3.6; Mathlib `Minimal`.

### 3.8 Open sets with disjoint frontiers
Prove `IsPreconnected.inter_of_isOpen_of_disjoint_frontier`: two open preconnected sets `A`, `B`
with disjoint frontiers have a preconnected intersection. Proof: let `p`, `q ∈ A ∩ B`. The set `A`
is preconnected and misses the closed set `frontier A`, so `q` is in the component of `p` in the
complement of `frontier A`; likewise for `B`. By §3.1, `q` is in the component `K` of `p` in the
complement of `frontier A ∪ frontier B`. A preconnected set which meets a set and misses its
frontier lies in that set (Tau Ceti's `IsPreconnected.subset_of_disjoint_frontier`), so `K ⊆ A`
and `K ⊆ B`.

*Needs:* §3.1; Tau Ceti `IsPreconnected.subset_of_disjoint_frontier`.

### 3.9 The definition with open sets
Prove `UnicoherentSpace.of_forall_isPreconnected_inter_of_isOpen`: a connected, locally connected
space in which two open preconnected sets covering the space always have a preconnected
intersection is unicoherent; with §3.3 this is the equivalence
`unicoherentSpace_iff_forall_isPreconnected_inter_of_isOpen`. No separation axiom is assumed.
Prove also `IsPreconnected.union_connectedComponentIn_compl`: in a preconnected, locally connected
space, the union of a preconnected set `s` and a component `C` of its complement is preconnected.
Proof: for `s` and `C` nonempty, `frontier C` is nonempty and lies in `frontier s`. A point of it
in `C` is in `closure s`; a point of it outside `C` is in `closure C`, and in `s`, since otherwise
it could be added to `C`. In both cases it joins `s` to `C`.

Proof (Stone). Call the hypothesis (O), and call a set *simple* if it and its complement are
preconnected. First, let `D` be simple and `U` an open set containing `frontier D`, and let `H` be
the union of the components of `U` which meet `frontier D`. Then `D ∪ H` and `Dᶜ ∪ H` are open,
preconnected and cover the space, and their intersection is `H`; so `H` is preconnected by (O).
Taking `U` to be the complement of `frontier A`: if `frontier D` misses `frontier A` and meets
`A`, then `frontier D ⊆ A`, by `IsPreconnected.subset_of_disjoint_frontier` for `H`.

Second, two simple sets `C`, `D` which meet, do not cover the space and have disjoint frontiers
are nested. Suppose not. The preconnected set `C` meets `D` and is not inside it, so it meets
`frontier D`, by `IsPreconnected.subset_of_disjoint_frontier`. The preconnected set `Cᶜ` meets `D`,
because `D ⊄ C`, and is not inside it, because `C ∪ D` is not the whole space; so it meets
`frontier D` too. By the first step for `A = C` and for `A = Cᶜ`, which has the same frontier,
`frontier D` lies in `C` and in `Cᶜ`. This is impossible, since `frontier D` is nonempty. (Tau
Ceti's `IsPreconnected.disjoint_or_subset_or_subset_of_disjoint_frontier` has this conclusion when
`frontier D` is preconnected. That is not available here: it would follow from §2.2, which assumes
unicoherence, the conclusion of this section.)

Now let `A`, `B` be open preconnected sets with disjoint frontiers and a common point. A component
of `Aᶜ` is simple (§2.1) and its frontier lies in `frontier A`; likewise for `Bᶜ`. A component of
`Aᶜ` and a component of `Bᶜ` both miss the common point of `A` and `B`, so they do not cover the
space; hence they are nested or disjoint. Let `E` be the union of the components of `Aᶜ` which
miss `B`, and `F` the union of the components of `Bᶜ` which miss `A ∪ E`. Then `A ∪ E` and `B ∪ F`
meet in `A ∩ B`, and they are preconnected, by `IsPreconnected.union_connectedComponentIn_compl`.
They cover the space: if `x ∉ A ∪ B` and the component `P` of `x` in `Aᶜ` meets `B`, then the
component `K` of `x` in `Bᶜ` does not contain `P`, so `K ⊆ P`; then `K` misses `A`, and it misses
`E` because no point of `P` is in `E`. So `x ∈ F`.

They are open. Since the frontiers are disjoint, a point of `closure A ∩ closure B` is in `A` or
in `B`. Let `x` be in a component `C` of `Aᶜ` which misses `B`. If `x ∈ closure B`, then
`x ∉ closure A` and `C` is a neighbourhood of `x`. Otherwise the component `K` of `x` in `Bᶜ` is a
neighbourhood of `x`, and a component of `Aᶜ` which meets `K` lies in `K` or contains `K`; in the
second case it is `C`, so in both cases it misses `B` and lies in `E`. Hence `K ⊆ A ∪ E`. Let `z`
be in a component `D` of `Bᶜ` which misses `A ∪ E`. If `z ∉ closure B`, `D` is a neighbourhood of
`z`. Otherwise `z ∉ closure A` and the component `P` of `z` in `Aᶜ` is a neighbourhood of `z`; it
is not in `E`, so it meets `B`, and for `y ∈ P \ B` the component of `y` in `Bᶜ` does not contain
`P`, so it lies in `P`, misses `A ∪ E` and lies in `F`. Hence `P ⊆ B ∪ F`.

By (O), `A ∩ B` is preconnected. Finally, the property of §3.1 holds: for disjoint closed sets
`a`, `b`, the components of `x` in `aᶜ` and in `bᶜ` are open and preconnected, with frontiers in
`a` and in `b`. So their intersection is preconnected; it contains `x` and `y` and misses `a ∪ b`,
so `y` is in the component of `x` in `(a ∪ b)ᶜ`. Then §3.5 gives unicoherence.

*Needs:* §2.1 (also for the frontier inclusion and the nonempty frontier), §3.3, §3.5; Tau Ceti
`IsPreconnected.subset_of_disjoint_frontier`.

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
Prove `exists_isClosed_sides_connectedComponentIn_compl_union`: in a unicoherent, locally connected
space let `p`, `q` be disjoint closed sets and `c` the component of a point `x` in `(p ∪ q)ᶜ` (empty
if `x ∈ p ∪ q`). Then `cᶜ` is the union of disjoint closed sets `a`, `b` with `closure c ∩ a ⊆ p`
and `closure c ∩ b ⊆ q`. Proof: §2.4 for `closure c`, whose complementary components have connected
frontiers by §2.3.

*Needs:* §2.1 (the frontier inclusion), §2.3, §2.4; Tau Ceti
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

### 5.7 Unions of two subspaces
Prove `IsPreconnected.exists_eq_add_of_eq_add`: in any space let `U`, `V` be open sets covering the
space, `C` a preconnected set, `G` an abelian group with the discrete topology and `g : X → G`. If
`a`, `a'` are continuous on `C ∩ U`, `b`, `b'` are continuous on `C ∩ V`, and `b = a + g`,
`b' = a' + g` on `C ∩ U ∩ V`, then there is a constant `κ` with `a = a' + κ` on `C ∩ U` and
`b = b' + κ` on `C ∩ V`. Proof: the function equal to `a - a'` on `C ∩ U` and to `b - b'` on
`C ∩ V` is well defined and locally constant on `C`.

Prove `UnicoherentSpace.of_isClosed_union`: let `A`, `B` be closed sets covering `X` whose
intersection is connected. If the subspaces `A` and `B` are unicoherent and locally connected, then
`X` is unicoherent. Prove `UnicoherentSpace.of_isOpen_union`: the same for open sets `A`, `B` in a
locally connected space `X`; the subspaces are then locally connected.

Proof. `X` is connected. Let `U`, `V` be open sets covering `X` and `g` continuous on `U ∩ V`. By
§5.2 in the subspace `A` there are `a`, `b`, continuous on `A ∩ U` and on `A ∩ V`, with `b = a + g`
on `A ∩ U ∩ V`; likewise `a'`, `b'` for `B`. By the first statement the two solutions differ by a
constant on `A ∩ B`; add the constant to `a'`, `b'`. The solutions then agree on `A ∩ B`, and the
functions equal to `a`, `b` on `A` and to `a'`, `b'` off `A` are continuous on `U` and on `V`: a
function continuous on `A ∩ W` and on `B ∩ W` is continuous on `W`, when `A` and `B` are both
closed or both open. Apply §1.1.

*Needs:* §1.1, §5.2; Mathlib `Topology.IsInducing.continuousOn_image_iff`,
`IsPreconnected.constant`, `Topology.IsOpenEmbedding.locallyConnectedSpace`.

**Checks.** `Circle` is the union of two closed arcs, each unicoherent and locally connected,
which meet in two points. So connectedness of `A ∩ B` cannot be dropped.

### 5.8 Directed unions
Prove `UnicoherentSpace.of_directed_iUnion`: let `X` be locally connected and let `s i` be a
nonempty family of open sets covering `X`, directed by inclusion. If every subspace `s i` is
unicoherent, then `X` is unicoherent. An increasing sequence of open sets is the usual case.

Proof. Two points of `X` lie in one `s i`, so `X` is connected. Fix `x₀` and a cocycle `U`, `V`,
`g`. For each `i` with `x₀ ∈ s i` take a solution on `s i` as in §5.7, normalised by `a x₀ = 0` if
`x₀ ∈ U` and by `b x₀ = 0` otherwise. If `s i ⊆ s k`, the two solutions differ on `s i` by a
constant (`IsPreconnected.exists_eq_add_of_eq_add`, §5.7), which is `0` by the normalisation. So
the solutions agree on overlaps and define `a`, `b` on `X`, continuous on `U` and on `V` because
the sets `s i` are open. Apply §1.1.

*Needs:* §1.1, §5.2, §5.7; Mathlib `Directed`, `Topology.IsOpenEmbedding.locallyConnectedSpace`.

## Scope and ownership

This roadmap owns the predicate `UnicoherentSpace`, its equivalent form with connected sets, its
invariance under homeomorphisms, the criterion with disjoint closed sets (§0.4), the cocycle
criterion, unicoherence of simply connected locally path-connected spaces and of convex sets, the
non-example of the circle, Eilenberg's criterion, the two lemmas on complements of preconnected sets
(§2.1), connectedness of frontiers in unicoherent spaces and its converse, complements of open sets
(§2.6), the two-sides lemmas (§2.4, §5.1), the Phragmén–Brouwer property with its converse, unions
of non-separating closed sets (§3.2), the open-cover form, disjoint sets with nested frontiers
(§3.4), separation by a component, irreducible separators (§3.7), open sets with disjoint frontiers
(§3.8), the definition with open sets and the lemma on the union of a preconnected set with a
component of its complement (§3.9), closed monotone images, the cocycle theorem (§5.2), the gluing
theorem
(§5.3), the continuous logarithm on the circle minus a point (§5.3), continuous logarithms of
circle-valued maps on unicoherent locally connected spaces, and unicoherence of products, retracts,
spheres, unions of two subspaces with the lemma on two solutions of a cocycle (§5.7), and directed
unions (§5.8).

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
`IsClosedMap.isQuotientMap`, `normal_separation`, `zorn_subset_nonempty`,
`Complex.continuousAt_arg`, `Circle.exp_arg`, `ChartedSpace.locallyPathConnectedSpace`,
`nonempty_frontier_iff`, `IsPreconnected.subset_of_closure_inter_subset`, `IsPreconnected.constant`,
`Minimal`, `Directed`, `Topology.IsInducing.continuousOn_image_iff`,
`Topology.IsOpenEmbedding.locallyConnectedSpace`.

### From Tau Ceti
`TauCeti.Topology.ConnectedComponents`:
`TauCeti.frontier_connectedComponentIn_subset_compl_interior`,
`Set.closure_connectedComponentIn_inter_self`.

`TauCeti.Topology.Frontier`: `IsPreconnected.subset_of_disjoint_frontier`.

`TauCeti.AlgebraicTopology.Sphere.SimplyConnected`:
`TauCeti.simplyConnectedSpace_sphere_euclideanSpace`.

## References

- K. Kuratowski, *Topology*, Volume II, Academic Press and PWN, 1968. §46, X (pp. 162–164): the
  definition of §0.1, and Theorem 3, invariance of unicoherence under continuous monotone mappings;
  with §46, I, Theorem 9 (a closed mapping with connected point inverses is monotone) this is §4.1.
  §46, III, Theorem 5 is the first statement of §2.1. §57 (pp. 434–442) treats spaces on which every
  continuous map to the circle has a continuous logarithm ("contractible with respect to the
  circle"): §57, I, Theorem 2 (retracts, §5.4), Theorem 4 (products, §5.5), Theorem 5 (the union of
  two closed, or two open, such sets with a connected intersection, §5.7) and Theorem 6 (a sequence
  of connected sets, each inside the interior of the next, §5.8); §57, II, Theorem 2 (such a
  connected space is unicoherent, §1.5), Theorem 3 (the property of §3.1 for such spaces), Theorem 5
  (irreducible separators, §3.7) and Theorem 6 (§2.3, with the same proof); §57, III, Theorem 1
  (§3.6) and Theorem 3 with its remark (the equivalence of §5.3).
- A. H. Stone, *Incidence relations in unicoherent spaces*, Trans. Amer. Math. Soc. 65 (1949),
  427–447. For connected, locally connected spaces with no separation axiom. The definition (§2.2
  there) is that of §0.1. Theorem 1 (§3.2 there) proves the equivalence of unicoherence with: the
  frontier of a connected set with connected complement is connected (§2.2 here); disjoint connected
  sets with nested frontiers (§3.4); open connected sets with disjoint frontiers (§3.8); the
  Phragmén–Brouwer property (§3.1 and the first statement of §3.5); a closed set separating two
  points has a component separating them (§3.6). Its proof contains the construction of §2.4 and the
  statement of §2.5. Theorem 3 (§4.1 there) is the equivalence of §3.9, with the proof sketched
  there; its easy half (§4.2 there) is §3.3. Theorem 2 (c) (§3.3 there) is the classical form of
  §1.2: a connected, locally arcwise connected Hausdorff space in which every simple closed curve is
  contractible is unicoherent; §3.4 there deduces §1.3, for convex subsets of a linear topological
  space. Theorem 6 (§6.1 there) is the counting form of §5.2: in a unicoherent space, sets `A`, `B`
  with disjoint frontiers satisfy `b₀(A ∩ B) + b₀(A ∪ B) = b₀(A) + b₀(B)`, where `b₀` is the number
  of components minus one; the proof (Lemma 6.2 there) uses the graph whose vertices are the pieces
  of `A` and of `B`, joined when they meet. Two open sets covering the space have disjoint
  frontiers, so for them the graph is a tree when it is finite. Stone credits the equivalence with
  unicoherence of the frontier property, the Phragmén–Brouwer property and separation by a
  component, for normal spaces, to K. Kuratowski, *Une caractérisation topologique de la surface de
  la sphère*, Fund. Math. 13 (1929), 307–318.
- S. Eilenberg, *Transformations continues en circonférence et la topologie du plan*, Fund. Math. 26
  (1936), 61–112, Part I. For metric spaces. Théorème 2 is §1.5, with the same proof. Théorème 3 is
  the equivalence of §5.3 (connected, locally connected spaces). Théorème 5 is the product theorem
  of §5.5, and its lemma (8) has the slice-by-slice proof used there. Théorème 4 is the union
  theorem of §5.7 and Théorème 8 the increasing unions of §5.8. Théorème 7 is §5.4. Corollaire 6
  gives the spheres of §5.6. Théorème 16 is the analogue of §4.1 for compact metric spaces, with the
  property that every map to the circle has a continuous logarithm in place of unicoherence; its
  proof is in his *Sur les transformations continues d'espaces métriques en circonférence*, Fund.
  Math. 24 (1935), 160–176. Layer 5 here replaces circle-valued maps by cocycles with values in a
  discrete group, which removes the metric and normality assumptions from the cocycle theorem,
  retracts, products and unions (the equivalence of §5.3 keeps normality); in that form §1.1, §5.1,
  §5.2 and the proofs of §5.7 and §5.8 are not in the paper.
- Isabelle/HOL, `HOL-Analysis.Further_Topology`, sections 'The "Borsukian" property of sets',
  "Unicoherence (closed)", "Several common variants of unicoherence" and "Some separation results":
  versions for subsets of Euclidean space of §0.1, §0.3, §1.2, §1.3, §1.5, §2.2, §2.3, §2.6,
  §§3.1–3.4, §3.6 and §4.1 (`unicoherent`, `homeomorphic_unicoherent`,
  `simply_connected_imp_Borsukian`, `Borsukian_imp_unicoherent`, `convex_imp_unicoherent`,
  `connected_frontier_simple`, `connected_frontier_component_complement`,
  `connected_frontier_disjoint`, `separation_by_Un_closed_pointwise`, `separation_by_Un_closed`,
  `open_unicoherent_UNIV`, `unicoherent_monotone_image_compact`,
  `separation_by_component_closed_pointwise`, `separation_by_component_open`). For the property that
  every map to the circle has a continuous logarithm ("Borsukian") the first of these sections also
  has, for subsets of Euclidean space, analogues of §5.4, §5.6 and §5.7 (`Borsukian_retraction_gen`,
  `Borsukian_sphere`, `Borsukian_open_Un`, `Borsukian_closed_Un`). These lemmas do not cover the
  converses (§2.5, §3.5, §3.9, and the converse of §1.5 in §5.3), the cocycle results (§1.1, §5.1,
  §5.2), products (§5.5) or directed unions (§5.8).
- Other Lean developments, found after this roadmap was written; it was written independently of
  them and nothing here is taken from them. `google-deepmind/formal-papers` (Apache 2.0),
  `PaperLib/Topology/Connected/Unicoherent.lean`: `TopologicalSpace.IsUnicoherentSpace`, the
  definition of §0.1 as a predicate; `Homeomorph.isUnicoherentSpace_iff` (§0.3);
  `IsUnicoherentSpace.of_isClosedMonotoneSurjection` (§4.1); `isUnicoherentSpace_real` (a Check of
  §1.3, there for conditionally complete linear orders); `not_isUnicoherentSpace_circle` (§1.4).
  `DRMacIver/topology-by-example` (Apache 2.0) defines unicoherence for continua only; its
  `isUnicoherent_of_lifts` is §1.5 for continua. A keyword search of both found none of the frontier
  theorems of Layer 2, the separation theorems of Layer 3 or the cocycle results of Layer 5. An
  implementer should check both again before starting, and coordinate with their authors on §0.1,
  §0.3, §1.4 and §4.1.
