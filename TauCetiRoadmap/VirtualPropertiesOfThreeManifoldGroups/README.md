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
- *Manning–Martínez-Pedroza, Proposition 5.3, unconditionally.* Every lattice in `PSL(2, ℂ)` is
  LERF.
- *Agol's Corollary 9.4.* Every finitely generated Kleinian group is LERF.
- *Thurston's Questions 15–18 (1982).* Every hyperbolic 3-manifold of finite volume has LERF
  fundamental group, is virtually Haken, has a finite cover of positive first Betti number, and is
  virtually fibred.

The roadmap is where 3-manifold topology, Kleinian groups and cube complexes meet. It consumes
CubulatedHyperbolicGroupsAreVirtuallySpecial for the virtual compact specialness of cocompact
Kleinian groups (Bergeron–Wise and Agol); VirtualFibering for Agol's fibering criterion for
3-manifolds with virtually RFRS fundamental group; TamenessAndTheCoveringTheorem for the dichotomy
that a finitely generated subgroup of a lattice is geometrically finite or a virtual fibre, and for
the embedding of freely indecomposable Kleinian groups in lattices;
RelativelyHyperbolicGroupsAndDehnFilling and GeometricConvergenceOfHyperbolicManifolds for
relatively hyperbolic and orbifold Dehn filling; and GeometrizationAndItsConsequences for the
reduction of the aspherical case to the hyperbolic one. It discharges the pinned propositions
`TauCeti.VirtualHakenConjecture` and `TauCeti.VirtualFiberingConjecture` that GeometricTopology
states.

Layer 1 sets up virtual properties of groups and finite covers of manifolds. Layer 2 relates
hyperbolic 3-manifolds to Kleinian groups, identifies geometric finiteness with relative
quasiconvexity, and bounds the distortion of relatively quasiconvex subgroups. Layer 3 proves
Agol's Theorem 9.2 for closed hyperbolic manifolds, and Layer 4 his Theorem 9.1 for closed
aspherical ones. Layer 5 proves subgroup separability for lattices by orbifold Dehn filling, and
Layer 6 for all finitely generated Kleinian groups. Layer 7 proves that the fundamental groups of
cusped hyperbolic 3-manifolds are virtually compact special and that these manifolds virtually
fibre. Layer 8 collects the answers to Thurston's questions and the examples that mark the limits
of the theory.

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
  GeometrizationAndItsConsequences (Conventions).
- **Kleinian groups.** `ℍ³` is `TauCeti.UpperHalfSpace ℂ` and `Ĉ = OnePoint ℂ`, with the actions
  of `PSL(2, ℂ)` of GeometricallyFiniteKleinianGroups (Conventions). A *Kleinian group* is a
  subgroup `Γ ≤ PSL(2, ℂ)` with `DiscreteTopology Γ`; torsion is allowed. A *lattice* is a Kleinian
  group of finite covolume, `Subgroup.IsCofiniteKleinian`; it is *cocompact* when it has no
  parabolic element (`Matrix.ProjectiveSpecialLinearGroup.IsParabolic`), equivalently when
  `ℍ³/Γ` is compact (GeometricallyFiniteKleinianGroups §4.4). Limit sets, geometric finiteness
  (`IsGeometricallyFinite`, every limit point conical or bounded parabolic), convex cocompactness
  and quasi-Fuchsian groups are those of GeometricallyFiniteKleinianGroups. For a lattice `Γ`
  with parabolic elements, its *peripheral structure* `P` is a family of representatives of the
  conjugacy classes of maximal parabolic subgroups (finitely many, each virtually `ℤ²`,
  GeometricallyFiniteKleinianGroups §4.4); `(Γ, P)` is relatively hyperbolic
  (GeometricallyFiniteKleinianGroups §5.3). For a cocompact lattice `P` is empty.
- **Virtual fibre subgroups.** A subgroup `H ≤ Γ` is a *virtual fibre subgroup* as in
  TamenessAndTheCoveringTheorem (Conventions): there are a finite-index `Γ₀ ≤ Γ` and a finitely
  generated `K ⊴ Γ₀` with `Γ₀/K ≅ ℤ` and `K ≤ H` of finite index.
- **Group properties.** Separability, residual finiteness and LERF (`IsLERF`: every finitely
  generated subgroup is closed in the profinite topology) are those of
  ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3, 1.5. *QCERF* for a hyperbolic group means
  that every quasiconvex subgroup is separable. Hyperbolic groups, quasiconvexity and undistorted
  subgroups are those of GromovHyperbolicGroups; in a hyperbolic group the quasiconvex subgroups
  are the undistorted ones (GromovHyperbolicGroups §8.1). Relatively hyperbolic pairs, relatively
  quasiconvex and fully relatively quasiconvex subgroups, fillings `G → G(N) = G/⟪⋃ N_i⟫`,
  *sufficiently long* fillings (avoiding a finite set `B ⊆ G ∖ {1}`) and `H`-fillings are those of
  RelativelyHyperbolicGroupsAndDehnFilling (Conventions, §§1.3, 2.1, 6.1, 6.3).
- **Special, large, RFRS.** Virtually compact special groups are those of
  PolyhedralAndCubicalComplexesDictionary §9.4, stated in Lean through the stand-in
  `IsVirtuallyConvexInRAAG` of RightAngledArtinGroupsAndSpecialCubeComplexes (equivalent by
  its §4.4). *Large* (`IsLarge`: a finite-index subgroup surjects onto the free group of rank two),
  `IsRFRS` and `IsVirtuallyRFRS` are those of RightAngledArtinGroupsAndSpecialCubeComplexes
  (Conventions, §8.1). *Linear over `ℤ`* means injective into some `GL(n, ℤ)`.
- **Virtual Betti numbers.** For a group `G`, `b₁(G) ∈ ℕ∞` is the supremum of the `n` such that
  `G` surjects onto `ℤⁿ`; for finitely generated `G` it is the rank of `H₁(G; ℤ)` modulo torsion.
  The *virtual first Betti number* `vb₁(G)` is the supremum of `b₁(K)` over finite-index `K ≤ G`.
  For a manifold `M`, `vb₁(M) = vb₁(π₁(M))`; by covering space theory (Layer 1) it is the
  supremum of `b₁` over connected finite covers.
- **Citations.** "Agol" is Agol, *The virtual Haken conjecture*, Doc. Math. 18 (2013), arXiv
  1204.2810, in its arXiv numbering; "Agol 2008" is Agol, *Criteria for virtual fibering*. "AFW"
  is Aschenbrenner–Friedl–Wilton, *3-manifold groups*, arXiv 1205.0202. "MMP" is
  Manning–Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*, arXiv 0811.4001.
  "GM21" is Groves–Manning, *Quasiconvexity and Dehn filling*, Amer. J. Math. 143 (2021), arXiv
  1708.07968. "CF" is Cooper–Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped hyperbolic
  3-manifolds*, arXiv 1705.02890. "Hruska" is Hruska, *Relative hyperbolicity and relative
  quasiconvexity for countable groups*, arXiv 0801.4596.

## Layer 1: virtual properties and finite covers

### 1.1 Virtual properties of groups

Define `b₁(G)` and `vb₁(G)` (Conventions) and, for a predicate `Q` on groups, *virtually `Q`*:
some finite-index subgroup satisfies `Q`. Prove:

- `b₁(G) ≥ n` iff `Hom(G, ℤ)` contains `n` linearly independent homomorphisms; for finitely
  generated `G`, `b₁(G)` is the `ℚ`-dimension of `H₁(G; ℚ)`, through Mathlib's `Abelianization`;
- `b₁(K) ≥ b₁(G)` for finite-index `K ≤ G` (restriction of a surjection to `ℤⁿ` has finite-index
  image, again of rank `n`); hence `vb₁` is invariant under passing to finite-index subgroups and
  overgroups, and under isomorphism;
