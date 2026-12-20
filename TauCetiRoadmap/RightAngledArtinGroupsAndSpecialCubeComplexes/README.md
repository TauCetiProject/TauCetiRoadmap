# Roadmap: Right-angled Artin groups and special cube complexes

**Summary.** A right-angled Artin group `A_Γ` is presented by the vertices of a simple graph Γ,
with adjacent vertices commuting and no other relations; free groups and free abelian groups are
the two extremes. The right-angled Coxeter group `W_Γ` adds the relations `v² = 1`. These groups
are the fundamental groups of the most symmetric nonpositively curved cube complexes, the Salvetti
complex `S_Γ` and the Davis complex `Σ_Γ`. Haglund and Wise found a list of conditions on how the
hyperplanes of a cube complex may meet themselves and each other under which the complex maps to a
Salvetti complex by a local isometry. Such *special* cube complexes inherit the algebra of
right-angled Artin groups, and their quasiconvex subgroups are retracts of finite covers. This is
the group theory on which Agol's proof of the virtual Haken conjecture runs: a hyperbolic group
acting properly and cocompactly on a CAT(0) cube complex is virtually special, and finitely
generated virtually special groups are virtually RFRS, which is what fibering a 3-manifold over the
circle needs.

The headline theorems are these.

- *Residual properties of right-angled Artin groups.* For every graph Γ, `A_Γ` is residually
  torsion-free nilpotent, bi-orderable and residually finite; for finite Γ it is a subgroup of
  `GL(2|V|, ℤ)`. The centralizer of a generator `v` is the standard subgroup of the star of `v`
  (Servatius).
- *The Salvetti characterization (Haglund–Wise).* A nonpositively curved cube complex is special,
  meaning that its hyperplanes are embedded and two-sided, none directly self-osculates and no two
  inter-osculate, if and only if it admits a local isometry to a Salvetti complex; for a compact
  complex the graph is finite. So the fundamental group of a compact special cube complex is a
  convex subgroup of a finitely generated right-angled Artin group, and conversely.
- *Virtual specialness is virtually equivalent for its three forms.* A special cube complex with
  finitely many hyperplanes has a finite cover that is A-special and C-special, and the universal
  cover of a compact nonpositively curved C-special complex embeds, equivariantly and convexly,
  into the Davis complex of a right-angled Coxeter group.
- *Canonical completion and retraction.* A local isometry `A → B` to a fully clean special cube
  complex with simplicial 1-skeleton factors through a covering `C(A, B) → B` of degree at most
  the number of vertices of `A`, into which `A` embeds with a cellular retraction.
- *Separability.* In the fundamental group of a compact virtually special cube complex, convex
  and combinatorially quasiconvex subgroups, hyperplane subgroups and hyperplane double cosets are
  separable; if the group is hyperbolic, every quasiconvex subgroup is separable. A non-elementary
  hyperbolic virtually compact special group is large.
- *The converse (Haglund–Wise; Agol–Groves–Manning).* A compact nonpositively curved cube complex
  with hyperbolic fundamental group all of whose quasiconvex subgroups are separable is virtually
  special. For a hyperbolic group acting properly and cocompactly on a CAT(0) cube complex,
  virtual compact specialness is equivalent to separability of all quasiconvex subgroups, a
  property of the group alone. Without hyperbolicity, a compact nonpositively curved cube complex
  is virtually special exactly when its hyperplane subgroups and hyperplane double cosets are
  separable.
- *Graph products of finite groups (Haglund).* Over a finite graph they are virtually compact
  special, and their word-quasiconvex subgroups are separable.
- *Double cosets (Minasyan).* In a hyperbolic group whose quasiconvex subgroups are separable,
  products of two quasiconvex subgroups are separable.
- *RFRS (Agol).* A finitely generated right-angled Coxeter group has a finite-index RFRS subgroup.
  Hence right-angled Artin groups on finite graphs, surface groups, every virtually compact special
  group and every finitely generated virtually special group are virtually RFRS.

The roadmap states in its Layer 0 what it uses of five theories whose full development belongs to
other roadmaps: right-angled Artin groups (their presentation, retractions, normal forms and the
Davis–Januszkiewicz embedding; RightAngledArtinGroups), cube complexes, hyperplanes, Salvetti
complexes and the definitions of special complexes and groups
(PolyhedralAndCubicalComplexesDictionary), the combinatorics of CAT(0) cube complexes and the Davis
complex (CATZeroCubeComplexes), the profinite topology, retracts and Haglund's separation theorem in
right-angled Coxeter groups (ResidualFinitenessAndSubgroupSeparability), and hyperbolic groups
(GromovHyperbolicGroups). CoarseGeometryOfGroupsDictionary supplies hyperbolic groups and
quasiconvex subgroups, FreeGroupsAndLimitGroups Bass–Serre theory and the Kurosh subgroup theorem,
and Tau Ceti Coxeter groups with their faithful integral reflection representation and the residual
`p`-finiteness of free groups.

Layer 0 states these inputs. Layer 1 treats right-angled Artin groups through their Cayley graphs:
the Salvetti complex, standard subgroups, centralizers and convex subgroups. Layer 2 treats
right-angled Coxeter groups, their torsion-free finite-index subgroup and its compact special
quotient complex, and graph products. Layer 3 proves the residual properties of right-angled Artin
groups. Layer 4 is the theory of special cube complexes up to the Salvetti and Davis
characterizations. Layer 5 is canonical completion and retraction. Layer 6 proves the separability
theorems, largeness and Haglund's separability theorem for graph products of finite groups. Layer 7
proves the converse criteria and Minasyan's double coset theorem. Layer 8 is RFRS and Agol's
theorem.

## Conventions

- **Graphs and the groups.** `Γ : SimpleGraph V` on an arbitrary vertex type `V`; a statement says
  when `V` is finite. Adjacent vertices give commuting generators. The right-angled Artin group
  `A_Γ`, its generators `of Γ v`, the Coxeter matrix `Γ.coxeterMatrix` (entry `1` on the diagonal,
  `2` at adjacent pairs, `0` elsewhere) and the graph `Γ.davisJanuszkiewicz` on `V × Bool` are those
  of 0.1. The right-angled Coxeter group is `W_Γ = Γ.coxeterMatrix.Group` (Mathlib
  `CoxeterMatrix.Group`; `RightAngledCoxeterGroup`), with simple reflections `s v`. Words are lists
  in `V × Bool`.
- **Standard subgroups.** For `T ⊆ V`, `A_T ≤ A_Γ` and `W_T ≤ W_Γ` are the subgroups generated
  by the generators of `T`. They are called standard subgroups here (the literature also says
  special subgroups, which would clash with special cube complexes). The *star* of `v` is `v`
  together with its neighbours, the *link* its neighbours. `ρ_T : A_Γ → A_T` is the retraction
  sending `of v` to `1` for `v ∉ T` (0.1), and likewise for `W_Γ`.
- **Cayley graphs.** `cayleyGraph Γ` is Mathlib's `SimpleGraph.mulCayley (Set.range (of Γ))`:
  `g` and `g · (of v)^{±1}` are adjacent. Its distance is the word length of the standard family
  (0.1), and left multiplication acts by graph automorphisms. For `W_Γ` the Cayley graph for the
  simple reflections is the 1-skeleton of the Davis complex `Σ_Γ` (0.8). Group-level uses of
  geodesic-space theory go through the Cayley realization of 0.7; the word metric is not itself
  geodesic.
- **Convexity.** A set of vertices `S` of a connected graph is *convex* if it contains the
  interval `I(x, y) = {z | d(x, z) + d(z, y) = d(x, y)}` of any two of its points
  (0.5, `IsConvexSet`). A subgroup `H ≤ A_Γ` is *convex* if there is
  a nonempty convex `E ⊆ A_Γ` with `H E = E` and `E ⊆ H F` for a finite `F ⊆ A_Γ`
  (`IsConvexSubgroup`); this is the group form of "H acts cocompactly on a nonempty convex
  subcomplex of the universal cover of `S_Γ`" (1.1, 1.4). In `W_Γ`, convex sets are exactly the
  wall-convex sets (0.10).
- **Cube complexes.** Cube complexes, vertex links, combinatorial maps, immersions, coverings and
  local isometries, nonpositive curvature (NPC), CAT(0) cube complexes and universal covers are
  those of 0.2. Hyperplanes, dual edges, (oriented) walls, carriers and the pathologies
  (self-intersection, one-sidedness, direct and indirect self-osculation, inter-osculation) are
  those of 0.3, in the oriented-wall form for every hyperplane. A *simple* cube complex has
  simplicial vertex links; NPC complexes are simple. Convex subcomplexes are those of 0.5.
