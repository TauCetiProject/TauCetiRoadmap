# Roadmap: Virtual properties of 3-manifold groups

**Summary.** A property of a manifold holds *virtually* when some finite cover has it, and a
property of a group holds virtually when some subgroup of finite index has it. This roadmap is
about which properties of 3-manifolds and their fundamental groups hold virtually, and why. Its
objects are closed aspherical 3-manifolds, hyperbolic 3-manifolds of finite volume, and Kleinian
groups, the discrete subgroups of `PSL(2, ℂ)`; the properties are being Haken, fibering over the
circle, positive and infinite virtual first Betti number, largeness, linearity over `ℤ`, the RFRS
condition, virtual compact specialness, and subgroup separability (LERF). It proves the following.

- *Agol's virtual Haken theorem (Agol, Theorem 9.1).* Every closed aspherical 3-manifold, orientable
  or not, has a finite cover that is Haken: irreducible, and containing an embedded two-sided
  incompressible closed surface of infinite fundamental group.
- *Agol's virtual fibering theorem (Agol, Theorem 9.2).* Every closed hyperbolic 3-manifold has a
  finite cover that fibres over the circle, and its fundamental group is LERF and large.
- *Finite volume (Wise; Groves–Manning).* The fundamental group of every hyperbolic 3-manifold of
  finite volume, closed or cusped, is virtually compact special, linear over `ℤ`, large, virtually
  RFRS and LERF, has infinite virtual first Betti number, and the manifold has a finite cover that
  fibres over the circle.
- *Lattices.* Every lattice in `PSL(2, ℂ)` is LERF (Manning–Martínez-Pedroza, Proposition 5.3,
  whose hypothesis the closed case discharges).
- *Agol's Corollary 9.4.* Every finitely generated Kleinian group is LERF.
- *Thurston's Questions 15–18 (1982).* Every hyperbolic 3-manifold of finite volume has LERF
  fundamental group, is virtually Haken, has a finite cover of positive first Betti number, and is
  virtually fibred.

The roadmap is where 3-manifold topology, Kleinian groups and cube complexes meet. It proves the
virtual Haken and virtual fibering conjectures that GeometricTopology states, and it takes
hyperbolic groups, quasiconvexity and relative hyperbolicity from CoarseGeometryOfGroupsDictionary.
Its deep inputs belong to roadmaps of their own: the virtual compact specialness of cocompact
Kleinian groups to CubulatedHyperbolicGroupsAreVirtuallySpecial, Agol's fibering criterion to
VirtualFibering, the dichotomy between geometrically finite and virtual fibre subgroups to
TamenessAndTheCoveringTheorem, and separability, Dehn filling, cube complexes and surface subgroups
to others. It states what it uses of them in a first layer of its own.

Layer 0 states those inputs. Layer 1 sets up virtual properties of groups and finite covers of
manifolds. Layer 2 relates hyperbolic 3-manifolds to Kleinian groups, identifies geometric
finiteness with relative quasiconvexity, shows that relatively quasiconvex subgroups are
quasiconvex when the peripheral subgroups are virtually cyclic, and states Hruska–Wise's relative
cocompactness of dual cube complexes in the form with hemiwallspaces, with the relative boundary
criterion that rests on it. Layer 3 proves Agol's Theorem 9.2 for closed hyperbolic manifolds, and
Layer 4 his Theorem 9.1 for closed aspherical ones. Layer 5 proves subgroup separability for
lattices by orbifold Dehn filling, and Layer 6 for all finitely generated Kleinian groups. Layer 7
proves that the fundamental groups of cusped hyperbolic 3-manifolds are virtually compact special
and that these manifolds virtually fibre. Layer 8 collects the answers to Thurston's questions and
the examples that mark the limits of the theory.

## Conventions

- **Manifolds.** A *closed* manifold is compact, connected and without boundary. Smooth,
  piecewise linear and topological 3-manifolds are interchangeable by GeometricTopology §11.2
  (Moise; uniqueness of smoothings in dimension three); statements on topological carriers are
  compared with smooth ones through it. A *closed hyperbolic 3-manifold* is as in
  `TauCeti.VirtualHakenConjecture`: a compact connected smooth 3-manifold without boundary with
  `TauCeti.IsHyperbolic`. A *finite-volume hyperbolic 3-manifold* is a connected smooth
  3-manifold without boundary with `TauCeti.IsFiniteVolumeHyperbolic (𝓡 3)`; it is *cusped* when
  it is not compact. Orientability is never assumed unless stated.
- **Haken, fibred, covers.** Finite covers are Tau Ceti's `TauCeti.IsFiniteCover` (a surjective
  covering map with finite fibres). Haken is Tau Ceti's
  `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`: irreducible
  (`TauCeti.IsSphereBoundsBall`) and containing a closed bicollared incompressible surface with
  infinite fundamental group. Virtually Haken is `TauCeti.IsVirtuallyHaken`, fibring over the
  circle is `TauCeti.FibersOverCircle` (homeomorphic to a mapping torus) and virtually fibred is
  `TauCeti.IsVirtuallyFibered` (a connected finite cover fibres). Aspherical is
  `TauCeti.IsAspherical` (path-connected with `π_k = 0` for `k ≥ 2`). Irreducible, incompressible,
  atoroidal (`TauCeti.IsAtoroidal`) and Seifert fibred (`TauCeti.IsSeifertFibered`) are as in
  GeometricTopology §§8.1, 8.3, 8.4 and 8.5.
- **Kleinian groups.** `ℍ³` is `TauCeti.UpperHalfSpace ℂ` and `Ĉ = OnePoint ℂ`, with the actions
  of `PSL(2, ℂ)` of KleinianGroups §0.1. A *Kleinian group* is a subgroup `Γ ≤ PSL(2, ℂ)` with
  `DiscreteTopology Γ`; torsion is allowed. A *lattice* is a Kleinian group of finite covolume,
  `Subgroup.IsCofiniteKleinian`; it is *cocompact* when it has no parabolic element
  (`Matrix.ProjectiveSpecialLinearGroup.IsParabolic`), equivalently when `ℍ³/Γ` is compact (0.6).
  Limit sets and geometric finiteness (`IsGeometricallyFinite`, every limit point conical or
  bounded parabolic) are those of 0.6; a subgroup is *convex cocompact* when it acts cocompactly on
  the convex hull of its limit set, and *quasi-Fuchsian* when it is finitely generated and its limit
  set is a Jordan curve each of whose two complementary discs it preserves. For a lattice `Γ` with
  parabolic elements, its *peripheral structure* `P` is a family of representatives of the
  conjugacy classes of maximal parabolic subgroups (finitely many, each virtually `ℤ²`, 0.6);
  `(Γ, P)` is relatively hyperbolic (0.6). For a cocompact lattice `P` is empty.
- **Virtual fibre subgroups.** A subgroup `H ≤ Γ` is a *virtual fibre subgroup* (0.9) when there
  are a finite-index `Γ₀ ≤ Γ` and a finitely generated `K ⊴ Γ₀` with `Γ₀/K ≅ ℤ` and `K ≤ H` of
  finite index.
- **Group properties.** Separability, residual finiteness and LERF (`IsLERF`: every finitely
  generated subgroup is closed in the profinite topology) are those of 0.1. *QCERF* for a
  hyperbolic group means that every quasiconvex subgroup is separable. Hyperbolic groups and
  quasiconvex subgroups are those of CoarseGeometryOfGroupsDictionary §§4.1 and 4.2; a subgroup is
  *undistorted* when it is finitely generated and its inclusion is a quasi-isometric embedding for
  word metrics, and in a hyperbolic group the quasiconvex subgroups are the undistorted ones
  (CoarseGeometryOfGroupsDictionary §4.2). Relatively hyperbolic pairs, relatively quasiconvex and
  fully relatively quasiconvex subgroups, fillings `G → G(N) = G/⟪⋃ N_i⟫`, *sufficiently long*
  fillings (avoiding a finite set `B ⊆ G ∖ {1}`) and `H`-fillings are those of 0.2.
- **Special, large, RFRS.** Virtually compact special groups, stated in Lean through
  `IsVirtuallyConvexInRAAG`, large groups (`IsLarge`: a finite-index subgroup surjects onto the free
  group of rank two), `IsRFRS` and `IsVirtuallyRFRS` are those of 0.5. *Linear over `ℤ`* means
  injective into some `GL(n, ℤ)`.
- **Virtual Betti numbers.** For a group `G`, `b₁(G) ∈ ℕ∞` is the supremum of the `n` such that
  `G` surjects onto `ℤⁿ`; for finitely generated `G` it is the rank of `H₁(G; ℤ)` modulo torsion.
  The *virtual first Betti number* `vb₁(G)` is the supremum of `b₁(K)` over finite-index `K ≤ G`;
  `vb₁(G) = ∞` is the predicate `HasInfiniteVirtualBettiNumber`: for every `n` some finite-index
  subgroup of `G` surjects onto `ℤⁿ`. For a manifold `M`, `vb₁(M) = vb₁(π₁(M))`; by covering space theory
  (Layer 1) it is the supremum of `b₁` over connected finite covers.
- **Citations.** "Agol" is Agol, *The virtual Haken conjecture*, Doc. Math. 18 (2013), arXiv
  1204.2810, in its arXiv numbering; "Agol 2008" is Agol, *Criteria for virtual fibering*. "AFW"
  is Aschenbrenner–Friedl–Wilton, *3-manifold groups*, arXiv 1205.0202. "MMP" is
  Manning–Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*, arXiv 0811.4001.
  "GM21" is Groves–Manning, *Quasiconvexity and Dehn filling*, Amer. J. Math. 143 (2021), arXiv
  1708.07968. "CDW" is Chesebro–DeBlois–Wilton, *Some virtually special hyperbolic 3-manifold
  groups*, arXiv 0903.5288. "HW14" is Hruska–Wise, *Finiteness properties of cubulated groups*,
  arXiv 1209.1074. "HW09" is Hruska–Wise, *Packing subgroups in relatively hyperbolic groups*,
  Geom. Topol. 13 (2009). "CF" is Cooper–Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped
  hyperbolic 3-manifolds*, arXiv 1705.02890. "Hruska" is Hruska, *Relative hyperbolicity and
  relative quasiconvexity for countable groups*, arXiv 0801.4596. "HW08" is Haglund–Wise, *Special
  cube complexes*. "Osin 2006" is Osin's memoir *Relatively hyperbolic groups: intrinsic geometry,
  algebraic properties, and algorithmic problems* and "Osin 2007" his *Peripheral fillings of
  relatively hyperbolic groups*. "GM08" is Groves–Manning, *Dehn filling in relatively hyperbolic
  groups*; "AGM09" and "AGM16" are Agol–Groves–Manning, *Residual finiteness, QCERF and fillings of
  hyperbolic groups* and *An alternate proof of Wise's malnormal special quotient theorem*. "DK18" is
  Druţu–Kapovich, *Geometric Group Theory*. "Wilton" is Wilton, *Elementarily free groups are
  subgroup separable*. "Thurston's notes" are Thurston, *The Geometry and Topology of
  Three-Manifolds*, and "Scott" is Scott, *The geometries of 3-manifolds*.

## Layer 0: inputs from group theory, cube complexes and Kleinian groups

The later layers use parts of the theories of separable subgroups, relatively hyperbolic groups and
Dehn filling, cube complexes and special cube complexes, geometrically finite Kleinian groups,
surface subgroups of hyperbolic 3-manifolds, orbifold Dehn filling, Seifert fibred spaces and
virtual fibering. This layer states those parts, each section in the generality of its subject and
naming the roadmap and layer whose subject it is; it states only what Layers 1–8 use. The
definitions declared in `Suggested.lean` with their real bodies are those of 0.1, 0.5 and 0.6.

### 0.1 Separable subgroups and LERF

The *profinite topology* of a group `G` (`profiniteTopology`) has the left cosets of the
finite-index subgroups as a basis. A subset of `G` is *separable* (`IsSeparable`) when it is closed
for it, a subgroup when its carrier is, and `G` is *LERF* (`IsLERF`) when every finitely generated
subgroup is separable. Prove:

- a subgroup `H` is separable iff for every `g ∉ H` there is a finite-index `K ≤ G` with `H ≤ K` and
  `g ∉ K`, iff for every `g ∉ H` some homomorphism `f` to a finite group has `f(g) ∉ f(H)` (Wilton,
  Lemma 1.2 and the remark after Definition 1.1); `G` is residually finite (Mathlib
  `Group.ResiduallyFinite`) iff `{1}` is separable;
- preimages of separable subsets under homomorphisms are separable, finite unions of cosets of a
  separable subgroup are separable, and finite-index subgroups are separable; if `H` is separable in
  `G` and `A ≤ G`, then `H ∩ A` is separable in `A`. So LERF passes to subgroups and is invariant
  under isomorphism. Proved here: homomorphisms are continuous for the profinite topologies;
- *finite index* (MMP, Corollary 2.4): for `G₀ ≤ G` of finite index and `H ≤ G`, `H` is separable in
  `G` iff `H ∩ G₀` is separable in `G₀`. Hence a group with a LERF subgroup of finite index is LERF
  (Wilton, Lemma 1.4), `H ∩ G₀` being finitely generated with `H` (Mathlib
  `Subgroup.fg_of_index_ne_zero`);
- *Selberg's lemma in `PSL(2, ℂ)`*: every finitely generated subgroup of `PSL(2, ℂ)` has a
  torsion-free normal subgroup of finite index. Proved here from
  BallQuotientsAndComplexHyperbolicLattices §6.3: its preimage `Γ̃ ≤ SL(2, ℂ)` has a normal subgroup
  `Λ` of finite index none of whose elements has a nontrivial root of unity in the group generated
  by its eigenvalues; an element of finite order is diagonalizable with root-of-unity eigenvalues,
  so `Λ` is torsion-free and `−1 ∉ Λ`, and if the image of `λ ∈ Λ` in `PSL(2, ℂ)` has order `n`,
  then `λⁿ = ±1`, `λ²ⁿ = 1` and `λ = 1`;
- *virtual fibres* (the separability argument of MMP, proof of Corollary 1.5, Case 1): let `G₀ ≤ G`
  have finite index and let `N ⊴ G₀` be finitely generated with `G₀/N` virtually polycyclic. Then
  every finite-index subgroup `K` of `N` is separable in `G`, and so is every subgroup of `G` that
  contains such a `K` with finite index. Route: the intersection `K′` of the subgroups of `N` of
  index `[N : K]` is characteristic of finite index in `N`, hence normal in `G₀`; `G₀/K′` is
  finite-by-(virtually polycyclic), hence virtually polycyclic, hence LERF (Mal'cev's theorem, as
  stated in MMP, §1); so `K/K′` is separable in `G₀/K′`, `K` is separable in `G₀` (preimage), and
  in `G` by the previous item;