- a large group has `vb₁ = ∞`: finite-index subgroups of the free group `F₂` have unbounded rank
  (Schreier's formula, Mathlib `Group.rank` with FreeGroupsAndLimitGroups §2.11), and their
  preimages in the finite-index subgroup surjecting onto `F₂` surject onto free abelian groups of
  unbounded rank;
- largeness, being linear over `ℤ`, residual finiteness, LERF, virtual RFRS and virtual compact
  specialness pass to finite-index overgroups (for linearity, induce the representation:
  `G ↪ GL(n[G : K], ℤ)`) and to finite-index subgroups (for largeness, intersect the subgroup
  surjecting onto `F₂` with the given one: the image is of finite index in `F₂`, hence free of rank
  at least two, and surjects onto `F₂`);
- a large group is not virtually solvable, and an infinite virtually solvable group is not large.

*Needs:* ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 8.3; FreeGroupsAndLimitGroups §2.11; Mathlib
`Abelianization`, `Subgroup.FiniteIndex`, `Subgroup.fg_of_index_ne_zero`.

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
  finite-index subgroups of `π₁(M, x)`, the degree being the index (Mathlib's covering space theory
  `IsCoveringMap` with the classification of connected covers); a cover of a cover of finite degree
  is a finite cover (`TauCeti.IsFiniteCover.comp`);
- for `p : N → M` a finite cover of a smooth or topological 3-manifold, `N` is a 3-manifold of the
  same kind, compact iff `M` is, and the pullback of a complete hyperbolic metric of finite volume
  is complete, hyperbolic and of finite volume, the volume multiplied by the degree; so finite
  covers of closed (finite-volume) hyperbolic 3-manifolds are closed (finite-volume) hyperbolic;
- `TauCeti.IsVirtuallyHaken` and `TauCeti.IsVirtuallyFibered` pass from a finite cover to the
  base (`TauCeti.IsVirtuallyHaken.of_isFiniteCover`, and its analogue for `IsVirtuallyFibered`
  through `TauCeti.IsFiniteCover.comp`);
- the orientation double cover of a non-orientable smooth manifold (DifferentialGeometry Layer 2) is
  a connected orientable finite cover of degree two; asphericity passes to and from finite covers,
  since homotopy groups in degrees at least two agree.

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

Prove:

- a space that fibres over the circle has `π₁` surjecting onto `ℤ` (GeometricTopology §7.4), so
  `b₁ ≥ 1`; a virtually fibred `M` has `vb₁(M) ≥ 1`;
- if a closed 3-manifold `M` whose universal cover is `ℝ³` fibres over the circle, the fibre is a
  closed surface with infinite fundamental group, and `M` is Haken (GeometricTopology §7.4, the
  target proving that a fibre of infinite fundamental group is incompressible and bicollared, and
  that `M` is irreducible);
- for a compact 3-manifold `M̄` with boundary a union of tori that fibres over the circle with fibre
  `F`, the interior `int M̄` is homeomorphic to the mapping torus of the restriction of the
  monodromy to `int F`, so `int M̄` fibres over the circle; a finite cover of `M̄` restricts to a
  finite cover of `int M̄`.

*Needs:* §1.2; GeometricTopology §7.4; VirtualFibering §2.1; Tau Ceti `TauCeti.FibersOverCircle`,
`TauCeti.MappingTorus`, `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`.

**Checks.**

- `S² × S¹` fibres over the circle with fibre `S²`, which is not incompressible in the Haken sense;
  it is not Haken, and its universal cover is `S² × ℝ`, not `ℝ³`.
- `T³` fibres with fibre `T²`, and is Haken.
- The figure-eight knot exterior fibres with fibre a once-punctured torus, and its interior is the
  mapping torus of the induced Anosov map of the punctured torus.

### Dependencies

Mathlib's covering space theory and abelianization; Tau Ceti's finite covers, virtual Haken and
virtual fibering predicates; GeometricTopology §7.4; DifferentialGeometry Layer 2;
VirtualFibering §2.1; ResidualFinitenessAndSubgroupSeparability Layers 1–2;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 8.3; FreeGroupsAndLimitGroups §2.11.

## Layer 2: hyperbolic 3-manifolds and Kleinian groups

### 2.1 Hyperbolic 3-manifolds as quotients

Prove:

- an orientable complete hyperbolic 3-manifold `M` is isometric to `ℍ³/Γ` for a torsion-free
  Kleinian group `Γ ≅ π₁(M)`, unique up to conjugacy (GeometricTopology §7.1, the developing map;
  orientability puts `Γ` in `PSL(2, ℂ)`); `M` has finite volume iff `Γ` is a lattice, and is
  compact iff `Γ` is a cocompact lattice (GeometricallyFiniteKleinianGroups §4.4);
- conversely, for a torsion-free lattice `Γ`, `ℍ³/Γ` is an orientable finite-volume hyperbolic
  3-manifold;
- an orientable cusped finite-volume hyperbolic 3-manifold `M` is torus-ended, with compact core
  `M̄` a compact connected orientable irreducible 3-manifold whose boundary is a nonempty union of
  incompressible tori, `int M̄ ≅ M` and `π₁(M̄) ≅ Γ`, the boundary tori giving the maximal parabolic
  subgroups up to conjugacy (GeometrizationAndItsConsequences §1.3; GeometricTopology §7.3);
- `M` and `M̄` are aspherical, `Γ` is infinite and torsion-free and not virtually solvable (a
  lattice contains a free group of rank two, by ping-pong on loxodromic elements with distinct
  fixed points, which are dense in `Ĉ × Ĉ`, GeometricallyFiniteKleinianGroups §2.4), and closed
  hyperbolic manifolds are irreducible (GeometrizationAndItsConsequences §3.5).

*Needs:* §1.2; GeometricTopology §§7.1, 7.3; GeometricallyFiniteKleinianGroups §§2.4, 4.4;
GeometrizationAndItsConsequences §§1.3, 3.5; Mathlib `FreeGroup.injective_lift_of_ping_pong`.

**Checks.**

- The Weeks manifold is `ℍ³/Γ` with `Γ` a cocompact torsion-free lattice and `b₁ = 0`.
- The figure-eight knot complement is `ℍ³/Γ` with `Γ` of index 12 in `PSL(2, 𝒪₋₃)`, a lattice
  with one conjugacy class of maximal parabolic subgroups, isomorphic to `ℤ²`.
- `PSL(2, ℤ[i])` is a lattice with torsion; it is not the group of a manifold, and its torsion-free
  finite-index subgroups are.

### 2.2 Geometrically finite equals relatively quasiconvex

Let `Γ` be a lattice with peripheral structure `P`. Prove (Hruska, Corollary 1.3, in the case of
`ℍ³`): a finitely generated `H ≤ Γ` is geometrically finite iff it is relatively quasiconvex in
`(Γ, P)`. For cocompact `Γ`, `P` is empty and this is GeometricallyFiniteKleinianGroups §5.2
(geometrically finite equals quasiconvex). Route, assembled here:

- for non-elementary `H`, GeometricallyFiniteKleinianGroups §5.4 identifies geometric finiteness
  of `H` with the action of `H` on its limit set in the Bowditch boundary `∂(Γ, P) ≅ Ĉ` being a
  geometrically finite convergence action; this is Hruska's definition QC-1, equivalent to relative
  quasiconvexity by RelativelyHyperbolicGroupsAndDehnFilling §6.1;
- elementary `H` are geometrically finite (GeometricallyFiniteKleinianGroups §4.3) and relatively
  quasiconvex: finite subgroups and subgroups of conjugates of members of `P` by
  RelativelyHyperbolicGroupsAndDehnFilling §6.2, and a virtually cyclic group generated up to finite
  index by a loxodromic element because it is undistorted
  (RelativelyHyperbolicGroupsAndDehnFilling §5.1) and finitely generated undistorted subgroups are
  relatively quasiconvex (RelativelyHyperbolicGroupsAndDehnFilling §6.2).

Deduce: a subgroup commensurable with a geometrically finite subgroup is geometrically finite; a
subgroup containing a relatively quasiconvex subgroup with finite index is relatively quasiconvex
(the two are at finite Hausdorff distance in the relative Cayley graph).

*Needs:* §2.1; GeometricallyFiniteKleinianGroups §§4.3, 5.2, 5.3, 5.4;
RelativelyHyperbolicGroupsAndDehnFilling §§5.1, 6.1, 6.2.

**Checks.**

- The peripheral `ℤ²` of the figure-eight knot group is geometrically finite and relatively
  quasiconvex; the fibre group, free of rank two, is neither: its limit set is `Ĉ` while it has
  infinite index.
- A cyclic parabolic subgroup `⟨μ⟩` of a cusp group is relatively quasiconvex but not fully
  relatively quasiconvex.

### 2.3 Distortion of relatively quasiconvex subgroups

Prove (Hruska, Theorem 10.5): for a relatively hyperbolic `(G, P)` with finite generating set,
and a relatively quasiconvex `H` with its induced peripheral structure `O` of subgroups
`H ∩ gP_ig⁻¹` (RelativelyHyperbolicGroupsAndDehnFilling §6.2), the distortion of `H` in `G` is
bounded above and below, up to the usual equivalence of functions, by the maximum of the
distortions of the members of `O` in the corresponding `gP_ig⁻¹`. Route: Hruska §10, through the
relative Cayley graph and the decomposition of a geodesic into peripheral excursions. Deduce:

- if every `H ∩ gP_ig⁻¹` is undistorted in `gP_ig⁻¹`, then `H` is undistorted in `G`;
- *the hyperbolic case.* If `G` is hyperbolic relative to a family of virtually cyclic subgroups,
  then `G` is hyperbolic (RelativelyHyperbolicGroupsAndDehnFilling §5.2), and every relatively
  quasiconvex subgroup of `(G, P)` is quasiconvex: every subgroup of a virtually cyclic group is
  finite or of finite index, hence undistorted.

*Needs:* RelativelyHyperbolicGroupsAndDehnFilling §§2.3, 5.2, 6.1, 6.2; GromovHyperbolicGroups §8.1.

**Checks.**

- For `P` empty the statement is trivial; for `G = ℤ²` relative to itself, `H = ⟨(1, 0)⟩` is
  relatively quasiconvex and undistorted, while in the Heisenberg group relative to itself the
  centre is relatively quasiconvex and distorted (quadratically), matching its distortion in the
  peripheral subgroup.
- In `ℤ² ∗ ℤ` relative to `(ℤ²)` every subgroup `⟨v, t⟩ ≅ ℤ ∗ ℤ` with `v ∈ ℤ² ∖ {0}` is
  undistorted.

### Dependencies

GeometricTopology §§7.1, 7.3; GeometricallyFiniteKleinianGroups Layers 2, 4 and 5;
GeometrizationAndItsConsequences §§1.3, 3.5; RelativelyHyperbolicGroupsAndDehnFilling Layers 2, 5
and 6; GromovHyperbolicGroups §8.1.

## Layer 3: closed hyperbolic 3-manifolds

### 3.1 Virtual compact specialness

Let `Γ` be a cocompact lattice, torsion allowed. Consume
(CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1, Bergeron–Wise, Theorem 5.3, with Agol, Theorem
1.1): `Γ` is hyperbolic, virtually compact special, linear over `ℤ`, large and virtually RFRS, and
every geometrically finite subgroup of `Γ` is separable. Deduce:

- `vb₁(Γ) = ∞` (§1.1);
- every geometrically finite subgroup of `Γ` is a virtual retract
  (RightAngledArtinGroupsAndSpecialCubeComplexes §6.2, for quasiconvex subgroups of hyperbolic
  virtually compact special groups, through GeometricallyFiniteKleinianGroups §5.2);
- products `H₁H₂` of geometrically finite subgroups are separable
  (RightAngledArtinGroupsAndSpecialCubeComplexes §7.5);
- for a closed hyperbolic 3-manifold `M`, possibly non-orientable, `π₁(M)` has all these
  properties: it contains the cocompact torsion-free lattice of its orientation double cover with
  index at most two (§§1.2, 2.1), and they pass to finite-index overgroups (§1.1).

*Needs:* §§1.1, 1.2, 2.1; CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1;
RightAngledArtinGroupsAndSpecialCubeComplexes §§6.2, 7.5; GeometricallyFiniteKleinianGroups §5.2.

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
orientation double cover (§1.2), a closed orientable hyperbolic `M'`; `M'` is irreducible with
infinite `π₁(M')` (§2.1), and `π₁(M')` is virtually RFRS (§3.1); VirtualFibering §5.4 (Agol 2008,
with `π₁` infinite) makes `M'` virtually fibred, hence `M` (§1.2). Deduce, from
VirtualFibering §6.1: for every `k`, `M` has a finite cover whose Thurston norm ball has at least
`k` fibred faces, pairwise neither equal nor opposite.

Agol derives the fibering from Wise's manuscript (Agol, proof of Theorem 9.2, citing Wise,
Corollary 14.3); the route here uses Agol 2008 instead.

