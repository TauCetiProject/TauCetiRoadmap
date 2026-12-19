# Roadmap: Cubulated hyperbolic groups are virtually special

**Summary.** A group is *virtually compact special* when it has a finite-index subgroup that is the
fundamental group of a compact special cube complex, a nonpositively curved cube complex whose
hyperplanes avoid the four pathologies of Haglund and Wise; equivalently, a finite-index subgroup is
a convex subgroup of a right-angled Artin group. Such groups are linear over `ℤ`, and when they are
hyperbolic all their quasiconvex subgroups are separable. This roadmap proves that the hyperbolic
groups with this property are exactly the hyperbolic groups that act properly and cocompactly on
CAT(0) cube complexes, and exactly the hyperbolic groups with a quasiconvex virtual hierarchy. The
proofs combine Dehn filling of relatively hyperbolic groups with the combination theorems for
special cube complexes. The main application is to closed hyperbolic 3-manifolds: their fundamental
groups act freely and cocompactly on CAT(0) cube complexes, so they are virtually compact special,
linear over `ℤ`, large and virtually RFRS, with all quasiconvex subgroups separable.

The headline theorems are these.

- *The malnormal special quotient theorem (Wise; Agol–Groves–Manning).* Let `G` be hyperbolic and
  virtually compact special, and `(G, P)` relatively hyperbolic. There are `Ṗ_i ⊴˙ P_i` such that
  every filling `G → G(N_1, …, N_m)` with `N_i ≤ Ṗ_i` and each `P_i/N_i` hyperbolic and virtually
  compact special is hyperbolic and virtually compact special (AGM, Theorem 2.7); in particular
  every filling with `N_i ≤ Ṗ_i` of finite index in `P_i` is (AGM, Corollary 2.8; Agol, Theorem
  A.8).
- *The quasiconvex hierarchy theorem (Wise; AGM, Theorem 10.2; Agol, Theorems A.41 and A.42).* A
  hyperbolic group is virtually compact special if and only if it lies in the class QVH of
  hyperbolic groups with a quasiconvex virtual hierarchy. A hyperbolic group splitting as a finite
  graph of groups with quasiconvex edge groups and virtually compact special vertex groups is
  virtually compact special.
- *Weak separation (Agol, Theorem A.1).* If `H` is a quasiconvex virtually compact special
  subgroup of a hyperbolic group `G` and `g ∉ H`, there is a hyperbolic quotient of `G` in which
  `H` has finite image not containing the image of `g`; the quotient can moreover be taken
  injective on any given finite set.
- *Agol's theorem (Agol, Theorem 1.1 and Corollary 1.2).* A hyperbolic group acting properly and
  cocompactly on a CAT(0) cube complex `X` has a finite-index subgroup acting freely on `X` with
  compact special quotient. It is linear over `ℤ`, virtually RFRS, all its quasiconvex subgroups
  are separable, and it is large unless it is virtually cyclic.
- *Improper actions (Groves–Manning, Theorem D).* A hyperbolic group acting cocompactly on a CAT(0)
  cube complex with quasiconvex virtually compact special cell stabilisers is virtually compact
  special.
- *Closed hyperbolic 3-manifolds (Bergeron–Wise, Theorem 5.3).* The fundamental group of a closed
  hyperbolic 3-manifold acts freely and cocompactly on a CAT(0) cube complex. Every cocompact
  Kleinian group is virtually compact special, linear over `ℤ`, large and virtually RFRS, and its
  quasiconvex (equivalently, geometrically finite) subgroups are separable.

The roadmap consumes RelativelyHyperbolicGroupsAndDehnFilling for relatively hyperbolic pairs,
fillings, the Dehn filling theorem, its quasiconvex refinements and height reduction;
CubicalHierarchiesAndCombination for hierarchies, the class QVH, virtual malnormality and the
malnormal quasiconvex hierarchy theorem; RightAngledArtinGroupsAndSpecialCubeComplexes for special
cube complexes and their algebraic consequences; CATZeroCubeComplexes for hyperplanes, the cubical
subdivision, convex cores, Sageev's construction and the Bergeron–Wise criterion;
CATZeroSpacesPartII for the gluing of NPC spaces along orbi-covers; GromovHyperbolicGroups for
hyperbolic groups, height, malnormal cores and the combination theorem of Bestvina and Feighn; and
SurfaceSubgroupsOfHyperbolicThreeManifolds for the quasi-Fuchsian surfaces of Kahn and Markovic.

Layer 1 proves the combination theorem of Agol–Groves–Manning for locally convex subspaces of
compact NPC spaces. Layers 2 and 3 build the double-dot hierarchy of an augmented cube complex and
prove the virtual relative hierarchy theorem. Layer 4 pushes hierarchies through Dehn fillings,
and Layer 5 proves the malnormal special quotient theorem. Layer 6 proves the quasiconvex
hierarchy theorem and Layer 7 Agol's weak separation theorem. Layers 8 to 12 are Agol's proof of
his theorem: a quotient with compact embedded walls, invariant colouring measures on its wall graph,
cubical polyhedra with boundary patterns and their gluing equations, virtual gluing of the
resulting hierarchy, and the assembly. Layer 13 treats cocompact actions with infinite cell
stabilisers, and Layer 14 the applications to Coxeter groups and to hyperbolic 3-manifolds.

## Conventions

- **Hyperbolic groups and quasiconvexity.** Hyperbolic groups are those of
  CoarseGeometryOfGroupsDictionary §4.1 (`IsHyperbolicGroup`); a subgroup of a hyperbolic group
  is quasiconvex exactly when it is undistorted (GromovHyperbolicGroups §8.1), and Lean
  statements use `IsUndistorted`. Group-level uses of geodesic-space theory go through the
  Cayley graph of GromovHyperbolicGroups §1.3. *Elementary* means virtually cyclic.
- **Height, malnormality, cores.** Height is that of GromovHyperbolicGroups §9.1, almost
  malnormal subgroups and collections are those of GromovHyperbolicGroups §9.1, and malnormal
  subgroups are Tau Ceti's `TauCeti.IsTISubgroup`. The malnormal core `D` of a quasiconvex
  `H ≤ G` and the peripheral structure `P` it induces on `G` are those of
  GromovHyperbolicGroups §9.4 (Agol, Definition A.5).
- **Relatively hyperbolic pairs and fillings.** Peripheral structures, relatively hyperbolic pairs
  `(G, P)`, filling kernels `N_i ⊴ P_i`, the filling `G(N) = G/⟪⋃ N_i⟫`, *sufficiently long*
  fillings (those avoiding a finite set `B ⊆ G ∖ {1}`), `H`-fillings, induced fillings and fully
  relatively quasiconvex subgroups are those of RelativelyHyperbolicGroupsAndDehnFilling
  (Conventions, §§1.3, 6.3). A filling is *peripherally finite* if every `N_i` has finite index in
  `P_i` (AGM, Definition 2.4). "Long `A`-fillings" means sufficiently long fillings that are
  `A`-fillings.
- **Finite-index notation.** `H ≤˙ G` and `H ⊴˙ G` mean a subgroup, respectively a normal
  subgroup, of finite index; `(G', P') ⊴˙ (G, P)` is the induced peripheral structure on
  `G' ⊴˙ G` of CubicalHierarchiesAndCombination (Conventions; AGM, Notation 2.9).
- **Special.** Special and compact special cube complexes and virtually compact special groups are
  those of PolyhedralAndCubicalComplexesDictionary §§9.3–9.4. AGM's and Agol's "virtually special
  group" is "virtually compact special" here. The Lean statements use the equivalent form
  `IsVirtuallyConvexInRAAG` of RightAngledArtinGroupsAndSpecialCubeComplexes (a finite-index
  subgroup is isomorphic to a convex subgroup of a right-angled Artin group on a finite graph),
  equivalent by its §4.4. A finite-index subgroup or finite-index overgroup of a virtually compact
  special group is virtually compact special. A quasiconvex subgroup `H` of a hyperbolic
  virtually compact special group `G` is virtually compact special: with `G₀ = π₁X₀ ≤˙ G`, `X₀`
  compact special, `H ∩ G₀` acts freely and cocompactly on a convex subcomplex `Ỹ` of `X̃₀`
  (CATZeroCubeComplexes §9.4), and `Ỹ/(H ∩ G₀) → X₀` is a local isometry, so special by the
  pullback item of RightAngledArtinGroupsAndSpecialCubeComplexes §4.1.
- **Cube complexes.** Cube complexes, links, combinatorial maps, local isometries (Agol's *locally
  convex* maps, Agol, Definition 2.3), coverings, nonpositive curvature (NPC) and CAT(0) cube
  complexes are those of PolyhedralAndCubicalComplexesDictionary §§4.1–7.2; hyperplanes, carriers,
  convex subcomplexes and cubical actions those of CATZeroCubeComplexes. Agol's *walls* are
  hyperplanes. Distances in a cube complex are the `ℓ²` metric `d₂` of CATZeroSpacesPartII §9.4
  unless the combinatorial metric `d₁` of the 1-skeleton is named; on a finite-dimensional complex
  the two are bi-Lipschitz on vertices.
- **Orbicomplexes.** An *NPC cube orbicomplex* is a pair `(H, Z)` with `Z` a CAT(0) cube complex
  and `H` acting on it properly, cocompactly and faithfully by cubical automorphisms (Agol, §2), as
  in CATZeroSpacesPartII §13.5. A cover `Y → (H, Z)` of a compact NPC cube complex `Y` is a
  finite-index embedding `π₁Y → H` with an equivariant cubical isomorphism `Ỹ ≅ Z`.
- **Hierarchies and QVH.** Splittings, hierarchies, their edge, level and terminal groups,
  quasiconvex, (almost) malnormal and locally almost malnormal hierarchies, fully `P`-elliptic
  hierarchies, hierarchies of spaces, and the classes QVH and MQH are those of
  CubicalHierarchiesAndCombination (Conventions, §§1.3, 2.1–2.4, 4.1, 5.1, 6.4, 9.3).
- **Citations.** "AGM" is Agol–Groves–Manning, *An alternate proof of Wise's malnormal special
  quotient theorem* (arXiv:1405.0726). "Agol" is Agol, *The virtual Haken conjecture*
  (arXiv:1204.2810), with its appendix by Agol, Groves and Manning, in the numbering of arXiv
  version 1, where the appendix ends at Theorem A.42. "AGM09" is Agol–Groves–Manning, *Residual
  finiteness, QCERF and fillings of hyperbolic groups*. "BW" is Bergeron–Wise, *A boundary criterion
  for cubulation* (arXiv:0908.3609). "GM18" is Groves–Manning, *Hyperbolic groups acting
  improperly* (arXiv:1808.02325). Wise's manuscript *The structure of groups with a quasiconvex
  hierarchy* is cited only through AGM and Agol.

## Layer 1: a combination theorem for locally convex subspaces

### 1.1 Embedded subspaces and separated families

Let `Y` be a compact NPC geodesic space with universal cover `Ỹ` (CATZeroSpacesPartII §6.3).
Define (AGM, Definitions 4.1–4.3):

- for connected `A ⊆ Y` and `R ≥ 0`, `A` is *`R`-embedded* if the covering `Y^A → Y` associated
  to the image of `π₁A` is injective on the `R`-neighbourhood of the canonical lift of `A`, whose
  image is the *tubular neighbourhood* of `A`; a disconnected `A` is `R`-embedded if its components
  are, with disjoint tubular neighbourhoods;
- *elevations* of a map `W → Z` from a connected space to a cover of `Z`, the lifts of the
  composite with the minimal cover of `W` through which it lifts; for an inclusion they are the
  components of the preimage;
- for an affine `f(n) = Kn + C`, a family `B` of subspaces is *`f`-separated* if any two distinct
  elevations `U₁, U₂` of members of `B` to `Ỹ` satisfy `diam(N_D(U₁) ∩ N_D(U₂)) ≤ f(D)` for all
  `D ≥ 0`.

Prove AGM, Proposition 4.4, with the compactness that its proof uses: if `G = π₁Y` is hyperbolic,
`(G, H)` is relatively hyperbolic, and `B_H ⊆ Y` are compact connected subspaces with `π₁B_H`
conjugate to `H ∈ H`, then `{B_H}` is `f`-separated for some affine `f`. Route (AGM): in the
Cayley graph the cosets of members of `H` are uniformly quasiconvex
(RelativelyHyperbolicGroupsAndDehnFilling §5.2), only finitely many double cosets `H₁gH₂` meet a
ball of radius `2λ + 2δ`, and for each such pair the intersection of `t`-neighbourhoods of two
distinct cosets has diameter at most `Kt + K` by almost malnormality; an orbit map, a
quasi-isometry `G → Ỹ` (GromovHyperbolicGroups §1.2), carries elevations to within bounded
Hausdorff distance of cosets because each `B_H` is compact.

*Needs:* GromovHyperbolicGroups §§1.2, 1.3, 9.1; RelativelyHyperbolicGroupsAndDehnFilling §5.2;
CATZeroSpacesPartII §6.3.

**Checks.**

- For `Y` the rose of two circles and `B` the circle `a`, the elevations to the tree `Ỹ` are the
  lines `g⟨a⟩`, pairwise disjoint; the `D`-neighbourhoods of two of them meet within distance `D`
  of the shortest path between them, a set of diameter at most `2D`, so `f(D) = 2D + 1` works.
- For `Y` the square torus and `B` a meridian circle the elevations are parallel lines at distance
  `1`, whose `1`-neighbourhoods meet in a line: the family is not `f`-separated, and
  `(ℤ², ℤ × 0)` is not relatively hyperbolic.

### 1.2 The combination theorem

Prove AGM, Theorem 4.5: let `δ > 0` and `f` a nondecreasing affine function. For `𝔅` large in
terms of `δ` and `𝔄` large in terms of `δ`, `f` and `𝔅`, the following holds for every compact NPC
space `Y` with `δ`-hyperbolic universal cover: if `A = ⊔ A_i` and `B = ⊔ B_j` are embedded
locally convex subspaces, `B` is `f`-separated, `A` is `𝔄`-embedded, each `B_j` is
`𝔅`-embedded, and `Θ` is a component of `A ∪ B`, then `Θ` is π₁-injective and its elevations to
`Ỹ` are `λ`-quasiconvex with `λ` depending only on `δ`. AGM's proof of Theorem 2.11 takes
`𝔅 = 50δ + 1` and `𝔄 = 2 max{f(𝔅 + 2δ) + δ + 𝔅, 2𝔅} + 1`. Route (AGM §4.2): a geodesic of `Ỹ`
between two points of an elevation of `Θ` is compared with a path alternating between elevations of
components of `A` and of `B`; Lemma 4.9 (broken geodesics in `δ`-hyperbolic spaces whose pieces are
long compared with their Gromov products are quasi-geodesics) and Lemmas 4.11–4.14 bound the
syllable structure and put the geodesic in a `2δ`-neighbourhood of the path.

*Needs:* 1.1; CATZeroSpacesPartII §§6.3, 7.1; GromovHyperbolicGroups §§2.1, 2.3, 3.4.

**Checks.**

- With `A = ∅`, `Θ` is a component of `B`, π₁-injective with convex elevations
  (CATZeroSpacesPartII §7.1): the conclusion holds with no embedding radius.