- free groups are LERF (M. Hall's theorem, Wilton, Corollary 3.4);
- *Burns–Romanovskii* (Wilton, Theorem 3.5): a free product of LERF groups is LERF.

This section belongs to ResidualFinitenessAndSubgroupSeparability, Layers 1–5, 7 and 8.

*Needs:* BallQuotientsAndComplexHyperbolicLattices §6.3; FreeGroupsAndLimitGroups §§2.11, 4.11;
Mathlib `Group.ResiduallyFinite`, `TopologicalSpace.generateFrom`, `Subgroup.FiniteIndex`,
`Subgroup.fg_of_index_ne_zero`, `Monoid.Coprod`, `FreeGroup`.

**Checks.**

- In `ℚ` the subgroup `ℤ` is not separable: `ℚ` has no proper subgroup of finite index.
- *Finite generation of `N` is needed in the virtual-fibre item.* In `F(a, b)` the kernel `N` of
  `a ↦ 1, b ↦ 0` onto `ℤ` is free on the `b_k = aᵏ b a⁻ᵏ`; the kernel `K` of the map `N → ℤ/2`
  sending `b₀` to `1` and every other `b_k` to `0` has index two in `N` and is not separable: a
  finite-index `L ⊇ K` with `b₀ ∉ L` has `L ∩ N = K` and contains some `aⁿ`, `n ≥ 1`, which would
  normalize `K`, while `aⁿ K a⁻ⁿ` does not contain `b_n ∈ K`.

### 0.2 Relatively hyperbolic pairs and relative quasiconvexity

A *peripheral structure* on a group `G` is a finite family `P = (P_i)` of subgroups; finite members
are allowed. `(G, P)` is *relatively hyperbolic* when `G` is finitely generated and hyperbolic
relative to the family of its infinite members in the family form of CoarseGeometryOfGroupsDictionary
§6.2, taken in its graph form (Agol, Definition A.21 and Remark A.23). For a finite generating set
`S` of `G` containing generating sets of the `P_i`, the *relative Cayley graph* is the Cayley graph
of `S ∪ ⋃ P_i`, and the *cusped space* is the Cayley graph of `S` with a combinatorial horoball attached along each left
coset of each `P_i` (GM08, Definition 3.12); its Gromov boundary, for the infinite members, is the
*Bowditch boundary* `∂(G, P)`, well defined up to equivariant homeomorphism (Hruska, Theorem 7.2).
A family `N = (N_i)` with `N_i ⊴ P_i` gives
the *filling* `φ : G → G(N) = G/⟪⋃ N_i⟫`; a statement holds for *all sufficiently long fillings* if
for some finite `B ⊆ G ∖ {1}` it holds whenever no `N_i` meets `B`; for `H ≤ G` the filling is an
*`H`-filling* if `gN_ig⁻¹ ≤ H` whenever `gP_ig⁻¹ ∩ H` is infinite (AGM16, Definitions 7.1 and 7.9;
MMP, Appendix B). A subgroup `H` is *relatively quasiconvex* if for some `λ` every vertex of every
geodesic of the relative Cayley graph between points of `H` lies within `S`-distance `λ` of `H`
(Osin 2006, Definition 4.9), and *fully relatively quasiconvex* if moreover each `H ∩ gP_ig⁻¹` is
finite or of finite index in `gP_ig⁻¹` (MMP, Definition 1.6). A group is *slender* if all its
subgroups are finitely generated. Prove, for a relatively hyperbolic `(G, P)`:

- the infinite members of `P` are finitely generated (Osin 2006, Theorem 1.1) and form an almost
  malnormal collection (Osin 2006, Proposition 2.36 and Theorem 1.4);
- an element of infinite order conjugate into no member of `P` generates a subgroup undistorted in
  the relative Cayley graph (Osin 2006, Theorem 1.14), hence undistorted in `G`;
- if every member of `P` is hyperbolic, `G` is hyperbolic (Osin 2006, Corollary 2.41);
- relative quasiconvexity does not depend on `S` (Osin 2006, Proposition 4.10), and it agrees with
  Hruska's definitions QC-1 to QC-5 (Hruska, Propositions 7.1, 7.6, 7.7 and 7.10); for non-elementary
  `(G, P)`, QC-1 asks that `H` act on its limit set in `∂(G, P)` as a geometrically finite
  convergence group (CoarseGeometryOfGroupsDictionary §5.4; Hruska, Definition 6.2);
- a relatively quasiconvex `H` is hyperbolic relative to representatives of the finitely many
  `H`-conjugacy classes of its infinite intersections with conjugates of members of `P` (Hruska,
  Theorem 9.1); if every member of `P` is slender, every relatively quasiconvex subgroup is finitely
  generated (Hruska, Corollary 9.2); the intersection of two relatively quasiconvex subgroups is
  relatively quasiconvex (Hruska, Corollary 9.5);
- finite subgroups, the members of `P`, their conjugates and their subgroups are relatively
  quasiconvex, and so is every finitely generated undistorted subgroup (Hruska, Theorem 1.5);
- *Hruska, Theorem 10.5, in the full case*: a finitely generated fully relatively quasiconvex
  subgroup is undistorted in `G`. Hruska's theorem bounds the distortion of `H` by those of its
  infinite intersections with conjugates of members of `P`, which full relative quasiconvexity makes
  of finite index, hence undistorted.

This section belongs to RelativelyHyperbolicGroupsAndDehnFilling, Layers 1–3, 5 and 6; its last
item is stated in CubulatedHyperbolicGroupsAreVirtuallySpecial Layer 4.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.4, 3.2, 5.4, 6.2; Mathlib `Subgroup.normalClosure`,
`SimpleGraph.mulCayley`.

**Checks.**

- `ℤ²` is not hyperbolic relative to `(ℤ × 0)`: the member would be almost malnormal, while
  `(ℤ × 0) ∩ g(ℤ × 0)g⁻¹ = ℤ × 0` for `g = (0, 1)`.
- For `H = ⟨a²⟩ ≤ F(a, b)` and `P = (⟨a⟩)`, the filling with `N = ⟨aⁿ⟩` is an `H`-filling exactly
  when `n` is even.

### 0.3 Dehn filling and quasiconvex Dehn filling

Let `(G, P)` be relatively hyperbolic (0.2). Prove:

- *the Dehn filling theorem* (Osin 2007, Theorem 1.1; GM08, Theorem 7.2 for torsion-free `G`; Agol,
  Theorem A.15): for every finite `F ⊆ G`, all sufficiently long fillings `φ : G → G(N)` satisfy
  `ker φ ∩ P_i = N_i` for every `i`, make `(G(N), (φ(P_i)))` relatively hyperbolic, and are injective
  on `F`; if moreover every `P_i/N_i` is hyperbolic, `G(N)` is hyperbolic (Osin 2007, Corollary 1.2);
- for all sufficiently long fillings the quotient of the cusped space by `ker φ` is `δ′`-hyperbolic
  with `δ′` independent of the filling (AGM09, Proposition 2.3, for torsion-free `G`; Agol, Theorem
  A.36(1)); a finitely generated relatively quasiconvex `H`, with the peripheral structure of 0.2,
  has an `H`-equivariant Lipschitz map from its cusped space to that of `(G, P)` (AGM09, Lemma 3.1)
  with quasiconvex image, since AGM09's relative quasiconvexity, which asks for this, agrees with
  that of 0.2 for finitely generated `H` (MMP, Corollary A.11);
- *quasiconvex Dehn filling* (AGM16, Theorem 7.11, from AGM09, Propositions 4.3–4.5, for
  torsion-free `G` and MMP, Appendix B, with torsion): for `H` fully relatively quasiconvex and
  finite `F ⊆ G`, all sufficiently long `H`-fillings `φ` make `φ(H)` fully relatively quasiconvex in
  `(G(N), (φ(P_i)))`, have `ker φ ∩ H` equal to the normal closure in `H` of the `gN_ig⁻¹` with
  `gP_ig⁻¹ ∩ H` infinite, and satisfy `φ(F) ∩ φ(H) = φ(F ∩ H)`;
- *fully quasiconvex overgroups* (MMP, Theorem 1.7): if every member of `P` is slender and LERF
  (0.1), every relatively quasiconvex `Q` and `g ∉ Q` admit a fully relatively quasiconvex
  `H ⊇ Q` with `g ∉ H`;
- *close cosets* (HW09, Theorem 8.9 and Proposition 7.8, as restated in HW14, Theorem 7.7 and
  Proposition 7.8): for finitely many `κ`-relatively quasiconvex subgroups and every `D` there are
  `R` and `M` such that, for a family of pairwise `D`-close left cosets of them whose
  `M`-neighbourhoods have empty intersection, there is a unique peripheral coset `bP_i` whose
  `R`-neighbourhood meets the `R`-neighbourhood of each coset of the family in an unbounded set; and
  for all `M` and `κ` there is `M₁` such that a family of `κ`-relatively quasiconvex subsets each at
  distance less than `M` from two distinct peripheral cosets has a point within `M₁` of all of them
  and of the first coset.

This section belongs to RelativelyHyperbolicGroupsAndDehnFilling, Layers 7–9 and 11.

*Needs:* 0.1, 0.2; CoarseGeometryOfGroupsDictionary §3.1; Mathlib `QuotientGroup.mk'`.

**Checks.**

- The length hypothesis is needed: for `F(a, b)` relative to `(⟨a⟩, ⟨[a, b]⟩)`, the filling with
  `N = (⟨a⟩, ⟨[a, b]²⟩)` kills `[a, b]`, so `ker φ ∩ P_2 = P_2 ≠ N_2`.
- The `H`-filling hypothesis is needed: for `H = ⟨a²⟩ ≤ F(a, b)` relative to `(⟨a⟩)` and `N = ⟨a³⟩`,
  `φ(a) = φ(a⁻²) ∈ φ(H)` although `a ∉ H`.

### 0.4 Wallspaces and dual cube complexes

A *cube complex* is obtained by gluing cubes `[−1, 1]ⁿ` along subcubes; it is *nonpositively
curved* if the link of every vertex is a flag complex, and *CAT(0)* if it is moreover simply
connected (HW14, §3.1). A *wall* of a set `X` is a pair `{U, V}` of subsets, its *halfspaces*, with
`U ∪ V = X`; a *wallspace* is a set with a family of walls such that two points are separated by
finitely many walls and each point lies in both halfspaces of finitely many walls; two walls are
*transverse* when all four intersections of their halfspaces are nonempty (HW14, §2.1). For a
finitely generated group `G` and `H ≤ G`, an *`H`-wall* is a wall `{U, V}` of `G` preserved by `H`
as an unordered pair, with `U ∩ V` `H`-finite and with `U`, `V` of finite frontier modulo the
subgroup of `H` preserving `U` (HW14, Definition 2.10); chosen `H_i`-walls for finitely many
subgroups `H_i` give a wallspace on `G` with `G` acting by translation (HW14, Definition 2.11).
Prove:

- *Sageev's construction* (HW14, Construction 3.2, Theorem 3.7 and Propositions 3.8–3.10): the cube
  complex `C(X)` dual to a wallspace, whose vertices choose one halfspace of each wall, pairwise
  intersecting and containing every point for all but finitely many walls, is a CAT(0) cube complex;
  its hyperplanes correspond to the nonvacuous walls, two crossing exactly when the walls are
  transverse, and its maximal cubes correspond to the finite maximal families of pairwise transverse
  walls (HW14, Corollary 3.13 and Proposition 3.14); an action on the wallspace induces a cubical
  action on `C(X)` (HW14, Remark 3.11);
- the stabilizer of a nonvacuous `H`-wall is commensurable with `H` (HW14, after Definition 2.10);
- *properness* (HW14, Theorem 5.2): `G` acts properly on the cube complex dual to a wallspace on
  `G` as above if the number of walls separating `1` from `g` tends to infinity with `g`;
- *cocompactness* (HW14, Lemma 7.2): if `G` acts on a wallspace with finitely many orbits of families
  of pairwise transverse walls, it acts cocompactly on the dual cube complex;
- a proper cubical action has finite cube stabilizers, so it is free when `G` is torsion-free; a
  cocompact action with finite vertex stabilizers on a CAT(0) cube complex is proper, the complex is
  locally finite, and `G` acts geometrically on its vertex graph (CoarseGeometryOfGroupsDictionary
  §2.2). Proved here: the stabilizer of a cube permutes its finitely many vertices, so a subgroup of
  finite index in it fixes a vertex, and the edges at a vertex in one orbit of edges are indexed by
  finitely many cosets of finite vertex stabilizers;
- *convex cores* (Haglund, Theorem 2.28, as used in AGM16, proof of Theorem 6.2): if a hyperbolic
  group `G` acts properly and cocompactly on a CAT(0) cube complex `X̃`, every quasiconvex subgroup of
  `G` (CoarseGeometryOfGroupsDictionary §4.2) acts cocompactly on a nonempty convex subcomplex of
  `X̃`.

This section belongs to CATZeroCubeComplexes, Layers 6–9.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 4.2; Mathlib `SimpleGraph.mulCayley`.

**Checks.**

- For `G = ℤ²` with the single `ℤ × 0`-wall `{ℤ × ℕ, ℤ × (ℤ ∖ ℕ)}`, the dual is a line on which
  `ℤ × 0` acts trivially, and the action is not proper; adding the `0 × ℤ`-wall gives the square
  tiling and a proper cocompact action.
- Three pairwise transverse walls give a `3`-cube of the dual complex.

### 0.5 Special cube complexes

A nonpositively curved cube complex is *special* when its hyperplanes are embedded and two-sided
and do not self-osculate or inter-osculate (HW08, Definition 3.2). A group is *virtually compact
special* when a finite-index subgroup is the fundamental group of a compact special cube complex;
equivalently (`IsVirtuallyConvexInRAAG`), through the local isometry of a compact special cube
complex to a Salvetti complex (HW08, Theorem 1.1 and Remark 7.11), when a finite-index subgroup is
isomorphic to a convex subgroup (`IsConvexSubgroup`) of the right-angled Artin group
`RightAngledArtinGroup Γ` of a finite graph `Γ`, presented on the generators `of Γ v` with the
commutators of adjacent generators as `relators`: a subgroup `H` preserving a nonempty set `E` of
vertices of the Cayley graph `cayleyGraph Γ` that is convex (`IsConvexSet`: it contains the
`interval` of vertices on geodesics between any two of its points) and lies in finitely many cosets
`Hf`. A group is *large* (`IsLarge`) when a finite-index subgroup maps onto the free group of rank
two; *RFRS* (`IsRFRS`; Agol 2008, Definition 2.1) when it has a chain `G = G₀ ≥ G₁ ≥ ⋯` of
finite-index normal subgroups with trivial intersection in which each `G_{i+1}` contains the
rational derived subgroup `rationalDerivedSubgroup (G_i)`, the elements of `G_i` with a positive
power in `[G_i, G_i]`; and *virtually RFRS* (`IsVirtuallyRFRS`) when a finite-index subgroup is
RFRS. Prove:

- covers and locally convex subcomplexes of special cube complexes are special (HW08, Lemma 3.5 to
  Corollary 3.9), so virtual compact specialness passes to finite-index subgroups; a compact
  special cube complex with residually finite fundamental group has a finite cover that is special,
  C-special and has simplicial `1`-skeleton (HW08, Proposition 3.10, Lemma 3.11 and Remark 6.8);
- *virtual retracts* (HW08, proof of Theorem 7.3): for a local isometry `A → B` of compact connected
  nonpositively curved cube complexes with `B` special, C-special and of simplicial `1`-skeleton, the
  image of `π₁(A)` is a virtual retract of `π₁(B)`;
- a virtually compact special group is linear over `ℤ` (HW08, Theorem 1.1, Theorem 4.4 and Lemma
  4.5, inducing the representation from a compact special subgroup of finite index), and virtually
  RFRS (Agol 2008, Corollary 2.3 and its proof);
- *the double coset criterion* (HW08, Theorem 9.19 and Corollary 9.20): if `G` acts cocompactly on a
  locally finite CAT(0) cube complex `X̃`, a finite-index subgroup acts specially as soon as every
  hyperplane stabilizer, and every double coset of the stabilizers of two crossing hyperplanes, is
  separable; when `G` acts freely, the quotient of `X̃` by that subgroup then has a finite special
  cover (HW08, Lemma 9.12, with the covers of Proposition 3.10);
- *products of quasiconvex subgroups* (Minasyan 2006, Corollary 2.7): in a hyperbolic group all of
  whose quasiconvex subgroups are separable, the product `AB` of two quasiconvex subgroups is
  separable.

This section belongs to RightAngledArtinGroupsAndSpecialCubeComplexes, Layers 4, 5, 7 and 8; its
definition of virtual compact specialness is that of PolyhedralAndCubicalComplexesDictionary Layer 9.

*Needs:* 0.1, 0.4; CoarseGeometryOfGroupsDictionary §§4.1, 4.2; Mathlib `PresentedGroup`,
`SimpleGraph.mulCayley`, `Matrix.GeneralLinearGroup`.

**Checks.**

- `ℤ` is compact special through the convex subgroup `⟨a⟩ ≤ ℤ²` of the right-angled Artin group of
  one edge, though `⟨ab⟩ ≤ ℤ²` is not convex.
- `ZMod 2` is virtually compact special and not torsion-free, so virtual compact specialness does
  not give the torsion-freeness that compact specialness does.

### 0.6 Geometrically finite Kleinian groups

For a Kleinian group `Γ`, the *limit set* `Λ(Γ) ⊆ Ĉ` (`limitSet`) is the set of accumulation points
of orbits in `Ĉ`; *conical limit points* (`IsConicalLimitPoint`), *bounded parabolic points*
(`IsBoundedParabolicPoint`) and *geometric finiteness* (`IsGeometricallyFinite`: every limit point
is conical or bounded parabolic, Beardon–Maskit's condition) are the convergence-group notions of
CoarseGeometryOfGroupsDictionary §§5.1–5.4 for the action on `Ĉ` (Kapovich–Liu, §1). Prove:

- a non-elementary `Γ` contains a loxodromic element (Kapovich–Liu, Corollary 8.11), and two
  loxodromic elements with disjoint fixed-point sets, whose high powers generate a free group of
  rank two (Mathlib `FreeGroup.injective_lift_of_ping_pong`). Proved here: the elements moving a
  fixed point of a loxodromic `γ` into its fixed-point set form finitely many cosets of the
  stabilizers of those points, which are elementary, and a non-elementary group is covered by no
  finite union of cosets of elementary subgroups (Mathlib
  `Subgroup.exists_finiteIndex_of_leftCoset_cover`, a finite-index subgroup of an elementary group
  being elementary), so some conjugate `δγδ⁻¹` has fixed points disjoint from those of `γ`;
- fixed points of loxodromic elements are conical and parabolic fixed points are not; a conical
  limit point of a subgroup of `Γ` is a conical limit point of `Γ`, as the definition by geodesic
  rays shows (Kapovich–Liu, §1);
- elementary Kleinian groups are geometrically finite; geometric finiteness is invariant under
  conjugation and passes to finite-index subgroups and to finite-index overgroups, hence to
  commensurable subgroups; and for non-elementary `Γ` it is equivalent to the compactness modulo `Γ`
  of the part of the convex hull of `Λ(Γ)` outside a `Γ`-invariant family of disjoint horoballs at
  the parabolic fixed points (Bowditch 1995, as stated in Kapovich–Liu, Theorem 1.4; Beardon–Maskit
  1974);
- *lattices*: a Kleinian group `Γ` of finite covolume (`Subgroup.IsCofiniteKleinian`) is finitely
  generated, since it acts properly discontinuously and cocompactly on the complement in `ℍ³` of a
  `Γ`-invariant family of open horoballs with disjoint closures, a contractible space (the
  thick–thin decomposition, DK18, §12.6.3, Theorem 12.25, Lemma 12.26 and Corollary 12.27; for
  compact `ℍ³/Γ` the family is empty and this is the Švarc–Milnor lemma, DK18, Theorem 8.37), so
  the orders of its finite subgroups are bounded, each injecting into
  the quotient by a torsion-free normal subgroup of finite index (Selberg's lemma, 0.1); with the
  finite volume of `ℍ³/Γ` this makes `Γ` geometrically finite with `Λ(Γ) = Ĉ` (Kapovich–Liu,
  Theorem 1.4, (4)); a geometrically finite group has a convex fundamental polyhedron with finitely
  many faces (Bowditch 1993), whose face pairings generate it, so it is finitely generated; `ℍ³/Γ` is compact iff `Γ` has finite covolume and no parabolic
  element; a geometrically finite group has finitely many conjugacy classes of maximal parabolic
  subgroups, each virtually `ℤ` or `ℤ²` (Kapovich–Liu, Theorem 1.4, (1)), virtually `ℤ²` for a
  lattice, and for a torsion-free lattice they are the cusp groups `ℤ²` of the cusps of
  GeometricTopology §§7.3 and 7.3.1;
- *cocompact lattices*: a cocompact `Γ` acts geometrically on `ℍ³`, so it is hyperbolic with `∂Γ`
  equivariantly homeomorphic to `Ĉ` by the boundary extension of an orbit map
  (CoarseGeometryOfGroupsDictionary §§2.2, 4.3); a finitely generated `H ≤ Γ` is geometrically finite
  iff it is convex cocompact (Kapovich–Liu, Theorem 1.4, `Γ` having no parabolic element), iff its
  orbit map in `ℍ³` is a quasi-isometric embedding, iff it is quasiconvex in `Γ`
  (CoarseGeometryOfGroupsDictionary §4.2);
- *relative hyperbolicity*: for non-elementary geometrically finite `Γ` with `P` a family of
  representatives of the conjugacy classes of maximal parabolic subgroups, the action of `Γ` on
  `Λ(Γ)` is a geometrically finite convergence action with the maximal parabolic subgroups as
  peripheral subgroups, so `(Γ, P)` is relatively hyperbolic (0.2; Yaman), and `∂(Γ, P)` is
  `Γ`-equivariantly homeomorphic to `Λ(Γ)` (Bowditch 2012, §9); for a lattice, `∂(Γ, P) = Ĉ`;
- *subgroups*: for a non-elementary `H ≤ Γ`, `H` is geometrically finite iff its action on `Λ(H)` is
  a geometrically finite convergence action; and when `Γ` is geometrically finite and
  non-elementary, the homeomorphism `∂(Γ, P) ≅ Λ(Γ)` carries the limit set of `H` in `∂(Γ, P)` to
  `Λ(H)`.

This section belongs to GeometricallyFiniteKleinianGroups, Layers 2, 4 and 5.

*Needs:* 0.1, 0.2; KleinianGroups §§1.1, 1.3; GeometricTopology §§7.1, 7.3, 7.3.1;
CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 4.1, 4.2, 4.3, 5.1, 5.2, 5.3, 5.4, 6.2; Tau Ceti
`Subgroup.IsCofiniteKleinian`, `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`; Mathlib
`FreeGroup.injective_lift_of_ping_pong`, `Subgroup.exists_finiteIndex_of_leftCoset_cover`.

**Checks.**

- An infinite cyclic parabolic group is geometrically finite: its limit set is one bounded parabolic
  point.
- The fibre subgroup of a closed hyperbolic 3-manifold fibring over the circle is finitely
  generated, normal of infinite index, with limit set `Ĉ`: it is not geometrically finite, a
  geometrically finite subgroup with limit set `Ĉ` having finite covolume.

### 0.7 Walls of quasi-Fuchsian surface subgroups

Let `Γ` be a torsion-free lattice, with a `Γ`-invariant family of disjoint open horoballs at its
parabolic fixed points and a base point `o` at distance at least `1` from them. For a
quasi-Fuchsian subgroup `H ≤ Γ` with `Ω(H) = Δ₊ ⊔ Δ₋`, let `Z` be the convex hull of `Λ(H)`, let
`ψ : ℍ³ ∖ Z → Ĉ` send `x` to the endpoint of the ray from its nearest point in `Z` through `x`, let
`O_± = ψ⁻¹(Δ_±)`, and let `U = {g | g o ∈ O₊ ∪ Z}` and `V = {g | g o ∈ O₋ ∪ Z}`. Prove:

- *ubiquity and separation* (Bergeron–Wise, Proposition 5.1 and Corollary 5.2, for cocompact `Γ`;
  Kahn–Wright, Theorem 1.1, for `Γ` with parabolic elements): for distinct `z, w ∈ Ĉ` there is a
  closed quasi-Fuchsian surface subgroup `H` with `z`, `w` in different components of `Ω(H)`;
- *walls*, proved here: for every closed round disc `N ⊆ Ω(H)`, `ψ` maps the open half-space over `N`
  into `N`, `Z` lying in the complementary half-space; `O₊`, `O₋` are disjoint open `H`-invariant
  sets covering `ℍ³ ∖ Z`; `{U, V}` is an `H`-wall of `Γ` (0.4), `U ∩ V` being `H`-finite because the
  part of `Z` outside the horoballs is `H`-cocompact (0.6); and, `∂(Γ, P) = Ĉ` (0.6), the limit set of
  `U` contains `Δ₊` and misses `Δ₋`, and symmetrically for `V`. For a closed `H` and a cusp group
  `P`, every translate of the wall restricts to `P` with one side finite;
- *undistortion* (Hruska, Corollary 1.6): a geometrically finite subgroup of `Γ` is undistorted;
- *strips and peripheral walls*, proved here: if `P` is a cusp group fixing `∞` and `H ∩ P = ⟨a⟩`
  with `a : z ↦ z + v_a`, then `Λ(H) ∖ {∞}` lies in a strip parallel to `v_a`, `∞` being a bounded
  parabolic point of rank one of `H`, the two complementary half-planes lie in different
  components of `Ω(H)`, and the `P`-translates of the restriction of the wall `{U, V}` to `P` are, up
  to finite Hausdorff distance, half-plane walls of the lattice `P` along lines parallel to `v_a`; if
  two such subgroups `H_α`, `H_β` meet `P` in the directions of two different slopes, the walls of
  all their translates restricted to `P`, or to a conjugate `gPg⁻¹`, give a proper action of `P` on
  the dual cube complex (0.4, properness);
- *Cooper–Futer, Theorem 7.3*: for a cusp group `P` and a slope `α` of `P`, with `P_α` the infinite
  cyclic subgroup of `P` in the direction `α`, there is a quasi-Fuchsian `H ≤ Γ`, the group of a
  finite-area hyperbolic surface with at least one puncture, with `H ∩ P` a nontrivial subgroup of
  `P_α` and every parabolic element of `H` conjugate in `Γ` into `P_α`;
- *restrictions of these walls*, proved here: for such an `H`, a translate of its wall whose
  stabilizer meets a conjugate `γP′γ⁻¹` of a cusp group trivially restricts to that conjugate, and to
  every coset `P′b`, with one side finite, the fixed point `ξ` of `P′` lying outside `Λ(H)` (a limit
  point of the geometrically finite `H` is parabolic for `H` or conical for `Γ`, and parabolic fixed
  points of `Γ` are not conical, 0.6), so that all but finitely many `p o` lie over a round disc about
  `ξ` in one component of `Ω(H)`; otherwise it restricts, up to finite Hausdorff distance, to a
  half-plane wall along a line in the direction of the conjugate of `α`.

This section belongs to SurfaceSubgroupsOfHyperbolicThreeManifolds, Layers 7 and 11.

*Needs:* 0.2, 0.4, 0.6; GeometricTopology §§7.1, 7.3, 7.3.1; Tau Ceti
`Subgroup.IsTorsionFreeKleinian`.

**Checks.**

- With walls of one slope `α` only, the action of `P ≅ ℤ²` is not proper: only boundedly many
  restricted walls separate `1` from a power of an element of `P_α`.
- For a Fuchsian `H` with `Λ(H) = ℝ ∪ {∞}`, `Z` is the vertical half-plane over `ℝ` and `O_±` are the
  half-spaces `±Im w > 0`.

### 0.8 Closed hyperbolic 3-manifold groups are virtually compact special

Prove, for a cocompact lattice `Γ ≤ PSL(2, ℂ)`, torsion allowed: `Γ` is hyperbolic, virtually
compact special, linear over `ℤ`, large and virtually RFRS, and every geometrically finite subgroup
of `Γ` is separable. Route: Selberg's lemma (0.1) gives a torsion-free normal `Γ₀` of finite index,
a cocompact lattice (Tau Ceti `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`)
and the fundamental group of the closed orientable hyperbolic 3-manifold `ℍ³/Γ₀`; `Γ₀` acts freely
and cocompactly on a CAT(0) cube complex (Bergeron–Wise, Theorem 5.3, through Kahn–Markovic's
surfaces and their boundary criterion, Theorem 1.4; Agol, Theorem 9.3); a finite-index subgroup of
`Γ₀` acts specially (Agol, Theorem 1.1), so `Γ₀` is virtually compact special; `Γ₀` is
non-elementary, its boundary being `Ĉ` (0.6), so it is linear and large and its quasiconvex
subgroups are separable (Agol, Corollary 1.2); it is virtually RFRS (0.5); geometrically finite
subgroups are quasiconvex (0.6); and each property passes from `Γ₀` to `Γ` (0.1, 0.5).

This section belongs to CubulatedHyperbolicGroupsAreVirtuallySpecial, Layer 14.

*Needs:* 0.1, 0.4, 0.5, 0.6; Tau Ceti `Subgroup.IsCofiniteKleinian`,
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`.

**Checks.**

- `PSL(2, ℤ[i])` has parabolic elements and is excluded: it contains `ℤ²` and is not hyperbolic.

### 0.9 The subgroup dichotomy and Grushko factors

A subgroup `H` of a Kleinian group `Γ` is a *virtual fibre subgroup* when there are a finite-index
`Γ₀ ≤ Γ` and a finitely generated `K ⊴ Γ₀` with `Γ₀/K ≅ ℤ` and `K ≤ H` of finite index. Prove:

- *the subgroup dichotomy* (Canary's survey, Corollary 8.1, from the tameness theorem and Canary's
  covering theorem): if `Γ` is a torsion-free lattice, every finitely generated `H ≤ Γ` is
  geometrically finite or a virtual fibre subgroup, and not both;
- *the embedding theorem* (Morgan 1984, as used in Agol, proof of Corollary 9.4): every finitely
  generated, torsion-free, freely indecomposable Kleinian group is isomorphic to a subgroup of a
  torsion-free lattice; so for every finitely generated torsion-free Kleinian group `Γ` and every
  Grushko decomposition `Γ ≅ G₁ ∗ ⋯ ∗ G_p ∗ F_q` (Tau Ceti `TauCeti.GrushkoDecomposition`;
  FreeGroupsAndLimitGroups §4.11) each `G_j` is isomorphic to a subgroup of a torsion-free lattice.

This section belongs to TamenessAndTheCoveringTheorem, Layers 8 and 10.

*Needs:* 0.6; FreeGroupsAndLimitGroups §4.11; GeometricTopology §§7.1, 7.3; Tau Ceti
`TauCeti.GrushkoDecomposition`, `Subgroup.IsCofiniteKleinian`.

**Checks.**

- For a fibred `ℍ³/Γ` with fibre `S`, `π₁(S)` is a virtual fibre subgroup with `Γ₀ = Γ` and is not
  geometrically finite; `Γ` itself is geometrically finite and not a virtual fibre subgroup.

### 0.10 Orbifold Dehn fillings

Let `M` be an orientable cusped finite-volume hyperbolic 3-manifold with compact core `M̄`, boundary
tori `T_1, …, T_m` with meridians and longitudes `μ_i`, `λ_i`, and `π₁(M̄) ≅ Γ` (GeometricTopology
§§7.3, 7.3.1). Prove (Thurston's notes, §§4.4–4.5 and 5.8, the orbifold form of the hyperbolic Dehn
surgery theorem): there are finite sets `E_i ⊆ ℤ² ∖ {0}` such that for every choice of
`c_i = n_i(p_i, q_i) ∉ ±E_i`, `(p_i, q_i)` primitive and `n_i ≥ 1`, the holonomy of a hyperbolic
cone-manifold structure on the filling of `M̄` along the slopes `p_i μ_i + q_i λ_i`, with cone angle
`2π/n_i` along the core circles, is a cocompact Kleinian group
`Γ_c ≅ π₁(M̄)/⟪(μ_i^{p_i} λ_i^{q_i})^{n_i}⟫`, torsion-free iff every `n_i = 1`. Route: the
deformation space of incomplete structures near the complete one, parametrized by generalized Dehn
surgery coefficients (Thurston's notes, Theorem 5.8.2), whose metric completion at a coefficient
`n_i(p_i, q_i)` adds the quotient of the axis of the peripheral holonomy with cone angle `2π/n_i`.

This section belongs to GeometricConvergenceOfHyperbolicManifolds, Layer 4.

*Needs:* GeometricTopology §§5.2, 7.1, 7.3, 7.3.1; Tau Ceti `Subgroup.IsCofiniteKleinian`.

**Checks.**

- For the figure-eight knot complement the slope `(1, 0)` is exceptional (its filling is `S³`), yet
  `c = n(1, 0)` with `n` large gives a closed hyperbolic orbifold with underlying space `S³` and the
  knot as cone locus of angle `2π/n`; `(1, 0)`, `(2, 0)` and `(3, 0)` lie in every admissible `E`,
  the orbifolds of angles `2π`, `π` and `2π/3` not being hyperbolic.

### 0.11 Virtual Haken for Seifert fibred spaces

Prove: a closed orientable irreducible Seifert fibred 3-manifold with infinite fundamental group has
a finite cover with positive first Betti number, and is virtually Haken. Route: a finite cover is a
circle bundle over a closed orientable surface `F` (Scott, Lemmas 3.1, 3.2 and 3.7, the base
orbifold being good when `π₁` is infinite); if `F` has genus `g ≥ 1`, its fundamental group maps onto
`π₁(F)` and `b₁ ≥ 2g`; if `F = S²`, the fundamental group is finite unless the bundle is
`S² × S¹`, which is not irreducible, while finite covers of an irreducible orientable 3-manifold
with infinite `π₁` are irreducible: they are aspherical (GeometricTopology §8.1), so an embedded
sphere is null-homotopic and bounds a homotopy ball (Morgan–Tian, proof of Claim 18.8, in
SingularRicciFlows §7.2), which is a ball by the Poincaré conjecture (GeometricTopology §8.6); with
`b₁ > 0` the cover is Haken (GeometricTopology §8.3).

This section belongs to SeifertFiberedSpaces, Layer 7.

*Needs:* GeometricTopology §§8.1, 8.3, 8.4, 8.6; SingularRicciFlows §7.2; Tau Ceti
`TauCeti.IsSeifertFibered`, `TauCeti.IsVirtuallyHaken`; Mathlib `Abelianization`,
`FundamentalGroup`.

**Checks.**

- `Σ(2, 3, 7)` has `b₁ = 0` and infinite `π₁`; its cover pulled back from the `PSL(2, 7)` cover of
  the base orbifold `S²(2, 3, 7)` is a circle bundle over the closed surface of genus `3`, with
  `b₁ ≥ 6`.

### 0.12 Agol's virtual fibering criterion

Prove:

- (Agol 2008, Theorem 5.1, with infinite `π₁`): a compact connected orientable irreducible
  3-manifold `M` with empty or toral boundary whose fundamental group is infinite and virtually RFRS
  (0.5) is virtually fibred (`TauCeti.IsVirtuallyFibered`);
- (AFW, Propositions 8.12 and 8.14, after Agol 2008, Theorem 7.2): if moreover the interior of `M`
  is a finite-volume hyperbolic manifold, then for every `k` some finite cover of `M` has a Thurston
  norm ball with at least `k` fibred faces, no two of them equal or opposite.

This section belongs to VirtualFibering, Layers 5 and 6.

*Needs:* 0.5; GeometricTopology §§7.3, 8.1, 8.3; Tau Ceti `TauCeti.IsVirtuallyFibered`,
`TauCeti.FibersOverCircle`, `TauCeti.IsFiniteCover`.

**Checks.**

- `S³` and `ℝP³` are irreducible with virtually RFRS `π₁`, trivial or `ℤ/2`, and are not virtually
  fibred: infinite `π₁` is needed.
- `Σ₂ × S¹` has virtually RFRS `π₁` and every finite cover is a product `Σ × S¹`, whose norm ball has
  exactly two faces: the hyperbolic hypothesis is needed in the second item.

### Examples

Free groups and free products as LERF groups; `ℤ²` relative to itself and `F(a, b)` relative to a
maximal cyclic subgroup as relatively hyperbolic pairs; the square tiling of the plane as the dual
of the coordinate walls of `ℤ²`; the figure-eight knot group as a lattice with one cusp group, with
its fibre group as a virtual fibre subgroup.

### Dependencies

0.1 needs BallQuotientsAndComplexHyperbolicLattices §6.3 and FreeGroupsAndLimitGroups §§2.11 and
4.11; 0.2 needs CoarseGeometryOfGroupsDictionary §§1.4, 3.2, 5.4 and 6.2; 0.3 needs 0.1 and 0.2;
0.4 needs CoarseGeometryOfGroupsDictionary §§1.4, 2.2 and 4.2; 0.5 needs 0.1, 0.4 and
CoarseGeometryOfGroupsDictionary §§4.1 and 4.2; 0.6 needs 0.1, 0.2, KleinianGroups §§1.1 and 1.3,
GeometricTopology §§7.1, 7.3 and 7.3.1 and CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 4.1–4.3,
5.1–5.4 and 6.2; 0.7 needs
0.2, 0.4, 0.6 and GeometricTopology §§7.1, 7.3 and 7.3.1; 0.8 needs 0.1, 0.4, 0.5 and 0.6; 0.9 needs
0.6, FreeGroupsAndLimitGroups §4.11 and GeometricTopology §§7.1 and 7.3; 0.10 needs
GeometricTopology §§5.2, 7.1, 7.3 and 7.3.1; 0.11 needs GeometricTopology §§8.1, 8.3, 8.4 and 8.6
and SingularRicciFlows §7.2; 0.12 needs 0.5 and GeometricTopology §§7.3, 8.1 and 8.3.

## Layer 1: virtual properties and finite covers

### 1.1 Virtual properties of groups

Define `b₁(G)` and `vb₁(G)` (Conventions) and, for a predicate `Q` on groups, *virtually `Q`*:
some finite-index subgroup satisfies `Q`. Prove:

- `b₁(G) ≥ n` iff `Hom(G, ℤ)` contains `n` linearly independent homomorphisms; for finitely
  generated `G`, `b₁(G)` is the `ℚ`-dimension of `H₁(G; ℚ)`, through Mathlib's `Abelianization`;
- `b₁(K) ≥ b₁(G)` for finite-index `K ≤ G` (restriction of a surjection to `ℤⁿ` has finite-index
  image, again of rank `n`); hence `vb₁` is invariant under passing to finite-index subgroups and
  overgroups, and under isomorphism;
- a large group has `vb₁ = ∞` (`IsLarge.hasInfiniteVirtualBettiNumber`): finite-index subgroups of
  the free group `F₂` have unbounded rank (Schreier's formula, Mathlib `Group.rank` with
  FreeGroupsAndLimitGroups §2.11), and their preimages in the finite-index subgroup surjecting onto
  `F₂` surject onto free abelian groups of unbounded rank;
- largeness, being linear over `ℤ`, residual finiteness, LERF, virtual RFRS and virtual compact
  specialness pass to finite-index overgroups (for linearity, induce the representation:
  `G ↪ GL(n[G : K], ℤ)`) and to finite-index subgroups (for largeness, `IsLarge.subgroup`:
  intersect the subgroup surjecting onto `F₂` with the given one: the image is of finite index in
  `F₂`, hence free of rank at least two, and surjects onto `F₂`; for virtual compact specialness,
  covers of compact special cube complexes are compact special, 0.5); hyperbolicity passes to and
  from finite-index subgroups, by quasi-isometry invariance: a finite-index subgroup acts
  geometrically on a Cayley graph of the group, so it is quasi-isometric to the group
  (CoarseGeometryOfGroupsDictionary §§2.2 and 4.3), and hyperbolicity of geodesic spaces is a
  quasi-isometry invariant (DK18, Corollary 11.43, as cited in CoarseGeometryOfGroupsDictionary
  §4.1);
- a large group is not virtually solvable.

*Needs:* 0.1, 0.5; CoarseGeometryOfGroupsDictionary §§2.2, 4.1, 4.3; FreeGroupsAndLimitGroups
§2.11; Mathlib `Abelianization`, `Subgroup.FiniteIndex`, `Subgroup.fg_of_index_ne_zero`.

**Checks.**

- `vb₁(ℤ²) = 2`, `vb₁(F₂) = ∞`; the Klein bottle group has `b₁ = 1` and `vb₁ = 2`, through `ℤ²`.
- A finite group has `vb₁ = 0` and is not large; `ℤ` and `ℤ²` have `vb₁ = 1, 2` and are not
  large, being solvable.
- The Heisenberg group has `b₁ = 2` and `vb₁ = 2`: every finite-index subgroup is again a lattice
  in the Heisenberg Lie group, with abelianization of rank two.

### 1.2 Finite covers and finite-index subgroups

Let `M` be a connected, locally path-connected, semilocally simply connected space with base
point `x`. Prove:

- connected finite covers of `M`, up to isomorphism over `M`, correspond to conjugacy classes of
  finite-index subgroups of `π₁(M, x)`, the degree being the index: the pointed classification of
  connected covers by their recovered subgroups, from Tau Ceti's connected-cover monodromy theory
  (`TauCeti.ConnectedCoveringSpace` and its transitive monodromy functor) as the completed
  UniversalCovers roadmap assembles it; a cover of a cover of finite degree is a finite cover
  (`TauCeti.IsFiniteCover.comp`);
- for `p : N → M` a finite cover of a smooth or topological 3-manifold, `N` is a 3-manifold of the
  same kind, compact iff `M` is, and the pullback of a complete hyperbolic metric of finite volume
  is complete, hyperbolic and of finite volume, the volume multiplied by the degree; so finite
  covers of closed (finite-volume) hyperbolic 3-manifolds are closed (finite-volume) hyperbolic.
  Route, proved here: charts of `N` are lifted through the local homeomorphism `p`, with smooth
  transition maps when those of `M` are; the metric is pulled back through the local
  diffeomorphism `p`, so it is again of constant curvature `-1`; completeness follows by lifting
  paths, a Cauchy sequence in `N` projecting to a convergent one in `M` and converging in an evenly
  covered neighbourhood of the limit; the volume is computed over evenly covered sets, each with
  exactly `deg p` sheets of the same volume;
- `TauCeti.IsVirtuallyHaken` and `TauCeti.IsVirtuallyFibered` pass from a finite cover to the
  base (`TauCeti.IsVirtuallyHaken.of_isFiniteCover`, and its analogue for `IsVirtuallyFibered`
  through `TauCeti.IsFiniteCover.comp`);
- the orientation double cover of a non-orientable smooth manifold (DifferentialGeometry Layer 2) is
  a connected orientable finite cover of degree two. Throughout, the *orientable cover* `M'` of a
  connected manifold `M` is its orientation double cover when `M` is non-orientable and `M` itself
  when `M` is orientable (the orientation double cover of an orientable `M` is `M ⊔ M`,
  disconnected); asphericity passes to and from finite covers, since homotopy groups in degrees at
  least two agree.

*Needs:* Tau Ceti `TauCeti.IsFiniteCover`, `TauCeti.IsFiniteCover.comp`,
`TauCeti.IsVirtuallyHaken.of_isFiniteCover`, `TauCeti.IsVirtuallyFibered`,
`TauCeti.IsFiniteVolumeHyperbolic`; DifferentialGeometry Layer 2; Mathlib `IsCoveringMap`,
`FundamentalGroup`, `HomotopyGroup`.

**Checks.**

- `S³` has no nontrivial connected finite cover, its `π₁` being trivial; `ℝP³` has exactly `S³`.
- Every connected finite cover of `S² × S¹` is `S² × S¹`: finite-index subgroups of `ℤ` are `nℤ`,
  and the corresponding cover is `S² × S¹` again.
- The orientation double cover of `K × S¹`, `K` the Klein bottle, is `T³`.

### 1.3 Fibrations and Betti numbers

Fibring over the circle is `TauCeti.FibersOverCircle`: a homeomorphism with a mapping torus
`(F × ℝ)/ℤ`, `n` acting by `(y, t) ↦ (φⁿ y, t + n)`, for a nonempty space `F` that need not be a
surface. Prove:

- a compact connected manifold `M` that fibres over the circle has `π₁(M, x)` surjecting onto `ℤ`,
  so `b₁(π₁(M)) ≥ 1`. Proved here: compose the homeomorphism with the projection `[(y, t)] ↦ t` to
  `ℝ/ℤ`, whose fundamental group is `ℤ` (Mathlib `AddCircle.windingNumberIso`). If the image of
  `π₁(M, x)` were trivial, the projection would lift to a map `M → ℝ` (Mathlib
  `IsCoveringMap.existsUnique_continuousMap_lifts_of_range_le`), which on the image of each line
  `{y} × ℝ` differs from `t` by a constant integer, hence is unbounded, against compactness; so the
  image is `nℤ` with `n ≠ 0`;
- a compact connected virtually fibred manifold `M` has `vb₁(M) ≥ 1`: a connected finite cover is
  compact and fibres, and its fundamental group has finite index in `π₁(M)` (§1.2);
- a closed orientable irreducible 3-manifold `M` with `b₁(π₁(M)) ≥ 1` is Haken in the sense of
  `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`: its first homology is infinite, so
  GeometricTopology §8.3 gives a bicollared incompressible surface with infinite fundamental group,
  closed because `M` is;
- for a compact 3-manifold `M̄` with boundary that fibres over the circle, the interior `int M̄`
  fibres over the circle, and a finite cover of `M̄` restricts to a finite cover of `int M̄`. Proved
  here: under a homeomorphism of `M̄` with the mapping torus of `φ : F → F`, the boundary of `M̄`
  corresponds to the image of `B × ℝ` for the closed `φ`-invariant set `B ⊆ F` of the `y` such that
  `(y, 0)` has no neighbourhood in `F × ℝ` homeomorphic to `ℝ³`, the quotient map being an open
  embedding on each `F × (s − ½, s + ½)` and the translations of `ℝ` and `φ × (t ↦ t + 1)` being
  homeomorphisms of `F × ℝ`; so `int M̄` is homeomorphic to the mapping torus of the restriction of
  `φ` to `F ∖ B`, which is nonempty since `M̄` has interior points; and the preimage of `int M̄` under
  a covering map, a local homeomorphism, is the interior of the cover.

*Needs:* §§1.1, 1.2; GeometricTopology §8.3; Tau Ceti `TauCeti.FibersOverCircle`,
`TauCeti.MappingTorus`, `TauCeti.IsVirtuallyFibered`,
`TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`; Mathlib `AddCircle.windingNumberIso`,
`IsCoveringMap.existsUnique_continuousMap_lifts_of_range_le`.

**Checks.**

- *Compactness is needed.* `ℝ³` is homeomorphic to the mapping torus of the shift
  `(y, k) ↦ (y, k + 1)` of `ℝ² × ℤ`, through `((y, k), t) ↦ (y, t − k)`, so `ℝ³` fibres over the
  circle and is virtually fibred through the identity cover, while `π₁(ℝ³)` is trivial and
  `vb₁(ℝ³) = 0`.
- *Irreducibility is needed.* `S² × S¹` is closed and orientable with `b₁ = 1`, and it is not
  Haken: it is not irreducible, `S² × pt` bounding no ball.
- `T³` fibres with fibre `T²`, has `b₁ = 3`, and is Haken.
- The figure-eight knot exterior fibres with fibre a compact once-holed torus `F`; here `B = ∂F`,
  and the interior is the mapping torus of the induced Anosov map of the open punctured torus.

### Dependencies

1.1 needs 0.1, 0.5, CoarseGeometryOfGroupsDictionary §§2.2, 4.1 and 4.3, FreeGroupsAndLimitGroups
§2.11 and Mathlib's abelianization; 1.2 needs DifferentialGeometry Layer 2, Mathlib's covering
space theory and Tau Ceti's finite covers, virtual Haken and virtual fibering predicates; 1.3 needs
1.1, 1.2, GeometricTopology §8.3 and Mathlib's lifting criterion for covering maps.

## Layer 2: hyperbolic 3-manifolds and Kleinian groups

### 2.1 Hyperbolic 3-manifolds as quotients

Prove:

- an orientable complete hyperbolic 3-manifold `M` is isometric to `ℍ³/Γ` for a torsion-free
  Kleinian group `Γ ≅ π₁(M)` (GeometricTopology §7.1, the developing map; orientability puts `Γ` in
  `PSL(2, ℂ)`), unique up to conjugation in `PSL(2, ℂ)` among orientation-preserving identifications
  and up to conjugation in `Isom(ℍ³) = PSL(2, ℂ) ⋊ ℤ/2` in general; `M` has finite volume iff `Γ` is
  a lattice, and is compact iff `Γ` is a cocompact lattice (0.6);
- conversely, for a torsion-free lattice `Γ`, `ℍ³/Γ` is an orientable finite-volume hyperbolic
  3-manifold;
- an orientable cusped finite-volume hyperbolic 3-manifold `M` is the interior of a compact
  connected orientable 3-manifold `M̄`, its *compact core*, whose boundary is a nonempty union of
  tori (GeometricTopology §7.3); `M̄` is irreducible, a sphere in `M̄` being isotopic into
  `int M̄ ≅ M`, which is irreducible (GeometricTopology §7.3); `π₁(M̄) ≅ Γ`, and the boundary tori
  are incompressible, their fundamental groups giving the maximal parabolic subgroups up to
  conjugacy (GeometricTopology §7.3.1; 0.6);
- `M` and `M̄` are aspherical, `Γ` is infinite and torsion-free and not virtually solvable (a
  lattice is non-elementary and contains a free group of rank two, 0.6), and closed hyperbolic
  manifolds are irreducible (GeometricTopology §7.3).

*Needs:* §1.2; 0.6; GeometricTopology §§7.1, 7.3, 7.3.1; Mathlib
`FreeGroup.injective_lift_of_ping_pong`.

**Checks.**

- The Weeks manifold is `ℍ³/Γ` with `Γ` a cocompact torsion-free lattice and `b₁ = 0`.
- The figure-eight knot complement is `ℍ³/Γ` with `Γ` of index 12 in `PSL(2, 𝒪₋₃)`, a lattice
  with one conjugacy class of maximal parabolic subgroups, isomorphic to `ℤ²`.
- `PSL(2, ℤ[i])` is a lattice with torsion; it is not the group of a manifold, and its torsion-free
  finite-index subgroups are.

### 2.2 Geometrically finite equals relatively quasiconvex

Let `Γ` be a non-elementary geometrically finite Kleinian group, for instance a lattice (0.6), with
peripheral structure `P`, so that `(Γ, P)` is relatively hyperbolic (0.6). Prove (Hruska, Corollary
1.3, in the case of `ℍ³`): a subgroup `H ≤ Γ` is geometrically finite iff it is relatively
quasiconvex in `(Γ, P)`. For cocompact `Γ`, `P` is empty and this is the cocompact item of 0.6
(geometrically finite equals quasiconvex). Route, assembled here:

- for non-elementary `H`, 0.6 identifies geometric finiteness of `H` with the action of `H` on its
  limit set in the Bowditch boundary `∂(Γ, P) ≅ Λ(Γ)` being a geometrically finite convergence
  action; this is Hruska's definition QC-1, equivalent to relative quasiconvexity by 0.2;
- elementary `H` are geometrically finite (0.6) and relatively quasiconvex: finite subgroups and
  subgroups of conjugates of members of `P` by 0.2, and a virtually cyclic group generated up to
  finite index by a loxodromic element because it is undistorted (0.2) and finitely generated
  undistorted subgroups are relatively quasiconvex (0.2).

Deduce: geometrically finite subgroups of `Γ` are finitely generated (the members of `P` are
slender, 0.2); the intersection of two geometrically finite subgroups is geometrically finite
(Hruska, Corollary 9.5, in 0.2); a subgroup commensurable with a geometrically finite subgroup is
geometrically finite (0.6), hence so is a subgroup containing a relatively quasiconvex subgroup
with finite index.

*Needs:* §2.1; 0.2, 0.6.

**Checks.**

- The peripheral `ℤ²` of the figure-eight knot group is geometrically finite and relatively
  quasiconvex; the fibre group, free of rank two, is neither: its limit set is `Ĉ` while it has
  infinite index.
- A cyclic parabolic subgroup `⟨μ⟩` of a cusp group is relatively quasiconvex but not fully
  relatively quasiconvex.

### 2.3 Virtually cyclic peripheral subgroups

Let `(G, P)` be relatively hyperbolic with `G` finitely generated and every member of `P`
virtually cyclic. Prove: `G` is hyperbolic (0.2), and every relatively quasiconvex `H ≤ G` is
quasiconvex. Route:

- `H` is finitely generated (0.2, Hruska, Corollary 9.2: virtually cyclic groups are slender);
- every infinite `H ∩ gP_ig⁻¹` is an infinite subgroup of a virtually cyclic group, hence of finite
  index in `gP_ig⁻¹`, so `H` is fully relatively quasiconvex (0.2);
- a finitely generated fully relatively quasiconvex subgroup is undistorted (0.2, the fully
  relatively quasiconvex case of Hruska, Theorem 10.5), and in the hyperbolic group `G` undistorted
  subgroups are quasiconvex (CoarseGeometryOfGroupsDictionary §4.2).

*Needs:* 0.2; CoarseGeometryOfGroupsDictionary §4.2.

**Checks.**

- For `P` empty, relatively quasiconvex means quasiconvex and the statement is Short's theorem that
  quasiconvex subgroups of hyperbolic groups are undistorted, in agreement with
  CoarseGeometryOfGroupsDictionary §4.2.
- *Virtually cyclic is needed for fullness.* In `ℤ²` relative to itself, `⟨(1, 0)⟩` is relatively
  quasiconvex and not full, and `ℤ²` is not hyperbolic.
- In `F(a, b)` relative to `(⟨a⟩)`, the subgroup `⟨a², b⟩` is relatively quasiconvex, full
  (`⟨a²⟩` has index two in `⟨a⟩`) and quasiconvex.

### 2.4 Relative cocompactness for hemiwallspaces

This section belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12 (relative cubulation),
whose §12.1 states it.

For a wallspace `(G, V)`, a *hemiwallspace* is a set `U` of halfspaces containing at least one
halfspace of each wall (HW14, Definition 3.18). Its dual `C(U)` has as `0`-cubes the sets of
pairwise intersecting halfspaces of `U` containing exactly one halfspace of each wall, cubes being
added as in Sageev's construction (HW14, Construction 3.21). Prove: `C(U)` is isomorphic to the
cube complex dual to the wallspace `Ü` of the walls both of whose halfspaces lie in `U`, the walls
with only one halfspace in `U` contributing no hyperplane (HW14, Remark 3.22, Lemma 3.23); and
`C(U)` is a convex subcomplex of the dual `C(V)` (HW14, Lemma 3.24, since every halfspace of a
vertex on a geodesic between two vertices of `C(U)` is a halfspace of one of them). For `P ⊆ G`,
`U*(P)` is the hemiwallspace of the halfspaces `U` with `U ∩ N_r(P)` of infinite diameter for some
`r` (HW14, Definition 7.4), and `C*(P) = C(U*(P))`.

Prove HW14, Theorem 7.10 (1): for `(G, P)` relatively hyperbolic and finitely many finitely
generated relatively quasiconvex subgroups with chosen walls, the dual cube complex `X` satisfies
`X = GK ∪ ⋃ g C*(P_i)` for a compact `K`, with `g C*(P_i) ∩ g′ C*(P_j) ⊆ GK` unless
`gP_i = g′P_j`. Route (HW14, proof of Theorem 7.10): walls map finite-to-one to cosets of the wall
stabilizers, and transverse walls give `D`-close cosets (HW14, Lemma 2.8); a maximal family of
pairwise transverse walls either has cosets with a common point within `M` of all of them, giving
finitely many orbits of such cubes, or, by the close-cosets item of 0.3 (HW09, Theorem 8.9), a
unique peripheral coset `bP` whose `R`-neighbourhood meets every coset of the family in an unbounded
set, so that the cube lies in `b C*(P)`; uniqueness up to `GK` is HW09, Proposition 7.8 (0.3) with
HW14, Lemma 7.9; and HW14, Proposition 7.6 assembles the two.

*Needs:* 0.2, 0.3, 0.4.

### 2.5 The relative boundary criterion

This section belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12 (relative cubulation),
whose §12.3 states it; it stands here because its route uses §2.4.

Let `(G, P)` be relatively hyperbolic (0.2), and for `W ⊆ G` let `ΛW ⊆ ∂(G, P)` be the set of
accumulation points of `W`, placed at depth `0` in the cusped space. Prove Bergeron–Wise, Theorem
6.1, in wall form: suppose that for every two distinct points `u, v ∈ ∂(G, P)` there are an
undistorted subgroup `H` and an `H`-wall `{U, V}` (0.4) with `u ∈ ΛU ∖ ΛV` and `v ∈ ΛV ∖ ΛU`, and that
each maximal parabolic subgroup acts properly on the cube complex dual to its intersections with
finitely many such walls. Then finitely many such walls give a proper action of `G` on the dual
cube complex. Route (Bergeron–Wise, §6, with §2.4 in place of their Proposition 6.2): by their
Lemmas 6.4 and 6.5, `G` acts properly once each maximal parabolic subgroup acts properly on its
peripheral subcomplex and every loxodromic element satisfies their axis separation condition
(HW14, Theorem 5.5); Bowditch's relative accessibility (Bowditch 2012, Propositions 10.1 and 10.2,
cited by Bergeron–Wise as [Bow99b]) splits `G` over finite subgroups so that the limit sets of the
vertex groups are the components of `∂(G, P)`, which separates the loxodromic elements whose fixed
points lie in different components; for distinct non-parabolic points of one component their Lemma
6.6 gives a third point completing a triple in the thick part of the space of distinct triples,
which finitely many of the given walls cover. The open sets `∂(G, P) ∖ ΛV` and `∂(G, P) ∖ ΛU` take
the place of Bergeron–Wise's components of `∂G ∖ ∂H`.

*Needs:* §2.4; 0.2, 0.4; CoarseGeometryOfGroupsDictionary §§3.2, 5.4.

**Checks.**

- For `P = ∅` the criterion is Bergeron–Wise's Theorem 1.4 in wall form.
- For `ℤ²` relative to `(ℤ²)`, `∂(G, P)` is one point, so the separation hypothesis is vacuous and
  the criterion reduces to the peripheral hypothesis, which the two coordinate walls meet.

### Dependencies

2.1 needs 1.2, 0.6 and GeometricTopology §§7.1, 7.3 and 7.3.1; 2.2 needs 2.1, 0.2 and 0.6; 2.3
needs 0.2 and CoarseGeometryOfGroupsDictionary §4.2; 2.4 needs 0.2, 0.3 and 0.4; 2.5 needs 2.4, 0.2,
0.4 and CoarseGeometryOfGroupsDictionary §§3.2 and 5.4.

## Layer 3: closed hyperbolic 3-manifolds

### 3.1 Virtual compact specialness

Let `Γ` be a cocompact lattice, torsion allowed. Consume (0.8; Bergeron–Wise, Theorem 5.3, with
Agol, Theorem 1.1): `Γ` is hyperbolic, virtually compact special, linear over `ℤ`, large and
virtually RFRS, and every geometrically finite subgroup of `Γ` is separable. Deduce:

- `vb₁(Γ) = ∞` (§1.1);
- there is a finite-index `Γ₀ ≤ Γ`, the fundamental group of the C-special cover with simplicial
  1-skeleton (0.5) of a compact special cube complex whose group has finite index in `Γ`, in which
  every geometrically finite subgroup `Q ≤ Γ₀` is a virtual retract of `Γ₀`. Route: `Γ₀` is a
  cocompact lattice (Tau Ceti `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`),
  so `Q` is quasiconvex in `Γ₀` (0.6), hence acts cocompactly on a convex subcomplex (0.4), giving a
  local isometry from a compact complex with group `Q`, and 0.5 makes `Q` a virtual retract;
- products `H₁H₂` of geometrically finite subgroups are separable (Minasyan's theorem, 0.5, every
  geometrically finite subgroup of the hyperbolic group `Γ` being quasiconvex and separable);
- for a closed hyperbolic 3-manifold `M`, possibly non-orientable, `π₁(M)` contains the
  torsion-free cocompact lattice `π₁(M')` of its orientable cover with index at most two (§§1.2,
  2.1), so it is hyperbolic, virtually compact special, linear over `ℤ`, large and virtually RFRS,
  with `vb₁ = ∞` (§1.1). The subgroup statements are made for `π₁(M')` only, geometric finiteness
  being defined for Kleinian groups.

*Needs:* §§1.1, 1.2, 2.1; 0.4, 0.5, 0.6, 0.8; Tau Ceti
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`.

**Checks.**

- The Weeks manifold has `b₁ = 0` but `vb₁ = ∞`.
- A fibre subgroup `K ⊴ Γ₀` (`Γ₀/K ≅ ℤ`) of a fibred closed hyperbolic manifold is not a virtual
  retract: for a retraction `r : Γ₁ → K` from a finite-index `Γ₁ ≥ K`, the kernel of `r` on
  `Γ₁ ∩ Γ₀` is infinite cyclic, normal, and meets the normal subgroup `K` trivially, so it
  commutes with `K`, giving `ℤ²` in a cocompact lattice. This is consistent with the
  second item, the fibre group not being geometrically finite.

### 3.2 Virtual fibering

Prove Agol's Theorem 9.2, first part: every closed hyperbolic 3-manifold `M` is virtually fibred,
which is `TauCeti.VirtualFiberingConjecture` (`virtual_fibering_conjecture`). Route: pass to the
orientable cover (§1.2), a closed orientable hyperbolic `M'`; `M'` is irreducible with
infinite `π₁(M')` (§2.1), and `π₁(M')` is virtually RFRS (§3.1); 0.12 (Agol 2008, Theorem 5.1,
with `π₁` infinite) makes `M'` virtually fibred, hence `M` (§1.2). Deduce, from 0.12: for every
`k`, `M` has a finite cover whose Thurston norm ball has at least `k` fibred faces, pairwise neither
equal nor opposite.

Agol derives the fibering from Wise's manuscript (Agol, proof of Theorem 9.2, citing Wise,
Corollary 14.3); the route here uses Agol 2008 instead.

*Needs:* §§1.2, 2.1, 3.1; 0.12; Tau Ceti `TauCeti.VirtualFiberingConjecture`.

**Checks.**

- The Weeks manifold has `b₁ = 0`, so it does not fibre; some finite cover does.
- `Σ₂ × S¹` fibres although it is not hyperbolic: the hypothesis is sufficient, not necessary.
- There are closed hyperbolic manifolds with `b₁ = 1` that do not fibre (GeometricTopology §7.4,
  Checks): "virtually" cannot be removed.

### 3.3 Virtual Haken

Prove `TauCeti.VirtualHakenConjecture` (`virtual_haken_conjecture`): a closed hyperbolic
3-manifold `M` is virtually Haken. Route: a connected finite cover `N` of `M` that fibres (§3.2) is
closed and hyperbolic (§1.2), so `b₁(π₁(N)) ≥ 1` (§1.3); its orientable cover `N′` is closed,
orientable and hyperbolic, hence irreducible (§2.1), with `b₁(π₁(N′)) ≥ b₁(π₁(N)) ≥ 1` (§1.1), so
`N′` is Haken (§1.3), and `N′ → M` is a finite cover (§1.2).

*Needs:* §§1.1, 1.2, 1.3, 2.1, 3.2; Tau Ceti `TauCeti.VirtualHakenConjecture`,
`TauCeti.IsFiniteCover.comp`.

**Checks.**

- The Weeks manifold contains no closed incompressible surface, so it is not Haken, while a finite
  cover is.

### 3.4 Subgroup separability of cocompact lattices

Prove Agol's Theorem 9.2, second part (`isLERF_of_cocompact`): every cocompact lattice `Γ`, torsion
allowed, is LERF; in particular `π₁(M)` is LERF and large for every closed hyperbolic 3-manifold
`M`. Route (Agol, proof of
Theorem 9.2, completed: Agol, Corollary 1.2 gives separability only of quasiconvex subgroups):

- reduce to torsion-free `Γ` by Selberg's lemma (0.1, for finitely generated subgroups of
  `PSL(2, ℂ)`; lattices are finitely generated, 0.6) and the finite-index item of 0.1; a
  finite-index subgroup of a cocompact lattice is a cocompact lattice (Tau Ceti
  `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`);
