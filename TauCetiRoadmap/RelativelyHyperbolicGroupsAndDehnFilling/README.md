# Roadmap: relatively hyperbolic groups and Dehn filling

**Summary.** A finitely generated group `G` is hyperbolic relative to a finite family of subgroups
`P = (P_1, …, P_m)` when `G` looks like a hyperbolic group once each coset of each `P_i` is
collapsed, and the collapsed cosets do not interact. The model is the fundamental group of a
finite-volume hyperbolic manifold relative to its cusp groups; free products relative to their
factors and hyperbolic groups relative to almost malnormal families of quasiconvex subgroups are
the other basic examples. The CoarseGeometryOfGroupsDictionary defines the notion through
Bowditch's fine hyperbolic graphs. This roadmap proves that the definitions of Bowditch, Farb,
Osin, Groves–Manning and Yaman agree, allowing finite members of `P` as Dehn filling requires, and
develops the theory of relatively quasiconvex subgroups, packing and height, the Dehn filling
theorem and its quasiconvex refinements, the separation theorems built on them, and the cubulation
of relatively hyperbolic groups.

The headline theorems are these.

- *The definitions agree.* For a finitely generated group and a finite family of subgroups, the
  Dictionary's graph form, Farb's coned-off Cayley graph with bounded coset penetration, Osin's
  linear relative Dehn function, hyperbolicity of the Groves–Manning cusped space, and a weakly
  geometrically finite convergence action with finite parabolic points all define the same
  relatively hyperbolic pairs (Groves–Manning, Theorem 3.25; Hruska, Theorem 5.1; Agol,
  Proposition A.22).
- *Bowditch–Osin.* A hyperbolic group is hyperbolic relative to a finite family of subgroups if
  and only if the family is an almost malnormal collection of quasiconvex subgroups (AGM16,
  Theorem 2.6). Peripheral subgroups of a relatively hyperbolic pair are almost malnormal, finitely
  generated and undistorted.
- *Relative quasiconvexity.* Hruska's five definitions of a relatively quasiconvex subgroup agree;
  such a subgroup is relatively hyperbolic relative to its infinite intersections with conjugates
  of peripheral subgroups; intersections of relatively quasiconvex subgroups are relatively
  quasiconvex; in a hyperbolic group, quasiconvex subgroups are relatively quasiconvex for every
  relatively hyperbolic structure (Hruska, Theorems 9.1 and 1.5 and Corollary 9.5; AGM16,
  Proposition 7.5).
- *Packing and height.* Relatively quasiconvex subgroups have finite relative height, and bounded
  packing when their peripheral intersections do (Hruska–Wise); height equals the multiplicity of
  a hull (Agol, Theorem A.31).
- *Dehn filling.* For every finite `F ⊆ G`, all sufficiently long fillings
  `G → G/⟪N_1 ∪ ⋯ ∪ N_m⟫` restrict to `P_i` with kernel `N_i`, are hyperbolic relative to the
  images `P_i/N_i`, and are injective on `F` (Osin; Groves–Manning; AGM16, Theorem 7.2), with
  uniformly hyperbolic quotient cusped spaces.
- *Quasiconvex Dehn filling and height reduction.* For a fully relatively quasiconvex `H`, long
  `H`-fillings keep the image of `H` fully relatively quasiconvex, equal to the induced filling of
  `H`, and separated from any given `g ∉ H`; they do not raise height; and for an infinite
  quasiconvex subgroup `H` of a hyperbolic group, with the peripheral structure it induces, those
  with finite-index kernels lower it (AGM09, Propositions 4.3–4.5; AGM16, Theorems 7.11 and 7.12;
  Agol, Theorems A.36 and A.40).
- *Separability.* If every hyperbolic group is residually finite, every quasiconvex subgroup of
  every hyperbolic group is separable (AGM09, Theorem 0.1), and every relatively quasiconvex
  subgroup of a relatively hyperbolic group with slender LERF peripheral subgroups is separable
  (MMP10, Theorem 1.2).
- *Relative cubulation.* Cube complexes dual to finitely many relatively quasiconvex walls are
  cocompact relative to the peripheral subgroups (Hruska–Wise, Theorem 7.10); with virtually
  abelian peripheral subgroups a proper such action yields a proper cocompact CAT(0) space
  (Hruska–Wise, Corollary 9.5); and Bergeron–Wise's boundary criterion produces proper actions
  (Bergeron–Wise, Theorem 6.1).

The roadmap consumes the Dictionary's definitions of hyperbolicity, convergence actions,
geometrically finite actions, fine graphs and relative hyperbolicity; Tau Ceti's coned-off Cayley
graphs and relative presentations; and GromovHyperbolicGroups for the absolute theory: the Cayley
graph as a geodesic space, quasiconvex subgroups, height and malnormal cores. It supplies
CubulatedHyperbolicGroupsAreVirtuallySpecial, GeometricallyFiniteKleinianGroups and
VirtualPropertiesOfThreeManifoldGroups.

Layer 1 fixes peripheral structures, relative presentations and fillings. Layer 2 states the
definitions of relative hyperbolicity, Layer 3 builds the cusped space and proves that the
definitions agree, and Layer 4 treats the dynamics on the Bowditch boundary. Layer 5 proves the
algebraic consequences and the absolute case. Layers 6 and 7 treat relatively quasiconvex
subgroups, packing and height. Layers 8 to 10 prove the Dehn filling theorem, its quasiconvex
refinement and height reduction. Layer 11 proves the separation theorems and Layer 12 cubulates.

## Conventions

- **Peripheral structures.** A peripheral structure on a group `G` is a family `P : ι → Subgroup G`
  indexed by a finite type. Members may be finite, may repeat and may be conjugate; `P∞` and `P_f`
  denote the subfamilies of infinite and of finite members (Agol, Definition A.21). Conjugation is
  `MulAut.conj g`, so `gP_ig⁻¹` is `(P i).map (MulAut.conj g).toMonoidHom`.
- **Relatively hyperbolic pairs.** `(G, P)` is relatively hyperbolic when `G` is finitely
  generated and `G` is hyperbolic relative to the family `P∞` in the family form of
  CoarseGeometryOfGroupsDictionary §6.2 (graph form, pairwise non-conjugate members). Finite
  members are unconstrained: Agol's proof of Proposition A.22 shows that `(G, P)` and `(G, P∞)`
  have quasi-isometric cusped spaces up to finitely many orbits of rays, and he keeps finite
  members because Dehn filling produces them (Agol, Remark A.23). A finite group is hyperbolic
  relative to every family of its subgroups; an infinite `G` is hyperbolic relative to `(G)`.
- **Elementary pairs.** `(G, P)` is *elementary* if its Bowditch boundary has at most two
  points. The Dictionary's dynamical form needs at least three points and excludes elementary
  pairs; statements in this roadmap say which they cover.
- **Word metrics and geometry.** Word metrics are not geodesic. Group-level uses of geodesic-space
  theory go through the Cayley graph of GromovHyperbolicGroups §1.3, and
  through graph distances `SimpleGraph.dist` of connected graphs.
- **Fillings.** A family of *filling kernels* is `N : ι → Subgroup G` with `N i` normal in `P i`;
  the filling is `G → G(N) := G ⧸ K(N)`, `K(N) = Subgroup.normalClosure (⋃ i, N i)`. A statement
  holds *for all sufficiently long fillings* if there is a finite set `B ⊆ G ∖ {1}` such that it
  holds for every filling with `N i ∩ B = ∅` for all `i` (AGM16, Definition 7.1). Agol's
  Definition A.14 takes `B` inside the union of the peripheral subgroups; the two notions agree,
  since only the part of `B` in `⋃ P i` constrains the `N i`.
- **Height.** `height H : ℕ∞` is the height of GromovHyperbolicGroups §9.1
  (GMRS, Definition 0.2), for any group. The relative height of Hruska–Wise is a separate notion.
- **Separability.** Separability, residual finiteness and LERF are those of
  ResidualFinitenessAndSubgroupSeparability §§1.1, 1.2, 1.3, 1.5. A group is
  *slender* if all its subgroups are finitely generated.
- **Bounded packing.** Bounded packing of a subgroup of a finitely generated group is the
  definition of CATZeroCubeComplexes (HW14, Definition 3.26; HW09, Definition 2.1), stated
  with the word length of a finite generating family and counting cosets, not representatives.
- **Citations.** "Agol" refers to the appendix of Agol's paper, by Agol, Groves and Manning, in the
  numbering of arXiv version 1; AGM16, Theorem 10.3 cites one of its results as "Theorem A.47",
  the published numbering. "Osin" is the Memoirs (Osin06) unless Osin07 is named; "Hruska" is
  Hru10.

## Layer 1: Peripheral structures and fillings

### 1.1 Peripheral structures

Define, for a peripheral structure `P` on `G` (Conventions):

- `IsParabolicElement P g`: `g` is conjugate into some `P i`; a subgroup is *parabolic* if it is
  infinite and conjugate into some `P i`, and *elliptic* if it is finite (HW09, §1.3);
- `IsCompatibleGenerating S P`: `S` is a finite generating set of `G` and `S ∩ P i` generates
  `P i` for every `i` (GM08, the choice of generating set before Definition 3.12);
- reindexing a peripheral structure along an equivalence of index types, replacing a member by a
  conjugate, and the subfamilies `P∞` and `P_f`.

Prove: a compatible generating set exists if and only if `G` and every `P i` are finitely
generated (adjoin finite generating sets of the `P i` to one of `G`); compatible generating sets
remain compatible after adding finitely many elements of `G`; the set of parabolic elements is
closed under conjugation and depends only on the conjugacy classes of the members.

**Checks.**

- For `G = ℤ² ∗ ℤ` with `P = (ℤ², ℤ)`, the union of the standard bases of the factors is a
  compatible generating set; for `P = (ℤ²)` the set `{(1, 0), (1, 1), t}`, `t` the generator of
  the second factor, generates `G` and meets `ℤ²` in a generating set, so it is compatible too,
  whereas `{(1, 0)·t, (0, 1), t}` generates `G` but meets `ℤ²` in `{(0, 1)}` and is not.

*Needs:* Mathlib `Subgroup.closure`, `Group.FG`, `MulAut.conj`, `Subgroup.map`.

### 1.2 Relative presentations and the relative Dehn function

`G` is *finitely presented relative to* a set `ℋ` of subgroups if it is Tau Ceti
`TauCeti.Group.IsFinitelyPresentedRel ℋ`: the kernel of the relative presentation map
`TauCeti.Group.relPresentationHom` from the free product of the members and a free group of
finite rank is the normal closure of finitely many elements. Define, for a finite relative
presentation (Osin, Definition 1.2 and §2.3):

- the *relative area* of a relator word over `S ⊔ ⋃ ℋ` (the least number of conjugates of the
  finitely many relators whose product it is) and the *relative Dehn function*
  `δ^rel : ℕ → ℕ∞`, the largest relative area of a relator word of length at most `n`;
- *well defined* (`δ^rel n < ∞` for all `n`) and *linear* (`δ^rel n ≤ C n`).

Prove: Osin, Theorem 1.1 (a finitely generated group finitely presented relative to `ℋ` has `ℋ`
finite and every member finitely generated); the equivalence class of a well defined relative
Dehn function does not depend on the finite relative presentation (Osin, Theorem 2.34); a
subquadratic relative Dehn function is linear (Osin, Corollary 2.57).

**Checks.**

- Osin, Example 1.3: for `ℤ² = ⟨a, b | [a, b]⟩` relative to `⟨a⟩` with `S = {b}`, the word
  `[aⁿ, b]` has relative length `4` for every `n` and relative area growing linearly in `n`, so
  `δ^rel 4 = ∞`: the relative Dehn function is not well defined.