- Hyperbolicity is needed: in the square torus `Y`, a meridian `A` and a longitude `B` are
  locally convex and embedded with any radius below `1/2`, and `A ∪ B` is a wedge of two circles
  with free fundamental group of rank two, which is not π₁-injective, as `π₁Y = ℤ²`; the universal
  cover `ℝ²` is not hyperbolic and the family `{B}` is not `f`-separated.

### 1.3 Accidental loops

Define (AGM, Definition 4.6): for `B ⊆ Y` embedded locally convex and `Ξ ⊆ Y`, an *accidental
`B`-loop* in `Ξ` is an essential loop in `Ξ` freely homotopic in `Y` to a geodesic loop in `B`, no
positive power of which is homotopic in `Ξ` to a geodesic loop in `B`. Prove AGM, Lemma 4.7 (the
notion is stable under elevation to finite covers) and Proposition 4.8: under the hypotheses of
1.2, if `A` has no accidental `B`-loops then neither has any component of `A ∪ B` (AGM §4.3,
Lemmas 4.15 and 4.16).

*Needs:* 1.2; CATZeroSpacesPartII §7.1.

**Checks.**

- On a closed hyperbolic surface `Y` with `B` a simple closed geodesic and `Ξ` a parallel copy of
  `B` disjoint from it, the core of `Ξ` is an accidental `B`-loop.
- If `Ξ = B`, no loop of `Ξ` is accidental: each is homotopic in `B` to a geodesic loop of `B`
  (CATZeroSpacesPartII §7.1).

### Examples

Graphs with families of cycles; surfaces with simple closed geodesics; compact special cube
complexes with their hyperplanes and the convex cores of quasiconvex subgroups.

### Dependencies

Uses CATZeroSpacesPartII Layers 6 and 7, GromovHyperbolicGroups Layers 1 to 3 and
RelativelyHyperbolicGroupsAndDehnFilling Layer 5.

## Layer 2: augmented cube complexes and the double-dot hierarchy

### 2.1 Augmented cube complexes

For a compact NPC cube complex `X` and a local isometry `Φ : Z → X` from a finite disjoint union of
connected compact NPC cube complexes (a *cube complex pair* `(X, Z)`), define the *augmented
complex* `C_Φ = X ⊔ (Z × [0, 1]) / (z, 1) ∼ Φ(z)` (AGM §5.1), its *peripheral subcomplexes* (the
components of `Z × {0}`), its peripheral hyperplanes `Z_i × {1/2}` and its non-peripheral
hyperplanes, and for a non-peripheral hyperplane `W` the *augmented hyperplane* `A(W)`, the
component of `W ∪ Z` containing `W` (AGM, Definition 5.1). Prove: `C_Φ` is an NPC cube complex
deformation retracting to `X`; a cover of `X` induces a cover of `C_Φ`, the augmented complex of
the pair formed by the cover and all elevations of the `Φ|Z_i`. Route: the link at a vertex of
`Z × {0}` is a cone on a link of `Z`, and at a vertex of `X` the link of `X` with cones attached
along full subcomplexes (Φ is a local isometry), as in the gluing item of
CubicalHierarchiesAndCombination §6.1.

*Needs:* CubicalHierarchiesAndCombination §6.1; PolyhedralAndCubicalComplexesDictionary §§6.3,
7.1.

**Checks.**

- For `X` a circle of one edge and `Z` a point mapping to its vertex, `C_Φ` is the circle with
  one edge attached at the vertex; there are no non-peripheral hyperplanes other than the
  midpoint of the loop, whose augmented hyperplane is itself.
- An augmented hyperplane need not be π₁-injective: AGM's remark after Definition 5.1.

### 2.2 The double-dot hierarchy

For a cube complex `X` with the set `𝒲` of its embedded, two-sided, nonseparating hyperplanes,
the *double-dot cover* `Ẍ → X` is the cover with group the kernel of
`⊕_{W ∈ 𝒲} i_W : π₁X → ⊕ ℤ/2`, `i_W` the mod-2 intersection number with `W` (AGM, Definition 5.2).
For an augmented complex `C` with an ordering `W_1, …, W_n` of `𝒲`, define the levels, the
`t`-vertex spaces (components of `K_t ∪ Z̈` meeting `K_t`, for `t ∈ ⊕_{j ≤ i} ℤ/2`), the
*partly-cut-up elevations* of `W_i` (AGM, Definition 5.3) and the edge spaces of the *double-dot
hierarchy*, a hierarchy of spaces of `C̈` in the sense of CubicalHierarchiesAndCombination §1.3
whose graph at each level is bipartite. Prove AGM, Lemma 5.4: two vertex spaces at level `i` are
disjoint or meet in a union of peripheral subcomplexes and disjoint partly-cut-up elevations of
`W_i`.

*Needs:* 2.1; CubicalHierarchiesAndCombination §1.3.

**Checks.**

- For `X` the rose with two petals (both hyperplanes nonseparating) and `Z = ∅`, `Ẍ` is the
  `(ℤ/2)²` cover, a graph with four vertices and eight edges, and the double-dot hierarchy cuts it
  into four contractible pieces.
- For `X` a cube complex in which every hyperplane separates, `𝒲 = ∅`, `Ẍ = X` and the hierarchy
  is degenerate.

### 2.3 Terminal spaces

Prove AGM, Lemma 5.5 and Corollary 5.6: if every hyperplane of `X` is embedded, two-sided and
nonseparating, and every component of `Z` embeds by a local isometry, then each terminal space of
the double-dot hierarchy of `C̈` is a bipartite graph of spaces whose black vertex spaces and edge
spaces are contractible (the cubical polyhedra of `X` and of its hyperplanes, CAT(0) by the
splitting item of CATZeroCubeComplexes §5.5) and whose red vertex
spaces are components of `Z̈`; so its fundamental group is `G_1 ∗ ⋯ ∗ G_p ∗ F` with `F` free of
finite rank and each `G_i` the fundamental group of a component of `Z̈`.

*Needs:* 2.2; CATZeroCubeComplexes §5.5.

**Checks.**

- With `Z = ∅` every terminal group is free of finite rank.
- For `X` a circle of two edges, each of its two hyperplanes (edge midpoints) is embedded,
  two-sided and nonseparating, though together they separate; with `Z = ∅` the terminal spaces
  are arcs, with trivial fundamental group.

### 2.4 Intersections of embedded subspaces

Prove AGM, Lemmas 5.7–5.10 and Corollary 5.11: `R`-embeddedness passes to the full preimage in a
finite cover; for locally convex `A, B` of an NPC space and a component `I` of `A ∩ B`,
`π₁(I, p) = π₁(A, p) ∩ π₁(B, p)` (geodesic bigons in the CAT(0) universal cover are degenerate,
CATZeroSpacesPartII §6.4); intersections of `R`-embedded locally convex subspaces are
`R`-embedded; and for embedded two-sided nonseparating `R`-embedded hyperplanes, each part `V_t` of
the double-dot cover is `R`-embedded.

*Needs:* 2.2; CATZeroSpacesPartII §6.4.

**Checks.**

- A closed geodesic `γ` in a flat torus, whose lifts are parallel lines at spacing
  `h = area/length(γ)`, is `R`-embedded for `2R < h` and not for `2R > h`. The spacing is not
  controlled by the injectivity radius: in the unit square torus the curve of slope `(1, n)` has
  `h = 1/√(1 + n²)`, while the injectivity radius is `1/2`.

### 2.5 Superconvexity and faithfulness

Define (AGM, Definitions 5.12 and 5.14): a local isometry `φ : Z → X` is *superconvex* if each
elevation of `Z` to the universal cover contains every bi-infinite geodesic lying in a bounded
neighbourhood of it; `(X, Z)` is a *superconvex pair* if `Φ` is superconvex on each component. For
`X` compact NPC with hyperbolic `π₁X`, prove that every quasiconvex subgroup `H` is the image of
`π₁` of a superconvex local isometry (AGM, Lemma 5.13). CATZeroCubeComplexes §9.4 gives this for
bi-infinite combinatorial geodesics; geodesics here are `d₂`-geodesics, as in AGM's proof of Lemma
5.15. Route, from the proof there: a bi-infinite `d₂`-geodesic is a quasi-geodesic of the
1-skeleton, so if its ends lie in `ΛH` it stays within bounded distance of an orbit `Hx` (Morse
lemma, GromovHyperbolicGroups §3.2, and GromovHyperbolicGroups §8.2); enlarge the finite set `K` of
that proof so that `HK` contains every such `d₂`-geodesic as well, and take the convex hull of
`HK`; a `d₂`-geodesic in a bounded neighbourhood of it has its ends in `ΛH`. Prove AGM, Lemma 5.15
(for a superconvex pair with embedded components, the components of `W_n ∖ ⋃_{i < n} W_i` have no
accidental `Z`-loops) and Theorem 5.16: if `C̃` is `δ`-hyperbolic, `Z` is `f`-separated, every
embedded two-sided nonseparating hyperplane of `C` is `𝔄`-embedded and each component of `Z` is
`𝔅`-embedded, for constants sufficient for 1.2, then the double-dot hierarchy is faithful and its
hierarchy of groups is quasiconvex; if moreover the pair is superconvex, its edge spaces have no
accidental `Z̈`-loops.

*Needs:* 1.2, 1.3, 2.2, 2.4; CATZeroCubeComplexes §9.4; GromovHyperbolicGroups §§3.2, 8.2.

**Checks.**

- A quasiconvex subgroup acting on a convex subcomplex that is not superconvex: the cyclic group of
  a closed geodesic in a flat strip `[0, 1] × ℝ` inside a hyperbolic cube complex. The hull of the
  union of all the geodesics parallel to it (of bounded width, since `X̃` is hyperbolic) is
  superconvex: a bi-infinite geodesic in a bounded neighbourhood of it stays within bounded distance
  of the axis, so is parallel to the axis by the flat strip theorem. The hull of a strip lying in a
  wider one is not: for `X` the product of the rose on `a, b` with a segment of two edges,
  `X̃ = T × [0, 2]`, and the hull `L × [0, 1]` of the strip on the axis `L` of `a` misses the
  geodesic `L × {2}`, at distance `1` from it.

### Examples

Roses and their covers; surfaces with families of curves; the augmented complex of a compact
special complex and the convex cores of its peripheral subgroups.

### Dependencies

Uses Layer 1, CubicalHierarchiesAndCombination Layers 1 and 6, CATZeroCubeComplexes Layers 5 and 9
and CATZeroSpacesPartII Layer 6.

## Layer 3: the virtual relative hierarchy theorem

### 3.1 Trimming and nonseparating hyperplanes

Let `X₀` be a compact special cube complex with `G₀ = π₁X₀` hyperbolic. Prove:

- (AGM, Lemma 5.17) some locally convex subcomplex `Y ⊆ X₀` is homotopy equivalent to `X₀` and
  every hyperplane of `Y` gives a nontrivial splitting of `G₀`; route (AGM): if a hyperplane `W`
  gives a trivial splitting, a component of `X₀ ∖ N°(W)` is homotopy equivalent to `X₀` and has
  fewer cubes (CubicalHierarchiesAndCombination §6.1);