- a finitely generated `H ≤ Γ` is geometrically finite or a virtual fibre subgroup (0.9); in the
  first case `H` is separable by §3.1, in the second by the virtual-fibre item of 0.1, with
  `Γ₀/K ≅ ℤ` polycyclic.

*Needs:* §3.1; 0.1, 0.6, 0.9; Tau Ceti
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`.

**Checks.**

- The fibre subgroup of a fibred closed hyperbolic manifold is separable though not quasiconvex:
  the second case of the route is needed.
- `F₂ × F₂` is not LERF, so it is not a subgroup of any cocompact lattice; indeed it contains `ℤ²`.

### Dependencies

3.1 needs 1.1, 1.2, 2.1, 0.4, 0.5, 0.6 and 0.8; 3.2 needs 1.2, 2.1, 3.1 and 0.12; 3.3 needs 1.1,
1.2, 1.3, 2.1 and 3.2; 3.4 needs 3.1, 0.1, 0.6 and 0.9.

## Layer 4: closed aspherical 3-manifolds

### 4.1 Closed aspherical 3-manifolds

Let `M` be a closed aspherical 3-manifold. Prove:

- *taming.* A locally flat closed surface in a 3-manifold is ambient isotopic to a PL surface for
  a triangulation (Bing, *Locally tame sets are tame*; Moise, *Geometric Topology in Dimensions 2
  and 3*), and hence, by the relative smoothing of GeometricTopology §11.2, to a smooth surface for
  the smooth structure of GeometricTopology §11.2. This is stated here; no supplier states it;
- `π₁(M)` is infinite: a finite `π₁` would make the universal cover a closed contractible
  3-manifold, which is simply connected, hence orientable, with `H₃ = ℤ` generated by its
  fundamental class (AlgebraicTopology §6.3, Tau Ceti
  `TauCeti.HomologicalOrientation.fundamentalClass`);
- `π₁(M)` is torsion-free. Route, proved here: an element of prime order `p` generates `C ≅ ℤ/p`,
  and the cover `M̃/C` is a 3-manifold that is a `K(ℤ/p, 1)`. It is triangulable
  (GeometricTopology §11.2, Moise), so it is the realization of a 3-dimensional simplicial complex,
  a CW complex (AlgebraicTopology §4.7), and its singular homology is the group homology of `ℤ/p`
  (ClassifyingSpaces §2.1). This is `ℤ/p` in every odd degree (Mathlib's group homology of finite
  cyclic groups), while the singular homology of a 3-manifold, compact or not, vanishes above degree
  three (Hatcher, Proposition 3.29, from the local homology lemma of AlgebraicTopology §6.3,
  Hatcher, Lemma 3.27);
- if `M` is orientable, it is irreducible: smooth `M` and isotope a locally flat sphere to a smooth
  one (taming, above); it is null-homotopic (`π₂(M) = 0`), so it bounds a homotopy ball
  (Morgan–Tian, proof of Claim 18.8, in SingularRicciFlows §7.2), which is a ball: capped off by a
  ball it is a closed simply connected 3-manifold, hence `S³` by the Poincaré conjecture
  (GeometricTopology §8.6), and the complement of a ball in `S³` is a ball by Alexander's theorem
  (GeometricTopology §8.1); the isotopy carries the ball back. The argument uses only `π₂ = 0`;
- the orientable cover of `M` is closed, orientable and aspherical (§1.2).

*Needs:* §1.2; SingularRicciFlows §7.2; ClassifyingSpaces §2.1; AlgebraicTopology §§4.7, 6.3;
GeometricTopology §§8.1, 8.6, 11.2; Mathlib
`groupHomology`; Tau Ceti `TauCeti.IsAspherical`, `TauCeti.IsSphereBoundsBall`,
`TauCeti.HomologicalOrientation.fundamentalClass`.

**Checks.**

- `S³` and `ℝP³` have `π₃ ≅ ℤ`, and `S² × S¹` and `ℝP³ # ℝP³` have `π₂ ≠ 0`; none is aspherical.
- `ℝP² × S¹` is non-orientable with `π₂ ≅ ℤ` and is not aspherical; the Klein bottle times `S¹` is
  non-orientable and aspherical, with orientation double cover `T³`.