- For a finitely presented `G` relative to `∅` the relative Dehn function is the Dehn function;
  Tau Ceti `TauCeti.Group.IsFinitelyPresentedRel.of_isFinitelyPresented` and
  `TauCeti.Group.isFinitelyPresentedRel_empty` give the presentations.

*Needs:* 1.1; Tau Ceti `TauCeti.Group.IsFinitelyPresentedRel`, `TauCeti.Group.relPresentationHom`,
`TauCeti.Group.RelFreeProduct`, `TauCeti.Group.IsFinitelyPresentedRel.fg`.

### 1.3 Fillings and H-fillings

Define (Conventions; AGM16, Definitions 7.1 and 7.9; Agol, Definition A.11 and Remark A.13):

- `IsFillingKernels P N`, `fillingKernel N`, the filling `G ⧸ fillingKernel N` with the images
  `P̄_i` of the `P i`, and `AvoidsSet N B`;
- for `H ≤ G`, an *H-filling*: whenever `gP_ig⁻¹ ∩ H` is infinite, `gN_ig⁻¹ ⊆ H`. This is the
  form valid in the presence of torsion (MMP10, Appendix B; Agol, Remark A.12);
- for an `H`-filling and a family `D` of infinite subgroups of `H` with chosen `c_j ∈ G`, `i_j`
  such that `D_j ⊆ c_j P_{i_j} c_j⁻¹`, the *induced filling* of `H` with kernels
  `K_j = c_j N_{i_j} c_j⁻¹ ∩ D_j`, normal in `D_j` (Agol, Remark A.13), and the induced map
  `H(K) → G(N)`. When `D_j = H ∩ c_j P_{i_j} c_j⁻¹`, the setting of AGM16, Definition 7.10 with
  Remark 7.7, the `H`-filling condition gives `K_j = c_j N_{i_j} c_j⁻¹`.

Prove: `fillingKernel N` is normal and contains every `N i`; fillings are functorial for
reindexing; the filling for `N = (P i)_i` is `G ⧸ ⟪⋃ P i⟫`; every filling is an `H`-filling for
`H = G`; if all `N i` are trivial the filling is the identity.

**Checks.**

- For `G = F(a, b)` with `P = (⟨a⟩, ⟨[a, b]⟩)` and `N = (⟨a⟩, ⟨[a, b]²⟩)`, the filling kills
  `[a, b]`, so `fillingKernel N ∩ P_2 = P_2 ≠ N_2`; this filling meets every `B` containing `a`.
- For `H = ⟨a⟩ ≤ F(a, b)` and `P = (⟨a⟩)`, the filling with `N = ⟨aⁿ⟩` is an `H`-filling, and
  with `N = ⟨aⁿ⟩` and `H = ⟨a²⟩` it is an `H`-filling exactly when `n` is even.

*Needs:* 1.1; Mathlib `Subgroup.normalClosure`, `Subgroup.Normal`, `QuotientGroup.mk'`.

### Examples

Free products with their factors; `ℤ²` relative to a cyclic subgroup; fillings of free groups.

### Dependencies

1.1 uses Mathlib's subgroups; 1.2 uses Tau Ceti's relative presentations; 1.3 uses 1.1 and
Mathlib's normal closures.

## Layer 2: Definitions of relative hyperbolicity

### 2.1 Relatively hyperbolic pairs

Define `IsRelativelyHyperbolic G P` (Conventions): `Group.FG G` and the family `P∞` satisfies the
family form of CoarseGeometryOfGroupsDictionary §6.2. Prove:

- invariance under reindexing, under replacing members by conjugates, and under adding or removing
  finite members (the last by definition);
- a finite group is hyperbolic relative to every peripheral structure; an infinite finitely
  generated `G` is hyperbolic relative to `(G)` (Dictionary §6.2 API); a hyperbolic group is
  hyperbolic relative to `∅` and to every family of finite subgroups;
- *free products.* For finitely generated `A` and `B`, `A ∗ B` is hyperbolic relative to the
  infinite ones among `A` and `B`, using the Bass–Serre tree of FreeGroupsAndLimitGroups §4.7,
  which is fine since it has no circuits.

**Checks.**

- `ℤ² ∗ ℤ` relative to `(ℤ², ℤ)` (Dictionary §6.2 Check) and relative to `(ℤ²)`: for the second,
  take the tree with vertices the cosets `gℤ²` and the elements `g`, with edges from `g` to `gℤ²`
  and from `g` to `gt`. It is the Bass–Serre tree with each vertex `gℤ` replaced by a line, has two
  orbits of edges with trivial stabilisers, and its infinite vertex stabilisers are the conjugates
  of `ℤ²`.
- Repetition: `ℤ² ∗ ℤ` is not hyperbolic relative to `(ℤ², ℤ²)` (Dictionary §6.2 Check), but is
  relative to `(ℤ², 1, 1)`.

*Needs:* 1.1; CoarseGeometryOfGroupsDictionary §§6.1, 6.2; FreeGroupsAndLimitGroups §4.7.

### 2.2 The coned-off Cayley graph and bounded coset penetration

For a finite generating set `S` and the set `ℋ` of the members of `P∞`, the *coned-off Cayley
graph* is Tau Ceti `TauCeti.Group.conedOffCayleyGraph S ℋ` on `TauCeti.Group.ConedOffCayleyVertex
ℋ`, with a cone vertex for every coset `gP`. Define (Far98; Hruska, §3.4):

- paths without backtracking (no cone vertex is visited twice), penetration of a coset, entering
  and exiting vertices;
- *bounded coset penetration* (BCP; Hruska, Definition 3.5): for every `λ ≥ 1` there is `c` such
  that for two `(λ, 0)`-quasigeodesics without backtracking in the coned-off Cayley graph with the
  same initial vertex and terminal vertices at `S`-distance at most `1`, if one penetrates a coset
  and the other does not, the entering and exiting vertices of the first in that coset are at
  `S`-distance at most `c`, and if both penetrate it, their entering vertices and their exiting
  vertices are at `S`-distance at most `c`;
- *Farb relative hyperbolicity*: the coned-off Cayley graph is hyperbolic (Dictionary §3.1 on its
  vertex set with `SimpleGraph.dist`) and satisfies BCP (Hruska, Definition 3.6).

Prove: the coned-off Cayley graph is connected (Tau Ceti `conedOffCayleyGraph_connected_iff`),
`G` acts on it with finitely many edge orbits and trivial edge stabilisers
(`hasFiniteFlagTwoSkeletonQuotient_conedOffCayleyGraph`, `conedOffCayleyGraph_adj_smul_iff`), the
stabiliser of the cone vertex `gP` is `gPg⁻¹` (`stabilizer_conedOffCayleyVertex_inr`), and its
infinite vertex stabilisers are the conjugates of the members of `P∞`; hyperbolicity and BCP do not
depend on the finite generating set.

**Checks.**

- For `ℤ²` relative to `ℤ × 0` the coned-off Cayley graph is hyperbolic but not fine (Dictionary
  §6.2 Check), and BCP fails: the paths `(0, 0), H, (n, 0)` and
  `(0, 0), (0, 1), (0, 1) + H, (n, 1), (n, 0)` are `2`-quasigeodesics without backtracking with the
  same endpoints; the first penetrates the coset `H` and the second does not, and the entering
  and exiting vertices of the first are at `S`-distance `n`.

*Needs:* 1.1; CoarseGeometryOfGroupsDictionary §§1.3, 3.1, 6.1; Tau Ceti
`TauCeti.Group.conedOffCayleyGraph`.

### 2.3 Osin's definition and the relative Cayley graph

Define (Osin, Definitions 1.6 and 2.35): `G` is *Osin relatively hyperbolic* relative to `P∞` if
it is finitely presented relative to the set of its members with a linear relative Dehn function
(1.2). Define the *relative Cayley graph* `Γ(G, S ⊔ ⋃ P)` as the simple graph
`SimpleGraph.mulCayley (S ∪ ⋃ P i)`; multiple edges in Osin's alphabet do not change distances.
Prove Osin, Theorem 1.7: for a finite relative presentation with well defined relative Dehn
function, the relative Dehn function is linear if and only if the relative Cayley graph is
hyperbolic.

**Checks.**

- For `ℤ²` relative to `ℤ × 0` the relative Cayley graph is hyperbolic (it is within distance `1`
  of the coned-off Cayley graph), but the relative Dehn function is not well defined (1.2 Check),
  so Theorem 1.7 does not apply.

*Needs:* 1.2, 2.2; CoarseGeometryOfGroupsDictionary §3.1; Mathlib `SimpleGraph.mulCayley`.

### Examples

Free products; `ℤ²` relative to a line as the standard non-example of each definition.

### Dependencies

2.1 uses 1.1 and the Dictionary's relative hyperbolicity; 2.2 uses Tau Ceti's coned-off Cayley
graphs; 2.3 uses 1.2 and 2.2.

## Layer 3: The cusped space

### 3.1 Combinatorial horoballs

For a simple graph `Γ` define the *combinatorial horoball* `ℋ(Γ)` (GM08, Definition 3.1): vertices
`Γ⁰ × ℕ`, vertical edges from `(v, k)` to `(v, k + 1)`, and horizontal edges between `(v, k)` and
`(w, k)` when `0 < d_Γ(v, w) ≤ 2^k`. Prove: `ℋ(Γ)` is hyperbolic with a constant independent of
`Γ` (GM08, Theorem 3.8); two points at depth `0` are joined by a geodesic consisting of at most
two vertical segments and a horizontal segment of length at most `3`, and every geodesic between
them is within Hausdorff distance `4` of it (GM08, Lemma 3.10); `ℋ(Γ)` has one
boundary point when `Γ` is connected and infinite (GM08, Lemma 3.11), and is at finite Hausdorff
distance from a ray when `Γ` is finite and nonempty.

**Checks.**

- For `Γ` the Cayley graph of `ℤ`, `ℋ(Γ)` is quasi-isometric to a horoball in the hyperbolic
  plane: points at depth `0` at distance `n` are at horoball distance `2 log₂ n + O(1)`.

*Needs:* CoarseGeometryOfGroupsDictionary §3.1; Mathlib `SimpleGraph.dist`.

### 3.2 The cusped space

For a compatible generating set `S` (1.1) define `cuspedSpace S P` (GM08, Definition 3.12; AGM09,
Definition 1.5): the Cayley graph of `S` with, for each `i` and each left coset `xP_i`, the
horoball over the Cayley graph of `P_i` for `S ∩ P_i` attached along the coset. Its vertices are
`G ⊕ (ι × G × ℕ)`, where `(i, x, k)` is at depth `k + 1` above `x` in the horoball over `xP_i`.
Prove:

- `cuspedSpace S P` is connected and locally finite, `G` acts on it by left multiplication freely
  on vertices, and its vertex set with the graph distance is a proper metric space;
- changing `S` to another compatible generating set gives a `G`-equivariant quasi-isometry of
  cusped spaces (GM08, the argument after Definition 3.12), and so does adding or removing
  finite members of `P` up to attaching finitely many orbits of rays (Agol, proof of Proposition
  A.22);
- the Serre graph with two darts per edge, `TauCeti.SerreGraph`, on which `G` acts freely (Agol,
  Remark A.25), has the same vertex distances, and its quotient by `G` is
  `TauCeti.SerreGraph.quotient`.

**Checks.**

- For `P = ∅` the cusped space is the Cayley graph of `S`.
- For `G = ℤ` and `P = (ℤ)` the cusped space is the horoball over the Cayley graph of `ℤ` with
  the Cayley graph of `S` at depth `0`.