- **Special.** A cube complex is *special* if it is NPC, its hyperplanes are embedded and two-sided,
  no hyperplane directly self-osculates and no two hyperplanes inter-osculate; *A-special*,
  *HW-special* (Haglund–Wise's "special") and *C-special* are the three variants of 0.4, which do
  not include nonpositive curvature. A group is *special*, *compact special*, *virtually special* or
  *virtually compact special* as in 0.4. A *clean* hyperplane has no self-intersection and no direct
  self-osculation; a *fully clean* one has no self-intersection and no self-osculation (HW08
  Definition 5.1). "Virtually P" for a cube complex means that some finite cover has P.
- **Salvetti and Davis complexes.** `S_Γ` is the Salvetti complex of 0.4, with one vertex and a
  loop for each `v ∈ V`; its universal cover `S̃_Γ` is a CAT(0) cube complex on which `A_Γ` acts
  freely. `Σ_Γ` is the Davis complex of 0.8, defined for finite Γ. `ART(Γ)` and `COX(Γ)` in
  HW08 are `S_Γ` and the quotient of `Σ_Γ` by `W_Γ` with one vertex; this roadmap works with
  `S_Γ` and with `Σ_Γ` itself.
- **Separability and retracts.** The profinite topology, separable subsets (`IsSeparable`; a
  subgroup is separable when its carrier is), residual finiteness (Mathlib
  `Group.ResiduallyFinite`) and virtual retracts (`IsVirtualRetract`: `H ≤ K ≤ G` with `K` of
  finite index and a homomorphism `K → K` with image in `H` restricting to the identity of `H`) are
  those of 0.9.
- **Hyperbolic groups.** Hyperbolic groups (`IsHyperbolicGroup`), quasiconvex subgroups
  (`IsQuasiconvex P H K` for a finite generating family `P`) and elementary groups (Mathlib
  `Group.IsVirtuallyCyclic`) are those of CoarseGeometryOfGroupsDictionary §§4.1–4.2, as 0.7
  states them; quasiconvexity does not depend on `P` (0.7).
  For a group acting on a cube complex, HW08 Definition 7.1 distinguishes CAT(0)-quasiconvex and
  combinatorially quasiconvex subgroups; *combinatorially quasiconvex* means that an orbit of
  vertices is quasiconvex for the combinatorial distance.
- **RFRS.** For `H ≤ G`, the *rational derived subgroup* `H_r^{(1)}` is the set of `h ∈ H` with
  `hⁿ ∈ [H, H]` for some `n ≥ 1`, the kernel of `H → H₁(H; ℚ)`; in Lean it is the preimage in
  `H` of the torsion subgroup of `Group.Abelianization H` (`rationalDerivedSubgroup`). A group
  `G` is *RFRS* (Agol 2008 Definition 2.1) if there are subgroups `G = G₀ ≥ G₁ ≥ G₂ ≥ ⋯`, each
  normal in `G` and of finite index, with `⋂ Gᵢ = 1` and `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁` (`IsRFRS`). Agol's
  text writes "G ⊲ Gᵢ" for normality of `Gᵢ` in `G`, and strict inclusions `G₀ > G₁ > ⋯`, which the
  trivial group could not satisfy; the non-strict form is used here, and the trivial group is
  RFRS.
- **Large.** A group is *large* if a finite-index subgroup maps onto `FreeGroup (Fin 2)`
  (`IsLarge`).
- **Special groups in Lean.** Special, compact special, virtually special and virtually compact
  special groups (0.4) are defined through special cube complexes, and hyperplanes have no Lean
  form at the pins. This roadmap states its theorems through two group-theoretic stand-ins with
  names of their own:
  `IsVirtuallyConvexInRAAG G` (a finite-index subgroup is isomorphic to a convex subgroup of
  `A_Γ` for a graph Γ on some `Fin n`), equivalent to virtually compact special by 4.4, and
  `IsVirtuallyRAAGSubgroup G` (a finite-index subgroup is isomorphic to a subgroup of some
  `A_Γ`), equivalent to virtually special by 4.3. When the notions are given a Lean form, 4.3 and
  4.4 are the equivalences to prove.
- **Sources.** "Hag08" is Haglund, *Finite index subgroups of graph products*, Geom. Dedicata 135
  (2008). "HW08" is Haglund–Wise, *Special cube complexes*, GAFA 17 (2008), cited in the numbering
  of the authors' corrected preprint dated 16 July 2007, on Haglund's web page, which agrees with
  the numbering cited by Agol–Groves–Manning. "Agol 2008" is *Criteria for virtual fibering*,
  arXiv:0707.4522v2. "AGM" is Agol–Groves–Manning, *An alternate proof of Wise's malnormal special
  quotient theorem*, arXiv:1405.0726. "Charney" is *An introduction to right-angled Artin groups*,
  arXiv:math/0610668. "Roller" is *Poc sets, median algebras and group actions*, arXiv:1607.07747.
  "DK18" is Druțu–Kapovich, *Geometric group theory*, cited in the numbering of the authors' draft
  on Kapovich's web page. "GMRS" is Gitik–Mitra–Rips–Sageev, *Widths of subgroups*.
- "Proved here" means that the route is written out in full in this README; it claims no
  novelty.

## Layer 0: right-angled Artin groups, cube complexes, separability and hyperbolic groups

The later layers use parts of the theories of right-angled Artin groups, of cube complexes and
CAT(0) cube complexes, of separable subgroups and of hyperbolic groups. This layer states those
parts, each section in the generality of its subject, and each section names the roadmap and the
layers whose subject it is. The definitions that `Suggested.lean` places before its new definitions
are the ones stated here.

### 0.1 Right-angled Artin groups

Let Γ be a simple graph on a type `V`. The *right-angled Artin group* `A_Γ`
(`RightAngledArtinGroup Γ`) is the presented group (Mathlib `PresentedGroup`) on `V` with the
relators `relators Γ`, the commutators `⁅v, w⁆` of adjacent `v`, `w`, and `of Γ v` is the generator
of `v` (HW08 Definition 2.12; Charney §2.1, for finite graphs). The Coxeter matrix
`coxeterMatrix Γ` has entry `1` on the diagonal, `2` at adjacent pairs and `0` (no relation) at the
other pairs, and the *Davis–Januszkiewicz graph* `davisJanuszkiewicz Γ` on `V × Bool` joins `(v, a)`
and `(w, b)` when `v ≠ w` and, in case `a = b = true`, `v` and `w` are adjacent. Words are lists in
`V × Bool`, `(v, true)` standing for `of Γ v` and `(v, false)` for its inverse, and the *standard
family* is `v ↦ of Γ v`. For `T ⊆ V`, `A_T` is the subgroup generated by the `of Γ v` with `v ∈ T`.
Prove, or take from the sources cited:

- *universal property*: homomorphisms `A_Γ → H` correspond to maps `f : V → H` such that `f v` and
  `f w` commute for adjacent `v`, `w` (Mathlib `PresentedGroup.toGroup`); `A_Γ` is isomorphic,
  generator to generator, to Tau Ceti's `TauCeti.ArtinGroup (coxeterMatrix Γ)`, whose relator for an
  entry `2` is a commutator and whose relators for the entries `0` and `1` are trivial;
- *induced subgraphs*: the homomorphism to `A_Γ` from the right-angled Artin group of the subgraph
  induced on `T` is injective with image `A_T`, and the homomorphism `ρ_T : A_Γ → A_T` fixing
  `of Γ v` for `v ∈ T` and killing it otherwise is a retraction onto `A_T` (Charney §2.2); if every
  vertex of `T` is adjacent to every vertex outside `T`, `A_Γ` is the direct product of `A_T` and
  `A_{V ∖ T}`, and if no vertex of `T` is adjacent to a vertex outside `T`, it is their free product
  (Mathlib `Monoid.Coprod`), both by the universal property;
- *normal forms*: call a word *reduced* if it has no subword `x u x⁻¹`, with `x` a letter, in which
  the vertex of every letter of `u` is adjacent to that of `x`. A word is geodesic for the standard
  family (Mathlib `Group.Generators.IsGeodesic`) exactly when it is reduced, and two reduced words
  represent the same element exactly when one is obtained from the other by finitely many exchanges
  of consecutive letters with adjacent vertices (Charney §2.3, for finite `V`; a word involves
  finitely many vertices `T`, and `ρ_T`, which does not increase word length, reduces the general
  case to `A_T`);
- *torsion*: `A_Γ` is torsion-free (Charney §2.6, after Theorem 2.6, for finite `V`; an element of
  finite order lies in some `A_T` with `T` finite);
- *the Davis–Januszkiewicz embedding* (Davis–Januszkiewicz 2000; Charney Theorem 2.2): the
  homomorphism `β` from `A_Γ` to the Coxeter group of `coxeterMatrix (davisJanuszkiewicz Γ)` with
  `β (of Γ v) = s (v, true) · s (v, false)` is injective; conjugation by `s (v, false)` inverts
  `β (of Γ v)` and fixes `β (of Γ w)` for `w ≠ v`, the range of `β` is normal, and the Coxeter group
  is the semidirect product of the range and the subgroup generated by the `s (v, false)`, which is
  isomorphic to `V →₀ ZMod 2`; so for finite `V` the range has index `2^|V|`.

This section belongs to RightAngledArtinGroups, Layers 1 to 3.

*Needs:* Mathlib `PresentedGroup`, `PresentedGroup.toGroup`, `Monoid.Coprod`, `CoxeterMatrix.Group`,
`Group.Generators.IsGeodesic`, `IsMulTorsionFree`, `SemidirectProduct`; Tau Ceti
`TauCeti.ArtinGroup`.

### 0.2 Cube complexes and their maps

A *cube complex* (`CubeComplex`) is a family of unit cubes `[0,1]^k` (`unitCube`), indexed by a
type of any universe, with an equivalence relation on their disjoint union that is injective on the
relative interior (`cubeFaceInterior`) of every face (`cubeFace`) of every cube and matches
identified relative interiors of two faces by an isometry of the faces along which every point is
identified with its image; two faces of one cube may be glued. Its space `CubeComplex.Space` is the
quotient, with the quotient (weak) topology and the quotient map `CubeComplex.proj`; its *vertices*
(`CubeComplex.IsVertex`) are the images of the vertices of cubes, and its *1-skeleton graph*
(`CubeComplex.oneSkeleton`) joins the two ends of every edge, forgetting loops and multiple edges
(HW08 Definition 2.1, with cubes `[−1,1]^k`). A *corner* at a vertex `x` is a cube with a vertex
over `x` and a face through that vertex (`CubeComplex.Corner`, with `CubeComplex.Corner.face` and
the germs `CubeComplex.Corner.germ`, the edges of the face at the vertex); the *vertex link* of `x`
has one simplex for each corner at `x` of positive dimension, two corners giving the same simplex
when an isometry of their faces matching their vertices identifies every point with its image
(`CubeComplex.CornerRel`, `CubeComplex.SpansGerms`). The complex is *simple* if its vertex links
are simplicial complexes, *nonpositively curved* (NPC, `CubeComplex.IsNonpositivelyCurved`) if
they are simplicial flag complexes, and a *CAT(0) cube complex* (`CubeComplex.IsCAT0`) if moreover
its space is simply connected (HW08 Definition 2.1). A *combinatorial map*
(`CubeComplex.IsCombinatorialMap`) carries every cube by an isometry onto a face of a cube and
induces maps of vertex links; it is an *immersion* if these are injective, a *covering* if they are
isomorphisms, and, between simple complexes, a *local isometry* if it is an immersion whose link
maps have full images (HW08 Definitions 2.1 and 2.9). A subcomplex is *locally convex* if its
inclusion is a local isometry, and the *product* `X × Y` has the products of cubes. Prove, or take
from the sources cited:

- composites of combinatorial maps, immersions, coverings and local isometries are maps of the same
  kind, and coverings between simple complexes are local isometries; a covering space of the space
  of a cube complex (Mathlib `IsCoveringMap`) is a cube complex whose cubes are the lifts of cubes,
  the covering map is a covering in the sense above, and its deck transformations are
  automorphisms;
- a connected simple cube complex with a local isometry to an NPC one is NPC (HW08 Lemma 2.11 (1),
  whose argument uses no bound on the dimension); products of NPC complexes are NPC, their vertex
  links being joins;
- *universal covers*: a cube complex is a CW complex (HW08 Definition 2.1), so locally path
  connected and semilocally simply connected, and a connected NPC cube complex `X` has a universal
  cover (Tau Ceti `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`,
  `TauCeti.UniversalCover.simplyConnectedSpace`), which with the lifted cubes is a CAT(0) cube
  complex, with the vertex links of `X`, on which `π₁(X)` acts freely by automorphisms.

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layers 4 to 7.

*Needs:* Mathlib `EuclideanSpace`, `IsometryEquiv`, `IsCoveringMap`, `SimplyConnectedSpace`,
`FundamentalGroup`; Tau Ceti `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`,
`TauCeti.UniversalCover.simplyConnectedSpace`.

### 0.3 Hyperplanes and their pathologies

Let `X` be a cube complex. A *midcube* of `[0,1]^k`, `k ≥ 1`, is the set where one coordinate is
`1/2`. The midcubes of the cubes of `X` form a cube complex whose components are the *hyperplanes*
of `X`, each with its map to `X`; an edge is *dual* to the hyperplane containing its midpoint, and
the *carrier* `N(H)` of `H` is the union of the cubes with a midcube in `H` (HW08 Definition 2.2).
Two oriented edges are *elementarily parallel* if they are opposite edges of a square with the same
orientation; the classes of the equivalence relation they generate are the *oriented walls*, and
forgetting orientations gives the *walls*. The dual edges of a hyperplane form a wall, and this is
a bijection between hyperplanes and walls (HW08 Definition 2.3 and the remark after it). For
hyperplanes `H`, `H₁`, `H₂` (HW08 Definition 3.1):

- `H` *self-intersects* if it contains two midcubes of one cube, and is *embedded* otherwise;
- `H` is *two-sided* if its wall is the union of two distinct oriented walls, and *one-sided*
  otherwise;
- `H₁` and `H₂` *osculate* at `(v; e₁, e₂)`, for distinct oriented edges `e₁`, `e₂` starting at `v`
  that are not two edges of one square at `v`, if `eᵢ` is dual to `Hᵢ`; when `H₁ = H₂` this is a
  *self-osculation*, *direct* if `e₁` and `e₂` lie in one oriented wall and *indirect* if `e₁` and
  the reverse of `e₂` do. This oriented-wall form of HW08's definition is used for every
  hyperplane, so that every self-osculation of a one-sided hyperplane is direct;
- `H₁ ≠ H₂` *inter-osculate* if they cross, containing two midcubes of one cube, and osculate.

Prove: osculation at `(v; e₁, e₂)` says that `e₁` and `e₂` are distinct vertices of the link of `v`
not joined by an edge; a self-osculation of a two-sided hyperplane is direct or indirect and not
both, and a self-osculation of a one-sided hyperplane is both.

**Checks.**

- *The one-square torus*, one square with boundary word `a b a⁻¹ b⁻¹`: its two hyperplanes, dual to
  `a` and `b`, are embedded and two-sided and cross; each self-osculates indirectly, at `(v; a, ā)`
  and `(v; b, b̄)`, and none directly; there is no inter-osculation, every germ of `a` being
  adjacent to every germ of `b` in the link, a 4-cycle.
- *The Klein-bottle square*, one square with boundary word `a b a b⁻¹`: its vertex link is a
  4-cycle, so it is NPC; the bottom and top edges make `a` parallel to `ā`, so the hyperplane of `a`
  is one-sided and directly self-osculates at `(v; a, ā)`, while the hyperplane of `b` is
  two-sided.
- *The one-square Möbius band*, `[0,1]²` with `(0, y)` glued to `(1, 1 − y)`: its core hyperplane,
  dual to the glued side, is one-sided and does not self-osculate; the other hyperplane is two-sided
  and self-osculates only indirectly.

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layer 8.

*Needs:* 0.2; Mathlib `connectedComponent`.

### 0.4 Salvetti complexes, special cube complexes and special groups

The *Salvetti complex* `S_Γ` of a simple graph Γ has one cube `[0,1]^σ` for each finite clique `σ`
of Γ, the empty one included, and for every `s ∈ σ` both faces `x_s = 0` and `x_s = 1` of `[0,1]^σ`
are glued to `[0,1]^(σ ∖ {s})` by forgetting `x_s`; it has one vertex and one loop for each vertex
of Γ (Charney §2.6; HW08 §2.3, where it is `ART(Γ)`).

A cube complex is *special* if it is NPC, its hyperplanes are embedded and two-sided, none directly
self-osculates and no two inter-osculate (0.3). For a simple cube complex: *A-special* asks for
these four hyperplane conditions; *HW-special* (Haglund–Wise's "special") for embedded hyperplanes,
no direct self-osculation and no inter-osculation; and *C-special* for embedded hyperplanes, a
1-skeleton that is a bipartite graph without loops, no self-osculation and no inter-osculation (HW08
Definitions 3.1 and 3.2 and Theorem 1.1). A group `G` is *special* if it is isomorphic to the
fundamental group of a nonempty connected special cube complex indexed by a type of the universe of
`G`, and *compact special* if moreover the complex is finite; it is *virtually special*,
respectively *virtually compact special*, if a finite-index subgroup is special, respectively
compact special. Prove, or take from the sources cited:

- the link of the vertex of `S_Γ` has the vertices `s⁺`, `s⁻` for `s ∈ V`, a set of them spanning a
  simplex exactly when their underlying vertices are distinct and form a clique; it is a flag
  complex, so `S_Γ` is NPC; `π₁(S_Γ) ≅ A_Γ`, the loop of `s` going to `of Γ s`, the 2-skeleton of
  `S_Γ` being the presentation complex of `relators Γ` (Hatcher, Proposition 1.26); and the
  universal cover `S̃_Γ` is a CAT(0) cube complex on which `A_Γ` acts freely by automorphisms
  (Charney §2.6 and Theorem 2.6, for finite Γ; 0.2 for every Γ);
- `S_Γ` is special for every Γ (HW08 Example 3.3 (2)): the edges of a cube carry distinct labels,
  the oriented wall of each oriented loop is that loop alone, and the hyperplanes of `s` and `t`
  cross exactly when `s` and `t` are adjacent; every hyperplane of `S_Γ` indirectly self-osculates,
  so `S_Γ` is not C-special once Γ has a vertex;
- a simple cube complex is A-special, HW-special or C-special exactly when its 2-skeleton is (HW08
  Remark 3.4); special is not read on the 2-skeleton, which need not be NPC;
- the group notions do not depend on the base point and are invariant under isomorphism; compact
  special implies special, and each notion implies its virtual form; right-angled Artin groups are
  special, and compact special for finite graphs; and the restriction to the universe of `G` loses
  nothing: if `G ≅ π₁(X, v)` for a nonempty connected special `X` indexed in any universe and a
  vertex `v`, build a connected subcomplex `Y ∋ v` as an increasing union, starting from one edge
  loop at `v` in each class of `π₁(X, v)` and adding at each step a finite subcomplex containing a
  nullhomotopy in `X` of each edge loop already present that is nullhomotopic in `X`, and every cube
  of `X` at a vertex already present whose edges there are present; then `Y` has at most
  `max(|G|, ℵ₀)` cubes, is locally convex, so special (0.2 and HW08 Corollary 3.9), and its
  inclusion induces an isomorphism of fundamental groups at `v`.

**Checks.**

- One edge `{s, t}`: `S_Γ` is the one-square torus (0.3, Checks), NPC and not CAT(0), with
  `π₁ = ℤ²`.
- The two-sheeted cover of the Klein-bottle square in which `a` lifts to edges `a₀` from `v₀` to
  `v₁` and `a₁` from `v₁` to `v₀`, and `b` to loops `b₀` at `v₀` and `b₁` at `v₁`, with squares of
  boundary words `a₀ b₁ a₁ b₀⁻¹` and `a₁ b₀ a₀ b₁⁻¹`, has two-sided hyperplanes, the hyperplane of
  `a` directly self-osculating at `(v₀; a₀, ā₁)`; so it is not HW-special.
- `∂[0,1]³` is A-special and not special, not being NPC; the one-square Möbius band is HW-special
  and not special.

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layer 9.

*Needs:* 0.1, 0.2, 0.3; Mathlib `FundamentalGroup`, `Subgroup.FiniteIndex`.

### 0.5 Median graphs, halfspaces and convexity in CAT(0) cube complexes

Let `X` be a CAT(0) cube complex. Its *vertex graph* is the simple graph on its vertices joining
the two ends of each edge (the restriction of `CubeComplex.oneSkeleton`), with graph distance `d`,
the *combinatorial distance*; a *combinatorial geodesic* is a shortest edge path. The *interval*
`I(x, y)` (`interval`) is the set of vertices `z` with `d(x, z) + d(z, y) = d(x, y)`, a set of
vertices is *convex* (`IsConvexSet`) if it contains the interval between any two of its points, its
*hull* is the least convex set containing it, and a *convex subcomplex* is the full subcomplex
spanned by a convex set of vertices, the union of the cubes all of whose vertices lie in it; these
are exactly the CAT(0)-convex subcomplexes of HW08 (HW08 Proposition 13.7). Prove, or take from the
sources cited:

- every hyperplane `H` is embedded and two-sided (HW08 Example 3.3 (3)), and the complement of `H`
  in the space of `X` has exactly two components (Roller, Theorem 10.3, item (i)); their sets of
  vertices are the two *halfspaces* of `H`, and `H` *separates* two sets of vertices that
  lie in different halfspaces;
- `d(x, y)` is the number of hyperplanes separating `x` and `y`, an edge path is a combinatorial
  geodesic exactly when it crosses no hyperplane twice (HW08 Lemma 13.1; Roller, Theorem 10.3, item
  (ii)), and `z ∈ I(x, y)` exactly when no hyperplane separates `z` from `{x, y}` (Roller, Theorem
  10.3, item (iii));
- the vertex graph is a median graph: `I(x, y) ∩ I(y, z) ∩ I(z, x)` has exactly one element, the
  *median* of `x, y, z` (Roller, Theorem 10.3, item (vi) and the uniqueness from item (iii));
- halfspaces and the vertex sets of carriers are convex (HW08 Lemma 13.4), the hull of a set of
  vertices is the intersection of the halfspaces containing it (HW08 Lemma 13.6), and the hull of a
  finite set is finite;
- *projections* (HW08 Lemma 13.8): for a nonempty convex subcomplex `C` and a vertex `x` there is a
  unique vertex `π_C(x)` of `C` with `d(x, y) = d(x, π_C(x)) + d(π_C(x), y)` for every vertex `y` of
  `C`, and the hyperplanes separating `x` from `π_C(x)` are those separating `x` from `C`;
- two hyperplanes dual to edges at a common vertex cross exactly when the two edges span a square
  (Roller, Theorem 10.3, item (v)); pairwise intersecting convex subcomplexes have a common vertex,
  and `k` pairwise crossing hyperplanes are dual to the edges of a `k`-cube, so `k ≤ dim X` (HW08
  Lemma 13.13);
- *cubes*: `X` is the cube complex of the median algebra of its vertices, with one cube for each
  finite subcube (Roller, Theorem 10.3), so it has no loops or multiple edges and its cubes are
  determined by their vertex sets;
- `X` is special and C-special (HW08 Example 3.3 (3)).

This section belongs to CATZeroCubeComplexes, Layers 1 and 3.

*Needs:* 0.2, 0.3, 0.4; Mathlib `SimpleGraph.dist`.

### 0.6 Convex subcomplexes, local isometries and bounded hulls

Let `X` be a CAT(0) cube complex. Prove, or take from the sources cited:

- a nonempty convex subcomplex `Y` is a CAT(0) cube complex and its inclusion is a local isometry: a
  cube of `X` at a vertex `v` of `Y` whose edges at `v` end in `Y` has all its vertices in the hull
  of `v` and those ends (HW08 Proposition 13.7); the hyperplanes of `Y` are the nonempty
  intersections of `Y` with hyperplanes of `X`; carriers of hyperplanes and halfspaces span convex
  subcomplexes (0.5), and the carrier of `H` is isomorphic to the product of `H` with an edge (HW08
  Remark 8.3 (4));
- *cubical neighbourhoods* (HW08 Lemma 13.15): the union of the cubes meeting a convex subcomplex
  `Y` is a convex subcomplex, whose vertices lie within distance `dim X` of those of `Y` when `X` is
  finite-dimensional;
- *projections*: the projection of 0.5 onto a nonempty convex subcomplex `Y` extends to a cellular
  retraction `X → Y` (HW08 Remark 13.9), and the hyperplanes separating two nonempty convex
  subcomplexes are those dual to the edges of a shortest combinatorial geodesic between them (HW08
  Corollary 13.10);
- *local isometries* (HW08 Lemma 2.11): if `φ : A → B` is a local isometry of connected NPC cube
  complexes and `B` is finite-dimensional, the lift `Ã → B̃` of `φ` to universal covers (0.2) is an
  isomorphism onto a convex subcomplex (its image is CAT(0)-convex, HW08 Lemma 2.11 (2), so its
  vertex set is convex by HW08 Proposition 13.7), and `φ` is injective on fundamental groups;
- *bounded hulls*: let `X` have finite dimension `D`, and let `Y` be an `R`-quasiconvex set of
  vertices: every vertex of `I(a, b)`, for `a, b ∈ Y`, lies within distance `R` of `Y`. Then every
  vertex of the hull of `Y` lies within distance `D·R` of `Y` (compare Haglund's Theorem H, cited in
  AGM, proof of Lemma 5.13). Proved here: for `x` in the hull and `p ∈ Y` nearest to it, with
  `n = d(x, p)`, no `D + 1` of the `n` hyperplanes separating `x` from `p` pairwise cross (0.5), and
  two that do not cross are nested; by the easy half of Mirsky's theorem some `m ≥ n/D` of them form
  a nested chain `H₁, …, H_m`, `H_m` nearest to `x`. As `x` lies in the hull, some `y ∈ Y` lies on
  the side of `H_m` containing `x` (0.5), hence on the `x` side of every `Hᵢ`. The median `μ` of
  `p, x, y` lies in `I(x, y)`, so on the `x` side of every `Hᵢ`, and `d(p, μ) ≥ m`; it lies in
  `I(p, y)`, so within `R` of some `y′ ∈ Y`; and it lies in `I(p, x)`, so
  `d(x, μ) + d(μ, p) = n ≤ d(x, y′) ≤ d(x, μ) + R`. Thus `m ≤ d(μ, p) ≤ R`, and `n ≤ D·R`.

**Checks.**

- Finite dimension is needed for bounded hulls: in the infinite cube, whose vertices are the
  finitely supported `x : ℕ → Bool` and whose cubes are the finite sub-hypercubes, the set
  `{0} ∪ {e_i}` is `1`-quasiconvex, no halfspace contains it, so its hull is everything, and
  `e₁ + ⋯ + e_n` is at distance `n − 1` from it.
- The empty subcomplex is convex and not CAT(0): the first item needs nonemptiness.

This section belongs to CATZeroCubeComplexes, Layer 5.

*Needs:* 0.2, 0.5; Mathlib `IsChain`, `IsAntichain`.

### 0.7 Hyperbolic groups and quasiconvex subgroups

Let `G` be a group with a finite generating family `P` (Mathlib `Group.Generators`) and word
metric `d_P(g, h) = |g⁻¹h|_P`. Gromov's inequality with constant `δ` (`IsHyperbolicWith`),
hyperbolic groups and quasiconvex subgroups (`IsQuasiconvex P H K`) are those of
CoarseGeometryOfGroupsDictionary §§3.1, 4.1 and 4.2; `IsHyperbolicWithGenerators P δ` says that the
word metric of `P` satisfies Gromov's inequality with constant `δ`, and `IsHyperbolicGroup G` that
some finite generating family does for some `δ`. A group is *elementary* if it is virtually cyclic
(Mathlib `Group.IsVirtuallyCyclic`). The *Cayley realization* `X_P` is the Cayley graph of `P` with
edges of length one (Minasyan 2006, §2): a proper geodesic space containing `(G, d_P)`
isometrically and `½`-densely, on which `G` acts by left multiplication isometrically, properly and
cocompactly; it is Gromov hyperbolic exactly when `(G, d_P)` is (CoarseGeometryOfGroupsDictionary
§4.1). Geodesics, triangles and Gromov products of `G` are taken in `X_P`. Prove, or take from the
sources cited:

- *the Morse lemma* (DK18, Theorem 11.40): in a geodesic space with `δ`-slim triangles, an
  `(L, A)`-quasi-geodesic segment and a geodesic segment with the same endpoints are at Hausdorff
  distance at most a constant `D(L, A, δ)`;
- *broken lines* (Minasyan 2006, Lemma 2.4): in the Cayley realization of a group
  whose geodesic triangles are `δ`-thin, a concatenation of quasi-geodesic pieces with given
  constants, each long enough in terms of those constants and of a number `C₀ ≥ 14δ`, whose Gromov
  products at the corners are at most `C₀`, is a quasi-geodesic with constants depending only on
  those of the pieces and on `C₀`;
- *finite subgroups*: a hyperbolic group has only finitely many conjugacy classes of finite
  subgroups (DK18, Theorem 11.212);
- *quasiconvexity* (CoarseGeometryOfGroupsDictionary §4.2; DK18, Theorems 11.49 and 11.50 and
  Remark 11.128): in a hyperbolic group, being quasiconvex does not depend on the finite generating
  family, and a subgroup is quasiconvex exactly when it is finitely generated and its inclusion is a
  quasi-isometric embedding; quasiconvex subgroups are hyperbolic; finite subgroups, finite-index
  subgroups and infinite cyclic subgroups are quasiconvex; a subgroup is quasiconvex exactly when a
  finite-index subgroup of it is, and for `G₀ ≤ G` of finite index and `H ≤ G₀`, `H` is quasiconvex
  in `G₀` exactly when it is in `G`, the inclusion of `G₀` being a quasi-isometry; the intersection
  of two quasiconvex subgroups is quasiconvex (GMRS, Lemma 2.7, as cited in Agol 2013, Remark A.6);
- *free subgroups*: a hyperbolic group that is not elementary contains a free subgroup of rank two
  (DK18, §11.14, item 4 of the list before Remark 11.128), which can be taken quasiconvex: high
  powers of two elements of infinite order with disjoint fixed points at infinity generate it by the
  ping-pong lemma (DK18, Lemma 7.62), and its reduced words give broken lines as above.

This section belongs to GromovHyperbolicGroups, Layers 1, 3, 5, 6 and 8.

*Needs:* CoarseGeometryOfGroupsDictionary §§3.1, 4.1 and 4.2; Mathlib `Group.Generators`,
`Group.IsVirtuallyCyclic`.

### 0.8 Cubical actions and the Davis complex

A *cubical action* of a group `G` on a cube complex `X` is a homomorphism
`G → Equiv.Perm X.Space` whose values are combinatorial maps (`CubeComplex.IsCubicalAction`), hence
automorphisms. It is *proper* if for every vertex `x` and every `r` only finitely many `g` move `x`
a combinatorial distance at most `r` (`CubeComplex.IsProperCubicalAction`), *cocompact* if the
translates of some compact set cover the space (`CubeComplex.IsCocompactCubicalAction`), and *free*
if no nontrivial element fixes a point. Let `G` act cubically on a CAT(0) cube complex `X`. Prove,
or take from the sources cited:

- properness at one vertex gives it at every vertex; a proper action has finite stabilizers of
  cubes; a cocompact action has finitely many orbits of cubes, so `X` is finite-dimensional, and the
  stabilizer of a hyperplane acts cocompactly on its carrier; a cocompact action with finite vertex
  stabilizers is proper, and `X` is then locally finite; a proper cocompact action makes `G`
  finitely generated and quasi-isometric to the vertex graph by an orbit map (the Švarc–Milnor
  lemma, DK18, Theorem 8.37, applied to the vertex graph);
- the quotient of `X` by a free cubical action is an NPC cube complex with fundamental group `G` and
  universal cover `X` (0.2), compact exactly when the action is cocompact;
- *fixed points* (Roller, Theorem 11.9): if some orbit of vertices is bounded, `G` preserves a
  finite cube, and so fixes its centre; finite groups acting cubically fix a point, and a group
  acting freely is torsion-free;
- *asphericity*: `X` is contractible (Roller, Proposition 10.2 and Theorem 10.3), so the quotient by
  a free action is a `K(G, 1)` (Tau Ceti `TauCeti.IsAspherical`), a finite one when the action is
  cocompact;
- *quasiconvex subgroups*: if the action is proper and cocompact and `G` is hyperbolic, a subgroup
  `H` is quasiconvex (0.7) exactly when it acts cocompactly on a nonempty convex subcomplex: "if"
  because the vertex set of such a subcomplex contains the combinatorial geodesics between its
  points and the orbit map is a quasi-isometry (Morse lemma, 0.7); "only if" because an orbit `H x`
  is then quasiconvex in the vertex graph, so its hull lies within bounded distance of it (0.6) and
  is `H`-cocompact by local finiteness (HW08 Proposition 7.2); in particular hyperplane stabilizers
  are quasiconvex, acting cocompactly on carriers, which are convex (0.6);
- *Salvetti complexes*: for finite Γ, the free action of `A_Γ` on `S̃_Γ` (0.4) is cocompact, `S_Γ`
  being compact;
- *the Davis complex* (Charney §2.5 and Theorem 2.5): for finite Γ, `Σ_Γ` is the cube complex whose
  vertices are the elements of `W_Γ = (coxeterMatrix Γ).Group` and whose cubes are the cosets
  `w W_T`, `T` a clique of Γ, of dimension `|T|`, where `W_T` is generated by the simple reflections
  of `T`; its 1-skeleton is the Cayley graph of `W_Γ` for the simple reflections, every vertex link
  is the flag complex of Γ, and it is a CAT(0) cube complex of dimension the clique number of Γ;
  `W_Γ` acts on it by left multiplication properly and cocompactly, freely on vertices, with cube
  stabilizers the conjugates of the finite groups `W_T`.

**Checks.**

- `ℤ²` acting on the square tiling by translations is free, proper and cocompact, with quotient the
  one-square torus; `ℤ` acting trivially on a point is cocompact and not proper.
- `ZMod 2` acting on `[0,1]` by `x ↦ 1 − x` fixes the midpoint and no vertex: fixed points are
  points of the space; its invariant finite cube is the edge.
- Γ two vertices and no edge: `Σ_Γ` is the line and `W_Γ` the infinite dihedral group; Γ one edge:
  `Σ_Γ` is a square and `W_Γ = (ZMod 2)²`.

This section belongs to CATZeroCubeComplexes, Layers 7, 9 and 10.

*Needs:* 0.2, 0.4, 0.5, 0.6, 0.7; Mathlib `CoxeterMatrix.Group`, `CoxeterSystem`; Tau Ceti
`TauCeti.IsAspherical`.

### 0.9 The profinite topology, separability and retracts

Let `G` be a group. Its *profinite topology* (`profiniteTopology G`) is generated by the left cosets
of its finite-index subgroups; a subset is *separable* (`IsSeparable`) if it is closed for it, and a
subgroup is separable when its carrier is. Residual finiteness is Mathlib's
`Group.ResiduallyFinite`. A subgroup `H` is a *virtual retract* (`IsVirtualRetract`) if it lies in a
finite-index subgroup `K` with a homomorphism `K → K` whose image lies in `H` and which restricts to
the identity of `H`. Prove, or take from the sources cited:

- the cosets of finite-index subgroups, equivalently of finite-index normal subgroups, form a basis
  of clopen sets; multiplication and inversion are continuous, and so is every homomorphism; finite
  unions, arbitrary intersections, translates `a S b`, inverses and preimages under homomorphisms
  of separable sets are separable, and finite-index subgroups are separable;
- a subgroup `H` is separable exactly when it is the intersection of the finite-index subgroups
  containing it (HW08, before Theorem 7.3), that is, when each `g ∉ H` lies outside some
  finite-index subgroup containing `H`;
- `G` is residually finite exactly when `{1}` is separable; then every finite subset is separable,
  and finitely many nontrivial elements lie outside some finite-index normal subgroup; subgroups of
  residually finite groups are residually finite;
- *finite index*: for `G₀ ≤ G` of finite index, the profinite topology of `G₀` is its subspace
  topology, a subgroup `H` is separable in `G` exactly when `H ∩ G₀` is separable in `G₀`, `H`
  being a finite union of cosets of `H ∩ G₀`, and `G` is residually finite when `G₀` is;
- *integral linear groups*: every subgroup of `GL(n, ℤ)` is residually finite: for `g ≠ 1` some
  entry of `g − 1` is a nonzero integer `k`, and reduction modulo `|k| + 1` sends `g` to a
  nontrivial element of the finite group `GL(n, ZMod (|k| + 1))`;
- *retracts* (HW08 Lemma 9.2 and the proof of Theorem 7.3): in a residually finite group the image
  of a retraction `ρ` is separable, being the set where the continuous map `g ↦ g⁻¹ ρ(g)` takes the
  value `1`; so a virtual retract of a residually finite group is separable; and a virtual retract
  `H` of `G` is a virtual retract of every subgroup between `H` and `G`, by intersecting `K` with
  it;
- *doubles of finite groups*: for a finite group `Q` and a subgroup `L`, the amalgam `Q ∗_L Q` of
  two copies of `Q` (Mathlib `Monoid.PushoutI`) is residually finite: the folding homomorphism onto
  `Q`, the identity on both factors, is injective on every vertex stabilizer of the Bass–Serre tree,
  so its kernel, of finite index, acts freely on the tree and is free (FreeGroupsAndLimitGroups
  §§4.7 and 4.8), and free groups are residually finite (Tau Ceti `FreeGroup.instResiduallyFinite`);
- *Scott's criterion* (HW08 Lemma 8.1): for a based connected covering `X̂ → X` of a connected
  complex with `π₁ X̂` separable in `π₁ X`, every compact subset of `X̂` embeds in some finite
  intermediate covering.

This section belongs to ResidualFinitenessAndSubgroupSeparability, Layers 1 to 3, 6, 9 and 10.

*Needs:* FreeGroupsAndLimitGroups §§4.7 and 4.8; Mathlib `TopologicalSpace.generateFrom`,
`Subgroup.FiniteIndex`, `Group.ResiduallyFinite`, `Matrix.GeneralLinearGroup`, `Monoid.PushoutI`,
`IsCoveringMap`; Tau Ceti `FreeGroup.instResiduallyFinite`.

### 0.10 Walls, folding and separation in right-angled Coxeter groups

Let `(W, s)` be a Coxeter system (Mathlib `CoxeterSystem`) with length `ℓ`. A reflection `t`
(Mathlib `CoxeterSystem.IsReflection`) *separates* `w` from `w′` when exactly one of
`ℓ(t w) < ℓ(w)` and `ℓ(t w′) < ℓ(w′)` holds, and a set `E ⊆ W` is *wall-convex* if it is an
intersection of half-spaces `{w | ℓ(t w) < ℓ(w)}` and their complements. Prove (proved here, by the
routes given):

- `t` separates `w` from `w sᵢ` exactly when `t = w sᵢ w⁻¹`; the reflections separating `w` from
  `w′` are finitely many, `ℓ(w⁻¹ w′)` of them (Mathlib `CoxeterSystem.leftInvSeq`, and the strong
  exchange condition of Tau Ceti, `CoxeterSystem.strongExchange`); a wall-convex set contains every
  `w` on a minimal gallery between two of its points, `ℓ(e⁻¹ w) + ℓ(w⁻¹ e′) = ℓ(e⁻¹ e′)`;
- *the Davis complex*: for a finite graph Γ, opposite edges of a square `w W_T` of `Σ_Γ` (0.8) have
  the same reflection `w sᵢ w⁻¹`, so each hyperplane has one reflection; a combinatorial geodesic
  from `1` to `u` crosses the `ℓ(u)` hyperplanes separating `1` from `u` once each, and their
  reflections are the `ℓ(u)` reflections separating `1` from `u` (first item). So hyperplanes and
  reflections correspond, the halfspaces of `Σ_Γ` are the half-spaces of the reflections, and by
  0.5 the convex sets of vertices of `Σ_Γ` are exactly the wall-convex subsets of `W_Γ`;
- *folding*: let `(W, s)` be right-angled, `H ≤ W`, and `E` wall-convex and invariant under left
  multiplication by `H`. Then `w ⋆ sᵢ = w sᵢ` if `w sᵢ ∈ E` and `w ⋆ sᵢ = w` otherwise defines a
  right action of `W` on `E` commuting with left multiplication by `H`: the relation `sᵢ² = 1` holds
  in both cases, and for commuting `sᵢ ≠ sⱼ` the residue `{w, w sᵢ, w sⱼ, w sᵢ sⱼ}` meets `E` in one
  element, two adjacent ones or all four, never three or a diagonal pair (each missing element would
  lie on a minimal gallery between two present ones), and in each case `(sᵢ sⱼ)²` acts trivially;
- *separation* (Hag08): with `(W, s)`, `H` and `E` as in the previous item, `1 ∈ E` and
  `H \ E` finite, the stabilizer `K` of the class `H·1` for the action on `H \ E` has index at most
  `|H \ E|`; it contains `H`, since a reduced word for `h ∈ H` spells a minimal gallery from `1` to
  `h` inside `E`, so that `1 ⋆ h = h`; it contains no `g ∈ E ∖ H`, since `1 ⋆ g = g` in the same
  way; and `k ↦ 1 ⋆ k` is a retraction of `K` onto `H`, a homomorphism because the action commutes
  with left multiplication by `H`. So `H` is a virtual retract of `W` (0.9).

**Checks.**

- In the infinite dihedral group the wall-convex sets are the intervals of the line; in
  `(ZMod 2)² = ⟨s₁, s₂⟩`, right-angled, they are `∅`, the singletons, the four pairs of adjacent
  elements and the whole group, and not the diagonal pairs `{1, s₁ s₂}`, `{s₁, s₂}`.
- `W = D_∞`, `H = ⟨s₁⟩`, `E = {1, s₁, s₂, s₁ s₂}`: `|H \ E| = 2`, and `K` has index 2 and excludes
  `s₂`. For `E = W` and `H = 1` with `W` infinite, `H \ E` is infinite: finiteness is used.

This section belongs to ResidualFinitenessAndSubgroupSeparability, Layer 11, and its comparison with
the Davis complex to CATZeroCubeComplexes, Layer 10.

*Needs:* 0.5, 0.8, 0.9; Mathlib `CoxeterSystem`, `CoxeterSystem.IsReflection`,
`CoxeterSystem.length`, `CoxeterSystem.leftInvSeq`; Tau Ceti `CoxeterSystem.strongExchange`.

### Examples

The free group, the free abelian group and the product of two free groups of rank two as
right-angled Artin groups; the one-square torus, the Klein-bottle square and its two-sheeted cover,
the one-square Möbius band and `∂[0,1]³`; the square tiling, the line and the Davis complexes of
`D_∞` and `(ZMod 2)²`; `GL(n, ℤ)` and its congruence quotients.

### Dependencies

0.1 uses Mathlib's presented groups and Coxeter groups and Tau Ceti's Artin–Tits groups. 0.2 uses
Mathlib's covering maps and Tau Ceti's universal covers; 0.3 uses 0.2; 0.4 uses 0.1–0.3; 0.5 uses
0.2–0.4; 0.6 uses 0.2 and 0.5. 0.7 uses CoarseGeometryOfGroupsDictionary §§3.1, 4.1 and 4.2. 0.8
uses 0.2 and 0.4–0.7 and Tau Ceti's aspherical spaces. 0.9 uses FreeGroupsAndLimitGroups §§4.7 and
4.8 and Tau Ceti's residual finiteness of free groups. 0.10 uses 0.5, 0.8 and 0.9 and the strong
exchange condition of Tau Ceti. Layers 1–8 use this layer throughout.

## Layer 1: right-angled Artin groups

### 1.1 The Salvetti complex and the Cayley graph

Let Γ be a graph and `S̃_Γ` the universal cover of the Salvetti complex, with a base vertex `ṽ`
over the vertex of `S_Γ`. Prove:

- the orbit map `g ↦ g ṽ` is a bijection from `A_Γ` onto the vertices of `S̃_Γ`, and an
  isomorphism of `cayleyGraph Γ` onto the vertex graph of `S̃_Γ` (0.5): the edges of `S̃_Γ` at
  `g ṽ` are the lifts of the loops of `S_Γ`, ending at `g (of v)^{±1} ṽ`, and `S̃_Γ` has no loops
  or multiple edges, being CAT(0) (0.5);
- the cubes of `S̃_Γ` are the translates `g · Q_T` of the lifts at `ṽ` of the cubes of `S_Γ`, one
  for each finite clique `T`, with vertex set `g A_T^{0,1}`, the products `∏_{t ∈ T} (of t)^{ε_t}`
  with `ε_t ∈ {0, 1}` in any order; so a convex vertex set `E` spans a convex subcomplex `C(E)`,
  and `C(E)` is the full subcomplex on `E`;
- `S_Γ` is a `K(A_Γ, 1)` (0.8, Tau Ceti `TauCeti.IsAspherical`), and for finite Γ a finite one, of
  dimension the clique number of Γ; so `A_Γ` has cohomological dimension at most the clique number
  (FinitenessAndDualityOfGroups §5.2) and the group homology of ClassifyingSpaces Layer 2 is that
  of `S_Γ`.

Route: the deck group of `S̃_Γ` is `A_Γ` acting freely (0.4) and transitively on the vertices over
the single vertex of `S_Γ`; the loop of `v` lifts at `g ṽ` to an edge ending at `g (of v) ṽ` by the
identification of the fundamental group in 0.4. Distances agree because both graphs have the same
edges.

**Checks.**

- Γ one edge: `S̃_Γ` is the square tiling and `cayleyGraph Γ` is the grid `ℤ²`.
- Γ two vertices and no edge: `S̃_Γ` is the 4-valent tree, the Cayley graph of
  `FreeGroup (Fin 2)`.
- Γ empty: `A_Γ` is trivial and `S̃_Γ` a point.

*Needs:* 0.1, 0.4, 0.5, 0.6, 0.8; ClassifyingSpaces Layer 2; FinitenessAndDualityOfGroups §5.2;
Mathlib `SimpleGraph.mulCayley`; Tau Ceti `TauCeti.IsAspherical`.

### 1.2 Standard subgroups

Prove, for `T, U ⊆ V`:

- `A_T ∩ A_U = A_{T ∩ U}` (`closure_image_of_inf_closure_image_of`): for `g` in both,
  `g = ρ_T (ρ_U g)`, and `ρ_T ∘ ρ_U` has image in `A_{T ∩ U}` because it kills every generator
  outside `T ∩ U`;
- every geodesic word (0.1) for an element of `A_T` has all its letters in
  `T`: applying `ρ_T` to a word with a letter outside `T` gives a shorter word for the same
  element. Hence every coset `g A_T` is convex in `cayleyGraph Γ`, and `A_T` is a convex subgroup
  (`E = A_T`, `F = {1}`; `isConvexSubgroup_closure_image_of`).

The same statements hold for `W_Γ` with its standard subgroups and retractions `W_Γ → W_T`,
using Mathlib's reduced words for Coxeter systems and Tits's solution of the word problem
(Mathlib `CoxeterSystem.length`).

**Checks.**

- Γ the path `a – b – c`: `A_{a,b} ∩ A_{b,c} = ⟨b⟩`.
- `T = ∅` gives the trivial subgroup and `T = V` the whole group.
- A cyclic subgroup need not be convex: in `A_Γ = ℤ²` for Γ one edge `a – b`, the hull of
  `⟨a b⟩` in the grid is the whole grid (the hull of `{1, (ab)ⁿ}` is a square of side `n`), and
  `⟨ab⟩` has infinite index, so no `⟨ab⟩`-cofinite convex set contains it. Yet `ℤ` is compact
  special: convexity is a property of the embedding, not of the group.

*Needs:* 0.1; Mathlib `CoxeterSystem.length`,
`CoxeterSystem.simple`.

### 1.3 Centralizers and the centre

Prove, for every graph Γ (Servatius; Charney §2.3 states it for finite Γ, and the route here
needs no finiteness):

- the centralizer of `of v` is `A_{st(v)} ≅ ℤ × A_{lk(v)}` (`centralizer_of`);
- the centre of `A_Γ` is `A_Z`, where `Z` is the set of vertices adjacent to every other vertex
  (`center_eq`).

Route (proved here). `A_Γ` is the HNN extension (Mathlib `HNNExtension`) of `A_{V ∖ {v}}` along
the identity of `A_{lk(v)}`, with stable letter `of v`: both have the same universal property,
and `A_{lk(v)} → A_{V ∖ {v}}` is injective (0.1). If
`g = g₀ t^{ε₁} g₁ ⋯ t^{εₙ} gₙ` is a reduced word (Mathlib `HNNExtension.ReducedWord`) and `g`
commutes with `t`, then `g t g⁻¹ t⁻¹ = 1`; Britton's lemma
(`HNNExtension.ReducedWord.toList_eq_nil_of_mem_of_range`) forces a pinch `t^{±1} a t^{∓1}` with
`a ∈ A_{lk(v)}`, and induction on `n` gives `g ∈ A_{lk(v)} · ⟨t⟩`. The centre: `g` central
commutes with every `of v`, so lies in every `A_{st(v)}`, hence in `⋂_v A_{st(v)}`, which by 1.2
and a finite-support argument (each element lies in `A_T` for a finite `T`) is `A_Z`.

**Checks.**

- Γ edgeless: centralizers of generators are cyclic and the centre is trivial (for at least two
  vertices); for one vertex the centre is `ℤ`.
- Γ complete: `A_Γ` is abelian, `Z = V`.
- Γ the path `a – b – c`: the centre is `⟨b⟩`, and the centralizer of `a` is `⟨a, b⟩ ≅ ℤ²`.

*Needs:* 1.2; 0.1; Mathlib `HNNExtension`,
`HNNExtension.ReducedWord`, `Subgroup.centralizer`, `Subgroup.center`.

### 1.4 Convex subgroups

Prove:

- *the geometric form.* For finite Γ, `H ≤ A_Γ` is convex (Conventions) if and only if `H` acts
  cocompactly on a nonempty convex subcomplex of `S̃_Γ` (through 1.1: `E` spans `C(E)`, and
  `E ⊆ H F` with `F` finite is cocompactness, the cubes at a vertex being finite in number);
- convex subgroups of `A_Γ` for finite Γ are finitely generated: `H` acts on the connected graph
  induced on `E` with finitely many orbits of vertices and edges;
- standard subgroups (1.2), conjugates of convex subgroups and the trivial subgroup are convex;
  if `H` is convex in `A_T` then it is convex in `A_Γ` (convex sets of `A_T` are convex in
  `A_Γ` by 1.2).

**Checks.**

- `⟨a b⟩ ≤ ℤ²` is not convex (1.2, Checks).
- In `FreeGroup (Fin 2)`, every finitely generated subgroup is convex: its Stallings core spans a
  convex subtree on which it acts cocompactly; the normal closure of `a` is not finitely
  generated, so it is not convex.

*Needs:* 1.1, 1.2; 0.5, 0.6.

### Examples

Free groups, free abelian groups, `FreeGroup (Fin 2) × FreeGroup (Fin 2)` for the 4-cycle,
`FreeGroup (Fin 2) × ℤ` for the path of length two.

### Dependencies

0.1, 0.4, 0.5, 0.6 and 0.8, ClassifyingSpaces Layer 2 and FinitenessAndDualityOfGroups §5.2. Later
layers use the Cayley graph and convexity of 1.1
and 1.4 throughout.

## Layer 2: right-angled Coxeter groups and graph products

### 2.1 Right-angled Coxeter groups

Let Γ be a graph. Prove:

- the abelianization of `W_Γ` is `V →₀ ZMod 2`, by `s v ↦ single v 1`; write
  `W'_Γ` for its kernel, of index `2^|V|` for finite `V`;
- `W_T ≅ (ZMod 2)^T` for a finite clique `T`; for finite Γ every finite subgroup of `W_Γ` is
  conjugate into some `W_T` with `T` a clique. Route: a finite group acting on the CAT(0) cube
  complex `Σ_Γ` fixes a point (0.8), hence stabilizes a cube, whose stabilizer is a conjugate of
  `W_T` for a clique `T` (0.8);
- for finite Γ, `W'_Γ` is torsion-free: it meets each conjugate of each `W_T` trivially, since
  `W_T` maps injectively to the abelianization. `W'_Γ` is the commutator subgroup of `W_Γ`, and
  its finite index and torsion-freeness together are `finiteIndex_and_isMulTorsionFree_commutator`;
- *linearity.* For finite `V`, Tau Ceti's reflection representation over `ℤ` with matrix
  `Γ.coxeterMatrix.integralGramMatrix` (entries `2`, `0`, `−2`) is faithful
  (`CoxeterSystem.reflectionRepresentation_injective`, with
  `CoxeterMatrix.algebraMap_integralGramMatrix_eq_two_mul_geometricForm_of_le_three`, all entries
  of `Γ.coxeterMatrix` being at most `2`), so `W_Γ ≤ GL(|V|, ℤ)`
  (`exists_injective_rightAngledCoxeterGroup_toGL`). With the Davis–Januszkiewicz
  embedding `A_Γ → W_{DJ(Γ)}` (0.1), whose graph has vertex type
  `V × Bool`, `A_Γ ≤ GL(2|V|, ℤ)`.

**Checks.**

- Γ two vertices and no edge: `W_Γ = D_∞`, `W'_Γ = ⟨(s₁ s₂)²⟩` of index 4 (an element
  `(s₁s₂)^k` maps to `(k, k)` and `(s₁s₂)^k s₁` to `(k + 1, k)` mod 2).
- Γ one edge: `W_Γ = (ℤ/2)²` is finite and `W'_Γ` is trivial.
- For Γ two vertices and no edge the matrix is `[[2, −2], [−2, 2]]`; in the basis `e₁, e₂`,
  acting on columns, `s₁ = [[−1, 2], [0, 1]]`, `s₂ = [[1, 0], [2, −1]]` and
  `s₁ s₂ = [[3, −2], [2, −1]]`, unipotent and not the identity, so of infinite order:
  `D_∞ ≤ GL(2, ℤ)`.

*Needs:* 0.1, 0.8; Tau Ceti
`CoxeterSystem.reflectionRepresentation`, `CoxeterSystem.reflectionRepresentation_injective`,
`CoxeterMatrix.integralGramMatrix`,
`CoxeterMatrix.algebraMap_integralGramMatrix_eq_two_mul_geometricForm_of_le_three`; Mathlib
`CoxeterMatrix.Group`, `Group.Abelianization`, `Matrix.GeneralLinearGroup`.

### 2.2 The real moment-angle complex

For finite Γ on `V`, let `X_Γ` be the subcomplex of the cube `[0,1]^V` made of the faces whose
free coordinates form a clique of Γ (the real moment-angle complex of Davis–Januszkiewicz). Prove:

- `X_Γ` is the quotient `Σ_Γ / W'_Γ`: the map sending the vertex `w` of `Σ_Γ` to the image of `w`
  in `(ZMod 2)^V ⊆ {0, 1}^V` and the cube `w W_T` to the face at that vertex with free
  coordinates `T` is a covering with deck group `W'_Γ`, which acts freely because it is
  torsion-free and cube stabilizers are finite (2.1, 0.8). So
  `π₁(X_Γ) ≅ W'_Γ`;
- `X_Γ` is compact and special, A-special and C-special, with simplicial 1-skeleton: its 1-skeleton
  is the cube graph on `{0, 1}^V`, bipartite and simple; the edges dual to one hyperplane all have
  the same direction `v`, at most one per vertex, so no hyperplane self-intersects or
  self-osculates; orienting each edge of direction `v` from `x_v = 0` to `x_v = 1` is preserved by
  parallelism, so hyperplanes are two-sided; two hyperplanes of directions `v`, `w` that cross have
  `v`, `w` adjacent, and then at every vertex the edges of directions `v` and `w` span a square, so
  no two hyperplanes inter-osculate; vertex links are the flag complex of Γ, so `X_Γ` is NPC.

Hence `W'_Γ` is compact special, and every finitely generated right-angled Coxeter group is
virtually compact special (`isVirtuallyConvexInRAAG_rightAngledCoxeterGroup`). Proved here.

**Checks.**

- Γ two vertices and no edge: `X_Γ` is the boundary 4-cycle of the square, with `π₁ = ℤ`,
  generated by `(s₁ s₂)²`.
- Γ one edge: `X_Γ` is the full square, contractible.
- Γ the 5-cycle: `X_Γ` has 32 vertices, 80 edges and 40 squares, Euler characteristic `−8`, and
  is the closed orientable surface of genus 5; `32 · χ^{orb}(W_Γ) = 32 · (1 − 5/2 + 5/4) = −8`.

*Needs:* 2.1, 4.4; 0.2, 0.3, 0.4, 0.8.

### 2.3 Graph products

For a graph Γ and groups `G_v`, the *graph product* `G_Γ` (`graphProduct`) is the quotient of the
free product (Mathlib `Monoid.CoprodI`) by the relations making `G_v` and `G_w` commute elementwise
for adjacent `v`, `w`. Prove:

- the universal property: homomorphisms `G_Γ → K` correspond to families of homomorphisms
  `G_v → K` whose images commute for adjacent vertices; so `G_Γ` is presented by the
  multiplication tables of the `G_v` and the commutations `[a, b] = 1` for `a ∈ G_v`, `b ∈ G_w`,
  `v`, `w` adjacent;
- for `T ⊆ V` the retraction `G_Γ → G_T` killing the vertex groups outside `T`; each `G_v`
  embeds; `G_Γ` is the direct product of `G_T` and `G_{V ∖ T}` when every vertex of `T` is
  adjacent to every vertex outside, and their free product when no vertex of `T` is adjacent to a
  vertex outside;
- for a clique `T` (pairwise adjacent vertices), `G_T` is the direct product `Π v ∈ T, G_v`, and
  for `T ⊆ U` the inclusion `G_T ≤ G_U` is the inclusion of the corresponding factors;
- with all `G_v = ℤ` it is `A_Γ`, and with all `G_v = ZMod 2` it is `W_Γ`, generator to
  generator.

Proved here, from the universal properties.

**Checks.**

- Γ edgeless: the free product `Monoid.CoprodI G`.
- Γ complete and `V` finite: the direct product `Π v, G v`.

*Needs:* 0.1; Mathlib `Monoid.CoprodI`, `Monoid.Coprod`,
`Subgroup.normalClosure`, `Con.Quotient`, `CoxeterMatrix.Group`.

### Examples

`D_∞` and its commutator subgroup `ℤ`, of index 4; `(ℤ/2)²`; the right-angled pentagon group and
its genus 5 surface subgroup; `A_Γ` inside `W_{DJ(Γ)}`.

### Dependencies

Layer 1, 0.1–0.4 and 0.8, 4.4 for the last statement of 2.2, and Tau Ceti's integral reflection
representation. Layer 4 uses `X_Γ` as the model C-special complex; Layer 8
uses the walls of `Σ_Γ`.

## Layer 3: residual properties of right-angled Artin groups

### 3.1 The Magnus map and residual torsion-free nilpotence

Let `M_Γ` be the free partially commutative monoid of Γ: `FreeMonoid V` modulo the monoid
congruence generated by `v w = w v` for adjacent `v`, `w` (Mathlib `conGen`, `Con.Quotient`),
graded by length, with `X_v` the image of the letter `v`. Let `R_Γ` be the ring of formal power
series with integer coefficients in the `X_v`, in which `X_v X_w = X_w X_v` exactly for adjacent
`v`, `w`, constructed here as the functions `M_Γ → ℤ` with pointwise addition and the convolution
`(f g)(m) = Σ_{a b = m} f(a) g(b)`. The sum is finite: the words representing `m` are the
rearrangements of one word, so `m` has finitely many left divisors `a`, and `b` is determined by
`a` because `M_Γ` is left cancellative (second item below). Associativity and distributivity are
the usual computations with factorizations `a b c = m`. Call the restriction of a series to the
elements of length `d` its degree-`d` part; these form a torsion-free abelian group (a product of
copies of `ℤ`, not free when `V` is infinite). Let `I_n` be the set of series whose parts of
degree below `n` vanish, the order filtration: a two-sided ideal with `I_a I_b ⊆ I_{a+b}`, and
`I = I_1`. For infinite `V` the ideal power `I²` is smaller than `I_2` (it misses
`Σ_v X_v X_{σ v}` for a bijection `σ` moving infinitely many `v`), so the filtration used below is
`I_n`, not the powers of `I`.
Mathlib's `MvPowerSeries` is commutative and is used only in the complete-graph Check. Prove:

- *the Magnus map.* `of v ↦ 1 + X_v` defines a homomorphism `μ : A_Γ → R_Γˣ`, since
  `1 + X_v` and `1 + X_w` commute for adjacent `v`, `w` and `1 + X_v` is a unit;
- *the free partially commutative monoid* `M_Γ` (Cartier–Foata). It is left cancellative, and
  `u s = t` in `M_Γ` for a letter `u` holds exactly when a word for `t` has an occurrence of `u`
  preceded only by letters adjacent to `u`. Route: an element of `M_Γ` is determined by its
  projections to the free monoids on the pairs `{u, w}` of non-adjacent letters, `u = w`
  included, since the defining relations are exactly the commutations of letters in no such pair;
  both properties hold in free monoids and pass through the projections;
- *injectivity* (Duchamp–Krob). Route: write `g ≠ 1` as a product of syllables
  `v₁^{e₁} ⋯ v_m^{e_m}`, `eᵢ ≠ 0`, with `m` minimal. Then two syllables of the same vertex are
  separated by a syllable of a vertex not adjacent to it, since otherwise the relations would
  merge them. The coefficient in `μ(g)` of the monomial `t = X_{v₁} ⋯ X_{v_m}` is the sum, over
  `a ∈ ℕ^m` with `X_{v₁}^{a₁} ⋯ X_{v_m}^{a_m} = t` in `M_Γ`, of `∏ binom(eᵢ, aᵢ)`. Every such
  `a` is `(1, …, 1)`, so the coefficient is `e₁ ⋯ e_m ≠ 0`. Proof by induction on `m`: cancel the
  common prefix up to the first `i` with `aᵢ ≠ 1`, and let `u = vᵢ`. If `aᵢ ≥ 2`, `u` is a first
  letter of `X_{vᵢ₊₁} ⋯ X_{v_m}`, so the next syllable of `u` is preceded only by syllables of
  vertices adjacent to `u`, against minimality. If `aᵢ = 0`, `u` is a first letter of the right
  side, coming from a later syllable `k` of `u`; cancelling it leaves an instance of length
  `m − i`, to which induction applies, so every syllable strictly between `i` and `k` has
  exponent `1` and a vertex adjacent to `u`, against minimality;
- *residually torsion-free nilpotent* (`exists_normal_isNilpotent_isMulTorsionFree_notMem`). Let
  `N_n = μ⁻¹(1 + I_{n+1})`. Then `N_n` is normal, `A_Γ / N_n` embeds in the group `1 + I` modulo
  `1 + I_{n+1}`, which is nilpotent of class at most `n` (`[1 + I_a, 1 + I_b] ⊆ 1 + I_{a+b}`) and
  torsion-free (if `(1 + x)^k ≡ 1` with `x` of lowest degree `d ≤ n` then `k x ≡ 0` modulo degree
  `d + 1`, and the degree-`d` part of `R_Γ` is torsion-free), and `⋂ N_n = ker μ = 1`;
- hence `A_Γ` is residually nilpotent (`⋂_n γ_n(A_Γ) = 1` for the lower central series, as
  `γ_{n+1}(A_Γ) ≤ N_n`) and *locally indicable* (`exists_surjective_multiplicativeInt`): every
  nontrivial finitely generated subgroup maps onto `ℤ`, since its image in some `A_Γ / N_n` is a
  nontrivial finitely generated torsion-free nilpotent group, whose abelianization is infinite (a
  finitely generated nilpotent group with finite abelianization is finite).

Statement: HW08, before Theorem 1.5, citing Droms; the Magnus map and its injectivity are
Duchamp–Krob's.

**Checks.**

- Γ edgeless: `R_Γ` is Magnus's ring of noncommutative power series and `μ` is Magnus's
  embedding of the free group.
- Γ complete: `R_Γ` is Mathlib's `MvPowerSeries V ℤ`, and `μ` embeds `ℤ^V` in its units.
- Residually torsion-free nilpotent is strictly weaker than the RFRS property of Layer 8: the
  integer Heisenberg group is torsion-free nilpotent, and the rational derived subgroup of every
  finite-index subgroup `G'` contains `G' ∩ Z`, where `Z ≅ ℤ` is the centre (`[a^m, b^n] = c^{mn}`),
  so every term of a sequence of the required kind contains `Z`.

*Needs:* 0.1; Mathlib `FreeMonoid`, `conGen`, `Con.Quotient`,
`Finset.sum`, `MvPowerSeries`, `Subgroup.lowerCentralSeries`, `Group.IsNilpotent`,
`IsMulTorsionFree`, `Group.Abelianization`.

### 3.2 Bi-orderability

Prove: `A_Γ` is bi-orderable: there is a strict total order on `A_Γ` invariant under left and right
multiplication (`exists_biInvariant_strictTotalOrder`). Route (proved here): `N_{n−1} / N_n` embeds
additively in the degree-`n` part of `R_Γ` by `1 + x ↦ x` modulo degree `n + 1`, a torsion-free
group, and conjugation acts trivially on it (`[N_{n−1}, A_Γ] ≤ N_n`, since `x u − u x ∈ I_{n+1}` for
`x ∈ I_n` and `u ∈ 1 + I`). Order each degree-`n` part lexicographically for a well-order of the
monomials (a nonzero part has a least monomial with nonzero coefficient, whose sign decides), and
let `g > 1` when `g ∈ N_{n−1} ∖ N_n` has positive image. By 3.1 every `g ≠ 1` lies in exactly one
`N_{n−1} ∖ N_n`; invariance under conjugation and multiplication follows from centrality and
additivity.

**Checks.**

- Torsion is excluded: `ZMod 2` is not bi-orderable, and `A_Γ` is torsion-free
  (0.1).
- `ℤ²` with the lexicographic order is a bi-ordering; so is every bi-ordering restricted to a
  subgroup.

*Needs:* 3.1; 0.1; Mathlib `IsStrictTotalOrder`.

### 3.3 Linearity and residual finiteness

Prove:

- for finite `V`, `A_Γ` has a faithful representation in `GL(2|V|, ℤ)` (2.1;
  `exists_injective_toGL`);
- for every `V`, `A_Γ` is residually finite (`residuallyFinite`): for `g ≠ 1`, with letters in a
  finite `T`, the retraction `ρ_T` maps `g` to `g ≠ 1` in the finitely generated linear group `A_T`,
  which is residually finite (0.9);
- for finite `V`, `A_Γ` is Hopfian (Tau Ceti `Group.ResiduallyFinite.injective_of_surjective`).

**Checks.**

- Γ two vertices `v`, `w` and no edge: `DJ(Γ)` is the path
  `(v, true) – (w, false) – (v, false) – (w, true)`, and `FreeGroup (Fin 2) ≤ GL(4, ℤ)`;
  `SL(2, ℤ)` already contains `FreeGroup (Fin 2)`, so the dimension `2|V|` is not optimal.

*Needs:* 2.1; 0.1, 0.9; Tau Ceti `Group.ResiduallyFinite.injective_of_surjective`.

### Examples

Free groups (Magnus), `ℤⁿ`, the path of length two.

### Dependencies

Layers 1 and 2, 0.1 and 0.9. Layer 4 transfers every property here to
compact special groups.

## Layer 4: special cube complexes

### 4.1 Stability of the pathologies

Prove (HW08 Lemma 3.5, Corollary 3.6, Lemma 3.7, Corollaries 3.8, 3.9):

- each of the following properties passes to products: embedded hyperplanes; two-sided
  hyperplanes; bipartite 1-skeleton; embedded hyperplanes and no direct self-osculation; embedded
  hyperplanes and no self-osculation; no inter-osculation. So products of A-special, C-special,
  HW-special or special complexes are of the same kind (NPC passes to products by joins of flag
  links);
- *pullbacks.* For a combinatorial map `f : X → Y`, the first three properties of `Y` pass to `X`;
  no (direct) self-osculation passes when the hyperplanes of `Y` embed and `f` is an immersion, or
  when `f` restricted to 2-skeleta is a local isometry; no inter-osculation passes when the
  hyperplanes of `Y` embed and `f` restricted to 2-skeleta is a local isometry. Route: `f` sends
  elementary parallelisms to elementary parallelisms, hence walls into walls;
- coverings and locally convex subcomplexes of A-special, C-special, HW-special and special
  complexes are of the same kind;
- CAT(0) cube complexes are special and C-special (0.5).

**Checks.**

- The two-sheeted cover of the Klein-bottle square in the Checks of 0.4 directly self-osculates,
  so the Klein-bottle
  square is not HW-special: the covering statement used contrapositively.
- The one-square torus is the product of two one-edge loops, each special, and is special.

*Needs:* 0.2, 0.3, 0.4, 0.5.

### 4.2 Parity covers

Prove (HW08 Lemma 3.11 and Proposition 3.10):

- every cube complex `X` has a cover of degree at most 2 with bipartite 1-skeleton, from the
  parity of lengths of closed edge paths, a homomorphism `π₁(X) → ZMod 2` because elementary
  homotopies happen in squares;
- if `X` has finitely many walls `W₁, …, W_n` and no self-intersecting hyperplane, the parity of
  crossings with `Wᵢ` is a homomorphism `ℓᵢ : π₁(X) → ZMod 2`, and the cover for `⋂ ker ℓᵢ`
  intersected with the bipartite one is finite, has two-sided hyperplanes and no indirect
  self-osculation;
- hence an HW-special complex with finitely many walls (for instance a compact one) has a finite
  cover that is A-special and C-special, and a compact special complex has a finite special
  C-special cover. Its 1-skeleton becomes simplicial in a further finite cover when `π₁` is
  residually finite (HW08 Remark 6.8: the universal cover has simplicial 1-skeleton, being CAT(0),
  and a finite cover injective on the union of the cubes at one vertex of the universal cover
  exists by residual finiteness).

**Checks.**

- The Klein-bottle square has two walls and no self-intersecting hyperplane, but a one-sided
  hyperplane and a direct self-osculation. The cover of the second item is the kernel of its map
  to `(ZMod 2)²`, a torus made of four squares (the `2 × 2` grid torus), which is special and
  C-special.
- Parity covers do not remove self-intersection; that needs separability of hyperplane
  subgroups.
- The rose with one petal (a loop) is special and not C-special. Its parity cover is a 2-cycle,
  C-special with a non-simplicial 1-skeleton (a double edge), and its 6-sheeted cover, a hexagon,
  is C-special with simplicial 1-skeleton.

*Needs:* 4.1; 0.2, 0.3, 0.4, 0.5, 0.9; Mathlib `FundamentalGroup`, `ZMod`.

### 4.3 Typing maps and the Salvetti characterization

For a simple cube complex `B` with embedded hyperplanes let `Γ_B` be the graph whose vertices are
the hyperplanes of `B`, adjacent when they cross. Prove (HW08 Definition 3.14, Lemma 3.15,
Corollary 3.16, Lemma 4.1, Theorem 4.2, Theorem 1.1):

- *typing maps.* If the hyperplanes of `B` are two-sided, a choice of transverse orientations gives
  an *A-typing* `τ : B → S_{Γ_B}`, sending each edge to the loop of its hyperplane with the induced
  orientation, and each square to the torus square of its two hyperplanes;
- `τ` is an immersion if and only if no hyperplane directly self-osculates; if moreover no two
  hyperplanes inter-osculate, `τ` restricted to 2-skeleta is a local isometry (two germs at a
  vertex with crossing hyperplanes span a square, since they cannot osculate);
- *the characterization.* A cube complex `B` is A-special if and only if there are a graph Γ and
  an immersion `B → S_Γ` that is a local isometry on 2-skeleta. An NPC complex `B` is special if
  and only if there is a local isometry `B → S_Γ` for some Γ: the A-typing on the 2-skeleton
  extends over the higher cubes, and the extension is a local isometry because it is one on
  2-skeleta and `B` is NPC (HW08 Remark 2.10). Γ can be taken finite when `B` has finitely many
  hyperplanes, in particular when `B` is compact;
- *extension over cubes* (HW08 Lemma 2.5, proved in its Appendix 12 through corners and locally
  special complexes, Lemmas 12.2–12.9): for `X` simple and `Y` NPC, every combinatorial map from
  the 2-skeleton of `X` to `Y` extends uniquely to a combinatorial map `X → Y`;
- a square complex admits an immersion into a product of circles exactly when its hyperplanes are
  embedded and two-sided and none directly self-osculates;
- consequently, for compact connected special `B`, `π₁(B)` embeds in `A_{Γ_B}` with `Γ_B` finite,
  by 0.6, and the lift `B̃ → S̃_{Γ_B}` is an isomorphism onto a convex
  subcomplex;
- *special groups are the subgroups of right-angled Artin groups.* If `B` is special and connected,
  `π₁(B)` embeds in `A_{Γ_B}` by the local isometry above (0.6). When `S_{Γ_B}` is not
  finite-dimensional, a loop of `B` and a nullhomotopy of its image in `S_{Γ_B}` meet only cubes
  whose labels lie in a finite set `T` of vertices of `Γ_B`; the component containing the loop of
  the subcomplex of `B` made of the cubes all of whose hyperplanes lie in `T` maps to `S_T`, a
  finite-dimensional locally convex subcomplex of `S_{Γ_B}`, by a local isometry, and 0.6 applies
  there. Conversely a subgroup `H ≤ A_Γ`, for any
  Γ, is the fundamental group of the covering of `S_Γ` belonging to `H`, which is special because
  the covering map is a local isometry to `S_Γ`; the universe condition of 0.4 is met by its last
  item. Hence `IsVirtuallyRAAGSubgroup` agrees with the virtual specialness of 0.4.

**Checks.**

- The identity of `S_Γ` is its own A-typing, up to a wall-preserving automorphism; the A-typing of
  the one-square torus is the identity.
- A typing is not unique: a bouquet of two circles has typings differing by reversing one loop.
- The Klein-bottle square has a one-sided hyperplane, so it has no A-typing. Its two-sheeted torus
  cover `B`, two squares in which `a` lifts to two loops and `b` to two edges `b₀`, `b₁` joining the
  two vertices, has one. `B` has three hyperplanes: one dual to both lifts of `a`, and one dual to
  each of `b₀` and `b₁`, which do not cross. So `Γ_B` is the path `b₀ – a – b₁`, and the A-typing
  maps `B` onto `S_{Γ_B}`, two tori glued along the circle of `a`, not onto the one-square torus.
  Its composite with the map `S_{Γ_B} → S_{a – b}` sending `b₀` and `b₁` to `b` is a two-sheeted
  covering of the one-square torus when `b₀` and `b₁` are oriented as lifts of `b`.
- `∂[0,1]³` is A-special (0.4, Checks), its three hyperplanes
  pairwise cross, and its A-typing to the 3-torus is a local isometry on 2-skeleta: the vertex
  link, a triangle, maps onto a full subgraph of the 1-skeleton of the octahedron. It is not a
  local isometry of cube complexes, since the three germs span a simplex of the octahedron and
  none of the triangle, and `∂[0,1]³` is not NPC: the characterization of special complexes
  needs nonpositive curvature.

*Needs:* 4.1, 4.2; 0.2, 0.3, 0.4, 0.6.

### 4.4 Compact special groups are convex subgroups

Prove: a group is compact special if and only if it is isomorphic to a convex subgroup of `A_Γ`
for a finite graph Γ. In particular `IsVirtuallyConvexInRAAG` agrees with the virtual compact
specialness of 0.4. Proved here.

- If `G ≅ π₁(B)` with `B` compact connected special, take the local isometry `τ : B → S_Γ` of
  4.3 with Γ finite. Its lift `B̃ → S̃_Γ` is an isomorphism onto a convex subcomplex
  (0.6), equivariant for the injective `τ_* : π₁(B) → A_Γ`. By 1.1 its vertex
  set is a convex `E ⊆ A_Γ`, invariant under `τ_*(π₁ B)`, and cofinite because `B` has finitely
  many vertices (HW08 Remark 7.11 states the convexity).
- Conversely, let `H ≤ A_Γ` be convex with `E`, `F` as in the Conventions. The full subcomplex
  `C(E)` of `S̃_Γ` is convex, so CAT(0), and its inclusion is a local isometry
  (0.6). `H` acts on it freely (the action of `A_Γ` on `S̃_Γ` is free) and
  cocompactly (1.4), so `H \ C(E)` is a compact NPC cube complex with fundamental group `H`
  (0.8), with a local isometry to `S_Γ`, hence special (4.3).

**Checks.**

- `H = 1`: `E` a single vertex, `H \ C(E)` a point. `H = A_Γ`: `S_Γ` itself.
- `ℤ` is compact special through the convex subgroup `⟨a⟩ ≤ ℤ²`, though `⟨a b⟩ ≤ ℤ²` is not
  convex.

*Needs:* 1.1, 1.4, 4.3; 0.4, 0.6, 0.8.

### 4.5 C-typing and the Davis complex

Let `B` be a compact connected nonpositively curved C-special cube complex and `Γ = Γ_B`,
finite. Prove (HW08 Lemma 4.3 and Lemma 7.7; Lemma 4.3 embeds the NPC completion of `B̃`, which
is `B̃` itself when `B` is NPC):

- a *C-typing* `τ`, sending each edge to the generator of its hyperplane, exists because the
  1-skeleton is bipartite, and its lift to universal covers gives an injective
  `τ_* : π₁(B) → W_Γ` and a `π₁(B)`-equivariant isomorphism of `B̃` onto a convex subcomplex of
  the Davis complex `Σ_Γ` (0.6, 0.8): on 1-skeleta the typing is a local
  isometry into the Cayley graph of `W_Γ`, because two simple reflections commute exactly when
  their vertices are adjacent;
- the vertex set of the image is convex in the Cayley graph of `W_Γ`, hence wall-convex
  (Conventions);
- combinatorially quasiconvex subgroups of `π₁(B)` are virtually fundamental groups of compact
  C-special complexes (HW08 Corollary 7.8). Route: the image of a quasiconvex orbit is quasiconvex
  in `Σ_Γ`; its convex hull is at bounded distance (0.6, `Σ_Γ` having
  dimension the clique number) and cocompact; its quotient maps by a local isometry to `B`, so is
  C-special (4.1).

**Checks.**

- For `B = X_Γ` of 2.2, `Γ_B` is not Γ: the hyperplanes of `X_Γ` of direction `v` are indexed by
  the values of the coordinates outside the star of `v`, so there are `2^{|V ∖ st(v)|}` of them;
  the C-typing still embeds `W'_Γ` in `W_{Γ_B}`.
- The rose with one petal is not C-special. Its parity cover, the 2-cycle, has two hyperplanes
  that do not cross, so `Γ_B` is two vertices and no edge; the C-typing embeds its universal
  cover, the line, as the Davis complex of `D_∞`, and `π₁ = ℤ` as `⟨s₁ s₂⟩`.

*Needs:* 4.1, 4.2, 4.3; 2.1; 0.5, 0.6, 0.8, 0.10.

### 4.6 Algebraic consequences

Prove:

- *for `G` special*, in particular compact special: `G` is torsion-free, residually torsion-free
  nilpotent, bi-orderable and locally indicable; in particular, if `G` is finitely generated and
  `G ≠ 1` it maps onto `ℤ` (HW08 Theorem 1.5): restrict 3.1 and 3.2 to the subgroup `G ≤ A_Γ` of
  4.3. These properties fail for virtually compact special groups (Checks);
- *for `G` compact special*: `G` embeds in `GL(n, ℤ)` for some `n` (HW08 Theorem 1.1,
  Theorem 4.4), through `G ≤ A_Γ` with Γ finite (4.4) and 3.3;
- *for `G` virtually compact special*: with a finite-index compact special `G₀ ≤ GL(n, ℤ)`, the
  induced representation embeds `G` in `GL(n [G : G₀], ℤ)` (HW08 Lemma 4.5, stated there as well
  known; `IsVirtuallyConvexInRAAG.exists_injective_toGL`); `G` is residually finite, being
  finitely generated and linear (0.9;
  `IsVirtuallyConvexInRAAG.residuallyFinite`), and virtually torsion-free, `G₀` being
  torsion-free (`IsVirtuallyConvexInRAAG.exists_finiteIndex_isMulTorsionFree`).

**Checks.**

- The Klein bottle group is virtually compact special and not bi-orderable (`b a b⁻¹ = a⁻¹`
  forbids a bi-invariant order) though left-orderable: bi-orderability does not pass to
  finite-index overgroups.
- `ZMod 2` is virtually compact special and not torsion-free.

*Needs:* 3.1, 3.2, 3.3, 4.4; 0.9.

### Examples

Graphs, Salvetti complexes, `X_Γ`, CAT(0) cube complexes, tori; the Klein-bottle square and its
torus cover; the one-square Möbius band (HW-special, not special).

### Dependencies

Layers 0–3. Layers 5–8 use 4.2 and 4.5 to pass to finite covers that are C-special with
simplicial 1-skeleton.

## Layer 5: canonical completion and retraction

### 5.1 Clean and special maps

Let `f : A → B` be a combinatorial map of cube complexes. Following HW08 Definitions 6.1 and 6.2:
`f` is *clean* at `(v; a₁, a₂)`, for distinct oriented edges `a₁, a₂` starting at `v`, if
`f(a₁)` and `f(a₂)` lie in different oriented walls of `B`, and *fully clean* if they lie in
different walls; `f` *inter-osculates* at `(v; a₁, a₂)` if `a₁, a₂` are not adjacent in the link
of `v` while the walls of `f(a₁)`, `f(a₂)` cross; `f` is *special* (*fully special*) if it is
clean (fully clean) everywhere and inter-osculates nowhere. Prove:

- `A` is clean, fully clean or HW-special exactly when its identity is clean, fully clean or
  special as a map; clean maps are immersions; the four classes of maps are closed under
  composition, and if `f` is special and `B` is HW-special so is `A` (HW08 Remark 6.4);
- a local isometry to an HW-special `B` is special, and fully special when `B` is fully clean
  (HW08 Lemma 6.3);
- *regular neighbourhoods* (HW08 Lemma 8.2, Remark 8.3, Lemma 8.4). Each hyperplane `Y → X` has a
  regular neighbourhood `N(Y)`, a cube complex with an I-bundle map to `Y` and a combinatorial map
  to `X`, unique up to isomorphism, and isomorphic to `Y × [0,1]` exactly when `Y` is two-sided.
  `Y` is clean when `N(Y) → X` is injective on the interior and on each boundary component, and
  fully clean when `N(Y) → X` is an embedding. For `X` NPC, `N(Y)` is NPC, and when `Y` is
  fully clean the map `N(Y) → X` is a local isometry.

**Checks.**

- `S_Γ` is clean and not fully clean once Γ has a vertex: every hyperplane indirectly
  self-osculates (0.4). So canonical completion
  is never applied to `S_Γ` itself, and the finite covers of 4.2 are needed.
- `X_Γ` of 2.2 is fully clean.

*Needs:* 4.1, 4.2; 0.2, 0.3, 0.4.

### 5.2 The canonical completion

Prove (HW08 Proposition 6.5, Remark 6.6(1), Corollary 6.7):

- *square complexes.* Let `A`, `B` be square complexes with simplicial 1-skeleta and `f : A → B`
  fully special. For an edge `b` of `B` and a vertex `v` of `A`, let `b · v` be the other end of
  the unique edge at `v` mapped to an edge parallel to `b`, or `v` if there is none (full
  cleanliness). Build `C(A, B)` on the vertex set `A⁰ × B⁰`: an edge `{(v, x), (b · v, y)}` for
  each edge `b = {x, y}` of `B` (*horizontal* if `b · v = v`, *diagonal* otherwise), and a square
  for each lift of the boundary of a square of `B`. The lifts are closed: for a square of `B`
  with sides `b₁, …, b₄`, `b₄ · (b₃ · (b₂ · (b₁ · v))) = v`, by the case analysis of HW08
  Proposition 6.5, which uses that `f` is clean and does not inter-osculate. Then the second
  projection `p : C(A, B) → B` is a covering of degree `|A⁰|`, `v ↦ (v, f v)` extends to an
  injection `j : A → C(A, B)` with `p j = f`, and the first projection extends to a cellular
  retraction `r : C(A, B) → A`, `r j = 1`; distinct walls of `j(A)` lie in distinct walls of
  `C(A, B)`, and walls of `j(A)` that do not cross remain disjoint. The maps `v ↦ b · v` are
  involutions, constant on parallel `b`, so they define an action of the free product of copies of
  `ZMod 2` indexed by the walls of `B` on `A⁰`; the closed-lift property says that it factors
  through the right-angled Coxeter group of the crossing graph of the walls of `B`;
- *cube complexes.* Let `B` be NPC, special and fully clean with simplicial 1-skeleton, and
  `f : A → B` a local isometry. Then there are a covering `p : C(A, B) → B`, of finite degree when
  `A` is finite, an embedding `j : A → C(A, B)` with `p j = f`, and a cellular map
  `r : C(A, B) → A` with `r j = 1`: apply the square-complex case to 2-skeleta (5.1 makes `f`
  fully special), let `C(A, B)` be the covering of `B` whose 2-skeleton is `C(A², B²)` (coverings
  of `B` and of its 2-skeleton correspond), extend `j` by the extension over cubes of 4.3, and
  extend `r` cube by cube. The retraction `r` is cellular and not combinatorial: on a cube it is a
  projection onto a face followed by a combinatorial map.

**Checks.**

- `A` a vertex of `B`: `C(A, B) = B`, `j` the inclusion of the vertex and `r` the constant map.
- `A = B` and `f` the identity: `b · v ≠ v` exactly for the vertices `v` of edges parallel to
  `b` (in a simplicial path `b₁ b₂ b₃` the far end of `b₃` is fixed by `b₁`); `C(A, B)` has `|B⁰|`
  sheets, among them the diagonal copy `j(B)`.
- The simplicial 1-skeleton hypothesis cannot be dropped for the construction as stated: on a
  2-cycle `B` (a double edge) the edges of `B` are not determined by their ends. HW08 Remark 6.8
  removes it by passing to a finite cover (4.2).

*Needs:* 5.1, 4.2, 4.3; 0.2.

### 5.3 Retractions of fundamental groups

Prove (HW08 proof of Theorem 7.3): in the situation of 5.2 with `A`, `B` compact connected,
`p_*` identifies `π₁(C(A, B))` (of the component containing `j(A)`) with a finite-index subgroup
`G'` of `G = π₁(B)`, and `j_* r_*` is a retraction of `G'` onto `f_*(π₁ A)`. So `f_*(π₁ A)` is a
virtual retract of `G`, and it is separable when `G` is residually finite
(0.9).

**Checks.**

- `B` a graph and `A → B` an immersion of finite graphs: this is Stallings's completion of an
  immersion to a covering, and the retraction proves M. Hall's theorem that finitely generated
  subgroups of free groups are virtual retracts.

*Needs:* 5.2; 0.6, 0.9.

### Examples

Stallings's completion for graphs; hyperplane carriers in `X_Γ`; vertices and identity maps.

### Dependencies

Layer 4, 0.2, 0.6 and 0.9. Layer 6 applies 5.2 to hyperplane carriers and
compact cores, Layer 7 to separability criteria.

## Layer 6: separability

### 6.1 Convex subgroups and standard double cosets

Let `X` be a compact connected special cube complex, `G = π₁(X)`, and `H ≤ G` acting cocompactly
on a nonempty convex subcomplex `C ⊆ X̃`. Prove:

- `H` is separable in `G`, and there is a finite-index `G' ≤ G` such that `H ∩ G'` is a virtual
  retract of `G`; when `X` is C-special one can take `G' = G`. Route (proved here; the
  ingredients are HW08 Lemma 4.3, Lemma 7.7 and Haglund's separation theorem):
  - take the finite C-special cover `X'` of 4.2, with group `G'`, and a C-typing
    `τ` of `X'`, with `Γ = Γ_{X'}` finite (4.5). `H ∩ G'` has finite index in `H`, so acts
    cocompactly on `C`;
  - choose a vertex `x₀ ∈ C`; iterated cubical neighbourhoods of `C` (HW08 Lemma 13.15, 0.6:
    the cubical neighbourhood of a convex subcomplex is convex, and its vertices lie within
    distance `dim X̃` of the original ones) give a convex `H ∩ G'`-invariant subcomplex
    `C' ⊇ C ∪ (H ∩ G') x̃` with `x̃` the base vertex, cocompact because `X̃` is locally finite;
  - the image `E` of the vertices of `C'` in `W_Γ` is convex, hence wall-convex (4.5), contains
    `1`, is invariant under `τ_*(H ∩ G')` and finite modulo it. By 0.10, `τ_*(H ∩ G')` is a
    virtual retract of `W_Γ`; virtual retracts restrict to intermediate subgroups (0.9), so
    `H ∩ G'` is a virtual retract of `G'`, hence of `G`;
  - `G` is residually finite (4.6), so `H ∩ G'` is separable (0.9), and `H`, a finite union of its
    cosets, is separable;
- in group form: a convex subgroup `H ≤ A_Γ`, Γ finite, is separable, and `H ∩ G'` is a virtual
  retract of `A_Γ` for a finite-index `G' ≤ A_Γ`
  (`IsConvexSubgroup.isSeparable_and_exists_isVirtualRetract`); `A_Γ` itself is the case `X = S_Γ`;
- *standard double cosets* (HW08 Lemma 9.2, Lemma 9.3, Corollary 9.4). In a residually finite group,
  the image of a retraction `ρ` is separable (`{g | ρ(g)⁻¹ g = 1}` is closed); if moreover `K` is
  separable and `ρ(K) ⊆ K`, the double coset `ρ(G) K` is separable. Route: the double `D = G ∗_K G`
  is residually finite, because a nontrivial reduced word maps to a nontrivial reduced word in the
  double `(G/N) ∗_{KN/N} (G/N)` of a finite quotient chosen by separability of `K`, and doubles of
  finite groups are residually finite (0.9); `ρ` doubles
  to a retraction of `D` onto `⟨ρ(G), ρ̄(G)⟩`, closed by the first item; and `K ρ(G)` is the
  preimage of that subgroup under the continuous map `g ↦ g⁻¹ ḡ` (Niblo's criterion, as in HW08
  Lemma 9.3), so it is closed, and so is its image `ρ(G) K` under inversion, a homeomorphism. Hence
  for every graph Γ and `T, U ⊆ V`, `A_T A_U` is separable in `A_Γ`
  (`isSeparable_closure_image_of_mul_closure_image_of`), and likewise in `W_Γ`.

**Checks.**

- `X` the one-square torus and `H = ⟨a⟩`: `H` is a retract of `ℤ²`.
- For standard subgroups the hypothesis `ρ(K) ⊆ K` holds: `ρ_T(A_U) = A_{T ∩ U} ⊆ A_U`.
- In `F₂ × F₂ = A_Γ` for the 4-cycle, the diagonal `{(w, w)}` is separable (`F₂` is residually
  finite, so the diagonal is closed) but not convex: the hull of `{(1, 1), (w, w)}` contains
  `(w, 1)`, at distance `|w|` from the diagonal. Separability does not need convexity.

*Needs:* 1.4, 4.2, 4.4, 4.5, 4.6; 0.5, 0.6, 0.8, 0.9, 0.10.

### 6.2 Quasiconvex subgroups

Prove:

- *hyperbolic case* (HW08 Theorem 1.3, Theorem 7.3, Corollary 7.4, Lemma 7.5; AGM Theorem 3.28).
  Let `B` be a compact cube complex with `π₁ B` hyperbolic and `B` virtually special. Then every
  quasiconvex subgroup of `π₁ B` is separable. Route: pass to a finite cover that is special,
  C-special and has simplicial 1-skeleton (4.2); a quasiconvex `H` acts cocompactly on a convex
  subcomplex (0.8), so `H` is `f_*(π₁ A)` for a local isometry from a
  compact `A`; 5.3 makes it a virtual retract, hence separable; finally HW08 Lemma 7.5: if every
  quasiconvex subgroup of a finite-index `Γ₀ ≤ Γ` is separable in `Γ₀`, then every quasiconvex
  `H ≤ Γ` is separable in `Γ`, by separating within `Γ₀ ∩` conjugates of a separating subgroup
  over the finitely many cosets of `H ∩ Γ₀` (proved there);
- *as a property of groups.* If `G` is hyperbolic and virtually compact special then every
  quasiconvex subgroup of `G` is separable (`IsVirtuallyConvexInRAAG.isSeparable_of_isQuasiconvex`),
  and its intersection with a suitable finite-index subgroup is a virtual retract: apply the first
  item to a compact special `B` with `π₁ B` of finite index in `G` (quasiconvexity passes to
  finite-index subgroups, 0.7);
- *without hyperbolicity* (HW08 Corollary 7.9). For `X` compact connected virtually special, every
  combinatorially quasiconvex subgroup of `π₁ X` is separable: by 4.5 its image in `W_Γ` is
  combinatorially quasiconvex, its hull is at bounded distance and cocompact
  (0.6), so it is separable by 0.10 and 0.9. HW08 cites Haglund's theorem for this step; the
  bounded hull lemma of 0.6 is its convex hull lemma. This applies when `X` is
  C-special; the general case reduces to it by the combinatorial analogue of HW08 Lemma 7.5, proved
  here: let `X'` be a finite C-special cover (4.2) with group `Γ₀ ≤ Γ = π₁ X` of finite index, and
  `H ≤ Γ` combinatorially quasiconvex, with `H ṽ` `R`-quasiconvex in `X̃`. Write
  `H = ⋃ⱼ (H ∩ Γ₀) hⱼ` with finitely many `hⱼ` and `D = maxⱼ d(ṽ, hⱼ ṽ)`. A geodesic between two
  points of `(H ∩ Γ₀) ṽ ⊆ H ṽ` stays within `R` of `H ṽ`, and every `h hⱼ ṽ` with `h ∈ H ∩ Γ₀` is
  within `D` of `h ṽ`; so `H ∩ Γ₀` is `(R + D)`-quasiconvex in `π₁ X'`, hence separable in `Γ₀`,
  hence in `Γ` (0.9), and `H`, a finite union of cosets
  of `H ∩ Γ₀`, is separable.

**Checks.**

- Without hyperbolicity quasiconvexity depends on the generating family: `⟨ab⟩ ≤ ℤ²` is not
  quasiconvex for the family `a, b` (the geodesic word `aⁿbⁿ` passes through `aⁿ`, at distance `n`
  from `⟨ab⟩`) and is quasiconvex for `a, b, ab`. This is why the statement without hyperbolicity
  uses combinatorial quasiconvexity for the cube complex.
- `F₂ × F₂` is compact special and not hyperbolic, and it has finitely generated subgroups that
  are not separable (Mihailova's subgroups have unsolvable membership problem, while a separable
  finitely generated subgroup of a finitely presented group has solvable membership problem); so
  some quasiconvexity hypothesis is needed.

*Needs:* 4.2, 4.5, 5.3, 6.1; 0.6, 0.7, 0.8, 0.9, 0.10.

### 6.3 Hyperplane subgroups and hyperplane double cosets

For a simple cube complex `X`, an oriented edge `a` at a vertex `v` and its hyperplane `H_a`, the
*hyperplane subgroup* `K_{v,a}` is the image in `π₁(X, v)` of `π₁` of the regular neighbourhood
`N(H_a)`, and for a second edge `b` at `v` spanning a square with `a`, `K_{v,a} K_{v,b}` is a
*hyperplane double coset* (HW08 Definitions 8.7, 9.5). Prove (HW08 Lemma 9.6, Proposition 9.7):

- if `X` is compact, connected, NPC and virtually special, there is a finite fully clean based
  cover `(X', v')` with a cellular retraction `r : X' → N(H_{a'})` that maps `N(H_{b'})` into
  itself, and `N(H_{a'}) ∩ N(H_{b'})` is connected. Route: a finite fully special cover with
  simplicial 1-skeleton (4.2, `π₁ X` being residually finite by 4.6), where `N(H_a)` embeds by a
  local isometry (5.1), then 5.2;
- in `π₁` of a compact connected NPC virtually special cube complex, every hyperplane subgroup and
  every hyperplane double coset is separable: `r_*` is a retraction onto the hyperplane subgroup
  preserving the other, and 6.1's double coset criterion applies.

**Checks.**

- In `ℤ² = π₁` of the one-square torus, the hyperplane subgroups are `⟨a⟩` and `⟨b⟩`, and the
  hyperplane double coset `⟨a⟩⟨b⟩` is all of `ℤ²`.

*Needs:* 4.2, 4.6, 5.1, 5.2, 6.1.

### 6.4 Largeness

Prove: a hyperbolic virtually compact special group that is not virtually cyclic is large
(`IsVirtuallyConvexInRAAG.isLarge`; Agol, *The virtual Haken conjecture*, Corollary 1.2 states it
for groups acting properly and cocompactly on CAT(0) cube complexes). Route (proved here): a
finite-index `G₀` is compact special, by the definition of virtually compact special, and
non-elementary; it contains a quasiconvex free subgroup `F` of rank two (0.7); by 6.2 some
finite-index `F' ≤ F` is a retract of a finite-index `K ≤ G₀`; `F'` is free of rank at least two
(Nielsen–Schreier, rank `1 + [F : F'] ≥ 2`), so `K` maps onto `FreeGroup (Fin 2)`.

**Checks.**

- `ℤ` and finite groups are hyperbolic, virtually compact special and not large: the
  non-elementary hypothesis is needed.
- `F₂ × F₂` is compact special and large, though not hyperbolic: largeness holds more generally,
  but this roadmap proves it only in the hyperbolic case.

*Needs:* 6.2; 0.4, 0.7;
Mathlib `FreeGroup`, `Group.IsVirtuallyCyclic`, `Subgroup.index`.

### 6.5 Graph products of finite groups

Let Γ be finite and every `G_v` finite and nontrivial, with graph product `G = G_Γ` (2.3). The
*Davis realization* `D` is the cube complex whose vertices are the cosets `g G_T` for cliques `T`
(the empty clique included, with `G_∅ = 1`), and whose cubes are the intervals
`[g G_T, g G_{T ∪ S}] = {g G_{T ∪ S'} | S' ⊆ S}` for cliques `T ∪ S` with `S ∩ T = ∅`, a cube of
dimension `|S|`; the edge `g G_T ⊂ g G_{T ∪ {v}}` has *label* `v`. `G` acts by left
multiplication, with the stabilizer of `g G_T` equal to `g G_T g⁻¹` (finite) and finitely many
orbits of cubes; it is Hag08's right-angled building of §§1.6 and 4.4, the universal cover of
`□_Γ(T_v, Ω_v)`. Hag08's *Cayley graph* `C` of `G` has vertex set `G ⊔ {g G_v}` and an edge from
`g` to `g G_v`; a subgroup is *word-quasiconvex* if it is quasiconvex in `C`, which is the
subgraph of the 1-skeleton of `D` on the vertices `g G_∅` and `g G_v`. Between elements of `G` the
distance in `C` is twice the word length for the family of all elements of the `G_v`, and the
geodesics of `C` between them are the geodesic words of that family, so a subgroup is
word-quasiconvex exactly when it is quasiconvex for that family (`IsQuasiconvex`, Conventions). A
trivial `G_v` can be deleted from Γ without changing `G` (2.3, universal property) or that word
length, so the second and third items below hold for every family of finite groups. Prove (Hag08
Theorem B through Lemma 4.23, Corollary 4.24 and Lemma 4.25):

- *`D` is CAT(0).* Simple connectivity: every vertex is joined to a vertex `g G_∅` inside a cube.
  An edge path through such vertices, passing through vertices `g G_{v}` between them, reads a
  word in the elements of the `G_v`. A step `g → g a → g a b` with `a, b ∈ G_v` is homotopic to
  `g → g (a b)` inside the cone on `g G_v`, and a commutation `[a, b]` with `a ∈ G_v`, `b ∈ G_w`,
  `v`, `w` adjacent, bounds inside the square `[g G_∅, g G_{{v, w}}]` and its translates; these
  are the relations of the presentation of 2.3, so every loop is nullhomotopic. Nonpositive
  curvature: the link of `g G_T` is the join of, for each `v ∈ T`, the discrete set of the
  `|G_v|` edges down to the vertices `g a G_{T ∖ {v}}`, `a ∈ G_v` (any choice of one such edge
  for each `v` in a subset of `T` spans a cube, through the bottom vertex `g Π a_v G_{T'}`), with
  the flag complex of the cliques `S` disjoint from `T` with `T ∪ S` a clique; a join of flag
  complexes and discrete sets is flag (0.2);
- *`G` is virtually compact special* (`isVirtuallyConvexInRAAG_graphProduct`). The kernel `K` of
  `G → Π v, G_v` (2.3, universal property) has finite index and meets every `g G_T g⁻¹` trivially
  (2.3: `G_T → Π_{v ∈ T} G_v` is injective), so acts freely on `D` (an element preserving a cube
  fixes its least vertex), and `X = K \ D` is a compact NPC cube complex with `π₁ X = K`
  (0.8). It is special. Hyperplanes have well-defined labels, since opposite
  edges of a square have the same label, and `K` preserves labels. No self-intersection: crossing
  hyperplanes have distinct labels. Two-sided: orient each edge from `g G_T` to `g G_{T ∪ {v}}`;
  parallel edges get parallel orientations and `K` preserves them. No self-osculation: a hyperplane
  `H` of label `v` determines `φ_v(H) ∈ G_v`, the `v`-coordinate of the image in `Π v, G_v` of the
  lower vertex of any of its edges, which is constant across squares and preserved by `K`; at a
  vertex `g G_T` there is at most one upward `v`-edge, an upward and a downward `v`-edge cannot both
  occur, and the downward `v`-edges have pairwise distinct values of `φ_v`. No inter-osculation: two
  edges at a vertex whose labels are adjacent in Γ span a square (check the three cases up–up,
  down–down and up–down from the definition), while hyperplanes that cross somewhere have adjacent
  labels. Hag08 Lemma 4.23 and Corollary 4.24 state the same in the form that `K`, acting on `D`, is
  convex cocompact in a right-angled Coxeter group; `X` is moreover C-special, its 1-skeleton being
  bipartite by the parity of `|T|`;
- *word-quasiconvex subgroups are separable* (Hag08 Theorem B;
  `isSeparable_of_isQuasiconvex_graphProduct`). Let `H ≤ G` be word-quasiconvex. Then `H ∩ K` is
  word-quasiconvex (it has finite index in `H`) and combinatorially quasiconvex for the action on
  `D` (Hag08 Lemma 4.25). Route: an edge path `e₁ ⋯ e_n` of `D` between vertices `g G_∅` is
  homotoped, with fixed ends and the same length, into `C` within distance `dim D + 1`: if the
  labels of `e₁, …, e_d` are distinct and that of `e_{d+1}` repeats the label of `e_m`, these labels
  form a clique (the vertices `p_k` have type `{label e₁, …, label e_k}`), so `d ≤ dim D`, and the
  first `d + 1` edges lie in a `d`-cube, possibly subdivided in one direction, inside which they are
  replaced by a path of the same length starting with the two edges labelled as `e_m` and passing
  through `C`; iterate on the rest. So geodesics of `D` between points of the orbit `(H ∩ K) G_∅` of
  the vertex `G_∅` lie near geodesics of `C`, hence near that orbit. By 6.2 (third item, C-special
  case, applied to `X`) `H ∩ K` is separable in `K`, hence in `G`
  (0.9), and `H`, a finite union of cosets of `H ∩ K`, is
  separable.

The Hag08 result used by AGM (Lemma 5.13 and the proof of Theorem 6.2) is not this section's: it is
Hag08 Theorem H (= Theorem 2.28), the bounded convex hull of a combinatorially quasiconvex
subcomplex, with Definition 2.24, used here in the forms stated in 0.6 and 0.8.

**Checks.**

- All `G_v = ZMod 2`: `G = W_Γ`, `D` is the cubical subdivision of `Σ_Γ` (the vertex `g W_T` is
  the centre of the cube `g W_T` of `Σ_Γ`), and `K = W'_Γ`, with `X` the subdivision of `X_Γ`
  of 2.2.
- Γ one vertex, `G_v = ZMod 3`: `D` is the cone on three points, a tripod; `K = 1` and `X = D`.
- Γ two vertices and no edge, `G_v = ZMod 3`: `G = ZMod 3 ∗ ZMod 3`, `D` is the trivalent tree
  with every edge subdivided, and `K` is free of rank 4 (index 9, Euler characteristic
  `9 · (1/3 + 1/3 − 1) = −3`).

*Needs:* 2.3, 4.3, 4.4, 6.2; 0.2, 0.3, 0.4, 0.6, 0.8, 0.9; CoarseGeometryOfGroupsDictionary §4.2.

### Examples

Free factors and standard subgroups as retracts; cyclic subgroups of hyperbolic special groups;
hyperplane subgroups of surface groups; `ZMod 3 ∗ ZMod 3` and its Davis realization.

### Dependencies

Layers 0, 2, 4 and 5, and CoarseGeometryOfGroupsDictionary §4.2.

## Layer 7: the converse criteria

### 7.1 Self-interaction radius

Prove (HW08 Lemma 8.1, Definition 8.5, Remark 8.6, Lemma 8.8, Corollary 8.9):

- *Scott's lemma.* For a based covering `X̂ → X` with `π₁ X̂` separable in `π₁ X`, every compact
  subset of `X̂` embeds in some finite intermediate cover (0.9);
- the *self-interaction radius* `r_H` of a hyperplane `H` of an NPC complex `X` is the least
  combinatorial distance in `X̃` between the regular neighbourhoods of two distinct lifts of `H`;
  `r_H = 0` if and only if `H` self-intersects or self-osculates, and `r_H` does not decrease
  under coverings;
- if `X` is compact NPC and `π₁(H)` is separable, then for every `n` there is a finite cover in
  which every hyperplane over `H` has radius greater than `n`. Route: the elements `γ ∉ Λ` with
  `d(N(H̃), γ N(H̃)) ≤ n`, for `Λ` the stabilizer of `N(H̃)`, form finitely many double cosets
  `Λ bᵢ Λ`, by cocompactness of `Λ` on `N(H̃)`; separability of `Λ` gives a finite-index `Γ'`
  containing `Λ` and no `bᵢ`, so meeting no `Λ bᵢ Λ`, and the cover sought is that of its normal
  core `N`: the lifts of the hyperplanes over `H` are the `g H̃`, the elements to avoid for `g H̃`
  are those of the `g Λ bᵢ Λ g⁻¹`, and `N ∩ g Λ bᵢ Λ g⁻¹ = g (N ∩ Λ bᵢ Λ) g⁻¹` is empty (HW08
  passes to a regular cover in the same way, with its Remark 8.6 (2));
- hence if every hyperplane subgroup of a compact NPC `X` is separable, `X` has a finite cover
  that is fully clean.

**Checks.**

- The one-square torus: each hyperplane indirectly self-osculates, so has radius `0`; in the
  `2 × 2` grid torus, a finite cover, the lifts of a hyperplane to the square tiling are the lines
  `x = 1/2 + 2k`, whose carriers `[2k, 2k + 1] × ℝ` are at distance `1`: radius `1`.

*Needs:* 5.1, 4.2; 0.6, 0.8, 0.9.

### 7.2 Hyperbolic groups with separable quasiconvex subgroups

Prove (HW08 Theorem 8.13 with Lemmas 8.10–8.12 and Appendix Lemmas 13.11–13.17; HW08 Theorem
1.4): let `X` be a compact connected NPC cube complex with `π₁ X` hyperbolic and every
quasiconvex subgroup separable. Then `X` is virtually special. Route (HW08):

- by 7.1 (hyperplane subgroups are quasiconvex, 0.8) pass to a fully clean
  finite cover;
- for intersecting hyperplanes `Y₁, Y₂` dual to adjacent edges `a, b` at `x`, Lemma 8.11 gives a
  finite cover in which `A = ⟨K_{x,a}, K_{x,b}⟩` is quasiconvex and the hyperplanes over `a`, `b`
  do not inter-osculate in the cover for `A`; its proof is a ping-pong in the CAT(0) cube complex
  using the projections and neighbourhood lemmas of HW08 Appendix 13
  (0.5 and 0.6 state them) and Lemma 8.12;
- separability of `A` and Scott's lemma (7.1) embed the union of the two carriers in a finite
  cover, where the two hyperplanes do not osculate; a common finite regular cover over all
  pairs is clean with no inter-osculation (4.1), so HW-special, and 4.2 makes it special.

**Checks.**

- The conclusion is virtual: the one-square Möbius band has hyperbolic `π₁ = ℤ`, all of whose
  subgroups are separable, and is not special (its core hyperplane is one-sided); its two-sheeted
  cover, an annulus of two squares, is special.
- `X` the closed orientable surface of genus `g ≥ 2` cut into squares by joining the centre of the
  standard `4g`-gon to the midpoints of its sides, with vertex links cycles of lengths `4g`, `4` and
  `4g`, so NPC: its group is virtually compact special (8.3, second item, with 2.2 and 4.1), so its
  quasiconvex subgroups are separable (6.2), and 7.2 makes `X` virtually special.

*Needs:* 7.1, 4.1, 4.2; 0.5, 0.6, 0.7, 0.8.

### 7.3 The double coset criterion

Prove (HW08 Definitions 9.8, 9.11, Remark 9.10, Lemmas 9.9, 9.12, 9.14–9.17, Theorem 9.19,
Corollary 9.20): let `G` act cocompactly on a locally finite CAT(0) cube complex `X̃`. The
following are equivalent:

- a finite-index subgroup of `G` acts specially, that is cleanly (a translate of a hyperplane or
  of a boundary component of its regular neighbourhood that meets it is the same hyperplane) and
  nicely (translates of regular neighbourhoods of crossing hyperplanes meet only when the
  hyperplanes cross);
- every hyperplane stabilizer `G_Y` is separable, and every double coset `G_Y G_W` of crossing
  hyperplanes is separable;
- every hyperplane stabilizer is separable, and every set `{g | g W ∩ Y ≠ ∅}` for crossing `Y`,
  `W` is separable.

For `G = π₁ X` acting on `X̃` freely, acting specially is the same as `X` being HW-special
(Lemma 9.12), so a compact connected NPC `X` is virtually special if and only if its hyperplane
subgroups and hyperplane double cosets are separable (Corollary 9.20, with 4.2 for special).
Route: 6.3 for the first implication after Lemma 9.16 (a clean cocompact action is virtually
free, through the dual trees of the orbits of hyperplanes) and Lemma 9.17 (separability passes to
finite-index overgroups); the bad sets `{g | g N_Y ∩ N_Y ≠ ∅} ∖ G_Y` are finite unions of double
cosets `G_Y bᵢ G_Y`, avoided by a finite-index subgroup containing `G_Y` (Lemmas 9.14, 9.15).

**Checks.**

- `G = ℤ²` on the square tiling: hyperplane stabilizers are the cyclic factors and the double
  cosets are `ℤ²`; the action is already special.

*Needs:* 6.3, 7.1, 4.2; 0.5, 0.8, 0.9.

### 7.4 Virtual specialness as a property of hyperbolic groups

Prove (AGM Remark 2.2, from HW08 Theorems 1.3 and 1.4): let `G` be hyperbolic, acting properly and
cocompactly by a cubical action on a CAT(0) cube complex `X̃`. Then `G` is virtually compact special
if and only if every quasiconvex subgroup of `G` is separable
(`isVirtuallyConvexInRAAG_iff_forall_isSeparable`). Route (proved here for groups with torsion,
which AGM do not address):

- "only if" is 6.2, which needs no action;
- "if": `{1}` is quasiconvex, so `G` is residually finite; `G` has finitely many conjugacy classes
  of finite subgroups (0.7), so a finite-index normal `G₀` avoids every
  nontrivial element of finite order. `G₀` acts freely on `X̃` (cube stabilizers are finite,
  0.8, and `G₀` is torsion-free), so `X = X̃ / G₀` is compact NPC with `π₁ = G₀` (0.8);
  quasiconvex subgroups of `G₀` are quasiconvex in `G` and separable in `G₀` (0.7, 0.9); 7.2 makes
  `X`
  virtually special, and a finite special cover is compact.

So virtual compact specialness of a hyperbolic cubulated group does not depend on the cube
complex.

**Checks.**

- With torsion: `ZMod 2` acts properly and cocompactly on a point, and the route passes to the
  trivial subgroup, compact special as `π₁` of a point.
- `ℤ` acting on the line: every subgroup is separable, and `ℤ` is compact special (the circle).

*Needs:* 6.2, 7.2; 0.7, 0.8, 0.9.

### 7.5 Products of two quasiconvex subgroups

Prove (Minasyan 2006, Corollary 2.7, with Lemmas 2.3, 2.5 and 2.6): let `G` be hyperbolic with every
quasiconvex subgroup separable, and `A`, `B ≤ G` quasiconvex. Then `A B` is separable
(`isSeparable_mul_of_isQuasiconvex`). Distances, geodesics and Gromov products are those of the
Cayley realization `X_P` of a finite generating family (0.7),
`δ`-hyperbolic, with `A`, `B` `ε`-quasiconvex. Route:

- *bounded corners* (Lemma 2.3). There is `C₀` such that `(a⁻¹ | b)_1 ≤ C₀` for `b ∈ B` and every
  `a ∈ A` of minimal length in `a (A ∩ B)`. Fix, for each `g` of the finite set
  `Θ = {g ∈ A B | |g| ≤ 2ε + δ}`, a pair `(x, y) ∈ A × B` with `g = x⁻¹ y`, and let `C₀` exceed
  `ε` plus the lengths of these `x`. If `(a⁻¹ | b)_1 > C₀`, take `a₁ ∈ A` and `b₁ ∈ B` within `ε` of
  the internal points of the triangle `1, a⁻¹, b` on `[1, a⁻¹]` and `[1, b]`; then
  `a₁⁻¹ b₁ ∈ Θ`, say `x⁻¹ y`, so `a₁ x⁻¹ ∈ A ∩ B` and `a a₁ x⁻¹` is shorter than `a`;
- *no short new elements* (Lemma 2.5). For every `N` there is `N₁` such that if `A' ≤ A` and
  `B' ≤ B` satisfy `A' ∩ B' = A ∩ B` and every element of `A' ∪ B'` of length at most `N₁` lies
  in `A ∩ B`, then every element of `A ⟨A', B'⟩ B` of length at most `N` lies in `A B`. Write
  `g ∈ A ⟨A', B'⟩ B ∖ A B` as `x₀ y₁ x₁ ⋯ x_l y_{l+1}` with `x₀ ∈ A`, `y_{l+1} ∈ B`,
  `xᵢ ∈ A' ∖ (A ∩ B)`, `yᵢ ∈ B' ∖ (A ∩ B)` shortest in their cosets modulo `A ∩ B`, and `l ≥ 1`
  minimal. The concatenation of geodesics for these letters has middle pieces longer than `N₁`
  and Gromov products at most `C₀` at the corners, so it is a global quasi-geodesic with
  constants depending only on `δ` and `C₀` (the broken lines of 0.7, Minasyan's Lemma 2.4, with `C₀`
  taken at least `14δ`), and `|g| > N` once `N₁` is large;
- *Gitik's combination* (Lemma 2.6, Gitik's theorem in the form Minasyan derives from the
  previous item). There is `C₂(δ, ε, A, B)` such that for all quasiconvex `A' ≤ A`, `B' ≤ B` with
  `A' ∩ B' = A ∩ B` whose elements of length below `C₂` lie in `A ∩ B`, `⟨A', B'⟩` is
  quasiconvex. Every `h ∈ ⟨A', B'⟩` has a presentation as in the previous item, with middle
  letters longer than `C₂`; its broken line is a `(λ, c)`-quasi-geodesic with constants depending
  only on `δ` and `C₀`, hence only on `A` and `B`; each piece lies near a coset of `A'` or `B'`,
  which are quasiconvex; so the geodesic from `1` to `h` stays near `⟨A', B'⟩` (Morse lemma,
  0.7). The constant `C₂` is fixed before `A'` and `B'`, so the choice of `L` below is not
  circular;
- *conclusion.* Let `g ∉ A B` and `N = |g|`. `A ∩ B` is quasiconvex (0.7)
  and so separable, and a finite-index `L ≤ G` containing `A ∩ B` avoids the finitely many
  elements of `(A ∪ B) ∖ (A ∩ B)` of length at most `max(N₁, C₂)`. Put `A' = A ∩ L` and
  `B' = B ∩ L`, of finite index in `A` and `B`, with `A' ∩ B' = A ∩ B`. Then `M = ⟨A', B'⟩` is
  quasiconvex, hence separable, `A B ⊆ A M B`, which is a finite union of translates `aᵢ M bⱼ`
  and so separable (0.9), and `g ∉ A M B` by the
  second item.

Consequently, if `X` is compact connected NPC with `π₁ X` hyperbolic and every quasiconvex
subgroup of `π₁ X` separable, its hyperplane subgroups are quasiconvex (they act cocompactly on
carriers, which are convex, 0.6, and convex subcomplexes are isometrically
embedded in the 1-skeleton) and its hyperplane double cosets are separable, so 7.3 makes `X`
virtually special: a second route to the theorem of 7.2 through the double coset criterion.

**Checks.**

- `G = ℤ` with generator `1`, `A = 2ℤ`, `B = 3ℤ`, `A ∩ B = 6ℤ`: the hypothesis of the second item
  excludes `A' = A` as soon as `N₁ ≥ 2`, since `2 ∈ A ∖ (A ∩ B)` has length 2, and admits
  `A' = B' = 6ℤ` for every `N₁`. Here `A B = ℤ`, so the conclusion of the second item holds for
  every `N`; the next Check is one in which it has content.
- `G = F₂`, `A = ⟨a⟩`, `B = ⟨b⟩`: `A ∩ B = 1`, `A' = ⟨aᵏ⟩`, `B' = ⟨bᵏ⟩` for large `k`, and
  `M = ⟨aᵏ, bᵏ⟩` is free on its generators; for `g = b a`, of length 2, `g ∉ A M B` once `k ≥ 2`.
- The hypothesis on all quasiconvex subgroups is used for `M`, which is a new quasiconvex
  subgroup, not only for `A` and `B`.

*Needs:* 7.3; 0.6, 0.7, 0.9.

### Examples

Surface groups; free groups; the one-square Möbius band and the Klein-bottle square.

### Dependencies

Layers 0 and 4–6.

## Layer 8: RFRS

### 8.1 RFRS groups

Prove (Agol 2008, remarks after Definition 2.1 and proof of Corollary 2.3, and proved here):

- an RFRS group is torsion-free (`IsRFRS.isMulTorsionFree`): if `g ≠ 1` has finite order and
  `g ∈ Gᵢ ∖ Gᵢ₊₁`, then `g^{ord g} = 1 ∈ [Gᵢ, Gᵢ]`, so `g ∈ (Gᵢ)_r^{(1)} ≤ Gᵢ₊₁`;
- subgroups of RFRS groups are RFRS (`IsRFRS.subgroup`), with the sequence `H ∩ Gᵢ`, since
  `K ≤ L` implies `K_r^{(1)} ≤ L_r^{(1)}`;
- *the cofinal criterion* (`isRFRS_of_antitone`). If `G = G₀ ≥ G₁ ≥ ⋯` are of finite index, not
  necessarily normal, with `⋂ Gᵢ = 1` and `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁`, then `G` is RFRS, with the normal
  cores: `g (Gᵢ)_r^{(1)} g⁻¹ = (g Gᵢ g⁻¹)_r^{(1)}`, so `Core(Gᵢ)_r^{(1)} ≤ Core(Gᵢ₊₁)`;
- finite direct products of RFRS groups are RFRS (`Gᵢ × Hᵢ`; `IsRFRS.prod`); `ℤ` is RFRS (`2^i ℤ`);
  the free group on a finite set is RFRS (`isRFRS_freeGroup`), with `Gᵢ₊₁ = Gᵢ² [Gᵢ, Gᵢ]`: `Gᵢ` is
  free, so `(Gᵢ)_r^{(1)} = [Gᵢ, Gᵢ]`; each `Gᵢ₊₁` is characteristic in `Gᵢ`, hence normal in `G`,
  and of finite index (`Gᵢ` is finitely generated by Schreier); and `⋂ Gᵢ = 1` because a free group
  is residually a finite 2-group (Tau Ceti `FreeGroup.exists_normal_isPGroup_quotient_notMem`) and
  the image of `Gᵢ` in a finite 2-group `P` lies in the `i`-th term of the series
  `Pᵢ₊₁ = Pᵢ² [Pᵢ, Pᵢ]`, which reaches `1` because `Pᵢ₊₁` is the Frattini subgroup of `Pᵢ`, proper
  when `Pᵢ ≠ 1`;
- *free products* (Agol 2008, proof of Corollary 2.3). If `G` and `H` are RFRS so is `G ∗ H`
  (`IsRFRS.coprod`).
  Route: let `T` be the Bass–Serre tree of `G ∗ H` (vertices the cosets `c G` and `c H`, edges
  the elements, with trivial edge stabilizers). Put `GH₀ = G ∗ H` and define `GHᵢ₊₁ ≤ GHᵢ`
  recursively, keeping the invariant that `GHᵢ` has finite index and that its stabilizer of each
  vertex `c G` is `c Gᵢ c⁻¹`, and of `c H` is `c Hᵢ c⁻¹`. By the Kurosh subgroup theorem
  (FreeGroupsAndLimitGroups §4.11), `GHᵢ` is the free product of its stabilizers of a set of
  representatives of the finitely many `GHᵢ`-orbits of vertices and of a free group mapping
  isomorphically onto `Fᵢ = π₁(GHᵢ \ T)`, of finite rank `lᵢ`; let `pᵢ : GHᵢ → Fᵢ` kill the vertex
  stabilizers. Let `φᵢ` be the map from `GHᵢ` to the product of the groups `Gᵢ/Gᵢ₊₁` and
  `Hᵢ/Hᵢ₊₁`, one for each representative vertex (through `c Gᵢ c⁻¹ ≅ Gᵢ`), and of
  `H₁(Fᵢ; ZMod 2) = (ZMod 2)^{lᵢ}` through `pᵢ`. Its target is abelian (`[Gᵢ, Gᵢ] ≤ Gᵢ₊₁`) and each
  component factors through `H₁/torsion` of its factor (`(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁`), so
  `GHᵢ₊₁ = ker φᵢ` contains `(GHᵢ)_r^{(1)}`. The invariant passes on: a stabilizer `d c Gᵢ c⁻¹ d⁻¹`,
  `d ∈ GHᵢ`, of a non-representative vertex meets `ker φᵢ` in `d c Gᵢ₊₁ c⁻¹ d⁻¹`, because `φᵢ` is
  invariant under conjugation by `d` and `Gᵢ₊₁` is normal in `G`. Then:
  - an element `c g c⁻¹` with `g ∈ G ∖ Gᵢ` is not in `GHᵢ`, by the invariant, and likewise for
    `H`; so a nontrivial element conjugate into a factor leaves some `GHᵢ`;
  - `pᵢ(GHᵢ₊ₖ)` lies in the `k`-th term of the mod-2 series of `Fᵢ` (`F₀ = Fᵢ`,
    `F_{k+1} = F_k² [F_k, F_k]`), by induction on `k`: a homomorphism `GHᵢ₊ₖ → ZMod 2` killing
    vertex stabilizers factors through `H₁(GHᵢ₊ₖ \ T; ZMod 2)`, so the composite of `pᵢ` with
    `F_k → F_k / F_{k+1}`, which kills vertex stabilizers, kills `ker φᵢ₊ₖ = GHᵢ₊ₖ₊₁`;
  - an element `x` not conjugate into a factor is `x = c y c⁻¹` with `y = g₁ h₁ ⋯ g_m h_m`
    cyclically reduced; `x` itself is kept, since the `GHᵢ` are not normal. Take `i` with no `gⱼ`
    in `Gᵢ` and no `hⱼ` in `Hᵢ`. The axis of `x` in `T` is `c` times the axis of `y`, so at each
    of its vertices `c d G` it turns by a letter `gⱼ` (and likewise at the vertices `c d H`),
    where `GHᵢ` has stabilizer `c d Gᵢ (c d)⁻¹`. If `x ∈ GHᵢ`, the axis maps to a closed path in
    `GHᵢ \ T` without backtracking (two consecutive axis edges `c d` and `c d gⱼ` at `c d G` are
    identified only by an element of `c d Gᵢ (c d)⁻¹`, which would put `gⱼ` in `Gᵢ`), so
    `pᵢ(x) ≠ 1`, and by the previous item and the free-group item above (the mod-2 series has
    trivial intersection) `x ∉ GHᵢ₊ₖ` for large `k`.

  So `⋂ GHᵢ = 1`, and the cofinal criterion above makes `G ∗ H` RFRS without checking normality.
  Agol gives this argument as a sketch.

**Checks.**

- A nontrivial finite group is not RFRS (torsion); the trivial group is.
- The integer Heisenberg group `H₃(ℤ)`, with centre `⟨z⟩`, `z = [x, y]`, is torsion-free
  nilpotent and not RFRS. A finite-index `K` contains `xᵐ`, `yᵐ` for some `m ≥ 1`, so
  `z^{m²} = [xᵐ, yᵐ] ∈ [K, K]` and `K ∩ ⟨z⟩ ≤ K_r^{(1)}`. In an RFRS sequence this gives
  `Gᵢ ∩ ⟨z⟩ ≤ Gᵢ₊₁`, so every `Gᵢ` contains `⟨z⟩` and `⋂ Gᵢ ≠ 1`.
- `ℤ` with the sequence `3^i ℤ` also works; with `Gᵢ = ℤ` for all `i` the intersection condition
  fails.

*Needs:* FreeGroupsAndLimitGroups §4.11; Tau Ceti
`FreeGroup.exists_normal_isPGroup_quotient_notMem`; Mathlib `Group.Abelianization`,
`CommGroup.torsion`, `Subgroup.normalCore`, `Subgroup.FiniteIndex`, `Subgroup.fg_of_index_ne_zero`,
`Monoid.Coprod`.

### 8.2 Agol's theorem for right-angled Coxeter groups

Prove (Agol 2008 Theorem 2.2): a finitely generated right-angled Coxeter group `W = W_Γ` has a
finite-index RFRS subgroup, namely `W'_Γ` (2.1; `isRFRS_commutator_rightAngledCoxeterGroup`). Agol
argues with a tower of double covers of the reflection orbifold of the Tits cone; the route here is
the same argument on the Davis complex, with the folding action of 0.10 in place of orbifold
covers.

- *Fundamental domains.* For a finite wall-convex `E ∋ 1`, let `K_E ≤ W` be the stabilizer of `1`
  for the folding action of `W` on `E` (0.10 with `H = 1`). Then `1 ⋆ e = e` for `e ∈ E` (a reduced
  word for `e` spells a gallery inside `E`), so `W = ⨆_{e ∈ E} K_E e` is a disjoint union and
  `[W : K_E] = |E|`; `K_E` contains the reflection `e s e⁻¹` whenever `e ∈ E` and `e s ∉ E` (a
  *bounding reflection*, whose wall *bounds* `E`).
- *Labels.* The folding map `π(w) = 1 ⋆ w` collapses an edge `{w, w s}` exactly when
  `π(w) s ∉ E`; then label it by the wall of `π(w) s π(w)⁻¹`. Across a square
  `{w, w a, w b, w a b}` the labels of opposite edges agree, by convexity of `E`. So each wall of
  `Σ_Γ` carries at most one label, and distinct bounding walls of `E` lie in distinct
  `K_E`-orbits.
- *Doubling.* Let `t` be a bounding wall of `E`, at `e₀ ∈ E` with `e₀ s₀ ∉ E`, with reflection
  `r = e₀ s₀ e₀⁻¹`; `E` lies on one side `t⁺` of `t`, and `r` exchanges the sides. Then
  `E' = E ∪ r E` is wall-convex. Let `z` lie on a geodesic from `x ∈ E` to `r y`, `y ∈ E`, with
  `z ∈ t⁺`, and let `h ⊇ E` be a halfspace with wall `u ≠ t`. If `u` crosses `t`, `r` preserves
  `h` (it fixes the edges dual to `t` up to reversal and maps the squares at them to themselves),
  so `r y ∈ h`. If `u` lies in `t⁺` then `h` contains `e₀ s₀` (only `t` separates it from `e₀`),
  hence all of `t⁻`, and `r y ∈ h`. If `u` lies in `t⁻` then `t⁺ ⊆ h`. In each case `z ∈ h`, so
  `z` lies in every halfspace containing `E`, and `z ∈ E`; if `z ∈ t⁻`, apply this to `r z`.
  The map `E' → E` that is the identity on `E` and `r` on `r E` is equivariant for the folding
  actions (check each generator: an edge from `E` across `t` lands on its `r`-image), so
  `K_{E'} ≤ K_E`, with index `|E'|/|E| = 2`.
- *The parity character.* Let `𝒲 = K_E · t`. The parity `ψ(k)` of the number of walls of `𝒲`
  separating `1` from `k` is a homomorphism `K_E → ZMod 2` (separation counts add modulo 2 and
  `𝒲` is `K_E`-invariant). For a reflection `r' ∈ K_E` with wall `u`, the walls separating `1`
  and `r'` other than `u` are exchanged in pairs by `r'`, so `ψ(r') = 1` exactly when
  `u ∈ 𝒲`. Hence `ψ(r) = 1`, and `ψ` kills the bounding reflections of `E'`, whose walls lie in
  the `K_E`-orbits of bounding walls of `E` other than `t` (Labels), which generate `K_{E'}`
  (Schreier generators for the transversal `E'`). So `K_{E'} = ker ψ`.
- *The integral lift.* Orient each edge of direction `v` from the vertex whose `v`-coordinate in
  `(ZMod 2)^V` is `0`; parallel edges get compatible orientations, so each wall gets a
  `W'_Γ`-invariant side. The signed count `χ(g)` of walls of `𝒲` separating `1` from `g` is a
  homomorphism `K_E ∩ W'_Γ → ℤ` with `χ ≡ ψ` modulo 2. If `g ∈ K_E ∩ W'_Γ` has `gⁿ ∈ [·, ·]` for
  some `n ≥ 1` then `n χ(g) = 0`, so `ψ(g) = 0`: `(K_E ∩ W'_Γ)_r^{(1)} ≤ K_{E'} ∩ W'_Γ`.
- *The tower.* Start from `E₀ = {1}`, `K_{E₀} = W`; at each step double across a bounding wall,
  choosing the walls so that every element of `W` eventually lies in some `Eᵢ` (an element
  `e s ∉ Eᵢ` with `e ∈ Eᵢ` enters `Eᵢ₊₁` when doubling across its wall, and `W` is countable).
  Then `Gᵢ = K_{Eᵢ} ∩ W'_Γ` is a decreasing sequence of finite-index subgroups of `W'_Γ` with
  `(Gᵢ)_r^{(1)} ≤ Gᵢ₊₁` and `⋂ Gᵢ ⊆ ⋂ K_{Eᵢ} = 1` (a `k ≠ 1` in `K_{Eᵢ}` is not in `Eᵢ`), and the
  cofinal criterion (8.1) makes `W'_Γ` RFRS.

**Checks.**

- Γ two vertices and no edge: `W = D_∞` acting on the line; `E₀ = {1}`, `E₁ = {1, s₁}`,
  `E₂ = {s₂ s₁, s₂, 1, s₁}`, intervals of the line, and `K_{Eᵢ}` is the infinite dihedral group
  generated by the reflections at the two ends of `Eᵢ`, of index `|Eᵢ|`; `W' = ⟨(s₁s₂)²⟩ ≅ ℤ` and
  `G₁ = W'` and `Gᵢ = ⟨(s₁s₂)^{2^i}⟩` has index `2^{i−1}` in `W'` for `i ≥ 1` (so `G₂ = ⟨(s₁s₂)⁴⟩`
  has index 2).
- Without the passage to `W'_Γ` the statement fails: `W` has torsion, so is not RFRS.
- In `ℤ/2 × ℤ/2 = W` for one edge, wall-convex sets are the vertices, edges and the whole square
  (0.10, Checks), every doubling stays convex, and
  `W'` is trivial, RFRS.

*Needs:* 2.1, 8.1; 0.5, 0.8, 0.10; Mathlib `CoxeterSystem`, `Subgroup.closure`.

### 8.3 Virtually RFRS groups

Prove (Agol 2008 Corollary 2.3 and its proof, for the first three items):

- for finite Γ, `A_Γ` is virtually RFRS (`isVirtuallyRFRS_rightAngledArtinGroup`):
  `A_Γ ∩ W'_{DJ(Γ)}` has finite index in `A_Γ` (0.1) and is a subgroup of
  the RFRS group `W'_{DJ(Γ)}` (8.2, 8.1);
- fundamental groups of closed surfaces are virtually RFRS. For the 5-cycle Γ, `X_Γ` of 2.2 is the
  closed orientable surface of genus 5 (2.2, Checks), so `W'_Γ ≅ π₁(X_Γ)` is the surface group
  `S⁺(5, 0)`, RFRS by 8.2. Indeed, with its 40 squares as faces `X_Γ` is a closed polygonal surface
  model, every edge lying in two squares and every vertex link being a 5-cycle. It is orientable
  (FreeGroupsAndLimitGroups §6.0a): number the vertices of Γ `0, …, 4` around the cycle and orient
  the square with free coordinates `i, i + 1` (mod 5) as the `(x_i, x_{i+1})`-plane when its three
  fixed coordinates have even sum and oppositely otherwise; then every edge is traversed once in
  each direction. As `χ(X_Γ) = 32 − 80 + 40 = −8 = 2 − 2 · 5`, its face group is `S⁺(5, 0)`
  (FreeGroupsAndLimitGroups §§6.0b and 6.1a), and the face group is `π₁(X_Γ)`: `X_Γ` is a CW
  complex (0.2), whose fundamental group is that of its 1-skeleton, free on the edges outside a
  maximal tree, modulo the normal closure of the based boundary loops of its squares (Hatcher,
  Propositions 1.26 and 1A.2). For `g ≥ 2`, the kernel of a homomorphism of `S⁺(g, 0)` onto
  `ZMod 4` and the kernel of one of `S⁺(5, 0)` onto `ZMod (g − 1)` are both `S⁺(4g − 3, 0)`, their
  Euler characteristics being `4(2 − 2g) = (g − 1)(−8)` (FreeGroupsAndLimitGroups §6.4); so
  `S⁺(g, 0)` has a finite-index subgroup that is a subgroup of `W'_Γ`, RFRS by 8.1. For `g ≥ 3`, the
  kernel of the orientation character of `S⁻(g, 0)`, sending each generator to `1 ∈ ZMod 2`, is
  `S⁺(g − 1, 0)`: it is a closed surface group with Euler characteristic `4 − 2g`
  (FreeGroupsAndLimitGroups §6.4), and its lifted polygon model, two copies of the `2g`-gon each of
  whose sides joins the two lifts of the vertex, is orientable once the second copy is reversed,
  every edge then being traversed once in each direction (FreeGroupsAndLimitGroups §6.0a). The
  sphere, projective plane, torus and Klein bottle groups are finite or virtually `ℤ²`;
- direct products and free products of RFRS groups are RFRS (8.1);
- *virtually compact special groups are virtually RFRS* (`IsVirtuallyConvexInRAAG.isVirtuallyRFRS`):
  a finite-index subgroup is a convex subgroup of `A_Γ` with Γ finite (4.4), which meets the RFRS
  finite-index subgroup of `A_Γ` in a finite-index RFRS subgroup. This is the input of Agol's
  fibering criterion in VirtualFibering and of the virtual fibering of hyperbolic 3-manifolds in
  VirtualPropertiesOfThreeManifoldGroups;
- *virtual RFRS is a commensurability property* (`IsVirtuallyRFRS`: a finite-index subgroup is
  RFRS). It passes to all subgroups (intersect with the RFRS subgroup, 8.1;
  `IsVirtuallyRFRS.subgroup`) and to finite-index overgroups (a finite-index subgroup of a
  finite-index subgroup has finite index; `IsVirtuallyRFRS.of_finiteIndex`);
- *finitely generated virtually special groups are virtually RFRS*
  (`IsVirtuallyRAAGSubgroup.isVirtuallyRFRS`): a finite-index `G₀` is special, so isomorphic to a
  subgroup of some `A_Γ` (4.3); `G₀` is finitely generated (Schreier), so its generators involve
  finitely many vertices `T`, and `G₀ ≤ A_T`, which is a right-angled Artin group on a finite graph
  (0.1) and so virtually RFRS by the first item; the previous item
  concludes. This is the form recorded for VirtualFibering, "virtually special ⇒ virtually RFRS",
  for the finitely generated groups to which it applies.

**Checks.**

- `ℤ²` is RFRS directly (`(2^i ℤ)²`), and `A_Γ` for Γ one edge.
- The Klein bottle group `G = ⟨a, b | b a b⁻¹ = a⁻¹⟩` is RFRS though not bi-orderable (4.6,
  Checks): `G_r^{(1)} = ⟨a⟩`, the subgroups `Gᵢ = ⟨a^{2^{i−1}}, b^{2^i}⟩` for `i ≥ 1` are normal
  (`b²` is central) and isomorphic to `ℤ²`, and `G = G₀ ≥ G₁ ≥ ⋯` is an RFRS sequence.

*Needs:* 8.1, 8.2, 4.3, 4.4, 2.2; 0.1, 0.2; FreeGroupsAndLimitGroups §§6.0a, 6.0b, 6.1a and 6.4;
Mathlib `Subgroup.fg_of_index_ne_zero`.

### Examples

`ℤ`, free groups, `D_∞` and the line, the pentagon group and genus 5 surface, `ℤ²`; the Klein
bottle group, RFRS and not bi-orderable; the Heisenberg group as a non-example.

### Dependencies

Layers 0, 2 and 4, FreeGroupsAndLimitGroups §§4.11, 6.0a, 6.0b, 6.1a and 6.4, and Tau Ceti's
residual `p`-finiteness of free groups.

## Downstream consumers

- CubicalHierarchiesAndCombination uses special cube complexes as the cube complexes with
  hierarchies, canonical completion (5.2), the separability of convex and quasiconvex subgroups
  (6.1, 6.2) and the Salvetti characterization (4.3).
- CubulatedHyperbolicGroupsAreVirtuallySpecial uses 6.2 (quasiconvex subgroups of hyperbolic
  virtually special groups are separable, AGM Theorem 3.28), 7.4 (virtual specialness is a
  property of the group), 4.1 (stability of the pathologies), 4.6 (virtually special groups are
  virtually torsion-free and linear), 6.4 (largeness) and 8.3 (virtual RFRS).
- VirtualFibering uses standard subgroups (1.2), and 8.1 and 8.3: the definition of RFRS, its subgroup and cofinal criteria,
  virtual RFRS and its closure properties, and virtual RFRS of virtually compact special groups
  and of finitely generated virtually special groups, the group-theoretic input of Agol's
  fibering criterion.
- VirtualPropertiesOfThreeManifoldGroups uses 4.6, 6.2, 6.4 and 8.3 for linearity, LERF,
  largeness and virtual RFRS of hyperbolic 3-manifold groups.
- ClassifyingSpaces anticipates right-angled Artin groups as groups with finite `K(G, 1)`; 1.1
  supplies `S_Γ`.

## Scope and ownership

This roadmap owns: the Salvetti complex as a `K(A_Γ, 1)` and its Cayley graph, standard subgroups,
Servatius's centralizers and convex subgroups (Layer 1); right-angled Coxeter groups as groups,
their torsion-free subgroup `W'_Γ` and the real moment-angle complex, and graph products (Layer 2);
the Magnus map, residual torsion-free nilpotence, bi-orderability, linearity and residual finiteness
of right-angled Artin groups (Layer 3); the theory of special cube complexes beyond the definitions:
stability, parity covers, typing maps, the Salvetti and Davis characterizations, and the algebraic
consequences (Layer 4); canonical completion and retraction (Layer 5); separability of convex,
quasiconvex and hyperplane subgroups, standard and hyperplane double cosets, largeness, and
Haglund's Theorem B and Corollary 4.24 on graph products of finite groups (Layer 6); the converse
criteria of Haglund–Wise, Minasyan's separability of products of two quasiconvex subgroups and AGM
Remark 2.2 (Layer 7); RFRS, Agol 2008 Theorem 2.2 and Corollary 2.3, and virtual RFRS of virtually
compact special groups and of finitely generated virtually special groups (Layer 8).

Stated elsewhere and used here, not restated:

- the parts used here of five theories that other roadmaps develop in full, which Layer 0 states
  in their own generality without owning them: right-angled Artin groups, their universal
  property, retractions, normal forms, torsion-freeness and the Davis–Januszkiewicz embedding
  (0.1; RightAngledArtinGroups, Layers 1 to 3, and PolyhedralAndCubicalComplexesDictionary §9.1,
  which defines the same group by the same relators); cube complexes, their maps, hyperplanes and
  pathologies, Salvetti complexes and the definitions of special complexes and special groups
  (0.2–0.4; PolyhedralAndCubicalComplexesDictionary, Layers 4 to 9); the combinatorics of CAT(0)
  cube complexes, convex subcomplexes, local isometries, bounded hulls (Haglund's Theorem H, the
  input of AGM, Lemma 5.13 and Theorem 6.2), cubical actions, quasiconvex subgroups and the Davis
  complex (0.5, 0.6 and 0.8; CATZeroCubeComplexes); hyperbolic groups, the Morse lemma, broken
  lines, finite and free subgroups and quasiconvexity (0.7; GromovHyperbolicGroups); and the
  profinite topology, retracts, doubles of finite groups, Scott's criterion, the folding action
  and Haglund's separation theorem in right-angled Coxeter groups (0.9 and 0.10;
  ResidualFinitenessAndSubgroupSeparability);
- Gromov hyperbolic spaces, hyperbolic groups and quasiconvex subgroups (§§3.1, 4.1, 4.2):
  CoarseGeometryOfGroupsDictionary;
- Bass–Serre trees and the structure theorem (§§4.7, 4.8), the Kurosh subgroup theorem (§4.11),
  and surface groups and their finite-index subgroups (§§6.0a, 6.0b, 6.1a, 6.4):
  FreeGroupsAndLimitGroups;
- cohomological against geometric dimension (§5.2): FinitenessAndDualityOfGroups;
- Coxeter groups and their faithful reflection representation over `ℤ`, Artin–Tits groups,
  residual `p`-finiteness of free groups, universal covers and aspherical spaces: Tau Ceti.

Left to other roadmaps:

- special cube complexes as hierarchies, the Haglund–Wise combination theorem, and the
  separability of quasiconvex subgroups implying virtual malnormality (Haglund–Wise 2009, AGM
  Proposition 3.27 and following): CubicalHierarchiesAndCombination;
- the malnormal special quotient theorem, Agol's theorem that cubulated hyperbolic groups are
  virtually special, and AGM Proposition 10.7 (virtual torsion-freeness of hyperbolic groups
  splitting over quasiconvex subgroups with virtually special vertex groups):
  CubulatedHyperbolicGroupsAreVirtuallySpecial;
- the BNS invariant, the Stallings fibration theorem, Tischler's theorem, Thurston's fibred faces
  and Agol 2008 Theorem 5.1: VirtualFibering.

Not treated here: the conjugacy and isomorphism problems of right-angled Artin groups, their
automorphism groups, Bestvina–Brady groups, embeddings between right-angled Artin groups, the
characterization of LERF right-angled Artin groups, the 3-manifold right-angled Artin groups of
Droms, hyperbolicity of right-angled Coxeter groups (Moussong), Coxeter groups that are not
right-angled and arithmetic groups (the other items of Agol 2008 Corollary 2.3), Green's normal form
and the residual finiteness of graph products with infinite vertex groups, the virtual retraction of
word-quasiconvex subgroups of graph products of finite groups (Hag08 Theorem 4.27), products of
three or more quasiconvex subgroups (Minasyan's Theorem 1.1, beyond the two factors the double coset
criterion needs), the cubical subdivision statement of HW08 Remark 3.12, Wise's quasiconvex
hierarchy theorem, and Kielak's `L²` fibring criterion.

Overlapping prior art: the Office Hours roadmap RightAngledArtinGroups develops the group theory
of 0.1 in full, and the definitions of 0.1 in `Suggested.lean` are written as it writes them.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Combinatorics/SimpleGraph/Cayley.lean`: `SimpleGraph.mulCayley`; Conventions and 1.1.
- `Mathlib/GroupTheory/PresentedGroup.lean`: `PresentedGroup`, `PresentedGroup.of`,
  `PresentedGroup.toGroup`; `SemidirectProduct`; `Mathlib/Geometry/Group/WordMetric.lean`:
  `Group.Generators.IsGeodesic`; 0.1.
- `IsCoveringMap`, `SimplyConnectedSpace`, `EuclideanSpace`, `IsometryEquiv`,
  `connectedComponent`, `SimpleGraph.dist`, `IsChain`, `IsAntichain`; the cube complexes of
  0.2–0.6.
- `TopologicalSpace.generateFrom`; `Mathlib/GroupTheory/PushoutI.lean`: `Monoid.PushoutI`; 0.9.
- `Mathlib/GroupTheory/Coxeter/Inversion.lean`: `CoxeterSystem.IsReflection`,
  `CoxeterSystem.leftInvSeq`; 0.10.
- `Mathlib/GroupTheory/Coxeter/Basic.lean`, `Mathlib/GroupTheory/Coxeter/Matrix.lean`,
  `Mathlib/GroupTheory/Coxeter/Length.lean`: `CoxeterMatrix`, `CoxeterMatrix.Group`,
  `CoxeterSystem`, `CoxeterSystem.simple`, `CoxeterSystem.length`; Layers 1, 2 and 8.
- `Mathlib/GroupTheory/HNNExtension.lean`: `HNNExtension`, `HNNExtension.ReducedWord`,
  `HNNExtension.ReducedWord.toList_eq_nil_of_mem_of_range`; 1.3.
- `Mathlib/GroupTheory/Torsion.lean`: `CommGroup.torsion`; `Mathlib/GroupTheory/Abelianization`
  files: `Group.Abelianization`, `Group.Abelianization.of`; Conventions and 8.1.
- `Mathlib/GroupTheory/Nilpotent` files: `Group.IsNilpotent`, `Subgroup.lowerCentralSeries`; 3.1.
- `Mathlib/Algebra/FreeMonoid` files: `FreeMonoid`; `Mathlib/GroupTheory/Congruence/Defs.lean`:
  `conGen`, `Con.Quotient`; `Mathlib/RingTheory/MvPowerSeries` files (complete-graph Check); 3.1.
- `Mathlib/Order/Defs/Unbundled.lean`: `IsStrictTotalOrder`; 3.2.
- `Mathlib/GroupTheory/ResiduallyFinite.lean`: `Group.ResiduallyFinite`; 3.3.
- `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`: `Group.IsVirtuallyCyclic`; 6.4.
- `Mathlib/GroupTheory/CoprodI.lean`, `Mathlib/GroupTheory/Coprod/Basic.lean`:
  `Monoid.CoprodI`, `Monoid.Coprod`, with `Subgroup.normalClosure` for `graphProduct`; 2.3, 6.5
  and 8.1.
- `Mathlib/GroupTheory/Generators.lean`: `Group.Generators`, the generating families of
  `IsQuasiconvex`; 6.2, 6.5, 7.4 and 7.5.
- `Matrix.GeneralLinearGroup`, `Subgroup.FiniteIndex`, `Subgroup.index`, `Subgroup.normalCore`,
  `Subgroup.fg_of_index_ne_zero`, `Subgroup.centralizer`, `Subgroup.center`, `FreeGroup`,
  `IsMulTorsionFree`, `FundamentalGroup`.

### From Tau Ceti

- `TauCeti/GroupTheory/Coxeter/Geometric/Integral.lean`:
  `CoxeterSystem.reflectionRepresentation`, `CoxeterSystem.reflectionRepresentation_injective`
  (for `R` with `algebraMap R ℝ` injective and a matrix `A` mapping to `2 B(αᵢ, αⱼ)`),
  `CoxeterMatrix.integralGramMatrix`,
  `CoxeterMatrix.algebraMap_integralGramMatrix_eq_two_mul_geometricForm_of_le_three`; 2.1, 3.3.
  Imported by `Suggested.lean`.
- `TauCeti/GroupTheory/FreeGroup/ResiduallyP.lean`:
  `FreeGroup.exists_normal_isPGroup_quotient_notMem`, `FreeGroup.instResiduallyFinite`; 0.9, 8.1.
  Imported by `Suggested.lean`.
- `TauCeti/GroupTheory/ResiduallyFinite.lean`: `Group.ResiduallyFinite.injective_of_surjective`;
  3.3.
- `TauCeti/AlgebraicTopology/EilenbergMacLane/Basic.lean`: `TauCeti.IsAspherical`; 0.8, 1.1.
- `TauCeti/GroupTheory/Coxeter/Artin.lean`: `TauCeti.ArtinGroup`; 0.1.
- `TauCeti/AlgebraicTopology/UniversalCover/Basic.lean` and `…/Covering.lean`:
  `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`,
  `TauCeti.UniversalCover.simplyConnectedSpace`; 0.2.
- `TauCeti/GroupTheory/Coxeter/StrongExchange.lean`: `CoxeterSystem.strongExchange`; 0.10.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §3.1 Gromov hyperbolic spaces, `IsHyperbolicWith`; §4.1 hyperbolic groups; §4.2 quasiconvex
  subgroups, `IsQuasiconvex`, and the independence of quasiconvexity from the finite generating
  family. The two Lean definitions are copied verbatim from this owner's `Suggested.lean`. Used in
  the Conventions, in 0.7 and through it in Layers 6 and 7, and in 6.5.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §§4.7, 4.8 the Bass–Serre tree and the structure theorem, by which a group acting freely on a
  tree is free; used in 0.9.
- §4.11 the Kurosh subgroup theorem; used in 8.1.
- §§6.0a, 6.0b, 6.1a, 6.4 surface models, their normal forms and presentations, and the
  finite-index subgroups of surface groups with their Euler characteristics; used in 8.3.

### From TauCetiRoadmap.FinitenessAndDualityOfGroups

- §5.2 cohomological dimension is at most geometric dimension; used in 1.1.

### From TauCetiRoadmap.ClassifyingSpaces

- Layer 2, homology of a CW `K(G, 1)`; used in 1.1.

## References

- F. Haglund, D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620;
  numbering of the authors' corrected preprint dated 16 July 2007, on Haglund's web page.
- I. Agol, *Criteria for virtual fibering*, J. Topol. 1 (2008), 269–284; arXiv:0707.4522v2.
- I. Agol, D. Groves, J. F. Manning, *An alternate proof of Wise's malnormal special quotient
  theorem*, Forum Math. Pi 4 (2016); arXiv:1405.0726.
- I. Agol, *The virtual Haken conjecture*, Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810
  (Corollary 1.2, Remark A.6).
- R. Charney, *An introduction to right-angled Artin groups*, Geom. Dedicata 125 (2007), 141–158;
  arXiv:math/0610668 (§2.3 for Servatius's centralizer theorem, Theorem 2.2 for
  Davis–Januszkiewicz).
- D. T. Wise, *From riches to raags: 3-manifolds, right-angled Artin groups, and cubical
  geometry*, CBMS Regional Conference Series in Mathematics 117, AMS, 2012.
- G. Duchamp, D. Krob, *The lower central series of the free partially commutative group*,
  Semigroup Forum 45 (1992), 385–394.
- M. W. Davis, T. Januszkiewicz, *Right-angled Artin groups are commensurable with right-angled
  Coxeter groups*, J. Pure Appl. Algebra 153 (2000), 229–235 (through Charney, Theorem 2.2).
- H. Servatius, *Automorphisms of graph groups*, J. Algebra 126 (1989), 34–60 (through Charney).
- C. Droms, *Graph groups*, PhD thesis, Syracuse University, 1983 (through HW08).
- A. Minasyan, *Separable subsets of GFERF negatively curved groups*, J. Algebra 304 (2006),
  1090–1100; arXiv:math/0502101v2 (§2, Lemmas 2.3–2.6, Corollary 2.7, Theorem 1.1).
- F. Haglund, *Finite index subgroups of graph products*, Geom. Dedicata 135 (2008), 167–209
  (Theorem B, Lemmas 4.23 and 4.25, Corollary 4.24; Theorem H = Theorem 2.28 and Definition 2.24,
  through AGM).
- A. Hatcher, *Algebraic topology*, Cambridge University Press, 2002; the author's web edition
  (Propositions 1.26 and 1A.2).
- M. A. Roller, *Poc sets, median algebras and group actions. An extended study of Dunwoody's
  construction and Sageev's theorem*, Habilitationsschrift, Regensburg, 1998; arXiv:1607.07747
  (Proposition 10.2, Theorems 10.3 and 11.9).
- C. Druțu, M. Kapovich, *Geometric group theory*, AMS Colloquium Publications 63, 2018; numbering
  of the authors' draft on Kapovich's web page (Lemma 7.62, Theorem 8.37, Theorems 11.40, 11.49,
  11.50, Remark 11.128, Theorem 11.212).
- R. Gitik, M. Mitra, E. Rips, M. Sageev, *Widths of subgroups*, Trans. Amer. Math. Soc. 350
  (1998), 321–329 (Lemma 2.7, through Agol 2013, Remark A.6).