### 4.2 Agol's Theorem 9.1

Prove Agol, Theorem 9.1 (`agol_virtually_haken_of_aspherical`): a closed aspherical 3-manifold `M`,
given as a compact Hausdorff topological manifold charted on `ℝ³` with `TauCeti.IsAspherical M x`,
is virtually Haken (`TauCeti.IsVirtuallyHaken M`), in the form GeometricTopology §7.4 states it.
Route (the geometrization reduction that Agol calls well
known):

- smooth `M` (GeometricTopology §11.2) and pass to the orientable cover `M'` (§§1.2, 4.1),
  closed, orientable, irreducible and aspherical with infinite `π₁`;
- if `M'` contains a locally flat incompressible torus `T`, then `T` is bicollared, so `M'` is
  Haken. Route, proved here: isotope `T` to a smooth torus (§4.1, taming); orientations of `M'` and
  of `T` orient the normal line bundle `ν = TM'|_T / TT` (DifferentialGeometry Layer 2), so `ν` is
  trivial; a tubular neighbourhood (GeometricTopology §1.5) is then a smooth bicollar, and the
  isotopy carries it back to a bicollar of the original `T`;
- otherwise `M'` is atoroidal (`TauCeti.IsAtoroidal`). If `M'` is Seifert fibred, it has a finite
  cover that is Haken (0.11: closed orientable irreducible Seifert fibred with infinite `π₁`). If it
  is not Seifert fibred, it is hyperbolic: geometrization (GeometricTopology §8.6,
  `TauCeti.GeometrizationConjecture`) gives a decomposition along disjoint locally flat
  incompressible tori, of which a compact atoroidal space has none, so `M'` is Seifert fibred or
  finite-volume hyperbolic, hence hyperbolic (`TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`);
  and it is virtually Haken by §3.3;