*Needs:* 1.1, 3.1; Tau Ceti `TauCeti.SerreGraph`, `TauCeti.SerreGraph.quotient`; Mathlib
`SimpleGraph.fromRel`, `SimpleGraph.mulCayley`, `ProperSpace`.

### 3.3 The definitions agree

Prove, for a finitely generated `G`, a peripheral structure `P` and a compatible generating set
`S`, that the following are equivalent:

1. `(G, P)` is relatively hyperbolic (2.1);
2. `cuspedSpace S P` is Gromov hyperbolic;
3. the coned-off Cayley graph of `S` and the members of `P∞` is hyperbolic and fine, and the
   members of `P∞` are pairwise non-conjugate;
4. `G` is Farb relatively hyperbolic relative to `P∞` with BCP (2.2), with pairwise non-conjugate
   members;
5. `G` is Osin relatively hyperbolic relative to `P∞` (2.3), with pairwise non-conjugate members.

Sources: GM08, Theorem 3.25 (Gromov's definition, coned-off and cusped forms with isoperimetric
inequalities, for `P∞` with a finite relative presentation); Hruska, Theorem 5.1 (RH-1 to RH-6 for
countable groups and finite families of infinite subgroups); Osin, Theorem 1.5; Agol, Proposition
A.22 for finite members. The route for (1) ⇒ (2) is GM08, Theorem 3.25. The route for (2) ⇒ (1)
is to show that the action of `G` on the cusped space of `P∞` is cusp uniform in the sense of
Hruska, Definition 3.3 (RH-3), with truncated space the Cayley graph, and apply Hruska, Theorem 5.1
to get the graph form (RH-4). Prove, assuming (2):

- (a) distinct horoballs have distinct boundary points: vertical rays in different horoballs, at
  depths `k` and `k'`, are at distance at least `k + k'`, since a path between them returns to
  depth `0`;
- (b) the stabiliser of the boundary point of the horoball over `xP_i` is `xP_ix⁻¹`, by (a) and the
  freeness of the action on vertices;
- (c) every boundary point that is not the point of a horoball is conical, since `G` acts
  cocompactly on the Cayley graph, the complement of the open horoballs (Hruska, Theorem 5.4,
  which is Bow99's equivalence of geometrical finiteness with cusp uniformity);
- (d) the members of `P∞` are pairwise non-conjugate, so that by (b) they represent the conjugacy
  classes of maximal parabolic subgroups once each.

For (d): if `P_i = gP_jg⁻¹` for infinite members with
`i ≠ j`, the horoballs over the cosets `xP_i` and `xgP_j` are attached along sets at Hausdorff
distance at most `|g|_S`, and geodesic bigons through the two horoballs at depth `k` have width
growing with `k`, so (2) fails.

**Checks.**

- `ℤ² ∗ ℤ` with `P = (ℤ², ℤ²)`: the two horoballs over each coset of `ℤ²` give bigons of
  unbounded width, and the pair is not relatively hyperbolic (2.1 Check).
- `ℤ²` with `P = (ℤ × 0)`: the cusped space contains the horoballs over the lines `ℤ × {n}` at
  Cayley distance `1` from each other, and is not hyperbolic, so the pair is not relatively
  hyperbolic.
- Finite members: for a finite `G` and any `P`, the cusped space is a finite graph with finitely
  many orbits of rays, which is hyperbolic.

*Needs:* 2.1, 2.2, 2.3, 3.2; CoarseGeometryOfGroupsDictionary §§3.1, 3.3, 6.2;
GromovHyperbolicGroups §§1.3, 3.3.

### 3.4 The Bowditch boundary

For a relatively hyperbolic `(G, P)` define the *Bowditch boundary* `∂(G, P)` as the Gromov boundary
(CoarseGeometryOfGroupsDictionary §3.2) of the vertex set of `cuspedSpace S P∞` for a compatible
generating set `S` of `(G, P∞)`. Prove: it is compact metrisable; it does not depend on `S` up to
`G`-equivariant homeomorphism (3.2 and Dictionary §3.2 boundary extension through
GromovHyperbolicGroups §4.3; Hruska, Theorem 7.2, which is Bow99, Theorem 9.4);
the boundary of `cuspedSpace S P` is `∂(G, P)` together with one isolated point for each coset of
each finite member (Agol, proof of Proposition A.22).

**Checks.**

- For `G` hyperbolic and `P = ∅`, `∂(G, P)` is the Gromov boundary `∂G`.
- For a free product `A ∗ B` of infinite finitely generated groups relative to `(A, B)`, the
  Bowditch boundary is the end space of the Bass–Serre tree with one point for each vertex added.

*Needs:* 3.2, 3.3; CoarseGeometryOfGroupsDictionary §3.2; GromovHyperbolicGroups §§4.1, 4.3.

### Examples

Horoballs over Cayley graphs of `ℤ` and `ℤ²`; cusped spaces of free products.

### Dependencies

3.1 uses the Dictionary's hyperbolicity; 3.2 uses 1.1 and 3.1; 3.3 uses Layer 2 and 3.2; 3.4 uses
3.3 and the boundaries of the Dictionary and GromovHyperbolicGroups.

## Layer 4: Dynamics on the boundary

### 4.1 Proper actions induce convergence actions

Prove: an action of a group by isometries on a proper geodesic hyperbolic space that is properly
discontinuous induces a convergence action (CoarseGeometryOfGroupsDictionary §5.1) on its Gromov
boundary, when the boundary has at least three points (Tukia; Freden; stated in Hruska, §3.1).
GromovHyperbolicGroups §7.1 proves the cocompact case; this is the general
case, needed for the cusped space, whose action is not cocompact.

**Checks.**

- The trivial group acting on three rays glued at a point has a convergence action on the three
  boundary points (GromovHyperbolicGroups §7.1 Check); `ℤ` acting by
  translation on the horoball over its Cayley graph fixes the unique boundary point, and the
  boundary has one point.

*Needs:* CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 5.1; GromovHyperbolicGroups §§4.1, 7.1.

### 4.2 Geometrically finite actions and Yaman's theorem

Prove, for a relatively hyperbolic `(G, P)`:

- the parabolic points of `∂(G, P)` are the boundary points of the horoballs, in bijection with
  the cosets of members of `P∞`, with stabiliser of the point of `gP_i` equal to `gP_ig⁻¹`, and
  they are bounded parabolic (Dictionary §5.3); every other point is conical (Dictionary §5.2); so
  when `∂(G, P)` has at least three points the action is geometrically finite (Dictionary §5.4)
  with peripheral subgroups the conjugates of `P∞` (Hruska, Theorem 5.1, RH-3 to RH-1);
- *Yaman's theorem* (Yam04, cited as Hruska, Theorem 5.2): conversely, a geometrically finite
  convergence action of a finitely generated `G` on a compact metrisable space with at least three
  points makes `G` hyperbolic relative to representatives of the conjugacy classes of its maximal
  parabolic subgroups;
- *weakly geometrically finite actions* (Agol, Definitions A.18–A.21): `(G, P)` acts WGF on its
  cusped space (Agol, Proposition A.22), conversely a WGF action of `(G, P)` makes it relatively
  hyperbolic, and a `G`-equivariant quasi-isometry of hyperbolic `G`-spaces carries WGF actions to
  WGF actions (Agol, Lemma A.24).

**Checks.**

- `ℤ` relative to `∅` has two boundary points; relative to `(ℤ)` it has one.
- `ℤ² ∗ ℤ` relative to `(ℤ²)` is not elementary; the point of the coset `ℤ²` is bounded
  parabolic, and the limit of `tⁿ`, the attracting fixed point of the loxodromic `t` (5.1 Check),
  is conical.

*Needs:* 3.4, 4.1; CoarseGeometryOfGroupsDictionary §§5.2, 5.3, 5.4.

### Examples

Free products acting on their Bowditch boundaries; elementary pairs.

### Dependencies

4.1 uses the Dictionary's convergence actions; 4.2 uses 3.4 and 4.1.

## Layer 5: Elements, subgroups and the absolute case

### 5.1 Peripheral subgroups

Prove, for a relatively hyperbolic `(G, P)`:

- the members of `P∞` form an almost malnormal collection: `P_i ∩ gP_jg⁻¹` is finite unless `i = j`
  and `g ∈ P_i` (Osin, Proposition 2.36 and Theorem 1.4, through 3.3);
- every member of `P` is finitely generated (Osin, Theorem 1.1), so compatible generating sets
  exist (1.1);
- every member of `P` is undistorted and quasiconvex in the word metric of `G` (Hruska, Theorem 8.1
  and Corollaries 8.2 and 8.3, after Druţu–Sapir and Osin);
- there are finitely many conjugacy classes of finite-order elements that are not parabolic (Osin,
  Theorem 1.12); every infinite-order element that is not parabolic is undistorted in the relative
  Cayley graph (Osin, Theorem 1.14), and if such `g` has `gᵏ` conjugate to `gˡ` then `k = ±l`
  (Osin, Corollary 1.15);
- an infinite-order element is parabolic or loxodromic (Dictionary §5.2) for the action on
  `∂(G, P)`, and an infinite subgroup with no loxodromic element is parabolic;
- *elementary pairs*: `(G, P)` is elementary if and only if `G` is finite, or `G` is virtually
  infinite cyclic and `P∞` is empty, or `P∞ = (G)`. Route: if `P∞` is empty, `G` is hyperbolic (3.3)
  and `∂(G, P) = ∂G` has at most two points exactly when `G` is finite or virtually `ℤ`
  (GromovHyperbolicGroups §§4.4, 7.2); if `P∞ = (G)` the cusped space is a
  horoball with one boundary point (3.1); otherwise a member `P_i ≠ G` of infinite index has
  infinitely many cosets and so infinitely many parabolic points (4.2), and a proper infinite member
  of finite index contradicts almost malnormality (the first item).

**Checks.**

- In `ℤ² ∗ ℤ` relative to `(ℤ²)`, `t` and `(1, 0)t` are loxodromic and `(1, 0)` is parabolic.
- `ℤ²` is not hyperbolic relative to `(ℤ × 0)`: the member would be almost malnormal, while
  `(ℤ × 0) ∩ g(ℤ × 0)g⁻¹ = ℤ × 0` for `g = (0, 1) ∉ ℤ × 0` (compare the 3.3 Check).

*Needs:* 1.1, 1.2, 3.1, 3.3, 4.2; CoarseGeometryOfGroupsDictionary §5.2; GromovHyperbolicGroups
§§4.4, 7.2.

### 5.2 The absolute case

Prove:

- *Bowditch–Osin* (AGM16, Theorem 2.6): for a hyperbolic group `G` and a finite family `P`, `(G, P)`
  is relatively hyperbolic if and only if every member is quasiconvex
  (CoarseGeometryOfGroupsDictionary §4.2) and the members form an almost malnormal collection
  (GromovHyperbolicGroups §9.1). The forward direction is 5.1; the converse is
  Bow12, Theorem 7.11;
- a relatively hyperbolic `(G, P)` with every member hyperbolic has `G` hyperbolic (Osin,
  Corollary 2.41);

**Checks.**

- `F(a, b)` relative to `(⟨a⟩, ⟨[a, b]⟩)` is relatively hyperbolic: both are maximal cyclic, hence
  quasiconvex and malnormal (`[a, b]` is not a proper power), and `⟨a⟩ ∩ g⟨[a, b]⟩g⁻¹ = 1` for
  every `g`, since `aᵏ` has image `(k, 0)` in the abelianisation and every conjugate of `[a, b]ˡ`
  has image `0`.
- `F(a, b)` relative to `(⟨a²⟩)` is not: `⟨a²⟩ ∩ a⟨a²⟩a⁻¹ = ⟨a²⟩` with `a ∉ ⟨a²⟩`.

*Needs:* 5.1; CoarseGeometryOfGroupsDictionary §§4.1, 4.2; GromovHyperbolicGroups §§8.1, 9.1.

### Examples

Free groups relative to malnormal cyclic families; free products.

### Dependencies

5.1 uses 1.2, 3.3 and 4.2; 5.2 uses 5.1 and GromovHyperbolicGroups.

## Layer 6: Relative quasiconvexity

### 6.1 Definitions

Define, for a relatively hyperbolic `(G, P)`:

- `IsRelQuasiconvexWith S P H λ` (Osin, Definition 4.9; AGM16, Definition 7.3): every vertex of
  every geodesic of the relative Cayley graph (2.3) between points of `H` is within `S`-distance
  `λ` of `H`; `IsRelQuasiconvex P H`, for some finite generating set and constant;
- the cusped-space form (AGM09, Definition 3.11; Agol, Definition A.9): `H` with a peripheral
  structure `D` whose members are conjugate into members of `P` is relatively quasiconvex if the
  induced `H`-equivariant map of cusped spaces has quasiconvex image;
- Hruska's QC-1 to QC-5 (Hruska, Definitions 6.2, 6.5, 6.6, 6.9 and 6.10).

Prove: Osin's form does not depend on `S` (Osin, Proposition 4.10); Hruska's five forms and Osin's
are equivalent (Hruska, Propositions 7.1, 7.6, 7.7 and 7.10), and so is the cusped-space form
(MMP10, Appendix A).

**Checks.**

- For `G` relative to `(G)` every subgroup is relatively quasiconvex: the relative Cayley graph
  has diameter `1` (HW09, after Theorem 1.1).
- For `P = ∅`, relative quasiconvexity is quasiconvexity (Dictionary §4.2), the relative Cayley
  graph being the Cayley graph.

*Needs:* 2.3, 3.2, 3.3, 4.2; CoarseGeometryOfGroupsDictionary §4.2.

### 6.2 Structure of relatively quasiconvex subgroups

Prove, for a relatively hyperbolic `(G, P)` and relatively quasiconvex `H`:

- `H` is relatively hyperbolic relative to representatives of the `H`-conjugacy classes of its
  infinite intersections with conjugates of members of `P` (Hruska, Theorem 9.1; AGM16, Theorem 7.6
  and Remark 7.7); every relatively quasiconvex subgroup is finitely generated if and only if
  every member of `P` is slender (Hruska, Corollary 9.2);
- a relatively quasiconvex subgroup of `H` for this structure is relatively quasiconvex in `G`
  (Hruska, Corollary 9.3); intersections of relatively quasiconvex subgroups are relatively
  quasiconvex (Hruska, Corollary 9.5);
- finite subgroups, finite-index subgroups, members of `P` and their subgroups are relatively
  quasiconvex; undistorted finitely generated subgroups are relatively quasiconvex (Hruska,
  Theorem 1.5);
- strongly relatively quasiconvex subgroups (Osin, Definition 4.11; Hruska, Definition 9.6) are
  hyperbolic and undistorted (Osin, Theorems 1.9–1.10; Hruska, Theorems 9.7–9.9).

**Checks.**

- In `ℤ² ∗ ℤ` relative to `(ℤ²)`, the subgroup `⟨(1, 0), t⟩ ≅ ℤ ∗ ℤ` is relatively quasiconvex,
  with induced structure `(⟨(1, 0)⟩)`.

*Needs:* 2.1, 5.1, 6.1.

### 6.3 Full quasiconvexity and the hyperbolic case

Define `IsFullyRelQuasiconvex P H` (MMP10, Definition 1.6; AGM16, Definition 7.8; Agol, Definition
A.26): `H` is relatively quasiconvex and each `H ∩ gP_ig⁻¹` is finite or of finite index in
`gP_ig⁻¹`. Prove:

- in a hyperbolic `G`, a quasiconvex subgroup is relatively quasiconvex for every relatively
  hyperbolic structure (AGM16, Proposition 7.5, from Hruska, Theorem 1.5);
- for `H` quasiconvex in hyperbolic `G`, with malnormal core `D` and induced peripheral structure
  `P` (GromovHyperbolicGroups §9.4), `(H, D)` and `(G, P)` are relatively
  hyperbolic and `H` is relatively quasiconvex in `(G, P)` (Agol, Proposition A.10, citing
  AGM09, Proposition 3.12 for torsion-free `G` and MP12, Corollary 1.9 for the general case), and
  `H` is fully relatively quasiconvex (AGM16, §10.1, item (2); GM18, Lemma 6.4(3)). Route
  for the general case: prove MP12, Theorem 1.1 (for relatively hyperbolic structures `(G, H_1)` and
  `(G, H_2)` with `H_1 ⊆ H_2` finite, a subgroup relatively quasiconvex for `H_1` is so for `H_2`,
  and conversely when its intersections with conjugates of members of `H_2 ∖ H_1` are relatively
  quasiconvex for `H_1`) and MP12, Corollary 1.9 (for quasiconvex `Q` in hyperbolic `G`, a finite
  family `H` with `(G, H)` relatively hyperbolic, `Q` relatively quasiconvex, each `Q ∩ H` of finite
  index in `H`, and every maximal infinite intersection of essentially distinct conjugates of `Q`
  conjugate into a member as a finite-index subgroup). By MP12, Remark 1.10, statements (1), (3) and
  (4) follow from the construction through finite height (GromovHyperbolicGroups §9.2) and finite
  index in commensurators (GromovHyperbolicGroups §8.3), and (2) from Theorem 1.1 applied to
  `∅ ⊆ H`. Then `(H, D)` is relatively hyperbolic by 6.2 (Hruska, Theorem 9.1).

**Checks.**

- AGM09, Example 3.10: for `H = ⟨a², ba³b⁻¹⟩ ≤ F(a, b)`, `D = (⟨a²⟩, ⟨ba³b⁻¹⟩)` and `P = (⟨a⟩)`;
  `H ∩ ⟨a⟩ = ⟨a²⟩` has finite index in `⟨a⟩` and `H ∩ b⟨a⟩b⁻¹ ⊇ ⟨ba³b⁻¹⟩` does too, as full
  quasiconvexity requires.
- `ℤ ≅ ⟨(1, 0)⟩` in `ℤ²` relative to `(ℤ²)` is relatively quasiconvex but not fully: it is
  infinite of infinite index in the peripheral subgroup.

*Needs:* 5.2, 6.1, 6.2; GromovHyperbolicGroups §§8.1, 8.3, 9.2, 9.4.

### 6.4 Distortion of relatively quasiconvex subgroups

For finitely generated `H ≤ G` with finite generating sets `T` and `S`, the *distortion* of `H` in
`G` is `Δ(n) = max {|h|_T : h ∈ H, |h|_S ≤ n}`, compared up to the equivalence `f ≼ g` iff
`f(n) ≤ C g(Cn + C) + Cn + C` for some `C` (Hruska, Definitions 10.1 and 10.2); its class does
not depend on `S` and `T`, and `H` is *undistorted* when `Δ(n) ≃ n`. The *superadditive closure*
of `f : ℕ → ℕ` is `f̄(n) = max {f(n_1) + ⋯ + f(n_r) : r ≥ 1, n_1 + ⋯ + n_r = n}`, the least
superadditive function above `f` (Hruska, Definition 10.3).

Prove Hruska, Theorem 10.5: let `(G, P)` be relatively hyperbolic and `H` a finitely generated
relatively quasiconvex subgroup, with induced peripheral structure `O` (6.2, its finitely many
infinite intersections `O = H ∩ gP_ig⁻¹` up to `H`-conjugacy, each finitely generated by 5.1
applied to `(H, O)`). Let `δ_O` be the distortion of `O` in `gP_ig⁻¹` and
`f(n) = max_{O ∈ O} δ_O(n)`, with `f = 0` when `O` is empty. Then `f ≼ Δ ≼ f̄`, where `Δ` is the
distortion of `H` in `G`. Route: Hruska's proof, through his Lemma 10.4 (`H` and a peripheral
coset near `H` have coarse intersection near a translate of a member of `O`), cutting a geodesic of
the Cayley graph of `G` between points of `H` into pieces near `H` and pieces deep in peripheral
cosets, and replacing each deep piece by a path in the corresponding member of `O`. Consequences:

- if every member of `O` is undistorted in its peripheral subgroup, in particular if `H` is fully
  relatively quasiconvex (6.3) or the members of `P` are virtually abelian, then `H` is
  undistorted in `G` (Hruska, Corollary 1.6 for the Kleinian case);
- if `O` is empty (`H` strongly relatively quasiconvex), `H` is undistorted, recovering the
  undistortedness item of 6.2.

**Checks.**

- For `P = ∅`, `O` is empty and the theorem is Short's theorem that quasiconvex subgroups of
  hyperbolic groups are undistorted (CoarseGeometryOfGroupsDictionary §4.2).
- `ℤ ≅ ⟨(1, 0)⟩` in `ℤ²` relative to `(ℤ²)` is relatively quasiconvex and not full (6.3 Check),
  and is undistorted, as `f(n) ≃ n` predicts.

*Needs:* 2.3, 5.1, 6.2, 6.3; CoarseGeometryOfGroupsDictionary §4.2.

### Examples

Subgroups of free products; malnormal cores in free groups.

### Dependencies

6.1 uses 2.3 and Layer 3; 6.2 uses 5.1 and 6.1; 6.3 uses 5.2, 6.2 and GromovHyperbolicGroups §9.4;
6.4 uses 2.3, 5.1, 6.2 and 6.3.

## Layer 7: Packing and height

### 7.1 Relative height and width

Define (HW09, §1.3 and Definition 8.1): the *relative height* `relHeight P H` of `H` is `n − 1` for
the least `n` such that for any `n` distinct cosets `g_1H, …, g_nH`, `⋂ g_iHg_i⁻¹` is elliptic or
parabolic (1.1), that is, the largest number of distinct cosets whose conjugates meet in a subgroup
that is neither, and `0` if there is none; the *relative width* likewise with pairwise
intersections; `H` is *relatively malnormal* if `H ∩ gHg⁻¹` is elliptic or
parabolic for `g ∉ H` (HW09, Definition 9.1). Prove: relatively quasiconvex subgroups have finite
relative height (HW09, Theorem 1.4); an infinite relatively quasiconvex subgroup that is not
parabolic has finite index in its commensurator (HW09, Theorem 1.6); for `P = ∅` the relative height
equals the height of GromovHyperbolicGroups §9.1, since elliptic means finite.

**Checks.**

- A peripheral subgroup has relative height `0`, and so does every finite subgroup.

*Needs:* 1.1, 6.2; GromovHyperbolicGroups §9.1.

### 7.2 Bounded packing

Using the bounded packing of CATZeroCubeComplexes (Conventions), prove HW09, Theorem 1.1 (also
HW14, Theorem 3.27): if `H` is relatively quasiconvex and each `H ∩ gP_ig⁻¹` has bounded packing
in `gP_ig⁻¹`, then `H` has bounded packing in `G`; and the second half of HW09, Theorem 1.4: under
the same hypothesis `H` has finite relative width. The route is HW09, Proposition 1.3 (pairwise
close relatively quasiconvex sets have a common nearby point or a common nearby peripheral coset).

**Checks.**

- The peripheral hypothesis is needed: every subgroup of `G` is relatively quasiconvex for `(G)`
  (6.1 Check), and the fundamental group of the graph manifold of Rubinstein–Wang contains a
  finitely generated surface subgroup without bounded packing (HW09, Example 2.19).
- With virtually nilpotent peripheral subgroups the hypothesis always holds, since every subgroup
  of a virtually nilpotent group has bounded packing (HW09, Theorem 2.12, in
  CATZeroCubeComplexes).