*Needs:* §§1.2, 2.1, 3.1; VirtualFibering §§5.4, 6.1; Tau Ceti
`TauCeti.VirtualFiberingConjecture`.

**Checks.**

- The Weeks manifold has `b₁ = 0`, so it does not fibre; some finite cover does.
- `Σ₂ × S¹` fibres although it is not hyperbolic: the hypothesis is sufficient, not necessary.
- There are closed hyperbolic manifolds with `b₁ = 1` that do not fibre (GeometricTopology §7.4,
  Checks): "virtually" cannot be removed.

### 3.3 Virtual Haken

Prove `TauCeti.VirtualHakenConjecture` (`virtual_haken_conjecture`): a closed hyperbolic
3-manifold is virtually Haken. Route: a fibred finite cover (§3.2) is closed with universal cover
`ℍ³ ≅ ℝ³`, so it is Haken (§1.3).

*Needs:* §§1.3, 3.2; Tau Ceti `TauCeti.VirtualHakenConjecture`.

**Checks.**

- The Weeks manifold contains no closed incompressible surface, so it is not Haken, while a finite
  cover is.

### 3.4 Subgroup separability of cocompact lattices

Prove Agol's Theorem 9.2, second part: every cocompact lattice `Γ` is LERF; in particular
`π₁(M)` is LERF and large for every closed hyperbolic 3-manifold `M`. Route (Agol, proof of
Theorem 9.2, completed: Agol, Corollary 1.2 gives separability only of quasiconvex subgroups):

- reduce to torsion-free `Γ` by Selberg's lemma (ResidualFinitenessAndSubgroupSeparability §3.3)
  and ResidualFinitenessAndSubgroupSeparability §2.2;
- a finitely generated `H ≤ Γ` is geometrically finite or a virtual fibre subgroup
  (TamenessAndTheCoveringTheorem §8.2); in the first case `H` is separable by §3.1, in the second
  by the virtual-fibre separability lemma (ResidualFinitenessAndSubgroupSeparability §5.2, with
  `Γ₀/K ≅ ℤ` polycyclic).

*Needs:* §3.1; TamenessAndTheCoveringTheorem §8.2; ResidualFinitenessAndSubgroupSeparability §§2.2,
3.3, 5.2.

**Checks.**

- The fibre subgroup of a fibred closed hyperbolic manifold is separable though not quasiconvex:
  the second case of the route is needed.
- `F₂ × F₂` is not LERF, so it is not a subgroup of any cocompact lattice; indeed it contains `ℤ²`.

### Dependencies

Layers 1–2; CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1; VirtualFibering §§5.4, 6.1;
TamenessAndTheCoveringTheorem §8.2; ResidualFinitenessAndSubgroupSeparability §§2.2, 3.3, 5.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §§6.2, 7.5; GeometricallyFiniteKleinianGroups §5.2.