- a finite cover of `M'` is a finite cover of `M` (§1.2).

*Needs:* §§1.2, 2.1, 3.3, 4.1; 0.11; GeometricTopology §§1.5, 7.4, 8.6, 11.2; DifferentialGeometry
Layer 2; Tau Ceti `TauCeti.IsVirtuallyHaken`, `TauCeti.IsAtoroidal`, `TauCeti.IsSeifertFibered`,
`TauCeti.GeometrizationConjecture`, `TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`.

**Checks.**

- *Asphericity is needed.* `S³`, `ℝP³` and `S² × S¹` are closed and not virtually Haken (§1.2
  Checks: their finite covers are `S³`, `ℝP³` or `S² × S¹`, none irreducible with an incompressible
  surface of infinite fundamental group).
- *Euclidean, Nil, Sol.* `T³` is Haken. A Nil manifold, the circle bundle over `T²` with nonzero
  Euler number, has `b₁ = 2` and is Haken itself, through a non-separating incompressible torus
  (GeometricTopology §8.3), so it falls in the torus case of the route. A Sol torus bundle contains
  its fibre torus, incompressible, and is Haken itself.
- *Non-orientable.* The Klein bottle times `S¹` is virtually Haken through `T³`.
- *Seifert, `b₁ = 0`.* The Brieskorn sphere `Σ(2, 3, 7)` is aspherical, Seifert fibred, atoroidal
  and not Haken; its cover pulled back from the `PSL(2, 7)` cover of the base orbifold has
  `b₁ ≥ 6` (0.11, Checks).