*Needs:* 6.2, 7.1; CATZeroCubeComplexes §8.3.

### 7.3 Separability and relative malnormality

Prove HW09, Theorem 9.3: a separable relatively quasiconvex subgroup `H` is relatively malnormal
in some finite-index `K ≤ G` containing `H`. Route: HW09, Corollary 8.7 (finitely many double
cosets `Hg_iH` with `H ∩ g_iHg_i⁻¹` neither elliptic nor parabolic) and separability to exclude the
`g_i` from `K`.

**Checks.**

- For `P = ∅` and `H = ⟨a⟩ ≤ F(a, b)`, `H` is malnormal and `K = G`.

*Needs:* 7.1; ResidualFinitenessAndSubgroupSeparability §1.2.

### 7.4 Hulls and multiplicity

For a relatively hyperbolic `(G, P)`, a fully relatively quasiconvex `(H, D)`, and `Γ` the cusped
space with free action (3.2), define `R`-hulls (Agol, Definition A.27), the spaces `S_n` and the
multiplicity of `Z → Y` (Agol, Definitions A.28 and A.29). Prove Agol, Lemma A.30 and Theorem
A.31: for `R` larger than a constant `D(δ)`, the height of `H` equals the multiplicity; and
Corollary A.33 (GMRS): quasiconvex subgroups of hyperbolic groups have finite height.

**Checks.**

- For `G` hyperbolic, `P = ∅` and `H` finite, the multiplicity is `0`, as is the height.

*Needs:* 3.2, 4.2, 6.3; GromovHyperbolicGroups §9.1; Tau Ceti
`TauCeti.GraphOfGroups.π₁` for fundamental groups of graphs.

### Examples

Cyclic subgroups of free groups; `BS(1, 2)` for packing.

### Dependencies

7.1 uses 6.2; 7.2 uses 7.1 and CATZeroCubeComplexes; 7.3 uses 7.1 and separability; 7.4 uses 6.3.

## Layer 8: The Dehn filling theorem

### 8.1 The theorem

Prove (Osin07, Theorem 1.1; GM08, Theorem 7.2 for torsion-free `G`; DGO17; AGM16, Theorem 7.2;
Agol, Theorem A.15): for a relatively hyperbolic `(G, P)` and a finite `F ⊆ G`, all sufficiently
long fillings `φ : G → G(N)` satisfy

1. `ker φ ∩ P_i = N_i` for every `i`;
2. `(G(N), (φ(P_i))_i)` is relatively hyperbolic;
3. `φ` is injective on `F`.

Osin07 and the equivalences of 3.3 concern `P∞`. Reduction for finite members: apply Osin07 to
`(G, P∞)` with `F` enlarged by the elements of the finite members, and take `B` to contain also
every nontrivial element of every finite member, so that long fillings have `N_i = 1` for finite
`P_i`; then `K(N)` is the filling kernel of `(G, P∞)`, (3) makes `φ` injective on each finite `P_i`,
which is (1) for it, and the images of the finite members are finite, which 2.1 allows. Prove
Osin07, Corollary 1.2: if moreover every `P_i/N_i` is hyperbolic, `G(N)` is hyperbolic; in
particular when every `N_i` has finite index in `P_i`.

**Checks.**

- The length hypothesis is needed: for `F(a, b)` relative to `(⟨a⟩, ⟨[a, b]⟩)` (5.2 Check), the
  filling with `N = (⟨a⟩, ⟨[a, b]²⟩)` violates (1) (1.3 Check).
- For a free product `A ∗ B` of finitely generated groups relative to `(A, B)`,
  `G(N) = A/N_1 ∗ B/N_2`, and (1) and (2) hold for every filling (2.1).

*Needs:* 1.3, 3.3, 5.1, 5.2; GromovHyperbolicGroups §5.1.

### 8.2 Uniform hyperbolicity of quotient cusped spaces

Prove: for all sufficiently long fillings, the quotient of the cusped space `Γ` by `K = ker φ`
is `δ'`-hyperbolic with `δ'` independent of the filling, and equals the cusped space of
`(G(N), φ(P))` after deleting the loops coming from horizontal edges between points of one
`K`-orbit. AGM09, Proposition 2.3 proves this for torsion-free `G`, and Agol, Theorem A.36(1) for
hyperbolic `G` with the induced structure of a quasiconvex subgroup. Route in general, the proof
of AGM09, Proposition 2.3 with Osin07 in place of GM08: the relative Dehn function of `G` is
linear with some constant `C` (3.3); for sufficiently long fillings that of `G(N)` is linear with
constant `3C` (Osin07, Lemma 5.3); the coned-off Cayley complex of `G(N)` then has a linear
isoperimetric function with constant `3(M + 1)C + 1`, `M` the longest relator (AGM09, Lemma 2.2);
the cusped space then has a linear isoperimetric function with constant depending only on that
(GM08, Theorem 3.24); and a linear isoperimetric function with bounded relator length bounds the
hyperbolicity constant (BH III.H.2.9, through GromovHyperbolicGroups §5.2).

**Checks.**

- For `P = (G)` and `N = G`, the quotient of the horoball over `G` is a ray with loops.

*Needs:* 1.2, 3.2, 3.3, 8.1; GromovHyperbolicGroups §5.2.

### Examples

Fillings of free products; fillings of free groups relative to malnormal cyclic families.

### Dependencies

8.1 uses 1.3, 3.3 and Layer 5; 8.2 uses 3.2 and 8.1.

## Layer 9: Quasiconvex Dehn filling

### 9.1 The induced map on cusped spaces

For `(H, D)` relatively quasiconvex in `(G, P)`, construct the `H`-equivariant Lipschitz map
`ι̌` from the cusped space of `(H, D)` to that of `(G, P)` with quasiconvex image (AGM09, Lemma
3.1), and the induced filling of `H` (1.3) for the structure `D` of 6.2, whose kernels `K_j` do not
depend on the conjugating elements (by 5.1).

**Checks.**

- For `H = G` and `P` without finite members, with `D = P`, `ι̌` is the identity and the induced
  filling is the filling.

*Needs:* 1.3, 3.2, 5.1, 6.1, 6.2.

### 9.2 Quasiconvexity and injectivity after filling

Prove (AGM16, Theorem 7.11(1) and (2), the general statement, from AGM09, Propositions 4.3 and
4.4 for torsion-free `G` with MMP10, Appendix B for torsion): for `H` fully relatively quasiconvex
and all sufficiently long `H`-fillings `φ`, `φ(H)` is fully relatively quasiconvex in
`(G(N), φ(P))`, with quasiconvexity constant of the image of `q ∘ ι̌` in the quotient cusped space
of 8.2 independent of the filling (the form AGM09, Proposition 4.3 proves), and `ker φ ∩ H` is the
kernel of the induced filling of `H`, the normal closure in `H` of the `gN_ig⁻¹` with `gP_ig⁻¹ ∩ H`
infinite. For hyperbolic `G` with the induced structures of 6.3 this is Agol, Theorem A.36(2) and
(3).

**Checks.**

- For `H` finite, every filling is an `H`-filling, and the statement says `φ` is injective on `H`,
  which is 8.1(3).

*Needs:* 6.3, 8.2, 9.1; GromovHyperbolicGroups §2.3.

### 9.3 Separation after filling

Prove (AGM16, Theorem 7.11(3), the general statement, from AGM09, Proposition 4.5 with MMP10,
Appendix B; Agol, Theorem A.36(4) and (5) for hyperbolic `G`): for `H` fully relatively
quasiconvex and finite `F ⊆ G`, all sufficiently long `H`-fillings satisfy
`φ(F) ∩ φ(H) = φ(F ∩ H)`; in particular `φ(g) ∉ φ(H)` for a given `g ∉ H`. Prove Agol, Proposition
A.37 (images of large hulls are hulls) and Lemma A.38 (for `k ∈ ker φ ∖ H`, `kZ̃_R ∩ Z̃_R = ∅`) for
fully relatively quasiconvex `H`, with 8.2 and 9.2 in place of Theorem A.36(1)–(2); AGM16, before
Theorem 7.12, notes that this part of Agol's appendix uses only full quasiconvexity.

**Checks.**

- The `H`-filling hypothesis is needed: for `H = ⟨a²⟩ ≤ F(a, b)` relative to `(⟨a⟩)` and
  `N = ⟨a³ᵐ⟩` with `m` odd (not an `H`-filling, 1.3 Check), `a³ᵐ ∈ ker φ`, and then
  `φ(a) = φ(a^(1 − 3m)) ∈ φ(H)`, since `1 − 3m` is even.

*Needs:* 7.4, 9.2.

### Examples

Fillings of free groups relative to the induced structure of a quasiconvex subgroup.

### Dependencies

9.1 uses Layer 6; 9.2 uses 6.3, 8.2 and 9.1; 9.3 uses 7.4 and 9.2.

## Layer 10: Height reduction and separability

### 10.1 Height does not increase

Prove (AGM16, Theorem 7.12, which takes it from the discussion before Corollary A.46 of Ago13 in
the published numbering; Agol, Corollary A.39): for `(G, P)` relatively hyperbolic and `H` fully
relatively quasiconvex, for all sufficiently long `H`-fillings the height of `φ(H)` in `G(N)` is at
most that of `H` in `G`.

**Checks.**

- For `H = G` the height is `1` if `G` is infinite and stays at most `1`.

*Needs:* 7.4, 9.3.

### 10.2 Height decreases

Prove Agol, Theorem A.40: for `G` hyperbolic, `H` infinite and quasiconvex (so of height at least
`1`) and `P` the induced peripheral structure (6.3), sufficiently long `H`-fillings with every `N_i`
of finite index in `P_i` lower the height of `H` strictly; and Agol, Theorem A.16: for such
fillings and `H` of height `k ≥ 1`, `φ(H)` is quasiconvex of height less than `k` in the hyperbolic
group `G(N)` (8.1 for hyperbolicity, 9.2 for quasiconvexity). Agol states Theorem A.40, and AGM16
its Theorem 10.3, which cites it as Agol's Theorem A.47, without the hypothesis that `H` is
infinite, which Theorem A.16 has as `k ≥ 1`.

**Checks.**

- `H` infinite is needed: for finite `H` the malnormal core and the induced structure are empty,
  the only filling is the identity, and the height stays `0`.
- The finite-index hypothesis matters: the identity filling preserves height.
- For `H` almost malnormal and infinite, height `1` drops to `0`: `φ(H)` is finite.

*Needs:* 6.3, 8.1, 9.2, 10.1.

### 10.3 Quasiconvex subgroups are separable if hyperbolic groups are residually finite

Prove AGM09, Theorem 0.1: if every hyperbolic group is residually finite, then every quasiconvex
subgroup of every hyperbolic group is separable. Route (AGM09, §4.5 and the proof of Theorem 0.1):
induction on height through 10.2 and 9.3, reducing to the torsion-free case by passing to a
finite-index torsion-free subgroup, which exists since `G` is residually finite with finitely many
conjugacy classes of finite subgroups (GromovHyperbolicGroups §5.5).

**Checks.**

- For finite `H`, separability is residual finiteness of `G`
  (ResidualFinitenessAndSubgroupSeparability §1.3).

*Needs:* 9.3, 10.2; GromovHyperbolicGroups §5.5;
ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3.

### Examples

Quasiconvex subgroups of free groups and their height.

### Dependencies

10.1 uses 7.4 and 9.3; 10.2 uses 6.3, 8.1, 9.2 and 10.1; 10.3 uses 9.3 and 10.2.

## Layer 11: Separation of relatively quasiconvex subgroups

### 11.1 Combination of relatively quasiconvex subgroups

