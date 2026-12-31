# Roadmap: anti-properties of topological spaces

**Summary.** Some topological properties hold for every topology on a small enough set: every
topology on a finite set is compact. The *spectrum* of a property `P` is the class of sets on
which every topology has `P`. A space is *anti-`P`* if the only subspaces with `P` are those whose
underlying set is in the spectrum of `P`, that is, those which have `P` for a trivial reason. This
is Bankston's *total negation*. For connectedness it gives total disconnectedness, and for
compactness it gives the spaces whose compact sets are finite. This roadmap builds the general
theory of spectra and anti-properties and computes it for the basic properties.

The headline theorems are these.

- *General theory.* Anti-properties are hereditary, and a space with a hereditary property `P` is
  anti-anti-`P`.
- *Separation axioms.* Anti-T₀ spaces are the indiscrete spaces; anti-indiscrete spaces are the T₀
  spaces; being anti-T₁, anti-T₂, anti-T₃, anti-T₄ or anti-discrete each says that the open sets
  are linearly ordered by inclusion. The T₁ spaces are exactly those which are anti-"the open sets
  are linearly ordered".
- *Compactness.* A space is anti-compact when its compact sets are finite. An anti-compact T₁
  space which is locally compact or sequential is discrete, and there are non-discrete anti-compact
  Hausdorff spaces. Anti-compactness and anti-Lindelöfness imply neither one another.
- *KC and US spaces.* Hausdorff implies KC (compact sets are closed), which implies US (sequences
  have at most one limit), which implies T₁, and no implication reverses. The one-point
  compactification of a KC space `X` is US, and it is KC exactly when `X` has the property that a
  set is closed once its intersection with every compact set is closed.
- *Hyperconnectedness and its relatives.* The anti-hyperconnected spaces are the quasi-sober T₁
  spaces, a class containing the locally Hausdorff spaces and closed under products. The
  anti-ultraconnected spaces are the T₁ spaces, and the anti-sober spaces are the indiscrete ones.
- *Normality.* A space is anti-normal, where normality assumes no separation axiom, exactly when it
  has at most two points or is homeomorphic to the three-point space whose nonempty open sets are
  those containing a given point.
- *Perfect, resolvable and Luzin spaces.* Only the empty set is in the spectrum of perfectness or of
  resolvability, so their anti-properties are the scattered and the anti-resolvable spaces. The
  spectrum of the Luzin property consists of the countable types.

The roadmap builds only on Mathlib's general topology. Layer 1 is the general theory, Layer 2
treats the separation axioms and connectedness, Layer 3 compactness, Layer 4 the KC and US
spaces, Layer 5 hyperconnectedness, ultraconnectedness and sobriety, Layer 6 normality, and Layer 7 perfect, resolvable and Luzin
spaces.

## Conventions

- **Property.** A property of spaces is a predicate
  `P : ∀ (X : Type u) [TopologicalSpace X], Prop`. It is *topological* if it is invariant under
  homeomorphism and *hereditary* if it passes to every subspace.
- **Spectrum.** `X` is in the spectrum of `P` if `P X t` holds for every topology `t` on `X`.
- **Anti-property.** `X` is anti-`P` if for every `s : Set X` for which the subspace `s` has `P`,
  the type `s` is in the spectrum of `P`.
- **The empty space.** *Hyperconnected* is Mathlib's `PreirreducibleSpace` and *connected* is
  `PreconnectedSpace`, so both hold of the empty space. Path-connectedness is Mathlib's
  `PathConnectedSpace`, which requires a point.
- **Sober.** `T0Space X ∧ QuasiSober X`.
- **KC and US.** `KCSpace X`: every compact set is closed. `USSpace X`: a sequence converges to at
  most one point.
- **Locally Hausdorff.** `LocallyT2Space X`: every point has an open neighbourhood which is a
  Hausdorff subspace.

## Layer 1: spectra and anti-properties

### 1.1 Spectra

The spectrum of a topological property is invariant under bijection, so it is a property of
cardinals. A property that implies another has the smaller spectrum.

*Needs:* Mathlib induced topologies and homeomorphisms.

### 1.2 Anti-properties

For topological `P`: anti-`P` is topological and hereditary. If `Q` is hereditary and every space
with both `P` and `Q` is in the spectrum of `P`, then every space with `Q` is anti-`P`. If `P`
implies `Q` and the two have the same spectrum, then anti-`Q` implies anti-`P`. If `P` is
hereditary then every space with `P` is anti-anti-`P`; hence every anti-`P` space is
anti-anti-anti-`P`.

If `P` passes to continuous surjective images, and `f : X → Y` is continuous and injective with
`Y` anti-`P`, then `X` is anti-`P`. In particular a topology finer than an anti-`P` topology is
anti-`P`.

*Needs:* §1.1.

## Layer 2: separation axioms and connectedness

### 2.1 Separation axioms

The spectrum of each of T₀, T₁, T₂, T₃, T₄, discreteness and indiscreteness consists of the types
with at most one point. Anti-T₀ is equivalent to `IndiscreteTopology`, and anti-indiscrete to
`T0Space`.