### Dependencies

4.1 needs 1.2, SingularRicciFlows §7.2, ClassifyingSpaces §2.1, AlgebraicTopology §§4.7 and 6.3 and
GeometricTopology §§8.1, 8.6 and 11.2; 4.2 needs 1.2, 2.1, 3.3, 4.1, 0.11, GeometricTopology §§1.5,
7.4, 8.6 and 11.2 and DifferentialGeometry Layer 2.

## Layer 5: subgroup separability of lattices

### 5.1 Orbifold Dehn fillings as group quotients

Let `Γ` be a torsion-free lattice with parabolic elements and peripheral structure
`P = (P_1, …, P_m)`, `P_i ≅ ℤ²` the cusp groups of the boundary tori of the compact core (§2.1).
Prove: there is a finite set `E ⊆ ⋃ P_i ∖ {1}` such that for every choice of `n_i ∈ P_i ∖ {1}`
whose nonzero powers avoid `E`, the filling `Γ(⟨n_1⟩, …, ⟨n_m⟩)` is isomorphic, compatibly with the
quotient map from `Γ`, to a cocompact lattice (with torsion when some `n_i` is a proper power).
Route: write `n_i = (μ_i^{p_i} λ_i^{q_i})^{k_i}` with `(p_i, q_i)` primitive; 0.10 (orbifold Dehn
fillings, with every cusp filled) gives, outside finite sets `E_i ⊆ ℤ²` of vectors, a cocompact
lattice `Γ_c ≅ π₁(M̄)/⟪n_1, …, n_m⟫`; the isomorphism is induced by the holonomy `ρ_c`, so it is
compatible with the quotient map.
Deduce: for every finite `B ⊆ Γ ∖ {1}` and every choice of primitive directions there are such
fillings with all `n_i` avoiding `B` and `E`, by taking high powers.

*Needs:* §2.1; 0.10.

**Checks.**

- For the figure-eight knot group and `n = μᵏ`, `k ≥ 4`, the filling is the orbifold with
  underlying space `S³` and the figure-eight knot as cone locus of angle `2π/k`; for `k = 2, 3` it
  is spherical or Euclidean, which is why `E` is a set of vectors and not of slopes (0.10, Checks).
- The filling kernels here are cyclic, so the image `π(P_i) ≅ P_i/⟨n_i⟩ ≅ ℤ × ℤ/k` is infinite
  and virtually cyclic: it is the stabilizer of a lift of the singular core geodesic of the filled
  cusp.

### 5.2 Lattices are LERF

Prove: every lattice `Γ` is LERF (`isLERF_of_isCofiniteKleinian`). This is MMP, Proposition 5.3
(if closed hyperbolic 3-manifold groups are QCERF, then finite-volume hyperbolic 3-orbifold groups
are LERF), with its hypothesis discharged by §3.1, and it is the lattice case of Agol, Corollary
9.4, proved as in Agol's proof. Route (MMP, proof of Proposition 5.3):

- reduce to torsion-free `Γ` with parabolic elements (0.1, Selberg's lemma and the finite-index
  item; the cocompact case is §3.4);
- let `Q ≤ Γ` be finitely generated and `g ∉ Q`. If `Q` is not geometrically finite it is a virtual
  fibre subgroup (0.9), separable by the virtual-fibre item of 0.1;
- otherwise `Q` is relatively quasiconvex (§2.2). The members of `P` are `ℤ²`, slender and LERF
  (0.1), so MMP, Theorem 1.7 (0.3) gives a fully relatively quasiconvex `H ⊇ Q` with `g ∉ H`;
- choose cyclic filling kernels `N_i = ⟨n_i⟩` as in §5.1, long enough for the Dehn filling theorem
  (0.3) and for quasiconvex Dehn filling (0.3) with `F = {g}`, and `H`-fillings: there are
  finitely many `H`-conjugacy classes of infinite intersections `H ∩ tP_it⁻¹`, each of finite index
  in `tP_it⁻¹` by fullness, so a power of any `n_i` lies in all the corresponding `t⁻¹Ht ∩ P_i`;
- then `π : Γ → Γ(N)` maps onto a cocompact lattice (§5.1), `π(H)` is relatively quasiconvex in
  `(Γ(N), π(P))` with `π(g) ∉ π(H)` (0.3). Each
  `π(P_i) ≅ P_i/N_i` is virtually cyclic, so `π(H)` is quasiconvex in the hyperbolic group `Γ(N)` by
  the hyperbolic case of §2.3; MMP's proof uses this step without comment. By §3.1, `π(H)` is
  separable, and composing with `π` separates `g` from `H ⊇ Q`.

Deduce: a geometrically finite subgroup of a lattice is separable
(`isSeparable_of_isGeometricallyFinite`), being finitely generated (§2.2).

*Needs:* §§2.2, 2.3, 3.1, 3.4, 5.1; 0.1, 0.3, 0.9.

**Checks.**

- For `Q` a cusp group `ℤ²`, `H = Q` is already full, and the filling separates `g` from `Q` as
  soon as `g` survives with `π(g) ∉ π(Q)`.
- For `Q` a cyclic parabolic subgroup `⟨μ⟩`, `Q` is not full, and the enlargement to a full `H`
  is needed: with `g = λ`, a filling with `N = ⟨λ μᵏ⟩` maps `λ` into `π(Q)`.
- Torsion-free with parabolics: the figure-eight knot group is LERF.

### Dependencies

5.1 needs 2.1 and 0.10; 5.2 needs 2.2, 2.3, 3.1, 3.4, 5.1, 0.1, 0.3 and 0.9.

## Layer 6: Kleinian groups are LERF

### 6.1 Agol's Corollary 9.4

Prove Agol, Corollary 9.4 (`isLERF_of_fg_kleinian`): every finitely generated Kleinian group `Γ` is
LERF. Route:

- Selberg's lemma gives a torsion-free normal `Γ₀ ≤ Γ` of finite index (0.1), and LERF passes from
  `Γ₀` to `Γ` (0.1);
- `Γ₀` has a Grushko decomposition `Γ₀ ≅ G₁ ∗ ⋯ ∗ G_p ∗ F_q` (0.9), each `G_j` isomorphic to a
  subgroup of a torsion-free lattice, which is LERF by §5.2, so `G_j` is LERF (0.1); `F_q` is LERF
  (0.1);
- a free product of LERF groups is LERF (Burns–Romanovskii, 0.1), and LERF is invariant under
  isomorphism (0.1).

Agol states the corollary for "Kleinian groups"; finite generation is part of the statement, as
in MMP, Corollary 1.5 and in Thurston's Question 15. Agol's proof cites the embedding of every
Kleinian group in a lattice; 0.9 states it only for the factors of a Grushko decomposition, and
Burns–Romanovskii supplies the rest.

Deduce: every finitely generated subgroup of a finitely generated Kleinian group is separable; in
particular geometrically finite subgroups are.

*Needs:* §5.2; 0.1, 0.9.

**Checks.**

- A Schottky group is free, and LERF by M. Hall; a quasi-Fuchsian group is a surface group, LERF by
  Scott.
- `PSL(2, ℤ[i])` has torsion and is LERF through its torsion-free finite-index subgroups.
- The free product of two quasi-Fuchsian groups, realised by Klein combination, is Kleinian and
  LERF, its Grushko factors being the two surface groups.
- The free product `Λ₁ ∗ Λ₂` of two torsion-free cocompact lattices is not Kleinian: it would have
  cohomological dimension three, so its quotient manifold would be closed (a non-compact one is
  homotopy equivalent to its compact core, both being aspherical with the same `π₁`, and the core
  has nonempty boundary, hence a spine of dimension two), and the
  fundamental group of a closed aspherical 3-manifold is freely indecomposable. Two LERF groups
  can thus have a LERF free product that is not Kleinian; LERF of free products is a statement
  about groups, not about Kleinian groups.

### Dependencies

6.1 needs 5.2, 0.1 and 0.9.

## Layer 7: cusped hyperbolic 3-manifolds

Throughout, `Γ` is a torsion-free lattice with parabolic elements, `M = ℍ³/Γ`, with cusps
`V_1, …, V_m` and peripheral structure `P = (P_1, …, P_m)`, `P_i ≅ ℤ²` (§2.1).

### 7.1 A free cocompact cubulation

Prove (CF, Corollary 1.3, through their Theorems 8.1 and 8.3 applied to the surfaces of their
Theorem 7.3): `Γ` acts freely and cocompactly on a CAT(0) cube complex `X` dual to finitely many
walls of quasi-Fuchsian subgroups, each closed or with all its cusps at multiples of one slope of
one cusp; every hyperplane stabilizer is commensurable with one of these subgroups, hence
geometrically finite and finitely generated. Route:

- *the walls.* For each cusp `V_i` choose slopes `α_i ≠ β_i`.
  0.7 (Cooper–Futer, Theorem 7.3) gives quasi-Fuchsian `H_{α,i}` and `H_{β,i}`, each meeting `P_i`
  in a nontrivial subgroup of the cyclic subgroup in the direction `α_i` (respectively `β_i`), with
  every parabolic element conjugate into that cyclic subgroup. Take their walls (0.7) together with
  walls of closed quasi-Fuchsian subgroups (0.7);
- *properness.* The relative boundary criterion (§2.5) is applied to the walls of the closed
  quasi-Fuchsian subgroups together with the `2m` walls of the `H_{α,i}` and `H_{β,i}`, all these
  subgroups being geometrically finite, hence undistorted as the criterion requires (the
  undistortion item of 0.7). Its separation hypothesis holds with closed surfaces (0.7, ubiquity
  and walls), and its peripheral hypothesis by the strips and peripheral walls item of 0.7 applied
  to `H_{α,i}` and `H_{β,i}`, whose restricted walls on `P_i` run in the two directions `α_i` and
  `β_i`. It gives finitely many closed-surface walls which, together with cusped walls among the
  `2m`, act properly; taking all `2m` cusped walls keeps the action proper, since the number of
  walls separating `1` from `g` only grows (0.4, properness). So `Γ` acts properly on the cube
  complex `X` dual to this finite family, which contains no other cusped walls, and freely, because cube stabilizers are finite and `Γ` is
  torsion-free (0.4);
- *relative cocompactness.* The walls above are walls of finitely generated relatively
  quasiconvex subgroups (§2.2), so §2.4 (HW14, Theorem 7.10 (1)) gives
  `X = ΓK ∪ ⋃ g C*(P_i)` for a compact `K`, with `g C*(P_i) ∩ g′ C*(P_j) ⊆ ΓK` unless
  `gP_i = g′P_j`, the hemiwallspaces `U*(P_i)` and their duals `C*(P_i)` being those of §2.4. It
  remains to show that each `P_i` acts cocompactly on `C*(P_i)`;
- *which walls give hyperplanes of `C*(P_i)`.* `N_r(P_i)` is a finite union of cosets
  `P_i s = s (s⁻¹P_i s)`, each at bounded distance from `P_i`, and restricting a wall to `P_i s` is
  restricting to `P_i` the wall built with the base point `s o`. Three cases:
  - a wall of a closed surface subgroup restricts to `P_i` with one side finite (0.7, walls), and
    the base-point change gives the same for every coset `P_i s`;
  - a translate of a wall of `H_{α,j}` or `H_{β,j}` whose stabilizer meets `P_i` trivially restricts
    to every coset `P_i s` with one side finite (0.7, restrictions of these walls, with 0.6);
  - a translate whose stabilizer meets `P_i` in an infinite subgroup restricts to `P_i`, up to
    finite Hausdorff distance, as a half-plane wall along a line in the direction `α_i` or `β_i`
    (0.7).

  In the first two cases the infinite side is the same on every coset. Proved here: the fixed point
  `ξ` of `P_i` is not in the limit set of the stabilizer (0.7), and for every base point the
  infinite side is the side `O_±` of 0.7 whose boundary region `Δ_±` contains `ξ`, since all but
  finitely many orbit points `p s o` lie in a horoball at `ξ` contained in the half-space over a
  round disc about `ξ` in `Δ_±` (the walls item of 0.7); this region does not depend on `s`. So these
  walls contribute one halfspace each to `U*(P_i)` and no hyperplane, and `C*(P_i)` is dual to the
  `α_i`- and `β_i`-walls (the third case). Those walls of one `H` correspond to cosets `γH` with
  `P_i ∩ γHγ⁻¹` infinite, which lie in finitely many double cosets `P_i γ H`
  (0.2, finitely many `H`-conjugacy classes of infinite peripheral intersections), so they fall
  into finitely many `P_i`-orbits;