Prove the combination theorem of Martínez-Pedroza (MP09, Theorem 1.1, restated as MMP10, Theorem
3.9; MMP10, Corollary 3.10): for `Q` relatively quasiconvex and `P` a maximal parabolic subgroup (a
conjugate of an infinite member), there is `C` such that every `R ≤ P` with `P ∩ Q ≤ R` and
`|g|_S > C` for all `g ∈ R ∖ Q` gives a relatively quasiconvex `H = ⟨Q ∪ R⟩`, the natural map
`Q ∗_{Q ∩ R} R → H` is an isomorphism, and every parabolic subgroup of `H` is conjugate in `H`
into `Q` or `R`.

**Checks.**

- For `G = ℤ² ∗ ℤ` relative to `(ℤ²)`, `Q = ⟨t⟩`, `P = ℤ²` and `R = ⟨(n, 0)⟩` with `n` large,
  `P ∩ Q = 1` and `⟨Q, R⟩ = Q ∗ R`.

*Needs:* 6.2.

### 11.2 Fully quasiconvex overgroups

Prove MMP10, Theorem 1.7: if the members of `P` are slender and LERF, every relatively quasiconvex
`Q` and `g ∉ Q` admit a fully relatively quasiconvex `H ≥ Q` with `g ∉ H`.

**Checks.**

- The LERF hypothesis is used to separate `g` inside a peripheral subgroup; for `P = ∅` the
  theorem is trivial with `H = Q`.

*Needs:* 6.3, 11.1; ResidualFinitenessAndSubgroupSeparability §1.5.

### 11.3 Separation by hyperbolic quotients

Prove MMP10, Theorem 1.9: for torsion-free `G` relatively hyperbolic with slender LERF peripheral
subgroups, every relatively quasiconvex `Q` and `g ∉ Q` admit a fully relatively quasiconvex
`H ≥ Q` and a surjection `π` onto a hyperbolic group with `π(H)` quasiconvex and `π(g) ∉ π(H)`.
Prove MMP10, Theorem 1.2 with Remark 1.10 and Appendix B (no torsion-freeness): if every hyperbolic
group is residually finite, every relatively quasiconvex subgroup of such a `G` is separable.

**Checks.**

- For `P = ∅` and `G` hyperbolic, Theorem 1.2 is AGM09, Theorem 0.1 (10.3).

*Needs:* 8.1, 9.3, 10.3, 11.2.

### Examples

Geometrically finite subgroups of free products of free abelian groups.

### Dependencies

11.1 uses 6.2; 11.2 uses 6.3 and 11.1; 11.3 uses Layers 8–10 and 11.2.

## Layer 12: Relative cubulation

### 12.1 Relative cocompactness

Use the wallspaces, `H`-walls and Sageev's dual cube complex of CATZeroCubeComplexes. For a
wallspace `(G, V)` with dual cube complex `C(V)`, a *hemiwallspace* is a set `U` of halfspaces
containing at least one halfspace of each wall (HW14, Definition 3.18). Its dual `C(U)` has as
`0`-cubes the sets of pairwise intersecting halfspaces of `U` containing exactly one halfspace of
each wall, with cubes added as in Sageev's construction (HW14, Construction 3.21). Prove: `C(U)`
is isomorphic to the cube complex dual to the wallspace `Ü` of the walls both of whose halfspaces
lie in `U`, a wall with only one halfspace in `U` contributing no hyperplane (HW14, Remark 3.22 and
Lemma 3.23); and `C(U)` is a convex subcomplex of `C(V)` (HW14, Lemma 3.24). For `Y ⊆ G`, `U*(Y)` is
the hemiwallspace of the halfspaces `U` with `U ∩ N_r(Y)` of infinite diameter for some `r`
(HW14, Definition 7.4), and `C*(Y) = C(U*(Y))`. The *peripheral subcomplexes* of the dual cube
complex are the `C*(gP_i)` for the peripheral cosets `gP_i`; `C*(gP_i) = g C*(P_i)`, and
`C*(P_i)` is `P_i`-invariant.

Prove the close-cosets lemmas (HW09, Theorem 8.9 and Proposition 7.8, restated as HW14, Theorem
7.7 and Proposition 7.8), from HW09, Proposition 1.3 (7.2): for finitely many `κ`-relatively
quasiconvex subgroups and every `D` there are `R` and `M` such that, for a family of pairwise
`D`-close left cosets of them whose `M`-neighbourhoods have empty intersection, there is a unique
peripheral coset `bP_i` whose `R`-neighbourhood meets the `R`-neighbourhood of each coset of the
family in an unbounded set; and for all `M` and `κ` there is `M₁` such that a family of
`κ`-relatively quasiconvex subsets each at distance less than `M` from two distinct peripheral
cosets has a point within `M₁` of all of them and of the first coset.

Define relative cocompactness (HW14, Definition 1.2): `G` acts on a cube complex `C` cocompactly
relative to `P` if there are a compact `K ⊆ C` and `P_i`-invariant subcomplexes `C_i` with
`C = GK ∪ ⋃ GC_i` and `gC_i ∩ g′C_j ⊆ GK` unless `gP_i = g′P_j`. Prove HW14, Theorem 7.10 (1)
(Theorem 1.1): for `(G, P)` relatively hyperbolic and finitely generated relatively quasiconvex
`H_1, …, H_r` with chosen `H_i`-walls, the dual cube complex `X` satisfies
`X = GK ∪ ⋃ g C*(P_i)` for a compact `K`, with `g C*(P_i) ∩ g′ C*(P_j) ⊆ GK` unless
`gP_i = g′P_j`; so `G` acts on `X` cocompactly relative to `P` with `C_i = C*(P_i)`. Route (HW14,
proof of Theorem 7.10): walls map finite-to-one to cosets of the wall stabilisers, and transverse
walls give close cosets (HW14, Lemma 2.8); a maximal family of pairwise transverse walls either has
cosets with a common point within a uniform distance of all of them, giving finitely many orbits
of such cubes, or, by the first close-cosets lemma, a unique peripheral coset `gP_i` whose
neighbourhood meets every coset of the family in an unbounded set, so that the cube lies in
`g C*(P_i)`; the isolation clause is the second close-cosets lemma with HW14, Lemma 7.9; and HW14,
Proposition 7.6 assembles the two. With CATZeroCubeComplexes' finite dimension theorem for wall
stabilisers of bounded packing (HW14, Theorem 3.30 and Corollary 3.31), `X` is finite-dimensional
when each `H_i ∩ gP_jg⁻¹` has bounded packing in `gP_jg⁻¹` (7.2).

*Needs:* 6.2, 7.2; CATZeroCubeComplexes §§6.1, 6.2, 8.1, 8.3, 9.1.

**Checks.**

- For `P = ∅` the theorem is Sageev's cocompactness for quasiconvex walls, in CATZeroCubeComplexes.
- For `G = ℤ²` relative to `(ℤ²)` and walls whose halfspaces are all unbounded, `U*(P)` contains
  every halfspace, so `C*(P)` is the whole dual cube complex and the theorem holds with `K`
  empty.

### 12.2 Properness, the convex core property and truncation

