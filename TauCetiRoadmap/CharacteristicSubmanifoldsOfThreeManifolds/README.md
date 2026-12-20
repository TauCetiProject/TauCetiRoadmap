# Roadmap: characteristic submanifolds of three-manifolds

**Summary.** This roadmap builds the theory of essential annuli and tori in compact `3`-manifolds
and the characteristic submanifold of Jaco–Shalen and Johannson. A compact orientable irreducible
Haken `3`-manifold `M` with incompressible boundary contains, up to isotopy, a unique submanifold
`Σ`, the **characteristic submanifold**, each of whose components is a Seifert fibred space meeting
`∂M` in fibred annuli and tori or an `I`-bundle over a surface meeting `∂M` in its `∂I`-bundle or a
collar of a torus component of `∂M`, whose frontier consists of essential annuli and tori together
with the inner boundaries of those collars, and which contains up to homotopy every essential map of
a Seifert fibred space or an `I`-bundle into `M` (the **enclosing theorem**). The pieces of the
complement, apart from product regions `T² × [0, 1]` or `A × [0, 1]` between two parallel frontier
components of `Σ`, are atoroidal, and acylindrical once their frontier is taken as the paring
locus (pared acylindrical). When `∂M` consists of tori, the frontier tori of
`Σ` that are not inner boundaries of collars are the JSJ tori.

The headline theorems are these.

- *The annulus and torus theorems.* If a compact orientable irreducible `M` with incompressible
  nonempty boundary admits a `π₁`-injective map of an annulus that is not homotopic into `∂M`, it
  contains an embedded essential annulus. If a Haken `M` admits a `π₁`-injective map of a torus
  not homotopic into `∂M`, it contains an embedded essential torus or is Seifert fibred. Without
  the Haken hypothesis (Scott): a closed orientable irreducible `M` whose fundamental group
  contains `ℤ²` contains an incompressible torus, or `π₁(M)` has a nontrivial cyclic normal
  subgroup.
- *The `I`-bundle theorem.* If a boundary component `F ≠ S²` of a compact orientable irreducible
  `M` is incompressible and `π₁(F)` has finite index `n` in `π₁(M)`, then `n ≤ 2`, and `M` is
  `F × [0, 1]` for `n = 1` and a twisted `I`-bundle with horizontal boundary `F` for `n = 2`.
- *Isotopy of surfaces.* Homotopic closed two-sided incompressible surfaces in an irreducible
  `3`-manifold are isotopic (Waldhausen), and disjoint isotopic ones cobound a product.
- *Characteristic submanifolds.* Existence, uniqueness up to isotopy and the enclosing property
  for Haken manifolds with incompressible boundary, in Johannson's setting of boundary patterns,
  with the description that Calegari–Freedman–Walker use (their Definition 4.4 and Theorem 4.5)
  and the Jaco–Shalen description of centralizers of elements of `π₁`.
- *Johannson's theorems.* A homotopy equivalence of pairs between Haken manifolds with
  incompressible boundary is homotopic to one that is a homeomorphism off the characteristic
  submanifolds; only finitely many such manifolds share a fundamental group; the mapping classes
  supported in `Σ` have finite index in the mapping class group, which is finite when `Σ` is
  trivial; a closed Haken manifold that is atoroidal and not Seifert fibred has finite `Out(π₁)`.
- *Gluing and finiteness.* Gluing irreducible manifolds along incompressible boundary surfaces
  (no spheres) gives an irreducible manifold in which the surfaces stay incompressible
  (Calegari–Freedman–Walker, Remark 3.21). In a compact irreducible `M` the number of disjoint
  pairwise non-isotopic incompressible tori is bounded (Kneser–Haken). Gluing compact atoroidal
  and acylindrical caps to the higher-genus boundary components of an atoroidal manifold gives an
  irreducible atoroidal manifold that is not Seifert fibred.
- *Excellent knots* (Myers). Every nonempty compact `1`-manifold in a compact connected orientable
  `3`-manifold meeting each `2`-sphere boundary component in at least two points is homotopic,
  relative to its boundary, to one whose exterior is irreducible, `∂`-irreducible, anannular and
  atoroidal.
- *Genus-one Heegaard splittings* (Bonahon). In a lens space any two genus-one Heegaard tori are
  isotopic, and every diffeomorphism is isotopic to one preserving the standard Heegaard torus.

The roadmap builds on GeometricTopology Layer 8, which supplies Dehn's lemma and the loop theorem,
Kneser–Haken finiteness, Haken hierarchies, normal surfaces relative to boundary patterns,
Seifert fibred spaces with their vertical and horizontal surfaces, and the JSJ theorems for closed
and torus-boundary manifolds; on GraphManifolds, for Seifert fibred spaces with boundary, their
horizontal surfaces and fundamental groups, and gluing along boundary tori; and on GraphsOfSpaces
for gluing along surfaces with van Kampen's theorem. It supplies
the positivity of the universal pairing in dimension three (PositivityOfUniversalPairings) with the
relative characteristic submanifold and the gluing lemmas, TopologicalQuantumFieldTheories with
excellent knots and the gluing lemma, TamenessAndTheCoveringTheorem with the union lemma for
acylindrical caps, and GeometrizationAndItsConsequences with the torus theorem, the enclosing and
centralizer theorems and Waldhausen's isotopy of surfaces. It is one of the roadmaps on the path to
Agol's virtual Haken theorem and the Calegari–Freedman–Walker positivity theorem.

Layer 1 sets up essential surfaces, the atoroidal, anannular and acylindrical conditions,
Johannson's boundary patterns and pared manifolds. Layer 2 treats product regions, Waldhausen's
isotopy of homotopic surfaces, essential surfaces in `I`-bundles and the `I`-bundle theorem.
Layer 3 proves the gluing lemma, the Kneser–Haken bounds with the count of independent tori, and
the union lemma for acylindrical caps. Layer 4 treats essential annuli and tori in Seifert fibred
spaces and Jaco–Shalen's Seifert pairs and `I`-pairs. Layer 5 proves the annulus and torus
theorems. Layer 6 constructs the characteristic submanifold and proves its uniqueness, the
enclosing theorem, the relative description of Calegari–Freedman–Walker, the comparison with the
JSJ tori, the centralizer theorem and its behaviour under gluing. Layer 7 proves Johannson's
theorems on homotopy equivalences and mapping class groups. Layer 8 proves Myers' theorem on
excellent `1`-manifolds, and Layer 9 Bonahon's theorem on lens spaces.

## Conventions

- **Manifolds.** A compact `3`-manifold is as in GraphManifolds, Convention 1: a type `M` with
  `TopologicalSpace M` and `ChartedSpace (EuclideanHalfSpace 3) M` satisfying
  `TauCeti.IsCompactConnectedThreeManifold M`, boundary `(𝓡∂ 3).boundary M`. The category is
  topological; GeometricTopology §11.2 compares it with the smooth and PL categories, and every
  statement here holds in each. Closed manifolds in `Suggested.lean` are those of
  `TauCeti.JSJTheorem`, modelled on `EuclideanSpace ℝ (Fin 3)`. Unless a statement says
  otherwise, `M` is **orientable**. *Irreducible* is `TauCeti.IsSphereBoundsBall`.
- **Surfaces.** A *surface in `M`* is a compact surface `F` with a bicollared embedding
  `F → M` that is proper (`F ∩ ∂M = ∂F`), as in `TauCeti.IsHakenSurfaceEmbedding` without its
  incompressibility clause; all surfaces are two-sided. A *surface in `∂M`* is a compact
  subsurface of `∂M`. *Cutting* `M` along a surface `F` gives `M ∖∖ F`, GraphsOfSpaces §6.1's
  splitting, with two copies `F₊`, `F₋` of `F` in its boundary.