- *transversality, proved here.* (i) Every `α_i`-wall crosses every `β_i`-wall: the four
  intersections of their halfspaces contain quadrants between two non-parallel lines of `P_i`, of
  infinite diameter. (ii) Two `α_i`-walls whose strips `S₁, S₂ ⊆ ℂ` (the strips containing
  `Λ ∖ {∞}`, 0.7, with `P_i` fixing `∞`) are separated by a gap are nested in `Γ`: choose a line `ℓ`
  in the gap avoiding the projections of the countably many orbit points; the vertical plane over
  `ℓ` separates the two convex hulls, by the walls item of 0.7 every orbit point over the side of
  `ℓ` away from `S₁` lies in one side of the first wall and not the other, and likewise
  for the second wall and the side away from `S₂`, so one of the four intersections of halfspaces is
  empty. (iii) The stabilizer of each `α_i`-wall in `P_i` has finite index in the cyclic subgroup
  `A` in the direction `α_i`; as `P_i` is abelian, a finite-index `A′ ≤ A` stabilizes every
  `α_i`-wall, preserving its sides (a translation parallel to a line does not exchange the two sides
  of that line). The `α_i`-walls form finitely many orbits of the virtually cyclic group `P_i/A′`,
  with finite stabilizers, and the strips have bounded width, so by (ii) each `α_i`-wall is
  transverse to only finitely many others. Likewise for `β_i` with `B′`;
- *cocompactness.* By (ii) and (iii) the families of pairwise transverse `α_i`-walls are finite and
  fall into finitely many `P_i/A′`-orbits, and likewise for `β_i`; by (i) a family of pairwise
  transverse walls of `Ü*(P_i)` is a union of one of each kind, and the image of `P_i` in
  `P_i/A′ × P_i/B′` has finite index. So `P_i` has finitely many orbits of families of pairwise
  transverse walls, and acts cocompactly on `C*(P_i)` (HW14, Lemma 7.2, in 0.4). Hence `X/Γ` is
  compact;
- hyperplane stabilizers are wall stabilizers, commensurable with the surface subgroups (0.4),
  hence geometrically finite (0.6), relatively quasiconvex and finitely generated (§2.2).

*Needs:* §§2.1, 2.2, 2.4, 2.5; 0.2, 0.4, 0.6, 0.7.

**Checks.**

- *Two slopes, not three.* If the restricted walls on some `P_i` ran in three directions, every
  two lines of different directions would cross, and the dual cube complex of that cusp would be
  `ℝ³` with `ℤ²` acting by translations of a plane, not cocompactly. This is why every cusped
  surface used has all its cusps at one slope of one cusp: cusped quasi-Fuchsian surfaces with
  cusps at further slopes give only a co-sparse cubulation (CF, Corollary 8.2).
- *One slope is not enough.* With walls in one direction only, `P_i` does not act properly (0.7,
  Checks).
- *Closed-surface walls.* A wall of a closed quasi-Fuchsian subgroup restricted to `P_i` has one
  finite side; in the subwallspace on `P_i` its translates would still give hyperplanes, which is
  why the peripheral complex is taken for the hemiwallspace `U*`.

### 7.2 Wide fillings

Let `(G, P)` be relatively hyperbolic. Define (GM21, Definitions 3.1–3.3): for a group `P`, `B ≤ P`
and finite `S ⊆ P`, a normal `N ⊴ P` is *`(B, S)`-wide* if `bs ∈ N` with `b ∈ B`, `s ∈ S` implies
`s ∈ B`; for relatively quasiconvex `H` with induced peripheral structure `D`, each `D ∈ D` lying in
`c_D P_D c_D⁻¹` for some `P_D ∈ P` and a shortest such `c_D`, a filling is *`(H, S)`-wide* if each
`N_{P_D}` is `(c_D⁻¹ D c_D, S ∩ P_D)`-wide in `P_D`; a statement holds for *all sufficiently long
and `H`-wide fillings* if there is a finite `S ⊆ ⋃ P_i ∖ {1}` such that it holds for every
`(H, S)`-wide filling with `N_i ∩ S = ∅`. Prove:

- (GM21, Proposition 4.5) for relatively quasiconvex `H`, all sufficiently long and `H`-wide
  fillings `π` make `π(H)` relatively quasiconvex in `(G(N), π(P))`, with a constant depending only
  on that of `H` and on `δ`; (Proposition 4.6) the induced filling of `H` injects into `G(N)`;
  (Proposition 4.7) for `g ∉ H`, `π(g) ∉ π(H)`. Route: GM21, Lemmas 4.1–4.4 and Corollary 4.3, in
  the uniformly hyperbolic quotient cusped spaces of 0.3;
- (GM21, Lemma 5.1) if `B ≤ P` is separable, for every finite `S` there is a finite-index normal
  `K_S ⊴ P` such that every `N ⊴ P` with `N ≤ K_S` is `(B, S)`-wide;
- (GM21, Lemma 5.2) for finitely many relatively quasiconvex `H_j` whose induced peripheral
  subgroups are separable in the corresponding `P_D`, and finite `S`, there are finite-index
  `K_P ⊴ P` such that every filling with `N_P ≤ K_P` is `(H_j, S)`-wide for every `j`.

*Needs:* 0.1, 0.2, 0.3.

**Checks.**

- The width hypothesis is needed (GM21, Example 4.8): for the mapping torus group `G` of a
  pseudo-Anosov map of a genus-two surface with the centralizer of `a` extended by a torus,
  `H = ⟨b, c, d, e⟩` is free and relatively quasiconvex, the fillings `N_i = ⟨eⁱa⁻¹⟩` are longer
  and longer, yet `a ∉ H` while the image of `a` lies in the image of `H`, which is distorted.
- For full `H`, every `H`-filling is `(H, S)`-wide for every `S`: if `N ≤ B` and `bs ∈ N` with
  `b ∈ B`, then `s ∈ B`. This recovers the quasiconvex Dehn filling of 0.3.

### 7.3 Separability of double cosets

Prove (GM21, Proposition 6.2): if every member of `P` is free abelian, `H` is a finite collection of
relatively quasiconvex subgroups, and `S ⊆ ⋃ P_i ∖ {1}`, `F ⊆ G` are finite, there are finite-index
`K_P ⊴ P` such that every filling with `N_P ≤ K_P` is `(H, S)`-wide for every `H ∈ H`, and for
`f ∈ F` and `Ψ, Θ ∈ H` with `1 ∉ ΨΘf` the kernel is disjoint from `ΨΘf`. Route: GM21's proof,
by the shortest kernel element in `ΨΘf`, a geodesic quadrilateral in the cusped space, and the
wideness of `K_P` for the subgroups `⟨P ∩ Ψ^{g₁}, P ∩ Θ^{g₂}⟩` (finitely many), with Lemma 5.1;
commutativity of `P` is used in its Case 2.

Deduce, for `Γ` as in this layer: products `Q₁Q₂` of geometrically finite subgroups of `Γ` are
separable. Route (GM21, proof of Theorem A): for `h ∉ Q₁Q₂`, apply the above with `H = {Q₁, Q₂}`,
`F = {h⁻¹}` and §7.2 (subgroups of `ℤ²` are separable), choose the `N_P` cyclic inside `K_P` and,
taking powers, avoiding the finite sets of §5.1, of the Dehn filling theorem (0.3) and of GM21,
Proposition 4.5 for `Q₁` and `Q₂`. Then `(Γ(N), π(P))` is relatively hyperbolic with
`ker π ∩ P_i = N_i` (0.3), `Γ(N)` is a cocompact lattice (§5.1), `π(Q₁)` and
`π(Q₂)` are relatively quasiconvex, hence quasiconvex (§2.3, the `π(P_i)` being virtually cyclic),
and `π(h) ∉ π(Q₁)π(Q₂)`; §3.1 separates them in a finite quotient of `Γ(N)`.

*Needs:* §§2.2, 2.3, 3.1, 5.1, 7.2; 0.3.

**Checks.**

- For `Q₁ = Q₂ = P_i` the double coset `P_i P_i = P_i` is a subgroup, separable by §5.2.
- *Wideness is needed.* Without the wideness condition the image of a relatively quasiconvex
  subgroup can absorb an element outside it (§7.2, Checks), and the double coset argument has no
  control on Case 2.

### 7.4 Virtual compact specialness

Prove (Wise, *The structure of groups with a quasiconvex hierarchy*, Theorem 14.29; GM21, Theorem
A): `Γ` is virtually compact special. Route (GM21, proof of Theorem A): the action of §7.1 is
cocompact on a locally finite CAT(0) cube complex; by the double coset criterion (0.5) a
finite-index subgroup acts specially once
the hyperplane stabilizers and the double cosets of stabilizers of crossing hyperplanes are
separable; the first holds by §5.2, the second by §7.3 (hyperplane stabilizers being geometrically
finite, §7.1). The free special action of a finite-index subgroup has compact quotient, so `Γ` is
virtually compact special.

Deduce, for every lattice `Γ`, torsion allowed (`isVirtuallyConvexInRAAG_of_isCofiniteKleinian`):
`Γ` is virtually compact special, linear over `ℤ`, large and virtually RFRS, with `vb₁(Γ) = ∞`.
Route: cocompact lattices are §3.1; otherwise Selberg's lemma (0.1) gives a torsion-free
finite-index `Γ₀`, and §1.1 passes the properties up. For `Γ₀`: linearity and virtual RFRS from 0.5.
Largeness by filling, proved here: §5.1 gives a surjection `π : Γ₀ → Γ₀(N)` onto a cocompact
lattice, which is large (§3.1); the preimage of a finite-index subgroup of `Γ₀(N)` surjecting onto
`F₂` has finite index in `Γ₀` and surjects onto `F₂`. Then `vb₁(Γ) = ∞` by §1.1.

*Needs:* §§1.1, 3.1, 5.1, 5.2, 7.1, 7.3; 0.1, 0.5.

**Checks.**

- The figure-eight knot group is virtually compact special; so is `PSL(2, ℤ[i])`.
- `ℤ²` is compact special but not hyperbolic; the cusp groups are compact special, consistent with
  the theorem.

### 7.5 Virtual fibering of finite-volume hyperbolic 3-manifolds

Prove (GM21, Corollary B; `isVirtuallyFibered_of_isFiniteVolumeHyperbolic`): every finite-volume
hyperbolic 3-manifold `M`, closed or cusped, orientable or not, is virtually fibred. Route: the
closed case is §3.2. Otherwise pass to the orientable cover (§1.2); its compact core `M̄`
is compact, connected, orientable and irreducible with toral boundary and infinite `π₁` (§2.1), and
`π₁(M̄)` is virtually RFRS (§7.4); 0.12 makes `M̄` virtually fibred, and §1.3 passes the fibration of
a finite cover of `M̄` to its interior, a finite cover of the orientable cover of `M`. Deduce from
0.12 that finite covers of `M̄` have arbitrarily many fibred faces.

*Needs:* §§1.2, 1.3, 2.1, 3.2, 7.4; 0.12.

**Checks.**

- The figure-eight knot complement fibres already.
- The Whitehead link complement fibres; the Seifert–Weber dodecahedral space is closed, with
  `b₁ = 0`, and virtually fibred by §3.2.

### Dependencies

7.1 needs 2.1, 2.2, 2.4, 2.5, 0.2, 0.4, 0.6 and 0.7; 7.2 needs 0.1, 0.2 and 0.3; 7.3 needs 2.2,
2.3, 3.1, 5.1, 7.2 and 0.3; 7.4 needs 1.1, 3.1, 5.1, 5.2, 7.1, 7.3, 0.1 and 0.5; 7.5 needs 1.2, 1.3,
2.1, 3.2, 7.4 and 0.12.

## Layer 8: Thurston's questions and the limits of the theory

### 8.1 Thurston's Questions 15–18

Prove the answers to Thurston's Questions 15–18 in the form of AFW, Corollary 5.5, for every
finite-volume hyperbolic 3-manifold `M`, closed or cusped, orientable or not:

1. (Question 15, `isLERF_fundamentalGroup_of_isFiniteVolumeHyperbolic`) `π₁(M)` is LERF: it
   contains with index at most two the torsion-free lattice `π₁(M')` of the orientable cover
   (§§1.2, 2.1), LERF by §5.2, and LERF passes to finite-index overgroups (0.1); and every finitely
   generated
   Kleinian group is LERF (§6.1);
2. (Question 16) for closed `M`, `M` is virtually Haken (§3.3). For cusped `M`, the statement proved
   is that the compact core `M̄` of the orientable cover `M'` is Haken in the sense of
   GeometricTopology §8.3: by §2.1 it is compact, orientable and irreducible with nonempty toral
   boundary, so `H₁(M̄; ℚ) ≠ 0` by half lives, half dies (GraphManifolds §1.2), and
   GeometricTopology §8.3 applies (AFW, (C.17)). Tau Ceti's `TauCeti.IsVirtuallyHaken` concerns
   closed manifolds and is not used for cusped `M`;
3. (Question 17, `hasInfiniteVirtualBettiNumber_fundamentalGroup_of_isFiniteVolumeHyperbolic`)
   `vb₁(M) = ∞`: `π₁(M)` contains `π₁(M')` with index at most two, and
   `vb₁(π₁(M')) = ∞` by §3.1 (closed) or §7.4 (cusped); `vb₁` is invariant under finite-index
   overgroups (§1.1). So some finite cover has positive first Betti number;
4. (Question 18) `M` is virtually fibred (§7.5).

AFW note that 18 implies 17 and 17 implies 16 for closed `M`; here each is proved directly.

*Needs:* §§1.1, 1.2, 2.1, 3.1, 3.3, 5.2, 6.1, 7.4, 7.5; 0.1; GraphManifolds §1.2; GeometricTopology
§8.3.

**Checks.**

- *Hyperbolicity is needed for virtual fibering.* The unit tangent bundle of a closed surface of
  genus two is closed, aspherical and irreducible, and not virtually fibred: every finite cover is
  Seifert fibred with nonzero Euler number over a hyperbolic base, so every class has Thurston norm
  zero and none fibres. Its `π₁` is therefore not virtually RFRS (0.12).
- *Sol.* A Sol torus bundle fibres, and every finite cover is a torus bundle with Anosov monodromy
  and has `b₁ = 1`, so `vb₁ = 1`: the conclusion `vb₁ = ∞` needs more than asphericity.
- *LERF fails for graph manifolds.* The graph manifold groups of Burns–Karrass–Solitar and
  Niblo–Wise are not LERF: Question 15 is about hyperbolic manifolds, and Theorem 9.1 does not
  extend to LERF.

### 8.2 Summary of the virtual properties

State together, for every lattice `Γ` and every closed aspherical 3-manifold `N`, the conclusions of
this roadmap, as the form in which other roadmaps cite it: `Γ` is LERF, virtually compact special,
linear over `ℤ`, large, virtually RFRS, with `vb₁(Γ) = ∞`; for every finite-volume hyperbolic
3-manifold `M`, closed or cusped, orientable or not, `π₁(M)` is LERF and has `vb₁ = ∞` (§8.1), and
is virtually compact special, linear over `ℤ`, large and virtually RFRS
(`isVirtuallyConvexInRAAG_fundamentalGroup_of_isFiniteVolumeHyperbolic`), since it contains with
index at most two the torsion-free lattice `π₁(M′)` of its orientable cover (§§1.2, 2.1) and §1.1
passes the properties of §7.4 to finite-index overgroups; for torsion-free `Γ`, products of two
geometrically finite subgroups are separable; for cocompact `Γ`, a finite-index `Γ₀` has every
geometrically finite subgroup a virtual retract of `Γ₀` (§3.1); finite-volume hyperbolic 3-manifolds
are virtually fibred, with finite covers having arbitrarily many fibred faces; `N` is virtually
Haken.

*Needs:* §§1.1, 1.2, 2.1, 3.1, 3.2, 4.2, 5.2, 7.3, 7.4, 7.5, 8.1.

**Checks.**

