# Roadmap: Cubical hierarchies and combination theorems

**Summary.** A hierarchy of a group is a way of taking it apart: split the group as a finite graph
of groups, split each vertex group again, and so on, until the pieces are simple. A Haken
3-manifold is cut along incompressible surfaces into balls, and a compact special cube complex is
cut along its hyperplanes into points; in both cases the fundamental group acquires a hierarchy.
Wise's programme runs this in reverse. If the pieces at the bottom of a hierarchy of a hyperbolic
group are virtually special, and every splitting is along a quasiconvex subgroup that meets its
conjugates in finite groups, then the whole group is virtually special. The steps are combination
theorems: Haglund and Wise glue special cube complexes along a hyperplane whose fundamental group
is malnormal and find a special finite cover, and Hsu and Wise cubulate amalgams and HNN
extensions along such subgroups. Agol's theorem that hyperbolic cubulated groups are virtually
special uses the resulting malnormal quasiconvex hierarchy theorem, and Agol, Groves and Manning
use it to reprove the malnormal special quotient theorem and, with that theorem, Wise's quasiconvex
hierarchy theorem.

The headline theorems are these.

- *Hierarchies and finite index (Agol–Groves–Manning).* A hierarchy of `G` induces a hierarchy of
  every normal subgroup of finite index, each of whose edge and terminal groups is the
  intersection with that subgroup of a conjugate of an edge, respectively terminal, group of the
  hierarchy of `G`. If the hierarchy is quasiconvex, every group at every level is undistorted in
  `G`.
- *Separable quasiconvex subgroups are virtually malnormal.* A separable quasiconvex subgroup of a
  hyperbolic group is almost malnormal in a finite-index subgroup containing it (Haglund–Wise)
  and, if the group is virtually torsion-free, virtually malnormal: its intersection with some
  finite-index subgroup is malnormal there. So a quasiconvex hierarchy of a
  hyperbolic virtually compact special group induces a malnormal hierarchy on some, and then every
  smaller, normal subgroup of finite index; the same holds for fully `P`-elliptic hierarchies
  relative to a peripheral structure.
- *The Haglund–Wise combination theorem.* Let `Q` be a compact nonpositively curved cube complex
  with hyperbolic fundamental group, and `P` an embedded two-sided hyperplane whose fundamental
  group is malnormal in `π₁Q`. If every component of `Q` cut along `P` is virtually special, then
  `Q` is virtually special. A version for proper cocompact actions allows torsion and almost
  malnormal hyperplane stabilizers. Consequently a compact nonpositively curved cube complex with
  hyperbolic fundamental group is virtually special as soon as its hyperplane subgroups are
  separable.
- *The Hsu–Wise cubulation.* A hyperbolic group splitting as a finite graph of groups with
  quasiconvex edge groups, in which the edge groups at each vertex form an almost malnormal
  collection (so that each edge group is almost malnormal in the group), and with virtually compact
  special vertex groups, acts properly and cocompactly on a CAT(0) cube complex, with a hyperplane
  for each edge group.
- *Malnormal special combination and the MQH theorem (Wise; Agol–Groves–Manning).* A hyperbolic
  group splitting as a finite graph of groups with quasiconvex almost malnormal edge groups and
  virtually compact special vertex groups is virtually compact special. Hence a hyperbolic group
  with a quasiconvex hierarchy, each of whose edge groups is almost malnormal in the group it
  splits, terminating in virtually compact special groups, is virtually compact special. Groups
  with such a hierarchy terminating in finite groups are hyperbolic, so they are virtually
  compact special.
- *QVH.* The class QVH of Wise, Agol and Agol–Groves–Manning, of hyperbolic groups with a
  quasiconvex virtual hierarchy, contains every hyperbolic group built by its defining operations
  even when the groups built along the way are not required to be hyperbolic, and it is closed
  under extensions by finite groups (Agol); finite graphs of virtually torsion-free groups with
  finite edge groups are virtually torsion-free.
- *Quasiconvexity in almost malnormal splittings (Bigdely–Wise).* In a hyperbolic group splitting
  over quasiconvex edge groups that form an almost malnormal collection at each vertex, a subgroup
  acting on a cocompact subtree with quasiconvex vertex stabilizers is quasiconvex.
- *Applications.* Amalgams of finitely generated free groups along finitely generated malnormal
  subgroups, and hyperbolic amalgams and HNN extensions of cubulated groups along malnormal
  infinite cyclic subgroups, act properly and cocompactly on CAT(0) cube complexes; a uniform
  lattice in `Isom(ℍⁿ)` with enough cocompact totally geodesic hyperplanes is cubulated and
  virtually special.

The roadmap consumes GraphsOfSpaces for graphs of spaces, their total spaces, the van Kampen
theorem, asphericity and splitting along bicollared subspaces, Tau Ceti's Bass–Serre theory of
groups acting on trees for graphs of groups, and CoarseGeometryOfGroupsDictionary for hyperbolic
groups, quasiconvex subgroups, fine graphs and relative hyperbolicity. What it uses from the
theories of hyperbolic groups (GromovHyperbolicGroups), of separability
(ResidualFinitenessAndSubgroupSeparability), of relatively hyperbolic groups
(RelativelyHyperbolicGroupsAndDehnFilling) and of cube complexes and special cube complexes
(PolyhedralAndCubicalComplexesDictionary, CATZeroCubeComplexes, CATZeroSpacesPartII and
RightAngledArtinGroupsAndSpecialCubeComplexes) it states in a first layer of its own: the
Bestvina–Feighn combination theorem for malnormal amalgams, the double coset bound, the virtual
freeness of finite graphs of finite groups, hyperplanes, convex subcomplexes, wallspaces and
Sageev's construction, canonical completion, the separability of quasiconvex subgroups of
hyperbolic virtually compact special groups and the criterion that makes virtual specialness a
property of the group.

Layer 0 states those inputs. Layer 1 treats graphs of spaces and hierarchies of spaces. Layer 2
defines splittings and hierarchies of groups and relates them to hierarchies of spaces. Layer 3
induces hierarchies on finite-index subgroups. Layer 4 defines quasiconvex and malnormal hierarchies
and proves that separable quasiconvex subgroups are virtually malnormal. Layer 5 treats hierarchies
relative to a peripheral structure. Layer 6 cuts and glues cube complexes along hyperplanes, proves
that quasiconvex almost malnormal hierarchies of hyperbolic groups give hyperbolic groups, and
treats the class QVH, virtual torsion-freeness, quasiconvexity through a peripheral structure and
the Bigdely–Wise quasiconvexity criterion. Layer 7 is the Haglund–Wise combination theorem. Layer 8
is the Hsu–Wise cubulation. Layer 9 proves the malnormal special combination theorem and the
malnormal quasiconvex hierarchy theorem. Layer 10 collects examples and applications.

## Conventions

- **Graphs and graphs of groups.** Graphs are Tau Ceti's Serre graphs (`TauCeti.SerreGraph`), with
  darts, reversal and spanning trees. A *graph of groups* is Tau Ceti's `TauCeti.GraphOfGroups`,
  with injective boundary maps, and `π₁(𝔸, T)` its fundamental group for a spanning tree `T`; a
  *pre-graph of groups*, with arbitrary boundary homomorphisms, is that of GraphsOfSpaces §1.1.
  AGM call the first kind faithful.
- **Splittings.** A *splitting* (graph of groups structure, AGM Definition 3.3) of a subgroup
  `H ≤ G` is an action of `H` without inversions on a tree (Tau Ceti `TauCeti.GTree`) with
  finitely many orbits of vertices and darts, and a chosen vertex over each vertex of the quotient
  graph (`Splitting`). Its *vertex groups* are the stabilizers of the chosen vertices, and its
  *edge groups* the stabilizers of all darts, as subgroups of `G`. By Tau Ceti's structure theorem
  (`TauCeti.GTree.Lifting.π₁TreeEquiv`) this is the same thing as a finite graph of groups with an
  isomorphism of its fundamental group onto `H`. The *degenerate* splitting is the one-vertex tree
  (`TauCeti.GTree.point`).
- **HNN extensions.** In an HNN extension `A ∗_C` with stable letter `t`, both `C` and `tCt⁻¹` are
  subgroups of `A`, and `t c t⁻¹` is the image of `c ∈ C` under the identification; the edge groups
  at `A`, one for each of the two darts of the loop, are `C` and `tCt⁻¹`.
- **Hierarchies.** A *hierarchy* of `H ≤ G` is a leaf, or a splitting of `H` together with a
  hierarchy of each vertex group (`Hierarchy`, AGM Definition 3.4). Hierarchies of groups are
  faithful in AGM's sense by construction. Its *edge groups*, *groups at all levels* and *terminal
  groups* are `Hierarchy.edgeSubgroups`, `Hierarchy.levelSubgroups` and
  `Hierarchy.terminalSubgroups`. Wise's hierarchies are sequences of one-edge splittings
  (AGM Remark 3.8); 2.4 converts between the two.
- **Graphs of spaces.** Graphs of spaces, their total spaces, basings and the graph of groups of a
  based graph of spaces are those of GraphsOfSpaces §§2.1, 2.2 and 3.1
  (`TauCetiRoadmap.GraphsOfSpaces.GraphOfSpaces`, `GraphOfSpaces.TotalSpace`,
  `GraphOfSpaces.Basing`, `Basing.π₁Graph`). Their total space, built from cylinders `X_e × I`,
  is homeomorphic to AGM's realization from semistars (1.1).
- **Malnormality.** `H ≤ G` is *malnormal* if `H ∩ gHg⁻¹ = 1` for `g ∉ H` (Tau Ceti
  `TauCeti.IsTISubgroup`) and *almost malnormal* if `H ∩ gHg⁻¹` is finite for `g ∉ H`
  (`IsAlmostMalnormal`, 0.3). A family `(H₁, …, Hₘ)` is an *almost malnormal collection* if
  `Hᵢ ∩ g Hⱼ g⁻¹` is finite unless `i = j` and `g ∈ Hᵢ`. `H` is *virtually malnormal* if `H ∩ G₀` is
  malnormal in `G₀` for some finite-index `G₀` (AGM Definition 3.25). Height is that of 0.3.
- **Hyperbolic groups and quasiconvexity.** Hyperbolic groups (`IsHyperbolicGroup`) and
  quasiconvex subgroups are those of CoarseGeometryOfGroupsDictionary §§4.1–4.2. A subgroup is
  *undistorted* if it is finitely generated and its word metric is bounded by an affine function
  of that of `G` (`IsUndistorted`, 0.1); in a hyperbolic group quasiconvex and undistorted
  subgroups coincide (0.1), and the Lean statements use `IsUndistorted`. Group-level uses of
  geodesic-space theory go through a Cayley graph with edges of length one (0.1).
- **Separability.** The profinite topology and separable subsets (`IsSeparable`; a subgroup is
  separable when its carrier is) are those of 0.4. *Virtually torsion-free* means having a
  torsion-free subgroup of finite index (`IsVirtuallyTorsionFree`).
- **Cube complexes.** Cube complexes, vertex links, combinatorial maps, local isometries,
  coverings, nonpositive curvature (NPC) and CAT(0) cube complexes, hyperplanes, carriers, the
  open cubical neighbourhood `N°(P)` and the cubical neighbourhood `N(P)` of a hyperplane, and
  two-sidedness are those of 0.6. Hyperplanes and convex subcomplexes of CAT(0) cube complexes are
  those of 0.7, and wallspaces and dual cube complexes those of 0.8. *Cutting `Q` along `P`* means
  passing to `Q − N°(P)`. Proper, cocompact and cubical actions are those of 0.7.
- **Special.** Special cube complexes and compact special and virtually compact special groups
  are those of 0.6. AGM's "special group" (their Definition 2.1) is the fundamental group of a
  compact special cube complex, so AGM's "virtually special" is "virtually compact special" here.
  The Lean statements use `IsVirtuallyConvexInRAAG` in its place, a group with a finite-index
  subgroup isomorphic to a convex subgroup of a right-angled Artin group on a finite graph,
  equivalent to virtually compact special by 0.9.
- **Notation of AGM.** `H ≤˙ G` and `H ⊴˙ G` mean that `H` is a subgroup, respectively a normal
  subgroup, of finite index. For a family `P` of subgroups of `G` and `G₀ ⊴˙ G`,
  `(G₀, P₀) ⊴˙ (G, P)`
  means that `P₀` consists of representatives of the `G₀`-conjugacy classes of the subgroups
  `gPg⁻¹ ∩ G₀`, `P ∈ P`, `g ∈ G`.

## Layer 0: hyperbolic groups, separability and cube complexes

The later layers use parts of the theories of hyperbolic groups, separable subgroups, relatively
hyperbolic groups and cube complexes. This layer states those parts, each section in the
generality of its subject, and each names the roadmap and layer whose subject it is. The
definitions copied into `Suggested.lean` are the ones stated here.

### 0.1 Hyperbolic groups and undistorted subgroups

Let `G` be a finitely generated group, `P` a finite generating family and `d_P` its word metric
(CoarseGeometryOfGroupsDictionary §1.4). A subgroup `H` is *undistorted* (`IsUndistorted`) if it is
finitely generated and, for a finite generating family `T` of `H`, `|h|_T ≤ L|h|_P + C` for all
`h ∈ H` and some constants `L`, `C`. The reverse bound `|h|_P ≤ M|h|_T` always holds, and by the
change of generators of CoarseGeometryOfGroupsDictionary §1.4 the condition depends on neither
family. Hyperbolic groups (`IsHyperbolicGroup`) and quasiconvex subgroups are those of
CoarseGeometryOfGroupsDictionary §§4.1 and 4.2. Prove, or take from the sources cited:

- finite and finite-index subgroups are undistorted; an undistorted subgroup of an undistorted
  subgroup is undistorted; for `G₀ ≤ G` of finite index, `H` is undistorted in `G` if and only if
  `H ∩ G₀` is undistorted in `G₀`. These follow from the change of generators, the inclusion of a
  finite-index subgroup being a quasi-isometry;
- *the Švarc–Milnor lemma* (BH I.8.19; DK18, Theorem 8.37): if `G` acts geometrically
  (CoarseGeometryOfGroupsDictionary §2.2) on a nonempty geodesic space `X`, every orbit map
  `(G, d_P) → X` is a quasi-isometry. The Cayley graph of `P` with edges of length one is a proper
  geodesic space (BH I.1.9) on which `G` acts geometrically, with `(G, d_P)` as its set of
  vertices;
- *quasi-isometry invariance* (BH III.H.1.9; DK18, Corollary 11.43): a geodesic space with a
  quasi-isometric embedding into a hyperbolic geodesic space is hyperbolic. So a group acting
  geometrically on a hyperbolic proper geodesic space is hyperbolic;
- *quasiconvex subgroups* (CoarseGeometryOfGroupsDictionary §4.2, citing DK18, Theorems 11.49 and
  11.50 and Remark 11.128): in a hyperbolic group a subgroup is quasiconvex exactly when it is
  finitely generated and undistorted, whatever the finite generating family, and quasiconvex
  subgroups are hyperbolic. Finite and finite-index subgroups are quasiconvex, a quasiconvex
  subgroup of a quasiconvex subgroup is quasiconvex, and the intersection of finitely many
  quasiconvex subgroups is quasiconvex (GMRS, Lemma 2.7, as cited in Agol 2013, Remark A.6);