- **Incompressible.** A connected surface `F` in `M` or in `∂M`, not a sphere or a disc, is
  *incompressible* when every disc `D ⊂ M` with `D ∩ F = ∂D` has `∂D` bounding a disc in `F`
  (Hatcher's definition). For two-sided `F` this is equivalent to `TauCeti.IsIncompressible`
  (injectivity on `π₁` at every base point) by the loop theorem (GeometricTopology §§8.1–8.2). A
  disconnected surface is incompressible when every component is. *`∂M` incompressible* means
  that every component of `∂M` is incompressible, in particular none is a sphere. A sphere bounding
  no ball and a disc whose boundary is essential in `∂M` are *essential*; no sphere or disc is
  incompressible.
- **Boundary compression and essential surfaces.** A surface `F` in `M` is *`∂`-incompressible*
  when for every disc `D ⊂ M` with `∂D = α ∪ β`, `α = D ∩ F` an arc and `β = D ∩ ∂M`, the arc `α`
  cuts off from `F` a disc meeting `∂M` in an arc. `F` is *`∂`-parallel* when it is isotopic
  relative to `∂F` into `∂M`, equivalently it cuts off a region `F × [0, 1]` with
  `F = F × {0}` (Hatcher, §1.2). An *essential* surface is incompressible, `∂`-incompressible
  and not `∂`-parallel. *Essential annulus*, *essential torus*: an annulus or torus that is
  essential.
- **Isotopy.** Isotopies of submanifolds are ambient isotopies (`TauCeti.AmbientIsotopy`, with
  final map `Φ.final`), relative to `∂M` only when stated, and preserving a boundary pattern when
  one is present. *Parallel* surfaces cobound a product region `F × [0, 1]`.
- **Atoroidal, anannular, acylindrical.** A compact irreducible `M` is *atoroidal* when every
  incompressible torus in `M` is `∂`-parallel, and *anannular* when every incompressible annulus
  in `M` is `∂`-parallel. For a surface `S ⊂ ∂M`, `M` is *acylindrical relative to `S`* when every
  incompressible annulus in `M` with boundary in `S` is parallel into `S` (relative to its
  boundary); *acylindrical* means relative to `∂M`. The interior form of atoroidality,
  `TauCeti.IsAtoroidal` of `int M`, is compared with this one by GeometricTopology §8.5.1
  for torus boundary. *Homotopically atoroidal* means that every subgroup of `π₁(M)`
  isomorphic to `ℤ²` is conjugate into `π₁` of a torus component of `∂M`; it implies atoroidality
  (§2.3), and the converse fails (§1.3's Check on `Σ(2, 3, 7)`).
- **Essential maps.** A map `f : (A, ∂A) → (M, ∂M)` of an annulus, or `f : T² → M` of a torus, is
  *essential* when it is injective on `π₁` and not homotopic, as a map of pairs for the annulus,
  into `∂M`. A map `f : (X, Φ) → (M, ∂M)` of a JS pair (below), admissible for a boundary pattern
  of `M` when one is present, is *essential* when its restriction to each component of `X` is
  injective on `π₁`, no such restriction is homotopic, as an admissible map of pairs, into
  `∂M`, and the pair is *nondegenerate*: no component of `X` has finite `π₁` (this excludes the
  `I`-bundles over a disc or a sphere), and every component with infinite cyclic `π₁` (a solid
  torus or `S¹ × S²`) meets `Φ`. Without nondegeneracy the enclosing property of §6.1 fails: in a
  closed hyperbolic Haken `M`, whose characteristic submanifold is empty, the Seifert JS pair
  `(S¹ × D², ∅)` mapped around a closed geodesic is injective on `π₁` and not homotopic into
  `∂M = ∅`; Aschenbrenner–Friedl–Wilton's Theorem 1.8 excludes `S¹ × D²` and `S¹ × S²` likewise.
- **Seifert fibred spaces and `I`-bundles.** Seifert fibrations are Tau Ceti's
  (`TauCeti.IsSeifertFibration`), with base orbifolds as in GeometricTopology §8.4 and
  GraphManifolds §2.1. An *`I`-bundle* `N` over a compact surface `B` is a fibre bundle `N → B`
  with fibre `[0, 1]`; its *horizontal boundary* `∂ₕN` is the subbundle of endpoints of the fibres,
  a two-sheeted cover of `B`, and its *vertical boundary* `∂ᵥN` is the part over `∂B`. It is the
  product `B × [0, 1]` or *twisted*; `F ×~ I` is the orientable twisted `I`-bundle over a
  nonorientable surface `F`, whose horizontal boundary is the orientation double cover of `F`, and
  `K̃ = K ×~ I` is the one over the Klein bottle. In an orientable `M` every `I`-bundle is the
  orientable one over its base.
- **Seifert pairs.** GraphManifolds uses "Seifert pair" for the local invariant `(α, β)` of a fibre
  (its Convention 5). Here the term is Jaco–Shalen's, and is always written *JS pair* to avoid the
  clash: a pair `(X, Φ)` of a compact `3`-manifold and a surface `Φ ⊂ ∂X`, either a *Seifert JS
  pair* (`X` Seifert fibred, `Φ` a union of fibred annuli and tori in `∂X`) or an *`I`-pair* (`X`
  an `I`-bundle, `Φ = ∂ₕX`). See §4.2.
- **Collars in the characteristic submanifold.** As in Aschenbrenner–Friedl–Wilton's definition
  before their Theorem 1.8 (item (2)) and Calegari–Freedman–Walker's Remark 4.21, the
  characteristic submanifold `Σ` contains collars `T × [0, 1]` of torus components `T` of `∂M`.
  The enclosing property does not produce them, since a map homotopic into a boundary torus is
  homotopic into `∂M` and so not essential: §6.1 adds a collar of each torus component of `∂M`
  disjoint from the JS pair that the enclosing property determines. The inner boundary
  `T × {1}` of such a collar is a frontier torus of `Σ` that is `∂`-parallel. Every other frontier
  component of `Σ` is an essential annulus or torus. This convention is used throughout Layer 6.
- **The double.** For a surface `S ⊂ ∂A`, `AA` (or `DA`) is the double of `A` along `S`, the gluing
  of `A` and its mirror `Ā` by the identity of `S`, as in Calegari–Freedman–Walker §2.1.
- "Proved here" means that the route is written out in this README; it claims no novelty.

## Layer 1: essential surfaces and boundary patterns

### 1.1 Incompressible surfaces

Prove: for a two-sided connected surface `F` in `M`, not a sphere or a disc, Hatcher's
incompressibility and `TauCeti.IsIncompressible` agree; compressing a surface along a disc and
discarding sphere components that bound balls terminates (Euler characteristic and Kneser
finiteness, GeometricTopology §8.2) and leaves a possibly empty surface each of whose components is
incompressible, a disc or a sphere bounding no ball, so only incompressible components for a closed
surface in an irreducible `M`; the
**subsurface criterion**: a compact connected surface `S`, not a disc, contained in an
incompressible boundary component `G` of `M` is incompressible when no component of `G ∖ int S`
is a disc; an incompressible
surface in an irreducible `M` stays incompressible after cutting `M` along any incompressible
surface transverse to it with all intersection curves essential in both.

**Checks.**
- *Spheres.* An embedded `S²` is injective on `π₁`, so `TauCeti.IsIncompressible` holds for it,
  while it is never incompressible here; GeometricTopology §8.2's Check records the same.
- *Subsurfaces.* In the boundary of a solid torus a meridian disc's complement is an annulus that
  compresses; an annulus in `∂(S¹ × D²)` whose core winds `p ≥ 1` times around `S¹` is
  incompressible, although `∂(S¹ × D²)` is compressible.

*Needs:* GeometricTopology §§8.1, 8.2, 8.3; Tau Ceti `TauCeti.IsIncompressible`,
`TauCeti.IsHakenSurfaceEmbedding`, `TauCeti.IsBicollared`.

### 1.2 Boundary compression and essential surfaces

Prove: in an irreducible `M` with incompressible boundary, an incompressible surface that is
`∂`-compressible is a `∂`-parallel annulus or becomes incompressible after the `∂`-compression,
which lowers `-χ` or the number of boundary curves; an incompressible annulus is
`∂`-incompressible unless `∂`-parallel (Hatcher, Lemma 1.11, generalized from torus boundary to
incompressible boundary); an incompressible torus in `M` is `∂`-incompressible; every essential
surface in `M` can be isotoped to be normal with respect to a triangulation, relative to a
boundary pattern (GeometricTopology §8.3.1, item 1). Prove that an essential annulus `A` in a
compact irreducible `M` with incompressible boundary has `∂A` essential in `∂M` and `π₁(A) → π₁(M)`
injective.

**Checks.**
- *Solid torus.* In `S¹ × D²` the only essential surfaces are meridian discs (Hatcher, Lemma
  1.10); an annulus in `S¹ × D²` with boundary curves of slope `(p, q)`, `q ≥ 2`, is incompressible
  and `∂`-parallel.
- *`T² × [0, 1]`.* The annulus `c × [0, 1]` over an essential curve `c ⊂ T²` is essential: its two
  boundary curves lie in different boundary components, so it is not `∂`-parallel.

*Needs:* §1.1; GeometricTopology §§8.3, 8.3.1, 11.2.

### 1.3 Atoroidal, anannular and acylindrical manifolds

Define the three conditions of the Conventions and their relative forms, and the homotopical
form. Prove: an atoroidal irreducible `M` stays atoroidal after removing a collar of a boundary
component, and the same for anannular and acylindrical; an incompressible torus in `M` is
`∂`-parallel exactly when it is isotopic into a collar of a boundary torus; for `M` with
torus boundary, `M` is atoroidal in this sense exactly when the interior is atoroidal in the sense
of `TauCeti.IsAtoroidal` (GeometricTopology §8.5.1).

**Checks.**
- *Figure-eight exterior.* It is atoroidal and anannular (its interior is hyperbolic,
  GeometricTopology §7.3).
- *Small Seifert spaces.* The trefoil exterior is atoroidal but not anannular: the cabling
  annulus separating its two exceptional fibres is essential.
- *Atoroidal but not homotopically atoroidal.* The Brieskorn sphere `Σ(2, 3, 7)` is closed,
  irreducible and atoroidal (it is Seifert fibred over `S²(2, 3, 7)`, which has no essential
  curve, and has no horizontal torus since the base is hyperbolic), while `π₁` contains `ℤ²`,
  generated by the fibre and a lift of an infinite-order element of the triangle group.
- *`T³`.* It is not atoroidal: a coordinate torus is incompressible and there is no boundary.
- *Torus components only.* Attach a `1`-handle to each boundary torus of `T² × [−1, 1]`: the result
  `M`, a boundary connected sum of `T² × [−1, 1]` and two solid tori, is irreducible with two
  boundary components of genus `2`. By the Kurosh subgroup theorem every `ℤ²` in
  `π₁(M) = ℤ ∗ ℤ² ∗ ℤ` is conjugate into the factor `ℤ²`, which lies in the image of `π₁` of either
  boundary component, while `T² × {0}` is incompressible and not `∂`-parallel. So `M` is not
  atoroidal; nor is it homotopically atoroidal, `∂M` having no torus component, although every
  `ℤ²` is conjugate into `π₁` of some boundary component.

*Needs:* §§1.1–1.2; GeometricTopology §§7.3, 8.3.1, 8.4, 8.5.1.

### 1.4 Boundary patterns

A **boundary pattern** of `M` (Johannson, *Homotopy equivalences of 3-manifolds with
boundaries*, LNM 761, Chapter I) is a finite set `m` of compact connected surfaces in `∂M` such
that the intersection of any two is empty or a union of arcs and circles that are common boundary
curves, the intersection of any three is empty or finitely many points, and any four have empty
intersection. It is *complete* when its union is `∂M`, and *useful* when for every properly
embedded disc `D` whose boundary meets the union of the curves `⋃ ∂G` (`G ∈ m`) transversely in at
most three points, `∂D` bounds a disc `D' ⊂ ∂M` such that `D' ∩ ⋃ ∂G` is the cone on
`∂D ∩ ⋃ ∂G` (empty, an arc, or a triod through a triple point of the pattern). A surface
`F` in `M` is *admissible* when it is transverse to the pattern curves; it inherits the boundary
pattern `{F ∩ G}`, and cutting `M` along an admissible surface `F` gives `M ∖∖ F` the induced
pattern, whose members are the pieces of the `G ∈ m` together with the two copies of `F`.
Essentiality, isotopy and homotopy relative to a pattern mean through admissible surfaces and
maps sending each `G` into itself. The **complete pattern of `∂M`** is the set of components of
`∂M`; with it, everything here reduces to the patternless notions of §§1.1–1.3.

Prove: for irreducible `M ≠ B³`, the complete pattern of `∂M` is useful exactly when `∂M` is
incompressible (for `B³` the pattern `{∂B³}` is useful while `∂B³` is a sphere); cutting along
an essential admissible surface preserves usefulness; the pattern-relative versions of §§1.1–1.2.

**Checks.**
- *Products.* On `F × [0, 1]`, for `F` a compact surface with boundary other than a disc, the
  complete pattern `{F × {0}, F × {1}} ∪ {components of ∂F × [0, 1]}` is useful: a disc whose
  boundary crosses the pattern curves at most three times crosses them zero or two times (the
  pattern has no triple points), and in both cases cuts off a disc in `∂(F × [0, 1])` meeting the
  curves in the cone on the crossing points, empty or an arc, the pattern surfaces being
  incompressible.
- *Triple points.* For the cube pattern on `∂B³` (six squares), a disc cutting off a corner meets
  the pattern curves in three points and bounds a disc in `∂B³` meeting them in a triod; the cone
  condition allows this, so the pattern is useful.
- *Not useful.* On the solid torus `S¹ × D²` the complete pattern `{∂(S¹ × D²)}` is not useful: a
  meridian disc meets no pattern curve and its boundary bounds no disc in `∂(S¹ × D²)`.

*Needs:* §§1.1–1.3; GeometricTopology §8.3.1 (boundary patterns created by cutting).

### 1.5 Pared manifolds

A **pared manifold** (Thurston; Morgan, *On Thurston's uniformization theorem for
three-dimensional manifolds*, in *The Smith Conjecture*, Academic Press (1984), §4) is a pair
`(M, P)` of a compact orientable irreducible `M` and a surface `P ⊂ ∂M`, a disjoint union of
incompressible annuli and tori containing every torus component of `∂M`, such that every subgroup
of `π₁(M)` isomorphic to `ℤ²` is conjugate into `π₁` of a component of `P`, and every
`π₁`-injective map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, P)` is homotopic relative to the boundary
into `P`. It is *pared acylindrical* when `∂M ∖ int P` is incompressible and every `π₁`-injective
map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂M ∖ int P)` is homotopic relative to the boundary into
`∂M` (Thurston's condition, on maps rather than embedded annuli). A boundary pattern is attached to
`(M, P)` by taking the components of `P` and of `∂M ∖ int P`. Prove that the conditions are
invariant under isotopy of `P` in `∂M`.

**Checks.**
- *Cusped hyperbolic.* For the compact core of a finite-volume hyperbolic `3`-manifold with torus
  boundary, `(M, ∂M)` is a pared manifold (every `ℤ²` is peripheral, GeometricTopology §7.3).
- *`P` must contain the tori.* `(T² × [0, 1], ∅)` fails the `ℤ²` condition, and `T² × [0, 1]`
  with `P = ∂M` fails the annulus condition through `c × [0, 1]`.
- *Maps, not embeddings.* For a pair of pants `P₀` and `M = P₀ × [0, 1]`, `(M, ∂P₀ × [0, 1])` is
  a pared manifold with `P₀ × {0, 1}` incompressible: `π₁(M)` is free of rank `2`, powers of
  distinct boundary curves of `P₀` are not conjugate, and a power of a boundary curve has
  centralizer generated by that curve. Every simple closed curve of `P₀` is peripheral, so by §2.2
  no annulus with boundary in `P₀ × {0, 1}` is essential, and every incompressible one is parallel
  into `∂M`. The map `(θ, t) ↦ (γ(θ), t)` for a figure-eight curve `γ` of `P₀` is `π₁`-injective,
  and it is not homotopic relative to the boundary into `∂M`, since `γ × {0}` and `γ × {1}` are not
  freely homotopic in the genus-`2` surface `∂M`; so the pair is not pared acylindrical, although
  the condition on embedded annuli holds.

*Needs:* §§1.1–1.4; GeometricTopology §7.3.

### Dependencies

GeometricTopology §§7.3, 8.1–8.4, 8.3.1, 8.5.1, 11.2; Tau Ceti `TauCeti.IsIncompressible`,
`TauCeti.IsHakenSurfaceEmbedding`, `TauCeti.IsBicollared`.

## Layer 2: product regions and `I`-bundles

### 2.1 Parallel surfaces and Waldhausen's isotopy theorem for surfaces

Prove, for `M` compact orientable irreducible:

- *Disjoint isotopic surfaces are parallel.* Two disjoint incompressible closed surfaces in `M`
  that are isotopic cobound a product region `F × [0, 1]` (Waldhausen, *On irreducible
  3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968), §5).
- *Homotopic surfaces are isotopic.* If two incompressible closed connected two-sided surfaces
  `F, G ⊂ int M`, neither a sphere, have homotopic inclusions (after a homeomorphism `F ≅ G`),
  then they are isotopic (Waldhausen, loc. cit., §5). The same for disjoint families
  `F₁, …, Fₙ` and `G₁, …, Gₙ` with `Fᵢ` homotopic to `Gᵢ`: one ambient isotopy carries `⋃ Fᵢ` onto
  `⋃ Gᵢ`.
- *Relative form.* If `∂M` is incompressible and `F, G` are essential surfaces with boundary,
  admissible for a useful boundary pattern, whose inclusions are homotopic as admissible maps,
  then they are isotopic through admissible surfaces.

`Suggested.lean` states the second item for closed `M` as
`exists_ambientIsotopy_image_eq_of_homotopic`, for homotopic bicollared incompressible embeddings
of a closed connected surface with infinite fundamental group.

Route: lift to the cover of `M` with fundamental group `π₁(F)`, in which `F` lifts to a surface
cutting off a product (Waldhausen's argument through the hierarchy of §1.2's normal surfaces);
make `F` and `G` transverse with all intersection curves essential, remove product regions
between them by isotopy, and finish with the first item.

**Checks.**
- *Tori in `T³`.* In `T³ = S¹ × S¹ × S¹` the tori `{x} × S¹ × S¹` and `{y} × S¹ × S¹` are
  disjoint, homotopic and parallel; `{x} × S¹ × S¹` and `S¹ × S¹ × {z}` have different classes in
  `H₂(T³; ℤ)`, so they are not homotopic, and they are not isotopic.
- *Incompressibility is needed.* In `S³` the boundary of a regular neighbourhood of an unknot and
  of a trefoil are homotopic tori (every map of a torus into `S³` is null-homotopic), and are not
  isotopic, their complementary pieces being different.

*Needs:* §§1.1–1.4; GeometricTopology §§3.3, 8.3, 8.3.1; GraphsOfSpaces §6.1.

### 2.2 Essential surfaces in `I`-bundles

Let `N → B` be an `I`-bundle over a compact surface `B` with `χ(B) ≤ 0`, with the boundary
pattern `{∂ₕN, ∂ᵥN}` (or the components of these). Prove: every essential admissible surface in
`N` is isotopic, through admissible surfaces, to a *vertical* surface (a union of fibres over a
two-sided curve or properly embedded arc of `B`) or a *horizontal* one (transverse to the fibres,
covering `B`); an essential annulus with boundary in `∂ₕN` is vertical, over an essential
two-sided curve of `B`; consequently an `I`-bundle over `B` with `χ(B) < 0` is
not acylindrical relative to `∂ₕN` (for a pair of pants `B`, which has no essential curve, through
the vertical annulus over a boundary-parallel curve: it is incompressible, and its boundary circles
lie in different components of `∂ₕN`, so it is not parallel into `∂ₕN`). Prove that `∂ₕN` is
incompressible exactly when `B` is not a disc, a sphere or a projective plane: `∂ₕN → B` is a
two-sheeted cover and `N → B` a homotopy equivalence, so `∂ₕN` is injective on `π₁`, and by §1.1
it is incompressible unless a component is a disc or a sphere, which happens exactly for these
three bases.

**Checks.**
- *Product over a pair of pants.* In `P × [0, 1]` the vertical squares (discs) over the three
  essential arcs joining distinct boundary components are essential and pairwise non-parallel.
- *Twisted bundle over a closed surface.* For `B` closed nonorientable with `χ(B) < 0`, `B` has a
  two-sided essential curve, so the twisted bundle `B ×~ I`, whose boundary is connected, contains
  an essential vertical annulus.

*Needs:* §§1.1, 1.2, 1.4, 2.1; GeometricTopology §1.7.

### 2.3 The `I`-bundle theorem

Prove: let `M` be compact orientable irreducible and `F` a component of `∂M`, not a sphere,
incompressible, with `π₁(F) → π₁(M)` of finite index `n`. Then `n = 1` and there is a homeomorphism
`M ≅ F × [0, 1]` carrying `F` to `F × {0}`, or `n = 2` and `M` is the twisted `I`-bundle over a
closed nonorientable surface `B` with `∂ₕM = F` (Hempel, *3-Manifolds*, Theorem 10.5; the first
Check below shows that a statement for subsurfaces `F ⊂ ∂M` needs an extra hypothesis). Deduce:
an irreducible `M` with incompressible boundary homotopy equivalent to a closed
surface `B ≠ S², P²` is an `I`-bundle over `B`; if a component of `M ∖∖ F`, for `F` a closed
incompressible surface, has `π₁` equal to the image of `π₁` of a copy of `F` in its boundary, it is
a product region. Deduce also that *homotopically atoroidal implies atoroidal*: let `T ⊂ M` be an
incompressible torus with `π₁(T)` conjugate into `π₁(T₀)` for a boundary torus `T₀`; lift `T` to the
cover `M̃` of `M` corresponding to `π₁(T₀)`, in which `T₀` lifts homeomorphically to a boundary
component and which has a compact core `C` containing the lift of `T` with `T₀` a boundary component
of `C` carrying `π₁(C)`; by the theorem `C ≅ T₀ × [0, 1]`, so the lift of `T` is an incompressible
torus in `T² × [0, 1]`, hence parallel to a boundary component (§2.2 for the product `I`-bundle over
a torus, whose essential surfaces are vertical annuli and horizontal tori), so `π₁(T) = π₁(T₀)` up
to conjugacy and `T` is homotopic to an embedding onto a parallel copy of `T₀`; §2.1 makes `T`
isotopic to it, so `T` is `∂`-parallel. The compact core containing `T₀` as a boundary component and
the lift of `T`, and the use of §2.2 for a base of Euler characteristic `0`, are steps of this
roadmap, not taken from a source. Route: the cover of `M` corresponding to `π₁(F)` has `F` as a
boundary component carried homeomorphically, and is compact when `n < ∞`; Hempel's argument with
Haken hierarchies (GeometricTopology §8.3.1) shows it is `F × [0, 1]`, and the covering group has
order `n ≤ 2`.

**Checks.**
- *Whole boundary component.* The hypothesis that `F` is a boundary component is needed: an
  annulus in `∂(S¹ × D²)` winding `3` times around the core is incompressible with `π₁` of index
  `3`, and `S¹ × D²` is not an `I`-bundle with that annulus as horizontal boundary.
- *`K̃`.* For the twisted `I`-bundle over the Klein bottle, `π₁(∂K̃) = ℤ²` has index `2` in the
  Klein bottle group.

*Needs:* §§2.1–2.2; GeometricTopology §§8.3, 8.3.1.

### Dependencies

Layer 1; GeometricTopology §§1.7, 3.3, 8.3, 8.3.1; GraphsOfSpaces §6.1.

## Layer 3: gluing and finiteness

### 3.1 Gluing along incompressible surfaces

Let `A`, `B` be compact connected irreducible `3`-manifolds, `F_A ⊂ ∂A` and `F_B ⊂ ∂B` unions of
boundary components, each component incompressible in its manifold (so not a sphere), and
`φ : F_A → F_B` a homeomorphism; let `X = A ∪_φ B` (GraphsOfSpaces §6.2's `glueAlong`;
GraphManifolds §1.3 for tori). Prove (**gluing lemma**):

- `X` is irreducible, the image `F` of `F_A` is incompressible in `X`, `π₁(A)` and `π₁(B)` inject
  into `π₁(X)`, and `π₁(X)` is the amalgam (for connected `F_A`) or the fundamental group of the
  graph of groups (in general) of GraphsOfSpaces §6.2;
- every component of `∂A ∖ F_A` or `∂B ∖ F_B` that is incompressible in its piece is
  incompressible in `X`;
- the same for a self-gluing `A / φ` of two disjoint unions of components `F, F' ⊂ ∂A` by
  `φ : F → F'` (GraphsOfSpaces §6.2's `selfGlue`), with an HNN extension.

`Suggested.lean` states the irreducibility and incompressibility of the first item, for a closed
connected surface with infinite fundamental group cutting a `3`-manifold into two pieces, as
`isSphereBoundsBall_and_isIncompressible_of_separating`.

Deduce Calegari–Freedman–Walker's Remark 3.21: if `A` and `B` are connected, orientable and
irreducible with `∂A = ∂B = S` (identified), `S` nonempty, incompressible in both and not a
sphere, then `AB = A ∪_S B̄`, `AA` and `BB` are closed, connected, oriented and irreducible, and
are not `S³` (they contain an incompressible surface), so they are prime and lie in CFW's `Ṗ`.
Note for CFW: a sphere component of `∂A` would bound a ball in the irreducible `A`, making
`A = B³` and `S = S²`; so "`S` not homeomorphic to `S²`" already excludes sphere components.

Route: an innermost-disc argument on a sphere in `X` transverse to `F`, using incompressibility of
`F` on both sides and irreducibility of `A` and `B`; incompressibility through van Kampen and the
injectivity of the vertex groups of a graph of groups with injective edge maps
(GraphsOfSpaces §5.1, with §6.2 for the identification of `π₁` of the gluing) and the loop
theorem.

**Checks.**
- *Compressible gluing.* Two solid tori glued along their boundaries give `S³`, `S¹ × S²` or a lens
  space; `S¹ × S²` is reducible. Incompressibility is needed.
- *Torus-knot exteriors.* Gluing two trefoil exteriors along their boundary tori gives an
  irreducible closed manifold with an incompressible torus, the glued manifold of
  GeometricTopology §8.5's Check.
- *Doubles.* The double of a handlebody of genus `g ≥ 1` along its boundary is `#_g S¹ × S²`,
  reducible: the boundary compresses.

*Needs:* §§1.1–1.2; GraphsOfSpaces §§5.1, 6.1, 6.2; GraphManifolds §1.3; GeometricTopology §§1.3,
8.1, 8.2; Tau Ceti `TauCeti.IsSphereBoundsBall`, `TauCeti.IsBicollared`.

### 3.2 Kneser–Haken bounds and independent tori

Prove, for compact irreducible `M`:

- *Kneser–Haken finiteness relative to the boundary.* There is a bound, depending on a
  triangulation of `M`, on the number of components of a family of disjoint essential surfaces
  (closed or with boundary in `∂M`, relative to a boundary pattern) no two of which are parallel
  and none parallel into `∂M`; the closed case is GeometricTopology §8.2 (Hatcher, Proposition
  1.7), the relative case uses GeometricTopology §8.3.1's normal surfaces.
- *Independent tori.* Call a family of disjoint incompressible tori *independent* when no two are
  isotopic. The supremum `m(M)` of the sizes of independent families is finite: by §2.1 two
  isotopic disjoint tori are parallel, and a component `T² × [0, 1]` of the complement bounded
  by one torus on both sides makes `M` a torus bundle, so the family has size `1`; otherwise
  Kneser–Haken finiteness applies. This is the first term `m` of Calegari–Freedman–Walker's
  complexity `c_S` (Definition 4.20), "the maximum number of pairwise disjoint pairwise
  non-isotopic incompressible tori".
- *Comparison with JSJ.* For closed orientable irreducible `M`, the tori of a JSJ decomposition
  (GeometricTopology §8.5) form an independent family, so their number `m'` satisfies
  `m' ≤ m`; two isotopic JSJ tori would cobound a product region whose removal from the family
  leaves a torus decomposition, contradicting minimality.
- *The same for annuli.* For `M` with incompressible boundary the number of disjoint pairwise
  non-parallel essential annuli is bounded.

`Suggested.lean` defines independent families of locally flat tori as `IsIndependentTorusFamily`
and states the closed case as `bddAbove_isIndependentTorusFamily` and
`card_le_independentTorusNumber`, with the junk value `0` of `independentTorusNumber` on unbounded
families.

**Checks.**
- *`T³`.* `m(T³) = 1` (disjoint incompressible tori in `T³` are parallel coordinate tori), while
  `T³` has infinitely many non-isotopic incompressible tori, which intersect.
- *Product with a surface.* For `M = Σ_g × S¹`, `g ≥ 2`, the vertical tori over a pants
  decomposition of `Σ_g` give `m = 3g − 3`, while the JSJ family is empty, `m' = 0`.
- *Anosov torus bundle.* `m = m' = 1`.

*Needs:* §§1.2, 2.1; GeometricTopology §§8.2, 8.3.1, 8.5, 11.2; Tau Ceti
`TauCeti.IsJSJDecomposition`, `TauCeti.AmbientIsotopy`.

### 3.3 The union lemma for acylindrical caps

Let `C` be compact orientable irreducible with incompressible boundary, at least one component of
which has genus `≥ 2`, such that every incompressible torus in `C` is `∂`-parallel. For each
boundary component `F_i` of genus `g_i ≥ 2` let `N_i` be compact orientable irreducible with
connected incompressible boundary of genus `g_i`, atoroidal and acylindrical, and glue `N_i` to `C`
along `F_i ≅ ∂N_i` by an orientation-reversing homeomorphism; let `W = C ∪ ⋃ N_i`. Prove:

- `W` is compact, orientable and irreducible, its boundary is the union of the torus components
  of `∂C`, which are incompressible in `W`, and `π₁(C) → π₁(W)` is injective (§3.1);
- `W` is atoroidal: an incompressible torus `T ⊂ W` is isotoped to meet `⋃ F_i` in curves
  essential in both; each annulus of `T ∩ N_i` is incompressible, hence `∂`-parallel in the
  acylindrical `N_i` and removed by isotopy; so `T ⊂ C` or `T ⊂ N_i`; in `N_i` it would be
  `∂`-parallel to a surface of genus `≥ 2`, impossible; in `C` it is parallel to a torus component
  of `∂C`, which is a component of `∂W`;
- `W` is not Seifert fibred: an incompressible surface of genus `≥ 2` in an irreducible Seifert
  fibred space is horizontal (GeometricTopology §8.4), so cutting along `F_i` would make `N_i` an
  `I`-bundle (GraphManifolds §2.8) with connected horizontal boundary, which is not acylindrical
  (§2.2);
- `W` is Haken.

This is the topological lemma by which TamenessAndTheCoveringTheorem proves that a finitely
generated, torsion-free, freely indecomposable Kleinian group embeds in a Kleinian group of finite
covolume, the embedding that the proof of Agol's Corollary 9.4 (*The virtual Haken conjecture*)
takes from Morgan (1984); the existence of the caps `N_i` and the hyperbolic
structure on `W` are not part of this section.

**Checks.**
- *A cap is needed.* For `C = T² × [0, 1]`, which has no boundary of genus `≥ 2`, `W = C` is
  Seifert fibred; the hypothesis excludes it.
- *Fuchsian core.* For `C = Σ_g × [0, 1]`, `W = N ∪ N'` is closed, atoroidal and not Seifert
  fibred, although `C` itself has essential annuli; the argument never uses acylindricity of `C`.
- *Acylindrical caps are needed.* The twisted `I`-bundle `N = B ×~ I` over a closed
  nonorientable `B` with `χ(B) = 1 − g` has connected incompressible boundary of genus `g` and is
  atoroidal, but not acylindrical (§2.2's Check). For `C = Σ_g × [0, 1]` with both caps equal to
  `N`, glued so that `W` is the double of `N` along its boundary, `W` is the orientable circle
  bundle over `B`, which is Seifert fibred.

*Needs:* §§2.2, 3.1; GeometricTopology §8.4; GraphManifolds §2.8.

### Dependencies

Layers 1–2; GraphsOfSpaces §§5.1, 6.1–6.2; GraphManifolds §§1.3, 2.8; GeometricTopology §§1.3,
8.1–8.5, 8.3.1, 11.2.

## Layer 4: Seifert pairs and `I`-pairs

### 4.1 Essential annuli and tori in Seifert fibred spaces

For `X` compact orientable irreducible Seifert fibred with `∂X ≠ ∅` and the boundary pattern of
fibred annuli and tori `Φ ⊂ ∂X`, prove: every essential admissible annulus or torus is isotopic to a
vertical one (a union of fibres over an arc or curve of the base orbifold avoiding cone points)
unless `X` is `S¹ × D²`, `T² × [0, 1]` or `K̃`, in which it is vertical for one of the fibrations
(Hatcher, Lemma 1.16 and Proposition 1.14, with boundary patterns). For closed `X`, every
incompressible torus is isotopic to a vertical torus or to a horizontal one, and horizontal tori
occur exactly when the base orbifold is Euclidean and the Euler number is `0` (GeometricTopology
§8.4's vertical and horizontal surfaces; GraphManifolds §2.8); the restrictions of two
fibrations of `X` to `∂X` are isotopic unless `X` is one of these three (Hatcher, Lemma 1.17); an
atoroidal compact irreducible manifold containing an essential annulus with boundary on tori is
Seifert fibred (Hatcher, Lemma 1.18), and its generalization with a boundary pattern.

**Checks.**
- *Torus-knot exterior.* The essential annulus of the trefoil exterior is vertical, over an arc
  separating the two cone points of `D²(2, 3)`.
- *`T² × [0, 1]`.* The annulus `c × [0, 1]` is vertical for the fibration by circles parallel to
  `c`, horizontal for the others.
- *Closed, horizontal.* The torus bundle with monodromy of order `6`, the Seifert fibred space over
  `S²(2, 3, 6)` with Euler number `0`, has its fibre torus horizontal and incompressible; it is
  not isotopic to a vertical torus, `S²(2, 3, 6)` having no essential curve.

*Needs:* §§1.2–1.4; GeometricTopology §8.4; GraphManifolds §§2.1, 2.8.

### 4.2 JS pairs

A **Seifert JS pair** is `(X, Φ)` with `X` compact orientable Seifert fibred and `Φ ⊂ ∂X` a union
of fibred annuli and tori; an **`I`-pair** is `(X, ∂ₕX)` for an `I`-bundle `X` over a compact
surface. A JS pair `(X, Φ)` in `(M, ∂M)` is a submanifold `X ⊂ M` with `X ∩ ∂M = Φ` whose
frontier is a union of properly embedded annuli and tori of `M`; by the collar convention
(Conventions), a component of `X` may be a collar `T × [0, 1]` of a torus component `T` of `∂M`
(a Seifert JS pair with `Φ = T × {0}`), whose frontier torus `T × {1}` is `∂`-parallel. It is
*essential* when every frontier component other than such a `T × {1}` is essential and no two
components of `X` meet. **Product components are allowed**: a component of `X` may be
a product region `A × [0, 1]` or `T² × [0, 1]` between two parallel frontier components, for
example a *rectangle* `A × [0, 1]` with `A` an annulus, `(∂A) × [0, 1]` its frontier and
`A × {0, 1} ⊂ ∂M`, which is an `I`-pair over the annulus `A`, or the collar of a JSJ torus lying
between two simple pieces (AFW's item (3)). This is the convention of Jaco–Shalen, Johannson and
AFW, it is the one used in §§6.1–6.6, and §6.4 lists rectangles among the components of `Σ`.
Prove:
an `I`-pair over an annulus or a Möbius band is also a Seifert JS pair (`A × [0, 1]` and
the twisted `I`-bundle over the Möbius band, a solid torus whose core is an exceptional fibre of
multiplicity `2`, the model `V(1, 2)` of GraphManifolds §2.2); the regular neighbourhood of a
vertical essential annulus or torus in a Seifert JS pair is a Seifert JS pair; the union of two
essential JS pairs meeting along frontier annuli whose fibrations agree is an essential JS pair.

**Checks.**
- *A rectangle between simple pieces.* If an essential annulus `E` of `M` separates two simple
  pieces, a product neighbourhood `E × [0, 1]` is a rectangle in the sense above (it meets `∂M` in
  `(∂E) × [0, 1]`, and its frontier is the two parallel annuli `E × {0}` and `E × {1}`); it is an
  essential JS pair, the smallest one enclosing `E`, and a component of `Σ`.
- *Solid torus of degree `d`.* A solid torus `V ⊂ M` meeting `∂M` in `k` annuli whose cores have
  total degree `d` around the core of `V` (Calegari–Freedman–Walker §4.2, "degree") is a Seifert JS
  pair fibred with core of multiplicity the common winding number; if `d = 1` its frontier is
  `∂`-parallel, so it is not essential.
- *`I`-bundle over a disc.* `(D² × [0, 1], D² × {0, 1})` is an `I`-pair, inessential because its
  frontier annulus `∂D² × [0, 1]` is compressible.

*Needs:* §§1.2, 2.2, 4.1; GraphManifolds §2.2.

### 4.3 Small pieces

Prove the facts about the pieces with several JS pair structures that the characteristic
submanifold and its users need:

- a solid torus JS pair meeting `∂M` in two annuli each of degree `1` around its core is an
  `I`-pair over an annulus and a Seifert JS pair with no exceptional fibre; one meeting `∂M` in one
  annulus of degree `2` is a Seifert JS pair over `D²(2)` and an `I`-pair over the Möbius band; in
  every other case the solid torus has one Seifert structure compatible with its annuli (the
  mathematics of Calegari–Freedman–Walker's Convention 4.14);
- `K̃` has the two fibrations, over the disc with two cone points of order `2` and over the
  Möbius band with no exceptional fibre (GeometricTopology §8.4, from Hatcher, Theorem 2.3), and
  as a JS pair meeting `∂M` in annuli it is a Seifert JS pair for exactly those of the two
  fibrations whose fibres are isotopic to the cores of the annuli, and for neither otherwise
  (Calegari–Freedman–Walker, before Convention 4.16);
- `T² × [0, 1]` with `Φ = T² × {0, 1}` is an `I`-pair, and with `Φ` a union of parallel annuli in
  one end it is a Seifert JS pair for the fibration by circles parallel to them.

**Checks.**
- *The two solid tori of degree `2`.* The first meets `∂M` in two annuli and the second in one,
  so they are distinguished by `Φ`, as Calegari–Freedman–Walker distinguish them.

*Needs:* §§4.1–4.2; GeometricTopology §8.4; GraphManifolds §2.2.

### Dependencies

Layers 1–2; GeometricTopology §8.4; GraphManifolds §§2.1, 2.2, 2.8.

## Layer 5: the annulus and torus theorems

### 5.1 Singular annuli and tori

Prove the basic theory of essential maps (Conventions): an essential map of an annulus or torus
is homotopic to one in general position whose singular set is a union of double curves; an
essential map of a torus into a Seifert fibred `X` with infinite `π₁`, not homotopic into `∂X`,
is homotopic to a covering of the preimage of a closed curve of the base orbifold (an immersed
vertical torus) or, when the base orbifold is Euclidean and the Euler number is `0`, to a covering
of a horizontal torus; for `M` with incompressible boundary,
an essential map of an annulus has boundary curves essential in `∂M`; the existence of an
essential map of a torus is equivalent to `M` not being homotopically atoroidal, and of an
annulus to the existence of `γ ∈ π₁(M)` nontrivial with `γ` conjugate into two distinct boundary
subgroups, or into one boundary subgroup by two non-equal cosets (the algebraic annulus
condition).

**Checks.**
- *Peripheral.* In `T² × [0, 1]` the identity map of `T² × {1/2}` is homotopic into the boundary,
  so it is not essential.
- *Immersed, not embedded.* In `Σ(2, 3, 7)` the essential torus maps are coverings of immersed
  vertical tori over closed geodesics of `S²(2, 3, 7)`; no vertical torus is embedded.

*Needs:* §§1.2–1.3; GeometricTopology §§8.1, 8.4.

### 5.2 The annulus theorem

Prove: let `M` be compact orientable irreducible with nonempty incompressible boundary. If there is
an essential map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂M)`, then `M` contains an embedded essential
annulus (Jaco–Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math. Soc. 220 (1979);
Johannson, LNM 761; Scott, *A new proof of the annulus and torus theorems*, Amer. J. Math. 102
(1980)). The same holds for admissible maps relative to a useful boundary pattern (§1.4),
with an admissible embedded essential annulus in the conclusion (Johannson's form). Route:
Scott's, through the cover corresponding to the image of `π₁` of the annulus, the
core theorem in that cover and the tower argument with the loop theorem (GeometricTopology §8.1);
or Jaco–Shalen's, through the hierarchy of §1.2.

**Checks.**
- *Hyperbolic with geodesic boundary.* For an `M` whose interior has a hyperbolic structure with
  totally geodesic boundary, no essential annulus exists, singular or embedded, every element of
  `π₁` conjugate into two boundary subgroups being trivial.
- *`F × [0, 1]`.* The vertical annuli are embedded essential annuli.

*Needs:* §§1.2, 1.4, 5.1; GeometricTopology §§8.1, 8.3, 8.3.1.

### 5.3 The torus theorem for Haken manifolds

Prove: let `M` be compact orientable irreducible and Haken, with incompressible boundary. If there
is an essential map `T² → M`, then `M` contains an embedded essential torus or `M` is Seifert fibred
(Jaco–Shalen; Johannson; Feustel, *On the torus theorem and its applications*, Trans. Amer. Math.
Soc. 217 (1976)). For `M` with empty or toroidal boundary: if `π₁(M)` contains `ℤ²` not conjugate
into `π₁` of a boundary component, `M` contains an essential torus or is Seifert fibred.
`Suggested.lean` states the closed case as `exists_isIncompressible_torus_or_isSeifertFibered`.
Route (Jaco–Shalen's, through Seifert JS pairs): cut `M` along a Haken surface `F`
(GeometricTopology §8.3) and put the essential torus map in general position with respect to `F`, so
that it meets `F` in essential curves and `M ∖∖ F` in essential singular annuli for the pattern of
§1.4; the annulus theorem in its pattern form (§5.2) gives embedded essential annuli in `M ∖∖ F`,
whose regular neighbourhoods together with §4.1's annulus lemma (the generalization of Hatcher's
Lemma 1.18) span Seifert JS pairs (§4.2) carrying the pieces of the map; gluing these across `F`
gives a Seifert fibred submanifold `Y ⊂ M` into which the map is homotopic. A frontier torus of `Y`
that is not `∂`-parallel is the embedded essential torus; if every frontier torus is `∂`-parallel,
`M` is `Y` with collars added and is Seifert fibred. The assembly of the JS pairs across `F` and the
final dichotomy are written out here, following Jaco–Shalen's characteristic pair argument rather
than a cited lemma. The route does not use Waldhausen's Seifert fibre space theorem.

Deduce, with §5.2 in its boundary-pattern form, the topological form of pared manifolds (§1.5): for
`M` compact orientable irreducible and Haken, not Seifert fibred, and `P ⊂ ∂M` a union of
incompressible annuli and tori containing the torus components of `∂M` with `∂M ∖ P` incompressible,
`(M, P)` is a pared manifold exactly when every incompressible torus in `M` is `∂`-parallel and
`M` is acylindrical relative to `P` (Conventions: every incompressible annulus with boundary in `P`
is parallel into `P`). Requiring only that essential annuli be parallel into `P` is not enough
(Check below).

**Checks.**
- *The Seifert alternative is needed.* Let `M` be the closed orientable Seifert fibred space
  over `S²(3, 6, 6)` with fibre invariants `(3, −1)`, `(6, 1)`, `(6, 1)`, so Euler number
  `−1/3 + 1/6 + 1/6 = 0`. Euler number `0` gives a horizontal surface (GraphManifolds
  §2.8), of genus `≥ 2` as the base is hyperbolic, so `M` is Haken; `π₁(M)` contains `ℤ²`
  (the fibre and a lift of an infinite-order element of the base group); and `M` contains no
  incompressible torus, the base having no essential curve and no horizontal torus existing.
- *The Haken hypothesis.* `Σ(2, 3, 7)` (§1.3's Check) has `ℤ² ≤ π₁` and no incompressible torus;
  it is not Haken, and Scott's torus theorem covers it through the centre of `π₁`.
- *Hyperbolic pieces.* For a closed hyperbolic `M` there is no `ℤ²` (GeometricTopology §7.2), so
  the hypothesis is never met.
- *Parallel annuli in `P`.* Let `M` be hyperbolic with totally geodesic boundary of genus `2`, and
  `P = P₁ ∪ P₂` two disjoint parallel annuli in `∂M` with the same nonseparating core. Then
  `∂M ∖ P` (an annulus and a twice-punctured torus) is incompressible and `M` has no essential
  annulus or torus, but the annulus between `P₁` and `P₂`, pushed into `M`, is incompressible with
  boundary in `P` and not parallel into `P`; it is a `π₁`-injective map
  `(S¹ × [0, 1], S¹ × {0, 1}) → (M, P)` joining two components of `P`, so `(M, P)` is not
  pared.

*Needs:* §§1.4, 1.5, 4.1, 4.2, 5.1–5.2; GraphManifolds §2.8; GeometricTopology §§7.2, 8.3,
8.4.

### 5.4 Scott's torus theorem

Prove: let `M` be closed, orientable and irreducible. If `π₁(M)` has a subgroup isomorphic to
`ℤ²`, then `M` contains an incompressible torus or `π₁(M)` has a nontrivial cyclic normal
subgroup (Scott, *A new proof of the annulus and torus theorems*, Amer. J. Math. 102 (1980)).
`Suggested.lean` states it as `exists_isIncompressible_torus_or_cyclic_normal`. No Haken or
geometrization hypothesis enters. The form "incompressible torus or Seifert fibred" for all
closed orientable irreducible `M` follows with the Seifert fibre space theorem, whose general case
is GeometrizationAndItsConsequences' and is stated there.

**Checks.**
- *`T³`.* It contains incompressible tori and its `π₁ = ℤ³` has many cyclic normal subgroups;
  both alternatives hold.
- *Closed hyperbolic.* `π₁` contains no `ℤ²`; the theorem says nothing.
- *`Σ_g × S¹`.* Its `π₁` has the centre `ℤ` and contains vertical incompressible tori.

*Needs:* §5.1; GeometricTopology §§8.1, 8.2; Tau Ceti `TauCeti.IsIncompressible`,
`TauCeti.IsLocallyFlat`.

### Dependencies

Layers 1–4; GeometricTopology §§7.2, 8.1–8.4, 8.3.1; GraphManifolds §2.8.

## Layer 6: the characteristic submanifold

Throughout, `M` is compact, orientable, irreducible and Haken (closed Haken, or with nonempty
incompressible boundary), with a useful boundary pattern `m` (the complete pattern of `∂M`
unless stated).

### 6.1 Definition and existence

A **characteristic submanifold** (Jaco–Shalen's characteristic pair; Johannson's characteristic
submanifold) of `(M, m)` is the union `(Σ, Φ)` of an essential JS pair `(Σ₀, Φ₀)` (§4.2) such that
every essential map of a Seifert JS pair or an `I`-pair into `(M, ∂M)` (Conventions, essential
maps), admissible for `m`, is homotopic as an admissible map into `(Σ₀, Φ₀)`, and no essential JS
pair properly contained in it, up to isotopy, has this property, with a collar of each torus
component of `∂M` disjoint from `Σ₀` (Conventions, collars); `(Σ, Φ)` is again an essential JS
pair with the enclosing property. Prove its existence. Route: Jaco–Shalen's characteristic pair
theorem, by induction along a hierarchy, using the annulus theorem (§5.2), the torus theorem (§5.3),
Kneser–Haken finiteness for essential annuli and tori (§3.2) and the description of essential annuli
and tori in JS pairs (§§4.1–4.3); or Johannson's route through the characteristic families of annuli
and tori.

*Needs:* §§3.2, 4.1–4.3, 5.2–5.3.

### 6.2 Uniqueness up to isotopy

Prove: any two characteristic submanifolds of `(M, m)` are isotopic, by an isotopy preserving the
pattern; every homeomorphism of `(M, m)` carries `Σ` to a submanifold isotopic to `Σ`; the
*essential frontier* of `Σ`, its frontier components other than the inner boundaries of collars of
torus components of `∂M`, is, up to isotopy and with parallel components identified, the unique
family of essential annuli and tori that is minimal under inclusion among families cutting `M` into
JS pairs and pieces that are *simple* (Johannson, LNM 761; Neumann–Swarup, *Canonical
decompositions of 3-manifolds*, Geom. Topol. 1 (1997)). A piece `C` is simple when it is
atoroidal, neither a Seifert JS pair nor an `I`-pair, and every incompressible annulus in `C` with
boundary in `C ∩ ∂M` is parallel, relative to its boundary, into `C ∩ ∂M` or onto a frontier
annulus of `C` together with two collars of its boundary circles in `C ∩ ∂M` (the second
alternative is Neumann–Swarup's parallelism to the frontier, their Definition 3.1; it is needed
because a frontier annulus pushed into `C` is such an annulus). The collars are not seen by this
characterization: they are the collars that §6.1 adds, of the torus components of `∂M` disjoint from
`Σ₀`. *Parallel components identified* means: a product component `E × [0, 1]` of `Σ` (§4.2: a
rectangle, or the collar of a torus between two simple pieces) has two frontier components `E × {0}`
and `E × {1}`, parallel through it, and the minimal family contains one copy of `E` for it; so does
a component `E × [0, 1]` of the closure of `M ∖ Σ` that is a product region between two frontier
components `E × {0}` and `E × {1}` of `Σ`, which occurs where two of the JS pairs into which the
minimal family cuts `M` meet along `E` (Neumann–Swarup, §4); any two frontier components of `Σ` that
are parallel in `M` arise in one of these two ways. Conversely `Σ` is, up to isotopy, the union of
the JS pairs into which the minimal family cuts `M`, a product component `E × [0, 1]` for each
member `E` with simple pieces on both sides, and the collars; the closure of `M ∖ Σ` consists of the
simple pieces and a product region `E × [0, 1]` for each member `E` with JS pairs on both sides.
Route: Waldhausen's isotopy of homotopic surfaces (§2.1) applied to the frontiers, with §4.1 for
annuli in the pieces.

**Checks.**
- *Products.* For `M = F × [0, 1]`, `F` closed of genus `≥ 2`, `Σ = M`, an `I`-pair, with empty
  frontier.
- *Simple manifolds.* For a hyperbolic `M` with totally geodesic boundary of genus `≥ 2`, `Σ` is
  empty; for the compact core of a cusped hyperbolic manifold, `Σ₀` is empty and `Σ` is the union
  of the collars of the boundary tori that §6.1 adds, and its essential frontier is empty, the
  minimal family of the characterization.
- *Seifert manifolds.* A Seifert fibred `M` other than `S¹ × D²` is its own characteristic
  submanifold.

*Needs:* §§2.1, 4.1, 6.1; GeometricTopology §8.3.1.

### 6.3 The enclosing theorem

Prove: every essential admissible map of a Seifert JS pair or an `I`-pair into `(M, m)` is
homotopic, through admissible maps, into `Σ`. Route: by the defining property of §6.1, with
the uniqueness of §6.2 making the conclusion independent of the choice of `Σ`.

Prove the **embedded, simultaneous form**: let `F₁, …, Fₙ` be pairwise disjoint embedded essential
annuli and tori in `M`, admissible for `m`, and `X₁, …, X_k` pairwise disjoint embedded essential
JS pairs in `(M, ∂M)`, admissible for `m` and disjoint from the `Fᵢ`. Then one admissible ambient
isotopy of `M` carries every `Fᵢ` into `Σ` (into the interior of a component, or onto a frontier
component) and every `Xⱼ` into `Σ`. Moreover, if some of the `Fᵢ` already lie in `Σ` or in its
frontier, the isotopy can be taken to fix them. The surface case is Jaco–Shalen's statement that
every essential annulus or torus is isotopic into the characteristic pair (*Seifert fibered
spaces in 3-manifolds*), and Johannson's statement of the enclosing property for essential
submanifolds (*Homotopy equivalences of 3-manifolds with boundaries*); the simultaneous form and
the relative clause are assembled here. Route:
- a regular neighbourhood of `Fᵢ` is a Seifert JS pair (`E × [0, 1]` or `T² × [0, 1]`), so the
  homotopy form above homotopes the inclusion of each `Fᵢ` and each `Xⱼ` admissibly into `Σ`;
- inside a component of `Σ` an essential annulus or torus is homotopic to a vertical one, or to a
  horizontal one in the cases of §4.1, and the essential frontier annuli and tori of each `Xⱼ`
  likewise;
- the family and relative forms of Waldhausen's isotopy theorem (§2.1) turn these homotopies of
  disjoint embedded surfaces into one ambient isotopy, applied to the frontier of `Σ` together with
  the `Fᵢ` and the frontiers of the `Xⱼ`, so that no surface crosses the frontier of `Σ`, the
  surfaces already in position staying fixed;
- once its frontier lies in `Σ`, a component of an `Xⱼ` lies in `Σ`, or meets the complement only in
  product regions of §6.2. It contains no simple piece of the complement: such a piece would be
  bounded by essential annuli and tori of `Xⱼ`, and by §4.1 such a submanifold of a Seifert JS pair
  or an `I`-pair is itself a Seifert JS pair or an `I`-pair, which a simple piece is not. A product
  region `E × [0, 1]` inside `Xⱼ`, between components `Σ₁` and `Σ₂` of `Σ`, is pushed out of `Xⱼ` by
  a further isotopy when `Xⱼ` meets `Σ₁` or `Σ₂` next to it only in a collar of `E × {0}` or
  `E × {1}`; otherwise the fibration of `Xⱼ` would induce on `E` the fibres of both `Σ₁` and `Σ₂`
  (§§4.1, 4.3), and `Σ₁ ∪ E × [0, 1] ∪ Σ₂` would be a JS pair, against the minimality of the family
  of §6.2.

Prove that the complementary pieces are **pared acylindrical relative to their frontier**. Let `C`
be a component of the closure of `M ∖ Σ` other than the product regions between two frontier
components of `Σ` (§6.2), which are JS pairs and not pared, `P_C` its frontier in `M` (essential
annuli and tori, and inner boundaries of collars), and `R_C = C ∩ ∂M`, with the pattern induced
from `m` (§1.4). Then:
- every incompressible annulus in `C` with both boundary circles in `P_C` is parallel into `P_C`;
- every incompressible annulus in `C` with one boundary circle in `P_C` and one in `R_C` (a *mixed*
  annulus) is parallel, relative to the pattern, into `P_C ∪ R_C`, that is, cobounds with an
  annulus of `P_C ∪ R_C` meeting `∂P_C` in one circle a solid torus in which it is parallel;
- no component of `R_C` is an annulus with boundary in `∂P_C`;
- together with the simplicity of `C` (§6.2), `(C, P_C)` is a pared manifold in the sense of §1.5
  with `R_C` incompressible, and is pared acylindrical: every `π₁`-injective map
  `(S¹ × [0, 1], S¹ × {0, 1}) → (C, R_C)` is homotopic relative to the boundary into `∂C`.
This is Johannson's statement that the complementary pieces of the characteristic submanifold,
with their induced boundary patterns, are simple (*Homotopy equivalences of 3-manifolds with
boundaries*, LNM 761).
Route: maximality of `Σ`. An annulus `E` of the first or second kind that is not parallel into
`P_C ∪ R_C` has its boundary circles parallel to the cores of the frontier annuli it meets (they are
essential there). For an adjacent Seifert component the circles `∂E` are fibres, and a regular
neighbourhood of `E` together with that component is a Seifert JS pair; for an adjacent `I`-pair,
`E` together with the frontier annuli it meets yields an essential annulus or torus of `M` meeting
`C`, whose regular neighbourhood is a Seifert JS pair (§4.3 for products over annuli). Either way
an essential JS pair arises that is not isotopic into `Σ`, its part in `C` not being so, against
the embedded enclosing theorem above. An
annulus component `Q` of `R_C` with `∂Q ⊂ ∂P_C` gives, pushed into `C`, an annulus of the first
kind, so it is parallel into `P_C`, and then `C` is the product region between them, a JS pair,
against simplicity. The case analysis by the type of the adjacent components is written out here
following Johannson's maximality argument, not taken from a stated lemma.

The map forms that §1.5 asks for come from the homotopy form of the enclosing theorem (first
paragraph), through the Bass–Serre tree of the splitting of `π₁(M)` along the frontier of `Σ`,
whose vertex and edge groups inject (GraphsOfSpaces §§5.1, 5.3): a subgroup of `π₁(C)` that is
conjugate in `π₁(M)` into the group of a component of `Σ` fixes two vertices, so it is conjugate in
`π₁(C)` into the group of a component of `P_C`. This puts every `ℤ²` of `π₁(C)`, whose torus map is
homotopic into `Σ`, into the group of a torus of `P_C`. A `π₁`-injective map of an annulus into
`(C, P_C)` that is not homotopic relative to the boundary into `P_C`, extended across the adjacent
components of `Σ` as in the embedded case, would be an essential map of a JS pair not homotopic into
`Σ`. A `π₁`-injective map of an annulus into `(C, R_C)` that is essential in `M` is homotopic into
`Σ` with its ends moving in `∂M`, so its ends are homotopic in `R_C` to powers of circles of
`∂P_C`; sliding them onto `P_C` gives a map of the previous kind, so the given map is homotopic
relative to the boundary into `∂C`. One that is homotopic in `M` into `∂M` is homotopic relative to
the boundary into `∂C`, the homotopy being pushed off the incompressible frontier.

**Checks.**
- *A JSJ torus.* For a closed `M` with one JSJ torus `T` separating two hyperbolic pieces, `T` is
  carried onto the frontier of the product component `T × [0, 1]` of `Σ`; the isotopy cannot carry
  `T` into a simple piece.
- *An annular frontier.* Glue two hyperbolic manifolds `M₁`, `M₂` with totally geodesic boundary
  of genus `2` along annular neighbourhoods `E` of simple closed geodesics in their boundaries.
  Both are simple, so `Σ` is the rectangle `E × [0, 1]` (§6.2), and the piece `C ≅ M₁` has
  `P_C = E × {0}`. The frontier annulus pushed into `C` is incompressible with boundary in `R_C`
  and is parallel onto `E × {0}`, not into `R_C`; `C` is simple and `(C, P_C)` pared acylindrical
  because §6.2 admits that parallelism and §1.5 asks for a homotopy into `∂C`, not into `R_C`.
- *Homotopic in `M`, not in `Σ`.* For a torus bundle `M` with Anosov monodromy `A`, `Σ` is the
  complement of an open collar of the fibre, a copy of `T² × [0, 1]` (§6.2). The inclusion `f` of a
  fibre into `Σ` and `f ∘ A` are homotopic in `M`, by pushing once around the base circle, but not
  in `Σ`, where they induce `1` and `A` on `π₁ = ℤ²`: the enclosing theorem places a map in `Σ`
  up to homotopy in `M` only.

*Needs:* §§1.5, 2.1, 4.1–4.3, 6.2; GraphsOfSpaces §§5.1, 5.3.

### 6.4 The characteristic submanifold relative to an incompressible boundary

Let `M` have incompressible boundary `S = ∂M` and the complete pattern. Prove the description of
Calegari–Freedman–Walker's Definition 4.4 and Theorem 4.5:

- every component of `Σ` is of one of three kinds: (1) a Seifert fibred submanifold disjoint from
  `S` (CFW's *free factors*), (2) an `I`-bundle over a surface meeting `S` in its `∂I`-bundle
  (*proper `I`-bundles*), (3) a Seifert fibred submanifold meeting `S` in fibred annuli and tori,
  the fibration extending over its intersection with `S`;
- the closure of the complement of `Σ` is a union of simple pieces and of product regions between
  two frontier components of `Σ` (§6.2); `Σ` is unique up to isotopy (§6.2);
- **insulation** (CFW Remark 4.7): let `X` be a Seifert fibred piece and `T` a torus component
  of `∂X` meeting `S` in parallel annuli `A_i` whose circle fibration does not extend over `X`;
  then a parallel copy `T × [0, 1]` of `T`, with `T × {0}` facing `X` and the `A_i` in
  `T × {1}`, is inserted between `X` and `S` as a piece of kind (3), fibred by circles parallel
  to the cores of the `A_i`, and `X` no longer meets `S` along the `A_i` (so it becomes a free
  factor when it met `S` only there). Prove that the submanifold `Σ_CFW` obtained from `Σ` by
  inserting these insulators satisfies the first two items, and that every torus component of
  `S` has a collar in `Σ_CFW`;
- **the decomposition of CFW Remark 4.21**: `M = A_F ∪ A_I ∪ A_C`, with `A_F` the Seifert
  components (kinds (1) and (3)), `A_I` the `I`-bundle components (kind (2)), `A_C` the closure of
  the complement; a solid torus component lies in `A_I` exactly when it is `A × [0, 1]` with
  `A × {0, 1} ⊂ S`, `K̃` with all of its boundary in `S` lies in `A_F`, a proper `T² × [0, 1]` lies
  in `A_I`, and the collar of a torus component of `S` adjacent to an atoroidal acylindrical piece
  lies in `A_F`; these are the structures of §4.3, with the choices that CFW's Conventions
  4.14–4.18 make, which belong to PositivityOfUniversalPairings;
- **uniqueness**: `Σ_CFW` is unique up to isotopy, by §6.2. CFW's Definition 4.4 singles out the
  characteristic submanifold as the one whose complement is atoroidal and acylindrical with the
  fewest frontier components; read literally this is false, since deleting the collar of a torus
  component of `S` adjacent to a simple piece keeps the complement atoroidal and acylindrical and
  lowers the number of frontier components, while CFW's Remark 4.21 keeps that collar in `A_F`
  (first Check). This roadmap supplies CFW's Theorem 4.5 in the form "`Σ_CFW` exists and is unique
  up to isotopy" with the uniqueness of §6.2, and does not supply a minimal-frontier
  characterization in the presence of collars and insulators.
- for a pared manifold `(M, P)` with `∂M ∖ P` incompressible (§1.5), with the pattern of §1.5,
  `(M, P)` is pared acylindrical exactly when `Σ` is a union of regular neighbourhoods of the
  components of `P`.

**Checks.**
- *CFW's minimal frontier, read literally.* For the figure-eight exterior, `Σ` is the collar of
  the boundary torus, in `A_F` by Remark 4.21, with one frontier torus; the empty submanifold has
  atoroidal and acylindrical complement and no frontier.
- *Trefoil.* For the trefoil exterior `Σ = M`, of kind (3).
- *Insulation.* For `X` the trefoil exterior embedded in `M` with its boundary torus `T` meeting
  `S` in two parallel annuli whose cores are meridians of the trefoil, the fibres of `X` (curves of
  slope `6` on `T`) do not match the cores, and the insulator `T × [0, 1]` separates `X` from `S`.
- *Proper `I`-bundles.* For `M = F × [0, 1]`, `Σ = M` is a single proper `I`-bundle of kind (2).

*Needs:* §§1.5, 4.3, 6.2.

### 6.5 Comparison with the JSJ tori and centralizers

Prove: for `M` with empty or toroidal boundary, the frontier tori of `Σ` are, up to isotopy, the
JSJ tori of GeometricTopology §§8.5 and 8.5.1 together with tori parallel to boundary
components adjacent to atoroidal pieces, and the Seifert components of `Σ` are the Seifert JSJ
pieces, with collars added. Deduce the enclosing theorem in the form of Aschenbrenner–Friedl–Wilton,
*3-manifold groups*, EMS (2015), Theorem 1.8: for `N` compact orientable irreducible with empty or
toroidal boundary and at least one JSJ torus, every `π₁`-injective map of a Seifert fibred space
other than `S¹ × D²` and `S¹ × S²` into `N` is homotopic into a component of the characteristic
submanifold, which for such `N` is the union of the Seifert JSJ pieces, the collars of the
boundary tori adjacent to atoroidal JSJ pieces and the collars of the JSJ tori not adjacent to a
Seifert piece (AFW's Definition before Theorem 1.8); and AFW Proposition 1.9's criterion for
recognizing JSJ tori. Prove the
**centralizer theorem** (Jaco–Shalen, Mem. Amer. Math. Soc. 220; AFW Theorem 3.1 for
Haken `N`): for `N` compact orientable irreducible Haken with empty or toroidal boundary and
`g ∈ π₁(N)` nontrivial with non-cyclic centralizer `C(g)`, there are a component `C` of the
characteristic submanifold and `h ∈ π₁(N)` with `g ∈ h π₁(C) h⁻¹` and
`C(g) = h C_{π₁(C)}(h⁻¹ g h) h⁻¹`; equivalently one of AFW's cases (1)–(3) holds (a JSJ torus, a
boundary torus or a Seifert piece carries `C(g)`). `Suggested.lean` states the closed case as
`centralizer_eq_jsjTorus_or_le_seifertPiece`, for the tori of a `TauCeti.IsJSJDecomposition` and
the Seifert fibred components of their complement: cases (1) and (3), the second as the inclusion
`C(g) ≤ h π₁(C) h⁻¹`, which with `g ∈ C(g)` gives the equality. Route: the centralizer is a
noncyclic subgroup fixing a point or an axis of the Bass–Serre tree of the JSJ decomposition
(GraphsOfSpaces §5.3); a noncyclic abelian subgroup of the group of an atoroidal non-Seifert piece
is peripheral by §5.3; Seifert pieces through the normal cyclic subgroup generated by the fibre
(GraphManifolds §2.7).

**Checks.**
- *Graph manifold.* In `N = E₁ ∪_T E₂`, two trefoil exteriors glued along their boundary tori with
  the fibres not matched, an element of `π₁(T)` that is a power of neither fibre has centralizer
  `π₁(T)` (AFW's case (1)), while the fibre `h₁` of `E₁`, central in `π₁(E₁)`, has centralizer
  `π₁(E₁)` (case (3)).
- *Hyperbolic pieces.* When `N` is Haken, closed or with toroidal boundary, atoroidal and not
  Seifert fibred, every noncyclic centralizer is a peripheral `ℤ²`, and there is none when `N` is
  closed.

*Needs:* §§5.3, 6.2; GeometricTopology §§8.5, 8.5.1; GraphsOfSpaces §§5.3, 6.2;
GraphManifolds §2.7.

### 6.6 Characteristic submanifolds and gluing

Let `A`, `B` be compact connected orientable irreducible with `∂A = ∂B = S` incompressible in both
and no component a sphere, and `X = A ∪_S B̄` (§3.1). Prove: the JSJ tori of `X` can be isotoped so
that each is a component of `S`, lies in the interior of `A` or of `B`, or meets `S` transversely
in a nonempty even number of circles essential in it and in `S`, cutting it into annuli that are
essential in `A` and in `B` alternately; each annulus of the last kind is isotopic in `A` (or `B`)
into a component of `Σ_A` (or `Σ_B`) or into its frontier, and each JSJ piece of `X` meeting `S`
is a union of pieces of `A` and `B` cut along these annuli. This is Calegari–Freedman–Walker
§6.1.1's compatibility of the relative decompositions of `A` and `B` with the JSJ decomposition of
`AB`. The number of circles is even because consecutive annuli lie on opposite sides of `S`; it can
exceed two (second Check), where CFW §6.1.1 writes "a pair of essential circles".

**Checks.**
- *Interior tori.* A torus frontier component of `Σ_A` in `int A` is an incompressible torus of
  `AB` disjoint from `S` (§3.1); when it is a JSJ torus of `AB` it is neither a cusp nor a torus
  meeting `S`, the case CFW's dichotomy omits.
- *Four circles.* Let `Y` be a Seifert JSJ piece of `AB` whose base orbifold is an annulus with
  cone points, and let `S ∩ Y` be the vertical annuli over four disjoint radial arcs cutting the
  base annulus into four rectangles, each containing at least two cone points, lying alternately
  in `A` and `B`, and let the JSJ piece of `AB` on the other side of the JSJ torus `T` over the
  outer boundary circle of the base meet `S` in one connected surface whose boundary is the four
  circles of `T ∩ S`. Then `T` meets `S` in four circles, and no isotopy reduces this: each of the
  four annuli of `T` cut along them is essential in its side. It is not `∂`-parallel through the
  Seifert fibred piece over a rectangle, a disc with at least two cone points, whose fundamental
  group is not abelian and injects; and it is not `∂`-parallel through the other piece, where it
  would cobound a product with an annulus of `S` bounded by two of the four circles, while `S`
  meets that piece in a connected surface with four boundary circles. If `S` met that piece in
  annuli instead, an annulus of `T` could be `∂`-parallel there and two circles removed.

*Needs:* §§3.1, 6.3, 6.4; GeometricTopology §8.5.

### Dependencies

Layers 1–5; GeometricTopology §§8.3.1, 8.5, 8.5.1; GraphsOfSpaces §§5.1, 5.3, 6.2;
GraphManifolds §2.7.

## Layer 7: Johannson's theorems

### 7.1 Homotopy equivalences

Prove **Johannson's homotopy equivalence theorem**: let `M`, `N` be compact orientable irreducible
Haken with useful boundary patterns, and `f : M → N` an admissible homotopy equivalence (a
homotopy equivalence of pairs `(M, ∂M) → (N, ∂N)` for the complete patterns). Then `f` is
admissibly homotopic to a map `g` with `g(Σ_M) ⊂ Σ_N`, `g` restricting to a homeomorphism of the
closure of `M ∖ Σ_M` onto the closure of `N ∖ Σ_N` and to a homotopy equivalence `Σ_M → Σ_N`
(Johannson, LNM 761). Deduce: if `Σ_M` is empty or consists of collars of boundary tori, every
admissible homotopy equivalence `M → N` is homotopic to a homeomorphism; for `M` with
incompressible boundary, an isomorphism of fundamental groups preserving the peripheral structure
is induced by a homeomorphism (Waldhausen, *On irreducible 3-manifolds which are sufficiently
large*, Ann. of Math. 87 (1968), as AFW Theorem 2.4 (3) cites it; through GeometricTopology §8.3.1,
items 2–3, for torus boundary). Route:
Johannson's, the enclosing theorem (§6.3) carrying `f(Σ_M)` into `Σ_N`, then GeometricTopology
§8.3.1 item 2's relative Waldhausen realization on the simple pieces.

**Checks.**
- *Granny and square knots.* Their exteriors have isomorphic `π₁` and are not homeomorphic (AFW,
  §2.2); the isomorphism does not preserve the peripheral structure.
- *The theorem says nothing inside `Σ`.* For `M = F × [0, 1]` with `F` closed of genus `≥ 2`,
  `Σ = M` and the conclusion is empty; that every homotopy equivalence of pairs of `M` is
  homotopic to a homeomorphism comes instead from the Dehn–Nielsen–Baer theorem on `F`.

*Needs:* §§6.2–6.4; GeometricTopology §8.3.1.

### 7.2 Finiteness of manifolds with a given group

Prove: only finitely many compact orientable irreducible `3`-manifolds with nonempty
incompressible boundary, none of whose components is a sphere, have fundamental group isomorphic
to a given group (Johannson, LNM 761, Corollary 29.3, as AFW Theorem 2.4 (2) cites it). Route: the
simple pieces are determined by §7.1, and the JS pairs of `Σ` with a given `π₁` and given frontier
groups fall into finitely many homeomorphism classes (Seifert JS pairs by the classification of
GeometricTopology §8.4, `I`-pairs by their base surfaces).

**Checks.**
- *More than one.* The exteriors of the granny and square knots (§7.1's Check) are two
  non-homeomorphic manifolds in the class of one group, so finiteness is the most one can ask.

*Needs:* §7.1; GeometricTopology §8.4.

### 7.3 Mapping class groups

Prove, for `M` compact orientable irreducible Haken with incompressible boundary:

- the subgroup of `π₀ Homeo(M)` represented by homeomorphisms that are the identity off `Σ` has
  finite index (Johannson, LNM 761);
- if `M` is **simple** (`Σ` is empty or consists of collars of boundary tori), `π₀ Homeo(M)` is
  finite (Johannson, *On the mapping class group of simple 3-manifolds*, in *Topology of
  Low-Dimensional Manifolds*, LNM 722 (1979)); `Suggested.lean` states the closed case, `M`
  atoroidal and not Seifert fibred, for the homeomorphisms modulo ambient isotopy as
  `finite_ambientMappingClassGroup`;
- for closed orientable Haken `M` that is atoroidal and not Seifert fibred, `Out(π₁(M))` is finite:
  `M` is aspherical (GeometricTopology §8.1, the sphere theorem), so every automorphism of `π₁(M)`
  is induced by a homotopy equivalence `M → M`, which Waldhausen's theorem (GeometricTopology §8.3)
  homotopes to a homeomorphism; hence `π₀ Homeo(M)`, finite by the second item, maps onto
  `Out(π₁(M))`. `Suggested.lean` states this as `finiteIndex_range_conj`.

**Checks.**
- *`T³`.* The linear automorphisms of `ℝ³` preserving `ℤ³` descend to `T³` and induce every
  element of `GL₃(ℤ) = Out(π₁(T³))`, so `π₀ Homeo(T³)` is infinite; `Σ = T³`, so every mapping
  class is supported in `Σ`.
- *Hyperbolic.* For closed hyperbolic `M`, `Out(π₁)` is the finite isometry group
  (GeometricTopology §7.2), consistently with the third item.

*Needs:* §§6.2, 7.1; GeometricTopology §§7.2, 8.1, 8.3; Tau Ceti
`TauCeti.AmbientMappingClassGroup`.

### Dependencies

Layer 6; GeometricTopology §§7.2, 8.1, 8.3, 8.3.1, 8.4.

## Layer 8: excellent `1`-manifolds

### 8.1 Excellent manifolds

A compact `3`-manifold is **excellent** (Myers) when it is irreducible, `∂`-irreducible (its
boundary is incompressible), anannular and atoroidal, contains a two-sided properly embedded
incompressible surface, and is not a `3`-ball; a compact properly embedded `1`-manifold `J` in a
compact `3`-manifold `P` is excellent when its exterior `P ∖ int N(J)` is (Myers,
*Uncountably many arcs in S³ whose complements have non-isomorphic, indecomposable fundamental
groups*, arXiv:math/9901106, §5, recalling Myers, *Excellent 1-manifolds in compact 3-manifolds*,
Topology Appl. 49 (1993)). Prove the **gluing lemma for excellent manifolds** (Myers 1993, Lemma
2.1, as stated in the 1999 paper as its Lemma 5.2): if `Y = Y' ∪ Y''` with `Y'`, `Y''` excellent
and `S = Y' ∩ Y'' = ∂Y' ∩ ∂Y''` a compact surface incompressible in both, `∂Y' ∖ int S` and
`∂Y'' ∖ int S` incompressible in their pieces, and every component of `S` of negative Euler
characteristic, then `Y` is excellent. Route: §3.1 for irreducibility and incompressibility,
extended to subsurfaces `S` with the subsurface criterion of §1.1; an essential annulus or torus in
`Y` is cut by `S` into annuli and discs essential in `Y'` or `Y''` (negative Euler characteristic
of `S` excludes the remaining configurations), contradicting anannularity.

**Checks.**
- *Excellent knots.* The figure-eight knot is excellent in `S³`; the trefoil is not (its exterior
  has an essential annulus); the unknot is not (its exterior is a solid torus, with compressible
  boundary).
- *Euler characteristic.* Gluing two excellent pieces along an annulus can create an essential
  annulus, the glued annulus itself; this is why `χ(S) < 0` is required.

*Needs:* §§1.1, 1.3, 3.1.

### 8.2 Myers' theorem

Prove: every nonempty compact properly embedded `1`-manifold `J` in a compact connected orientable
`3`-manifold `P` that meets each `2`-sphere component of `∂P` in at least two points is homotopic
relative to `∂J` to an excellent `1`-manifold (Myers 1993, Theorem 1.1, as recalled in the proof
of Lemma 5.3 of the 1999 paper). In particular, in a compact orientable `3`-manifold with no
`2`-sphere boundary components every knot is homotopic to an excellent knot, whose exterior is
irreducible with incompressible boundary, the form TopologicalQuantumFieldTheories §11.4
uses. Route: Myers', putting `J` in general position with respect to a handle decomposition of `P`
and replacing its intersection with each ball by an excellent tangle (Myers' excellent tangles in
the ball), then §8.1 along the planar surfaces of negative Euler characteristic where the balls
meet. `Suggested.lean` states the knot case in closed manifolds as
`exists_homotopic_excellent_knot`, without the anannularity clause.

**Checks.**
- *The empty `1`-manifold.* `J` must be nonempty: the exterior of the empty `1`-manifold in `S³` is
  `S³`, which contains no incompressible surface.
- *Sphere boundary.* In `B³` an arc meets `∂B³` in two points, and the theorem gives an excellent
  arc; a knot in `B³` meets `∂B³` in no point, and its exterior contains a sphere parallel to `∂B³`
  that bounds no ball, so it is reducible; this is why the hypothesis is needed.
- *Hyperbolic knots.* With geometrization (GeometricTopology §8.6) an excellent knot in a closed
  `M` has hyperbolic exterior; this is not used.

*Needs:* §8.1; GeometricTopology §§1.3, 11.2.

### Dependencies

Layers 1, 3; GeometricTopology §§1.3, 11.2.

## Layer 9: genus-one Heegaard splittings of lens spaces

### 9.1 Bonahon's theorem

Heegaard splittings and lens spaces are Tau Ceti's (`TauCeti.HeegaardSplitting`,
`TauCeti.LensSpace p ![1, q]` for `L(p, q)`; GeometricTopology §9.1). Prove: in a lens space
`L(p, q)` any two genus-one Heegaard tori are isotopic (Bonahon, *Difféotopies des espaces
lenticulaires*, Topology 22 (1983)). For `p = 1` this is the genus-one case of Waldhausen's
theorem for `S³` (GeometricTopology §9.1). `Suggested.lean` states it as
`exists_ambientIsotopy_heegaardTorus`, for the Heegaard torus `s.left ∩ s.right` of each
splitting. Route: Bonahon's, isotoping a Heegaard torus off a core curve of one standard solid
torus and recognising the solid torus it then bounds around that core (GeometricTopology §8.4's
fibrations of lens spaces over `S²` with at most two exceptional fibres, and §1.2's annulus
facts).

**Checks.**
- *Tori, not ordered splittings.* The statement carries Heegaard tori as sets; it does not say
  that the two solid tori of one splitting go to the corresponding solid tori of the other.
- *Lens spaces of the same `π₁`.* `L(5, 1)` and `L(5, 2)` both have genus-one splittings and are
  not homeomorphic (GeometricTopology §5.4.2, the classification of lens spaces); uniqueness is
  within one manifold.

*Needs:* §1.2; GeometricTopology §§8.4, 9.1; Tau Ceti `TauCeti.HeegaardSplitting`,
`TauCeti.LensSpace`, `TauCeti.AmbientIsotopy`.

### 9.2 Mapping classes of lens spaces

Prove: every homeomorphism of `L(p, q)` is isotopic to one preserving the standard Heegaard torus
and each of its two solid tori or exchanging them, hence to an isometry of the round metric;
`π₀ Homeo(L(p, q))` is the finite group of such classes, computed by their action on
`π₁(L(p, q)) = ℤ/p` and on the sides (Bonahon, loc. cit.). Route: §9.1 and the mapping classes of a
solid torus fixing its boundary up to isotopy (GeometricTopology §1.7.2 on the boundary torus).

**Checks.**
- *Complex conjugation.* The map `(z, w) ↦ (z̄, w̄)` of `S³ ⊂ ℂ²` normalizes the action
  `(z, w) ↦ (ζ z, ζ^q w)` (it conjugates `ζ` to `ζ⁻¹`), so it descends to `L(p, q)`; it preserves
  orientation (two coordinate reflections of `ℝ⁴`) and acts on `π₁ = ℤ/p` by `−1`, so for `p ≥ 3`
  it is not isotopic to the identity.
- *Generalized Smale conjecture.* The isometry group description agrees with
  DiffeomorphismGroupsOfThreeManifolds §7.4, which identifies `Diff(L(p, q))` with
  `Isom(L(p, q))` up to homotopy.

*Needs:* §9.1; GeometricTopology §§1.7.2, 9.1.

### Dependencies

Layer 1; GeometricTopology §§1.7.2, 8.4, 9.1.

## Downstream consumers

- **PositivityOfUniversalPairings** (Calegari–Freedman–Walker §§3.4, 4 and 6): pared manifolds
  (§1.5), Remark 3.21 (§3.1), essential annuli and tori in Seifert fibred spaces and the facts
  behind Conventions 4.14–4.16 (§§4.1, 4.3), the annulus theorem (§5.2), uniqueness of the
  characteristic submanifold and the enclosing theorem in its embedded simultaneous form (§§6.2,
  6.3), Definition 4.4 and Theorem 4.5 with Remarks 4.7 and 4.21 (§6.4), the comparison with the
  JSJ tori (§6.5), the compatibility of relative and closed decompositions used in §6.1.1 (§6.6),
  and Myers' theorem (§8.2).
- **TopologicalQuantumFieldTheories** §11.4: the gluing lemma for tori (§3.1)
  and Myers' excellent knots (§8.2).
- **TamenessAndTheCoveringTheorem**: Waldhausen's isotopy of surfaces (§2.1), the `I`-bundle
  theorem (§2.3), the union lemma for acylindrical caps (§3.3), and excellent manifolds and Myers'
  theorem (§§8.1, 8.2) for the caps of its Kleinian embedding.
- **SurfaceSubgroupsOfHyperbolicThreeManifolds**: boundary patterns (§1.4) and the enclosing
  theorem (§6.3).
- **VirtualFibering**: the `I`-bundle theorem (§2.3) and gluing along incompressible surfaces
  (§3.1).
- **GeometrizationAndItsConsequences**: pared manifolds (§1.5), the gluing lemma for doubles (§3.1),
  Waldhausen's isotopy of surfaces and essential surfaces in `I`-bundles (§§2.1, 2.2), homotopy
  equivalences and finiteness for the Borel conjecture (§§7.1, 7.2), the torus theorem for Haken
  manifolds (§5.3), Scott's torus theorem (§5.4), the enclosing theorem (§§6.3, 6.5), AFW
  Proposition 1.9's criterion for JSJ tori and the centralizer theorem for Haken manifolds (§6.5).
- **HyperbolizationOfHakenManifolds**: pared manifolds and pared acylindricity (§§1.5, 6.4),
  Johannson's finiteness (§7.3).
- **SeifertFiberedSpaces** names this roadmap as the owner of the `I`-bundle
  theorem (§2.3) and of characteristic submanifold theory.

## Scope and ownership

This roadmap owns: essential surfaces in compact `3`-manifolds with boundary, `∂`-compression,
atoroidal, anannular and acylindrical manifolds and their homotopical forms, Johannson's boundary
patterns and pared manifolds (Layer 1); parallelism, Waldhausen's isotopy of homotopic
incompressible surfaces, essential surfaces in `I`-bundles and the `I`-bundle theorem (Layer 2);
the gluing lemma along incompressible surfaces, Kneser–Haken bounds relative to the boundary, the
count of independent tori and the union lemma for acylindrical caps (Layer 3); essential annuli
and tori in Seifert fibred spaces with boundary patterns and JS pairs (Layer 4); the annulus
theorem, the torus theorem for Haken manifolds and Scott's torus theorem (Layer 5); the
characteristic submanifold with its existence, uniqueness, enclosing property, the relative
description of Calegari–Freedman–Walker, its comparison with the JSJ tori, the centralizer theorem
for Haken manifolds and its behaviour under gluing (Layer 6); Johannson's homotopy equivalence,
finiteness and mapping class group theorems (Layer 7); excellent manifolds and Myers' theorem
(Layer 8); Bonahon's genus-one theorem and the mapping classes of lens spaces (Layer 9).

It does not own: the JSJ theorems for closed and torus-boundary manifolds (stated in
GeometricTopology §§8.5 and 8.5.1 and proved in GeometricTopologyPartII) and Waldhausen's isotopy
theorem for homeomorphisms (GeometricTopologyPartII); Dehn's lemma, the loop and
sphere theorems, prime decomposition, Kneser–Haken finiteness for closed surfaces, Haken
hierarchies, normal surfaces with boundary patterns, Waldhausen's homotopy equivalence and relative
realization theorems, and Seifert fibred spaces with their vertical and horizontal surfaces
(GeometricTopology Layer 8); base orbifolds, `I`-bundles as bundles, `K̃` and its fibrations, the
big centre theorem and the Seifert fibre space theorem for Haken manifolds (SeifertFiberedSpaces);
the general torus theorem "incompressible torus or Seifert fibred" for non-Haken manifolds,
the Seifert fibre space theorem in general, and the centralizer theorem for non-Haken manifolds
(GeometrizationAndItsConsequences); gluing of spaces and van Kampen's theorem (GraphsOfSpaces);
Seifert pieces with boundary and graph manifolds (GraphManifolds); Heegaard splittings and
Waldhausen's theorem for `S³` (GeometricTopology Layer 9); Heegaard splittings of lens spaces of
genus `≥ 2` (Bonahon–Otal); the existence of acylindrical caps and the hyperbolic structure on the
union of §3.3 (TamenessAndTheCoveringTheorem, GeometrizationAndItsConsequences);
Calegari–Freedman–Walker's Conventions 4.14–4.18 and complexities (PositivityOfUniversalPairings);
diffeomorphism groups of `3`-manifolds beyond `π₀` (DiffeomorphismGroupsOfThreeManifolds);
characteristic submanifolds of `3`-orbifolds (Bonahon–Siebenmann).

No dictionary roadmap defines essential surfaces, boundary patterns, JS pairs or characteristic
submanifolds.

## Exact supplier contracts

### From Mathlib

`FundamentalGroup`, `FundamentalGroup.map`, `FundamentalGroup.fundamentalGroupMulEquivOfPath`,
`Path`, `ContinuousMap.Homotopic`, `Subgroup.Normal`, `Subgroup.centralizer`, `IsCyclic`,
`Subgroup.FiniteIndex`, `MulAut.conj`, `Multiplicative`, `connectedComponentIn`,
`TopologicalSpace.Opens`, `ModelWithCorners.boundary`, `EuclideanHalfSpace`, `Trivialization`,
`Circle` with its charted space structure.

### From Tau Ceti

`TauCeti.IsSphereBoundsBall`, `TauCeti.IsIncompressible`, `TauCeti.IsLocallyFlat`,
`TauCeti.IsBicollared`, `TauCeti.IsHakenSurfaceEmbedding`,
`TauCeti.IsPossiblyNonorientableHakenThreeManifold`,
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`,
`TauCeti.IsCompactConnectedThreeManifold`,
`TauCeti.IsAtoroidal`, `TauCeti.IsPeripheralTorus`, `TauCeti.IsJSJDecomposition`,
`TauCeti.JSJTheorem`, `TauCeti.IsSeifertFibration`, `TauCeti.IsSeifertFibered`,
`TauCeti.AmbientIsotopy`, `TauCeti.AmbientMappingClassGroup`, `TauCeti.HeegaardSplitting`,
`TauCeti.LensSpace`, `TauCeti.Orientable`.

### From TauCetiRoadmap.GeometricTopology

§§1.2, 1.3, 1.7, 1.7.2 (surfaces and their mapping classes), 3.3 (isotopy extension), 5.4.2 (the
classification of lens spaces, for a Check), 7.2–7.3 (hyperbolic manifolds, for Checks), 8.1
(Dehn's lemma, the loop and sphere theorems), 8.2 (Kneser–Haken finiteness), 8.3 and 8.3.1 (Haken
hierarchies, Waldhausen's theorem for closed Haken manifolds, normal surfaces with boundary
patterns, relative Waldhausen realization), 8.4 (Seifert fibred spaces, their base orbifolds,
vertical and horizontal surfaces, and the manifolds with several Seifert fibrations, among them
`K̃` with its two), 8.5 and 8.5.1 (the JSJ theorems for closed and torus-boundary manifolds, and the
comparison of `TauCeti.IsAtoroidal` of the interior with boundary parallelism), 9.1 (Heegaard
splittings, Waldhausen's theorem for `S³`), 11.2 (triangulations).

### From TauCetiRoadmap.GraphManifolds

§1.3 (gluing along boundary tori), §2.1 (the base of a Seifert fibred space with boundary), §2.2
(the fibred solid tori `V(p, q)`), §2.7 (the normal cyclic subgroup generated by a fibre), §2.8
(a horizontal surface exists exactly when the relative Euler number vanishes, and cutting along it
gives an `I`-bundle), Conventions 1 and 5.

### From TauCetiRoadmap.GraphsOfSpaces

§5.1 (injectivity of vertex and edge groups), §5.3 (the universal cover as a tree of spaces),
§6.1 (splitting along a bicollared subspace), §6.2 (gluing along collared boundary pieces, van
Kampen and HNN).

### From TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds

§7.4, for a Check only.

## References

- I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and J. Manning,
  Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810: Corollary 9.4 and its proof.
- M. Aschenbrenner, S. Friedl, H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv:1205.0202: Theorems 1.7, 1.8, 2.4, 3.1, Proposition 1.9 and the
  Definition before Theorem 1.8.
- F. Bonahon, *Difféotopies des espaces lenticulaires*, Topology 22 (1983), 305–314.
- D. Calegari, M. Freedman, K. Walker, *Positivity of the universal pairing in 3 dimensions*,
  J. Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208: Remark 3.21, Definitions 4.2, 4.4,
  4.20, Theorem 4.5, Remarks 4.7, 4.21, Conventions 4.14–4.18, §6.1.1.
- C. D. Feustel, *On the torus theorem and its applications*, Trans. Amer. Math. Soc. 217 (1976),
  1–43.
- A. Hatcher, *Notes on Basic 3-Manifold Topology*: Proposition 1.7, Theorem 1.9, Lemmas
  1.10–1.11, 1.16–1.18, Propositions 1.12–1.14, Theorem 2.3.
- J. Hempel, *3-Manifolds*, Ann. of Math. Studies 86 (1976): Theorem 10.5.
- W. Jaco, P. Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math. Soc. 21 (1979),
  no. 220.
- K. Johannson, *Homotopy equivalences of 3-manifolds with boundaries*, Lecture Notes in Math. 761,
  Springer (1979).
- K. Johannson, *On the mapping class group of simple 3-manifolds*, in *Topology of
  Low-Dimensional Manifolds*, Lecture Notes in Math. 722, Springer (1979), 48–66.
- J. Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*, in *The
  Smith Conjecture*, Academic Press (1984), 37–125.
- R. Myers, *Excellent 1-manifolds in compact 3-manifolds*, Topology Appl. 49 (1993), 115–127.
- R. Myers, *Uncountably many arcs in S³ whose complements have non-isomorphic, indecomposable
  fundamental groups*, arXiv:math/9901106: §5, Lemma 5.2 and the proof of Lemma 5.3.
- W. Neumann, G. Swarup, *Canonical decompositions of 3-manifolds*, Geom. Topol. 1 (1997), 21–40:
  Definition 3.1, §4.
- P. Scott, *A new proof of the annulus and torus theorems*, Amer. J. Math. 102 (1980), 241–277.
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87
  (1968), 56–88.