- if every hyperplane of `X₀` splits `G₀` nontrivially, there is a finite regular cover `X₁ → X₀`
  in every further finite regular cover of which every hyperplane is nonseparating (AGM, Step 1
  of §5.6, citing Lubotzky's Lemma 2.2 for the idea).

Route for the second item, proved here. A separating hyperplane `W` with group `C` gives
`G₀ = A ∗_C B` with `C ≠ A, B`; `C` is quasiconvex (CATZeroCubeComplexes §9.4), hence separable
(RightAngledArtinGroupsAndSpecialCubeComplexes §6.2), so there is `N ⊴˙ G₀` with `aN ∉ CN/N` and
`bN ∉ CN/N` for chosen `a ∈ A ∖ C`, `b ∈ B ∖ C`. In the cover with group `N'` for any `N' ⊴˙ G₀`
inside `N`, the elevations of `W` are the edges of the coset graph of `Q = G₀/N'` with vertices
`Q/Ā ⊔ Q/B̄` and edges `Q/C̄`, on which `Q` acts edge-transitively with all vertex degrees
`[Ā : C̄], [B̄ : C̄] ≥ 2`. If one edge separated, all would, the graph would be a finite tree and
would have a vertex of degree one. A nonseparating `W` gives an HNN extension, and its coset graphs
have vertex degrees at least two as well. Intersect the finitely many `N` obtained.

*Needs:* CubicalHierarchiesAndCombination §6.1; CATZeroCubeComplexes §9.4;
RightAngledArtinGroupsAndSpecialCubeComplexes §6.2.

**Checks.**

- For the closed surface of genus two cut into two one-holed tori by a separating curve, the
  hyperplane splits `π₁` nontrivially, and in the `ℤ/2` cover dual to a nonseparating curve
  meeting it twice the two elevations are nonseparating.
- For a square glued along its bottom edge to a one-edge circle, the hyperplane dual to the two
  side edges gives the trivial splitting `ℤ = ℤ ∗_1 1` and is removed by the first item; the
  hyperplane dual to the top and bottom edges cuts the circle and gives the HNN splitting
  `ℤ = 1 ∗_1`, which is nontrivial.

### 3.2 The virtual relative hierarchy theorem

Prove AGM, Theorem 2.11: if `G` is hyperbolic and virtually compact special and `(G, P)` is
relatively hyperbolic, some `(G', P') ⊴˙ (G, P)` has a quasiconvex malnormal fully `P'`-elliptic
hierarchy every terminal group of which is trivial or conjugate to a member of `P'`, with `G'`
torsion-free. AGM state "terminating in `P'`", which in the sense of
CubicalHierarchiesAndCombination §2.3 is false whenever a cell of the cut-up complex misses the
peripheral subcomplexes, as then a terminal group is trivial (2.3); with `P = ∅` no hierarchy
terminates in `P`. Route (AGM §5.6, Steps 1–5):

- *Step 1*: a compact special `X₀` with `π₁X₀ ⊴˙ G` and the induced structure, trimmed and made
  nonseparating by 3.1, gives `(G₁, P₁) ⊴˙ (G, P)` with `G₁ = π₁X₁` torsion-free
  (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6), so `P₁` is a malnormal collection;
- *Step 2*: superconvex immersions `Z(P) → X₁` for `P ∈ P₁` (2.5) give a superconvex pair and its
  augmented complex `C₁`; every finite regular cover of `C₁` is the augmented complex of a
  superconvex pair with nonseparating non-peripheral hyperplanes (AGM, Lemma 5.18);
- *Step 3*: fix `δ` for `C̃₁`, `f` from 1.1, and constants for 1.2; by separability of the
  quasiconvex hyperplane and peripheral subgroups and Scott's criterion
  (ResidualFinitenessAndSubgroupSeparability §10.2) pass to a finite regular cover `C₂` in which
  non-peripheral hyperplanes are `𝔄`-embedded and peripheral subcomplexes `𝔅`-embedded;
- *Step 4*: by 2.5 the double-dot hierarchy of `C̈₂` is faithful, quasiconvex and `P̈₂`-elliptic,
  with no accidental `Z̈₂`-loops, hence fully `P̈₂`-elliptic, and by 2.3 it terminates in free
  products of free groups and members of `P̈₂`;
- *Step 5*: `G̈₂` is hyperbolic and virtually compact special, so
  CubicalHierarchiesAndCombination §4.4, in its form for every quasiconvex hierarchy of a
  hyperbolic virtually compact special group, which has no terminal condition, gives `G₀ ⊴˙ G̈₂`
  such that for every `G₃ ≤ G₀` normal of finite index in `G̈₂` the induced hierarchy of `G₃`
  (CubicalHierarchiesAndCombination §3.2) is malnormal and quasiconvex; take `G₃` the normal core of
  `G₀` in `G`. The induced hierarchy is fully `P₃`-elliptic for the induced structure `P₃`
  (CubicalHierarchiesAndCombination §5.2). Its terminal groups are finite-index subgroups of
  conjugates of the free products of Step 4, hence by Kurosh's theorem
  (FreeGroupsAndLimitGroups §4.11) free products of a free group of finite rank and of conjugates of
  members of `P₃`; continue through these free splittings and the hierarchies of the free groups
  (CubicalHierarchiesAndCombination §2.3), whose edge groups are trivial, hence malnormal and
  quasiconvex, and in which the members of `P₃` are elliptic, so that every terminal group is
  trivial or conjugate to a member of `P₃`. Take `G' = G₃`.

*Needs:* 2.3, 2.5, 3.1; CubicalHierarchiesAndCombination §§2.3, 3.2, 4.4, 5.2;
FreeGroupsAndLimitGroups §4.11;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2;
ResidualFinitenessAndSubgroupSeparability §10.2; RelativelyHyperbolicGroupsAndDehnFilling §5.2.

**Checks.**

- With `P = ∅` the theorem gives a malnormal quasiconvex hierarchy of a finite-index subgroup
  terminating in trivial groups: the hyperplane hierarchy of a compact special complex
  (CubicalHierarchiesAndCombination §6.2).

### Examples

Surface groups relative to boundary curves; free groups relative to malnormal cyclic families;
fundamental groups of compact special complexes relative to convex subcomplexes.

### Dependencies

Uses Layer 2, CubicalHierarchiesAndCombination Layer 5,
RightAngledArtinGroupsAndSpecialCubeComplexes Layers 4 and 6 and
ResidualFinitenessAndSubgroupSeparability Layer 10.

## Layer 4: filling hierarchies

### 4.1 The filled hierarchy

Let `(G, P)` be relatively hyperbolic with `G` hyperbolic and let `𝓗` be a quasiconvex fully
`P`-elliptic hierarchy of `G`. Prove AGM, Lemma 8.2: every vertex and edge group `A` of `𝓗` is
fully relatively quasiconvex, and every filling is an `A`-filling. Route, proved here: `A` is
quasiconvex (CubicalHierarchiesAndCombination §4.2), hence relatively quasiconvex
(RelativelyHyperbolicGroupsAndDehnFilling §6.3); if a
`G`-conjugate `P'` of a member of `P` meets `A` in an infinite subgroup then `P' ≤ A`, by
induction on the level as in CubicalHierarchiesAndCombination §5.2 (`P'` fixes a vertex of each
tree, and an infinite subgroup fixing two vertices lies in an edge group, which then contains `P'`
by full ellipticity); so `gN_ig⁻¹ ≤ gP_ig⁻¹ ≤ A`.

Define the *filled hierarchy* `𝓗̄` of a filling `φ : (G, P) → (Ḡ, P̄)` (AGM §8.1): the same
underlying graphs, each vertex and edge group replaced by its induced filling, with the induced
edge homomorphisms, a pre-graph of groups (GraphsOfSpaces §1.1) whose edge maps need not be
injective. Prove AGM, Lemma 8.1: for each vertex group `A` with its splitting
`π₁(Γ, 𝒜) ≅ A`, the induced map `π₁(Γ, 𝒜̄) → Ā` to the induced filling of `A` is an isomorphism.

Prove Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*, Theorem
10.5, in the case used here: if `(G, P)` is relatively hyperbolic with `G` finitely generated and
`H` is a finitely generated fully relatively quasiconvex subgroup, then `H` is undistorted in `G`.
Hruska's theorem bounds the distortion of `H` by the superadditive closure of the distortions of
the infinite `H ∩ gP_ig⁻¹` in `gP_ig⁻¹`; full relative quasiconvexity makes these of finite index,
so linear. Route: Hruska's proof, a geodesic of the Cayley graph of `G` between points of `H` being
cut into transition pieces near `H` and deep pieces in peripheral cosets, each deep piece being
replaced by a path in `H ∩ gP_ig⁻¹`. AGM, Lemma 8.3(2), uses it, and no supplier states it.

*Needs:* CubicalHierarchiesAndCombination §§4.2, 5.1, 5.2;
RelativelyHyperbolicGroupsAndDehnFilling §§1.3, 6.2, 6.3; GraphsOfSpaces §1.1.

**Checks.**

- For the trivial filling, `𝓗̄ = 𝓗`.
- For `G = A ∗ B` relative to `(A, B)` and the free splitting, the filled hierarchy of
  `N = (N_A, N_B)` is `A/N_A ∗ B/N_B`.

### 4.2 Hierarchy filling

Prove AGM, Lemma 8.3 and Corollary 8.4: for all sufficiently long fillings, each vertex and edge
group `A` of `𝓗` has fully relatively quasiconvex image `Ā`, quasiconvex if `Ḡ` is hyperbolic,
isomorphic to the induced filling of `A`, and of height at most that of `A`; so `𝓗̄` is faithful
(RelativelyHyperbolicGroupsAndDehnFilling §§9.2, 10.1). When `Ḡ` is hyperbolic, `Ā` is
quasiconvex: it is finitely generated and fully relatively quasiconvex, so undistorted by 4.1, and
GromovHyperbolicGroups §8.1 applies. Prove the hierarchy filling theorem in this form: if moreover
`𝓗` is malnormal and every terminal group is trivial or conjugate to a member of `P`, then for all
sufficiently long fillings with every `P_i/N_i` hyperbolic, `Ḡ` is hyperbolic
(RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 5.2) and `𝓗̄` is a quasiconvex hierarchy whose
edge groups are almost malnormal in `Ḡ`, hence locally almost malnormal, every terminal group of
which is trivial or conjugate to one of the images `φ(P_i) ≅ P_i/N_i`
(RelativelyHyperbolicGroupsAndDehnFilling §8.1).

AGM, Theorem 2.12 asserts that `𝓗̄` is malnormal. Its proof shows that each edge group has height at
most `1` in `Ḡ`, which gives almost malnormality; when `Ḡ` has torsion, as it does for peripherally
finite fillings, height at most `1` does not give malnormality. The almost malnormal form is what
is claimed here, and what CubicalHierarchiesAndCombination §9.2 uses.

*Needs:* 4.1; RelativelyHyperbolicGroupsAndDehnFilling §§5.2, 8.1, 9.2, 10.1;
GromovHyperbolicGroups §§8.1, 9.1; CubicalHierarchiesAndCombination §4.2.

**Checks.**

- `P = ∅`: every filling is the identity, and `𝓗̄ = 𝓗`.
- `F(a, b)` relative to `(⟨[a, b]⟩)` with the hierarchy `F(a, b) = ⟨a⟩ ∗ ⟨b⟩` is not of the
  required form: `[a, b]` acts hyperbolically on the Bass–Serre tree, so the hierarchy is not
  `P`-elliptic.
- Height at most `1` does not give malnormality in the presence of torsion: in
  `ℤ/2 × F(a, b) = (ℤ/2 × ⟨a⟩) ∗_{ℤ/2} (ℤ/2 × ⟨b⟩)` the edge group is finite, so of height `0`,
  and central, so not malnormal.

### Examples

Fillings of free products; doubles of surface groups along curves and their orbifold fillings.

### Dependencies

Uses CubicalHierarchiesAndCombination Layer 5 and RelativelyHyperbolicGroupsAndDehnFilling Layers
6, 8, 9 and 10.

## Layer 5: the malnormal special quotient theorem

### 5.1 Equivariant fillings

For `(G', P') ⊴˙ (G, P)`, define *equivariantly chosen* filling kernels `N'_j ⊴ P'_j` (AGM,
Definition 9.1: `gN'_jg⁻¹ = hN'_kh⁻¹` whenever `gP'_jg⁻¹` and `hP'_kh⁻¹` lie in one `P_i`, and each
such conjugate is normal in that `P_i`). Prove AGM, Proposition 9.2: an equivariant filling of
`(G', P')` determines a filling of `(G, P)` whose kernel is the same subgroup of `G`, so that
`(Ḡ', P̄') ⊴˙ (Ḡ, P̄)`. Route, proved here: the set of `G`-conjugates of the `N'_j` is
`G`-invariant, so its normal closure in `G'` is normal in `G` and equals the normal closure in `G`
of the corresponding `N_i`. Prove that for filling kernels `K_j ⊴˙ P'_j` the subgroups
`K'_i = ⋂ {gK_jg⁻¹ : g ∈ G, gK_jg⁻¹ ∩ P'_i infinite}`, for `P'_i ∈ P'`, are finite intersections of
subgroups of `P'_i` and are equivariantly chosen (AGM, proof of Theorem 2.7, writing `K_j^g`). Each
`gK_jg⁻¹` meeting `P'_i` in an infinite group lies in `P'_i` by almost malnormality of `P`, and
there are finitely many, as `P'_i` has finite index in the member of `P` containing it.

*Needs:* RelativelyHyperbolicGroupsAndDehnFilling §1.3; CubicalHierarchiesAndCombination §5.2.

**Checks.**

- For `G' = G` and `P` a family of infinite subgroups, every choice is equivariant: if
  `gP_jg⁻¹ ≤ P_i` then `j = i` and `g ∈ P_i` by almost malnormality, and `N_i` is normal in `P_i`.
  With finite members, a finite `P_j` may be conjugate into `P_i` with `i ≠ j`, and condition (i)
  then constrains the choice.

### 5.2 The malnormal special quotient theorem

Prove AGM, Theorem 2.7: let `G` be hyperbolic and virtually compact special and `(G, P)`
relatively hyperbolic. There are `Ṗ_i ⊴˙ P_i` such that every filling `G(N_1, …, N_m)` with
`N_i ≤ Ṗ_i` and `P_i/N_i` hyperbolic and virtually compact special is hyperbolic and virtually
compact special. Deduce AGM, Corollary 2.8, for peripherally finite fillings, and with it Agol,
Theorem A.8, which states the virtual compact specialness, hyperbolicity coming from AGM, Corollary
2.8: for an almost malnormal collection `H_1, …, H_m` of quasiconvex subgroups there are
`Ḣ_i ⊴˙ H_i` such that `G/⟪H'_1, …, H'_m⟫` is hyperbolic and virtually compact special for all
`H'_i ≤˙ Ḣ_i` (take `N_i` the normal closure of `H'_i` in `H_i`, which lies in `Ḣ_i` with finite
index in `H_i`; `(G, (H_i))` is relatively hyperbolic by
RelativelyHyperbolicGroupsAndDehnFilling §5.2).

Route (AGM §9): 3.2 gives `(G', P')`; 4.2 gives a finite `B ⊆ G' ∖ {1}`; `G` is residually finite
(RightAngledArtinGroupsAndSpecialCubeComplexes §4.6), so there are peripherally finite kernels
`K_j ⊴˙ P'_j` avoiding `B` and the finite set of RelativelyHyperbolicGroupsAndDehnFilling §8.1;
make them equivariant by 5.1 and let `Ṗ_i` be the conjugates of the `K'` lying in `P_i`. A filling
with `N_i ≤ Ṗ_i` induces an equivariant filling of `G'` with kernels in the `K'`, hence long, so
4.2 gives `Ḡ'` hyperbolic with a quasiconvex locally almost malnormal hierarchy each terminal group
of which is trivial or conjugate to one of the hyperbolic virtually compact special `P'_j/N'_j`;
CubicalHierarchiesAndCombination §9.2 makes `Ḡ'` virtually compact special, and 5.1 makes
`Ḡ' ≤˙ Ḡ`.

*Needs:* 3.2, 4.2, 5.1; CubicalHierarchiesAndCombination §9.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §4.6;
RelativelyHyperbolicGroupsAndDehnFilling §§5.2, 8.1.

**Checks.**

- `P = ∅`: the statement is that `G` is hyperbolic and virtually compact special.
- `G = F(a, b)` relative to `(⟨[a, b]⟩)`: the fillings `⟨a, b | [a, b]ⁿ⟩` are hyperbolic and
  virtually compact special for every `n ≥ 2`, being Fuchsian; the theorem gives this for `n`
  divisible by some `n₀`.
- The finite-index hypothesis in Corollary 2.8 is needed: the filling killing `P_1 = G` for
  `P = (G)` is trivial, but with `N_1` of infinite index the quotient `G/N_1` need not be
  hyperbolic.

### 5.3 Fillings of fully quasiconvex virtually special subgroups

Let `(G, P)` be relatively hyperbolic with `G` hyperbolic, and `A_1, …, A_r` fully relatively
quasiconvex subgroups that are quasiconvex and virtually compact special, each with the peripheral
structure `D_k` of RelativelyHyperbolicGroupsAndDehnFilling §6.2. Prove: there are `I_i ⊴˙ P_i`
(for infinite `P_i`) such that every filling with `N_i ≤ I_i` is an `A_k`-filling for every `k`, and
every sufficiently long peripherally finite such filling `φ` restricts on each `A_k` to its induced
filling, which is hyperbolic and virtually compact special. This is Agol's construction in the proof
of Theorem A.1, for one subgroup with its malnormal core, extended here to finitely many fully
quasiconvex subgroups.

Route. For each `D ∈ D_k`, 5.2 for `(A_k, D_k)` gives `Ḋ ⊴˙ D`. Let `S_i` be the set of `g⁻¹Ḋg` over
`D ∈ D_k`, `k ≤ r`, and `g ∈ G` with `g⁻¹Dg ≤˙ P_i`; full quasiconvexity makes such `g` exist for
every infinite `A_k ∩ hP_ih⁻¹`; for fixed `D`, almost malnormality of `P` makes the possible `g`
form one left coset `gP_i` (if `g⁻¹Dg` and `g'⁻¹Dg'` lie in `P_i`, then `D ≤ gP_ig⁻¹ ∩ g'P_ig'⁻¹`,
so `g⁻¹g' ∈ P_i`), and `g⁻¹Ḋg`, of finite index in `P_i`, has finitely many `P_i`-conjugates, so
`S_i` is finite and `I_i = ⋂ S_i ⊴˙ P_i`. If `hP_ih⁻¹ ∩ A_k` is infinite it is `A_k`-conjugate to
some `D`, so `hN_ih⁻¹` lies in an `A_k`-conjugate of `Ḋ`: the filling is an `A_k`-filling, and its
induced kernels are conjugates of the `N_i` contained in the `Ḋ`, normal and of finite index in `D`.
Then 5.2 applies to the induced filling of `A_k`, and RelativelyHyperbolicGroupsAndDehnFilling §9.2
identifies `φ(A_k)` with it.

*Needs:* 5.2; RelativelyHyperbolicGroupsAndDehnFilling §§5.1, 6.2, 6.3, 9.2.

**Checks.**

- `P = ∅`: there is nothing to choose.
- For `G = F(a, b)` and `A = H = ⟨a, bab⁻¹⟩`, with `D = (⟨a⟩, ⟨bab⁻¹⟩)` and `P = (⟨a⟩)`
  (GromovHyperbolicGroups §9.4), `I = ⟨a^{n₀}⟩` for some `n₀ ≥ 1`, and for `n₀ ∣ n` the filling
  `G → ℤ/n ∗ ⟨b⟩` by `⟨aⁿ⟩` sends `H` onto `ℤ/n ∗ ℤ/n`, hyperbolic and virtually free.

### Examples

Fuchsian fillings of free groups and surface groups; orbifold fillings of cusped hyperbolic
manifold groups.

### Dependencies

Uses Layers 3 and 4, CubicalHierarchiesAndCombination Layer 9 and
RelativelyHyperbolicGroupsAndDehnFilling Layers 5 to 9.

## Layer 6: the quasiconvex hierarchy theorem

### 6.1 One-edge splittings over quasiconvex subgroups

Let `G` be hyperbolic with a one-edge splitting `A ∗_H B` or `A ∗_H` over a quasiconvex `H`
(CubicalHierarchiesAndCombination §2.1), with Bass–Serre tree `T`, `e` the edge fixed by `H`, `D`
the malnormal core of `H` and `P` the peripheral structure it induces on `G`. Let `𝒯` be the set of
maximal subtrees of `T` whose pointwise stabiliser is infinite. Prove (AGM §10.2):

- each tree in `𝒯` is finite, with at most `height(H)` edges (the pointwise stabiliser of `n`
  edges is an intersection of `n` essentially distinct conjugates of `H`,
  GromovHyperbolicGroups §9.1);
- (AGM, Observation 10.4) each `D ∈ D` preserves a tree of `𝒯` containing `e`, and each `P ∈ P`
  preserves a tree `T_P ∈ 𝒯`; the pointwise stabiliser `J_P` of `T_P` is normal of finite index in
  `P`, and `P` fixes a vertex of `T_P` (the centre of a finite tree is a vertex or the midpoint of
  an edge, and `G` acts without inversions);
- (AGM, Lemma 10.5) the vertex groups are fully relatively quasiconvex in `(G, P)`. Route (AGM): if
  `A ∩ gPg⁻¹` is infinite for a vertex group `A = G_v`, then `A ∩ gJ_Pg⁻¹` is infinite and fixes
  `gT_P ∪ {v}` pointwise, so `v ∈ gT_P` by maximality and `gJ_Pg⁻¹ ≤ A`;
- consequently every filling with `N_i ≤ J_{P_i}` is an `H`-filling and an `A`-filling for every
  vertex group `A`; and if the vertex groups are virtually compact special, so is each member of
  `P`, which contains with finite index the subgroup `J_P` of a conjugate of a vertex group,
  quasiconvex there as it is quasiconvex in `G`, being an intersection of finitely many conjugates
  of vertex groups (GromovHyperbolicGroups §§8.1, 8.2), so virtually compact special
  (Conventions).

Stabilisers of trees in `𝒯` are pointwise stabilisers. This is how AGM's "stabilizer" in
Observation 10.4 and Lemma 10.5 is to be read: the setwise stabiliser of `T` is `G`.

*Needs:* 5.3; GromovHyperbolicGroups §§8.1, 8.2, 9.1, 9.4;
RelativelyHyperbolicGroupsAndDehnFilling §§6.2, 6.3; CubicalHierarchiesAndCombination §§2.1, 4.2;
CATZeroCubeComplexes §9.4; RightAngledArtinGroupsAndSpecialCubeComplexes §4.1.

**Checks.**

- `H` malnormal and infinite: `𝒯` consists of the single edges, `D = (H)`, `P = (H)` and
  `J_H = H`.
- `H` finite: every edge has finite stabiliser, so the trees in `𝒯` are single vertices with
  infinite stabiliser; `D = ∅` and `P = ∅`.

### 6.2 Filling a one-edge splitting

In the setting of 6.1, suppose the vertex groups are virtually compact special. Prove: for every
finite `E ⊆ G ∖ H` and finite `F ⊆ G` there is a peripherally finite filling
`φ : G → Ḡ = G(N_1, …, N_m)` of `(G, P)` such that

- `Ḡ` is hyperbolic and `φ` is injective on `F` (RelativelyHyperbolicGroupsAndDehnFilling §8.1);
- `φ` restricts on `H` and on each vertex group `A` to the induced filling, and each `φ(A)` is
  hyperbolic and virtually compact special (5.3 with the vertex groups as the `A_k`, and
  RelativelyHyperbolicGroupsAndDehnFilling §9.2);
- `φ(E) ∩ φ(H) = ∅` (RelativelyHyperbolicGroupsAndDehnFilling §9.3), and `φ(H)` is quasiconvex in
  `Ḡ` of height less than that of `H` in `G` (RelativelyHyperbolicGroupsAndDehnFilling §10.2, Agol,
  Theorem A.16, for the peripherally finite `H`-fillings of the induced structure);
- `Ḡ` is the fundamental group of the filled one-edge splitting, with vertex groups the `φ(A)` and
  edge group `φ(H)`: the argument of 4.1 for AGM, Lemma 8.1, uses only that `φ` is an `H`-filling
  and an `A`-filling for each vertex group and that each member of `P` fixes a vertex of `T`.

Take `N_i ≤ I_i ∩ J_{P_i}` normal of finite index in `P_i` and avoiding the finite sets of the cited
sections; such `N_i` exist since each `P_i` is residually finite
(RightAngledArtinGroupsAndSpecialCubeComplexes §4.6).

*Needs:* 4.1, 5.3, 6.1; RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 10.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §4.6.

**Checks.**

- For `G = F(a, b) = ⟨a⟩ ∗ ⟨b⟩`, `H = 1` has height `0`, `P = ∅`, and the filling is the identity.

### 6.3 Virtual torsion-freeness

Prove AGM, Proposition 10.7: a hyperbolic group with a one-edge splitting over a quasiconvex
subgroup with virtually compact special vertex groups is virtually torsion-free. Route (AGM):
induct on the height of the edge group `H`. Height `0`: `H` is finite, and
CubicalHierarchiesAndCombination §6.5 applies, virtually compact special groups being virtually
torsion-free (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6). Height `k > 0`: take the filling
of 6.2 with `F` a set of representatives of the conjugacy classes of elements of finite order,
finite by GromovHyperbolicGroups §5.5, so that `ker φ` is torsion-free; `Ḡ` splits over `φ(H)` of
smaller height, so has a torsion-free finite-index subgroup by induction, whose preimage is
torsion-free.

*Needs:* 6.2; CubicalHierarchiesAndCombination §6.5; GromovHyperbolicGroups §5.5;
RightAngledArtinGroupsAndSpecialCubeComplexes §4.6.

**Checks.**

- `ℤ/2 ∗ ℤ/3`, the case `H = 1`, is virtually free.

### 6.4 The one-edge theorem

Prove Agol, Theorem A.41: a hyperbolic group `G` with a one-edge splitting over a quasiconvex
subgroup `H` with virtually compact special vertex groups is virtually compact special. Route
(AGM §10.4), by induction on the height `k` of `H`, the statement being for all such groups at once:

- `k = 0`: `H` is finite, hence almost malnormal, and CubicalHierarchiesAndCombination §9.1
  (`Splitting.isVirtuallyConvexInRAAG`) applies;
- `k > 0`: `H` is separable. For `g ∉ H`, the filling of 6.2 with `E = {g}` gives `Ḡ` splitting
  over the quasiconvex `φ(H)` of height less than `k` with virtually compact special vertex groups;
  by induction `Ḡ` is virtually compact special, so `φ(H)` is separable in `Ḡ`
  (RightAngledArtinGroupsAndSpecialCubeComplexes §6.2), and a finite quotient of `Ḡ` separates
  `φ(g)` from `φ(H)`;
- then `G` is virtually torsion-free (6.3), and CubicalHierarchiesAndCombination §4.4 gives
  `G₀ ⊴˙ G` whose induced hierarchy is malnormal and quasiconvex, with virtually compact special
  terminal groups (finite-index subgroups of conjugates of the vertex groups); so `G₀`, hence `G`,
  is virtually compact special by CubicalHierarchiesAndCombination §9.2.

*Needs:* 6.2, 6.3; CubicalHierarchiesAndCombination §§4.4, 9.1, 9.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §6.2.

**Checks.**

- The double of a closed hyperbolic surface group along a simple closed curve: an amalgam over a
  malnormal cyclic subgroup, of height `1`.
- `ℤ/2 × F(a, b) = (ℤ/2 × ⟨a⟩) ∗_{ℤ/2} (ℤ/2 × ⟨b⟩)`: height `0` with torsion in the edge group.

### 6.5 The quasiconvex hierarchy theorem

Prove AGM, Theorem 10.2 (Agol, Theorem A.42; Wise, Theorem 13.3): a hyperbolic group is virtually
compact special if and only if it is in QVH (`isVirtuallyConvexInRAAG_iff_isQVH`). "If" by
induction on the derivation of `IsQVH`: the trivial group is compact special; a finite-index
overgroup of a virtually compact special group is one; for a splitting as a finite graph of groups
with quasiconvex edge groups and members of QVH as vertex groups, collapse all but one edge orbit
(CubicalHierarchiesAndCombination §2.4); the new vertex groups are quasiconvex
(CubicalHierarchiesAndCombination §4.2), hence hyperbolic, split over fewer edge orbits, and are
virtually compact special by induction on the number of edge orbits, and 6.4 concludes. "Only if"
is CubicalHierarchiesAndCombination §6.4. Deduce:

- a hyperbolic group splitting as a finite graph of groups with quasiconvex edge groups and
  virtually compact special vertex groups is virtually compact special, so virtually torsion-free
  (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6), which extends 6.3 to such splittings;
- a hyperbolic group with a quasiconvex hierarchy whose terminal groups are virtually compact
  special is virtually compact special (Wise's quasiconvex hierarchy theorem; no malnormality is
  assumed);
- a hyperbolic group with a finite normal subgroup whose quotient is virtually compact special is
  virtually compact special (CubicalHierarchiesAndCombination §6.4: an extension of a group in QVH
  by a finite group is in QVH).

*Needs:* 6.3, 6.4; CubicalHierarchiesAndCombination §§2.4, 4.2, 6.4;
RightAngledArtinGroupsAndSpecialCubeComplexes §4.6.

**Checks.**

- `ℤ² = ℤ ∗_ℤ` is in weak QVH (CubicalHierarchiesAndCombination §6.4) and not hyperbolic; the
  theorem says nothing about it, though `ℤ²` is compact special (the torus).
- Free products of virtually compact special hyperbolic groups are virtually compact special
  (trivial edge group).

### Examples

Amalgams of free groups over cyclic subgroups; doubles of surface groups; graphs of virtually
special hyperbolic groups over finite groups.

### Dependencies

Uses Layers 4 and 5, CubicalHierarchiesAndCombination Layers 2, 4, 6 and 9,
RelativelyHyperbolicGroupsAndDehnFilling Layers 6 to 10 and GromovHyperbolicGroups Layer 9.

## Layer 7: weak separation of quasiconvex virtually special subgroups

### 7.1 Hyperbolic quotients with finite image

Prove Agol, Theorem A.1, in this strengthened form (`exists_hyperbolic_quotient_finite_image`): let
`G` be hyperbolic, `H ≤ G` quasiconvex and virtually compact special, `E ⊆ G ∖ H` finite and
`F ⊆ G` finite. There are a hyperbolic group `Ḡ` and a surjection `φ : G → Ḡ` with `φ(H)` finite,
`φ(E) ∩ φ(H) = ∅`, and `φ` injective on `F`. Agol's statement is the case `E = {g}`, `F = ∅`.

Route (Agol, proof of Theorem A.1), by induction on the height of `H`. Height `0`: `H` is finite,
and `φ` is the identity. Height `k ≥ 1`: let `D` be the malnormal core of `H` and `P` the induced
peripheral structure (GromovHyperbolicGroups §9.4); `(G, P)` and `(H, D)` are relatively hyperbolic
and `H` is fully relatively quasiconvex (RelativelyHyperbolicGroupsAndDehnFilling §6.3). Agol's
Remark A.6 records that each member of `D` and of `P` contains an infinite intersection of
conjugates of `H` with finite index; this does not show that `D` and `P` are almost malnormal or
relatively hyperbolic, which AGM09, Proposition 3.12 proves for torsion-free `G` and
RelativelyHyperbolicGroupsAndDehnFilling §6.3 proves in general through Martínez-Pedroza (MP12,
Theorem 1.1 and Corollary 1.9). Each `P_i` is commensurable with a member of `D`, a quasiconvex
subgroup of `H`, so is hyperbolic, virtually compact special (Conventions) and residually finite.
With `I_i` from 5.3 for `A_1 = H`, choose peripherally finite kernels `N_i ≤ I_i`, long enough that
`Ḡ` is hyperbolic and `φ` is injective on `F` (RelativelyHyperbolicGroupsAndDehnFilling §8.1),
`φ(H)` is the induced filling of `H`, hyperbolic and virtually compact special (5.3),
`φ(E) ∩ φ(H) = ∅` (RelativelyHyperbolicGroupsAndDehnFilling §9.3), and `φ(H)` is quasiconvex of
height less than `k` (RelativelyHyperbolicGroupsAndDehnFilling §10.2, Agol, Theorem A.16). Apply
the induction hypothesis to `(Ḡ, φ(H), φ(E), φ(F))` and compose.

*Needs:* 5.3; GromovHyperbolicGroups §9.4; RelativelyHyperbolicGroupsAndDehnFilling §§6.3, 8.1,
9.3, 10.2; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 4.6; CATZeroCubeComplexes §9.4.

**Checks.**

- `H = G` infinite: `E = ∅`, and the conclusion asks for a finite quotient injective on `F`, which
  residual finiteness gives (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6).
- `H = ⟨a⟩ ≤ F(a, b)` and `E = {b}`: the filling `F(a, b) → ℤ/n ∗ ⟨b⟩` killing `aⁿ` works for every
  `n ≥ 2`.
- The theorem does not give separability: the quotient `Ḡ` is infinite in general, and finite
  quotients need residual finiteness of `Ḡ`.

### Examples

Cyclic subgroups of free and surface groups; hyperplane stabilisers of compact special complexes
with hyperbolic fundamental group.

### Dependencies

Uses Layer 5 and RelativelyHyperbolicGroupsAndDehnFilling Layers 6, 8, 9 and 10.

## Layer 8: a quotient complex with compact embedded walls

### 8.1 Reductions

Let `G` be hyperbolic, acting properly and cocompactly on a CAT(0) cube complex `X`. Record
(Agol §4): `X` is finite-dimensional and locally finite with finitely many `G`-orbits of hyperplanes
(CATZeroCubeComplexes §7.1); each hyperplane stabiliser `G_W` is quasiconvex
(CATZeroCubeComplexes §9.4), hence hyperbolic, and acts properly and cocompactly on `W`, a CAT(0)
cube complex of smaller dimension. Prove the reductions used in 12.1:

- if `G` is finite or virtually `ℤ` it is virtually compact special (the trivial group is `π₁` of a
  point and `ℤ` of a circle);
- if some hyperplane stabiliser `G_W` has finite index in `G` and is virtually compact special,
  then `G` is virtually compact special (Conventions).

Otherwise every hyperplane stabiliser has infinite index in `G`, which is what 8.3 uses; no
passage to an essential action is needed. Agol's reduction to faithful actions (Agol, Lemma 2.8)
is replaced in 11.4 by the closure of QVH under extensions by finite groups
(CubicalHierarchiesAndCombination §6.4).

*Needs:* CATZeroCubeComplexes §§7.1, 9.4; GromovHyperbolicGroups §8.1.

**Checks.**

- `ℤ` acting on a line is covered by the first item.
- `F(a, b)` acting on the product `T × [0, 1]` of its Cayley tree with an edge, trivially on the
  edge: the hyperplane `T × {1/2}` has stabiliser `G`, and the second item reduces the question to
  that hyperplane, which is `T` with its free action.

### 8.2 Walls at bounded distance

Prove (Agol §4, asserted there): there is `R ≥ 1` such that if hyperplanes `W, W′` of `X` satisfy
`d₂(W, W′) > R` then `G_W ∩ G_{W′}` is finite. Route, supplied here: if `G_W ∩ G_{W′}` is infinite
it contains an element `h` of infinite order (GromovHyperbolicGroups §7.2), which is a hyperbolic
isometry of `(X, d₂)` (CATZeroSpacesPartII §10.3) preserving the closed convex sets `W` and `W′`.
Nearest-point projection onto `W` (CATZeroSpaces §3.3) commutes with `h` and does not increase
displacement, so it maps `Min(h)` into `Min(h) ∩ W` (Bridson–Haefliger, Proposition II.6.2(4));
an axis of `h` through a point `x ∈ W` (CATZeroSpacesPartII §10.2) contains the points `hⁿx ∈ W`,
so lies in `W` by convexity. So `h` has an axis in `W` and one in `W′`, at distance at least
`d₂(W, W′)`. Axes of `h` are parallel (CATZeroSpacesPartII §10.2), so have the same endpoints in
`∂X`; `(X, d₂)` is proper and `δ`-hyperbolic, being quasi-isometric to `G`
(GromovHyperbolicGroups §§1.2, 3.3), so the two axes lie within `D(δ)` of each other
(GromovHyperbolicGroups §3.2), and any `R > D(δ)` works. For each orbit representative `W_i` the set
`A_i = {G_{W_i} g G_{W_i} | d₂(gW_i, W_i) ≤ 2R} ∖ {G_{W_i}}` of double cosets is finite (Agol §4):
`G_{W_i}` is cocompact on `W_i` and `G` acts properly.

*Needs:* 8.1; CATZeroSpaces §3.3; CATZeroSpacesPartII §§10.2, 10.3; GromovHyperbolicGroups §§1.2,
3.2, 3.3, 7.2.

**Checks.**

- `G` free acting on its Cayley tree: hyperplane stabilisers are trivial, and every `R ≥ 1` works.
- `ℤ²` acting on the plane: parallel lines at every distance share their stabiliser, so the
  hyperbolicity of `G` is needed.

### 8.3 Agol's quotient lemma

Assume `G` is non-elementary, every hyperplane stabiliser has infinite index (8.1), and every
`G_{W_i}` is virtually compact special. Prove Agol, Lemma 4.1: there is a torsion-free `K ⊴ G` such
that `gK ∉ G_{W_i}K` whenever `G_{W_i} g G_{W_i} ∈ A_i`; each `G_{W_j}K/K` is finite;
`K ∩ G_{W_i}` preserves the co-orientation of `W_i`; and no element of `K` moves a vertex of `X` to
an adjacent vertex.

Route, adapting Agol's proof. Let `F` be a finite set containing `1`, representatives of the
conjugacy classes of elements of finite order (GromovHyperbolicGroups §5.5), and the elements moving
one of finitely many vertex orbit representatives to an adjacent vertex. For each `i`, let
`G⁺_{W_i}` be the subgroup of index at most two preserving the co-orientation of `W_i`, and `s_i`
an element of `G_{W_i} ∖ G⁺_{W_i}` if there is one. GromovHyperbolicGroups §10.2, with
`H₀ = G⁺_{W_i}`, the other subgroups the `G_{W_j}` (`j ≠ i`) and the finite set
`E_i = {g, s_i⁻¹g | G_{W_i} g G_{W_i} ∈ A_i} ∪ {s_i}`, gives a quasiconvex `H_i` containing
`G⁺_{W_i}` and conjugates of the `G_{W_j}`, disjoint from `E_i`, and splitting as a tree of groups
with finite edge groups and these vertex groups; `H_i` is virtually compact special
(CubicalHierarchiesAndCombination §9.1). 7.1 gives `φ_i : G → Ḡ_i` with `φ_i(H_i)` finite,
`φ_i(E_i) ∩ φ_i(H_i) = ∅` and `φ_i` injective on `F`. Let `K = ⋂ ker φ_i`. Agol separates torsion
and adjacency by further quotients; the injectivity on `F` in 7.1 does it within the same quotients.

*Needs:* 7.1, 8.1, 8.2; GromovHyperbolicGroups §§5.5, 10.2; CubicalHierarchiesAndCombination §9.1.

**Checks.**

- If `X` is a tree, `K` is torsion-free and normal, the quotient graph `K\X` has no loops, and the
  images of the edge stabilisers are finite.
- Co-orientation cannot be arranged in `G` itself: a reflection in a hyperbolic Coxeter tiling
  preserves its wall and exchanges its sides.

### 8.4 The quotient complex and its wall graph

With `K` from 8.3, let `X̄ = K\X` and `Ḡ = G/K`. Prove (Agol §4): `X̄` is an NPC cube complex with
`π₁ = K` (CATZeroCubeComplexes §7.1), on which `Ḡ` acts properly and cocompactly; for each
hyperplane `W`, `K ∩ G_W` has finite index in `G_W`, and the `R`-neighbourhood `N_R(W)/(K ∩ G_W)`
embeds in `X̄`: if `x′` and `kx′` both lie in `N_R(W)`, with `k ∈ K`, then `d₂(kW, W) ≤ 2R`; for
`W = gW_i` and `k′ = g⁻¹kg ∈ K`, if `k′ ∉ G_{W_i}` the double coset `G_{W_i}k′G_{W_i}` lies in
`A_i`, while `k′ ∈ G_{W_i}K`, against the first property of `K`; so `k ∈ G_W`. Hence the walls of
`X̄` are compact, embedded and two-sided. Define the *wall graph*
`Γ(X̄)` (Agol, Definition 4.2): vertices the walls of `X̄`, edges the pairs of distinct walls at
`d₂`-distance at most `R`. It is a locally finite simple graph with countably many vertices, on
which `Ḡ` acts with finitely many orbits of vertices and edges; let `k` be its maximal degree. A
proper colouring of `Γ(X̄)` makes the walls of one colour pairwise disjoint, at distance greater
than `R`, so their union is a locally convex subcomplex of the subdivision `Ẋ̄`
(CATZeroCubeComplexes §5.5, second item); the union of all walls is not locally convex (the third
item there, correcting Agol §6).

*Needs:* 8.2, 8.3; CATZeroCubeComplexes §§5.5, 7.1.

**Checks.**

- If `X` is a tree, `X̄` is a graph without loops, its walls are edge midpoints, and two of them
  are adjacent in `Γ(X̄)` when the edges are within distance `R`.

### Examples

Cocompact Fuchsian and Coxeter groups acting on their tilings; free groups acting on trees.

### Dependencies

Uses Layer 7, CATZeroCubeComplexes Layers 5, 7 and 9, CATZeroSpacesPartII Layer 10 and
GromovHyperbolicGroups Layers 7 and 10.

## Layer 9: invariant colouring measures

### 9.1 Invariant colouring measures

For a simple graph `Γ` with vertex set `V` and `n ≥ 1`, an `n`-colouring is a map `V → Fin n` that
differs at the ends of every edge (Agol, Definition 5.1); `Fin n ^ V` carries the product topology,
compact and metrizable for countable `V`, and the space of Borel probability measures on it is
compact (Mathlib `MeasureTheory.ProbabilityMeasure`, Prokhorov). Prove Agol, Theorem 5.2
(`exists_invariant_colouring_measure`): if `V` is countable, every vertex has degree at most `k`,
and a group `Q` acts on `Γ` by automorphisms with finitely many orbits of edges, then there is a
`Q`-invariant Borel probability measure on `Fin (k + 1) ^ V` for which almost every map is a
colouring.

Route (Agol, corrected). For an edge `e = {u, v}` let `B_e` be the clopen set of maps with
`c(u) = c(v)` and, for an invariant `ν`, `weight(ν) = Σ ν(B_{e_j})` over representatives of the
`m` edge orbits; it is continuous in `ν` since the `B_e` are clopen. The uniform product measure on
`Fin n ^ V` is invariant with weight `m/n`. For `n > k + 1` the recolouring map
`p_n : Fin n ^ V → Fin (n − 1) ^ V`, sending each vertex of colour `n` to the least colour absent
from its neighbours, is continuous and equivariant, and if `u, v` are adjacent and
`p_n(c)(u) = p_n(c)(v)` then `c(u) = c(v)`, so push-forward does not increase the weight. Agol
states the implication for all pairs of vertices, which is false (a vertex of colour `n` recoloured
`1`, and a non-adjacent vertex of colour `1`); the adjacent case is all the proof uses. The
push-forwards of the uniform measures to `Fin (k + 1) ^ V` have weight at most `m/n`, a limit point
has weight `0`, and then `ν(B_e) = 0` for each of the countably many edges.

*Needs:* Mathlib `MeasureTheory.ProbabilityMeasure`.

**Checks.**

- The bi-infinite path with `Q = ℤ` and `k = 2`: the two alternating 2-colourings, each of mass
  `1/2`, form an invariant measure, also invariant under the infinite dihedral group.
- `Γ` the complete graph on `k + 1` vertices with `Q` its symmetric group: the uniform measure on
  the `(k + 1)!` bijections.
- No edges: every measure is supported on colourings, and the theorem holds with `k = 0`.

### Examples

Wall graphs of the complexes of 8.4; Cayley graphs of finitely generated groups.

### Dependencies

Uses Mathlib only.

## Layer 10: boundary patterns and the gluing equations

### 10.1 Cube complexes with boundary patterns

Define (Agol, Definitions 6.2–6.4) cube complexes with boundary pattern `{∂_1 X, …, ∂_n X}`, locally
convex subcomplexes with product collars, defined by induction on dimension; gluing along an
isometric involution `τ` of `∂_n X` without fixed points preserving the other strata; and splitting
along a union `W` of disjoint embedded two-sided walls, adding the two sides `W↑`, `W↓` to the
pattern. Prove: splitting and gluing are inverse; for an NPC cube complex `X` whose walls are
partitioned into classes of pairwise disjoint embedded two-sided walls, splitting successively along
the classes gives the disjoint union of the cubical polyhedra `P(v)` (CATZeroCubeComplexes §5.5,
splitting item). Each split adds one stratum `W↑ ∪ W↓` for its class (Agol, Definition 6.4); the
strata are then refined to the facets of the polyhedra, Agol's boundary pattern of a polyhedron
(Agol, Definition 6.1 and the examples after Definition 6.2).

*Needs:* 8.4; CATZeroCubeComplexes §5.5.

**Checks.**

- A graph with its degree-one vertices as boundary pattern (Agol's example).
- The square torus with its two walls in two classes: splitting along both gives one square whose
  two strata are its two pairs of opposite sides; refined to facets, these are its four sides, the
  boundary pattern of the polyhedron of the link, a 4-cycle.

### 10.2 The equivalence relation of a colouring

For `X̄`, `Ḡ` and `Γ(X̄)` of 8.4 and `C` the space of `(k + 1)`-colourings of `Γ(X̄)`, define the
relation `≃` (Agol, Definition 6.5) on walls × colourings by induction on the colour
(`(v, c) ≃ (v, d)` if `c(v) = d(v) = j` and `(w, c) ≃ (w, d)` for all neighbours `w` with `c(w) < j`
or `d(w) < j`), on facets of the subdivision × colourings through the wall containing the facet, and
on polyhedra × colourings facet by facet. Prove: the class of `(v, c)` depends only on `c` on the
ball of radius `c(v) − 1` about `v`, so the classes are clopen and finitely many for each wall;
`Ḡ` acts on the classes with finitely many orbits for walls, facets and polyhedra.

*Needs:* 8.4, 9.1, 10.1.

**Checks.**

- If `Γ(X̄)` has no edges, `k = 0` and the class of a wall `v` is `{v} × C`.

### 10.3 The gluing equations

Define the polyhedral gluing equations (Agol §7): unknowns indexed by the `Ḡ`-orbits of classes of
polyhedra, and for each orbit of a class `[(F, c)]` of a facet `F = ∂P ∩ ∂P′` the equation equating
the sums of the unknowns over the classes of `P` and of `P′` inducing `[(F, c)]` on `F`. Prove: an
invariant colouring measure `μ` (9.1) gives the nonnegative real solution
`[(P, c)] ↦ μ{d | (P, d) ≃ (P, c)}`, which is nonzero, since for a fixed polyhedron the finitely
many classes partition `C` and their measures sum to `1`. Prove the integer lemma
(`exists_nat_solution`): a homogeneous system of linear equations with integer coefficients with a
nonzero real solution with nonnegative entries has a nonzero solution in natural numbers. Route,
supplied here: a nonnegative solution of minimal support spans the kernel of the system restricted
to its support (otherwise a combination with another kernel vector has smaller support), and that
kernel, defined over `ℚ`, has a rational basis vector, a positive multiple of the solution; clear
denominators.

*Needs:* 9.1, 10.2; Mathlib `Matrix.mulVec`.

**Checks.**

- `x₁ − x₂ = 0`: the real solution `(1/2, 1/2)` and the integer solution `(1, 1)`.
- `x₁ + x₂ = 0` has no nonzero nonnegative solution, and the lemma does not apply.

### Examples

The square torus, closed surfaces with their square tilings, and the wall graphs of 8.4.

### Dependencies

Uses Layers 8 and 9 and CATZeroCubeComplexes Layer 5.

## Layer 11: virtually gluing the hierarchy

### 11.1 The virtual gluing theorem

Prove Agol, Theorem 3.1: let `X` be a compact NPC cube complex each of whose components is
virtually special with hyperbolic fundamental group, `Y ⊆ X` an embedded locally convex acylindrical
subcomplex (Agol, Definition 2.5: every π₁-injective annulus with boundary in `Y` is homotopic rel
boundary into `Y`), and `Y → (H_j, Z_j)` a cover of finitely many NPC cube orbicomplexes. Then there
are a finite regular cover `X̂ → X` and `N_j ⊴˙ H_j` such that each component of the preimage of
`Y` covers its orbicomplex `(H_j, Z_j)` with group `N_j`.

Route (Agol, with the supplier statements): CATZeroSpacesPartII §13.5 gives the mapping-cylinder
orbicomplex `X′ = X ∪_Y C_π` and its fundamental group `G′`, acting properly and cocompactly on a
CAT(0) cube complex, the fundamental group of a graph of groups with vertex groups the `π₁X_i` and
`H_j` and edge groups the `π₁Y_k`. Acylindricity makes the fundamental groups of the components of
`Y` a malnormal collection in each `π₁X_i` (a nontrivial element of an intersection gives a
π₁-injective annulus, `π₁X_i` being torsion-free), so the action on the Bass–Serre tree is
`2`-acylindrical (every segment of length three has an interior vertex of type `X_i` between two
distinct edges), and `G′` is hyperbolic with quasiconvex vertex and edge groups
(GromovHyperbolicGroups §§11.5, 11.6). Each `H_j` contains with finite index some `π₁Y_k`, which is
virtually special (RightAngledArtinGroupsAndSpecialCubeComplexes §4.1, for the preimage of `Y_k` in
a finite special cover), so `G′` is virtually compact special (6.5, first consequence). Each
finite-index `N′_j ≤ H_j` contained in all the `π₁Y_k` over `j` is separable in `G′`
(RightAngledArtinGroupsAndSpecialCubeComplexes §6.2), so some `G″ ⊴˙ G′` has `G″ ∩ H_j ≤ N′_j` for
all `j`; take `N_j = G″ ∩ H_j` and the covers of the `X_i` with groups `G″ ∩ π₁X_i`. All components
over one `(H_j, Z_j)` then have the same group `N_j`, which the gluing in 11.3 needs.

*Needs:* 6.5; CATZeroSpacesPartII §13.5; GromovHyperbolicGroups §§11.5, 11.6;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 6.2;
ResidualFinitenessAndSubgroupSeparability §1.2.

**Checks.**

- `Y = ∅`: the identity cover works.
- The route needs acylindricity: for a closed hyperbolic surface `X` and two parallel disjoint
  curves `Y`, the annulus between them is essential and not homotopic into `Y`, and gluing gives an
  HNN extension containing `ℤ²`, so `G′` is not hyperbolic. The conclusion still holds there: the
  two curves are freely homotopic, so act on `Z_j` with the same translation length, and in every
  finite regular cover the components over both have the same group in `H_j`.

### 11.2 Partly cut walls

Let `K₀` be the kernel of the action of `G` on `X`, finite as the action is proper, and write
`Ẋ̄/Ḡ = Ẋ/G` for the NPC cube orbicomplex `(G/K₀, Ẋ)` (Conventions). For a wall `w` of `X̄` and a
colouring `c` with `c(w) = j`, define `w^c` (Agol §8): `w` split
successively along its intersections with the walls of colours `1, …, j − 1`, with that boundary
pattern. Prove: `w^c` depends only on the class `[(w, c)]` (the walls meeting `w` are adjacent to it
in `Γ(X̄)`); its stabiliser `Stab(w^c) ≤ Ḡ` (elements fixing `w` and the class) is finite, as `Ḡ`
acts properly on `X̄` and `w` is compact; and `w^c_Ḡ = w^c/Stab(w^c)` is an NPC cube orbicomplex
with boundary pattern, taking for the group of each component the group of lifts of elements of
`Stab(w^c)` to the universal cover, which acts faithfully. Let `Y_j` be the disjoint union of the
`w^c_Ḡ` over representatives of the `Ḡ`-orbits of classes with `c(w) = j`.

*Needs:* 8.4, 10.1, 10.2.

**Checks.**

- `j = 1`: `w^c = w`, and `Y_1` is the union of the `w/Stab(w)` over orbit representatives.

### 11.3 The inductive construction

Construct (Agol, proof of Theorem 1.1) finite cube complexes `V_j`, `k + 1 ≥ j ≥ 0`, with boundary
patterns `{∂_1 V_j, …, ∂_j V_j}` satisfying Agol's properties (1)–(4): a locally convex
combinatorial immersion `V_j → Ẋ̄/Ḡ`; a decomposition into coloured polyhedra with compatible
facet classes; boundary pattern given by the facets of colour at most `j`; and multiplicities
satisfying the gluing equations. Prove:

- `V_{k+1}` is the disjoint union of `Ω([(P, c)])` copies of each polyhedron, for a natural-number
  solution `Ω` from 10.3;
- (degree zero) `∂_j V_j` covers components of `Y_j`, and for each facet class the two
  co-orientations occur equally often (Agol's claim, by property (4));
- (acylindricity) `∂_j V_j` is acylindrical in `V_j`: an essential annulus lifts to one in `Ẋ`
  between two walls whose stabilisers share an element of infinite order, so the walls are at
  distance at most `R` (8.2) and adjacent in `Γ(X̄)`, while the colourings along the annulus force
  both to have colour `j`;
- each component of `V_j` has fundamental group a quasiconvex subgroup of `G/K₀`, through the
  lift of the immersion to a convex embedding (CATZeroCubeComplexes §5.3) and
  CATZeroCubeComplexes §9.4, with a quasiconvex hierarchy of length `k + 1 − j` terminating in
  trivial groups; so it is hyperbolic, in QVH (CubicalHierarchiesAndCombination §6.4) and
  virtually compact special (6.5);
- 11.1 gives a regular cover `Ṽ_j` whose boundary `∂_j Ṽ_j` covers `Y_j` regularly; the
  co-orientation preserving and reversing parts are common covers (degree zero), components whose
  stabiliser exchanges the sides are paired in a double, and gluing by the resulting involution
  `τ_j` gives `V_{j−1}` with properties (1)–(4).

*Needs:* 6.5, 8.2, 10.3, 11.1, 11.2; CATZeroCubeComplexes §§5.3, 9.4;
CubicalHierarchiesAndCombination §6.4.

**Checks.**

- If `X̄` has walls of a single colour, `V_1` is a union of polyhedra glued along `Y_1` to give
  `V_0`.

### 11.4 The finite cover

Prove: `V_0` has empty boundary pattern, and its locally convex immersion to `Ẋ/G` is a cover of
the orbicomplex `(G/K₀, Ẋ)` (Conventions), so `π₁V_0` is isomorphic to a finite-index subgroup of
`G/K₀`. A local isometry of compact NPC complexes need not be a covering (a closed geodesic in a
torus); route, supplied here. Each polyhedron `P(v)` is the full star of a vertex of `Ẋ`, and with
empty boundary pattern every facet of `V_0` lies in two polyhedra, so the immersion is surjective,
hence bijective, on vertex links. The immersion gives a homomorphism `ρ : π₁V_0 → G/K₀` and a
`ρ`-equivariant lift `Ṽ_0 → Ẋ`, an isomorphism onto a convex subcomplex
(CATZeroCubeComplexes §5.3) that contains every cube of `Ẋ` at each of its vertices, so onto `Ẋ`,
which is connected. Then `ρ` is injective, as `π₁V_0` acts freely on `Ṽ_0`, and its image has
finite index, as it acts cocompactly on `Ẋ` and `G/K₀` acts properly. The hierarchy of `V_0` (its
walls, colour by colour) is quasiconvex and terminates in trivial groups, so `π₁V_0` is in QVH, and
so is `G` (CubicalHierarchiesAndCombination §6.4: QVH is closed under hyperbolic finite-index
overgroups and under extensions by finite groups). Agol remarks that this hierarchy is malnormal
(`π₁V_0` in MQH); that is not used.

*Needs:* 11.3; CATZeroCubeComplexes §5.3; CubicalHierarchiesAndCombination §6.4.

**Checks.**

- For `G` acting freely on a tree with finite quotient graph, `V_0` is a finite cover of that graph.

### Examples

Closed surfaces and their square tilings; cubulated hyperbolic groups with torsion, such as
hyperbolic right-angled Coxeter groups.

### Dependencies

Uses Layers 6, 8 and 10, CATZeroSpacesPartII Layer 13, GromovHyperbolicGroups Layer 11 and
CubicalHierarchiesAndCombination Layer 6.

## Layer 12: Agol's theorem

### 12.1 Cubulated hyperbolic groups are virtually special

Prove Agol, Theorem 1.1: a hyperbolic group `G` acting properly and cocompactly on a CAT(0) cube
complex `X` is virtually compact special (`isVirtuallyConvexInRAAG_of_isProperCubicalAction`), and
has a torsion-free finite-index subgroup `J` acting freely on `X` with `J\X` compact special. Route:
induct on `dim X`. Dimension `0`: `G` is finite. Otherwise, by 8.1 assume `G` non-elementary. The
hyperplane stabilisers act properly and cocompactly on hyperplanes of smaller dimension, so are
virtually compact special by induction. If one of them has finite index in `G`, the second
reduction of 8.1 concludes; otherwise all have infinite index, and 8.3, 8.4, 9.1, 10.3 and Layer 11
put `G` in QVH, and 6.5 makes it virtually compact special. The second statement is the first item
of CubicalHierarchiesAndCombination §9.1.

*Needs:* 6.5, 8.1, 8.3, 8.4, 9.1, 10.3, 11.4; CubicalHierarchiesAndCombination §9.1.

**Checks.**

- A closed hyperbolic surface group acting on the cube complex dual to a filling family of closed
  geodesics.
- Hyperbolicity is needed: Burger–Mozes groups act properly and cocompactly on products of two
  trees and are simple, so not virtually special (Agol's remark after Theorem 1.1).
- `ℤ²` acting on the plane is compact special but not hyperbolic; the theorem does not apply.

### 12.2 Consequences

Prove:

- (Agol, Corollary 1.2) such a `G` is linear over `ℤ`, residually finite and virtually torsion-free
  (RightAngledArtinGroupsAndSpecialCubeComplexes §4.6); every quasiconvex subgroup is separable
  (RightAngledArtinGroupsAndSpecialCubeComplexes §6.2); `G` is large unless
  virtually cyclic (RightAngledArtinGroupsAndSpecialCubeComplexes §6.4); and `G` is virtually RFRS
  (RightAngledArtinGroupsAndSpecialCubeComplexes §8.3). Agol assumes `G` non-elementary; only
  largeness needs it;
- for a hyperbolic group `G` the following are equivalent: `G` is virtually compact special; `G` is
  in QVH; `G` acts properly and cocompactly on a CAT(0) cube complex. For the last from the first,
  route supplied here: let `G₀ ⊴˙ G` be the fundamental group of a compact special `X₀`, `t_i`
  representatives of the cosets `G₀t_i`, and `r : G → G₀`, `g₀t_i ↦ g₀`, which is
  `G₀`-equivariant and within bounded distance of the identity. For a vertex `x₀` of `X̃₀` and each
  of the finitely many `G₀`-orbits of hyperplanes, with representative `W` and halfspaces `h`, `h*`,
  the sets `r⁻¹{g₀ : g₀x₀ ∈ h}` and `r⁻¹{g₀ : g₀x₀ ∈ h*}` form an `H_W`-wall of `G`
  (CATZeroCubeComplexes §8.1), `H_W` the stabiliser of `W` in `G₀`, quasiconvex in `G₀`
  (CATZeroCubeComplexes §9.4) and so in `G`. `G` acts cocompactly on the dual cube complex of
  these walls and their translates (CATZeroCubeComplexes §9.1), and properly
  (CATZeroCubeComplexes §8.2): the number of walls separating `1` from `g` is at least the number
  of hyperplanes of `X̃₀` separating `x₀` from `r(g)x₀`, which tends to infinity with `g`.

*Needs:* 6.5, 12.1; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2, 6.4, 8.3;
CATZeroCubeComplexes §§8.1, 8.2, 9.1, 9.4.

**Checks.**

- `ℤ` acting on the line is not large; it is virtually cyclic.
- A cocompact Fuchsian group with torsion is linear, large, has all quasiconvex subgroups
  separable, and is virtually RFRS.

### Examples

Closed surface and Fuchsian groups; hyperbolic right-angled Coxeter groups; groups cubulated by
quasiconvex codimension-one subgroups.

### Dependencies

Uses Layers 6 and 8 to 11 and RightAngledArtinGroupsAndSpecialCubeComplexes Layers 4, 6 and 8.

## Layer 13: cocompact actions with quasiconvex cell stabilisers

### 13.1 Quasiconvex vertex stabilisers give quasiconvex hyperplane stabilisers

Let `G` be hyperbolic, acting cocompactly on a CAT(0) cube complex `X`. Prove GM18, Theorem A,
direction (2) ⇒ (1), with (2) ⇔ (3): if every vertex stabiliser is quasiconvex, then every cell
stabiliser and every hyperplane stabiliser is quasiconvex. A cell stabiliser contains the
intersection of the stabilisers of the vertices of the cell with finite index
(GromovHyperbolicGroups §8.2 for intersections). Route for hyperplanes (GM18, Lemma 3.25 and Theorem
3.26): take a connected locally finite graph `Γ` with a free cocompact `G`-action and an equivariant
map `Ψ` to the 1-skeleton of the cubical subdivision, sending edges to edges or vertices, whose
fibre over each vertex `w` is connected and acted on cocompactly by `Stab(w)`. GM18 build `Γ` from
the complex of groups of the action; here, in place of that construction, `Γ` has vertex set `G × I`
for representatives `v_i`, `i ∈ I`, of the vertex orbits of the subdivision, `Ψ(g, i) = g v_i`, and
edges from `(g, i)` to `(gs, i)` for `s` in a finite generating set of `Stab(v_i)` (finitely
generated, being quasiconvex) and to `(gh, j)` for one `h` per edge orbit from `v_i` to `h v_j`. It
is connected: the fibres are connected, and every edge of the subdivision lifts at a point of the
fibre over each of its endpoints. For a hyperplane `W`, a convex subcomplex of the subdivision
(CATZeroCubeComplexes §§5.3, 5.5), the sets `Y(w)`, the `1`-neighbourhoods in `Ψ⁻¹(W)` of the fibres
over vertices `w ∈ W`, are uniformly quasiconvex, and along a combinatorial geodesic `w_1, …, w_n`
of `W` they satisfy the hypotheses of GM18, Theorem A.3 with `m = 1` and `c = 2`, as `Ψ` is
`1`-Lipschitz and `Ψ(Y(w))` lies within `1` of `w`. GM18's proof of Theorem 3.26 takes `m = 2` and
`c = 1`, which hold for their graph, whose edges map to vertices or onto half-edges of the
subdivision (GM18, §3, after Convention 3.10); for the graph here they fail, as `Y(w_i)` and
`Y(w_{i+2})` can share a point. Theorem A.3 holds for all `m` and `c`. The union of the `Y(w)` is
then quasiconvex; so `Ψ⁻¹(W)` is quasiconvex, and so is `Stab(W)`, which acts on it cocompactly.
Prove GM18, Theorem A.3 (for `ε`-quasiconvex subsets `X_1, …, X_n` of a `δ`-hyperbolic space with
`X_i ∩ X_{i+1} ≠ ∅` and `d(x, y) ≥ m(|i − j| − c)` for `x ∈ X_i`, `y ∈ X_j`, the union is
quasiconvex with a constant depending only on `δ`, `ε`, `m` and `c`) by GM18's Appendix A.

*Needs:* GromovHyperbolicGroups §§1.2, 1.3, 2.3, 8.1, 8.2; CATZeroCubeComplexes §§5.3, 5.5, 7.1.

**Checks.**

- `A ∗ B` acting on its Bass–Serre tree: the hyperplanes are edge midpoints with trivial
  stabilisers.
- Hyperbolicity is used: `ℤ²` acting freely on the plane has trivial vertex stabilisers and
  hyperplane stabilisers `ℤ`, undistorted but not strongly quasiconvex (GM18 §3.5).

### 13.2 Height of families and induced structures

Define the height of a finite family `Q` of subgroups (GM18, Definition 3.28): the least `n` such
that the intersection of the conjugates `g_i Q_i g_i⁻¹` over any `n + 1` distinct cosets
`g_0 Q_0, …, g_n Q_n`, `Q_i ∈ Q`, is finite. Prove GM18, Proposition 3.29: a finite family of
quasiconvex subgroups of a hyperbolic group has finite height. Route, supplied here: the height of
the family is at most the sum of the heights of its members (GromovHyperbolicGroups §9.2), since
among more distinct cosets some member occurs more often than its height allows. Define the
peripheral structure `P` induced by `Q` (GM18, Definition 6.2): the commensurators of the minimal
infinite intersections `g_1Q_1g_1⁻¹ ∩ ⋯ ∩ g_kQ_kg_k⁻¹` over distinct cosets `g_jQ_j`, one in each
`G`-conjugacy class. Prove GM18, Lemma 6.4: `P` is finite, `(G, P)` is relatively hyperbolic, and
each `Q ∈ Q` is fully relatively quasiconvex and relatively hyperbolic with its induced structure.
GM18 say it is proved "in the same way as" AGM09, Proposition 3.12, which assumes `G` torsion-free;
RelativelyHyperbolicGroupsAndDehnFilling §6.3 proves the case of one subgroup through
Martínez-Pedroza (MP12, Corollary 1.9). Route for a family, supplied here, without torsion-freeness:

- an infinite intersection involves at most `height(Q)` cosets, so minimal ones exist below every
  infinite intersection, and they fall into finitely many conjugacy classes by the proof of
  GromovHyperbolicGroups §9.3 (AGM09, Lemma 3.4), with the double coset bound of
  GromovHyperbolicGroups §9.2 applied to the finitely many pairs of members, all `K`-quasiconvex
  for one `K`;
- a minimal intersection `M` is infinite and quasiconvex (GromovHyperbolicGroups §8.2), so of
  finite index in its commensurator `P` (GromovHyperbolicGroups §8.3), which is quasiconvex;
- `P` is an almost malnormal collection: if `P ∩ gP′g⁻¹` is infinite, with minimal intersections
  `M ≤˙ P` and `M′ ≤˙ P′`, then `M ∩ gM′g⁻¹` is infinite and is an intersection of the same form
  contained in `M` and in `gM′g⁻¹`, so equals both by minimality; so `P′ = P`, and `g`
  commensurates `M`, so `g ∈ P`;
- `(G, P)` is relatively hyperbolic (RelativelyHyperbolicGroupsAndDehnFilling §5.2), and each
  `Q ∈ Q` is relatively quasiconvex (RelativelyHyperbolicGroupsAndDehnFilling §6.3); if
  `Q ∩ gPg⁻¹` is infinite so is `Q ∩ gMg⁻¹`, which by minimality is `gMg⁻¹`, of finite index in
  `gPg⁻¹`, so `Q` is full; and `Q` is relatively hyperbolic with its induced structure
  (RelativelyHyperbolicGroupsAndDehnFilling §6.2).

*Needs:* GromovHyperbolicGroups §§8.2, 8.3, 9.1, 9.2, 9.3;
RelativelyHyperbolicGroupsAndDehnFilling §§5.2, 6.2, 6.3.

**Checks.**

- A single subgroup: Definition 3.28 is the height of GromovHyperbolicGroups §9.1.
- `Q = (⟨a⟩, ⟨b⟩)` in `F(a, b)`: an almost malnormal family, of height `1`.

### 13.3 Filling improper actions

Assume moreover that cell stabilisers are quasiconvex and virtually compact special, let
`σ_1, …, σ_k` represent the cube orbits, `Q_i ≤ Stab(σ_i)` the pointwise stabilisers and `P` the
structure induced by `Q = (Q_i)`; by 13.2 each `Q_i` is fully relatively quasiconvex in `(G, P)`.

Prove the family form of Agol, Theorem A.40, which GM18 use for Theorem 6.9(5) with the words "an
entirely analogous argument": for all sufficiently long peripherally finite `Q`-fillings `φ` of
`(G, P)`, the family `φ(Q) = (φ(Q_i))` has smaller height in `Ḡ` than `Q` in `G`. Route, supplied
here: take for `Z` the disjoint union of `R`-hulls of the `Q_i` (Agol, Definition A.27) with its
map `i : Z → Y`, and prove for it Agol, Lemma A.30 and Theorem A.31 (the height of the family is
the multiplicity of `i`), as RelativelyHyperbolicGroupsAndDehnFilling §7.4 does for one subgroup,
the proofs being unchanged; non-increase of the height then follows as in Agol, Corollary A.39
(RelativelyHyperbolicGroupsAndDehnFilling §10.1, from Proposition A.37 and Lemma A.38 of its §9.3,
applied to each `Q_i`). If the height `n` were not lowered, Agol's proof of Theorem A.40 gives an
element `a` of infinite order with infinite image in an intersection `J` of `n` distinct cosets of
members; every infinite intersection below `J` involves at most `n` cosets, hence those of `J`, so
`J` is minimal, `a` lies in a conjugate of a member of `P`, and a power of `a` lies in the
peripherally finite kernel, a contradiction.

The hypotheses of RelativelyHyperbolicGroupsAndDehnFilling §12.5 hold. Each `P ∈ P` contains with
finite index a minimal intersection, which lies in a conjugate of some `Q_j` and so fixes a cube;
so `P` has a bounded orbit and fixes a point of `X` (CATZeroSpaces §4.2), as does every parabolic
element. Each `Stab(σ_i)` is quasiconvex, hence relatively quasiconvex
(RelativelyHyperbolicGroupsAndDehnFilling §6.3), and contains the full `Q_i` with finite index, so
is full.

Prove GM18, Theorem 6.9: if some `Q_i` is infinite there is a filling `G → Ḡ` of `(G, P)` with
kernel `K` such that `Ḡ` is hyperbolic, the images of the `Q_i` are quasiconvex and virtually
compact special, `K ∩ Stab(σ_i) ≤ Q_i`, the image of `Q` has smaller height than `Q`, and `K\X` is a
CAT(0) cube complex. Route (GM18): sufficiently long peripherally finite `Q`-fillings inside the
intersection of the subgroups that 5.3 gives for the `Q_i`;
RelativelyHyperbolicGroupsAndDehnFilling §8.1 for hyperbolicity; 5.3 and
RelativelyHyperbolicGroupsAndDehnFilling §9.2 for the images of the `Q_i`, quasiconvex by 4.1, being
finitely generated and fully relatively quasiconvex; RelativelyHyperbolicGroupsAndDehnFilling §9.3
with the coset representatives of `Q_i` in `Stab(σ_i)` for `K ∩ Stab(σ_i) ≤ Q_i`;
RelativelyHyperbolicGroupsAndDehnFilling §12.5 for `K\X`; and the family form of Theorem A.40 above
for the height.

Deduce GM18, Theorem F, by induction on the height of `Q`. The pointwise stabiliser in `Ḡ` of the
image `σ̄_i` of `σ_i` in `K\X` is `φ(Q_i)`: if `ḡ` fixes `σ̄_i` pointwise, a lift `g` has
`gσ_i = kσ_i` for some `k ∈ K`, and `k⁻¹g` fixes `σ_i` pointwise, `σ_i` mapping isomorphically to
`σ̄_i`, so lies in `Q_i`. Likewise the stabiliser of `σ̄_i` is `φ(Stab(σ_i))`, which contains
`φ(Q_i)` with finite index, so is quasiconvex and virtually compact special. So the hypotheses pass
to `Ḡ` acting on `K\X`, with the family `φ(Q)` of smaller height; at height `0` all pointwise
stabilisers of cubes are finite, and the action is proper (CATZeroCubeComplexes §7.1).

*Needs:* 4.1, 5.3, 13.1, 13.2; RelativelyHyperbolicGroupsAndDehnFilling §§6.3, 7.4, 8.1, 9.2, 9.3,
10.1, 10.2, 12.5; CATZeroSpaces §4.2; CATZeroCubeComplexes §7.1.

**Checks.**

- All `Q_i` finite: the action is already proper, and Theorem F takes `K = 1`.
- `G` infinite acting on a point: `Q = (G)`, `P = (G)`, and a peripherally finite filling is a
  finite quotient, acting properly on the point.

### 13.4 The Groves–Manning theorem

Prove GM18, Theorem D (`isVirtuallyConvexInRAAG_of_isCocompactCubicalAction`): a hyperbolic group
acting cocompactly on a CAT(0) cube complex with quasiconvex virtually compact special cell
stabilisers is virtually compact special. Route (GM18, with the argument of Remark 1.1): 13.3 gives
`Ḡ = G/K` acting properly and cocompactly on `Z = K\X`; 12.1 gives `Ḡ₀ ≤˙ Ḡ` with `Ḡ₀\Z` special;
for its preimage `G₀`, the hyperplanes of `G₀\X` are embedded and two-sided, and the trees dual to
the `G₀`-orbits of hyperplanes give a quasiconvex hierarchy of `G₀` (edge groups hyperplane
stabilisers, quasiconvex by 13.1) terminating in finite-index subgroups of vertex stabilisers; these
are hyperbolic and virtually compact special, so `G₀` is in QVH
(CubicalHierarchiesAndCombination §6.4) and 6.5 concludes. The theorem contains 6.5 for
one-edge splittings (`X` a tree) and 12.1.

*Needs:* 6.5, 12.1, 13.1, 13.3; CubicalHierarchiesAndCombination §6.4.

**Checks.**

- `X` a tree: the hypothesis is a splitting with quasiconvex virtually special vertex and edge
  groups, and the conclusion is the first consequence in 6.5.
- `X` a point: `G` itself is the cell stabiliser.

### Examples

Sageev cubulations from quasiconvex codimension-one subgroups with virtually special vertex
stabilisers; amalgams of virtually special hyperbolic groups along quasiconvex subgroups.

### Dependencies

Uses Layers 5, 6 and 12, RelativelyHyperbolicGroupsAndDehnFilling Layers 7 to 12 and
GromovHyperbolicGroups Layers 8 and 9.

## Layer 14: applications

### 14.1 Closed hyperbolic 3-manifold groups

Let `Γ ≤ PSL(2, ℂ)` be a cocompact Kleinian group: a lattice (`Subgroup.IsCofiniteKleinian`)
without parabolic elements (GeometricallyFiniteKleinianGroups §4.4). Prove:

- (BW, Theorem 5.3; Agol, Theorem 9.3) if `Γ` is torsion-free, it acts freely and cocompactly on a
  CAT(0) cube complex (`exists_free_cocompact_cubical_action`). Route: `Γ` is hyperbolic with
  `∂Γ ≃ Ĉ` (GeometricallyFiniteKleinianGroups §5.2); for distinct `u, v ∈ Ĉ`,
  SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3 gives a closed quasi-Fuchsian surface subgroup
  `H` and an `H`-wall separating `u` from `v` as CATZeroCubeComplexes §9.3 requires, which gives a
  proper cocompact action on the dual cube complex; it is free since cube stabilisers are finite and
  `Γ` is torsion-free;
- `Γ` is virtually compact special, linear over `ℤ`, large and virtually RFRS, and every
  geometrically finite (equivalently, quasiconvex) subgroup is separable. Route: Selberg's lemma
  (ResidualFinitenessAndSubgroupSeparability §3.3) gives a torsion-free finite-index `Γ₀`, also
  cocompact; 12.1 and 12.2 apply to `Γ₀` and pass to `Γ`; `Γ` is not virtually cyclic, its
  boundary being `Ĉ`; and quasiconvex equals geometrically finite
  (GeometricallyFiniteKleinianGroups §5.2).

The fundamental group of a closed orientable hyperbolic 3-manifold is such a torsion-free `Γ`
(GeometricTopology §7.1, a closed hyperbolic manifold being `ℍ³/Γ` for a torsion-free cocompact
discrete `Γ`, in `PSL(2, ℂ)` when the manifold is orientable); in the non-orientable case the
orientable double cover gives a subgroup of index two.

*Needs:* 12.1, 12.2; GeometricallyFiniteKleinianGroups §§4.4, 5.2; GeometricTopology §7.1;
SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3; CATZeroCubeComplexes §9.3;
ResidualFinitenessAndSubgroupSeparability §3.3.

**Checks.**

- The orientation-preserving subgroup of the reflection group of a compact hyperbolic Coxeter
  tetrahedron is a cocompact Kleinian group with torsion, covered by the second item.
- `PSL(2, ℤ[i])` has parabolic elements and is excluded: it contains `ℤ²` and is not hyperbolic.

### 14.2 Hyperbolic Coxeter groups

Let `(W, S)` be a Coxeter system with `S` finite and `W` hyperbolic. Prove:

- the centraliser of every element of a hyperbolic group is quasiconvex (Bridson–Haefliger,
  Proposition III.Γ.3.9(1)); GromovHyperbolicGroups §6.2 treats elements of infinite order, and the
  reflections here have order two. Route for `t` of finite order: for `g ∈ C(t)` and `x` on a
  geodesic `[1, g]` of the Cayley graph, `t[1, g]` joins `t` to `tg = gt`, so the quadrilateral
  with sides `[1, g]`, `t[1, g]` and two sides of length `|t|` is thin, and
  `d(x, tx) = |x⁻¹tx|` is bounded by a constant `C(δ, |t|)` (GromovHyperbolicGroups §2.2); so
  `x⁻¹tx` takes finitely many values, and choosing for each value `c` one `y_c` with
  `y_c⁻¹ty_c = c`, `x` lies within `max |y_c|` of `xy_c⁻¹ ∈ C(t)`;
- the reflection wall of a reflection `t` (CATZeroCubeComplexes §10.3) is a `C(t)`-wall in the sense
  of CATZeroCubeComplexes §8.1. Route, supplied here: `c ∈ C(t)` carries the wall of `t` to that of
  `ctc⁻¹ = t`; the halves are disjoint; the frontier edges `{w, ws}` with `ws = tw` form, for each
  `s ∈ S` conjugate to `t`, one coset `w₀C(s)`, on which `C(t) = w₀C(s)w₀⁻¹` acts transitively by
  left multiplication; one `C(t)`-orbit is at most two orbits of the index at most two subgroup
  `C̈(t)` preserving the halves, so the frontier is `C̈(t)`-finite, as CATZeroCubeComplexes §8.1
  asks;
- `W` acts properly and cocompactly on the cube complex dual to its reflection walls
  (CATZeroCubeComplexes §§9.1, 10.3; there are finitely many conjugacy classes of reflections, each
  meeting `S`), so `W` is virtually compact special by 12.1, with the consequences of 12.2.

*Needs:* 12.1, 12.2; GromovHyperbolicGroups §§2.2, 3.2, 6.2; CATZeroCubeComplexes §§8.1, 9.1, 10.3;
Mathlib `CoxeterSystem`.

**Checks.**

- A hyperbolic triangle group `Δ(p, q, r)`, `1/p + 1/q + 1/r < 1`, is covered.
- Affine Coxeter groups such as `Ã₂` are not hyperbolic and are excluded, though virtually abelian.

### Examples

Closed hyperbolic 3-manifolds such as the Weeks manifold; cocompact Kleinian groups with torsion;
hyperbolic triangle groups and the right-angled pentagon group.

### Dependencies

Uses Layer 12, CATZeroCubeComplexes Layers 8 to 10, SurfaceSubgroupsOfHyperbolicThreeManifolds Layer
7, GeometricallyFiniteKleinianGroups Layers 4 and 5 and ResidualFinitenessAndSubgroupSeparability
Layer 3.

## Downstream consumers

- VirtualPropertiesOfThreeManifoldGroups assembles Agol's Theorems 9.1 and 9.2 and Corollary 9.4
  from 14.1 (closed hyperbolic 3-manifold groups are virtually compact special, linear over `ℤ`,
  large and virtually RFRS, with quasiconvex subgroups separable), with the geometrization
  reduction and the passage from closed manifolds to all finitely generated Kleinian groups. It
  consumes 14.1 (quasiconvex subgroup separability, virtual compact specialness, linearity,
  largeness and virtual RFRS of cocompact Kleinian groups, torsion allowed) for the virtual
  specialness of cusped hyperbolic 3-manifold groups by the route of Groves and Manning
  (*Quasiconvexity and Dehn filling*, Theorem A), for which it also consumes 4.1 (Hruska's
  Theorem 10.5 for fully relatively quasiconvex subgroups). It combines the virtual RFRS conclusion
  of 14.1 with VirtualFibering §§5.4 and 6.1 for the virtual fibering of closed hyperbolic
  3-manifolds.
- Wise's theorems on one-relator groups with torsion and on small cancellation groups consume
  6.5 and 12.1 once their cubulations are built.

## Scope and ownership

Owned here: the metric combination theorem of AGM §4, the augmented complexes and double-dot
hierarchies of AGM §5, the virtual relative hierarchy theorem, hierarchy filling, the malnormal
special quotient theorem, Wise's quasiconvex hierarchy theorem, Agol's Theorem A.1, Agol's
Theorem 1.1 with its Lemma 4.1, Theorem 5.2, boundary patterns, gluing equations and Theorem 3.1,
Groves–Manning's Theorems A (direction (2) ⇒ (1)), D and F, Bergeron–Wise's Theorem 5.3, and the
corollaries for cocompact Kleinian groups and hyperbolic Coxeter groups.

Also owned here, because no supplier states them, though their subjects are a supplier's: Hruska's
Theorem 10.5 for finitely generated fully relatively quasiconvex subgroups (4.1; the subject of
RelativelyHyperbolicGroupsAndDehnFilling Layer 6); the height of a finite family of quasiconvex
subgroups and the peripheral structure it induces (13.2, GM18, Proposition 3.29 and Lemma 6.4; the
subjects of GromovHyperbolicGroups Layer 9 and RelativelyHyperbolicGroupsAndDehnFilling Layer 6);
the family forms of Agol's Lemma A.30 and Theorems A.31 and A.40 (13.3; the subjects of
RelativelyHyperbolicGroupsAndDehnFilling Layers 7 and 10); and the quasiconvexity of the centraliser
of an element of finite order in a hyperbolic group (14.2; the subject of GromovHyperbolicGroups
Layer 6).

Not owned here:

- the Dehn filling theorem, quasiconvex Dehn filling, height reduction, induced peripheral
  structures of one subgroup and quotients of cube complexes by long fillings:
  RelativelyHyperbolicGroupsAndDehnFilling;
- hierarchies, QVH, virtual malnormality, Wise's malnormal special combination and the MQH theorem
  (the malnormal and locally almost malnormal cases): CubicalHierarchiesAndCombination;
- special cube complexes, separability of quasiconvex subgroups of virtually special groups,
  largeness and RFRS: RightAngledArtinGroupsAndSpecialCubeComplexes;
- Sageev's construction, Sageev cocompactness and the Bergeron–Wise boundary criterion:
  CATZeroCubeComplexes; gluing along orbi-covers: CATZeroSpacesPartII;
- the surface subgroups of Kahn–Markovic and their walls:
  SurfaceSubgroupsOfHyperbolicThreeManifolds;
- virtual Haken, virtual fibering of 3-manifolds and LERF of all Kleinian groups, and the virtual
  specialness of cusped hyperbolic 3-manifold groups: VirtualPropertiesOfThreeManifoldGroups.

Graph and mixed 3-manifold groups (Przytycki–Wise, Liu) are not treated. Cubulations of
`C′(1/6)` small cancellation groups (Wise) and of one-relator groups with torsion are not
treated; with such a cubulation, 12.1 applies. Hyperbolic subgroups of right-angled
Coxeter groups are virtually special by RightAngledArtinGroupsAndSpecialCubeComplexes directly.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.ProbabilityMeasure` and its compactness on compact spaces (Prokhorov,
  `Mathlib/MeasureTheory/Measure/Prokhorov.lean`), `MeasurableSpace.pi`, `Measure.map` (9.1).
- `Matrix.mulVec`, `Matrix.map` (10.3); `Matrix.GeneralLinearGroup` (12.2).
- `Group.IsVirtuallyCyclic`, `Subgroup.normalClosure`, `QuotientGroup.mk'`, `IsMulTorsionFree`,
  `Subgroup.FiniteIndex`, `Subgroup.subgroupOf`, `MulAction.stabilizer`.
- `CoxeterSystem`, `CoxeterMatrix`, `CoxeterSystem.IsReflection` (14.2).
- `Group.Generators` and its word length, with mathlib4#44339 "feat(Geometry/Group): define
  hyperbolic groups" and mathlib4#43723 "feat(Topology/MetricSpace): define hyperbolic pseudometric
  spaces" as the Mathlib forms of `IsHyperbolicGroup` and `IsHyperbolicWith`.

### From Tau Ceti

- `TauCeti.GTree` (`TauCeti/GroupTheory/GTree/Basic.lean`), through the copied `Splitting`.
- `TauCeti.IsTISubgroup` (`TauCeti/GroupTheory/TrivialIntersection.lean`) for malnormality.
- `Subgroup.IsCofiniteKleinian` (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Covolume.lean`),
  `Subgroup.IsTorsionFreeKleinian` (`…/Kleinian/Basic.lean`) and
  `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`
  (`TauCeti/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup/FinTwo.lean`) (14.1).

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- `IsHyperbolicWith` (§3.1, copied); hyperbolic groups (§4.1).

### From TauCetiRoadmap.GromovHyperbolicGroups

- `IsHyperbolicGroup`, `IsUndistorted`, `IsAlmostMalnormal` (copied).
- Sections: GromovHyperbolicGroups §§1.2, 1.3 (Švarc–Milnor and the Cayley graph), §§2.1–2.3,
  3.2–3.4, 6.2, 7.2, 8.1–8.3, 9.1–9.3, 11.5, 11.6.
- GromovHyperbolicGroups §5.5 (`finite_conjClasses_finite_subgroups`).
- GromovHyperbolicGroups §9.4 (malnormal core and induced peripheral structure).
- GromovHyperbolicGroups §10.2 (`exists_conj_free_product`).

### From TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling

- `fillingKernel`, `IsFillingKernels` (copied).
- Sections: RelativelyHyperbolicGroupsAndDehnFilling §1.3 (fillings, `H`-fillings, induced
  fillings), §§5.1, 6.2, 6.3, 7.4, 10.2 (Agol, Theorems A.16 and A.40), 12.5.
- RelativelyHyperbolicGroupsAndDehnFilling §5.2 (`isRelativelyHyperbolic_iff_of_isHyperbolicGroup`).
- RelativelyHyperbolicGroupsAndDehnFilling §8.1 (`dehn_filling`, `dehn_filling_isHyperbolicGroup`).
- RelativelyHyperbolicGroupsAndDehnFilling §9.2 (`inf_fillingKernel_of_long_hFilling`).
- RelativelyHyperbolicGroupsAndDehnFilling §9.3 (`not_mem_map_of_long_hFilling`).
- RelativelyHyperbolicGroupsAndDehnFilling §10.1 (`height_map_le_of_long_hFilling`).

### From TauCetiRoadmap.CubicalHierarchiesAndCombination

- `IsVirtuallyTorsionFree`, `Splitting`, `Hierarchy`, `Hierarchy.IsQuasiconvex`, `IsQVH` (copied).
- Sections: CubicalHierarchiesAndCombination §§1.3, 2.1, 2.3, 2.4, 3.2, 4.2, 5.1, 5.2, 6.1, 6.2.
- CubicalHierarchiesAndCombination §4.4 (virtually malnormal induced hierarchies, in both its
  forms: for a quasiconvex hierarchy with separable edge groups of a hyperbolic virtually
  torsion-free group, and for every quasiconvex hierarchy of a hyperbolic virtually compact special
  group).
- CubicalHierarchiesAndCombination §6.4 (an extension of a group in QVH by a finite group is in
  QVH).
- CubicalHierarchiesAndCombination §6.5 (`Splitting.isVirtuallyTorsionFree`).
- CubicalHierarchiesAndCombination §9.1 (its first item, and `Splitting.isVirtuallyConvexInRAAG`).
- CubicalHierarchiesAndCombination §9.2 (`Hierarchy.isVirtuallyConvexInRAAG`).

### From TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes

- `IsVirtuallyConvexInRAAG`, `IsLarge`, `IsRFRS`, `IsVirtuallyRFRS` (copied).
- Sections: RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 4.4.
- RightAngledArtinGroupsAndSpecialCubeComplexes §4.6 (virtually compact special groups are linear
  over `ℤ`, residually finite and virtually torsion-free).
- RightAngledArtinGroupsAndSpecialCubeComplexes §6.2 (in a hyperbolic virtually compact special
  group every quasiconvex subgroup is separable).
- RightAngledArtinGroupsAndSpecialCubeComplexes §6.4 (`IsVirtuallyConvexInRAAG.isLarge`).
- RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 (`IsVirtuallyConvexInRAAG.isVirtuallyRFRS`).

### From TauCetiRoadmap.CATZeroCubeComplexes

- `CubeComplex` and `IsCAT0` (owned by PolyhedralAndCubicalComplexesDictionary), `IsCubicalAction`,
  `IsProperCubicalAction`, `IsCocompactCubicalAction` (copied).
- Sections: CATZeroCubeComplexes §§5.3, 5.5, 7.1, 8.1, 8.2, 9.1, 9.2, 9.4, 10.3.
- CATZeroCubeComplexes §9.3 (`bergeronWise`).

### From TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

- PolyhedralAndCubicalComplexesDictionary §§4.1, 6.3, 7.1, 7.2 (cube complexes, combinatorial
  maps, NPC and CAT(0) cube complexes) and §§9.3, 9.4 (special cube complexes and groups).

### From TauCetiRoadmap.CATZeroSpacesPartII

- CATZeroSpacesPartII §§6.3, 6.4, 7.1, 9.4 (combinatorial local isometries are `d₂` local
  isometries), 13.5 (gluing along orbi-covers).
- CATZeroSpacesPartII §§10.2, 10.3 (`exists_axis`).

### From TauCetiRoadmap.CATZeroSpaces

- CATZeroSpaces §3.3 (nearest-point projections) and §4.2 (the fixed point theorem).

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- `profiniteTopology`, `IsSeparable` (copied).
- ResidualFinitenessAndSubgroupSeparability §§1.2, 10.2 (Scott's criterion).
- ResidualFinitenessAndSubgroupSeparability §3.3 (`exists_torsionFree_of_fg_PSL₂ℂ`).

### From TauCetiRoadmap.GraphsOfSpaces

- GraphsOfSpaces §1.1 (pre-graphs of groups, for filled hierarchies).

### From TauCetiRoadmap.GeometricTopology

- GeometricTopology §7.1 (closed hyperbolic manifolds are quotients `ℍⁿ/Γ` by torsion-free
  cocompact discrete groups).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- FreeGroupsAndLimitGroups §4.11 (Kurosh's subgroup theorem).

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

- GeometricallyFiniteKleinianGroups §4.4 (cocompact iff finite covolume without parabolic
  elements) and §5.2 (cocompact groups are hyperbolic with boundary `Ĉ`; geometrically finite
  equals quasiconvex).

### From TauCetiRoadmap.SurfaceSubgroupsOfHyperbolicThreeManifolds

- SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3 (walls from closed quasi-Fuchsian surface
  subgroups separating any two points of `Ĉ`) and §7.2 (`exists_separating`).

## References

- [AGM] I. Agol, D. Groves, J. F. Manning, *An alternate proof of Wise's malnormal special quotient
  theorem*, Forum Math. Pi 4 (2016), e1; arXiv:1405.0726. §§4, 5, 8, 9, 10; Definitions 4.1–4.3,
  4.6, 5.1–5.3, 5.12, 5.14, 9.1, 10.1; Proposition 4.4, Theorem 4.5, Lemma 4.7, Proposition 4.8,
  Lemmas 4.9, 4.11–4.16, 5.4, 5.5, Corollary 5.6, Lemmas 5.7–5.10, Corollary 5.11, Lemmas 5.13,
  5.15, Theorem 5.16, Lemmas 5.17, 5.18, Theorems 2.7, 2.11, 2.12, Corollary 2.8, Lemmas 8.1–8.3,
  Corollary 8.4, Proposition 9.2, Theorems 10.2, 10.3, Observation 10.4, Lemmas 10.5, 10.6,
  Proposition 10.7.
- [Agol] I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and
  J. Manning, Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810 (version 1 numbering). Theorem 1.1,
  Corollary 1.2, Definitions 2.3–2.6, Lemma 2.8, Theorem 3.1, Lemma 4.1, Definitions 4.2, 5.1,
  Theorem 5.2, Definitions 6.1–6.5, §§7–9, Theorems 9.1–9.3, Corollary 9.4, Theorem A.1,
  Definition A.5, Remark A.6, Theorems A.8, A.16, Definition A.27, Lemma A.30, Theorem A.31,
  Proposition A.37, Lemma A.38, Corollary A.39, Theorems A.40, A.41, A.42.
- [AGM09] I. Agol, D. Groves, J. F. Manning, *Residual finiteness, QCERF and fillings of
  hyperbolic groups*, Geom. Topol. 13 (2009), 1043–1073. Proposition 3.12.
- [BW] N. Bergeron, D. T. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012),
  843–859; arXiv:0908.3609. Theorem 1.4, Proposition 5.1, Corollary 5.2, Theorem 5.3.
- [GM18] D. Groves, J. F. Manning, *Hyperbolic groups acting improperly*, Geom. Topol. 27 (2023);
  arXiv:1808.02325. Theorems A, D, F, Remark 1.1, Lemma 3.25, Theorem 3.26, Definition 3.28,
  Proposition 3.29, Definition 6.2, Lemma 6.4, Theorem 6.9, Theorem A.3, §3.5.
- [GM21] D. Groves, J. F. Manning, *Quasiconvexity and Dehn filling*, Amer. J. Math. 143 (2021),
  95–124; arXiv:1708.07968. Theorem A.
- [BH] M. R. Bridson, A. Haefliger, *Metric spaces of non-positive curvature*, Springer, 1999.
  Propositions II.6.2, III.Γ.3.9.
- [Hru10] G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*,
  Algebr. Geom. Topol. 10 (2010), 1807–1856; arXiv:0801.4596. Theorem 10.5.
- [MP12] E. Martínez-Pedroza, *On quasiconvexity and relatively hyperbolic structures on groups*,
  Geom. Dedicata 157 (2012), 269–290; arXiv:0811.2384. Theorem 1.1, Corollary 1.9.
- D. T. Wise, *The structure of groups with a quasiconvex hierarchy*, Annals of Mathematics
  Studies 209, Princeton University Press, 2021 (cited through AGM and Agol).