- *elements of infinite order* (BH III.Γ.3.10): for `g` of infinite order in a hyperbolic group,
  `n ↦ gⁿ` is a quasi-isometric embedding of `ℤ`, so `⟨g⟩` is quasiconvex. The stabilizer `E(g)`
  of the two fixed points of `g` on the boundary is the largest virtually cyclic subgroup
  containing `g` (Ol'shanskii 1993, Lemma 1.16), and `E(g) ∩ hE(g)h⁻¹` is finite for
  `h ∉ E(g)`: an element of infinite order in it would fix both the pair of `g` and its image
  under `h`. In a torsion-free hyperbolic group `E(g)` is the maximal cyclic subgroup containing
  `g`, so maximal cyclic subgroups are malnormal;
- *torsion* (BH III.Γ.3.2; DK18, Theorem 11.212; Ghys–de la Harpe 1990, Chapitre 8, Corollaire
  36): a hyperbolic group has finitely many conjugacy classes of finite subgroups, and every
  torsion subgroup of it is finite;
- *free subgroups* (BH III.Γ.3.20): every hyperbolic group that is not virtually cyclic contains
  a quasiconvex free subgroup of rank two. Route: the torsion and infinite-order items above
  give an element `g` of infinite order and an element `h ∉ E(g)`. Apply the local-to-global
  principle and the Morse lemma (0.2) to prove that, for sufficiently large `N ≥ 1`, reduced
  words in `g^N` and `h g^N h⁻¹` trace uniform quasi-geodesics. This gives freeness and
  undistortion, hence quasiconvexity. This item belongs to GromovHyperbolicGroups, Layer 6.

This section belongs to GromovHyperbolicGroups, Layers 1, 3 and 5 to 8.

*Needs:* 0.2; CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 4.1, 4.2; Mathlib `Group.FG`,
`Group.Generators.wordLength`.

### 0.2 Triangles, the Morse lemma and local geodesics

Let `X` be a geodesic space whose geodesic triangles are `δ`-slim
(CoarseGeometryOfGroupsDictionary §§3.1 and 3.3). A geodesic triangle is *`δ`-thin* if its map onto
the comparison tripod, the metric tree with legs the Gromov products at its three vertices, has
fibres of diameter at most `δ`. Prove, or take from the sources cited:

- the geodesic triangles of `X` are `δ'`-thin for a `δ'` depending only on `δ` (BH III.H.1.17;
  DK18, Lemma 11.57 and Proposition 11.58, for the constants);
- each side of a geodesic `(n + 1)`-gon, `n ≥ 2`, lies in the `δ⌈log₂ n⌉`-neighbourhood of the
  others (DK18, Lemma 11.6); two geodesics with the same endpoints are at Hausdorff distance at
  most `δ` (DK18, Lemma 11.3); unit-speed geodesics `α`, `β` with `α(0) = β(0)` and
  `d(α(t₀), β(t₀)) ≤ D` satisfy `d(α(t), β(t)) ≤ 2(D + δ)` for `t ≤ t₀` (DK18, Lemma 11.4);
- *the Morse lemma* (BH III.H.1.7; DK18, Theorem 11.40): an `(L, C)`-quasi-geodesic segment and a
  geodesic with the same endpoints are at Hausdorff distance at most a constant `D(δ, L, C)`;
- *local geodesics* (BH III.H.1.13): for `k > 8δ` every `k`-local geodesic is a quasi-geodesic with
  constants depending only on `δ` and `k`, and lies within `2δ` of every geodesic with the same
  endpoints; *local-to-global* (Coornaert–Delzant–Papadopoulos 1990, Chapitre 3, Théorème 1.4):
  for all `L ≥ 1` and `C ≥ 0` there are `k` and `(L', C')`, depending on `δ`, `L` and `C`, such
  that every `k`-local `(L, C)`-quasi-geodesic is an `(L', C')`-quasi-geodesic.

This section belongs to GromovHyperbolicGroups, Layers 2 and 3.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.3, 3.1, 3.3.

### 0.3 Almost malnormality, height and combination theorems

A subgroup `H ≤ G` is *almost malnormal* (`IsAlmostMalnormal`) if `H ∩ gHg⁻¹` is finite for every
`g ∉ H`, and a family `(H₁, …, Hₘ)` is an *almost malnormal collection* if `Hᵢ ∩ gHⱼg⁻¹` is finite
unless `i = j` and `g ∈ Hᵢ` (Agol 2013, Definition 2.4; AGM, Definition 2.5). Malnormal subgroups
(`TauCeti.IsTISubgroup`) are almost malnormal. The *height* of `H` is the largest `n` for which
there are `n` distinct cosets `g₁H, …, gₙH` with `⋂ᵢ gᵢHgᵢ⁻¹` infinite (AGM, Definition 3.23).
Prove, or take from the sources cited:

- malnormality and almost malnormality of `H` in `G` pass to every subgroup containing `H`;
- for `G₀ ≤ G` of finite index and `H₀ = H ∩ G₀`, the height of `H₀` in `G₀` is at most that of
  `H` in `G`; so `H₀` is malnormal, respectively almost malnormal, in `G₀` when `H` is in `G` (AGM,
  Lemma 3.24);
- *the double coset bound* (GMRS, Lemma 1.2): if `H` is `K`-quasiconvex in a `δ`-hyperbolic group
  and the shortest element of `HgH` has length greater than `2K + 2δ`, then `H ∩ g⁻¹Hg` is finite.
  So there are finitely many double cosets `HgH` with `g ∉ H` and `H ∩ gHg⁻¹` infinite;
- *vertex groups* (AGM, Lemma 3.20): if a finitely generated group is the fundamental group of a
  finite graph of groups with finitely generated vertex groups and edge groups undistorted in it,
  the vertex groups are undistorted in it. No hyperbolicity is used;
- *combination* (Bestvina–Feighn 1992, Corollary 7; Kapovich 2001): let `A` and `B` be hyperbolic
  and `C` quasiconvex in `A` and in `B`. If `C` is almost malnormal in `A` or in `B`, then
  `A ∗_C B` is hyperbolic. If `C` and `tCt⁻¹` are quasiconvex subgroups of a hyperbolic `A` forming
  a conjugately separated pair (`C ∩ a tCt⁻¹ a⁻¹` is finite for every `a ∈ A`, `C ∩ aCa⁻¹` for
  `a ∉ C` and `tCt⁻¹ ∩ a tCt⁻¹ a⁻¹` for `a ∉ tCt⁻¹`), then the HNN extension `A ∗_C` is
  hyperbolic. In both cases `C` is quasiconvex in the resulting group (Kapovich 2001), and so are
  the vertex groups, by the previous item and 0.1.

This section belongs to GromovHyperbolicGroups, Layers 9 and 11.

*Needs:* 0.1, 0.2; Tau Ceti `TauCeti.IsTISubgroup`; FreeGroupsAndLimitGroups §§4.5, 4.7.

### 0.4 Separability and residual finiteness

The *profinite topology* (`profiniteTopology`) of a group `G` has the cosets of its finite-index
subgroups as a basis. A subset is *separable* (`IsSeparable`) if it is closed for it, and a
subgroup is separable when its carrier is, that is, when it is the intersection of the
finite-index subgroups containing it (AGM, Definition 3.26). `G` is residually finite (Mathlib
`Group.ResiduallyFinite`) exactly when `{1}` is separable. Prove, or take from the sources cited:

- homomorphisms are continuous for the profinite topologies, so preimages of separable subgroups
  are separable; finite intersections and finite unions of separable subsets are separable, and so
  are the translates `aSb` of a separable `S`; finite-index subgroups are separable;
- *finite index*: for `G₀ ≤ G` of finite index and `H ≤ G`, `H` is separable in `G` if and only if
  `H ∩ G₀` is separable in `G₀`, since the profinite topology of `G₀` is its subspace topology and
  `H` is a finite union of cosets of `H ∩ G₀`;
- *Mal'cev's theorem* (Wehrfritz 1973, Theorem 4.3, as cited in AFW, (C.25)): a finitely generated
  linear group over a commutative ring is residually finite;
- *finite graphs of finite groups* (Serre 1980, II.2.6, Proposition 11): the fundamental group of a
  finite graph of finite groups has a homomorphism to a finite group that is injective on every
  vertex group, and its kernel acts freely on the Bass–Serre tree, so is free of finite index.

This section belongs to ResidualFinitenessAndSubgroupSeparability, Layers 1 to 3 and 9.

*Needs:* Mathlib `Group.ResiduallyFinite`, `TopologicalSpace.generateFrom`,
`Subgroup.FiniteIndex`; Tau Ceti `TauCeti.GraphOfGroups`; FreeGroupsAndLimitGroups §§4.7, 4.8.

### 0.5 Relative hyperbolicity of hyperbolic groups

A *relatively hyperbolic pair* `(G, P)` is a finitely generated group `G` and a finite family `P`
of subgroups whose infinite members form a family for which `G` is hyperbolic relative in the
family form of CoarseGeometryOfGroupsDictionary §6.2; finite members are allowed and play no
role. Prove, or take from the sources cited:

- a hyperbolic group is hyperbolic relative to the empty family, and an infinite finitely
  generated group relative to the family `(G)` (CoarseGeometryOfGroupsDictionary §6.2);
- *Bowditch–Osin* (AGM, Theorem 2.6, from Bowditch 2012, Theorem 7.11, and Osin 2006): for a
  hyperbolic `G` and a finite family `P`, `(G, P)` is relatively hyperbolic if and only if `P` is
  an almost malnormal collection (0.3) of quasiconvex subgroups;
- *relative quasiconvexity* (Osin 2006, Definition 4.9 and Proposition 4.10; AGM, Definition
  7.3): `H ≤ G` is relatively quasiconvex in `(G, P)` if, for a finite generating set `S` of `G`,
  every vertex of every geodesic of the relative Cayley graph
  `Γ(G, S ⊔ ⋃P)` with endpoints in `H` lies within `d_S`-distance `λ` of `H`, for some `λ`; this
  does not depend on `S`. For the empty family the relative Cayley graph is the Cayley graph, and
  relative quasiconvexity is quasiconvexity. For the family `(G)` the relative Cayley graph has
  diameter at most one, so every subgroup is relatively quasiconvex;
- in a hyperbolic group every quasiconvex subgroup is relatively quasiconvex for every relatively
  hyperbolic structure (AGM, Proposition 7.5, from Hruska 2010, Theorem 1.5).

This section belongs to RelativelyHyperbolicGroupsAndDehnFilling, Layers 2, 5 and 6.

*Needs:* 0.1, 0.3; CoarseGeometryOfGroupsDictionary §§4.2, 6.1, 6.2.

### 0.6 Cube complexes, hyperplanes and special cube complexes

Cube complexes (`CubeComplex`), built from unit cubes glued by isometries of faces, are those of
Haglund–Wise 2008, §2. A combinatorial map is a map carrying each cube isometrically onto a cube; it
induces maps of vertex links, and is a *local isometry* if these are injective with images full
subcomplexes. A cube complex is *nonpositively curved* (NPC, `CubeComplex.IsNonpositivelyCurved`) if
every vertex link is a flag simplicial complex, and a *CAT(0) cube complex* (`CubeComplex.IsCAT0`)
if moreover it is simply connected (Agol 2013, Definitions 2.1 and 2.3; Haglund–Wise 2008, §2). A
*hyperplane* is a component of the cube complex of midcubes, with its map to the complex; its *dual
edges* are the edges whose midpoints it contains, its *carrier* `N(H)` the union of the cubes
meeting it, and `N°(H)` the union of the open cubes meeting it. A hyperplane may be embedded or
self-intersecting, two-sided or one-sided, and may self-osculate, directly or indirectly, or
inter-osculate with another; a cube complex is *special* if it is NPC, its hyperplanes are embedded
and two-sided, none directly self-osculates and no two inter-osculate (Haglund–Wise 2008,
Definitions 3.1 and 3.2; Agol 2013, Definition 2.2), and *virtually special* if it has a finite
special cover. A group is *compact special* if it is the fundamental group of a compact special cube
complex, and *virtually compact special* if it has a compact special subgroup of finite index (AGM,
Definition 2.1, which calls these special and virtually special). Prove, or take from the sources
cited:

- local isometries and coverings compose; a cube complex with a local isometry to an NPC cube
  complex is NPC; coverings of NPC cube complexes are local isometries; the universal cover of a
  connected NPC cube complex is a CAT(0) cube complex, on which the fundamental group acts freely
  by combinatorial automorphisms;
- a simplicial complex obtained from a flag complex by attaching a cone along a full subcomplex is
  flag: a clique containing the cone point has its other vertices in the full subcomplex;
- covers and locally convex subcomplexes of special cube complexes are special (Haglund–Wise
  2008, Lemmas 3.5 and 3.7 and Corollaries 3.6, 3.8 and 3.9); a compact cube complex with embedded
  hyperplanes has a finite cover whose hyperplanes are embedded and two-sided, and a compact special
  cube complex has a finite special cover with no self-osculating hyperplane and, when its
  fundamental group is residually finite, a further one with simplicial 1-skeleton (Haglund–Wise
  2008, Proposition 3.10, Lemma 3.11 and Remark 6.8).

This section belongs to PolyhedralAndCubicalComplexesDictionary, Layers 4 to 9, and
RightAngledArtinGroupsAndSpecialCubeComplexes, Layer 4.

*Needs:* Mathlib `FundamentalGroup`, `IsCoveringMap`, `SimplyConnectedSpace`; Tau Ceti
`TauCeti.UniversalCover`.

### 0.7 CAT(0) cube complexes: hyperplanes, convexity and actions

Let `X` be a CAT(0) cube complex, with the combinatorial distance `d` of its 1-skeleton on
vertices. A subcomplex is *convex* if it is the full subcomplex spanned by a set of vertices that
contains every combinatorial geodesic between two of its vertices. Prove, or take from the sources
cited:

- *hyperplanes* (Sageev 1995, §4 and Theorem 4.10, as recalled in Roller 1998, proof of Theorem
  10.3): every hyperplane `H` is embedded and two-sided, `X − H` has exactly two components, whose
  vertex sets are the *halfspaces* of `H`, the dual edges of `H` are the edges joining them, and the
  carrier `N(H)` is a convex subcomplex isomorphic to `H × [−1, 1]`, with `H` at `H × {0}`;
- *convex subcomplexes*: a nonempty convex subcomplex is a CAT(0) cube complex whose inclusion is a
  local isometry and whose hyperplanes are its nonempty intersections with hyperplanes of `X`;
  halfspaces and carriers span convex subcomplexes; finitely many pairwise intersecting convex
  subcomplexes have a common vertex, disjoint nonempty convex subcomplexes are separated by a
  hyperplane, and the nearest-point projection onto a nonempty convex subcomplex `Y` is a
  cellular retraction `X → Y` that maps each cube onto a cube, possibly of lower dimension, for
  which the hyperplanes separating `x` from its image are those separating `x` from `Y` (Roller
  1998, Theorems 2.2, 2.7 and 2.8, for the vertex sets);
- *local isometries* (Haglund–Wise 2008, §2): a local isometry of connected NPC cube complexes lifts
  to an isomorphism of the universal cover of its source onto a convex subcomplex of that of its
  target, so it is injective on fundamental groups;
- *bounded hulls* (Haglund 2008, Theorem H, as cited in AGM, proof of Lemma 5.13): in a
  finite-dimensional CAT(0) cube complex the combinatorial convex hull of an `R`-quasiconvex set of
  vertices lies in a neighbourhood of it whose radius depends only on `R` and the dimension;
- *actions*: let `G` act on `X` by a cubical action, proper and cocompact in the sense of the copied
  `CubeComplex.IsProperCubicalAction` and `CubeComplex.IsCocompactCubicalAction`. Then cube
  stabilizers are finite, there are finitely many orbits of cubes, so `X` is finite-dimensional and
  locally finite, and `G` is finitely generated and quasi-isometric to the 1-skeleton (0.1);
  hyperplane stabilizers act cocompactly on the carriers; and the quotient by a free cubical action
  is an NPC cube complex with fundamental group `G` and universal cover `X`, compact if the action
  is cocompact. Conversely, a cocompact cubical action with finite vertex stabilizers is proper:
  there are finitely many orbits of edges and the `g` with `gu = v` form a coset of the stabilizer
  of `u`, so `X` is locally finite, a ball of the 1-skeleton has finitely many vertices, and only
  finitely many `g` move a given vertex into it;
- *fixed points* (Roller 1998, Theorem 11.9): a group acting cubically on `X` with a bounded orbit
  of vertices preserves a finite cube, so fixes its centre; in particular finite groups fix a point;
- *semisimplicity* (Haglund 2007, Lemma 4.2, Lemma 6.1 and Theorem 1.4): every automorphism of `X`
  acts without inversion on the cubical subdivision `Ẋ`, and either fixes a vertex of `Ẋ` or has a
  combinatorial axis in `Ẋ` through a vertex `x` with `d(x, gⁿx) = n δ(g)` for all `n ≥ 0`, where
  `δ(g) ≥ 1` is its least displacement;
- *quasiconvex subgroups* (Haglund 2008, Theorem 2.28 and Theorem H, as cited in AGM, proofs of
  Lemma 5.13 and Theorem 6.2): if a hyperbolic `G` acts properly and cocompactly on `X`, a subgroup
  is quasiconvex if and only if it acts cocompactly on a nonempty convex subcomplex. The direction
  from right to left holds because convex subcomplexes are isometrically embedded in the 1-skeleton.
  In particular hyperplane stabilizers are quasiconvex, acting cocompactly on the convex carriers.

This section belongs to CATZeroCubeComplexes, Layers 1, 3, 5, 7 and 9.

*Needs:* 0.1, 0.6; Mathlib `SimpleGraph.dist`.

### 0.8 Wallspaces and the dual cube complex

A *wallspace* (Hruska–Wise 2014, §2.1 and Remark 2.3) is a set `X` with an indexed family of walls,
each a pair `(W⁻, W⁺)` of subsets, its closed halfspaces, with `W⁻ ∪ W⁺ = X`, such that finitely
many walls separate any two points (lie with them in the two open halfspaces `W^∓ − W^±`), every
point lies in both halfspaces of finitely many walls, and two walls that are the same partition are
equal. `#(x, y)` is the number of walls separating `x` and `y`, a wall is *vacuous* if a halfspace
is empty, and two walls are *transverse* if all four intersections of their halfspaces are nonempty.
A group acts on a wallspace if it acts on `X` and permutes the walls compatibly with the halfspaces.
Prove, or take from the sources cited:

- *the dual cube complex* (Hruska–Wise 2014, Construction 3.2, Definition 3.6, Theorem 3.7,
  Propositions 3.8–3.10, Remark 3.11 and Corollary 3.13): the orientations `c` choosing a halfspace
  `c(W)` of each wall, pairwise intersecting and containing every given point for all but finitely
  many walls, are the vertices of a CAT(0) cube complex `C(X)`. Its hyperplanes correspond to the
  nonvacuous walls, two crossing exactly when the walls are transverse, so its dimension is the
  supremum of the sizes of families of pairwise transverse walls. Each point `x` has a *canonical
  cube* `c_x`, and the hyperplanes separating `c_x` from `c_y` are the walls separating `x` from
  `y`. An action on the wallspace induces a cubical action on `C(X)` carrying `c_x` to `c_{gx}`;
- *walls of a group* (Hruska–Wise 2014, Definitions 2.10 and 2.11): for a finitely generated `G` and
  `H ≤ G`, an *`H`-wall* is a pair `{U, V}` of subsets with `U ∪ V = G`, preserved by `H`, with
  `U ∩ V` contained in finitely many cosets `Hf`, and with `U` and `V` of frontier in finitely many
  cosets of the subgroup of index at most two of `H` preserving `U`, in the Cayley graph. The
  translates of finitely many `Hᵢ`-walls form a wallspace on `G` with an action of `G`;
- *properness* (Hruska–Wise 2014, Theorem 5.2 and its proof, and Theorem 5.5): if `G` acts on a
  wallspace and `#(x, gx) → ∞` as `g → ∞` for some `x`, then `G` acts properly on `C(X)`, the
  canonical cubes of `x` and `gx` being separated by `#(x, gx)` hyperplanes; if
  `C(X)` is finite-dimensional and an element `g` of infinite order is *cut* by a wall `{U, V}`,
  meaning that `gⁿ` moves the wall for `n ≠ 0` and `U ∩ gⁿU` and `V ∩ gⁿV` are nonempty for all
  `n`, then `g` fixes no vertex of `C(X)`;
- *cocompactness* (Hruska–Wise 2014, Lemmas 7.2 and 7.3 and Theorem 7.1): if `G` acts on a wallspace
  with finitely many orbits of families of pairwise transverse walls, it acts cocompactly on the
  dual; for quasiconvex subgroups `H₁, …, H_k` of a hyperbolic `G` and `D ≥ 0` there is `M` such
  that any family of pairwise `D`-close cosets of them has a common point within `M` of each; and
  `G` acts cocompactly on the finite-dimensional dual cube complex of the wallspace of the
  translates of finitely many `Hᵢ`-walls with quasiconvex `Hᵢ`;
- *walls from a separating subspace*: let `G` act geometrically on a proper geodesic hyperbolic
  space `Y` with base point `y₀`, let `H` be quasiconvex, and let `Z ⊆ Y` be closed, `H`-invariant
  and at finite Hausdorff distance from `Hy₀`, with `Y − Z` the union of disjoint open sets `O₁`,
  `O₂` permuted by `H`. Then `U = {g : gy₀ ∈ O₁ ∪ Z}` and `V = {g : gy₀ ∈ O₂ ∪ Z}` form an `H`-wall.
  Route: `Z` lies within bounded distance of `Hy₀` and the action is proper, so `U ∩ V` lies in
  finitely many cosets `Hf`; a path from `O₁` to `O₂` meets `Z`, so the ends of the edges of the
  Cayley graph joining `U − V` to `V − U` lie in finitely many such cosets as well.

This section belongs to CATZeroCubeComplexes, Layers 6, 8 and 9.

*Needs:* 0.1, 0.7; CoarseGeometryOfGroupsDictionary §§1.4, 2.2.

### 0.9 Special groups: completion, separability and virtual specialness

The *right-angled Artin group* `A_Γ` of a simple graph `Γ` (`RightAngledArtinGroup`, with the
`relators` and generators `of`) is presented by the vertices of `Γ` with the commutators of adjacent
vertices as relators. Its *Salvetti complex* `S_Γ`, with one vertex, one edge for each vertex of `Γ`
and one torus for each clique, is special, and its universal cover has 1-skeleton the Cayley graph
`cayleyGraph Γ` (Haglund–Wise 2008, Example 3.3). A subgroup of `A_Γ` is *convex*
(`IsConvexSubgroup`) if it preserves a nonempty convex set of vertices of the Cayley graph contained
in finitely many of its right cosets, and `IsVirtuallyConvexInRAAG G` says that `G` has a
finite-index subgroup isomorphic to a convex subgroup of `A_Γ` for a finite `Γ`. A combinatorial map
is *clean* if no two distinct oriented edges leaving a vertex map into one oriented wall, *fully
clean* if no two map into one wall, and *special* if it is clean and does not inter-osculate
(Haglund–Wise 2008, Definitions 6.1 and 6.2); a cube complex is *fully clean* when its identity
map is, that is, when no two distinct oriented edges leaving a vertex are dual to one hyperplane.
Prove, or take from the sources cited:

- a group is compact special if and only if it is isomorphic to a convex subgroup of `A_Γ` for a
  finite graph `Γ`, so `IsVirtuallyConvexInRAAG G` holds exactly when `G` is virtually compact
  special. Route: a compact special cube complex has a local isometry to `S_Γ` for a finite `Γ`
  (Haglund–Wise 2008, Theorems 1.1 and 4.2), which lifts to a convex subcomplex of the universal
  cover (0.7); conversely a convex subgroup acts freely and cocompactly on the convex subcomplex
  spanned by its convex set;
- virtually compact special groups are linear over `ℤ`, so residually finite (0.4) and virtually
  torsion-free (Haglund–Wise 2008, Theorem 1.1 and Lemma 4.5; AGM, proof of Corollary 3.29);
- *canonical completion and retraction* (Haglund–Wise 2008, Proposition 6.5 and Corollary 6.7): let
  `B` be a special, fully clean cube complex with simplicial 1-skeleton and `f : A → B` a local
  isometry. There are a covering `C(A, B) → B`, of finite degree when `A` is compact, an embedding
  `A → C(A, B)` lifting `f`, and a cellular retraction `C(A, B) → A`;
- *separability* (Haglund–Wise 2008, Theorem 1.3; AGM, Theorem 3.28): every quasiconvex subgroup of
  a hyperbolic virtually compact special group is separable;
- *largeness*: a hyperbolic virtually compact special group that is not virtually cyclic is large,
  that is, has a finite-index subgroup mapping onto a free group of rank two (Agol 2013, Corollary
  1.2, states it for groups acting properly and cocompactly on CAT(0) cube complexes, where it
  rests on his Theorem 1.1). Route (that of RightAngledArtinGroupsAndSpecialCubeComplexes §6.4):
  take the quasiconvex free subgroup of rank two supplied by 0.1. Canonical completion and
  retraction make a finite-index subgroup of it a retract of a finite-index subgroup of the
  ambient group, which therefore maps onto a free group of rank at least two;
- *the Haglund–Wise criterion* (Haglund–Wise 2008, Theorem 1.4; AGM, Remark 2.2): a compact NPC cube
  complex with hyperbolic fundamental group all of whose quasiconvex subgroups are separable is
  virtually special; so a hyperbolic group acting properly and cocompactly on a CAT(0) cube complex
  is virtually compact special if and only if all its quasiconvex subgroups are separable;
- *double cosets* (Minasyan 2006, Corollary 2.7): in a hyperbolic group all of whose quasiconvex
  subgroups are separable, the product `AB` of two quasiconvex subgroups is separable, and so are
  the double cosets `AgB`.

This section belongs to RightAngledArtinGroups, Layer 1, and
RightAngledArtinGroupsAndSpecialCubeComplexes, Layers 1 and 4 to 7.

*Needs:* 0.1, 0.4, 0.6, 0.7; Mathlib `PresentedGroup`, `SimpleGraph.mulCayley`.

### 0.10 Nonpositively curved metric spaces and cube complexes

A metric space has *curvature at most `0`* if every point has a neighbourhood that is CAT(0) with
the induced metric (BH II.1.2), CAT(0) being the comparison condition of CATZeroSpaces Layer 1.
Prove, or take from the sources cited:

- *angles* (BH I.1.12): the Alexandrov angle between two geodesic segments issuing from a point,
  the upper limit of the comparison angles of their initial pieces, with values in `[0, π]`;
- *the Cartan–Hadamard theorem* (BH II.4.1): the universal cover of a complete connected length
  space of curvature at most `0` is CAT(0) for the induced length metric;
- *cube complexes* (BH II.5.20, in finite dimension; Leary 2013, Theorem C.9): with the `ℓ²` metric
  of its cubes a cube complex has curvature at most `0` if and only if it is NPC, and a CAT(0) cube
  complex is a CAT(0) space; a local isometry of finite-dimensional NPC cube complexes (0.6) is a
  local isometry for these metrics;
- *gluing* (BH II.11.6 and II.11.13): gluing a space of curvature at most `0` to itself, or two such
  spaces, along closed, locally convex, complete subspaces by a bijective local isometry gives a
  space of curvature at most `0`, and so does gluing a tube `A × [0, 1]`, with `A` compact of
  curvature at most `0`, along two local isometries `A → X` that need not be injective. So a graph
  of spaces over a locally finite graph whose vertex spaces are complete connected length spaces of
  curvature at most `0`, whose edge spaces are compact ones and whose edge maps are local
  isometries has a total space (GraphsOfSpaces §2.2) of curvature at most `0` with CAT(0) universal
  cover.

This section belongs to CATZeroSpacesPartII, Layers 2, 6, 9 and 13.

*Needs:* 0.6; CATZeroSpaces Layer 1; GraphsOfSpaces §§2.1, 2.2.

### Examples

Free groups and closed hyperbolic surface groups as hyperbolic groups with quasiconvex cyclic
subgroups; `ℤ²` and `BS(1, 2)` as non-hyperbolic test cases; the Salvetti complex of a graph as a
special cube complex; the line and the square tiling of the plane as CAT(0) cube complexes dual to
their walls.

### Dependencies

0.1 needs 0.2 and CoarseGeometryOfGroupsDictionary Layers 1, 2 and 4; 0.2 needs
CoarseGeometryOfGroupsDictionary Layers 1 and 3; 0.3 needs 0.1, 0.2 and
FreeGroupsAndLimitGroups Layer 4; 0.4 needs FreeGroupsAndLimitGroups Layer 4; 0.5 needs 0.1, 0.3
and CoarseGeometryOfGroupsDictionary Layers 4 and 6; 0.6 needs the libraries only; 0.7 needs 0.1
and 0.6; 0.8 needs 0.1 and 0.7; 0.9 needs 0.1, 0.4, 0.6 and 0.7; 0.10 needs 0.6,
CATZeroSpaces Layer 1 and GraphsOfSpaces Layer 2.

## Layer 1: graphs of spaces and hierarchies of spaces

### 1.1 Graph of spaces structures

Define a *graph of spaces structure* on a space `X` (AGM Definition 3.12): a graph of spaces `𝕏`
over a finite connected graph with path-connected vertex and edge spaces, and a homotopy
equivalence from the total space of `𝕏` to `X` (`ContinuousMap.HomotopyEquiv`). The *degenerate*
structure is the one-vertex graph labelled by `X` with the identity. Prove:

- AGM's realization `R(Γ, 𝕏)`, the union of the mapping cylinders of the maps
  `Ψ_v : ⊔_{tgt e = v} X_e → X_v` glued along the identifications `X_e = X_{rev e}` (AGM
  Definition 3.11), is homeomorphic to the total space of GraphsOfSpaces §2.2. Route: both are
  quotients of `(Σ v, X_v) ⊕ (Σ e, X_e × I)`, a semistar being the half-cylinders at `v`, and the
  homeomorphism reparametrizes each cylinder `[0, 1]` as two half-cylinders `[0, 1/2]` and
  `[1/2, 1]`;
- graph of spaces structures can be transported: composing with a homotopy equivalence `X ≃ X'`
  gives a structure on `X'`, and replacing each vertex space by a homotopy equivalent space,
  compatibly with the edge maps up to homotopy, gives a structure on the same `X`
  (GraphsOfSpaces §2.6).

*Needs:* GraphsOfSpaces §§2.1, 2.2, 2.6; Mathlib `ContinuousMap.HomotopyEquiv`.

**Checks.**

- The degenerate structure on `X` has total space `X` itself: the graph has no darts.
- A graph of spaces over the one-edge segment with vertex spaces two points and edge space a point
  has total space an interval, and is a structure on a point; a structure is a homotopy
  equivalence, not a homeomorphism.

### 1.2 The graph of groups of a graph of spaces

Prove (AGM Remark 3.13), for a graph of spaces structure `h` on `X` and a basing `b` of `𝕏`:

- the based graph of groups `b.π₁Graph` (a pre-graph of groups) has fundamental group isomorphic
  to `π₁(X)`, by GraphsOfSpaces §3.3 composed with `h`; the isomorphism class does not depend on
  the basing (GraphsOfSpaces §3.4);
- if every edge map is π₁-injective, `b.π₁Graph` is a graph of groups and every vertex and edge
  space is π₁-injective in `X` (GraphsOfSpaces §5.1), so the vertex and edge groups become
  subgroups of `π₁(X)`, well defined up to conjugacy, and pinned down by a spanning tree;
- conversely, every finite graph of groups is realized by a graph of classifying spaces whose
  total space has the fundamental group of the graph of groups (GraphsOfSpaces §4.2).

*Needs:* 1.1; GraphsOfSpaces §§3.1, 3.3, 3.4, 4.2, 5.1.

**Checks.**

- The torus cut along a meridian: one vertex (an annulus), one edge (a circle), both edge maps
  inducing the identity of `ℤ`, and `π₁ = ℤ ∗_ℤ = ℤ²`.
- The closed disc as the total space of a one-edge graph with vertex spaces an annulus and a
  point and edge space a circle, mapped onto one boundary circle of the annulus and constantly to
  the point (the annulus with a cone on one boundary circle): the edge map to the point is not
  π₁-injective, and the pre-graph of groups `ℤ ∗_ℤ 1`, with boundary maps the identity and
  `ℤ → 1`, has fundamental group `1`. With the disc in place of the annulus the total space is
  the 2-sphere instead.

### 1.3 Hierarchies of spaces

Define (AGM Definition 3.14) a *hierarchy of length `0`* of `X` as its degenerate structure, and a
*hierarchy of length `n`* as a graph of spaces structure on `X` with a hierarchy of length
`n − 1` on each vertex space. Its *levels* are the collections of vertex spaces at each stage, and
the vertex spaces at level `n` are its *terminal spaces*. A hierarchy is *π₁-injective* if every
edge map at every level is π₁-injective. Prove:

- composing the structures, a hierarchy of spaces with π₁-injective edge maps gives, after choosing
  basings and spanning trees, a hierarchy of `π₁(X)` in the sense of 2.2 whose vertex and edge
  groups are the images of the fundamental groups of the vertex and edge spaces (AGM Remark
  3.17);
- conversely every hierarchy of groups of 2.2 is the hierarchy of groups of a hierarchy of spaces
  of classifying spaces (AGM Remark 3.17), by 1.2 at each level. This is where homotopy
  equivalences, rather than homeomorphisms, are needed.

*Needs:* 1.1, 1.2, 2.2.

**Checks.**

- A hierarchy whose graphs of spaces are all degenerate has every level equal to `{X}`; AGM allow
  this, and 2.2 does too.

### 1.4 Cutting along bicollared subspaces

Let `M` be path connected and locally path connected and `N₁, …, Nₖ` pairwise disjoint closed
subspaces, each with a bicollar in the complement of the previous ones meeting the closedness
hypothesis of GraphsOfSpaces §6.1. Prove that cutting successively along `N₁`, then along the
components of `Nᵢ` in the pieces already obtained, gives a hierarchy of spaces of `M` of length `k`
whose edge spaces at level `i` are the components of `Nᵢ` and whose level `i` consists of the path
components of `M` minus the open collars of `N₁, …, Nᵢ` (GraphsOfSpaces §6.1 applied in each
piece, with §6.2 to restore the collars).

Examples (cited, not proved here):

- *Haken manifolds.* A Haken hierarchy (GeometricTopology §8.3, and for compact manifolds with
  boundary patterns GeometricTopology §8.3.1 item 1) is a hierarchy of spaces with incompressible,
  so π₁-injective, edge spaces and terminal spaces balls (AGM Example 3.16).
- *Surfaces.* A closed orientable surface of genus `g ≥ 1` cut along `2g − 1` disjoint
  nonseparating simple closed curves and then along arcs is a hierarchy terminating in discs; in
  group form, 2.3.

*Needs:* 1.3; GraphsOfSpaces §§6.1, 6.2.

**Checks.**

- The core circle of a Möbius band has no bicollar, so it does not cut the band in this sense; its
  boundary-parallel circle does, with vertex spaces an annulus and a Möbius band.

### Examples

The torus and its meridian; Haken hierarchies; the disc with its boundary (a non-π₁-injective
edge map).

### Dependencies

GraphsOfSpaces Layers 2 to 6; GeometricTopology §§8.3, 8.3.1 for the Haken example. Section 1.3
also needs 2.2.

## Layer 2: splittings and hierarchies of groups

### 2.1 Splittings

Define `Splitting G H`, `Splitting.vertexSubgroup` and `Splitting.edgeSubgroup` as in the
Conventions. Prove:

- *the two descriptions agree*: a splitting gives, through the chosen vertices completed to a
  lifting, a finite graph of groups with vertex groups the vertex subgroups, edge groups the
  stabilizers of lifted darts and an isomorphism `π₁Tree ≃* H` that is the inclusion on vertex
  groups (`TauCeti.GTree.Lifting.π₁TreeEquiv`); conversely a finite connected graph of groups
  with an isomorphism `π₁(𝔸, v) ≃* H` gives a splitting of `H` on its Bass–Serre tree
  (`TauCeti.GraphOfGroups.bassSerreTree`; FreeGroupsAndLimitGroups §4.7), with vertex groups the
  images of the vertex groups of `𝔸`;
- *edge groups*: every edge subgroup lies in the vertex subgroups of its two ends up to
  conjugacy in `H`, the edge subgroups of the darts of one orbit are `H`-conjugate, and there are
  finitely many `H`-conjugacy classes of them;
- *one-edge splittings* (FreeGroupsAndLimitGroups §4.5): a splitting with one orbit of geometric
  edges is an amalgam `A ∗_C B` (two vertex orbits) or an HNN extension `A ∗_C` (one vertex
  orbit).

*Needs:* Tau Ceti `TauCeti.GTree`, `TauCeti.GTree.quotient`, `TauCeti.GTree.quotientMap`,
`TauCeti.GTree.Lifting`, `TauCeti.GTree.Lifting.graphOfGroups`,
`TauCeti.GTree.Lifting.π₁TreeEquiv`, `TauCeti.GraphOfGroups.bassSerreTree`,
`TauCeti.GTree.point`; FreeGroupsAndLimitGroups §§4.5, 4.7, 4.8.

**Checks.**

- The degenerate splitting has one vertex, with vertex group `H`, and no edge groups.
- `ℤ = ⟨t⟩` acting on the line by translation: one vertex orbit with trivial vertex group, one
  edge orbit with trivial edge group, the HNN extension `1 ∗_1 = ℤ`.
- `SL(2, ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6` acts on its Bass–Serre tree with two vertex orbits; its edge groups
  are the conjugates of the centre `{±1}`, all equal, so here infinitely many darts have one edge
  group.

### 2.2 Hierarchies, levels and terminal groups

Define `Hierarchy G H`, `Hierarchy.edgeSubgroups`, `Hierarchy.levelSubgroups` and
`Hierarchy.terminalSubgroups`. The *length* is the height of the tree of splittings; the groups at
*level `i`* are the vertex groups of the splittings at depth `i` (AGM Definition 3.5), with a
leaf at depth `j < i` counted again at each level below it, as AGM's degenerate structures do.
Prove:

- the hierarchies of AGM Definition 3.4 of length `n` correspond to hierarchies here of length at
  most `n`, padding with degenerate splittings, with the same edge and terminal groups;
- a hierarchy has finitely many splittings, its edge groups form finitely many conjugacy classes
  in `G`, and its terminal groups finitely many conjugacy classes; every group at every level is
  generated by its terminal groups, edge groups and the elements of `G` acting as stable letters,
  read off the lifting of 2.1;
- *conjugation*: conjugating every tree action by `g ∈ G` turns a hierarchy of `H` into one of
  `gHg⁻¹`, with conjugate edge, level and terminal groups.

*Needs:* 2.1.

**Checks.**

- The leaf hierarchy of `H` has no edge groups and the single terminal group `H`; so "a hierarchy
  terminating in virtually special groups" includes the case that `H` itself is virtually
  special.
- A splitting of `G` with a vertex group `A` and the degenerate splitting of `A` below it has
  the same edge and terminal groups as the splitting alone.

### 2.3 Terminating hierarchies and examples

Define `Hierarchy.TerminatesIn` (AGM Definition 3.7): every terminal group is conjugate in `G` to
a member of a given family. Prove that the following groups have hierarchies terminating in the
trivial group:

- free groups of finite rank, by one splitting as a free product of copies of `ℤ` followed by the
  HNN splittings `ℤ = 1 ∗_1`;
- the fundamental group of a closed orientable surface of genus `g ≥ 1`, as an HNN extension of a
  free group of rank `2g − 1` along `ℤ` (cutting along a nonseparating curve), followed by the free
  group's hierarchy;
- free products and amalgams `A ∗_C B` of groups `A`, `B` with such hierarchies, by
  concatenation;
- `ℤⁿ`, by `n` successive HNN splittings `ℤᵏ = ℤᵏ⁻¹ ∗_{ℤᵏ⁻¹}`.

*Needs:* 2.2; FreeGroupsAndLimitGroups §§4.5, 4.11.

**Checks.**

- `ℤ²` has the hierarchy `ℤ² = ℤ ∗_ℤ` then `ℤ = 1 ∗_1`: its first edge group `ℤ` is normal and
  infinite, as far from malnormal as possible, although its terminal group is trivial.
- A finite group has no splitting with an edge orbit and no fixed vertex (Tau Ceti
  `TauCeti.GTree.isEllipticSubgroup_of_finite`), so its only hierarchies have all splittings with
  a global fixed vertex; it terminates in the trivial group only if it is trivial.

### 2.4 Refinement to one-edge splittings

Prove (AGM Remark 3.8): every hierarchy can be refined to one in which every splitting has at most
one orbit of geometric edges, with the same terminal groups up to conjugacy and with edge groups
conjugates of the original ones. Route: for a splitting with geometric edge orbits
`y₁, …, yₖ`, collapse all orbits but `y₁` (FreeGroupsAndLimitGroups §4.12; Tau Ceti
`TauCeti.GTree.collapse`); the vertex groups of the one-edge splitting are the fundamental groups
of the subgraphs of groups spanned by the other orbits, each of which splits with the remaining
`k − 1` orbits; induct on `k`.

The intermediate vertex groups introduced this way contain the edge groups split off below them.
So a property of an edge group `K` relative to the group `L` it splits that passes from `L` to
subgroups `L' ≤ L` containing `K` survives the refinement. Almost malnormality in `L` passes to
`L'`, and so does undistortedness when `L'` is finitely generated: `|k|_K ≤ c|k|_L + c` and
`|k|_L ≤ c'|k|_{L'}` give an affine bound by `|k|_{L'}`.

*Needs:* 2.1, 2.2; FreeGroupsAndLimitGroups §4.12.

**Checks.**

- The free group `F₂ = ℤ ∗ ℤ` as a two-vertex, one-edge splitting with trivial edge group is
  already one-edge; the rose with two loops and trivial vertex group refines to `ℤ ∗_1` with
  vertex group `ℤ = 1 ∗_1`.

### Examples

Free groups, surface groups and `ℤⁿ` with their hierarchies; `SL(2, ℤ)` as a splitting; the
degenerate hierarchy.

### Dependencies

Tau Ceti's G-trees and graphs of groups; FreeGroupsAndLimitGroups Layer 4.

## Layer 3: induced hierarchies

### 3.1 Induced splittings

Prove (AGM Proposition 3.18, from Bass): for a splitting of `H` and `H₀ ≤˙ H`, restricting the
action to `H₀` (`TauCeti.GTree.comap` along the inclusion) is a splitting of `H₀`, with finitely
many orbits because each `H`-orbit is a union of at most `[H : H₀]` orbits of `H₀`. Its vertex
groups are the groups `gAg⁻¹ ∩ H₀` for vertex groups `A` and `g ∈ H` (of finite index in `gAg⁻¹`),
and its edge groups the groups `C ∩ H₀` for edge groups `C` (`TauCeti.GTree.stabilizer_comap_dart`).
For finitely generated `H₀` of infinite index this is FreeGroupsAndLimitGroups §4.10 on a
minimal subtree.

*Needs:* 2.1; FreeGroupsAndLimitGroups §4.10; Tau Ceti `TauCeti.GTree.comap`,
`TauCeti.GTree.stabilizer_comap_vertex`, `TauCeti.GTree.stabilizer_comap_dart`.

**Checks.**

- `ℤ = 1 ∗_1` acting on the line and `H₀ = 2ℤ`: two orbits of vertices and of edges, trivial
  groups; the quotient is a circle of length 2.
- Finite index is needed for finitely many orbits: for `F₂ = ⟨a⟩ ∗ ⟨b⟩` acting on its Bass–Serre
  tree, the orbits of `⟨a⟩` on the vertices with stabilizer conjugate to `⟨a⟩` are indexed by the
  double cosets `⟨a⟩ \ F₂ / ⟨a⟩`, which are infinitely many (`⟨a⟩ bⁿ ⟨a⟩` for `n ∈ ℤ` are
  distinct).

### 3.2 Induced hierarchies

Prove (AGM Corollary 3.19): for a hierarchy of `G` and `G₀ ⊴˙ G` there is a hierarchy of `G₀` of
the same length each of whose groups at level `i` is `gKg⁻¹ ∩ G₀` for some `K` at level `i` and
`g ∈ G`, and likewise each edge group and each terminal group. `Hierarchy.exists_induced` states
the part about edge groups and terminal groups. Route:
induction on the hierarchy with 3.1, conjugating the hierarchy of `A` (2.2) to obtain one of
`gAg⁻¹` and using `gAg⁻¹ ∩ G₀ = g(A ∩ G₀)g⁻¹`, which needs `G₀` normal.

*Needs:* 2.2, 3.1.

**Checks.**

- For the surface group hierarchy of 2.3 and `G₀` the kernel of the map onto `ℤ/2` sending the
  stable letter to the generator and the free vertex group `A` to `0`, the induced hierarchy of
  `G₀` starts with a splitting with two vertex orbits, with vertex groups `A` and `tAt⁻¹`.
- Normality matters for the stated form: for non-normal `G₀`, `gAg⁻¹ ∩ G₀` need not be conjugate
  in `G` to `A ∩ G₀` (in `S₃` with `A = ⟨(12)⟩`, `G₀ = A`, `g = (13)`).

### Examples

Index-two subgroups of surface groups and of `ℤ ∗ ℤ`.

### Dependencies

Layer 2; FreeGroupsAndLimitGroups §4.10.

## Layer 4: quasiconvex and malnormal hierarchies

### 4.1 Definitions

Define (AGM Definition 3.9 and Remark 3.10; Wise, Definition 11.1):

- `Hierarchy.IsQuasiconvex`: `G` is finitely generated and every edge group is undistorted in
  `G`;
- `Hierarchy.IsMalnormal` and `Hierarchy.IsAlmostMalnormal`: every edge group is (almost)
  malnormal in `G`;
- `Hierarchy.IsLocallyAlmostMalnormal`: every edge group of a splitting of `L` is almost
  malnormal in `L`. This is Wise's condition, and what AGM Remark 6.4 shows suffices.

Prove that malnormal hierarchies are almost malnormal, and almost malnormal hierarchies locally
almost malnormal (malnormality passes to subgroups containing the edge group, 0.3), and that the
refinement of 2.4 preserves all four properties.

*Needs:* 0.1, 0.3, 2.2, 2.4; Tau Ceti `TauCeti.IsTISubgroup`.

**Checks.**

- The hierarchy `ℤ² = ℤ ∗_ℤ` of 2.3 is quasiconvex but not locally almost malnormal: the edge
  group is normal and infinite.
- For genus `g ≥ 2` the surface group hierarchy of 2.3 is quasiconvex and malnormal: the cyclic
  subgroup of a nonseparating simple closed curve is maximal cyclic, hence malnormal
  (0.1), and the free group's edge groups are trivial. For `g = 1` it is
  the hierarchy of `ℤ²` in the previous check.
- Local almost malnormality is strictly weaker. Let `A = ⟨x, y, z⟩ ∗_{⟨x, y⟩} ⟨x, y, w⟩`, free on
  `x, y, z, w`, and `G = A ∗_{⟨x⟩}` with stable letter `t` and `t x t⁻¹ = y`, free on
  `x, z, w, t`. The hierarchy splitting `G` along `⟨x⟩` (malnormal in `G`) and then `A` along
  `D = ⟨x, y⟩` (malnormal in `A`, a free factor of both sides) is quasiconvex and locally
  malnormal, but `D ∩ tDt⁻¹ ∋ y` is infinite with `t ∉ D`, so `D` is not almost malnormal in `G`.

### 4.2 Undistorted groups at all levels

Prove:

- *finite generation of vertex groups*: if `G` is finitely generated and splits as a finite graph
  of groups with finitely generated edge groups, every vertex group is finitely generated. Route:
  write a finite generating set as words in vertex groups and stable letters; the vertex groups
  `A_v⁰` generated by the edge groups at `v` and the finitely many letters from `A_v` give a
  graph of groups whose fundamental group maps onto `G`, injectively by the normal form theorem
  (FreeGroupsAndLimitGroups §4.3), and `A_v⁰ = A_v` by normal forms again;
- `Hierarchy.IsQuasiconvex.isUndistorted` (AGM Corollary 3.21): every group at every level of a
  quasiconvex hierarchy is undistorted in `G`. Route: induction on levels with the previous item and
  0.3 (AGM Lemma 3.20), which needs finitely generated vertex groups, and the transfer of
  undistortedness below;
- (AGM Lemma 3.22) the hierarchy induced by a quasiconvex hierarchy on `G₀ ⊴˙ G` (3.2) is
  quasiconvex: finite-index subgroups are undistorted, and `gKg⁻¹ ∩ G₀` has finite index in the
  undistorted `gKg⁻¹`.

AGM's quasiconvexity asks instead that every edge group of a splitting of `L` be undistorted in
`L`, for finitely generated `G`. Prove that the two agree for finitely generated `G`, using the
second item: if every edge group is undistorted in `G`, then every group `L` at every level is
undistorted in `G`, hence finitely generated, and an edge group `K ≤ L` undistorted in `G` is
undistorted in `L` (the word metric of `L` dominates a multiple of that of `G` on `L`); conversely,
under AGM's condition the induction of the second item gives that each `L` is undistorted in `G`,
and an edge group undistorted in `L` is then undistorted in `G`.

*Needs:* 0.1, 0.3, 4.1; FreeGroupsAndLimitGroups §§4.3, 4.5.

**Checks.**

- `BS(1, 2) = ⟨a⟩ ∗_{⟨a⟩}`, with the inclusions `a ↦ a` and `a ↦ a²`: the edge group is distorted
  in `G` and so is the vertex group; the hierarchy is not quasiconvex.
- Finite generation of the edge groups is needed in the first item: `BS(1, 2) = ℤ[1/2] ⋊ ℤ` is
  the HNN extension of `ℤ[1/2]` along itself by multiplication by `2`, a splitting of a finitely
  generated group with infinitely generated vertex group.

### 4.3 Separable quasiconvex subgroups are virtually malnormal

Prove:

- `exists_finiteIndex_isAlmostMalnormal_subgroupOf` (Haglund–Wise 2012, Lemma 9.1): a separable
  quasiconvex subgroup `H` of a hyperbolic group lies in a finite-index `K` in which it is almost
  malnormal. Route: there are finitely many double cosets `Hg₁H, …, HgₘH` with `gᵢ ∉ H` and
  `H ∩ gᵢHgᵢ⁻¹` infinite (the double coset bound of 0.3); separability gives a finite-index `K ⊇ H`
  avoiding every `gᵢ` (0.4); for `k ∈ K − H` with `H ∩ kHk⁻¹` infinite, `k ∈ HgᵢH` for some `i`, so
  `gᵢ ∈ HkH ⊆ K`, a contradiction;
- `exists_finiteIndex_isTISubgroup_subgroupOf` (AGM Proposition 3.27): if moreover `G` is
  virtually torsion-free, `H` is virtually malnormal. Route: intersect `K` with a torsion-free
  finite-index `G₁`; `H ∩ G₁ ∩ K` is almost malnormal in `G₁ ∩ K` (0.3,
  AGM Lemma 3.24) and its finite intersections with conjugates are torsion-free, hence trivial;
- `IsVirtuallyConvexInRAAG.exists_finiteIndex_isTISubgroup_subgroupOf` (AGM Corollary 3.29): in a
  hyperbolic virtually compact special group every quasiconvex subgroup is virtually malnormal,
  since it is separable (0.9, AGM Theorem 3.28) and the group is virtually torsion-free (0.9).

The first item is the case without peripheral subgroups of the relative form, Hruska–Wise 2009,
Theorem 9.3, which RelativelyHyperbolicGroupsAndDehnFilling §7.3 states.

*Needs:* 0.1, 0.3, 0.4, 0.9, 4.1.

**Checks.**

- In `G = ℤ/2 × F₂` the subgroup `H = ℤ/2 × ⟨a⟩` is almost malnormal and not malnormal: the
  central `ℤ/2` lies in every conjugate. Its intersection `⟨a⟩` with the torsion-free `F₂` is
  malnormal in `F₂`. Virtual torsion-freeness is what converts "almost malnormal" into
  "malnormal".
- `H = ⟨a, bab⁻¹⟩ ≤ F₂` is quasiconvex and separable (free groups are LERF), and not almost
  malnormal: `H ∩ bHb⁻¹ ⊇ ⟨bab⁻¹⟩`. In the fibre product of its Stallings graph with itself the
  only off-diagonal components with infinite fundamental group give the double cosets `HbH` and
  `Hb⁻¹H`, so `H` is almost malnormal in the index-two kernel of `F₂ → ℤ/2`, `a ↦ 0`, `b ↦ 1`,
  which contains `H` and excludes `b^{±1}`.

### 4.4 Virtually malnormal hierarchies

Prove:

- `Hierarchy.exists_isTISubgroup_induced`: let `G` be hyperbolic and virtually torsion-free, with
  a quasiconvex hierarchy all of whose edge groups are separable in `G`. Then there is `G₀ ⊴˙ G`
  such that for every finite-index `G' ≤ G₀`, every edge group `K` and every `g ∈ G`,
  `gKg⁻¹ ∩ G'` is malnormal in `G'`; so for normal `G'` the induced hierarchy of 3.2 is malnormal,
  and (4.2) quasiconvex. Route (AGM, proof of Theorem 3.30): the edge groups form finitely many
  conjugacy classes (2.2), each undistorted (4.1), hence quasiconvex, and virtually malnormal by
  4.3 (AGM Proposition 3.27); take `G₀` the normal core of the intersection of the finitely many
  finite-index subgroups obtained; malnormality passes to smaller finite-index subgroups
  (0.3) and is preserved by the conjugation automorphisms of `G₀`. This is
  the form used for a group whose virtual compact specialness is being proved, as in AGM's proof of
  Theorem 10.2 and Agol 2013, Theorem A.42, where the group is hyperbolic and virtually
  torsion-free (AGM Proposition 10.7) and the edge group is quasiconvex and separable;
- `IsVirtuallyConvexInRAAG.exists_isTISubgroup_induced` (AGM Theorem 3.30): the same for every
  quasiconvex hierarchy of a hyperbolic virtually compact special group, which is virtually
  torsion-free with all quasiconvex subgroups separable (4.3, 0.9).

*Needs:* 0.3, 0.9, 3.2, 4.2, 4.3.

**Checks.**

- For the surface hierarchy of genus `g ≥ 2` (already malnormal), `G₀ = G` works.
- `G = ℤ/2 × F₂ = (ℤ/2 × ⟨a⟩) ∗_{ℤ/2} (ℤ/2 × ⟨b⟩)`: the edge group is central, so not malnormal;
  `G₀ = F₂` works, its induced splitting being `⟨a⟩ ∗ ⟨b⟩` up to conjugacy, with trivial edge
  groups.

### Examples

Surface group hierarchies (malnormal); `ℤ²` (not); `⟨a, bab⁻¹⟩ ≤ F₂` made almost malnormal in an
index-two subgroup.

### Dependencies

Layers 2 and 3; §§0.1, 0.3, 0.4 and 0.9.

## Layer 5: fully P-elliptic hierarchies

### 5.1 P-elliptic hierarchies

For a family `P` of subgroups of `G`, define (AGM Definition 3.31): a hierarchy is *`P`-elliptic*
if for every group `L` of the hierarchy, with its splitting, every `G`-conjugate `P'` of a member
of `P` with `P' ≤ L` fixes a vertex of the tree of the splitting of `L`
(`TauCeti.GTree.IsEllipticSubgroup`; equivalently, it is `L`-conjugate into a vertex group); and
*fully `P`-elliptic* (`Hierarchy.IsFullyElliptic`, for a family indexed by a type) if moreover,
for every `G`-conjugate `P'` of a member of `P` and every edge group `E` at any level
(`Hierarchy.edgeSubgroups`), either `P' ∩ E` is finite or `P' ≤ E`. Since
`P'` ranges over all `G`-conjugates, the condition is the same for the `G`-conjugates of the edge
groups. Define `(G₀, P₀) ⊴˙ (G, P)` as in the Conventions.

*Needs:* 2.2, 3.2; Tau Ceti `TauCeti.GTree.IsEllipticSubgroup`.

**Checks.**

- With `P = ∅` every hierarchy is fully `P`-elliptic.
- For the HNN hierarchy `ℤ² = ℤ ∗_ℤ` and `P = {ℤ²}`, the hierarchy is not `P`-elliptic: `ℤ²`
  acts on the line without a fixed vertex.

### 5.2 Passing to finite index

Prove (AGM Lemma 3.32): if `(G₀, P₀) ⊴˙ (G, P)` and `G` has a fully `P`-elliptic hierarchy, the
induced hierarchy of `G₀` is fully `P₀`-elliptic. AGM call this straightforward; the following
route is this roadmap's. A `G₀`-conjugate of a member of `P₀` is `P'' ∩ G₀` for a `G`-conjugate
`P''` of a member of `P`. If `P''` is finite it fixes a vertex of every tree
(`TauCeti.GTree.isEllipticSubgroup_of_finite`). Otherwise show by induction on the level that if
`P'' ∩ G₀` lies in a group `hLh⁻¹ ∩ G₀` of the induced hierarchy, then `P'' ≤ hLh⁻¹`: by
induction `P''` lies in the group one level up and, by `P`-ellipticity, fixes a vertex `w` of its
tree; the infinite group `P'' ∩ G₀` fixes `w` and the vertex `v` with stabilizer `hLh⁻¹`, so if
`v ≠ w` it lies in the edge group `E` of the first edge from `v` towards `w`; full ellipticity gives
`P'' ≤ E`, so `P''` fixes `v`. Hence `P'' ∩ G₀` fixes a vertex whenever `P''` does. The edge group
dichotomy for `P'' ∩ G₀` and `E ∩ G₀` follows from that for `P''` and `E`.

*Needs:* 3.2, 5.1.

**Checks.**

- With `P` the family of one infinite cyclic subgroup of a surface group, and the surface
  hierarchy cutting along a curve representing it, the hierarchy is fully `P`-elliptic, and so
  are its induced hierarchies.

### 5.3 Malnormal relative hierarchies

Prove `IsVirtuallyConvexInRAAG.exists_isFullyElliptic_induced` (AGM Theorem 3.33): let `G` be
hyperbolic and virtually compact special, `P` a finite family of subgroups with `(G, P)` relatively
hyperbolic (0.5), which for hyperbolic `G` means that the members of `P` are quasiconvex and form an
almost malnormal collection (0.5; AGM Theorem 2.6), the form the Lean statement uses, and let `G`
have a quasiconvex fully `P`-elliptic hierarchy terminating in `P`. Then there is
`(G₀, P₀) ⊴˙ (G, P)` such that for every `(G', P') ⊴˙ (G, P)` with `G' ≤ G₀` the induced hierarchy
is quasiconvex, malnormal, fully `P'`-elliptic and terminates in `P'`. The Lean statement records of
the induced hierarchy that each of its edge groups is `gKg⁻¹ ∩ G'` for an edge group `K` and `g ∈ G`
(3.2), and takes for `P'` all the groups `gPg⁻¹ ∩ G'`, not one from each `G'`-conjugacy class, which
changes neither full ellipticity nor termination. Route: 4.4 for `G₀`; 4.2 and 0.3 for `G'`; 5.2;
the terminal groups of the induced hierarchy are among the conjugates of members of `P'` (3.2),
which is termination in `P'`.

*Needs:* 0.1, 0.3, 0.5, 4.4, 5.2.

**Checks.**

- With `P = ∅`, the hierarchy terminates in `∅` only if it has no terminal groups, which never
  happens: the theorem is about nonempty `P`.

### Examples

Surface groups relative to a boundary-parallel cyclic subgroup, with the hierarchy cutting along
it.

### Dependencies

Layers 3 and 4; §§0.1, 0.3 and 0.5.

## Layer 6: cube complexes, hyperbolicity and QVH

### 6.1 Cutting and gluing nonpositively curved cube complexes

Prove:

- *cutting*: let `P` be an embedded two-sided hyperplane of an NPC cube complex `Q`, so that
  `N°(P) ≅ P × (−1, 1)` and the inclusion extends to `φ : P × [−1, 1] → Q` (Haglund–Wise 2012,
  Section 6). Then `X = Q − N°(P)` is a locally convex subcomplex: a cube of `Q` spanned at a vertex
  by edges not dual to `P` does not meet `P`, since the hyperplanes crossing a cube are those dual
  to its edges at any corner. The restrictions of `φ` to `P × {±1}` are local isometries into `X`.
  Route: lift to the universal cover `Q̃` (0.6); a lift `P̃` of `P` is a hyperplane of the CAT(0)
  cube complex `Q̃` whose carrier is a convex subcomplex isomorphic to `P̃ × [−1, 1]` (0.7), so
  `P̃ × {±1}` is a convex subcomplex of `Q̃` and its inclusion a local isometry (0.7), with image in
  the preimage of `X`; a local isometry into `Q̃` with image in a subcomplex is a local isometry
  into that subcomplex, and being a local isometry is a condition on links, preserved by the
  covering maps (0.6), so it descends to `P × {±1} → X`. `Q` is homeomorphic to the total space of
  the graph of spaces (GraphsOfSpaces §2.2) with edge space `P`, vertex spaces the components of `X`
  and edge maps `φ` on `P × {±1}`; the graph is a single edge if `P` separates and a loop otherwise;
  the edge maps are π₁-injective (0.7), and 1.2 gives `π₁Q` as an amalgam or HNN extension over
  `π₁P`;
- *gluing* (Haglund–Wise 2012, discussion after Theorem 8.2): for NPC cube complexes `A`, `B`, `C`
  and local isometries `C → A`, `C → B`, the complex `A ∪ (C × [−1, 1]) ∪ B` is NPC and `C × {0}` is
  an embedded two-sided hyperplane whose cutting returns `A ⊔ B`; likewise `A ∪ (C × [−1, 1])` for
  two local isometries `C → A`. Route: the link of a vertex of `A` in the glued complex is the link
  in `A` with cones on the links of the preimages in `C`, attached along full subcomplexes because
  the maps are local isometries, and a flag complex with a cone attached along a full subcomplex is
  flag (0.6); this is the cubical form of the gluing of a tube along local isometries of 0.10.

*Needs:* 0.6, 0.7, 0.10, 1.2.

**Checks.**

- The square torus cut along a hyperplane is an annulus `S¹ × [0, 1]`, and gluing its two
  boundary circles back by the identity via `C × [−1, 1]` returns a torus; `π₁ = ℤ ∗_ℤ = ℤ²`.
- Gluing along a map that is a combinatorial immersion but not a local isometry can break
  nonpositive curvature: two squares glued along two consecutive edges of each other's boundary.

### 6.2 The hyperplane hierarchy of a cube complex

Prove (AGM Example 3.15, for special complexes): let `X` be a compact NPC cube complex all of whose
hyperplanes are embedded and two-sided, with hyperplanes ordered `H₁, …, Hₙ`. Cutting
successively along `H₁`, then along the components of `Hₖ` in the pieces already obtained, gives a
hierarchy of spaces of length `n` whose level `k` consists of the components of
`X − ⋃_{i ≤ k} N°(Hᵢ)`, whose edge spaces at level `k` are the components of
`Hₖ − ⋃_{i < k} N°(Hᵢ)`, and whose terminal spaces are points. Route: each piece is a locally
convex subcomplex (6.1), whose hyperplanes are the components of its intersections with the
`Hₖ`, again embedded and two-sided, so 6.1 applies at each step; every edge of `X` is dual to
some `Hᵢ`, so the last pieces are vertices. All edge maps are local isometries, so π₁-injective,
and 1.3 gives a hierarchy of `π₁X` terminating in the trivial group. If `π₁X` is hyperbolic the
hierarchy is quasiconvex: each edge group acts cocompactly on a convex subcomplex of the universal
cover, so is quasiconvex (0.7). Deduce:

- the case of compact special `X`, whose hyperplanes are embedded and two-sided by definition
  (0.6);
- (Wise, remark in the proof of Theorem 11.2, from Haglund–Wise) a compact special `X` with `π₁X`
  hyperbolic has a finite special cover whose hyperplane hierarchy is malnormal and quasiconvex.
  Route: take `G₀ ⊴˙ π₁X` from 4.4 for the hierarchy above and the cover `X₀` with `π₁X₀ = G₀`,
  special as a cover of a special complex (0.6). The hyperplanes of `X₀` over `Hₖ` are the
  elevations of `Hₖ`, and cutting along all of them at level `k` gives a hierarchy of spaces of `X₀`
  whose hierarchy of groups is the hierarchy induced on `G₀` (3.1, 3.2); its edge groups are
  malnormal in `G₀` (4.4), hence in each piece. The identification of the two hierarchies is this
  roadmap's.

*Needs:* 0.6, 0.7, 1.3, 2.2, 3.2, 4.4, 6.1.

**Checks.**

- The square torus with its two hyperplanes gives the hierarchy `ℤ² = ℤ ∗_ℤ`, `ℤ = 1 ∗_1` of 2.3:
  specialness gives a hierarchy, not a malnormal one.
- For the Salvetti complex of `F₂`, a rose with two edges, the two hyperplanes are the midpoints
  of the edges, and the hierarchy is `F₂ = ℤ ∗_1`, `ℤ = 1 ∗_1`.

### 6.3 Hyperbolicity of almost malnormal hierarchies

Prove `Hierarchy.isHyperbolicGroup`: a group with a quasiconvex locally almost malnormal hierarchy
whose terminal groups are hyperbolic is hyperbolic. Route: refine to one-edge splittings (2.4, which
preserves the hypotheses by 4.1) and induct from the leaves. At a splitting `L = A ∗_C B` the groups
`A`, `B` are hyperbolic by induction and undistorted in `G` (4.2), so `C` is undistorted, hence
quasiconvex, in `A` and `B` (4.2, 0.1), and almost malnormal in `A` since it is in `L`; 0.3
(malnormal amalgams, Kapovich's almost malnormal form) makes `L` hyperbolic. At `L = A ∗_C` with
stable letter `t` and `tCt⁻¹ ≤ A`, almost malnormality of `C` in `L` gives the conjugate separation
of the pair `(C, tCt⁻¹)` in `A` required by the HNN item of 0.3: `C ∩ a tCt⁻¹ a⁻¹` is finite because
`at ∉ C`, `C ∩ aCa⁻¹` is finite for `a ∉ C`, and `tCt⁻¹ ∩ a tCt⁻¹ a⁻¹ = t(C ∩ t⁻¹at C t⁻¹a⁻¹t)t⁻¹`
is finite for `a ∉ tCt⁻¹`. Wise (after Definition 11.1) attributes the statement to Bestvina–Feighn
without a proof; the derivation of conjugate separation here is this roadmap's.

*Needs:* 0.1, 0.3, 2.4, 4.1, 4.2.

**Checks.**

- `ℤ² = ℤ ∗_ℤ`: quasiconvex in the sense of undistorted edge groups, terminal groups `1`, not
  hyperbolic; almost malnormality is what fails.
- `BS(1, 2)`: the edge group is almost malnormal in neither sense and distorted.

### 6.4 The class QVH

Define `IsQVH` (Agol 2013, Definition 2.6; AGM Definition 10.1; both cite Wise's Definition 11.5
for it): the smallest class of hyperbolic groups containing the trivial group, closed under
hyperbolic amalgams `A ∗_B C` and HNN extensions `A ∗_B` with `B` finitely generated and
undistorted in the result, and under hyperbolic finite-index overgroups. The Lean form is relative
to an ambient group `G`, with finite graphs of groups in place of one-edge splittings; prove that
`IsQVH G ⊤` is equivalent to Agol's definition for `G` (by 2.4 and 4.1, and since every derivation
stays among subgroups of `G`). Define also `IsWeakQVH`, this roadmap's *weak QVH*: the smallest
class of groups closed under the same operations, without the requirement that its members be
hyperbolic. Prove:

- `isQVH_iff_isWeakQVH`: a hyperbolic group is in QVH if and only if it is in weak QVH.
  "Only if" is immediate. For "if", induct on the derivation in weak QVH with the statement "if
  the group is hyperbolic, it is in QVH": at a splitting of a hyperbolic group over undistorted edge
  groups the vertex groups are undistorted (4.2), hence hyperbolic (0.1),
  and a finite-index subgroup of a hyperbolic group is hyperbolic. The two classes differ off
  hyperbolic groups (Checks);
- `IsQVH.of_surjective` (Agol 2013, Lemma 2.8): if `φ : G' → G` is onto with finite kernel and `G`
  is in QVH, so is `G'`. Route: Agol's induction over the defining operations; preimages of
  amalgams and HNN extensions under `φ` are amalgams and HNN extensions over the preimages, which
  are undistorted since `φ` is a quasi-isometry, and finite groups are finite-index overgroups of
  `1`;
- a hyperbolic group with a quasiconvex hierarchy terminating in groups in QVH is in QVH, by
  induction with 4.2 (vertex groups are undistorted, hence hyperbolic,
  0.1);
- the fundamental group of a compact special cube complex with hyperbolic fundamental group is in
  QVH (6.2 and the previous item); so every hyperbolic virtually compact special group is in QVH.

The converse, that every group in QVH is virtually compact special (Wise, Theorem 13.3; AGM
Theorem 10.2), needs the malnormal special quotient theorem and is
CubulatedHyperbolicGroupsAreVirtuallySpecial's.

*Needs:* 0.1, 2.1, 2.4, 4.1, 4.2, 6.2, 6.3.

**Checks.**

- Finite groups are in QVH: `1` has finite index in them.
- `ℤ²` is in weak QVH and not in QVH: `ℤ = 1 ∗_1` and `ℤ² = ℤ ∗_ℤ` with `ℤ` finitely
  generated and undistorted, but `ℤ²` is not hyperbolic. So `isQVH_iff_isWeakQVH` needs
  hyperbolicity.

### 6.5 Virtual torsion-freeness

Prove `Splitting.isVirtuallyTorsionFree` (AGM Lemma 10.6): a finite graph of groups with finite edge
groups and virtually torsion-free vertex groups has virtually torsion-free fundamental group. Route
(AGM): choose torsion-free `N_v ⊴˙ A_v`; they meet the finite edge groups trivially, so the
quotients `A_v ⧸ N_v` form a finite graph of finite groups and the vertex maps induce a surjection
`q` of fundamental groups; a torsion element is conjugate into a vertex group (Tau Ceti
`TauCeti.GraphOfGroups.π₁.exists_vertexHom_eq_of_isOfFinOrder`) and `A_v → A_v ⧸ N_v` has
torsion-free kernel, so `ker q` is torsion-free; the target is virtually free (0.4), and the
preimage of a free finite-index subgroup is torsion-free of finite index.

*Needs:* 0.4, 2.1; Tau Ceti `TauCeti.GraphOfGroups.π₁.exists_vertexHom_eq_of_isOfFinOrder`.

**Checks.**

- `ℤ/2 ∗ ℤ/3 = PSL(2, ℤ)`: finite vertex groups, trivial edge group, virtually free.
- Finiteness of edge groups is used: with infinite edge groups the quotient graph of groups need
  not have injective boundary maps after dividing by `N_v`.

### 6.6 Quasiconvexity through a peripheral structure

Let `G` be hyperbolic and `P` a finite family of subgroups with `(G, P)` relatively hyperbolic
(0.5), that is, an almost malnormal collection of quasiconvex subgroups (0.5). Prove
(Martínez-Pedroza 2012, Theorem 1.1 (2), for the structures `∅ ⊆ P`): a subgroup `H` that is
relatively quasiconvex in `(G, P)` (0.5), and whose intersections `H ∩ gQg⁻¹` with the conjugates of
the members `Q` of `P` are quasiconvex in `G`, is quasiconvex in `G`. Here `G` is hyperbolic
relative to `∅` (0.5), and relative quasiconvexity for `∅` is quasiconvexity (0.5). The statement
belongs to the theory of relative quasiconvexity, RelativelyHyperbolicGroupsAndDehnFilling Layer 6.

*Needs:* 0.5; CoarseGeometryOfGroupsDictionary §4.2.

**Checks.**

- The hypothesis on the intersections is needed. `F(a, b)` is hyperbolic relative to `(F(a, b))`
  (0.5), and for that structure every subgroup is relatively quasiconvex (0.5), among them the
  commutator subgroup, which is not finitely generated, hence not quasiconvex; its intersection with
  the peripheral subgroup is itself.

### 6.7 Quasiconvex subgroups of almost malnormal splittings

Let `G` split as a finite graph of groups with Bass–Serre tree `T`, vertex groups `G_v` and, for
each vertex `v` of the quotient graph, the family `E_v` of edge groups at `v`, one for each dart of
the quotient graph at `v` (Conventions). Define (Bigdely–Wise 2013, Definition 0.1, for hyperbolic
vertex groups with no peripheral subgroups): `H ≤ G` is *tamely generated*
(`Splitting.IsTamelyGenerated`) if there is an `H`-invariant subtree `T' ⊆ T` with finitely many
`H`-orbits of vertices and edges such that, for each vertex `w` of `T'`, the stabilizer `H_w` is
quasiconvex, that is, undistorted, in the hyperbolic stabilizer `G_w`. The Lean form gives `T'` by
its vertex set, nonempty and convex (TauCeti `TauCeti.SerreGraph.IsConvex`), its edges being the
darts joining two of its vertices. Bigdely and Wise phrase this as a finite subgraph of groups of
the induced graph of groups with the same fundamental group, which is the quotient `H \ T'`. Define
also (Bigdely–Wise 2013, Definition 2.1) *fine-graph relative quasiconvexity*: for `G` hyperbolic
relative to `P` in the graph form of CoarseGeometryOfGroupsDictionary §6.2, witnessed by a fine
hyperbolic graph `K`, a subgroup `H` is relatively quasiconvex if `K` has a nonempty connected
`H`-cocompact quasi-isometrically embedded subgraph.

Prove:

- fine-graph relative quasiconvexity does not depend on `K` and agrees with Osin's relative
  quasiconvexity (0.5). Bigdely and Wise cite this from Martínez-Pedroza–Wise 2011 (before their
  Definition 2.1);
- (Bigdely–Wise 2013, Corollary 1.6 and Theorem 2.6, the case where each `G_v` is hyperbolic
  relative to `E_v`) if each `G_v` is hyperbolic relative to `E_v`, then `G` is hyperbolic relative
  to the family `P` obtained from the union of the `E_v` by omitting repeated conjugacy classes, and
  every tamely generated `H` whose vertex stabilizers `H_w` are relatively quasiconvex in
  `(G_w, E_w)` is relatively quasiconvex in `(G, P)`. Route (Bigdely–Wise's, from the proof of their
  Theorem 1.4): take `(G_v; E_v)`-graphs `K_v` in which every member of `E_v`, finite ones included,
  is the stabilizer of a chosen vertex (Bigdely–Wise 2013, Definition 1.1: a graph of
  CoarseGeometryOfGroupsDictionary §6.2 has the infinite members as vertex stabilizers, and finite
  members are added as in their Technical Remark 1.2, which cites Martínez-Pedroza–Wise 2011), the
  tree of graphs `K` over `T` with vertex graphs the translates of the `K_v` and, for each edge `e`
  of `T`, one edge joining the chosen vertices with stabilizer `G_e` of its two end graphs, and let
  `K̄` be `K` with these edges contracted; every embedded cycle of `K̄` lies in one vertex graph, so
  `K̄` is fine (CoarseGeometryOfGroupsDictionary §6.1) and hyperbolic, with finitely many orbits of
  edges, finite edge stabilizers, and the conjugates of members of `P` as infinite vertex
  stabilizers. For `H`, choose `H_w`-cocompact quasi-isometrically embedded subgraphs `L_w ⊆ K_w`
  for representatives `w` of the `H`-orbits of vertices of the minimal `H`-subtree, containing the
  ends of its edges; the union of their `H`-translates and those edges is quasi-isometrically
  embedded in `K̄`, as a tree of quasi-isometrically embedded subgraphs;
- `Splitting.IsTamelyGenerated.isUndistorted` (Bigdely–Wise 2013, Theorem 4.12, with no peripheral
  subgroups, where their totality condition is vacuous): let `G` be hyperbolic, with edge groups
  quasiconvex in `G` and each `E_v` an almost malnormal collection in `G_v`. Then every tamely
  generated subgroup of `G` is quasiconvex. The Lean statement writes the collection hypothesis on
  the tree: distinct darts of `T` with a common target have stabilizers with finite intersection,
  which says the same, since the darts with target a vertex `gv` form one `gG_vg⁻¹`-orbit for each
  member of `E_v`. Route (Bigdely–Wise's three steps, in which Yang's Theorem 4.7 is replaced by its
  hyperbolic cases in 0.5):
  - the vertex groups are undistorted (4.2), hence quasiconvex and hyperbolic, and the members of
    `E_v` are quasiconvex in `G_v` (0.1); so `G_v` is hyperbolic relative to `E_v`, whose finite
    members play no role (0.5), and each `H_w` with `w ∈ T'` is relatively quasiconvex in
    `(G_w, E_w)` (0.5);
  - by the previous item, `H` is relatively quasiconvex in `(G, P)`;
  - for an edge group `K` at `v` and `g ∈ G`, the group `H ∩ gKg⁻¹` fixes the edge `ge`, so it
    equals `gKg⁻¹ ∩ H_u` for the vertex `u` of `T'` nearest to `gv`, whose `H`-stabilizer contains
    that of `gv`. Both are quasiconvex in `G` (0.1, `H_u` being quasiconvex in the quasiconvex
    `G_u`), so their intersection is quasiconvex (0.1). So 6.6, applied to the structure `(G, P)` of
    the previous item, makes `H` quasiconvex.

  The nearest-vertex step in the third item is this roadmap's; Bigdely and Wise intersect with
  `H_{gv}` directly.

Bigdely and Wise note after Definition 0.1 that a finitely generated `H` with finitely many
`H`-orbits of vertices of `T` with nontrivial `H`-stabilizer, each quasiconvex in its vertex
group, is tamely generated, and that the converse fails; Hsu and Wise state the criterion (their
Proposition 6.11) with that sufficient condition.

*Needs:* 0.1, 0.5, 2.1, 4.2, 6.6; CoarseGeometryOfGroupsDictionary §§6.1, 6.2; Tau Ceti
`TauCeti.SerreGraph.IsConvex`.

**Checks.**

- The converse of Bigdely and Wise's sufficient condition fails: `G = (ℤ/2 × ℤ) ∗_{ℤ/2} (ℤ/2 × ℤ)`
  over the central `ℤ/2` is `ℤ/2 × F₂`, hyperbolic, with a finite edge group. Its subgroup
  `H = ℤ/2` fixes every vertex of `T`, so infinitely many `H`-orbits of vertices have nontrivial
  stabilizer, but `H` is tamely generated, with `T'` a single vertex.
- A vertex group `G_v` is tamely generated, with `T' = {v}`, and quasiconvex, as the route shows
  directly.

### Examples

The square torus and the rose; finite groups in QVH; `PSL(2, ℤ)`; `F(a, b)` relative to itself for
6.6; free products for 6.7.

### Dependencies

Layers 0, 1, 2 and 4; CoarseGeometryOfGroupsDictionary Layers 4 and 6.

## Layer 7: the Haglund–Wise combination theorem

Throughout, `X` is a compact NPC cube complex, "special" is that of 0.6, and covers are finite
unless said otherwise.

### 7.1 Elevations, wall projections and embedding radii

Define (Haglund–Wise 2012, Definitions 3.14, 3.17 and 4.4): the *wall projection*
`WProj_X(A → B)` of a subcomplex `A` onto a subcomplex `B`, the union of the vertices of `B` and
the cubes of `B` all of whose edges are parallel to edges of `A`, and *trivial* wall projection
(every closed loop in it is null-homotopic in `X`); *elevations* of a map `A → X` to a cover
`X̄ → X`, the components of the fibre product; the *`R`-thickening* `Y⁺ᴿ` of a local isometry
`Y → X`, the quotient by `π₁Y` of the combinatorial `R`-neighbourhood of `Ỹ` in `X̃`, and
*`R`-embeddings*; the injectivity radius and hyperplane embedding radius of `X`. Prove:

- (Lemma 3.16) the canonical retraction `C(A, B) → A` of 0.9 maps the preimage of a subcomplex `D`
  of the special complex `B` into `WProj_B(D → A)`;
- (Remark 3.15) wall projections onto locally convex subcomplexes are locally convex;
- (Lemmas 4.5 and 4.8) intersections of `R`-embedded locally convex subcomplexes with connected
  intersection are `R`-embedded, the thickening of the intersection being a component of the
  intersection of thickenings (through the Helly property, 0.7), and elevations of `R`-embeddings
  are `R`-embeddings;
- (Lemma 4.9 and Corollary 4.10) for special `X` and a compact local isometry `Y → X`, every
  `R` has a finite cover beyond which all elevations of `Y` are `R`-embeddings (canonical
  completion of `Y⁺ᴿ → X`); hence virtually high injectivity and hyperplane embedding radius;
- (Lemmas 4.6, 4.7 and 4.11) loops of small radius are null-homotopic when the injectivity radius
  is large; a short local geodesic leaving a hyperplane carrier and returning bounds its
  embedding radius; unions of `R`-embedded locally convex subcomplexes meeting suitably are
  `R`-embedded.

*Needs:* 0.7, 0.9, 6.1.

**Checks.**

- Haglund–Wise 2012, Figure 5: an interval `A` of length 3 can have wall projection all of a
  circle `B`; trivial wall projection is a real condition.

### 7.2 Quasiconvex amalgams of subcomplexes

For `X̃` δ-hyperbolic, prove (Haglund–Wise 2012, Lemmas 4.12–4.14 and Corollary 4.15): there are
constants such that for locally convex `A`, `B` with a component `C` of `A ∩ B`, if `A` and `B` have
large embedding radius then the map `A ∪_C B → X` is π₁-injective and factors through a compact
local isometry `T → X` with `A ∪_C B → T` a π₁-isomorphism and every point of `T` within bounded
distance of `A ∪_C B`; for special `X`, `T` embeds in a finite cover as a wall-injective locally
convex subcomplex that is the union of thickenings of `A` and `B` with connected intersection.
Route: a line or tree of convex subcomplexes with far-apart consecutive intersections maps
bilipschitz to `X̃` (local-to-global for quasi-geodesics, 0.2), so the
union is quasiconvex, and its convex hull lies in a bounded neighbourhood
(0.7); then canonical completion (7.1).

*Needs:* 0.2, 0.7, 7.1.

**Checks.**

- Without hyperbolicity the conclusion fails: in the one-square torus the `a`-circle `A` and the
  `b`-circle `B` are locally convex and meet in the vertex `C`, and `A ∪_C B` is a wedge of two
  circles with `π₁ = ℤ ∗ ℤ`, which does not inject into `ℤ²`; passing to covers to enlarge the
  embedding radii does not help, as the elevations still meet in a point.

### 7.3 Virtually connected intersection

Prove (Haglund–Wise 2012, Theorem 4.25 and Corollary 4.26): for a compact special `X` with `X̃`
δ-hyperbolic and compact local isometries `B₀, …, Bₙ → X` through which an injective `A → X`
factors, there is a finite cover with an elevation of `A` at which the elevations of the `Bⱼ` are
injective and every subcollection of them has connected intersection. Route: Haglund–Wise's
induction through synchronized pairs (their Definition 4.21, Lemmas 4.20, 4.23 and 4.24),
separating a subcomplex from the components of an intersection that miss it by canonical
completion.

*Needs:* 7.1, 7.2.

**Checks.**

- In a cover of a rose with two petals, two elevations of the `a`-circle and the `b`-circle can
  meet in two points; passing to a further cover separates the components.

### 7.4 Trivial wall projections

Prove (Haglund–Wise 2012, Lemma 5.5, Theorem 5.3 and Corollary 5.8): let `X` be compact virtually
special with `π₁X` hyperbolic, and `A → X` a compact local isometry with `π₁A` malnormal in
`π₁X`. Then there is a finite cover `A₀ → A` such that every further finite cover `Ā → A₀`
completes to a finite special cover `X̄ → X` in which all elevations of `A` are injective, `Ā` is
wall-injective, and every other elevation of `A` has trivial wall projection onto `Ā`; and the
same with a second compact local isometry `B → X`, `π₁B` malnormal, whose conjugates meet `π₁A`
trivially, whose elevations then also have trivial wall projection onto `Ā`. Route: narrow wall
projections are trivial in a suitable cover (Lemma 5.5); malnormality and hyperbolicity bound the
overlap of distinct elevations (their Lemma 5.7); the auxiliary pair of their Corollary 5.8 adds a
1-cube joining base points.

*Needs:* 7.1, 7.3.

**Checks.**

- Haglund–Wise 2012, Example 5.4: for the presentation complex of `⟨a, b, c | a⁻¹b⁻¹ac⟩` and `A`
  the `a`-circle, no single finite cover has trivial wall projections in every further cover;
  the theorem's order of quantifiers (first `A₀`, then any `Ā`) is necessary.

### 7.5 Matching covers of the two sides of a hyperplane

Prove (Haglund–Wise 2012, Theorem 6.1): let `Q` be compact connected NPC with `π₁Q` hyperbolic,
`P` an embedded nonseparating two-sided hyperplane with `π₁P` malnormal in `π₁Q`, and
`X = Q − N°(P)` virtually special, with sides `A, B` of `P` in `X`. Then every finite cover `X̂` of
`X` is dominated by a finite regular cover `X̆ → X` inducing the same cover on `A` and on `B`
(isomorphic through the identification `A ≅ P ≅ B`). Route: covers with trivial wall projection
onto elevations of `A` and of `B` (7.4); then Haglund–Wise's Steps 2 to 4, which build the common
cover by canonical completion and retraction relative to the two sides.

*Needs:* 6.1, 7.4.

**Checks.**

- If `P` is a tree (so `π₁P = 1` is malnormal), every cover of `X` restricts to trivial covers of
  the sides, and any finite regular cover dominating `X̂` will do: the content of the theorem is in
  the sides with nontrivial fundamental group.

### 7.6 Separability of quasiconvex subgroups

Prove (Haglund–Wise 2012, Theorem 7.1, Lemma 7.3 and Corollary 7.4): in the situation of 7.5, if
moreover `π₁X` has separable double cosets of quasiconvex subgroups, then every quasiconvex subgroup
of `π₁Q` is separable; and, for `Q` compact connected NPC with `π₁Q` hyperbolic, `P` an embedded
two-sided hyperplane (separating or not) with `π₁P` malnormal and every component of `Q − N°(P)`
virtually special, every quasiconvex subgroup of `π₁Q` is separable. Route: the cocompact convex
core property (0.7); the double coset hypothesis holds for virtually compact special hyperbolic
`π₁X` (Minasyan, 0.9); for separating `P`, add a 1-cube joining the components, which is a local
isometry `Q → Q'` with `P` nonseparating in `Q'`.

*Needs:* 0.7, 0.9, 7.5.

**Checks.**

- A separating `P`: a closed genus-2 surface with a square structure in which a separating simple
  closed curve is a hyperplane; its fundamental group, generated by a commutator, is maximal
  cyclic and so malnormal, and the two pieces are punctured tori with free fundamental groups.

### 7.7 The combination theorem

Prove (Haglund–Wise 2012, Theorem 8.2): let `Q` be compact connected NPC with `π₁Q` hyperbolic, `P`
an embedded two-sided hyperplane with `π₁P` malnormal in `π₁Q`, and every component of `Q − N°(P)`
virtually special. Then `Q` is virtually special. Route: 7.6 makes every quasiconvex subgroup
separable, and the Haglund–Wise criterion (0.9; Haglund–Wise 2012, Proposition 8.1) concludes.
Deduce:

- (Haglund–Wise 2012, Theorem 1.2) for compact virtually special `A`, `B` with hyperbolic
  fundamental groups and a compact `M` with local isometries `M → A`, `M → B` such that `π₁M` is
  quasiconvex and malnormal in `π₁A` and in `π₁B`, the complex `A ∪_M B` of 6.1 is virtually
  special. Route: `π₁(A ∪_M B) = π₁A ∗_{π₁M} π₁B` (6.1) is hyperbolic (0.3), and `π₁M` is malnormal
  in it: a nontrivial element of `π₁M ∩ g π₁M g⁻¹` with `g ∉ π₁M` fixes the edges `e` and `ge` of
  the Bass–Serre tree and the path between them, and at the first vertex of that path two
  consecutive edges give an element of a factor outside `π₁M` conjugating a nontrivial element of
  `π₁M` into `π₁M`. Conversely malnormality in the amalgam restricts to the factors, so the two
  hypotheses agree. The separating case of Theorem 8.2 with `P = M × {0}` concludes (Haglund–Wise
  2012, after Theorem 8.2);
- (Haglund–Wise 2012, Theorem 8.3, and Remark 8.4) if every hyperplane of a compact NPC `C` with
  `π₁C` hyperbolic is two-sided and embedded with malnormal fundamental group, then `C` is virtually
  special; more generally, a compact NPC complex with hyperbolic fundamental group and a malnormal
  hyperplane hierarchy (a sequence of cuts along embedded two-sided hyperplanes of the pieces, each
  with fundamental group malnormal in the fundamental group of its piece, ending in points) is
  virtually special. Route: induct on the number of cuts with Theorem 8.2, the base being a point.
  Each piece `Y` is locally convex (6.1), so `π₁Y` is quasiconvex (0.7) and hence hyperbolic (0.1).
  A hyperplane `D` of `C` can meet `Y` in several components; for each component `D'`, a hyperplane
  of `Y`, choose lifts to the universal cover with `D̃' = D̃ ∩ Ỹ` (a hyperplane of the convex `Ỹ` is
  its intersection with a hyperplane, 0.7); then `π₁D' = Stab(D̃) ∩ Stab(Ỹ)`, a conjugate
  `π₁D^g ∩ π₁Y` of the intersection, and malnormality of `π₁D^g` in `π₁C` restricts to malnormality
  of `π₁D'` in `π₁Y`. Haglund–Wise's proof of Theorem 8.3 is one sentence; this restriction step is
  this roadmap's.

Haglund–Wise's statement of Theorem 8.3 in the preprint omits its conclusion; it is "C is
virtually special", as Remark 8.4 and the proof show.

*Needs:* 0.1, 0.3, 0.7, 0.9, 6.1, 7.6.

**Checks.**

- The genus-2 surface of 7.6, Checks: cutting along the separating hyperplane leaves two punctured
  tori with free, hence virtually special, fundamental groups, and the theorem recovers the
  virtual specialness of the surface.

### 7.8 Torsion

Prove (Haglund–Wise 2012, Theorem 8.5): let `G` act properly and cocompactly on a CAT(0) cube
complex `Q̃`, `P̃` a hyperplane with stabilizer `H`, and suppose: `G` is hyperbolic; `H` is almost
malnormal in `G`; `gP̃ ∩ P̃ = ∅` unless `g ∈ H`; `H \ P̃` embeds in `H \ N(P̃)` as a two-sided
hyperplane; and for each component `X̃` of `Q̃ − G N°(P̃)` the stabilizer of `X̃` has a torsion-free
finite-index subgroup `J` with `J \ X̃` special. Then `G` has a torsion-free finite-index `G₀` with
`G₀ \ Q̃` special. Route (Haglund–Wise): reduce to a transitive action on the components; match the
two sides as in 7.5 by a finite-index normal subgroup of the stabilizer of a component; the
resulting finite quotient of the graph of groups of the splitting of `G` along `H` is a finite graph
of finite groups, virtually free (0.4), with all torsion of `G` surviving; the preimage `G*` of a
torsion-free finite-index subgroup is torsion-free and `G* \ Q̃` has finitely many embedded
two-sided hyperplanes over `P̃` with malnormal fundamental groups, cut successively by 7.7.

*Needs:* 0.4, 0.7, 7.7.

**Checks.**

- For torsion-free `G` the hypotheses reduce to those of 7.7 for `Q = G \ Q̃` and `P = H \ P̃`
  (Haglund–Wise's remark before the theorem).
- `G = D_∞ = ℤ/2 ∗ ℤ/2` acting on the line `ℝ` with vertices `ℤ`, the free factors acting as the
  reflections in `0` and `1`, and `P̃` the midpoint of `[0, 1]`: `H = 1`, the translates of `P̃` are
  disjoint, the components of `ℝ − G N°(P̃)` are the vertices with stabilizers of order 2 and
  `J = 1`. The conclusion holds with `G₀` the translation subgroup `2ℤ`, whose quotient is a
  circle of two edges; torsion of `G` is what the theorem is for.

### 7.9 Virtual specialness from separable hyperplane subgroups

Prove (Haglund–Wise 2012, Theorem 9.2): a compact NPC cube complex `C` with hyperbolic fundamental
group is virtually special if and only if the fundamental group of every immersed hyperplane is
separable in `π₁C`. Route: "only if" is 0.9 (hyperplane subgroups are quasiconvex, 0.7); for "if",
4.3 gives finite covers in which each hyperplane subgroup is almost malnormal, and a torsion-free
cover makes it malnormal; separability embeds the hyperplane carriers in a further finite cover; a
further cover makes the hyperplanes two-sided (0.6); then 7.7 (Theorem 8.3).

*Needs:* 0.6, 0.7, 0.9, 4.3, 7.7.

**Checks.**

- For the square torus every hyperplane subgroup `ℤ` is separable and the torus is special; the
  theorem's hyperbolicity hypothesis excludes it, but the conclusion holds anyway.

### Examples

The square torus as a non-hyperbolic test case throughout; Haglund–Wise's Example 5.4; doubles of
special complexes along malnormal locally convex subcomplexes (Theorem 1.2).

### Dependencies

Layers 0 and 6.

## Layer 8: the Hsu–Wise cubulation

Throughout, `G` is hyperbolic. Hsu and Wise work with groups hyperbolic relative to virtually
abelian subgroups; this layer states their results in the hyperbolic case, where there are no
flats, triangles are thin, aparabolicity and fullness are automatic, relatively quasiconvex means
quasiconvex, and cosparse means cocompact. Their walls are subspaces of topological spaces, which
the first section relates to the set-theoretic wallspaces of 0.8.

### 8.1 Topological wallspaces and sparse cubulation

Define (Hsu–Wise 2015, Definitions 3.1 and 3.2): a *wall* in a topological space `X` is a
nonempty connected subspace `W` with an ordered pair of closed connected subspaces, its closed
*halfspaces* `←W`, `→W`, with `X = ←W ∪ →W` and `W = ←W ∩ →W`; its open halfspaces are `←W − W`
and `→W − W`; a *geometric wall* is a connected subspace with exactly two complementary
components, whose closures are the halfspaces. A *wall system* is an indexed family of walls,
duplicates allowed; it is *locally finite* if every compact subset meets finitely many walls; a
*topological wallspace* is a space with a locally finite wall system. A wall *separates* `a, b`
if they lie in distinct open halfspaces, `#(a, b)` is the number of walls separating them, and
for a metric space `X` the system has the *linear separation property* if there are `K₁ > 0`
and `K₂` with `#(a, b) ≥ K₁ d(a, b) − K₂` for all `a, b` (Hsu–Wise state Definition 3.2 without
the additive constant, and their Theorem 5.13 provides the affine form). Two walls are
*transverse* if all four intersections of their halfspaces are nonempty. Prove:

- for path-connected `X`, the halfspace pairs `(←W, →W)` form a wallspace in the sense of
  0.8: a path from `a` to `b` meets every wall separating them, since the
  two closed halfspaces cover it, so by compactness and local finiteness finitely many walls
  separate `a` and `b`; a point lies in finitely many walls by local finiteness; and no pair is a
  partition, as `W` is nonempty, so the last condition there is vacuous. The *dual cube complex* of
  the topological wallspace is that of 0.8, with its canonical cubes, and a group
  acting on `X` and permuting the walls compatibly with the halfspaces acts on it;
- transverse walls meet: if `W ∩ W' = ∅`, the connected `W'` lies in an open halfspace of `W`,
  say `←W − W`, and the connected `→W` misses `W'`, so it lies in an open halfspace of `W'`, and
  then `→W` misses the other closed halfspace of `W'`. This argument is this roadmap's;
- *sparse cubulation* (Hsu–Wise 2015, Proposition 3.4, hyperbolic case): let `X` be a proper length
  space on which `G` acts properly and cocompactly by isometries, preserving a locally finite wall
  system. (1) If each wall `W` has quasiconvex stabilizer acting cocompactly on `W`, `G` acts
  cocompactly on the dual cube complex, which is finite-dimensional. (2) If the walls have the
  linear separation property, `G` acts properly on it. Route for (1): there are finitely many
  `G`-orbits of walls (each meets a compact set whose translates cover `X`); through an orbit map
  (0.1) each wall is at finite Hausdorff distance from a coset of its quasiconvex stabilizer, so a
  family of pairwise transverse walls, which pairwise meet, gives pairwise close cosets of finitely
  many quasiconvex subgroups, which have a common point within a uniform distance `M` (0.8, from
  Hruska–Wise 2014, Lemma 7.3); all walls of the family then meet a ball of radius `M'` about a
  point of an orbit, which is compact and meets finitely many walls, so there are finitely many
  orbits of such families, and 0.8 (from Hruska–Wise 2014, Lemma 7.2) concludes. Hsu–Wise cite
  Hruska–Wise, Theorem 7.12, for (1); the route here is this roadmap's. Route for (2): the
  properness item of 0.8, since the canonical cubes of `x` and `gx` are separated by `#(x, gx)`
  hyperplanes (0.8).

*Needs:* 0.1, 0.8.

**Checks.**

- `ℤ` acting on `ℝ` with the walls `{n + 1/2}`: geometric walls with trivial stabilizers, linear
  separation with `K₁ = 1`, and the dual cube complex is the line.
- `ℤ²` acting on `ℝ²` with the walls `{x = m + 1/2}` only: the stabilizers `0 × ℤ` act
  cocompactly on the walls, the dual is a line, and the action is not proper; linear separation
  fails along the `y`-axis.

### 8.2 The divergence lemma

Prove (Hsu–Wise 2015, Lemma 2.2 and Theorem 2.3, in the case without flats, where their constant
`M` is `0`): let `X` be a CAT(0) space whose geodesic triangles are `δ`-thin
(0.2), let `σ₁ λ₁ σ₂ ⋯ λ_k σ_{k+1}` be a piecewise geodesic path and `γ`
the geodesic with the same endpoints, and suppose there is `L > 0` with:

1. `|λᵢ| ≥ 2(6L + 6δ)` for each `i`;
2. `λᵢ` and `λᵢ₊₁` have no subpaths of length `L` that `3δ`-fellow-travel;
3. consecutive `λᵢ, σᵢ₊₁` and `σᵢ, λᵢ` do not `3δ`-fellow-travel for a distance `L` at their
   concatenation point.

Then `|γ| ≥ ½ (Σ |λᵢ| + Σ |σᵢ|)`. The inductive form (Lemma 2.2) is part of the target: for the
geodesic `γ_k` with the endpoints of `λ₁ σ₂ ⋯ σ_k λ_k`, under the corresponding hypotheses,
`|γ_{k+1}| ≥ |γ_k| + |σ_{k+1}| + |λ_{k+1}| − (6L + 6δ)` and the terminal subpaths of `γ_k` and
`λ_k` `δ`-fellow-travel for a distance at least `|λ_k| − 2L`. Route: Hsu–Wise's case analysis of
the thin triangles formed by `γ_k`, `σ_{k+1}`, `λ_{k+1}` (their six cases), and of the
quadrilateral with sides `γ`, `σ₁`, `γ_k`, `σ_{k+1}` for the theorem.

*Needs:* 0.2.

**Checks.**

- Hypothesis 3 is needed: in `ℝ`, `σ₁ = [0, a]` followed by `λ₁ = [a, 0]` backtracks, the two
  fellow-travel for the distance `a`, and `|γ| = 0`.
- In a tree (`δ = 0`) a path whose consecutive pieces turn at vertices of valence at least three
  without backtracking is a geodesic, and the bound holds with room to spare.

### 8.3 Turns

Define (Hsu–Wise 2015, Definitions 4.1, 4.2 and 4.4): for a connected cover `C̄ → C` and a
connected subspace `B ⊂ C̄` with a product neighbourhood `B × [−1, 1]`, the completion `C̄*` of
`C̄ − B` by two copies `B^±` of `B`, and the *turn* `V → C × [−1, 1]`, the space
`B⁻ × [−1, 0] ∪ C̄* × {0} ∪ B⁺ × [−1, 0]`, with *primary part* `C̄* × {0}` and *horizontal parts*
`B^± × [−1, 0]`; the *normal cover* `D^±` of an immersed hyperplane `D → A` of a cube complex, the
preimage of `D` in the double cover with trivial monodromy of the carrier of `D`, which is two
copies of `D` when `D` is two-sided; and the *radius* of a turn, the infimum of the lengths of
paths in `V` from `B^± × {0}` to itself not path-homotopic into it. Prove (their Lemma 4.5): for
an immersed two-sided hyperplane `B → C` of a compact NPC cube complex with `π₁B` separable in
`π₁C`, and every `r ≥ 0`, there is a finite cover `C̄ → C` to which the carrier of `B` lifts as an
embedding and whose turn has every local geodesic of length at most `r` with endpoints on
`B^± × {0}` path-homotopic into it. Route: finitely many nontrivial double cosets `π₁B g π₁B` have
`d(B̃, gB̃) ≤ r`, by compactness, and separability gives a finite-index `H ⊇ π₁B` containing no
representative `g` (0.4); take the cover for `H`.

*Needs:* 0.4, 0.6, 0.7.

**Checks.**

- When `B` separates `C̄`, the turn is disconnected and there are two orbits of turns, one starting
  and ending on translates of `B⁺`, the other on `B⁻` (Hsu–Wise 2015, after Definition 4.1).
- For `C` a circle subdivided into `n` edges, `B` a midpoint and `C̄` the `m`-fold cover, the turn
  is an interval of length `nm` with two horizontal ends, of radius `nm`.

### 8.4 Collared wallspaces

Define (Hsu–Wise 2015, Definition 4.6 and Constructions 4.8 and 4.9):

- for a convex subspace `A` of a CAT(0) cube complex `A'` and convex subcomplexes `Cᵢ ⊆ A` of `A'`,
  the *collared space* `A⁺ = A ∪ ⋃ᵢ Cᵢ × [−1, 1]`, attaching `(c, −1)` to `c`, with *collars*
  `Cᵢ × [−1, 1]`;
- its *walls*: for each hyperplane `D'` of `A'` meeting `A`, two walls `D₊ = D₋ = A ∩ D'` of `A`
  (the duplicates indexed by the normal cover of `D'`) with opposite *insides*, the two
  components of `A − D'`; in each collar, *horizontal walls* `(Cᵢ ∩ D') × [−1, 1]`, also in pairs
  with opposite insides, and *turns*, whose *primary part* lies in `Cᵢ × {0}` and whose
  *horizontal parts* are of the form `(Cᵢ ∩ D') × [−1, 0]`, with inside the part of `Cᵢ` the
  primary part projects to and radius the infimum of distances in the primary part between
  horizontal parts; for each hyperplane `D'` meeting `Cᵢ × {−1}` either the two horizontal walls in
  `D'` extended through the collar, or two turns with disjoint insides each with one horizontal
  part in it;
- *matching*: a turn matches a wall `D` of `A` if `D ∩ Cᵢ` is a component of the turn's
  intersection with `Cᵢ` and the inside of the turn meets `Cᵢ` inside the inside of `D`; a
  horizontal wall matches `D` if they have the same intersection with `Cᵢ` and the same inside.
  The *new immersed walls* of `A⁺` are the unions of the equivalence classes generated by
  matching, glued along their intersections; each is a union of *planar parts* (a wall of `A` with
  the matching horizontal walls and horizontal parts of turns) and primary parts of turns;
- a *collared wallspace with a `G`-action*: `G` acts on `A`, permuting the walls, the `Cᵢ`, and,
  through the stabilizers, the walls of the collars.

Prove:

- (Remark 4.7) each new immersed wall, with its length metric, is nonpositively curved, being a
  graph of CAT(0) spaces glued along convex subspaces (0.10), and is a wall
  of `A⁺` whenever it embeds, `A⁺` being simply connected;
- (Construction 4.9, *cubical with torsion*): let `G` act on `A'` with a `G`-cocompact convex
  `A ⊆ A'` and a `G`-invariant family of convex subcomplexes `Cᵢ ⊆ A` in finitely many orbits with
  representatives `C₁, …, C_m` and stabilizers `Gᵢ`, and let `Ğᵢ ⊴˙ Gᵢ` be torsion-free with every
  immersed hyperplane of `Ğᵢ \ Cᵢ` two-sided, which exists when `Gᵢ` is virtually torsion-free and
  each `Stab⁺(B)`, the subgroup of `Stab(B)` preserving the halfspaces of a hyperplane `B` of
  `Cᵢ`, is separable in `Gᵢ`. For a chosen `Gᵢ`-invariant set of hyperplanes `B` of `Cᵢ` to be
  turned and every `r`, there are turns of radius at least `r`, invariant under `Stab(B)`, whose
  translates make `A⁺` a collared wallspace with a `G`-action in which the chosen hyperplanes are
  matched with turns and the others with horizontal walls. Route: Hsu–Wise's; 8.3 for a cover
  `C̆ᵢ` of `Ğᵢ \ Cᵢ` in which the image of `B` embeds with turns of radius at least `r`, using
  separability of `π₁B` in `Ğᵢ`; then the cover for the intersection of the conjugates of
  `π₁C̆ᵢ` by `Stab(B)`, on which `Stab(B)` acts, so that the lifts of the turn along one side of
  `B` form one `Stab⁺(B)`-orbit. Construction 4.8, for `A' = A` the universal cover of a compact
  NPC complex with local isometries `C_j → A`, is the torsion-free case.

*Needs:* 0.4, 0.7, 0.10, 8.3.

**Checks.**

- With no collars, `A⁺ = A` and the new walls are the duplicated walls of `A`, each pair with the
  same underlying set.
- Hsu–Wise 2015, Figure 13: an annulus of two squares with mapping cylinders of a double cover of
  one boundary circle and an isomorphism onto the other, with two turns in the first collar and
  one in the second.

### 8.5 Recubulation

Fix a collared wallspace `A⁺` with a `G`-action that is proper and cocompact, the stabilizers
`Gᵢ` of the collars, and representatives `C_j`, `j ∈ J`, of the finitely many orbits of collared
subspaces. Prove (Hsu–Wise 2015, Section 5, hyperbolic case):

- `A⁺`, with the length metric in which `A` and the collars, with `ℓ²` product metrics, embed, is a
  proper CAT(0) space whose geodesic triangles are `δ`-thin for some `δ`. Route (this roadmap's):
  near each point `A⁺` is obtained from a ball of `A` by gluing finitely many collar pieces along
  the convex complete subspaces `Cᵢ × {−1} ≅ Cᵢ`, finitely many by properness of the action, so it
  has curvature at most `0` (0.10, simple local gluing); it deformation retracts to the contractible
  `A`, and it is complete and locally compact, being covered by translates of a compact set; so it
  is CAT(0) by the Cartan–Hadamard theorem (0.10), proper as a complete locally compact length
  space, and quasi-isometric to `G` by Švarc–Milnor (0.1), hence hyperbolic (0.1);
- (Lemma 5.1) for `G` acting properly and cocompactly on a CAT(0) space, a finite almost malnormal
  collection `{Kᵢ}` and `Kᵢ`-cocompact convex `Bᵢ`, for each `r` there is `Q(r)` with
  `diam(N_r(Bᵢ) ∩ N_r(gB_j)) < Q(r)` unless `i = j` and `g ∈ K_j`. Hsu–Wise leave the proof to the
  reader; route (this roadmap's): a long intersection contains many points within bounded distance
  of both, and properness and cocompactness give infinitely many elements of `Kᵢ ∩ gK_jg⁻¹`;
- (Lemma 5.2) for a convex subcomplex `C` and a hyperplane `D'` meeting it, the shortest geodesic
  from a point `p` of `D'` to `C` lies in `D'`. Route (this roadmap's): let `q'` be the projection
  of `p` to `C ∩ N(D')`; the reflection of the convex carrier `N(D') ≅ D' × [−1, 1]` fixes `p` and
  preserves `C ∩ N(D') = (C ∩ D') × [−1, 1]` (0.7), so `q' ∈ D'`. The distance to `p` is convex
  along the geodesic from `q'` to the projection `q` of `p` to `C`, and does not decrease near `q'`,
  where that geodesic runs inside the open carrier; so `q' = q`, and the geodesic from `p` to `q`
  lies in the convex `D'`;
- (Lemma 5.3) for a closed convex `A ⊆ A'`, `D = D' ∩ A` with `D'` a hyperplane of `A'`, a convex
  subcomplex `C ⊆ A`, `a ∈ D` and `c ∈ C`, the point `b ∈ D ∩ C` minimizing `|ab| + |bc|`
  satisfies `d(p, b) ≤ 2 d(p, p')` for `p ∈ ab` and `p' ∈ bc`. Route: Hsu–Wise's, projecting `p`
  to `C` with Lemma 5.2;
- each new wall is cocompact under its stabilizer. Route (this roadmap's): its planar parts and
  primary parts of turns lie in finitely many `G`-orbits, two of them in one orbit and in the same
  new wall differ by an element of its stabilizer, and each is cocompact under its own stabilizer
  (a hyperplane stabilizer acts cocompactly on its intersection with the cocompact `A`, by local
  finiteness of `A'`, and a turn is the universal cover of a compact turn);
- (Theorem 5.4) suppose the collection `{G_j : j ∈ J}` is almost malnormal in `G`, each `Gᵢ` acts
  properly on the cube complex dual to the horizontal walls of its collar, and every turn has
  radius larger than a constant `R` determined below. Then each new wall is quasi-isometrically
  embedded, with quasiconvex stabilizer, each new wall embeds, and the new walls have the linear
  separation property. Route: write a geodesic of a new wall as an alternating concatenation of
  planar segments `σᵢ` and turn segments `λᵢ` with as few pieces as possible; consecutive turn
  segments lie in distinct collars, and 8.2 applies in the CAT(0) hyperbolic `A⁺` (first item)
  with `L` the larger of the fellow-travelling bound of Lemma 5.1 between distinct collars and
  `6δ` from Lemma 5.3;
- (Theorem 5.6) with `R₀ = 2(6L + 6δ)`, if every turn has radius at least `R₀`, every new wall `W`
  maps to `A⁺` by a `(½, 4R₀)`-quasi-isometric embedding of its length metric;
- (Theorem 5.7) if every turn has radius greater than `8R₀`, the new walls embed;
- (Lemma 5.9, which in the hyperbolic case is the Morse lemma, 0.2) the
  geodesic and the image of a new-wall geodesic between two points are within a uniform `κ`;
- (Lemma 5.10, no backtracking) if every turn has radius greater than `max(8R₀, Q)`, with `Q` the
  bound of Lemma 5.1 for `κ`-neighbourhoods of distinct collars, a new wall meets each collar in
  nothing, one horizontal wall or one turn;
- (Lemma 5.11, from Sageev–Wise, *Cores for quasiconvex actions*) in a finite-dimensional CAT(0)
  cube complex there are `J₁` and `θ > 0`, depending on the dimension, such that every geodesic of
  length `J₁` crosses a hyperplane at angle at least `θ` (the CAT(0) angle with its projection to
  the hyperplane, 0.10);
- (Lemma 5.12) if every two points at distance at least `J'` of a finite-dimensional CAT(0) cube
  complex are separated by a hyperplane of a family `U`, then for every `k` there is `J₂` such
  that points at distance at least `J₂` have their `k`-neighbourhoods separated by a member of
  `U`. Route: the referee's, through the combinatorial hulls of the neighbourhoods
  (0.7);
- (Theorem 5.13) if the turns have sufficiently large radius, there are `K₁, K₂` with
  `#(p, q) ≥ K₁ d(p, q) − K₂` for the new walls. Route: Hsu–Wise's, with 5.11, 5.12 and 5.10;
- (Theorem 5.14) `G` acts properly and cocompactly on the cube complex dual to the new walls, by
  8.1 with the previous items.

*Needs:* 0.1, 0.2, 0.7, 0.10, 8.1, 8.2, 8.4.

**Checks.**

- With no turns every new wall is a planar part, a convex subspace of `A⁺`, so it embeds
  isometrically and the turn radius hypotheses are vacuous.

### 8.6 Trees of wallspaces

Define (Hsu–Wise 2015, Definitions 6.1, 6.3, 6.5 and 6.6, Remark 6.2):

- for topological wallspaces `(A, 𝒲_A)`, `(B, 𝒲_B)` that are geodesic metric spaces with
  isometric actions of `G_A → G_B`, a wall `V` of `B` *severs* a map `φ : A → B` if `φ(A)` lies in
  no `N_s(←V)` and in no `N_s(→V)`; a wall `W` is *codimension-1* if neither halfspace lies in a
  neighbourhood `N_r(W)`. An *insertion of wallspaces* `(φ, ι)` is an equivariant continuous
  `φ : A → B` and an equivariant injection `ι : 𝒲_A → 𝒲_B` such that every wall of `B` severing
  `A` is in the image of `ι`, and for each `W ∈ 𝒲_A` exactly one of the following holds for all
  large `t`: `φ(←W) ⊆ N_t(←ιW)` and `φ(→W) ⊆ N_t(→ιW)`, or the same with the halfspaces of `ιW`
  exchanged;
- a *tree of wallspaces* over a `G`-tree `T` without inversions: wallspaces `X_v`, `X_e` for the
  vertices and edges, insertions `(φ_{±e}, ι_{±e})` of `X_e` into the wallspaces at its ends, and
  the total space `X = ⊔ X_v ∪ ⊔ X_e × [−1, 1]` with `(x, ±1) ∼ φ_{±e}(x)`, with a `G`-action for
  which the projection to `T` is equivariant, there are finitely many orbits of vertices and
  edges, each stabilizer acts on its wallspace with finitely many orbits of walls, and the
  attaching maps are equivariant;
- *adjacency*: a wall of `X_e` is adjacent to its two images under `ι_{±e}`; the *walls of `X`*
  are, for each edge `e`, the wall `X_e × {0}` with the two components of its complement as
  halfspaces, and, for each adjacency class `Λ`, the union of the `N_r(W_v)` and `W_e × [−1, 1]`
  for `W_v, W_e ∈ Λ`, with halfspaces assembled from partnered halfspaces and *appendages*
  (Definition 6.5), for a uniform `r` beyond the constants of the insertions;
- an automorphism `g` is *cut* by a wall `W` if for some `x` and `N`, `gⁿx ∈ →W − W` for `n ≥ N`
  and `gⁿx ∈ ←W − W` for `n ≤ −N`.

Prove, for a tree of wallspaces:

- (Lemma 6.4) an adjacency class contains at most one wall of each `X_v` and each `X_e`, since a
  minimal sequence of adjacencies returning to a vertex or edge space would backtrack in `T`;
- (Definition 6.5) the walls of `X` form a locally finite wall system with closed halfspaces;
- when the vertex and edge spaces are geodesic, the walls of `X` are walls in the sense of 8.1:
  nonempty and connected, with closed connected halfspaces. Route (this roadmap's): for a wall
  `V` of a geodesic space, a point within `s` of both closed halfspaces is within `s` of `V`,
  since a path from one halfspace to the other meets `V`; so the insertion condition gives
  `φ_{±e}(W_e) ⊆ N_t(ι_{±e}W_e)`, and for `r ≥ t` the connected pieces `N_r(W_v)` and
  `W_e × [−1, 1]` of an adjacency class are glued in the pattern of a subtree of `T`, which is
  connected by Lemma 6.4. A halfspace is the union of thickened halfspaces `N_r(←W_v)`, of
  cylinders `←W_e × [−1, 1]` attached inside them, and of appendages, which are connected subtrees
  of spaces attached to an `X_v` inside the thickened halfspace on their side; each piece is
  connected and meets the rest. The walls `X_e × {0}` are connected, with halfspaces the closures
  of the two components of their complement;
- (Lemma 6.7) if torsion subgroups of `G` are finite and every element of infinite order is cut by a
  wall, `G` acts on the dual cube complex with finite stabilizers, when the dual is
  finite-dimensional. Route: a cut element `g` has `gⁿW ≠ W` for `n ≠ 0` and is cut in the sense of
  0.8, which shows that it fixes no 0-cube; vertex stabilizers are then torsion, hence finite (0.1);
- (Remark 6.8) the `r`-thickening of a wall system, with halfspaces `N_r(←W)` and `N_r(→W)`, is a
  wall system with the same cut elements;
- (Lemma 6.9) a fixed-point-free automorphism `g` of a finite-dimensional CAT(0) cube complex `Q`
  is cut by a hyperplane of `Q`. Route (this roadmap's, completing Hsu–Wise's): by
  0.7, `g` has an axis `γ` in the cubical subdivision `Q̇` through a vertex
  `x` with `d_{Q̇}(x, gᵐx) = m δ(g)` and `δ(g) ≥ 1`. Each hyperplane of `Q̇` is one of the two
  parallel copies `H^±` of a hyperplane `H` of `Q`. If exactly one copy separates `x` from `gᵐx`,
  then `x` or `gᵐx` lies in the open carrier of `H`, so `H` crosses the cube whose interior
  contains it, which happens for at most `2 dim Q` hyperplanes. So for `m > 2 dim Q` both copies of
  some `H` separate `x` from `gᵐx`; the geodesic `γ` crosses each copy once, so its two tails lie
  in the two open halfspaces of `H`, and `H` cuts `g`. Hsu–Wise use a hyperplane of `Q̇` dual to an
  edge of the axis, which need not come from a hyperplane of `Q`;
- (Remark 6.10) the wall of a wallspace corresponding to a hyperplane of its dual cube complex that
  cuts `g` cuts `g`: compare `gⁿc` and `gⁿx` for a canonical cube `c` of a point `x`
  (0.8);
- (Proposition 6.11) Hsu–Wise state Bigdely–Wise's criterion with the hypothesis that `H` is
  finitely generated with finitely many `H`-orbits of vertices of `T` with nontrivial stabilizer.
  That hypothesis does not hold for wall stabilizers in general (6.7, Checks), so Theorem 6.12
  below uses 6.7, with tame generation, instead;
- (Lemma 6.13) if each `X_v` and `X_e` is a proper geodesic space on which `G_v`, `G_e` act
  properly and cocompactly, and the attaching maps are equivariant and `κ`-Lipschitz, the infimum
  of lengths of paths that are concatenations of geodesics in vertex spaces, in slices
  `X_e × {t}` and in fibres `{x} × [a, b]` is a length metric on `X`, on which `G` acts properly
  and cocompactly by isometries;
- if moreover the attaching maps are quasi-isometric embeddings, `X` with this metric is a proper
  metric space whose topology is the quotient topology, and the action is metrically proper.
  Route (this roadmap's; Hsu–Wise leave the topology to the reader): a path of length at most `ρ`
  crosses at most `ρ/2` edges of `T`. Each image `φ_{±e}(X_e)` is within bounded distance of a
  `G_e`-orbit, so by properness of `G_v` only finitely many of the translates attached to `X_v`
  meet a given ball of `X_v`. An excursion of length `ℓ` from `φ_{±e}(X_e)` into the far side
  and back joins two points whose preimages in `X_e` are within a distance bounded in `ℓ`, the
  attaching map at the far end being a quasi-isometric embedding, so its endpoints in `X_v` are
  within a distance bounded in `ℓ`. By induction on the number of edges crossed, a ball of `X`
  meets finitely many vertex and edge spaces in bounded sets. So for compact `K` with `GK = X`
  only finitely many `g` have `d(gK, K) ≤ ρ`, and each closed ball, a closed subset of finitely
  many translates of `K`, is compact;
- (Lemma 6.14) for finite-dimensional CAT(0) cube complexes `Y`, `X` with isometric `G`-actions such
  that each point stabilizer of `Y` fixes a point of `X`, there is a continuous equivariant map
  `Y → X`, Lipschitz on each cube, hence on every convex subspace in finitely many orbits of cubes.
  Route: extend over skeleta by coning from barycentres to points with the same stabilizer;
- (Theorem 6.12, hyperbolic case) let `X` be a tree of wallspaces such that:
  1. each `X_v` and `X_e` is a proper geodesic space on which `G_v`, `G_e` act properly and
     cocompactly, and the attaching maps are `κ`-Lipschitz quasi-isometric embeddings;
  2. each `G_v` acts properly and cocompactly on the cube complex dual to `X_v`;
  3. `G` is hyperbolic, the edge groups are quasiconvex in `G`, and the edge groups at each
     vertex form an almost malnormal collection in the vertex group;
  4. each wall of each `X_v` and each `X_e` is cocompact under its stabilizer in `G_v`,
     respectively `G_e`, and the walls of each `X_v` have stabilizers quasiconvex in `G_v`.

  Then, with the metric of Lemma 6.13, every element of infinite order is cut by a wall of `X`,
  every wall of `X` has quasiconvex stabilizer acting cocompactly on it, and `G` acts properly and
  cocompactly on the dual cube complex. Route:
  - *cut elements* (Hsu–Wise's): an element of infinite order acting hyperbolically on `T` is cut
    by a wall `X_e × {0}` with `e` on its axis. One fixing a vertex `v` fixes no point of the
    finite-dimensional cube complex dual to `X_v`, whose point stabilizers are finite
    (0.7), so it is cut by a hyperplane there (Lemma 6.9), hence by the
    corresponding wall `W_v` (Remark 6.10), by `N_r(W_v)` (Remark 6.8), and by the wall of `X`
    containing `N_r(W_v)`;
  - *quasiconvex stabilizers*: the stabilizer of `X_e × {0}` is `G_e`. For the wall `W` of an
    adjacency class `Λ`, `Stab(W)` acts on the subtree `T(W)` of vertices and edges with a wall in
    `Λ` (Lemma 6.4), with stabilizer of a vertex `w` equal to the stabilizer of `W_w` in `G_w`,
    quasiconvex in `G_w` by 4; two vertices or edges of `T(W)` in one `G`-orbit are in one
    `Stab(W)`-orbit, since `gW_w = W_{w'}` forces `gΛ = Λ`, so `T(W)` has finitely many orbits
    (Hsu–Wise 2015, Remark 6.15, last paragraph). So `Stab(W)` is tamely generated, and quasiconvex
    by 6.7;
  - *cocompact walls* (this roadmap's): `W` is the union of finitely many `Stab(W)`-orbits of
    pieces `N_r(W_v)` and `W_e × [−1, 1]`, each cocompact under its stabilizer by 4 and properness
    of `X_v` and `X_e`;
  - *the action*: `X` is a proper length space with a proper cocompact action (Lemma 6.13 and the
    item after it), and its walls are walls in the sense of 8.1, locally finite, with quasiconvex
    stabilizers acting cocompactly; so 8.1 (1) gives a cocompact action on the finite-dimensional
    dual cube complex, Lemma 6.7 finite stabilizers of 0-cubes, the torsion subgroups of `G`
    being finite (0.1), and properness by 0.7.

  Hsu–Wise assume only a length metric and a proper action on the duals of the vertex spaces, and
  edge groups almost malnormal in `G`; hypotheses 1, 4 and the collection form of 3 are the ones
  their proof uses, through 8.1 and 6.7.

*Needs:* 0.1, 0.7, 0.8, 6.7, 8.1.

**Checks.**

- The tree of points over the Bass–Serre tree, with no walls in the vertex and edge spaces: the
  walls are the `X_e × {0}`, and the dual cube complex is the tree itself.
- For `ℤ = 1 ∗_1`, the tree of points over the line, every element of infinite order acts as a
  translation of `T` and is cut by a wall `X_e × {0}`, as in the route of Theorem 6.12.

### 8.7 The extension property

Define (Hsu–Wise 2015, Definition 7.1): for `A ≤ H ≤ G` finitely generated, an *`A`-wall* in `H`
is an `A`-cocompact connected subgraph `W` of the Cayley graph `Γ(H)` with a decomposition
`Γ(H) = ←A ∪ →A` into `A`-invariant subgraphs with `←A ∩ →A = W`; it *extends* to a `B`-wall of
`G` if `A = H ∩ B` and, for some `t`, either `←A ⊆ N_t(←B)` and `→A ⊆ N_t(→B)`, or the same with
the sides of `B` exchanged. For quasiconvex `H`, `G` has the *extension property for quasiconvex
walls relative to `H`* if there is a finite-index `G' ≤ G`, which may be taken normal, such that
for every quasiconvex `A ≤ G' ∩ H`, every codimension-1 `A`-wall in `H` extends to a `B`-wall of
`G` with `B` quasiconvex. Prove:

- *partitions and walls* (this roadmap's). Wise (QCH, Definition 6.4) works with coarse
  `K`-partitions `{G₁, …, G_m}` of `G`: `G = ⋃ Gᵢ`, each `k ∈ K` carries each `Gᵢ` to some `G_j` up
  to a set `KC` with `C` finite, `N_s(Gᵢ) ∩ N_s(G_j) ⊆ KC` for each `s`, and each `Gᵢ` coarsely
  connected; a partition of `H` *extends* to a `K'`-partition of `G` if `K' ∩ H = K` and the traces
  on `H` agree up to such sets (QCH, Definition 6.5). An `A`-wall of `H` gives the `A`-partition of
  `H` by the vertex sets of its two sides: a path from one side to the other passes through a vertex
  of `W`, so `N_s` of one side meets `N_s` of the other inside `N_s(W)`, which is a finite union of
  `A`-orbits; and each component of a side meets the connected `W`, so the sides are connected.
  Conversely, let `{G₁, G₂}` be a `B`-partition of `G`, `B` finitely generated, each element of `B`
  carrying each part to itself up to `BC`. For a finite generating set of `B` one `C` serves for all
  of `B`, by induction on word length, so `BGᵢ ⊆ Gᵢ ∪ BC`. For `s` large the full subgraphs of
  `Γ(G)` on `BG₁ ∪ N_s(B)` and `BG₂ ∪ N_s(B)` cover `Γ(G)`, since no edge joins `BG₁ − N_s(B)` to
  `BG₂ − N_s(B)`, and meet in the full subgraph on `N_s(B)`, which is `B`-cocompact and connected.
  This is a `B`-wall in the sense of Definition 7.1, extending an `A`-wall of `H` whenever the
  partition extends the `A`-partition of `H`. If an element of `B` exchanges the two parts up to
  `BC`, replace `B` by the subgroup of index two preserving them, which contains `A` when the
  `A`-wall is codimension-1. Finally, the vertex sets `{U, V}` of the two sides of a `B`-wall form a
  `B`-wall of `G` in the sense of 0.8: `U ∩ V` is the `B`-finite vertex set of the wall, and the
  frontier of `U` lies in it, as an edge leaving `U` lies in the other side;
- (Hsu–Wise 2015, Proposition 7.2, hyperbolic case) let `G` be hyperbolic with a finite-index
  subgroup `Ḡ` that is the fundamental group of a compact special cube complex `X`. Then `G` has
  the extension property relative to each quasiconvex `H`, with `G'` the normal core of `Ḡ`.
  Route: Wise's proof of QCH Theorem 6.6 and Corollary 6.8, with the translation of the previous
  item:
  - pass to a finite cover of `X` that is special, fully clean and has simplicial 1-skeleton (0.6
    and 0.9), with group `G'`; represent `H̄ = H ∩ G'` by a compact based local isometry `Y → X` and
    `A` by a compact local isometry `Z → Y`, from cocompact convex subcomplexes `Z̃ ⊆ Ỹ ⊆ X̃` (0.7);
  - for `r` such that distinct parts of the partition of `H̄` do not meet the same component of
    `Ỹ − N_r(Z̃)`, take an `A`-cocompact convex `Z̃₁ ⊇ N_r(Z̃)` (QCH, Proposition 8.3, which in
    the hyperbolic case is the hull of the quasiconvex `N_r(Z̃)`, 0.7)
    and a finite cover `Ŷ → Y` to which `Z₁ = A \ Z̃₁` lifts as an embedding, for instance the
    canonical completion `C(Z₁ → Y)`, with group `Ĥ`;
  - with the canonical retraction `ρ : C(Ŷ → X) → Ŷ` (0.9), the base component `Z₁⁺` of `ρ⁻¹(Z₁)` is
    locally convex (QCH, Lemma 6.9: `ρ` maps a cube to a cube, possibly collapsing directions, and
    `Z₁` is locally convex), so `K' = π₁Z₁⁺` is quasiconvex (0.7), and `K' ∩ Ĥ = A` (QCH, Remark
    6.10: `π₁Z₁⁺ ∩ π₁Ŷ ⊆ ρ_*(π₁Z₁⁺) = π₁Z₁`);
  - the parts of `G'` are the sets of elements `g` with `g z̃` in the parts of `X̃ − Z̃₁⁺` that
    retract, under the lift of `ρ` fixing `Ỹ`, to the components of `Ỹ − Z̃₁` of the given parts,
    together with a division of the elements near `Z̃₁⁺`; the parts of `G` are their finite
    neighbourhoods (QCH, Corollary 6.8);
  - the intersection `K' ∩ H` contains `A` with finite index, since `K' ∩ Ĥ = A` and `Ĥ` has finite
    index in `H`. As `A` is separable in `G` (0.9), a finite-index `G₂ ≤ G` contains `A` and none of
    the finitely many cosets of `A` in `K' ∩ H` other than `A`; `B = K' ∩ G₂` is quasiconvex with
    `B ∩ H = A`, and the `K'`-partition is a `B`-partition. This last step is this roadmap's: Wise's
    Definition 6.5 asks for `K' ∩ H = K`, and his proof gives `K' ∩ Ĥ = K`.

  Hsu and Wise sketch the proof after Proposition 7.2 with an `A`-wall represented by a locally
  convex `Z → Y` whose two sides are the sides of `Y − Z`; the partition form above covers
  general `A`-walls;
- (Hsu–Wise 2015, Section 7, stated there) a hyperbolic group acting properly and cocompactly on a
  CAT(0) cube complex has the extension property relative to each infinite cyclic subgroup `H`.
  Route (this roadmap's): `G' = G`; a codimension-1 subgroup of `H ≅ ℤ` is trivial, and a
  `1`-wall of `H` has the two ends of `H` on its two sides; a generator `h` is cut by a hyperplane
  `D` (8.6, Lemma 6.9), so `B = Stab⁺(D)` meets `H` trivially, is quasiconvex
  (0.7), and the vertex sets of the two halfspaces of `D` pulled back by an
  orbit map form a `B`-partition of `G` containing the two ends of `H` in different parts up to
  bounded distance, which the first item turns into a `B`-wall;
- for `G_v` hyperbolic and virtually compact special, `G_e ≤ G_v` quasiconvex and `H ≤ G_v`
  quasiconvex, `G_e ∩ H` is separable in `G_e`: `G_e` and `H` are separable in `G_v` (0.9), their
  intersection is separable, and the inclusion `G_e → G_v` pulls separable subgroups back to
  separable subgroups (0.4).

*Needs:* 0.4, 0.6, 0.7, 0.8, 0.9, 8.6.

**Checks.**

- `G = F₂` acting on its Cayley tree and `H = ⟨a⟩`: the hyperplane at the midpoint of the edge from
  `1` to `a` has trivial stabilizer, and its two sides contain `{aⁿ : n ≥ 1}` and
  `{aⁿ : n ≤ 0}`.

### 8.8 The Hsu–Wise theorem

Prove (Hsu–Wise 2015, Main Theorem 8.1 with Remarks 8.3 and 8.4, hyperbolic case): let `G` be
hyperbolic and split as a finite graph of groups such that

- the edge groups are quasiconvex in `G`;
- the edge groups at each vertex form an almost malnormal collection in the vertex group;
- each vertex group acts properly and cocompactly on a CAT(0) cube complex;
- each vertex group has the extension property for quasiconvex walls relative to each of its
  edge groups;
- for each edge group `G_e ≤ G_v` and each quasiconvex `H ≤ G_v`, `G_e ∩ H` is separable in `G_e`.

Then `G` acts properly and cocompactly on a CAT(0) cube complex `Q̃` with a `G`-equivariant map to
the Bass–Serre tree, and for each edge `e` of the tree there is a hyperplane `D_e`, dual to the
wall `X_e × {0}`, with stabilizer `G_e`, which preserves the halfspaces of `D_e`, and with
`gD_e ∩ D_e = ∅` for `g ∉ G_e`. The second hypothesis makes each edge group almost malnormal in
`G`: an infinite subgroup of `G_e ∩ gG_eg⁻¹` with `ge ≠ e` fixes the edges `e` and `ge` of the
Bass–Serre tree and the path between them, hence two distinct darts of that path with a common
target, whose stabilizers meet in a finite group. Route (Hsu–Wise's proof):

- edge groups are hyperbolic (0.1); the separability hypothesis makes them residually finite and,
  with finitely many conjugacy classes of finite subgroups (0.1), virtually torsion-free;
- for each edge, `G'_e` is the intersection of the extension-assuring normal subgroups of its two
  vertex groups; a sufficient collection of codimension-1 quasiconvex walls of `G'_e` comes from
  the hyperplanes of a `G_e`-cocompact convex subcomplex of a vertex complex
  (0.7), and these *horizontal* walls extend into the vertex groups as
  *immigrant* `B`-walls with `B` quasiconvex (8.7). By the translation of 8.7 these are walls of
  the group `G_v` in the sense of 0.8, as are the *native* walls given by
  the halfspaces of the hyperplanes of the vertex complex pulled back by an orbit map. Together
  they form a wallspace on `G_v` with finitely many orbits of walls and quasiconvex stabilizers,
  so `G_v` acts cocompactly on its dual `A'_v` (0.8), and properly, the
  native walls alone giving `#(1, g) → ∞` (0.8);
- convex cores `C_e ⊆ A_v ⊆ A'_v` (0.7), and the collared wallspace `X_v = A_v⁺` of 8.4 in which the
  hyperplanes of `A_v` meeting `C_e × [−1, 1]` other than the horizontal ones are turned.
  Construction 4.9 (8.4) needs each `Stab⁺(B)` separable in `G_e`, for `B` a hyperplane of `C_e`: it
  is `G_e ∩ Stab⁺(D')` for the hyperplane `D'` of `A'_v` containing `B`, and `Stab⁺(D')` is
  quasiconvex in `G_v` (0.7), so the separability hypothesis applies. 8.5 makes the new walls of
  `X_v` embedded, with quasiconvex stabilizers acting cocompactly on them, and linearly separating,
  and `G_v` acts properly and cocompactly on their dual (Theorem 5.14);
- edge spaces `X_e` the cube complexes dual to the horizontal walls, on which `G_e` acts properly
  (the collection is sufficient) and cocompactly (0.8), with hyperplanes
  cocompact under their stabilizers (0.7). Their finite point stabilizers fix
  points of the convex subcomplex `C_e` (0.7), so Lemma 6.14 (8.6) gives
  Lipschitz equivariant maps `φ_{±e} : X_e → C_e × {1}`. They are quasi-isometric embeddings into
  `X_v`: `X_e` is within bounded distance of an orbit `G_e x`, the orbit maps of `G_e` to `X_e` and
  of `G_v` to `X_v` are quasi-isometries (0.1), and `G_e` is undistorted in
  `G_v` (0.1). This verification is this roadmap's; Hsu–Wise state the
  maps as quasi-isometric embeddings;
- the maps are insertions of wallspaces (no backtracking, 8.5, Lemma 5.10, makes `ι` injective,
  and only the extended horizontal walls sever `X_e`), so `X` is a tree of wallspaces satisfying
  the hypotheses of Theorem 6.12 (8.6), which gives the proper cocompact action on the dual cube
  complex `Q̃`. Remark 8.3 records that the dual is cocompact when `G` is hyperbolic and discusses
  the parabolic subgroups of the relatively hyperbolic case; here cocompactness comes from 8.1 (1)
  through Theorem 6.12, the walls being quasiconvex and cocompact under their stabilizers. The
  hyperplanes `D_e` are Remark 8.4.

*Needs:* 0.1, 0.4, 0.7, 0.8, 8.4, 8.5, 8.6, 8.7.

**Checks.**

- The collection hypothesis is not implied by almost malnormality of each edge group in `G`: in
  `A ∗_C B ∗_C D` with `C` malnormal in `A`, `B`, `D`, `C` is malnormal in `G`, while the two darts
  at `B` have the same stabilizer `C`; collapsing one edge (2.4) gives a one-edge splitting that
  satisfies it.
- `BS(1, 2)` and `ℤ²` are excluded by hyperbolicity and almost malnormality (Hsu–Wise 2015,
  Example 8.7 discusses Baumslag–Solitar groups).

### 8.9 Virtually compact special vertex groups

Prove:

- a hyperbolic group `L` with a finite-index subgroup `L₀` acting properly and cocompactly on a
  CAT(0) cube complex `Y` acts properly and cocompactly on a CAT(0) cube complex. Route (this
  roadmap's): the hyperplane stabilizers `Hⱼ` of representatives of the finitely many `L₀`-orbits of
  hyperplanes of `Y` are quasiconvex in `L₀` (0.7), hence in `L`; pulling back the halfspaces along
  an orbit map `L₀ → Y` and extending over a finite set of right coset representatives `S` of `L₀`
  in `L` gives `Hⱼ`-walls `{U S, V S}` of `L` (0.8); `L` acts cocompactly on the dual cube complex
  of their `L`-translates (0.8), and properly because `#(1, g)` is at least `1/m` times the number
  of hyperplanes of `Y` separating `y` from `g₀ y`, minus the bounded `#(1, s)`, for `g = g₀ s` with
  `g₀ ∈ L₀` and `s ∈ S`, which tends to infinity (0.8). Here `m` bounds the number of hyperplanes of
  `Y` inducing the same partition of the orbit `L₀ y`, finite by cocompactness, since walls are
  indexed by the partitions they induce (0.8). Hsu–Wise take the vertex actions as hypotheses;
- `Splitting.exists_cubeComplex`: if the vertex groups of 8.8's splitting are virtually compact
  special, the last three hypotheses of 8.8 hold, so its conclusion does. Route: vertex groups are
  undistorted (4.2), hence hyperbolic; a virtually compact special group has a finite-index subgroup
  acting properly and cocompactly on the universal cover of a compact special complex (0.9), so the
  first item gives the vertex actions, and 8.7 the extension property and the separability.

*Needs:* 0.7, 0.8, 0.9, 2.1, 4.2, 8.7, 8.8.

**Checks.**

- A product of copies does not give a cocompact action: for `L = ℤ = ⟨t⟩`, `L₀ = 2ℤ` acting on
  `ℝ` by `t² · x = x + 1`, the co-induced action on `ℝ²`, `t · (a, b) = (b, a + 1)`, has
  noncompact quotient. The route above gives the walls `{t^{2k} : k ≥ n} S` and their
  complements, `S = {1, t}`, and the dual cube complex is a line on which `t` acts by a translation.
- Two vertices `F₂` and `F₂` and edge group `⟨a⟩` malnormal in both: the double of `F₂` along
  `⟨a⟩`, free of rank 3, cubulated by a tree.

### 8.10 The cube complex of a splitting

Prove, for the cube complex `Q̃` of 8.8 with its hyperplanes `D_e`:

- each edge `e` of the Bass–Serre tree is dual to exactly one hyperplane `D_e` (Hsu–Wise 2015,
  Definition 6.5: the wall `X_e × {0}` of `X`; distinct edges give distinct walls, and hyperplanes
  correspond to nonvacuous walls, 0.8);
- the components of `Q̃ − ⋃ₑ N°(D_e)` are the subcomplexes `Q_v`, one for each vertex `v`, where
  `Q_v` is the intersection over the edges `e` at `v` of the halfspaces of `D_e` on the side of
  `v`, minus the open carriers. Route (this roadmap's): a 0-cube orients each `X_e × {0}`, these
  orientations pairwise meet, and all but finitely many point towards any given vertex
  (0.8), so they point towards a unique vertex `v`, and the 0-cube lies in
  `Q_v`; the canonical cube of a point of `X_v` lies in `Q_v`, so `Q_v` is nonempty; `Q_v` is an
  intersection of halfspaces, so convex (0.7), hence connected;
- `gQ_v = Q_{gv}`, so the stabilizer of `Q_v` is `G_v`, which acts on it properly and cocompactly:
  if a cube and its `g`-translate both lie in `Q_v` then `g ∈ G_v`, so the finitely many orbits of
  cubes of `Q̃` give finitely many `G_v`-orbits in `Q_v`;
- the carrier `N(D_e)` is `D_e × [−1, 1]` (0.7), and since `G_e` preserves the
  halfspaces of `D_e` (8.8), `G_e \ N(D_e) = (G_e \ D_e) × [−1, 1]`, in which `G_e \ D_e` is an
  embedded two-sided hyperplane. Hsu–Wise's Remark 8.4 records the halfspace preservation; the
  deduction is this roadmap's.

*Needs:* 0.7, 0.8, 8.8.

**Checks.**

- For a free product `A ∗ B`, with trivial edge group, `X_e` is a point and no other wall of `X`
  crosses `X_e × {0}`, so each `D_e` is the midpoint of a single edge of `Q̃`, and `Q̃` is the union
  of the `Q_v` joined by these edges in the pattern of the Bass–Serre tree.

### Examples

Free groups doubled along malnormal cyclic subgroups; surface groups split along a separating
curve; `ℤ` and its index-two subgroup for the vertex actions of 8.9.

### Dependencies

Layers 0, 2, 4 and 6.

## Layer 9: malnormal special combination and the MQH theorem

### 9.1 Malnormal special combination

Prove:

- *specializing a given cubulation*: if a hyperbolic virtually compact special group `L` acts
  properly and cocompactly on a CAT(0) cube complex `Y`, there is a torsion-free finite-index
  `J ≤ L` with `J \ Y` a compact special cube complex. Route (through the Haglund–Wise criterion of
  0.9, for the given `Y`): `L` has a torsion-free finite-index `L₀` (0.9), which acts freely, since
  cube stabilizers are finite, with compact NPC quotient `L₀ \ Y` and `π₁ = L₀` (0.7); every
  quasiconvex subgroup of `L₀` is quasiconvex in `L`, hence separable in `L` (0.9) and in `L₀`
  (0.4); so `L₀ \ Y` has a finite special cover (0.9), the quotient by some finite-index `J ≤ L₀`;
- `Splitting.isVirtuallyConvexInRAAG` (Wise, Theorem 11.3, for finite graphs of groups): a
  hyperbolic group splitting as a finite graph of groups with quasiconvex edge groups almost
  malnormal in `G` and virtually compact special vertex groups is virtually compact special; and
  its malnormal case `Splitting.isVirtuallyConvexInRAAG_of_isTISubgroup` (AGM Theorem 6.2).

Route for the second item (AGM, proof of Theorem 6.2, adapted to almost malnormality and torsion):

- *one edge suffices*: collapse all but one edge orbit (2.4); the new vertex groups are undistorted
  (4.2), hence hyperbolic, split over fewer edge orbits with edge groups almost malnormal in `G`,
  hence in them, and are virtually compact special by induction on the number of edge orbits;
- *one edge*: a one-edge splitting satisfies the collection hypothesis of 8.8 (for `A ∗_C`, the
  collection `{C, tCt⁻¹}` at `A` is almost malnormal because `C` is almost malnormal in `G`), so
  by 8.9 `G` acts properly and cocompactly on a CAT(0) cube complex `Q̃`, with the hyperplane
  `P̃ = D_e` of an edge `e`, whose stabilizer is `C`, with `gP̃ ∩ P̃ = ∅` for `g ∉ C`, and with
  `C \ P̃` an embedded two-sided hyperplane of `C \ N(P̃)` (8.10);
- the components of `Q̃ − G N°(P̃)` are the convex `Q_v`, on which the conjugates `G_v` of the
  vertex groups act properly and cocompactly (8.10); the first item gives torsion-free
  finite-index `J ≤ G_v` with `J \ Q_v` special;
- Haglund–Wise's torsion form 7.8 concludes, and 0.9 converts the special quotient to
  `IsVirtuallyConvexInRAAG`.

AGM instead build the cube complex from convex cores of the vertex and edge groups glued as in 6.1
(AGM, proof of Theorem 6.2, Cases 1 and 2, citing Haglund's Theorem 2.28 for the cores,
0.7 here); both routes need the Hsu–Wise cubulation. AGM Remark 6.4 records
that only malnormality of each edge group in the group it splits is used.

*Needs:* 0.4, 0.7, 0.9, 2.4, 4.2, 7.8, 8.8, 8.9, 8.10.

**Checks.**

- `F₂ ∗_{⟨a⟩} F₂` with `⟨a⟩` malnormal: free, virtually compact special.
- `ℤ/2 × F₂` split as `ℤ/2 × (⟨a⟩ ∗ ⟨b⟩) = (ℤ/2 × ⟨a⟩) ∗_{ℤ/2} (ℤ/2 × ⟨b⟩)`: the edge group `ℤ/2` is
  finite, so almost malnormal but not malnormal; the theorem applies with torsion.

### 9.2 The malnormal quasiconvex hierarchy theorem

Prove `Hierarchy.isVirtuallyConvexInRAAG` (Wise, Theorem 11.2): a hyperbolic group with a
quasiconvex locally almost malnormal hierarchy whose terminal groups are virtually compact special
is virtually compact special. Route: induction from the leaves; every group `L` at every level is
undistorted in `G` (4.2), hence hyperbolic, and its edge groups are undistorted in `L` (4.2) and
almost malnormal in `L`, so 9.1 applies to `L`. Deduce
`Hierarchy.isVirtuallyConvexInRAAG_of_isMalnormal` (AGM Theorem 6.1), the form with every edge
group malnormal in `G` (4.1).

*Needs:* 4.1, 4.2, 6.3, 9.1.

**Checks.**

- The leaf hierarchy: the theorem says that a virtually compact special hyperbolic group is
  virtually compact special.
- The surface group hierarchy (4.1, Checks): closed hyperbolic surface groups are virtually
  compact special.
- `ℤ²` with its hierarchy is excluded twice: it is not hyperbolic and the hierarchy is not almost
  malnormal.

### 9.3 Groups with a malnormal quasiconvex hierarchy

Wise's class MQH (Wise, Definition 11.1) is the smallest class containing the finite groups and
closed under amalgams `A ∗_B C` and HNN extensions `A ∗_B` with `B` quasiconvex and almost malnormal
in the result. Prove that a group is in MQH exactly when it has a quasiconvex locally almost
malnormal hierarchy terminating in finite groups (2.4, 4.1), and
`Hierarchy.isHyperbolicGroup_and_isVirtuallyConvexInRAAG`: such a group is hyperbolic (6.3) and
virtually compact special (9.2). Consequently (0.9) groups in MQH are linear over `ℤ`, virtually
torsion-free, have all quasiconvex subgroups separable, and are large unless virtually cyclic; and
they are in QVH (6.4).

*Needs:* 0.9, 6.3, 6.4, 9.2.

**Checks.**

- `PSL(2, ℤ) = ℤ/2 ∗ ℤ/3` is in MQH (trivial edge group), hyperbolic and virtually free.
- Free products of finitely many finite groups are in MQH.

### Examples

Closed hyperbolic surface groups; `F₂ ∗_{⟨a⟩} F₂`; free products of finite groups; `ℤ/2 × F₂`.

### Dependencies

Layers 0, 2, 4, 6, 7 and 8.

## Layer 10: examples and applications

### 10.1 Malnormal amalgams of free groups

Prove `Splitting.exists_cubeComplex_and_isVirtuallyConvexInRAAG_of_free` (Hsu–Wise 2015, Corollary
B): an amalgam `F₁ ∗_M F₂` of finitely generated free groups along a finitely generated subgroup `M`
malnormal in both factors acts properly and cocompactly on a CAT(0) cube complex and is virtually
compact special. In the Lean statement the amalgam is a splitting whose quotient graph has two
vertices and one geometric edge. Route: finitely generated subgroups of free groups are quasiconvex;
`M` malnormal in each factor is malnormal in `G` (7.7), which is hyperbolic (0.3); `M` is
quasiconvex in `G` (0.3); free groups are virtually compact special; 8.9 and 9.1. Prove the HNN
analogue `F ∗_M` with `M` and its image conjugately separated, and
`Splitting.exists_cubeComplex_of_isCyclic` (Hsu–Wise 2015, Corollary C): a hyperbolic amalgam or HNN
extension, that is, a splitting with one geometric edge in its quotient graph, of groups acting
properly and cocompactly on CAT(0) cube complexes along an infinite cyclic subgroup malnormal in `G`
acts properly and cocompactly on a CAT(0) cube complex. Route for Corollary C: 8.8, whose hypotheses
hold: infinite cyclic subgroups of hyperbolic groups are quasiconvex (0.1); the collection at a
vertex is `{C}` or `{C, tCt⁻¹}`, almost malnormal since `C` is malnormal in `G`; the extension
property is the cyclic case of 8.7; and every subgroup of `ℤ` is separable (0.4).

*Needs:* 0.1, 0.3, 0.4, 7.7, 8.7, 8.8, 8.9, 9.1.

**Checks.**

- `⟨a, b⟩ ∗_{⟨w⟩} ⟨c, d⟩` with `w` not a proper power is the double-type amalgam; for
  `w = [a, b]` and the second factor `⟨c, d⟩` with `w ↦ [c, d]` it is the genus 2 surface group.
- With `M = ⟨a²⟩`, not malnormal in `⟨a, b⟩`, the corollary does not apply.

### 10.2 Lattices with many totally geodesic hyperplanes

Prove (Haglund–Wise 2012, Theorem 10.1 with Proposition 10.2 and Lemma 10.3): let `G` be a
uniform lattice in `Isom(ℍⁿ)` and `H₁, …, Hₖ` totally geodesic copies of `ℍⁿ⁻¹` with cocompact
stabilizers, such that every geodesic segment of length `D` meets some `gHᵢ`. Then `G` acts
properly and cocompactly on a CAT(0) cube complex whose hyperplane stabilizers are those of the
`gHᵢ`, and has a finite-index subgroup acting with special quotient. Route:

- the family of translates `gHᵢ` is locally finite (Haglund–Wise 2012, proof of Lemma 10.10,
  second paragraph): with a ball `A` of `Hᵢ` whose `Stab(Hᵢ)`-translates cover `Hᵢ`, the `g` with
  `gHᵢ` meeting a ball `B` lie in finitely many cosets `g Stab(Hᵢ)`, by properness of the action of
  `G` on `ℍⁿ`;
- the walls of the `gHᵢ` are geometric walls (0.8), cocompactness is 0.8, and properness holds
  because every element of infinite order has an axis, which crosses some `gHᵢ` transversally, so
  that the wall cuts it (0.8), and torsion subgroups are finite (0.1);
- the stabilizer of `Hᵢ` is `C ∩ G` for the centralizer `C` of the reflection `r` in `Hᵢ` in the
  finitely generated linear, hence residually finite (0.4), group `⟨G, r⟩`, and centralizers are
  separable in residually finite groups (Haglund–Wise 2012, Lemma 10.3), so it is separable in `G`
  (0.4);
- a torsion-free finite-index subgroup `G₀` (Selberg's lemma,
  BallQuotientsAndComplexHyperbolicLattices §6.3, `G` being a finitely generated linear group in
  characteristic `0`) acts freely, and 7.9 applied to the compact quotient of the cube complex by
  `G₀` gives the special finite cover.

*Needs:* 0.1, 0.4, 0.8, 7.9; BallQuotientsAndComplexHyperbolicLattices §6.3.

**Checks.**

- Right-angled reflection groups in `ℍ²` and `ℍ³` (the right-angled pentagon group, the
  right-angled dodecahedron group) satisfy the hypotheses with the reflection walls.
- The hypothesis on `D` matters: for a closed hyperbolic surface group `G` and `H₁` a lift of a
  simple closed geodesic `γ`, the stabilizers are cocompact, but a closed geodesic disjoint from
  `γ` has lifts meeting no `gH₁`; the dual cube complex is the Bass–Serre tree of the splitting
  along `γ`, on which the cyclic subgroup of that geodesic fixes a vertex, so the action is not
  proper.

### Examples

Amalgams of finitely generated free groups along malnormal subgroups; genus 2 surface groups as
amalgams; right-angled reflection groups.

### Dependencies

Layers 0 and 7 to 9; BallQuotientsAndComplexHyperbolicLattices §6.3.

## Downstream consumers

- CubulatedHyperbolicGroupsAreVirtuallySpecial uses the hierarchy language of Layers 1 and 2
  (AGM §3, including hierarchies of spaces for the virtual hierarchy theorem), induced
  hierarchies (3.2), quasiconvexity and malnormality of hierarchies (4.1, 4.2), virtual
  malnormality (4.3, 4.4: AGM Proposition 3.27, Corollary 3.29 and Theorem 3.30, the last
  also in the form for hyperbolic virtually torsion-free groups with separable edge groups used in
  the proofs of AGM Theorem 10.2 and Agol 2013, Theorem A.42), fully `P`-elliptic hierarchies
  (Layer 5: AGM Definition 3.31, Lemma 3.32 and Theorem 3.33), the class QVH of Agol and AGM, its
  agreement with weak QVH on hyperbolic groups, Agol's Lemma 2.8 and AGM Lemma 10.6 (6.4, 6.5),
  the malnormal special combination theorem and the malnormal quasiconvex hierarchy theorem in
  AGM's forms (9.1, 9.2: AGM Theorems 6.1 and 6.2), and the Haglund–Wise combination theorem with
  torsion (7.8).

## Scope and ownership

This roadmap owns: the statements of Layer 0 as stated there; graph of spaces structures,
hierarchies of spaces and the passage between hierarchies of spaces and of groups (Layer 1);
splittings and hierarchies of groups, their levels, terminal groups and refinement to one-edge
splittings (Layer 2); induced hierarchies (Layer 3); quasiconvex, malnormal and locally almost
malnormal hierarchies, the finite generation of vertex groups, Haglund–Wise's Lemma 9.1 and AGM
Proposition 3.27, Corollary 3.29 and Theorem 3.30 (Layer 4); fully `P`-elliptic hierarchies and AGM
Lemma 3.32 and Theorem 3.33 (Layer 5); cutting and gluing NPC cube complexes along hyperplanes, the
hyperplane hierarchy of a special cube complex, hyperbolicity of quasiconvex almost malnormal
hierarchies, the class QVH and weak QVH, Agol's Lemma 2.8, AGM Lemma 10.6, and the hyperbolic case
of the Bigdely–Wise quasiconvexity criterion with its fine-graph combination (Layer 6); the
Haglund–Wise combination theorem of 2012, with wall projections, elevations, virtually connected
intersections and Theorem 9.2 (Layer 7); the Hsu–Wise cubulation in the hyperbolic case, with
topological wallspaces, the divergence lemma, turns, collared wallspaces and recubulation, trees of
wallspaces, the extension property through Wise's quasiconvex extension theorem, and the structure
of the cube complex of a splitting (Layer 8); the malnormal special combination theorem and Wise's
malnormal quasiconvex hierarchy theorem and class MQH (Layer 9); amalgams of finitely generated free
groups along malnormal subgroups and hyperbolic lattices with many totally geodesic hyperplanes
(Layer 10).

Section 6.6, the case `∅ ⊆ P` of Martínez-Pedroza's theorem on nested peripheral structures for a
hyperbolic group, belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 6, which owns that
theorem and states it inside the route of its §6.3; 6.7 needs it.

Layer 0 states what this roadmap uses of the theories of hyperbolic groups, separability, relatively
hyperbolic groups, cube complexes and special cube complexes. Those theories belong to
GromovHyperbolicGroups, ResidualFinitenessAndSubgroupSeparability,
RelativelyHyperbolicGroupsAndDehnFilling, PolyhedralAndCubicalComplexesDictionary,
CATZeroCubeComplexes, CATZeroSpacesPartII, RightAngledArtinGroups and
RightAngledArtinGroupsAndSpecialCubeComplexes; each section of Layer 0 names the roadmap and layer
whose subject it is, and states only the part used here.

Stated elsewhere and used here, not restated:

- graphs of spaces, total spaces, the van Kampen theorem, π₁-injectivity, asphericity, classifying
  realizations and splitting along bicollared subspaces: GraphsOfSpaces;
- Haken hierarchies: GeometricTopology §§8.3 and 8.3.1, cited as examples;
- graphs of groups, Bass–Serre trees and the structure theorem, induced splittings, collapses:
  FreeGroupsAndLimitGroups Layer 4 and Tau Ceti;
- word metrics, geometric actions, hyperbolic spaces and groups, quasiconvex subgroups, fine
  graphs and the graph form of relative hyperbolicity: CoarseGeometryOfGroupsDictionary;
- the definition of CAT(0) spaces: CATZeroSpaces;
- Selberg's lemma: BallQuotientsAndComplexHyperbolicLattices §6.3.

Left to other roadmaps:

- the malnormal special quotient theorem, Wise's quasiconvex hierarchy theorem (QVH equals
  virtually compact special for hyperbolic groups, AGM Theorem 10.2), AGM Proposition 10.7, the
  virtual hierarchy theorem and Agol's theorem that hyperbolic cubulated groups are virtually
  special: CubulatedHyperbolicGroupsAreVirtuallySpecial;
- virtual fibering and the virtual Haken theorem: VirtualFibering and
  VirtualPropertiesOfThreeManifoldGroups.

Not treated here: the relatively hyperbolic Hsu–Wise theorem (Main Theorem 8.1 with virtually
abelian parabolics and cosparse actions, Theorem 8.5), Haglund–Wise's arithmetic lattices of
simple type (Theorems 1.6 and 10.4), Wise's special combination for groups hyperbolic relative to
abelian subgroups and his treatment of one-relator groups with torsion, which need the quasiconvex
hierarchy theorem.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/Group/Subgroup/*`, `Mathlib/GroupTheory/Index.lean`: `Subgroup.FiniteIndex`,
  `Subgroup.Normal`, `Subgroup.subgroupOf`, `Subgroup.relIndex`, `Subgroup.map`; Layers 2 to 6
  and the Lean statements.
- `Mathlib/GroupTheory/GroupAction/Defs.lean`: `MulAction.stabilizer`; 2.1, 6.7, 10.1.
- `Mathlib/Algebra/Group/End.lean` (`MulAut.conj`); conjugate subgroups in 2.2, 3.2, 4.4.
- `Mathlib/Algebra/Group/Monoid.lean` (`IsMulTorsionFree`); 4.3, 6.5.
- `Mathlib/GroupTheory/Generators.lean` (`Group.Generators`),
  `Mathlib/Geometry/Group/WordMetric.lean` (`Group.Generators.wordLength`,
  `Group.Generators.normedGroup`); through the copied `IsUndistorted` and `IsHyperbolicGroup`.
- `Mathlib/GroupTheory/Finiteness.lean` (`Group.FG`, `Subgroup.FG`); 4.1, 10.1.
- `Mathlib/GroupTheory/FreeGroup/Basic.lean` (`FreeGroup`),
  `Mathlib/Algebra/Group/DivInvMonoid.lean` (`IsCyclic`); 10.1.
- `Mathlib/GroupTheory/PresentedGroup.lean`, `Mathlib/Combinatorics/SimpleGraph/Cayley.lean`:
  `PresentedGroup`, `SimpleGraph.mulCayley`; through the copied `IsVirtuallyConvexInRAAG`.
- `Mathlib/Topology/Homotopy/Equiv.lean` (`ContinuousMap.HomotopyEquiv`); 1.1.
- `Mathlib/GroupTheory/PushoutI.lean`, `Mathlib/GroupTheory/HNNExtension.lean`:
  `Monoid.PushoutI`, `HNNExtension`; one-edge splittings in 2.1, 6.1.
- `Mathlib/GroupTheory/ResiduallyFinite.lean` (`Group.ResiduallyFinite`),
  `Mathlib/Topology/Order.lean` (`TopologicalSpace.generateFrom`); 0.4, through the copied
  `profiniteTopology`.
- `Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean` (`FundamentalGroup`),
  `Mathlib/AlgebraicTopology/FundamentalGroupoid/SimplyConnected.lean` (`SimplyConnectedSpace`),
  `Mathlib/Topology/Covering/Basic.lean` (`IsCoveringMap`); 0.6.
- `Mathlib/Combinatorics/SimpleGraph/Metric.lean` (`SimpleGraph.dist`); 0.7, through the copied
  `interval`.

### From Tau Ceti

- `TauCeti/GroupTheory/GTree/Basic.lean`: `TauCeti.GTree`, `TauCeti.GTree.quotient`,
  `TauCeti.GTree.quotientMap`, `TauCeti.GTree.point`, `TauCeti.GTree.IsEllipticSubgroup`; 2.1,
  5.1, and `Splitting`.
- `TauCeti/GroupTheory/GTree/Restrict.lean`: `TauCeti.GTree.comap`,
  `TauCeti.GTree.stabilizer_comap_vertex`, `TauCeti.GTree.stabilizer_comap_dart`; 3.1.
- `TauCeti/GroupTheory/GTree/Lifting.lean`, `TauCeti/GroupTheory/GTree/QuotientGraphOfGroups.lean`:
  `TauCeti.GTree.Lifting`, `TauCeti.GTree.Lifting.graphOfGroups`,
  `TauCeti.GTree.Lifting.π₁TreeEquiv`; 2.1.
- `TauCeti/GroupTheory/GTree/Collapse.lean`: `TauCeti.GTree.collapse`; 2.4.
- `TauCeti/GroupTheory/GTree/FixedPoint.lean`: `TauCeti.GTree.isEllipticSubgroup_of_finite`; 2.3,
  5.2.
- `TauCeti/GroupTheory/GraphOfGroups/Basic.lean`,
  `TauCeti/GroupTheory/GraphOfGroups/Presentation.lean`:
  `TauCeti.GraphOfGroups`, `TauCeti.GraphOfGroups.π₁Tree`; Conventions, 2.1.
- `TauCeti/GroupTheory/GraphOfGroups/BassSerre/Tree.lean`: `TauCeti.GraphOfGroups.bassSerreTree`;
  2.1.
- `TauCeti/GroupTheory/GraphOfGroups/BassSerre/Torsion.lean`:
  `TauCeti.GraphOfGroups.π₁.exists_vertexHom_eq_of_isOfFinOrder`; 6.5.
- `TauCeti/Combinatorics/Graph/Serre/Basic.lean`,
  `TauCeti/Combinatorics/Graph/Serre/SpanningTree.lean`:
  `TauCeti.SerreGraph`, `TauCeti.SerreGraph.SpanningTree`; Conventions.
- `TauCeti/Combinatorics/Graph/Serre/Convex/Basic.lean`: `TauCeti.SerreGraph.IsConvex`; 6.7.
- `TauCeti/GroupTheory/TrivialIntersection.lean`: `TauCeti.IsTISubgroup`; 0.3, 4.1, 4.3, 4.4, 9.1.
- `TauCeti/AlgebraicTopology/UniversalCover/Basic.lean`: `TauCeti.UniversalCover`; 0.6.

### From TauCetiRoadmap.GraphsOfSpaces

- `GraphOfSpaces`, `GraphOfSpaces.TotalSpace` (§§2.1, 2.2), homotopy invariance (§2.6); 0.10,
  1.1.
- `GraphOfSpaces.Basing`, `Basing.π₁Graph`, `GraphOfSpaces.exists_vanKampenEquiv` (§§3.1, 3.3,
  3.4); 1.2.
- `PreGraphOfGroups.classifyingGraph`, `PreGraphOfGroups.exists_classifyingRealizationEquiv`
  (§4.2); 1.2, 1.3.
- `GraphOfSpaces.injective_map_vertexIncl`, `GraphOfSpaces.injective_map_cylinder` (§5.1); 1.2.
- Splitting along a bicollared subspace and gluing along collars (§§6.1, 6.2); 1.4, 6.1.

### From TauCetiRoadmap.GeometricTopology

- Haken hierarchies, §8.3, and compact Haken manifolds with boundary patterns, §8.3.1 item 1;
  examples in 1.4.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- Graphs of groups and their fundamental groups, normal forms, one-edge graphs of groups as
  amalgams and HNN extensions, the Bass–Serre tree and the structure theorem (§§4.1–4.8); 0.3,
  0.4, 2.1, 4.2.
- Induced splittings, `GraphOfGroups.inducedSplitting` (§4.10); 3.1.
- Kurosh decompositions (§4.11) and collapses of splittings (§4.12); 2.3, 2.4.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- Word metrics and the change of generators (§1.4), quasi-geodesics (§1.3), geometric actions
  (§2.2), Gromov hyperbolic spaces and slim triangles (§§3.1, 3.3); 0.1, 0.2.
- Hyperbolic groups and quasiconvex subgroups (§§4.1, 4.2), through `IsHyperbolicWith`,
  `WordMetric`, `IsHyperbolicWithGenerators` and `IsHyperbolicGroup` as copied in
  `Suggested.lean`; 0.1, 0.5, 6.6.
- Fine graphs and the graph form of relative hyperbolicity (§§6.1, 6.2); 0.5, 6.7.

### From TauCetiRoadmap.CATZeroSpaces

- CAT(0) spaces (Layer 1); 0.10.

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- Selberg's lemma in characteristic `0`: a finitely generated linear group has a torsion-free
  normal subgroup of finite index (§6.3); 10.2.

## References

- I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and J. F.
  Manning, Documenta Math. 18 (2013), 1045–1087; arXiv:1204.2810. Cited as Agol 2013, with the
  statement numbers of arXiv:1204.2810v1 (Definition 2.6, Lemma 2.8, Theorem A.42), which differ
  from those of the published version.
- I. Agol, D. Groves and J. F. Manning, *An alternate proof of Wise's malnormal special quotient
  theorem*, Forum Math. Pi 4 (2016), e1; arXiv:1405.0726. Cited as AGM; Theorem 2.6, Section 3
  (Definitions 3.1–3.31, Proposition 3.18 to Theorem 3.33), Section 6 (Theorems 6.1, 6.2, Remark
  6.4) and Section 10 (Definition 10.1, Theorem 10.2, Lemma 10.6).
- F. Haglund and D. T. Wise, *A combination theorem for special cube complexes*, Ann. of Math.
  176 (2012), 1427–1482; statement numbers of the 2011 preprint.
- F. Haglund and D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620.
  Cited as Haglund–Wise 2008.
- T. Hsu and D. T. Wise, *Cubulating malnormal amalgams*, Invent. Math. 199 (2015), 293–331.
- G. C. Hruska and D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom. Topol. 13
  (2009), 1945–1988.
- D. T. Wise, *The structure of groups with a quasiconvex hierarchy*, manuscript (2012); numbering
  of the version of October 29, 2012 (Definition 11.1, Theorems 11.2 and 11.3, Remark 11.4,
  Definition 11.5, Definitions 6.4 and 6.5, Theorem 6.6, Corollary 6.8, Lemma 6.9, Remark 6.10,
  Proposition 6.17, Proposition 7.8, Proposition 8.3). Published as
  Annals of Mathematics Studies 209 (2021).
- D. T. Wise, *From riches to raags: 3-manifolds, right-angled Artin groups, and cubical
  geometry*, CBMS Regional Conference Series in Mathematics 117, AMS (2012); background for the
  hierarchy chapters.
- M. Bestvina and M. Feighn, *A combination theorem for negatively curved groups*, J. Differential
  Geom. 35 (1992), 85–101.
- I. Kapovich, *The combination theorem and quasiconvexity*, Internat. J. Algebra Comput. 11
  (2001), 185–216.
- R. Gitik, M. Mitra, E. Rips and M. Sageev, *Widths of subgroups*, Trans. Amer. Math. Soc. 350
  (1998), 321–329. Cited as GMRS.
- H. Bigdely and D. T. Wise, *Quasiconvexity and relatively hyperbolic groups that split*, Michigan
  Math. J. 62 (2013), 387–406; arXiv:1211.1993 (Definitions 0.1 and 2.1, Theorem 1.4,
  Corollary 1.6, Theorem 2.6, Theorems 4.12 and 4.13).
- E. Martínez-Pedroza and D. T. Wise, *Relative quasiconvexity using fine hyperbolic graphs*,
  Algebr. Geom. Topol. 11 (2011), 477–501.
- E. Martínez-Pedroza, *On quasiconvexity and relatively hyperbolic structures on groups*, Geom.
  Dedicata 157 (2012), 269–290; arXiv:0811.2384 (Theorem 1.1, numbering of arXiv version 4). Cited
  as Martínez-Pedroza 2012.
- G. C. Hruska and D. T. Wise, *Finiteness properties of cubulated groups*, Compositio Math. 150
  (2014), 453–506; arXiv:1209.1074, numbering of version 3. Cited as Hruska–Wise 2014 (§2.1, Remark
  2.3, Definitions 2.10, 2.11 and 3.6, Construction 3.2, Theorem 3.7, Propositions 3.8–3.10, Remark
  3.11, Corollary 3.13, Theorems 5.2, 5.5 and 7.1, Lemmas 7.2 and 7.3; Theorem 7.12, cited by
  Hsu–Wise for sparse cubulation).
- M. Sageev and D. T. Wise, *Cores for quasiconvex actions*, Proc. Amer. Math. Soc. 143 (2015),
  2731–2741 (the angle lemma cited by Hsu–Wise as Lemma 5.11).
- H. Bass, *Covering theory for graphs of groups*, J. Pure Appl. Algebra 89 (1993), 3–47.
- M. R. Bridson and A. Haefliger, *Metric spaces of non-positive curvature*, Grundlehren der
  mathematischen Wissenschaften 319, Springer (1999). Cited as BH, by part, chapter and item
  (I.1.9, I.1.12, I.8.19, II.1.2, II.4.1, II.5.20, II.11.6, II.11.13, III.H.1.7, III.H.1.9,
  III.H.1.13, III.H.1.17, III.Γ.3.2, III.Γ.3.10, III.Γ.3.20).
- C. Druțu and M. Kapovich, *Geometric group theory*, AMS Colloquium Publications 63 (2018).
  Cited as DK18 (Theorem 8.37, Lemmas 11.3, 11.4, 11.6 and 11.57, Theorem 11.40, Corollary 11.43,
  Theorems 11.49 and 11.50, Proposition 11.58, Remark 11.128, Theorem 11.212).
- É. Ghys and P. de la Harpe (eds.), *Sur les groupes hyperboliques d'après Mikhael Gromov*,
  Progress in Mathematics 83, Birkhäuser (1990) (Chapitre 8, Corollaire 36).
- M. Coornaert, T. Delzant and A. Papadopoulos, *Géométrie et théorie des groupes : les groupes
  hyperboliques de Gromov*, Lecture Notes in Mathematics 1441, Springer (1990) (Chapitre 3,
  Théorème 1.4).
- A. Yu. Ol'shanskii, *On residualing homomorphisms and G-subgroups of hyperbolic groups*,
  Internat. J. Algebra Comput. 3 (1993), 365–409 (Lemma 1.16).
- J.-P. Serre, *Trees*, Springer (1980) (II.2.6, Proposition 11).
- B. A. F. Wehrfritz, *Infinite linear groups*, Ergebnisse der Mathematik und ihrer Grenzgebiete
  76, Springer (1973) (Theorem 4.3).
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv:1205.0202, numbering of version 3. Cited as AFW ((C.25)).
- D. V. Osin, *Relatively hyperbolic groups: intrinsic geometry, algebraic properties, and
  algorithmic problems*, Mem. Amer. Math. Soc. 179 (2006), no. 843; arXiv:math/0404040
  (Definition 4.9, Proposition 4.10). Cited as Osin 2006.
- B. H. Bowditch, *Relatively hyperbolic groups*, Internat. J. Algebra Comput. 22 (2012), 1250016
  (Theorem 7.11).
- G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*, Algebr.
  Geom. Topol. 10 (2010), 1807–1856; arXiv:0801.4596 (Theorem 1.5).
- F. Haglund, *Finite index subgroups of graph products*, Geom. Dedicata 135 (2008), 167–209
  (Theorem 2.28 and Theorem H, as cited in AGM). Cited as Haglund 2008.
- F. Haglund, *Isometries of CAT(0) cube complexes are semi-simple*, arXiv:0705.3386 (2007)
  (Theorem 1.4, Lemmas 4.2 and 6.1). Cited as Haglund 2007.
- M. Sageev, *Ends of group pairs and non-positively curved cube complexes*, Proc. London Math.
  Soc. (3) 71 (1995), 585–617 (§4, Theorem 4.10).
- M. A. Roller, *Poc sets, median algebras and group actions: an extended study of Dunwoody's
  construction and Sageev's theorem*, Habilitationsschrift, Universität Regensburg (1998);
  arXiv:1607.07747 (Theorems 2.2, 2.7, 2.8, 10.3 and 11.9). Cited as Roller 1998.
- I. J. Leary, *A metric Kan–Thurston theorem*, J. Topol. 6 (2013), 251–284; arXiv:1009.1540
  (Theorem C.9).
- A. Minasyan, *Separable subsets of GFERF negatively curved groups*, J. Algebra 304 (2006),
  1090–1100; arXiv:math/0502101 (Corollary 2.7).