- The statement for `N` is virtual Haken only, not `vb₁(N) ≥ 1`: §4.2's route gives a cover with
  `b₁ ≥ 1` in the Seifert fibred and hyperbolic cases, but in the incompressible torus case it
  gives a Haken cover without computing `b₁`; positive virtual Betti number there (Kojima, Luecke)
  is outside this roadmap.

### Dependencies

8.1 needs Layers 1–7, 0.1, GraphManifolds §1.2 and GeometricTopology §8.3; 8.2 needs Layers 1–7 and
8.1.

## Downstream consumers

- **GeometricTopology** §7.4 states `TauCeti.VirtualFiberingConjecture`,
  `TauCeti.VirtualHakenConjecture` and `agol_virtually_haken_of_aspherical`; §§3.2, 3.3 and 4.2
  prove them.

## Scope and ownership

Owned here: statements whose hypotheses are about 3-manifolds or Kleinian groups and whose
conclusions are virtual or separability properties; the geometrization reduction of Agol's
Theorem 9.1; the composite "geometrically finite equals relatively quasiconvex" (Hruska, Corollary
1.3, for Kleinian groups); relative quasiconvexity implying quasiconvexity for virtually cyclic
peripheral subgroups; orbifold fillings of lattices as group quotients; MMP, Proposition 5.3 with
its hypothesis discharged; Agol's Corollary 9.4; the cocompact cubulation of cusped lattices (CF,
Corollary 1.3 and Theorem 8.3); wide fillings and GM21's Propositions 4.5–4.7 and 6.2 and Lemmas
5.1–5.2; GM21's Theorem A and Corollary B; the taming of locally flat surfaces in 3-manifolds; the
answers to Thurston's Questions 15–18.

Layer 0 states what this roadmap uses of the theories of separable subgroups, relatively hyperbolic
groups and Dehn filling, cube complexes and special cube complexes, geometrically finite Kleinian
groups, surface subgroups, orbifold Dehn filling, Seifert fibred spaces and virtual fibering. Those
theories belong to the roadmaps listed below; each section of Layer 0 names the roadmap and layer
whose subject it is, and states only the part used here. Likewise §2.4 states HW14's
hemiwallspaces (Definitions 3.18 and 7.4, Construction 3.21, Remark 3.22, Lemmas 3.23–3.24) and
Theorem 7.10 (1), and §2.5 the relative boundary criterion; both belong to
RelativelyHyperbolicGroupsAndDehnFilling Layer 12, whose §§12.1 and 12.3 state them.

Not owned here:

- Agol's Theorem 1.1, Bergeron–Wise's Theorem 5.3 and the virtual compact specialness of cocompact
  lattices, and Hruska's Theorem 10.5 in the fully relatively quasiconvex case:
  CubulatedHyperbolicGroupsAreVirtuallySpecial;
- Agol's 2008 fibering criterion and many fibred faces: VirtualFibering;
- the subgroup dichotomy, the covering theorem and the embedding of Grushko factors in lattices:
  TamenessAndTheCoveringTheorem;
- LERF, separability across finite index, Selberg's lemma, the virtual-fibre separability lemma and
  Burns–Romanovskii: ResidualFinitenessAndSubgroupSeparability;
- relative hyperbolicity, relative quasiconvexity, the Dehn filling theorem, quasiconvex Dehn
  filling, MMP's Theorem 1.7, relative cocompactness (HW14, Definition 1.2) and the relative
  boundary criterion: RelativelyHyperbolicGroupsAndDehnFilling;
- surface subgroups, ubiquity, cusped surfaces of one immersed slope (Cooper–Futer, Theorem 7.3)
  and peripheral walls: SurfaceSubgroupsOfHyperbolicThreeManifolds;
- orbifold Dehn fillings as Kleinian quotients: GeometricConvergenceOfHyperbolicManifolds;
- geometrization and the Poincaré conjecture: GeometricTopology §8.6, with their consequences in
  GeometrizationAndItsConsequences; Seifert fibred spaces: SeifertFiberedSpaces; wallspaces and
  dual cube complexes: CATZeroCubeComplexes; special cube complexes and their separability theory:
  RightAngledArtinGroupsAndSpecialCubeComplexes, with virtual compact specialness in
  PolyhedralAndCubicalComplexesDictionary; limit sets, geometric finiteness and lattices:
  GeometricallyFiniteKleinianGroups.

Not treated, outside this roadmap and with no owner among the roadmaps: virtual specialness, RFRS
and fibering of graph manifolds and mixed 3-manifolds (Liu; Przytycki–Wise); `vb₁ ≥ 1` for closed
aspherical 3-manifolds with a nontrivial torus decomposition (Kojima, Luecke). Also not treated:
virtual retractions in cusped lattices (Chesebro–DeBlois–Wilton, Theorem 1.3: every relatively
quasiconvex subgroup of the fundamental group of a compact virtually special cube complex,
hyperbolic relative to finitely generated abelian subgroups, is a virtual retract); Groves–Manning,
*Specializing cubulated relatively hyperbolic groups* (the general relatively hyperbolic form of
Agol's theorem); compact hyperbolic 3-manifolds with non-toroidal boundary (AFW, §5.8);
Liu–Markovic's homology of quasi-Fuchsian surfaces; profinite rigidity.

## Exact supplier contracts

### From Mathlib

- `IsCoveringMap`, `IsCoveringMap.existsUnique_continuousMap_lifts_of_range_le`,
  `AddCircle.windingNumberIso`, `FundamentalGroup`, `HomotopyGroup`, `Abelianization`,
  `Subgroup.FiniteIndex`, `Subgroup.fg_of_index_ne_zero`, `Subgroup.index`,
  `Subgroup.exists_finiteIndex_of_leftCoset_cover`, `Subgroup.normalClosure`, `FreeGroup`,
  `FreeGroup.injective_lift_of_ping_pong`, `Monoid.Coprod`, `PresentedGroup`,
  `SimpleGraph.mulCayley`, `TopologicalSpace.generateFrom`, `Matrix.GeneralLinearGroup`,
  `Group.ResiduallyFinite`, `Group.rank`, `groupHomology` (finite cyclic groups).

### From Tau Ceti

- `TauCeti.VirtualHakenConjecture`, `TauCeti.VirtualFiberingConjecture`, `TauCeti.IsVirtuallyHaken`,
  `TauCeti.IsVirtuallyHaken.of_isFiniteCover`, `TauCeti.IsVirtuallyFibered`,
  `TauCeti.FibersOverCircle`, `TauCeti.MappingTorus`, `TauCeti.IsFiniteCover`,
  `TauCeti.IsFiniteCover.comp`, `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`,
  `TauCeti.IsAspherical`, `TauCeti.IsSphereBoundsBall`, `TauCeti.IsAtoroidal`,
  `TauCeti.IsSeifertFibered`, `TauCeti.IsHyperbolic`, `TauCeti.IsFiniteVolumeHyperbolic`,
  `TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`, `TauCeti.GeometrizationConjecture`,
  `TauCeti.GrushkoDecomposition`.
- `Subgroup.IsCofiniteKleinian`,
  `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`,
  `Subgroup.IsTorsionFreeKleinian`, `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`,
  `TauCeti.UpperHalfSpace`, `TauCeti.ConnectedCoveringSpace` and its monodromy theory, with the
  pointed classification of connected covers from the completed UniversalCovers roadmap.

### From TauCetiRoadmap.GeometricTopology

- §1.5 (tubular neighbourhoods), §5.2 (Dehn filling), §7.1 (complete hyperbolic manifolds as
  quotients), §7.3 (finite-volume hyperbolic 3-manifolds: compact cores, cusps, irreducibility),
  §7.3.1 (cusp lattices), §7.4 (the pinned propositions), §8.1 (Alexander's theorem, the sphere
  theorem, asphericity), §8.3 (Haken manifolds, infinite first homology), §8.4 (Seifert fibred
  spaces), §8.5 (atoroidal manifolds), §8.6 (geometrization and the Poincaré conjecture), §11.2
  (Moise, smoothings).

### From TauCetiRoadmap.DifferentialGeometry

- Layer 2 (orientations and the orientation double cover).

### From TauCetiRoadmap.AlgebraicTopology

- §4.7 (simplicial realizations are CW complexes), §6.3 (local homology and fundamental classes).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §2.11 (Schreier's formula), §4.11 (Grushko decompositions).

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §1.4 (word metrics), §2.2 (geometric actions), §§3.1–3.2 (hyperbolic spaces and their
  boundaries), §4.1 (hyperbolic groups), §4.2 (quasiconvex subgroups; in a hyperbolic group,
  quasiconvex equals undistorted), §4.3 (boundaries, the Švarc–Milnor lemma), §§5.1–5.4
  (convergence actions, conical and bounded parabolic points, geometric finiteness), §6.2
  (relatively hyperbolic groups).

### From TauCetiRoadmap.KleinianGroups

- §0.1 (the Möbius action), §1.1 (discreteness), §1.3 (covolume and cofiniteness).

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- §6.3 (Selberg's lemma in eigenvalue form).

### From TauCetiRoadmap.GraphManifolds

- §1.2 (half lives, half dies).

### From TauCetiRoadmap.SingularRicciFlows

- §7.2 (Morgan–Tian, proof of Claim 18.8: a null-homotopic embedded sphere bounds a homotopy
  ball).

### From TauCetiRoadmap.ClassifyingSpaces

- §2.1 (singular homology of a `K(G, 1)` is group homology).

## References

- I. Agol, *Criteria for virtual fibering*, J. Topol. 1 (2008), 269–284.
- I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and J. Manning,
  Doc. Math. 18 (2013), 1045–1087; arXiv 1204.2810.
- I. Agol, D. Groves and J. F. Manning, *Residual finiteness, QCERF and fillings of hyperbolic
  groups*, Geom. Topol. 13 (2009), 1043–1073; arXiv 0802.0709 (AGM09).
- I. Agol, D. Groves and J. F. Manning, *An alternate proof of Wise's malnormal special quotient
  theorem*, Forum Math. Pi 4 (2016), e1; arXiv 1405.0726 (AGM16).
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv 1205.0202.
- A. F. Beardon and B. Maskit, *Limit points of Kleinian groups and finite sided fundamental
  polyhedra*, Acta Math. 132 (1974), 1–12.
- N. Bergeron and D. T. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012),
  843–859.
- R. H. Bing, *Locally tame sets are tame*, Ann. of Math. (2) 59 (1954), 145–158.
- B. H. Bowditch, *Geometrical finiteness for hyperbolic groups*, J. Funct. Anal. 113 (1993),
  245–317.
- B. H. Bowditch, *Geometrical finiteness with variable negative curvature*, Duke Math. J. 77
  (1995), 229–274.
- B. H. Bowditch, *Relatively hyperbolic groups*, Internat. J. Algebra Comput. 22 (2012), 1250016.
- R. G. Burns, *On finitely generated subgroups of free products*, J. Austral. Math. Soc. 12
  (1971), 358–364; N. S. Romanovskii, *On the residual finiteness of free products with respect to
  subgroups*, Izv. Akad. Nauk SSSR 33 (1969), 1324–1329.
- R. G. Burns, A. Karrass and D. Solitar, *A note on groups with separable finitely generated
  subgroups*, Bull. Austral. Math. Soc. 36 (1987), 153–160.
- R. D. Canary, *Marden's tameness conjecture: history and applications*, arXiv 1008.0118 (Canary's
  survey).
- D. Cooper and D. Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped hyperbolic 3-manifolds*,
  Geom. Topol. 23 (2019), 241–298; arXiv 1705.02890.
- E. Chesebro, J. DeBlois and H. Wilton, *Some virtually special hyperbolic 3-manifold groups*,
  Comment. Math. Helv. 87 (2012), 727–787; arXiv 0903.5288.
- C. Druţu and M. Kapovich, *Geometric Group Theory*, Amer. Math. Soc. Colloquium Publications 63
  (2018) (DK18).
- D. Groves and J. F. Manning, *Dehn filling in relatively hyperbolic groups*, Israel J. Math. 168
  (2008), 317–429; arXiv math/0601311 (GM08).
- D. Groves and J. F. Manning, *Quasiconvexity and Dehn filling*, Amer. J. Math. 143 (2021),
  95–124; arXiv 1708.07968.
- D. Groves and J. F. Manning, *Specializing cubulated relatively hyperbolic groups*, J. Topol. 15
  (2022), 398–442.
- F. Haglund, *Finite index subgroups of graph products*, Geom. Dedicata 135 (2008), 167–209.
- F. Haglund and D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620 (HW08).
- M. Hall, Jr., *Coset representations in free groups*, Trans. Amer. Math. Soc. 67 (1949),
  421–432.
- A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002).
- G. C. Hruska and D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom. Topol. 13
  (2009), 1945–1988 (HW09).
- G. C. Hruska and D. T. Wise, *Finiteness properties of cubulated groups*, Compos. Math. 150
  (2014), 453–506; arXiv 1209.1074 (HW14).
- G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*,
  Algebr. Geom. Topol. 10 (2010), 1807–1856; arXiv 0801.4596.
- J. Kahn and V. Markovic, *Immersing almost geodesic surfaces in a closed hyperbolic three
  manifold*, Ann. of Math. 175 (2012), 1127–1190.
- J. Kahn and A. Wright, *Nearly Fuchsian surface subgroups of finite covolume Kleinian groups*,
  Duke Math. J. 170 (2021), 503–573; arXiv 1809.07211.
- M. Kapovich and B. Liu, *Geometric finiteness in negatively pinched Hadamard manifolds*, Ann.
  Acad. Sci. Fenn. Math. 44 (2019), 841–875; arXiv 1801.08239.
- S. Kojima, *Finite covers of 3-manifolds containing essential surfaces of Euler
  characteristic = 0*, Proc. Amer. Math. Soc. 101 (1987), 743–747.
- Y. Liu, *Virtual cubulation of nonpositively curved graph manifolds*, J. Topol. 6 (2013),
  793–822.
- Y. Liu and V. Markovic, *Homology of curves and surfaces in closed hyperbolic 3-manifolds*, Duke
  Math. J. 164 (2015), 2723–2808.
- J. Luecke, *Finite covers of 3-manifolds containing essential tori*, Trans. Amer. Math. Soc. 310
  (1988), 381–391.
- A. I. Mal'cev, *On homomorphisms onto finite groups*, Uchen. Zap. Ivanovskogo Gos. Ped. Inst. 18
  (1958), 49–60 (cited through MMP, §1).
- J. F. Manning and E. Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*, Pacific
  J. Math. 244 (2010), 309–334; arXiv 0811.4001.
- A. Minasyan, *Separable subsets of GFERF negatively curved groups*, J. Algebra 304 (2006),
  1090–1100.
- E. E. Moise, *Geometric Topology in Dimensions 2 and 3*, Graduate Texts in Mathematics 47,
  Springer (1977).
- J. W. Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*, in *The
  Smith Conjecture*, Academic Press (1984), 37–125.
- J. Morgan and G. Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Mathematics Monographs 3,
  Amer. Math. Soc. (2007); arXiv math/0607607.
- G. A. Niblo and D. T. Wise, *Subgroup separability, knot groups and graph manifolds*, Proc.
  Amer. Math. Soc. 129 (2001), 685–693.
- D. V. Osin, *Relatively hyperbolic groups: intrinsic geometry, algebraic properties, and
  algorithmic problems*, Mem. Amer. Math. Soc. 179 (2006), no. 843; arXiv math/0404040 (Osin 2006).
- D. V. Osin, *Peripheral fillings of relatively hyperbolic groups*, Invent. Math. 167 (2007),
  295–326; arXiv math/0510195 (Osin 2007).
- P. Przytycki and D. T. Wise, *Graph manifolds with boundary are virtually special*, J. Topol. 7
  (2014), 419–435; *Mixed 3-manifolds are virtually special*, J. Amer. Math. Soc. 31 (2018),
  319–347.
- P. Scott, *Subgroups of surface groups are almost geometric*, J. London Math. Soc. (2) 17 (1978),
  555–565.
- P. Scott, *The geometries of 3-manifolds*, Bull. London Math. Soc. 15 (1983), 401–487.
- W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton lecture notes (1980)
  (Thurston's notes).
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. 6 (1982), 357–381 (Questions 15–18).
- H. Wilton, *Elementarily free groups are subgroup separable*, Proc. London Math. Soc. (3) 95
  (2007), 473–496.
- D. T. Wise, *The structure of groups with a quasiconvex hierarchy*, Annals of Mathematics
  Studies 209 (2021), Theorem 14.29 (cited for attribution only).
- A. Yaman, *A topological characterisation of relatively hyperbolic groups*, J. Reine Angew.
  Math. 566 (2004), 41–89.