The open sets of `X` are linearly ordered by inclusion if and only if
`∀ x y : X, x ⤳ y ∨ y ⤳ x`. Anti-T₁, anti-T₂, anti-T₃, anti-T₄ and anti-discrete are each
equivalent to this.

The spectrum of the property "the open sets are linearly ordered by inclusion" consists of the
types with at most one point, the property is hereditary, and a space is anti- it if and only if
it is T₁.

*Needs:* §1.2; Mathlib `Specializes`, `IndiscreteTopology` and the separation axioms.

*Checks:* the Sierpiński space is anti-T₁ and T₀; a discrete space with two points is not anti-T₁.

### 2.2 Connectedness

The spectrum of connectedness consists of the types with at most one point, and a space is
anti-connected if and only if it is a `TotallyDisconnectedSpace`; such spaces are T₁, and discrete
spaces are examples. The spectrum of
path-connectedness consists of the one-point types, and a space is anti-path-connected if and only
if every path-connected subset has at most one point.

*Needs:* §1.2; Mathlib connectedness and path-connectedness.

## Layer 3: compactness

### 3.1 Anti-compact spaces

The spectrum of compactness consists of the finite types, so a space is anti-compact if and only
if its compact sets are finite. Discrete spaces are anti-compact, a compact anti-compact space is
finite, and anti-compactness passes to subspaces, finer topologies, topological sums and finite
products.

*Needs:* §1.2; Mathlib compactness.

*Checks:* the countable power of the discrete two-point space is not anti-compact.

### 3.2 When anti-compact spaces are discrete

An anti-compact T₁ space which is a `WeaklyLocallyCompactSpace` or a `SequentialSpace` is
discrete.

*Needs:* §3.1; Mathlib `WeaklyLocallyCompactSpace`, `SequentialSpace`.

*Checks:* the Sierpiński space is anti-compact and not discrete, so T₁ cannot be dropped.

### 3.3 Two anti-compact spaces

Define the cocountable topology on a type: the nonempty open sets are those with countable
complement. It is anti-compact and T₁, and on an uncountable type it is hyperconnected, so
neither discrete nor Hausdorff.

Define on `Option X` the topology in which each `some x` is isolated and a set containing `none`
is open when its complement is countable. It is anti-compact and Hausdorff, and not discrete if
`X` is uncountable.

*Needs:* §3.1.

### 3.4 Anti-Lindelöf spaces

The spectrum of the Lindelöf property consists of the countable types, so a space is
anti-Lindelöf if and only if its Lindelöf subsets are countable. Both spaces of §3.3 are
Lindelöf, so for uncountable `X` they are anti-compact and not anti-Lindelöf. The one-point
compactification of `ℕ` is anti-Lindelöf and not anti-compact.

More generally, for an infinite cardinal `κ`, say that a space is `κ`-Lindelöf if every open cover
has a subcover of cardinality at most `κ`. The spectrum of this property consists of the types of
cardinality at most `κ`, so a space is anti-`κ`-Lindelöf if and only if its `κ`-Lindelöf subsets
have cardinality at most `κ`.

*Needs:* §§1.2, 3.3; Mathlib `IsLindelof`, `OnePoint`.

## Layer 4: KC and US spaces

### 4.1 The hierarchy

Hausdorff implies KC, KC implies US, and US implies T₁. KC and US pass to subspaces, and to the
domain of a continuous injection; US is closed under products. A first-countable US space is
Hausdorff, and a sequential space is KC if and only if it is US.

*Needs:* Mathlib compactness, sequences and countability axioms.

### 4.2 One-point compactifications

The one-point compactification of a KC space is US. For any space `X`, `OnePoint X` is KC if and
only if `X` is KC and every `A ⊆ X` whose intersection with each compact set is closed is itself
closed. If `X` is anti-compact, every subset of `OnePoint X` containing `∞` is compact.

*Needs:* §§3.1, 4.1; Mathlib `OnePoint`.

### 4.3 No implication reverses

An anti-compact space is KC if and only if it is T₁. The uncountable cocountable space is KC and
not Hausdorff. For the uncountable space `Option X` of §3.3, the one-point compactification is US
and not KC. The cofinite topology on `ℕ` is T₁ and not US.

Let `m` be a point of a Hausdorff space `X` with `{m}` not open. Double it: add a point `p` to
`X`, and take as open sets the open sets of `X` together with `(U \ {m}) ∪ {p} ∪ W` for `U` an
open neighbourhood of `m` and `W` open in `X`. The result is locally Hausdorff, hence T₁, and not
Hausdorff. If moreover a sequence in `X \ {m}` converges to `m`, it is not US. A sequence of
isolated points with two distinct limits is an instance.

*Needs:* §§3.3, 4.1, 4.2.

## Layer 5: hyperconnectedness, ultraconnectedness and sobriety

### 5.1 Anti-hyperconnected spaces