## Layer 4: closed aspherical 3-manifolds

### 4.1 Closed aspherical 3-manifolds

Let `M` be a closed aspherical 3-manifold. Prove:

- `π₁(M)` is infinite and torsion-free: a finite `π₁` would make the universal cover a closed
  contractible 3-manifold, whose `H₃` is `ℤ` (orientable) or whose orientation cover has `H₃ = ℤ`;
  and `M` is a finite `K(π₁(M), 1)` of dimension three, so `π₁(M)` has finite cohomological
  dimension and no torsion;
- if `M` is orientable, it is irreducible: an embedded locally flat sphere is null-homotopic
  (`π₂(M) = 0`), so it bounds a homotopy ball, which is a ball by the Poincaré conjecture; this is
  the argument of GeometrizationAndItsConsequences §3.5, which uses only `π₂ = 0`, and it is stated
  here for aspherical `M`;
- the orientation double cover of a non-orientable `M` is closed, orientable and aspherical (§1.2).

*Needs:* §1.2; GeometrizationAndItsConsequences §§2.2, 3.5; Tau Ceti `TauCeti.IsAspherical`,
`TauCeti.IsSphereBoundsBall`.

**Checks.**

- `S³` and `ℝP³` have `π₃ ≅ ℤ`, and `S² × S¹` and `ℝP³ # ℝP³` have `π₂ ≠ 0`; none is aspherical.
- `ℝP² × S¹` is non-orientable with `π₂ ≅ ℤ` and is not aspherical; the Klein bottle times `S¹` is
  non-orientable and aspherical, with orientation double cover `T³`.

### 4.2 Agol's Theorem 9.1

Prove Agol, Theorem 9.1 (`isVirtuallyHaken_of_isAspherical`): a closed aspherical 3-manifold `M`,
given as a compact Hausdorff topological manifold charted on `ℝ³` with `TauCeti.IsAspherical M x`,
is virtually Haken (`TauCeti.IsVirtuallyHaken M`). This is GeometricTopology §7.4's
`agol_virtually_haken_of_aspherical`. Route (the geometrization reduction that Agol calls well
known):

- smooth `M` (GeometricTopology §11.2) and pass to the orientation double cover `M'` (§§1.2, 4.1),
  closed, orientable, irreducible and aspherical with infinite `π₁`;
- if `M'` contains a locally flat incompressible torus, it is bicollared (two-sided, being an
  orientable surface in an orientable manifold; GeometricTopology §2.1), so `M'` is Haken;
- otherwise `M'` is atoroidal (`TauCeti.IsAtoroidal`). If `M'` is Seifert fibred, it has a finite
  cover that is Haken (SeifertFiberedSpaces §7.2: closed orientable irreducible Seifert fibred with
  infinite `π₁`). If it is not Seifert fibred, it is hyperbolic
  (GeometrizationAndItsConsequences §3.5) and virtually Haken by §3.3;
- a finite cover of `M'` is a finite cover of `M` (§1.2).

The hyperbolic case `TauCeti.VirtualHakenConjecture` is the special case of closed hyperbolic `M`,
which is aspherical, its universal cover being `ℍ³` (§2.1).

*Needs:* §§1.2, 2.1, 3.3, 4.1; GeometrizationAndItsConsequences §3.5; SeifertFiberedSpaces §7.2;
GeometricTopology §§2.1, 7.4, 11.2; Tau Ceti `TauCeti.IsVirtuallyHaken`, `TauCeti.IsAtoroidal`,
`TauCeti.IsSeifertFibered`.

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
  `b₁ ≥ 6` (SeifertFiberedSpaces §7.2, Checks).

### Dependencies

Layers 1–3; GeometrizationAndItsConsequences §§2.2, 3.5; SeifertFiberedSpaces §7.2;
GeometricTopology §§2.1, 7.4, 11.2.

## Layer 5: subgroup separability of lattices

### 5.1 Orbifold Dehn fillings as group quotients

Let `Γ` be a torsion-free lattice with parabolic elements and peripheral structure `P = (P_1, …,
P_m)`, `P_i ≅ ℤ²` the cusp groups of the boundary tori of the compact core (§2.1). Prove: there is a
finite set `E ⊆ ⋃ P_i ∖ {1}` such that for every choice of `n_i ∈ P_i ∖ {1}` whose nonzero powers
avoid `E`, the filling `Γ(⟨n_1⟩, …, ⟨n_m⟩)` is isomorphic, compatibly with the quotient map from
`Γ`, to a cocompact lattice (with torsion when some `n_i` is a proper power). Route: write `n_i =
(μ_i^{p_i} λ_i^{q_i})^{k_i}` with `(p_i, q_i)` primitive;
GeometricConvergenceOfHyperbolicManifolds §4.2 (orbifold Dehn fillings, with every cusp filled, `J`
the set of all cusps) gives, outside finite sets `E_i ⊆ ℤ²` of vectors, a lattice `Γ_c ≅
π₁(M̄)/⟪n_1, …, n_m⟫` with no cusps, hence cocompact (GeometricallyFiniteKleinianGroups §4.4); the
isomorphism is induced by the holonomy `ρ_c`, so it is compatible with the quotient map. Deduce: for
every finite `B ⊆ Γ ∖ {1}` and every choice of primitive directions there are such fillings with all
`n_i` avoiding `B` and `E`, by taking high powers.

*Needs:* §2.1; GeometricConvergenceOfHyperbolicManifolds §4.2;
GeometricallyFiniteKleinianGroups §4.4.

**Checks.**

- For the figure-eight knot group and `n = μᵏ`, `k ≥ 4`, the filling is the orbifold with
  underlying space `S³` and the figure-eight knot as cone locus of angle `2π/k`; for `k = 2, 3` it
  is spherical or Euclidean, which is why `E` is a set of vectors and not of slopes
  (GeometricConvergenceOfHyperbolicManifolds §4.2, Checks).
- The filling is never `Γ` modulo a finite-index subgroup of `P_i`: such a quotient is not a
  3-orbifold group in general, and `P_i/⟨n_i⟩ ≅ ℤ × ℤ/k` is infinite.

### 5.2 Manning–Martínez-Pedroza, Proposition 5.3

Prove (MMP, Proposition 5.3, with its hypothesis discharged by §3.4): every lattice `Γ` is LERF
(`isLERF_of_isCofiniteKleinian`). Route (MMP, proof of Proposition 5.3):

- reduce to torsion-free `Γ` with parabolic elements
  (ResidualFinitenessAndSubgroupSeparability §§2.2, 3.3; the cocompact case is §3.4);
- let `Q ≤ Γ` be finitely generated and `g ∉ Q`. If `Q` is not geometrically finite it is a virtual
  fibre subgroup (TamenessAndTheCoveringTheorem §8.2), separable by
  ResidualFinitenessAndSubgroupSeparability §5.2;
- otherwise `Q` is relatively quasiconvex (§2.2). The members of `P` are `ℤ²`, slender and LERF, so
  MMP, Theorem 1.7 (RelativelyHyperbolicGroupsAndDehnFilling §11.2) gives a fully relatively
  quasiconvex `H ⊇ Q` with `g ∉ H`;
- choose cyclic filling kernels `N_i = ⟨n_i⟩` as in §5.1, long enough for the Dehn filling theorem
  (RelativelyHyperbolicGroupsAndDehnFilling §8.1) and for
  RelativelyHyperbolicGroupsAndDehnFilling §§9.2–9.3 with `F = {g}`, and `H`-fillings: there are
  finitely many `H`-conjugacy classes of infinite intersections `H ∩ tP_it⁻¹`, each of finite index
  in `tP_it⁻¹` by fullness, so a power of any `n_i` lies in all the corresponding `t⁻¹Ht ∩ P_i`;