Prove HW14, Corollary 8.4: if each `P_i` acts metrically properly on its peripheral subcomplex
`C*(P_i)` (12.1; HW14's `C(Y_i)` with `Y_i = P_i`), `G` acts metrically properly on the dual cube
complex, and linear separation is inherited likewise.
Define the *convex core property* (HW14, Definition 9.1): every compact subset lies in a closed
convex `G`-cocompact subset. Prove:

- HW14, Example 9.2: a virtually `ℤⁿ` group acting properly by semisimple isometries on a proper
  CAT(0) space has the convex core property, using closed neighbourhoods of an invariant flat
  (CATZeroSpacesPartII §§10.3, 11.1);
- HW14, Theorem 9.3: for a finitely generated `G` acting properly on a complete CAT(0) space `C`
  with a locally finite family of translates of closed convex `C_i`, `C = GK ∪ ⋃ GC_i` for a
  compact `K`, and `g_iC_i ∩ g_jC_j ⊆ GK` unless `C_i = C_j` and `g_j⁻¹g_i ∈ Stab(C_i)`, the action
  has the convex core property when each `Stab(C_i)` on `C_i` has it;
- HW14, Corollary 9.4: the convex core property passes from the peripheral subcomplexes
  `C*(P_i)` to the dual cube complex of a wallspace with an isolated collection of peripheries;
- HW14, Corollary 9.5 (Theorem 1.3): if the members of `P` are virtually abelian and `G` acts
  properly on the cube complex dual to walls of quasi-isometrically embedded subgroups, then `G`
  acts properly and cocompactly on a CAT(0) space. Route: 12.1 with Corollary 9.4 and Example 9.2,
  the cube complex carrying its CAT(0) metric (CATZeroSpacesPartII §9.4).

**Checks.**

- For `ℤ²` relative to `(ℤ²)` with the walls of the coordinate subgroups, cutting `ℤ²` along the
  lines `x = k + ½` and `y = k + ½`, the dual cube complex is the square tiling of the plane, on
  which `ℤ²` acts properly and cocompactly.
- HW14, before Definition 9.1: the diagonal `ℤ` acting on the square tiling has no cocompact convex
  subcomplex, but the diagonal line is a cocompact subset convex for the CAT(0) metric, as the
  convex core property allows.

*Needs:* 12.1; CATZeroCubeComplexes §8.2; CATZeroSpacesPartII §§9.4, 10.3, 11.1.

### 12.3 The relative boundary criterion

For `U ⊆ G` write `ΛU ⊆ ∂(G, P)` for its accumulation points in the compactification of the
cusped space (3.4), `U` sitting at depth `0`. Prove:

- Bergeron–Wise, Lemmas 6.4 and 6.5, with the relative cocompactness of 12.1 in place of their
  Proposition 6.2: for quasi-isometrically embedded `H_1, …, H_k` with walls, `G` acts properly on
  the dual cube complex if each maximal parabolic subgroup `gP_ig⁻¹` acts properly on its
  peripheral subcomplex `g C*(P_i)` (12.1) and every loxodromic element is cut by a translate of
  a wall (axis separation, in the sense of CATZeroCubeComplexes' properness criterion, HW14,
  Theorem 5.5);
- the thick part: the quotient by `G` of the space of distinct triples of `∂(G, P)` is the union of
  a compact set and finitely many quotients of cusp neighbourhoods (BW, §6, from geometric
  finiteness, 4.2), and BW, Lemma 6.6: distinct non-parabolic points `u, v` in one component of
  `∂(G, P)` have `w` with `(u, v, w)` in the thick part;
- Bowditch's relative accessibility (Bow12, cited by BW as Bow99b, Propositions 10.1 and 10.2):
  `G` splits as a finite graph of groups with finite edge groups whose vertex groups do not split
  over finite subgroups relative to the peripheral subgroups, and the limit set of each infinite
  vertex group is a component of `∂(G, P)` (Bow12, §10, after Proposition 10.3; BW, §6.2);
- *the criterion*, in the wall form of CATZeroCubeComplexes' Bergeron–Wise theorem: suppose that
  for every pair of distinct points `u, v ∈ ∂(G, P)` there are a quasi-isometrically embedded `H`
  and an `H`-wall `{U, V}` with `u ∈ ΛU ∖ ΛV` and `v ∈ ΛV ∖ ΛU`, and that each maximal parabolic
  subgroup acts properly on the cube complex dual to its intersections with finitely many such
  walls. Then finitely many such walls give a proper action of `G` on the dual cube complex. Route:
  BW, §6.2 with this hypothesis in place of theirs. The open sets `∂(G, P) ∖ ΛV` and
  `∂(G, P) ∖ ΛU` replace BW's components of `∂G ∖ ∂H`, whose passage to walls BW do not justify
  (the reason CATZeroCubeComplexes states the absolute theorem in wall form); finitely many walls
  cover the thick part; loxodromic elements with fixed points in one component are cut by Lemma
  6.6, those with fixed points in different components by the edges of the accessibility splitting;
  and the first item concludes.

**Checks.**

- For `P = ∅` the criterion is the properness part of CATZeroCubeComplexes' Bergeron–Wise theorem
  in wall form.
- For `ℤ²` relative to `(ℤ²)`, `∂(G, P)` is one point, so the separation hypothesis is vacuous and
  the criterion reduces to the peripheral hypothesis, which the coordinate walls of the 12.2 Check
  meet.

*Needs:* 3.4, 4.2, 5.1, 6.2, 12.1; CATZeroCubeComplexes §§8.1, 8.2, 9.3.

### 12.4 Relatively geometric actions

Define (Einstein–Groves, Definition 2.1): an action of `(G, P)` on a CAT(0) cube complex is
*relatively geometric* if it is cocompact, each member of `P` acts elliptically, and each cell
stabiliser is finite or conjugate to a finite-index subgroup of a member of `P`. Prove:

- Charney–Crisp, Theorem 5.1: a finitely generated group acting cocompactly, isometrically and with
  discrete orbits on a length space has finitely many conjugacy classes of maximal isotropy
  subgroups, and its coned-off Cayley graph relative to representatives of them is quasi-isometric
  to the space. Route: their proof, a compactness argument for finiteness and a Švarc–Milnor
  argument with the isotropy subgroups coned off;
- Einstein–Groves, Proposition 2.2: for a relatively geometric action of a relatively hyperbolic
  `(G, P)` on a CAT(0) cube complex `X`, `X` is quasi-isometric to the coned-off Cayley graph of
  `(G, P)`, hence hyperbolic. Route: Charney–Crisp, Theorem 5.1; the cube complex with its CAT(0)
  metric is a length space with discrete orbits (finitely many shapes); maximal isotropy
  subgroups are finite or commensurable with conjugates of members of `P` (5.1), and coning off
  finite subgroups or commensurable ones changes the coned-off Cayley graph by a quasi-isometry;
  the coned-off Cayley graph is hyperbolic by 3.3;
- Einstein–Groves, Proposition 2.4: for finitely many full relatively quasiconvex codimension-1
  subgroups, each one-ended member of `P` acts elliptically on the dual cube complex.

**Checks.**

- `ℤ² ∗ ℤ` relative to `(ℤ²)` acts relatively geometrically on the tree of 2.1 Check, with
  vertex stabilisers the conjugates of `ℤ²` and trivial groups; on its Bass–Serre tree it does
  not, the vertex `ℤ` having infinite stabiliser not conjugate into `ℤ²`.

*Needs:* 2.2, 3.3, 5.1, 6.3, 12.1; CATZeroSpacesPartII §9.4; CATZeroCubeComplexes §§6.2, 7.4.

### 12.5 Quotients of cube complexes by long fillings

For a collection `Q` of subgroups, a *`Q`-filling* is a filling that is an `H`-filling for every
`H ∈ Q` (GM18, §6.1). Prove GM18, Corollary 6.6 (cited by Einstein–Groves as Corollary 6.5): if
`(G, P)` is relatively hyperbolic and acts cocompactly on a CAT(0) cube complex `X`, every
parabolic element fixes a point of `X`, cell stabilisers are full relatively quasiconvex, and `Q`
consists of the pointwise stabilisers of representatives of the cube orbits, then for sufficiently
long `Q`-fillings with kernel `K`, `K\X` is a CAT(0) cube complex. Hence Einstein–Groves,
Proposition 2.3 for relatively geometric actions. Route (GM18, proof of Corollary 6.6):

- GM18, Theorem 4.1 (after Armstrong): a group of polyhedral isometries of a simply connected
  complex with finitely many shapes, generated by elements with fixed points, has simply connected
  quotient; filling kernels are generated by parabolic, hence elliptic, elements;
- GM18, Proposition 4.3: if `G_σ ∩ K ≤ Q_σ` for every cube `σ`, `K\X` is a cube complex; this
  holds for long `Q`-fillings by 9.2 (AGM09, Proposition 4.4);
- GM18, Theorems 5.6–5.11: finitely many conditions of the form "`K` misses a product
  `p_1(Q_1 ∖ B_1) ⋯ p_n(Q_n ∖ B_n)`" make the links of `K\X` simplicial and flag;
- GM18, Theorem 6.7 (a Greendlinger lemma for long fillings, using 8.2) and Theorem 6.5 (long
  `Q`-fillings satisfy those conditions, generalising 9.3);
- Gromov's link condition (CATZeroSpacesPartII §§9.3, 9.4) then makes `K\X`
  nonpositively curved, and simple connectivity makes it CAT(0).

**Checks.**

- For `P = ∅`, every filling is trivial and `K\X = X`.

*Needs:* 8.2, 9.2, 9.3, 12.4; CATZeroSpacesPartII §§9.3, 9.4.

### Examples

Free products of free abelian groups and their tree of flats.

### Dependencies

12.1 uses 6.2, 7.2 and CATZeroCubeComplexes; 12.2 uses 12.1 and CATZeroSpacesPartII; 12.3 uses
Layers 3–6 and 12.1; 12.4 uses 3.3, 5.1, 6.3 and 12.1; 12.5 uses Layers 8–9 and 12.4.

## Downstream consumers

- **CubulatedHyperbolicGroupsAreVirtuallySpecial** uses the inputs of Agol's Theorem A.1: Agol,
  Proposition A.10 (6.3), Theorem A.15 (8.1), Theorems A.31, A.36 and A.40 (7.4, 8.2, 9.2–9.3,
  10.2); and, for the malnormal special quotient theorem and the quasiconvex hierarchy theorem,
  fillings and `H`-fillings (1.3), the Dehn filling theorem (8.1), AGM16, Theorem 7.11 (9.2, 9.3)
  and height reduction (10.1, 10.2); and the distortion theorem (6.4) for the filled hierarchy.
- **GeometricallyFiniteKleinianGroups** uses the definitions of Layer 2, the boundary of 3.4, the
  geometrically finite actions of 4.2 and relative quasiconvexity (6.1).
- **SurfaceSubgroupsOfHyperbolicThreeManifolds** uses the Bowditch boundary (3.4), relative
  quasiconvexity (6.1) and the distortion theorem (6.4) to verify, for the fundamental group of a
  cusped hyperbolic 3-manifold relative to its cusp groups, the hypotheses of the relative boundary
  criterion (12.3).
- **VirtualPropertiesOfThreeManifoldGroups** uses relative quasiconvexity and the distortion
  theorem (Layer 6, 6.4), Dehn filling and quasiconvex Dehn filling (8.1, 9.2, 9.3) with MMP10,
  Theorem 1.7 (11.2) to prove that lattices in `PSL(2, ℂ)` are LERF (MMP10, Proposition 5.3, with
  its hypothesis discharged), and relative cocompactness with hemiwallspaces (12.1) and the
  relative boundary criterion (12.3) for the cocompact cubulation of cusped lattices.

## Scope and ownership

- **Owned here.** Everything involving a peripheral structure: the equivalence of the definitions of
  relative hyperbolicity, cusped spaces, Bowditch boundaries, Yaman's theorem and WGF actions,
  peripheral subgroups, relative quasiconvexity and its equivalences, the distortion of relatively
  quasiconvex subgroups (Hruska, Theorem 10.5), relative height and width, bounded packing of
  relatively quasiconvex subgroups (HW09, Theorems 1.1, 1.4, 1.6 and 9.3), hulls and multiplicity
  (Agol, Theorem A.31), the Dehn filling theorem, quasiconvex Dehn filling, height reduction,
  AGM09's main theorem, MMP10's separation theorems and the Martínez-Pedroza combination theorem,
  MP12, Theorem 1.1 and Corollary 1.9, hemiwallspaces and their duals (HW14, Definitions 3.18 and
  7.4, Construction 3.21, Remark 3.22, Lemmas 3.23–3.24), the close-cosets lemmas (HW09, Theorem 8.9
  and Proposition 7.8), relative cocompactness, properness, the convex core property and truncation
  (HW14, Definition 1.2, Theorem 7.10, Corollaries 8.4, 9.4 and 9.5, Definition 9.1, Example 9.2 and
  Theorem 9.3), Bergeron–Wise, Theorem 6.1 with Proposition 6.2 and Lemmas 6.4–6.6 in the relative
  wall form, Bowditch's relative accessibility as BW use it, relatively geometric actions
  (Einstein–Groves, Propositions 2.2–2.4, with Charney–Crisp, Theorem 5.1), and quotients of cube
  complexes by long fillings (GM18, Corollary 6.6 with Theorems 4.1, 5.6–5.11, 6.5 and 6.7 and
  Proposition 4.3).
- **CoarseGeometryOfGroupsDictionary** owns the definitions of hyperbolicity, quasiconvex
  subgroups, convergence and geometrically finite actions, fine graphs and the graph, family and
  dynamical forms of relative hyperbolicity; they are consumed, not redefined. Its §§6.1–6.2 have
  no Lean form in its `Suggested.lean`; ours writes them as that README states them.
- **GromovHyperbolicGroups** owns the absolute theory: the Cayley graph as a geodesic space,
  quasiconvex subgroups, finite height and width (GMRS), the malnormal core and the induced
  peripheral structure (its §9.4); and the cocompact case of convergence dynamics (its §7.1).
  Agol's Theorem A.31 is owned here, not by CubulatedHyperbolicGroupsAreVirtuallySpecial.
- **CATZeroCubeComplexes** owns wallspaces, `H`-walls, Sageev's dual cube complex, codimension-1
  subgroups, the definition of bounded packing with its general-group lemmas (HW09, §2, including
  Theorem 2.12; HW14, Definition 3.26, Theorems 3.30 and 3.32, Corollary 3.31), bounded packing of
  quasiconvex subgroups of hyperbolic groups, HW14, Theorems 5.2, 5.5, 5.7 and 7.1, and
  Bergeron–Wise, Propositions 1.1–1.3 and Theorem 1.4 in wall form. It does not depend on this
  roadmap.
- **CubicalHierarchiesAndCombination** states the hyperbolic case of HW09, Theorem 9.3; the
  relative form is here (7.3), and the hyperbolic case is its `P = ∅` instance.
- **GeometricallyFiniteKleinianGroups** owns the relative hyperbolicity of fundamental groups of
  finite-volume hyperbolic 3-manifolds relative to their cusp groups; the identification of
  geometrically finite Kleinian subgroups with relatively quasiconvex ones is stated in
  VirtualPropertiesOfThreeManifoldGroups.
- **CubulatedHyperbolicGroupsAreVirtuallySpecial** owns the special-cube-complex parts of AGM16
  (the malnormal special quotient theorem) and of Agol's appendix (Agol, Theorems A.1, A.41,
  A.42), and the virtual specialness theorems of GM18 (its Theorem D).
- HW14, Corollary 9.6 (B(6) groups) is not treated: it rests on Wise's cubulation of small
  cancellation groups, which no roadmap owns.
- **VirtualPropertiesOfThreeManifoldGroups** owns MMP10, Proposition 5.3, and Agol's Corollary 9.4
  (every finitely generated Kleinian group is LERF), which contains the conclusion of MMP10,
  Corollary 1.5.

## Exact supplier contracts

### From Mathlib

- `Subgroup.closure`, `Group.FG`, `Subgroup.FG`, `Subgroup.map`, `Subgroup.subgroupOf`,
  `MulAut.conj`, `Subgroup.FiniteIndex`; used in 1.1 and throughout.