The spectrum of hyperconnectedness consists of the types with at most one point. A space is
anti-hyperconnected if and only if it is T₁ and quasi-sober. A space in which every point has an
anti-hyperconnected open neighbourhood is anti-hyperconnected; hence locally Hausdorff spaces
are. Products of anti-hyperconnected spaces are anti-hyperconnected.

*Needs:* §1.2; Mathlib `PreirreducibleSpace`, `QuasiSober`.

*Checks:* an infinite cofinite space is T₁ and not anti-hyperconnected; the uncountable
cocountable space is KC and not anti-hyperconnected.

### 5.2 Locally Hausdorff is stronger

The countable power of the two-limit sequence space of §4.3 is anti-hyperconnected and not
locally Hausdorff.

For an infinite T₁ space `X`, add a point `p`, and take as open sets the open sets of `X` together
with the sets containing `p` whose complement is a finite subset of `X`. If `X` is
anti-hyperconnected, so is the new space. If `X` is a densely ordered set with at least two
points, with its order topology, the new space is not locally Hausdorff.

*Needs:* §§4.3, 5.1; Mathlib order topologies.

### 5.3 Ultraconnected and sober

A space is *ultraconnected* if any two nonempty closed sets meet. Define this property. An
ultraconnected space is normal and connected. Its
spectrum, and that of sobriety, consist of the types with at most one point; for sobriety this
uses that finite spaces are quasi-sober. A space is anti-ultraconnected if and only if it is T₁,
and anti-sober if and only if it is indiscrete.

*Needs:* §1.2; Mathlib `QuasiSober`, `Specializes`.

## Layer 6: normality

### 6.1 The particular point topology

For a point `a` of `X`, define the topology whose nonempty open sets are those containing `a`. It
is not normal when `X` has two further points. Normality is Mathlib's `NormalSpace`, which assumes
no separation axiom. The spectrum of normality consists of the types with at most two points.

*Needs:* §1.1; Mathlib `NormalSpace`.

*Checks:* the Sierpiński space is normal.

### 6.2 Anti-normal spaces

A space is anti-normal if and only if it has at most two points or is homeomorphic to the
particular point space on three points. Consequently that space is, up to homeomorphism, the only
anti-normal space outside the spectrum of normality.

*Needs:* §§1.2, 6.1; Mathlib `Specializes`.

## Layer 7: perfect, resolvable and Luzin spaces

### 7.1 Scattered spaces

Perfectness is Mathlib's `PerfectSpace`: no point is isolated. Its spectrum contains only the empty
types. A space is *scattered* if it is anti-perfect, that is, its only perfect subspace is the
empty one. Discrete spaces are scattered.

*Needs:* §1.2; Mathlib `PerfectSpace`.

### 7.2 Resolvable spaces

A space is *resolvable* if it has two disjoint dense subsets. Define this property. A resolvable
space is perfect, and the spectrum of resolvability contains only the empty types. Define the
anti-resolvable spaces, and call a space *strongly irresolvable* if it is anti-resolvable and
perfect.

*Needs:* §§1.2, 7.1.

*Checks:* an indiscrete space with two points is resolvable.

### 7.3 Luzin spaces

A space is *Luzin* if every nowhere dense subset is countable. Define this property. Its spectrum
consists of the countable types. The cofinite topology on `ℕ` and the cocountable topology on an
uncountable type are perfect and Luzin.

*Needs:* §§1.1, 3.3, 7.1; Mathlib `IsNowhereDense`.

## Scope and ownership

This roadmap owns the notions of spectrum and anti-property, their values for the separation
axioms, connectedness, path-connectedness, compactness, the Lindelöf property, hyperconnectedness,
ultraconnectedness, sobriety, normality, perfectness, resolvability and the Luzin property, and the classes of KC, US, locally Hausdorff and ultraconnected
spaces with the examples named above.

Not in this roadmap: anti-properties of properties other than those listed.

## Exact supplier contracts

### From Mathlib

`Homeomorph`, `Topology.IsEmbedding`, `Specializes`, `T0Space`, `T1Space`, `T2Space`,
`IndiscreteTopology`, `PreconnectedSpace`, `TotallyDisconnectedSpace`, `PathConnectedSpace`,
`CompactSpace`, `IsCompact`, `WeaklyLocallyCompactSpace`, `SequentialSpace`, `IsLindelof`,
`OnePoint`, `PreirreducibleSpace`, `QuasiSober`, `CofiniteTopology`, `NormalSpace`, `T3Space`, `T4Space`, `PerfectSpace`, `IsNowhereDense`.

## References

- P. Bankston, *The total negation of a topological property*, Illinois J. Math. 23 (1979),
  241–252.
- A. Wilansky, *Between T₁ and T₂*, Amer. Math. Monthly 74 (1967), 261–266.
- L. A. Steen and J. A. Seebach, *Counterexamples in Topology*.

Existing formal work, to be treated as a source and not as the specification:

- D. de la Concepción, [IsarMathLib](https://github.com/SKolodynski/IsarMathLib) (Isabelle/ZF):
  `Topology_ZF_5`, `Topology_ZF_7`, `Topology_ZF_properties_2`, `Topology_ZF_properties_3`.