- then `π : Γ → Γ(N)` maps onto a cocompact lattice (§5.1), `π(H)` is relatively quasiconvex in
  `(Γ(N), π(P))` with `π(g) ∉ π(H)` (RelativelyHyperbolicGroupsAndDehnFilling §§9.2, 9.3). Each
  `π(P_i) ≅ P_i/N_i` is virtually cyclic, so `π(H)` is quasiconvex in the hyperbolic group `Γ(N)` by
  the hyperbolic case of §2.3; MMP's proof uses this step without comment. By §3.1, `π(H)` is
  separable, and composing with `π` separates `g` from `H ⊇ Q`.

*Needs:* §§2.2, 2.3, 3.1, 3.4, 5.1; TamenessAndTheCoveringTheorem §8.2;
ResidualFinitenessAndSubgroupSeparability §§2.2, 3.3, 5.2;
RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 11.2.

**Checks.**

- For `Q` a cusp group `ℤ²`, `H = Q` is already full, and the filling separates `g` from `Q` as
  soon as `g` survives with `π(g) ∉ π(Q)`.
- For `Q` a cyclic parabolic subgroup `⟨μ⟩`, `Q` is not full, and the enlargement to a full `H`
  is needed: with `g = λ`, a filling with `N = ⟨λ μᵏ⟩` maps `λ` into `π(Q)`.
- Torsion-free with parabolics: the figure-eight knot group is LERF.

### Dependencies

Layers 2–3; GeometricConvergenceOfHyperbolicManifolds §4.2; GeometricallyFiniteKleinianGroups §4.4;
TamenessAndTheCoveringTheorem §8.2; ResidualFinitenessAndSubgroupSeparability §§2.2, 3.3, 5.2;
RelativelyHyperbolicGroupsAndDehnFilling §§8.1, 9.2, 9.3, 11.2.

## Layer 6: Kleinian groups are LERF

### 6.1 Agol's Corollary 9.4

Prove Agol, Corollary 9.4 (`isLERF_of_fg_kleinian`): every finitely generated Kleinian group `Γ` is
LERF. Route:

- Selberg's lemma gives a torsion-free normal `Γ₀ ≤ Γ` of finite index
  (ResidualFinitenessAndSubgroupSeparability §3.3), and LERF passes from `Γ₀` to `Γ`
  (ResidualFinitenessAndSubgroupSeparability §2.2);
- `Γ₀` has a Grushko decomposition `Γ₀ ≅ G₁ ∗ ⋯ ∗ G_p ∗ F_q` (TamenessAndTheCoveringTheorem §10.4),
  each `G_j` isomorphic to a subgroup of a torsion-free lattice, which is LERF by §5.2, so `G_j` is
  LERF (ResidualFinitenessAndSubgroupSeparability §1.5); `F_q` is LERF
  (ResidualFinitenessAndSubgroupSeparability §7.2);
- a free product of LERF groups is LERF (Burns–Romanovskii,
  ResidualFinitenessAndSubgroupSeparability §8.2), and LERF is invariant under isomorphism
  (ResidualFinitenessAndSubgroupSeparability §1.5).

Agol states the corollary for "Kleinian groups"; finite generation is part of the statement, as
in MMP, Corollary 1.5 and in Thurston's Question 15. Agol's proof cites the embedding of every
Kleinian group in a lattice; TamenessAndTheCoveringTheorem §10.4 proves it only for the factors of
a Grushko decomposition, and Burns–Romanovskii supplies the rest.

Deduce: every finitely generated subgroup of a finitely generated Kleinian group is separable; in
particular geometrically finite subgroups are.

*Needs:* §5.2; TamenessAndTheCoveringTheorem §10.4; ResidualFinitenessAndSubgroupSeparability §§1.5,
2.2, 3.3, 7.2, 8.2.

**Checks.**

- A Schottky group is free, and LERF by M. Hall; a quasi-Fuchsian group is a surface group, LERF by
  Scott.
- `PSL(2, ℤ[i])` has torsion and is LERF through its torsion-free finite-index subgroups.
- The free product of two quasi-Fuchsian groups, realised by Klein combination, is Kleinian and
  LERF, its Grushko factors being the two surface groups.
- The free product `Λ₁ ∗ Λ₂` of two torsion-free cocompact lattices is not Kleinian: it would have
  cohomological dimension three, so its quotient manifold would be closed (a non-compact one
  deformation retracts onto its compact core, which has a spine of dimension two), and the
  fundamental group of a closed aspherical 3-manifold is freely indecomposable. Two LERF groups
  can thus have a LERF free product that is not Kleinian; LERF of free products is a statement
  about groups, not about Kleinian groups.

### Dependencies

Layer 5; TamenessAndTheCoveringTheorem §10.4; ResidualFinitenessAndSubgroupSeparability §§1.5,
2.2, 3.3, 7.2, 8.2.

## Layer 7: cusped hyperbolic 3-manifolds

Throughout, `Γ` is a torsion-free lattice with parabolic elements, `M = ℍ³/Γ`, with cusps
`V_1, …, V_m` and peripheral structure `P = (P_1, …, P_m)`, `P_i ≅ ℤ²` (§2.1).

### 7.1 A free cocompact cubulation

Prove (CF, Corollary 1.3, after Wise): choose two distinct slopes `α_i, β_i` on each cusp `V_i`.
Then `Γ` acts freely and cocompactly on a CAT(0) cube complex dual to finitely many walls, each
coming from a quasi-Fuchsian surface subgroup that is closed or has all its cusps at slopes among
the `α_i` or among the `β_i`; every hyperplane stabilizer is commensurable with such a subgroup.
Route (CF, Theorems 8.1 and 8.3, whose proof is given here):

- for each `i`, SurfaceSubgroupsOfHyperbolicThreeManifolds §11.6 with the slope `α_i` at `P_i` and
  the slopes `α_j` chosen at the other cusps gives a quasi-Fuchsian `H_{α,i}` whose parabolic
  elements are conjugate into the `P_j` as multiples of the `α_j`; likewise `H_{β,i}`. Together with
  the closed quasi-Fuchsian subgroups and their walls
  (SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.2–7.3),
  SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7 verifies both hypotheses of the relative boundary
  criterion (RelativelyHyperbolicGroupsAndDehnFilling §12.3), which gives finitely many walls with a
  proper action on the dual cube complex `X`; it is free, cube stabilizers being finite and `Γ`
  torsion-free (CATZeroCubeComplexes §7.1);
- the action is cocompact relative to the peripheral subcomplexes
  (RelativelyHyperbolicGroupsAndDehnFilling §12.1): `X/Γ` is a compact part together with the
  quotients `C̃_i/P_i`, `C̃_i` the cube complex dual to the restrictions to `P_i` of the walls.
  Closed surfaces contribute restrictions with one infinite side; a cusped surface meets a conjugate
  of `P_i` trivially or in a multiple of `α_i` or of `β_i`, so the infinite restricted walls are, up
  to finite Hausdorff distance, the lines of `L_{P_i} ≅ ℤ²` parallel to `α_i` or to `β_i`
  (SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, restricted walls), in finitely many
  `P_i`-orbits. Two families of parallel lines in two directions have dual cube complex the square
  tiling of the plane (CATZeroCubeComplexes §10.2), on which `P_i` acts cocompactly, so `X/Γ` is
  compact;
- hyperplane stabilizers are wall stabilizers, commensurable with the surface subgroups
  (CATZeroCubeComplexes §8.1), hence geometrically finite and relatively quasiconvex (§2.2) and
  finitely generated.

*Needs:* §§2.1, 2.2; SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.2, 7.3, 11.6, 11.7;
RelativelyHyperbolicGroupsAndDehnFilling §§12.1, 12.3; CATZeroCubeComplexes §§7.1, 8.1, 10.2.

**Checks.**