- `Subgroup.normalClosure`, `Subgroup.Normal`, `QuotientGroup.mk'`, `HasQuotient`; used in 1.3.
- `SimpleGraph.mulCayley`, `SimpleGraph.fromRel`, `SimpleGraph.dist`, `SimpleGraph.Connected`,
  `SimpleGraph.Walk.IsCycle`, `SimpleGraph.edgeSet`, `Sym2.map`; used in 2.1–3.2 and 6.1.
- `MulAction.stabilizer`; used in 2.1, 2.2 and 4.2.
- `ProperSpace`; used in 3.2 and 4.1. `PseudoMetricSpace`, for the graph metric
  `graphPseudoMetricSpace` of `Suggested.lean`; used in 2.1 and 3.3.
- `Group.ResiduallyFinite`; used in 10.3 and 11.3.
- `orderOf`; used in 11.3.
- `Metric.gromovProduct` and `Group.Generators` with `Group.Generators.wordLength`,
  `Group.Generators.IsGeodesic`, `Group.Generators.wordProd` and `Group.Generators.normedGroup`;
  used by the definitions `Suggested.lean` copies from CoarseGeometryOfGroupsDictionary and
  GromovHyperbolicGroups.

### From Tau Ceti

- `TauCeti/GroupTheory/ConedOffCayleyGraph.lean`: `TauCeti.Group.ConedOffCayleyVertex`,
  `TauCeti.Group.conedOffCayleyGraph`, `conedOffCayleyGraph_adj_inl_inl`,
  `comap_inl_conedOffCayleyGraph`, `conedOffCayleyGraph_adj_smul_iff`,
  `stabilizer_conedOffCayleyVertex_inl`, `stabilizer_conedOffCayleyVertex_inr`,
  `hasFiniteFlagTwoSkeletonQuotient_conedOffCayleyGraph`, `conedOffCayleyGraph_connected_iff`;
  used in 2.2. Imported by `Suggested.lean`.
- `TauCeti/GroupTheory/RelativelyFinitelyPresented.lean`: `TauCeti.Group.IsFinitelyPresentedRel`,
  `TauCeti.Group.relPresentationHom`, `TauCeti.Group.RelFreeProduct`,
  `TauCeti.Group.isFinitelyNormallyGenerated_ker_relPresentationHom`,
  `TauCeti.Group.IsFinitelyPresentedRel.fg`, `TauCeti.Group.isFinitelyPresentedRel_empty`,
  `TauCeti.Group.IsFinitelyPresentedRel.of_isFinitelyPresented`,
  `TauCeti.Group.isFinitelyPresentedRel_singleton_top`; used in 1.2 and 2.3. Imported by
  `Suggested.lean`.
- `TauCeti/GroupTheory/TrivialIntersection.lean`: `TauCeti.IsTISubgroup` (malnormal subgroups), in
  the Checks of 5.2 and 7.3. Imported by `Suggested.lean`.
- `TauCeti/Combinatorics/Graph/Serre/Basic.lean` and `Serre/Quotient.lean`: `TauCeti.SerreGraph`,
  `TauCeti.SerreGraph.quotient`, `TauCeti.SerreGraph.quotientMap`; used in 3.2 and 7.4.
- `TauCeti/GroupTheory/GraphOfGroups/Basic.lean` and `Path.lean`: `TauCeti.GraphOfGroups.trivial`,
  `TauCeti.GraphOfGroups.π₁` (fundamental groups of Serre graphs); used in 7.4.
- `TauCeti/Topology/MetricSpace/Length.lean`: `TauCeti.IsGeodesicSpace`; used in 4.1.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §1.3 quasi-geodesics (2.2); §2.2 proper and geometric actions (4.1); §3.1 `IsHyperbolicWith`
  and Gromov's inequality (2.2, 3.1, 3.3), which `Suggested.lean` applies to graphs through the
  graph distance; §3.2 boundaries (3.4); §3.3 slim triangles (3.3); §4.1
  hyperbolic groups and §4.2 `IsQuasiconvex` (5.2, 6.1); §5.1 `IsConvergenceAction` (4.1); §§5.2–5.4
  loxodromic, conical, bounded parabolic points and geometrically finite actions (4.2, 5.1); §6.1
  fine graphs and §6.2 the graph and family forms (2.1). `Suggested.lean` copies `IsHyperbolicWith`
  and `IsQuasiconvex` verbatim from its `Suggested.lean`, and writes §§6.1–6.2 as its README states
  them, in a marked section.

### From TauCetiRoadmap.GromovHyperbolicGroups

§1.3 the Cayley graph as a geodesic space (Conventions, 3.3); §2.3 quasiconvex subsets (9.2); §3.3
quasi-isometry invariance (3.3); §§4.1, 4.3 boundaries and their extension (3.4, 4.1); §5.1
hyperbolic groups (8.1); §5.5 finite subgroups (10.3); §7.1 the cocompact convergence action (4.1);
§8.1 quasiconvex subgroups (5.2, 6.3); §9.1 height and almost malnormal collections (Conventions,
5.2, 7.1, 7.4); §9.4 the malnormal core and induced peripheral structure (6.3); §5.2 linear
isoperimetric inequalities (8.2); §§4.4, 7.2 elementary hyperbolic groups (5.1); §§8.3, 9.2
commensurators and finite height (6.3). `Suggested.lean` copies `IsHyperbolicGroup`,
`IsAlmostMalnormal` and `height` verbatim in a marked section, and adapts
`IsHyperbolicWithGenerators`: its body puts the word metric on `G` itself inside the definition, in
place of the type synonym of `G` that GromovHyperbolicGroups uses.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

§1.1 the profinite topology; §1.2 separable subsets and subgroups (7.3, 10.3); §1.3 residual
finiteness (10.3); §1.5 LERF (11.2). `Suggested.lean` copies `profiniteTopology` and `IsSeparable`
verbatim in a marked section, and `IsLERF` with the separability of a subgroup written out as the
separability of its carrier, which is how §1.2 defines it.

### From TauCetiRoadmap.CATZeroCubeComplexes

§6.1 wallspaces, §6.2 the dual cube complex and §8.1 `H`-walls (12.1, 12.3, 12.4); §7.4
codimension-1 subgroups (12.4); §8.2 properness (12.2, 12.3); §8.3 bounded packing; §9.1 Sageev's
cocompactness (12.1); §9.3 the Bergeron–Wise criterion in wall form (12.3). The definition of
bounded packing for subgroups of finitely generated groups, its general lemmas and HW09, Theorem
2.12 (7.2, 12.1), with the hyperbolic case (7.2); HW14, Theorems 3.30 and 7.1 (12.1); metric
properness and linear separation of wallspaces (12.2); the properness criterion with axis separation
(HW14, Theorem 5.5), codimension-1 subgroups and Bergeron–Wise, Theorem 1.4 in wall form (12.3,
12.4). `Suggested.lean` copies `HasBoundedPacking` verbatim in a marked section.

### From TauCetiRoadmap.CATZeroSpacesPartII

§9.3 Gromov's flag condition and §9.4 cube complexes (12.2, 12.4, 12.5); §10.3 proper cocompact
actions and §11.1 the flat torus theorem (12.2).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

§4.7 the Bass–Serre tree of a graph of groups, for free products (2.1).

## References

- [Ago13] I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and
  J. Manning, Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810 (version 1 numbering).
- [AGM09] I. Agol, D. Groves, J. F. Manning, *Residual finiteness, QCERF and fillings of hyperbolic
  groups*, Geom. Topol. 13 (2009), 1043–1073; arXiv:0802.0709.
- [AGM16] I. Agol, D. Groves, J. F. Manning, *An alternate proof of Wise's malnormal special
  quotient theorem*, Forum Math. Pi 4 (2016), e1; arXiv:1405.0726.
- [Bow99] B. H. Bowditch, *Relatively hyperbolic groups*, preprint (1999), cited through Hruska.
- [Bow12] B. H. Bowditch, *Relatively hyperbolic groups*, Internat. J. Algebra Comput. 22 (2012),
  1250016.
- [BH] M. R. Bridson, A. Haefliger, *Metric spaces of non-positive curvature*, Grundlehren 319,
  Springer (1999).
- [BW12] N. Bergeron, D. T. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012),
  843–859; arXiv:0908.3609.
- [CC07] R. Charney, J. Crisp, *Relative hyperbolicity and Artin groups*, Geom. Dedicata 129
  (2007), 1–13; arXiv:math/0601179.
- [DGO17] F. Dahmani, V. Guirardel, D. Osin, *Hyperbolically embedded subgroups and rotating
  families in groups acting on hyperbolic spaces*, Mem. Amer. Math. Soc. 245 (2017), no. 1156;
  arXiv:1111.7048.
- [EG20] E. Einstein, D. Groves, *Relative cubulations and groups with a 2-sphere boundary*,
  Compos. Math. 156 (2020), 862–867; arXiv:1902.08140.
- [Far98] B. Farb, *Relatively hyperbolic groups*, Geom. Funct. Anal. 8 (1998), 810–840.
- [Fre95] E. M. Freden, *Negatively curved groups have the convergence property I*, Ann. Acad. Sci.
  Fenn. Ser. A I Math. 20 (1995), 333–348.
- [GM08] D. Groves, J. F. Manning, *Dehn filling in relatively hyperbolic groups*, Israel J. Math.
  168 (2008), 317–429; arXiv:math/0601311.
- [GM18] D. Groves, J. F. Manning, *Hyperbolic groups acting improperly*, arXiv:1808.02325
  (version 5 numbering).
- [GMRS] R. Gitik, M. Mitra, E. Rips, M. Sageev, *Widths of subgroups*, Trans. Amer. Math. Soc. 350
  (1998), 321–329.
- [Hru10] G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*,
  Algebr. Geom. Topol. 10 (2010), 1807–1856; arXiv:0801.4596.
- [HW09] G. C. Hruska, D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom.
  Topol. 13 (2009), 1945–1988; arXiv:math/0609369.
- [HW14] G. C. Hruska, D. T. Wise, *Finiteness properties of cubulated groups*, Compos. Math. 150
  (2014), 453–506; arXiv:1209.1074.
- [MMP10] J. F. Manning, E. Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*,
  Pacific J. Math. 244 (2010), 309–334; arXiv:0811.4001.
- [MP09] E. Martínez-Pedroza, *Combination of quasiconvex subgroups of relatively hyperbolic
  groups*, Groups Geom. Dyn. 3 (2009), 317–342; arXiv:0709.2113.
- [MP12] E. Martínez-Pedroza, *On quasiconvexity and relatively hyperbolic structures on groups*,
  Geom. Dedicata 157 (2012), 269–290; arXiv:0811.2384.
- [Osin06] D. V. Osin, *Relatively hyperbolic groups: intrinsic geometry, algebraic properties, and
  algorithmic problems*, Mem. Amer. Math. Soc. 179 (2006), no. 843; arXiv:math/0404040 (version
  2 numbering).
- [Osin07] D. V. Osin, *Peripheral fillings of relatively hyperbolic groups*, Invent. Math. 167
  (2007), 295–326; arXiv:math/0510195.
- [RW97] J. H. Rubinstein, S. Wang, *π₁-injective surfaces in graph manifolds*, Comment. Math.
  Helv. 73 (1998), 499–515, cited through HW09.
- [Sag97] M. Sageev, *Codimension-1 subgroups and splittings of groups*, J. Algebra 189 (1997),
  377–389.
- [Tuk94] P. Tukia, *Convergence groups and Gromov's metric hyperbolic spaces*, New Zealand J. Math.
  23 (1994), 157–187.
- [Yam04] A. Yaman, *A topological characterisation of relatively hyperbolic groups*, J. Reine
  Angew. Math. 566 (2004), 41–89.