- *Two slopes, not three.* If the restricted walls on some `P_i` ran in three directions, every
  two lines of different directions would cross, and the dual cube complex of that cusp would be
  `ℝ³` with `ℤ²` acting by translations of a plane, not cocompactly. This is why the slopes of
  every cusped surface are controlled at every cusp, not only at the cusp it was built for.
- *One slope is not enough.* With walls in one direction only, `P_i` does not act properly
  (SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, Checks).

### 7.2 Wide fillings

Let `(G, P)` be relatively hyperbolic. Define (GM21, Definitions 3.1–3.3): for a group `P`, `B ≤ P`
and finite `S ⊆ P`, a normal `N ⊴ P` is *`(B, S)`-wide* if `bs ∈ N` with `b ∈ B`, `s ∈ S` implies
`s ∈ B`; for relatively quasiconvex `H` with induced peripheral structure `D` (each `D ∈ D` with
`D^{c_D} ≤ P_D`, `c_D` shortest), a filling is *`(H, S)`-wide* if each `N_{P_D}` is
`(D^{c_D}, S ∩ P_D)`-wide in `P_D`; a statement holds for *all sufficiently long and `H`-wide
fillings* if there is a finite `S ⊆ ⋃ P_i ∖ {1}` such that it holds for every `(H, S)`-wide filling
with `N_i ∩ S = ∅`. Prove:

- (GM21, Proposition 4.5) for relatively quasiconvex `H`, all sufficiently long and `H`-wide
  fillings `π` make `π(H)` relatively quasiconvex in `(G(N), π(P))`, with a constant depending only
  on that of `H` and on `δ`; (Proposition 4.6) the induced filling of `H` injects into `G(N)`;
  (Proposition 4.7) for `g ∉ H`, `π(g) ∉ π(H)`. Route: GM21, Lemmas 4.1–4.4 and Corollary 4.3, in
  the uniformly hyperbolic quotient cusped spaces of RelativelyHyperbolicGroupsAndDehnFilling §8.2;
- (GM21, Lemma 5.1) if `B ≤ P` is separable, for every finite `S` there is a finite-index normal
  `K_S ⊴ P` such that every `N ⊴ P` with `N ≤ K_S` is `(B, S)`-wide;
- (GM21, Lemma 5.2) for finitely many relatively quasiconvex `H_j` whose induced peripheral
  subgroups are separable in the corresponding `P_D`, and finite `S`, there are finite-index
  `K_P ⊴ P` such that every filling with `N_P ≤ K_P` is `(H_j, S)`-wide for every `j`.

*Needs:* RelativelyHyperbolicGroupsAndDehnFilling §§1.3, 3.2, 6.1, 6.2, 8.1, 8.2, 9.1;
ResidualFinitenessAndSubgroupSeparability §1.2.

**Checks.**

- The width hypothesis is needed (GM21, Example 4.8): for the mapping torus group `G` of a
  pseudo-Anosov map of a genus-two surface with the centralizer of `a` extended by a torus,
  `H = ⟨b, c, d, e⟩` is free and relatively quasiconvex, the fillings `N_i = ⟨eⁱa⁻¹⟩` are longer
  and longer, yet `a ∉ H` while the image of `a` lies in the image of `H`, which is distorted.
- For full `H`, every `H`-filling with `N_i` of finite index in the relevant peripheral
  intersections is `(H, S)`-wide for all `S`, recovering
  RelativelyHyperbolicGroupsAndDehnFilling §§9.2–9.3.

### 7.3 Separability of double cosets

Prove (GM21, Proposition 6.2): if every member of `P` is free abelian, `H` is a finite collection of
relatively quasiconvex subgroups, and `S ⊆ ⋃ P_i ∖ {1}`, `F ⊆ G` are finite, there are finite-index
`K_P ⊴ P` such that every filling with `N_P ≤ K_P` is `(H, S)`-wide for every `H ∈ H`, and for
`f ∈ F` and `Ψ, Θ ∈ H` with `1 ∉ ΨΘf` the kernel meets `ΨΘf` trivially. Route: GM21's proof,
by the shortest kernel element in `ΨΘf`, a geodesic quadrilateral in the cusped space, and the
wideness of `K_P` for the subgroups `⟨P ∩ Ψ^{g₁}, P ∩ Θ^{g₂}⟩` (finitely many), with Lemma 5.1;
commutativity of `P` is used in its Case 2.

Deduce, for `Γ` as in this layer: products `Q₁Q₂` of geometrically finite subgroups of `Γ` are
separable. Route (GM21, proof of Theorem A): for `h ∉ Q₁Q₂`, apply the above with `H = {Q₁, Q₂}`,
`F = {h⁻¹}` and §7.2 (subgroups of `ℤ²` are separable), choose the `N_P` cyclic inside `K_P` and,
taking powers, long enough for §5.1; then `Γ(N)` is a cocompact lattice, `π(Q₁)` and `π(Q₂)` are
relatively quasiconvex, hence quasiconvex (§2.3), and `π(h) ∉ π(Q₁)π(Q₂)`; §3.1 separates them in
a finite quotient of `Γ(N)`.

*Needs:* §§2.2, 2.3, 3.1, 5.1, 7.2.

**Checks.**

- For `Q₁ = Q₂ = P_i` the double coset `P_i P_i = P_i` is a subgroup, separable by §5.2.
- *Wideness is needed.* Without the wideness condition the image of a relatively quasiconvex
  subgroup can absorb an element outside it (§7.2, Checks), and the double coset argument has no
  control on Case 2.

### 7.4 Virtual compact specialness

Prove (Wise, *The structure of groups with a quasiconvex hierarchy*, Theorem 14.29; GM21, Theorem
A): `Γ` is virtually compact special. Route (GM21, proof of Theorem A): the action of §7.1 is
cocompact on a locally finite CAT(0) cube complex; by the double coset criterion
(RightAngledArtinGroupsAndSpecialCubeComplexes §7.3) a finite-index subgroup acts specially once
the hyperplane stabilizers and the double cosets of stabilizers of crossing hyperplanes are
separable; the first holds by §5.2, the second by §7.3 (hyperplane stabilizers being geometrically
finite, §7.1). The free special action of a finite-index subgroup has compact quotient, so `Γ` is
virtually compact special.

Deduce, for every lattice `Γ`, torsion allowed (`isVirtuallyConvexInRAAG_of_isCofiniteKleinian`):
`Γ` is virtually compact special, linear over `ℤ`, large, virtually RFRS and has `vb₁(Γ) = ∞`;
every geometrically finite subgroup is a virtual retract. Route: Selberg's lemma
(ResidualFinitenessAndSubgroupSeparability §3.3) and §1.1; cocompact lattices by §3.1;
consequences from RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2, 6.4, 8.3 (large since
not virtually cyclic, §2.1).

*Needs:* §§1.1, 3.1, 5.2, 7.1, 7.3; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2,
6.4, 7.3, 8.3; ResidualFinitenessAndSubgroupSeparability §3.3.

**Checks.**

- The figure-eight knot group is virtually compact special; so is `PSL(2, ℤ[i])`.
- `ℤ²` is compact special but not hyperbolic; the cusp groups are compact special, consistent with
  the theorem.

### 7.5 Virtual fibering of finite-volume hyperbolic 3-manifolds

Prove (GM21, Corollary B; `isVirtuallyFibered_of_isFiniteVolumeHyperbolic`): every finite-volume
hyperbolic 3-manifold `M`, closed or cusped, orientable or not, is virtually fibred. Route: the
closed case is §3.2. Otherwise pass to the orientation double cover (§1.2); its compact core `M̄`
is compact, connected, orientable and irreducible with toral boundary and infinite `π₁` (§2.1), and
`π₁(M̄)` is virtually RFRS (§7.4); VirtualFibering §5.4 makes `M̄` virtually fibred, and §1.3
passes the fibration of a finite cover of `M̄` to its interior, a finite cover of the orientation
double cover of `M`. Deduce from VirtualFibering §6.1 that finite covers of `M̄` have arbitrarily
many fibred faces.

*Needs:* §§1.2, 1.3, 2.1, 3.2, 7.4; VirtualFibering §§5.4, 6.1.

**Checks.**

- The figure-eight knot complement fibres already.
- The Whitehead link complement fibres; the Seifert–Weber dodecahedral space is closed, with `b₁ =
  0`, and virtually fibred by §3.2.

### Dependencies

Layers 1–6; SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.2, 7.3, 11.6, 11.7;
RelativelyHyperbolicGroupsAndDehnFilling §§1.3, 3.2, 6.1, 6.2, 8.1, 8.2, 9.1, 12.1, 12.3;
CATZeroCubeComplexes §§7.1, 8.1, 10.2; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 6.2,
6.4, 7.3, 8.3; VirtualFibering §§5.4, 6.1; ResidualFinitenessAndSubgroupSeparability §§1.2, 3.3.

## Layer 8: Thurston's questions and the limits of the theory

### 8.1 Thurston's Questions 15–18

Prove the answers to Thurston's Questions 15–18 in the form of AFW, Corollary 5.5, for every
finite-volume hyperbolic 3-manifold `M`, closed or cusped, orientable or not:

1. (Question 15) `π₁(M)` is LERF: it contains with index at most two a torsion-free lattice (§2.1),
   LERF by §5.2; and every finitely generated Kleinian group is LERF (§6.1);
2. (Question 16) `M` is virtually Haken: for closed `M` this is §3.3; for cusped `M` a fibred
   finite cover of the compact core of the orientation double cover (§7.5) contains its fibre, a
   properly embedded incompressible surface of negative Euler characteristic, and is
   irreducible by §2.1, so it is Haken in the sense of GeometricTopology §8.3;
3. (Question 17) `vb₁(M) = ∞` (§§3.1, 7.4), so some finite cover has positive first Betti number;
4. (Question 18) `M` is virtually fibred (§7.5).

AFW note that 18 implies 17 and 17 implies 16 for closed `M`; here each is proved directly.

*Needs:* §§2.1, 3.1, 3.3, 5.2, 6.1, 7.4, 7.5; GeometricTopology §8.3.

**Checks.**

- *Hyperbolicity is needed for virtual fibering.* The unit tangent bundle of a closed surface of
  genus two is closed, aspherical and irreducible, and not virtually fibred: every finite cover is
  Seifert fibred with nonzero Euler number over a hyperbolic base, so every class has Thurston norm
  zero and none fibres (VirtualFibering §5.3, Checks). Its `π₁` is therefore not virtually RFRS.
- *Sol.* A Sol torus bundle fibres, but its `π₁` is not virtually RFRS and every finite cover has
  `b₁ = 1`, so `vb₁ = 1` (VirtualFibering §5.3, Checks): the conclusion `vb₁ = ∞` needs more than
  asphericity.
- *LERF fails for graph manifolds.* The graph manifold groups of Burns–Karrass–Solitar and
  Niblo–Wise are not LERF (SeifertFiberedSpaces §7.3, Checks): Question 15 is about hyperbolic
  manifolds, and Theorem 9.1 does not extend to LERF.

### 8.2 Summary of the virtual properties

State together, for every lattice `Γ` and every closed aspherical 3-manifold `N`, the conclusions
of this roadmap, as the form in which other roadmaps cite it: `Γ` is LERF, virtually compact
special, linear over `ℤ`, large, virtually RFRS, with `vb₁(Γ) = ∞`, geometrically finite subgroups
virtual retracts and products of two of them separable; finite-volume hyperbolic 3-manifolds are
virtually fibred, with finite covers having arbitrarily many fibred faces; `N` is virtually Haken.

*Needs:* §§3.1, 3.2, 4.2, 5.2, 7.3, 7.4, 7.5, 8.1.

**Checks.**

- The statement for `N` is virtual Haken only, not `vb₁(N) ≥ 1`: §4.2's route gives a cover with
  `b₁ ≥ 1` in the Seifert fibred and hyperbolic cases, but in the incompressible torus case it
  gives a Haken cover without computing `b₁`, and positive virtual Betti number there (Kojima,
  Luecke) is not treated.

### Dependencies

Layers 1–7; GeometricTopology §8.3.

## Downstream consumers

- **GeometricTopology** §7.4 states `TauCeti.VirtualFiberingConjecture`,
  `TauCeti.VirtualHakenConjecture` and `agol_virtually_haken_of_aspherical`; §§3.2, 3.3 and 4.2
  prove them, and GeometricTopology's Scope should point here for Agol's theorems.
- **VirtualFibering** names this roadmap as the place where its §5.4 is applied to hyperbolic
  3-manifolds (§§3.2, 7.5).
- **TamenessAndTheCoveringTheorem**, **ResidualFinitenessAndSubgroupSeparability** and
  **RelativelyHyperbolicGroupsAndDehnFilling** name this roadmap as the assembler of LERF for
  lattices and of Agol's Corollary 9.4 (§§5.2, 6.1).
- **SurfaceSubgroupsOfHyperbolicThreeManifolds** names it as the consumer of its cusped walls,
  in §7.1.

## Scope and ownership

Owned here: statements whose hypotheses are about 3-manifolds or Kleinian groups and whose
conclusions are virtual or separability properties; the geometrization reduction of Agol's
Theorem 9.1; the composite "geometrically finite equals relatively quasiconvex" in lattices
(Hruska, Corollary 1.3); Hruska, Theorem 10.5; orbifold fillings of lattices as group quotients;
MMP, Proposition 5.3 and its unconditional form; Agol's Corollary 9.4; the cocompact cubulation of
cusped lattices (CF, Corollary 1.3 and Theorem 8.3); wide fillings and GM21's Propositions 4.5–4.7
and 6.2 and Lemmas 5.1–5.2; GM21's Theorem A and Corollary B; the answers to Thurston's
Questions 15–18.

Not owned here:

- Agol's Theorem 1.1, Bergeron–Wise's Theorem 5.3 and the virtual compact specialness of cocompact
  lattices: CubulatedHyperbolicGroupsAreVirtuallySpecial;
- Agol's 2008 fibering criterion and many fibred faces: VirtualFibering;
- the subgroup dichotomy, the covering theorem and the embedding of Grushko factors in lattices:
  TamenessAndTheCoveringTheorem;
- LERF, separability across finite index, Selberg's lemma, the virtual-fibre separability lemma and
  Burns–Romanovskii: ResidualFinitenessAndSubgroupSeparability;
- relative hyperbolicity, relative quasiconvexity, the Dehn filling theorem, quasiconvex Dehn
  filling, MMP's Theorem 1.7, relative cocompactness and the relative boundary criterion:
  RelativelyHyperbolicGroupsAndDehnFilling;
- surface subgroups, ubiquity and cusped walls: SurfaceSubgroupsOfHyperbolicThreeManifolds;
- orbifold Dehn fillings as Kleinian quotients: GeometricConvergenceOfHyperbolicManifolds;
- geometrization and hyperbolization: GeometrizationAndItsConsequences; Seifert fibred spaces:
  SeifertFiberedSpaces; special cube complexes and their separability theory:
  RightAngledArtinGroupsAndSpecialCubeComplexes.

Not treated: virtual specialness, RFRS and fibering of graph manifolds and mixed 3-manifolds
(Liu; Przytycki–Wise), and `vb₁ ≥ 1` for closed aspherical manifolds with a nontrivial torus
decomposition (Kojima, Luecke); Groves–Manning, *Specializing cubulated relatively hyperbolic
groups* (the general relatively hyperbolic form of Agol's theorem); compact hyperbolic
3-manifolds with non-toroidal boundary (AFW, §5.8); Liu–Markovic's homology of quasi-Fuchsian
surfaces; profinite rigidity.

## Exact supplier contracts

### From Mathlib

- `IsCoveringMap`, `FundamentalGroup`, `HomotopyGroup`, `Abelianization`, `Subgroup.FiniteIndex`,
  `Subgroup.fg_of_index_ne_zero`, `Subgroup.index`, `FreeGroup`,
  `FreeGroup.injective_lift_of_ping_pong`, `Matrix.GeneralLinearGroup`, `Group.ResiduallyFinite`.

### From Tau Ceti

- `TauCeti.VirtualHakenConjecture`, `TauCeti.VirtualFiberingConjecture`, `TauCeti.IsVirtuallyHaken`,
  `TauCeti.IsVirtuallyHaken.of_isFiniteCover`, `TauCeti.IsVirtuallyFibered`,
  `TauCeti.FibersOverCircle`, `TauCeti.MappingTorus`, `TauCeti.IsFiniteCover`,
  `TauCeti.IsFiniteCover.comp`, `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`,
  `TauCeti.IsAspherical`, `TauCeti.IsSphereBoundsBall`, `TauCeti.IsAtoroidal`,
  `TauCeti.IsSeifertFibered`, `TauCeti.IsHyperbolic`, `TauCeti.IsFiniteVolumeHyperbolic`.
- `Subgroup.IsCofiniteKleinian`, `Subgroup.IsTorsionFreeKleinian`,
  `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`, `TauCeti.UpperHalfSpace`.

### From TauCetiRoadmap.GeometricTopology

- §2.1 (bicollars of two-sided locally flat surfaces), §7.1 (complete hyperbolic manifolds as
  quotients), §7.3 (finite-volume hyperbolic 3-manifolds and cusps), §7.4 (the pinned propositions,
  fibred manifolds with fibre of infinite `π₁` are Haken), §8.3 (Haken manifolds), §11.2 (Moise,
  smoothings).

### From TauCetiRoadmap.DifferentialGeometry

- Layer 2 (the orientation double cover).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §2.11 (Schreier's formula).

### From TauCetiRoadmap.CubulatedHyperbolicGroupsAreVirtuallySpecial

- §14.1: a cocompact lattice, torsion allowed, is hyperbolic, virtually compact special, linear
  over `ℤ`, large and virtually RFRS, with every geometrically finite subgroup separable
  (`cocompact_kleinian_isVirtuallyConvexInRAAG`).

### From TauCetiRoadmap.VirtualFibering

- §2.1 (fibrations of 3-manifolds); §5.4 (compact connected orientable irreducible with toral
  boundary, `π₁` infinite and virtually RFRS ⇒ virtually fibred); §5.3 Checks; §6.1 (many fibred
  faces for virtually RFRS manifolds with finite-volume hyperbolic interior).

### From TauCetiRoadmap.TamenessAndTheCoveringTheorem

- §8.2 (`isGeometricallyFinite_or_isVirtualFibreSubgroup`); §10.4
  (`exists_grushkoDecomposition_cofinite`).

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- §1.2, §1.5 (`IsLERF`, `IsLERF.subgroup`), §2.2 (`isSeparable_iff_subgroupOf`,
  `isLERF_of_finiteIndex`), §3.3 (`exists_torsionFree_of_fg_PSL₂ℂ`), §5.2
  (`isSeparable_of_le_fiber`), §7.2 (`isLERF_freeGroup`), §8.2 (`isLERF_coprod`).

### From TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling

- §§1.3, 2.1, 2.3, 3.2 (fillings, relatively hyperbolic pairs, relative Cayley graph, cusped
  space); §5.1 (peripheral subgroups, undistortion of non-parabolic elements); §5.2 (Osin's
  hyperbolicity criterion); §§6.1–6.3 (`IsRelQuasiconvex`, `IsFullyRelQuasiconvex`); §§8.1–8.2
  (the Dehn filling theorem, uniform hyperbolicity); §§9.1–9.3 (quasiconvex Dehn filling); §11.2
  (MMP, Theorem 1.7); §§12.1, 12.3 (relative cocompactness, the relative boundary criterion).

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

- §2.4 (limit sets of non-elementary groups), §4.3 (geometric finiteness, elementary groups), §4.4
  (lattices, cocompactness, cusp groups), §5.2 (geometrically finite equals quasiconvex in cocompact
  lattices), §5.3 (relative hyperbolicity of lattices, Bowditch boundary `Ĉ`), §5.4 (geometric
  finiteness as a dynamical condition on the Bowditch boundary).

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

- §4.2 (orbifold Dehn fillings `Γ_c ≅ π₁(M̄)/⟪(μ_i^{p_i}λ_i^{q_i})^{n_i}⟫` outside finite sets of
  vectors, all cusps filled).

### From TauCetiRoadmap.GeometrizationAndItsConsequences

- §1.3 (torus-ended manifolds and compact cores), §2.2 (the Poincaré conjecture), §3.5 (closed
  hyperbolization: closed orientable irreducible atoroidal not Seifert fibred ⇒ hyperbolic; closed
  hyperbolic manifolds are irreducible).

### From TauCetiRoadmap.SeifertFiberedSpaces

- §7.2 (closed orientable irreducible Seifert fibred with infinite `π₁` is virtually Haken, with a
  finite cover of positive first Betti number); §7.3 Checks.

### From TauCetiRoadmap.SurfaceSubgroupsOfHyperbolicThreeManifolds

- §§7.2–7.3 (separation and walls of closed quasi-Fuchsian subgroups); §11.6 (cusped
  quasi-Fuchsian subgroups with prescribed slope, with the slopes at the other cusps those chosen
  in its first step); §11.7 (peripheral walls, and the hypotheses of the relative boundary
  criterion).

### From TauCetiRoadmap.CATZeroCubeComplexes

- §7.1 (proper and cocompact cubical actions), §8.1 (`H`-walls, stabilizers commensurable with
  `H`), §10.2 (the square tiling).

### From TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes

- `IsVirtuallyConvexInRAAG`, `IsLarge`, `IsRFRS`, `IsVirtuallyRFRS` (Conventions); §4.6
  (linearity), §6.2 (separable quasiconvex subgroups and virtual retracts), §6.4 (largeness), §7.3
  (the double coset criterion), §7.5 (Minasyan's double cosets), §8.3 (virtually compact special ⇒
  virtually RFRS).

### From TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

- §9.4 (virtually compact special groups).

### From TauCetiRoadmap.GromovHyperbolicGroups

- §8.1 (quasiconvex equals undistorted).

## References

- I. Agol, *Criteria for virtual fibering*, J. Topol. 1 (2008), 269–284.
- I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and J. Manning,
  Doc. Math. 18 (2013), 1045–1087; arXiv 1204.2810.
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv 1205.0202.
- N. Bergeron and D. T. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012),
  843–859.
- R. G. Burns, *On finitely generated subgroups of free products*, J. Austral. Math. Soc. 12
  (1971), 358–364; N. S. Romanovskii, *On the residual finiteness of free products with respect to
  subgroups*, Izv. Akad. Nauk SSSR 33 (1969), 1324–1329.
- D. Cooper and D. Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped hyperbolic 3-manifolds*,
  Geom. Topol. 23 (2019), 241–298; arXiv 1705.02890.
- D. Groves and J. F. Manning, *Quasiconvexity and Dehn filling*, Amer. J. Math. 143 (2021),
  95–124; arXiv 1708.07968.
- F. Haglund and D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620.
- G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*,
  Algebr. Geom. Topol. 10 (2010), 1807–1856; arXiv 0801.4596.
- J. F. Manning and E. Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*, Pacific
  J. Math. 244 (2010), 309–334; arXiv 0811.4001.
- A. Minasyan, *Separable subsets of GFERF negatively curved groups*, J. Algebra 304 (2006),
  1090–1100.
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. 6 (1982), 357–381 (Questions 15–18).
- D. T. Wise, *The structure of groups with a quasiconvex hierarchy*, Annals of Mathematics
  Studies 209 (2021), Theorem 14.29 (cited for attribution only).
