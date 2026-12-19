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

The roadmap is where 3-manifold topology, Kleinian groups and cube complexes meet. Its nearest
neighbours are CubulatedHyperbolicGroupsAreVirtuallySpecial, which supplies the virtual compact
specialness of cocompact Kleinian groups; VirtualFibering, which supplies Agol's fibering criterion;
and TamenessAndTheCoveringTheorem, which supplies the dichotomy between geometrically finite and
virtual fibre subgroups. It proves the virtual Haken and virtual fibering conjectures that
GeometricTopology states.

Layer 1 sets up virtual properties of groups and finite covers of manifolds. Layer 2 relates
hyperbolic 3-manifolds to Kleinian groups, identifies geometric finiteness with relative
quasiconvexity, shows that relatively quasiconvex subgroups are quasiconvex when the
peripheral subgroups are virtually cyclic, and states Hruska–Wise's relative cocompactness of dual
cube complexes in the form with hemiwallspaces. Layer 3 proves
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
  PolyhedralAndCubicalComplexesDictionary §9.4, stated in Lean through
  `IsVirtuallyConvexInRAAG` of RightAngledArtinGroupsAndSpecialCubeComplexes (equivalent by
  its §4.4). *Large* (`IsLarge`: a finite-index subgroup surjects onto the free group of rank two),
  `IsRFRS` and `IsVirtuallyRFRS` are those of RightAngledArtinGroupsAndSpecialCubeComplexes
  (Conventions, §8.1). *Linear over `ℤ`* means injective into some `GL(n, ℤ)`.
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
  relative quasiconvexity for countable groups*, arXiv 0801.4596.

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
  covers of compact special cube complexes are compact special,
  RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 4.4);
  hyperbolicity passes to and from finite-index subgroups (GromovHyperbolicGroups §5.1, by
  quasi-isometry invariance);
- a large group is not virtually solvable.

*Needs:* ResidualFinitenessAndSubgroupSeparability §§1.5, 2.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.1, 4.4, 4.6, 8.3; GromovHyperbolicGroups §5.1;
FreeGroupsAndLimitGroups §2.11; Mathlib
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

Consume (GeometricTopology §7.4): a space that fibres over the circle has `π₁` surjecting onto
`ℤ`; a closed 3-manifold fibring over the circle with fibre of infinite fundamental group is Haken.
Prove:

- a virtually fibred `M` has `vb₁(M) ≥ 1`;
- if a closed 3-manifold `M` whose universal cover is `ℝ³` fibres over the circle, the fibre has
  infinite fundamental group (a fibre with finite `π₁` would be `S²` or `ℝP²`, and the universal
  cover of `M` would be `S² × ℝ`), so `M` is Haken;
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
  Kleinian group `Γ ≅ π₁(M)` (GeometricTopology §7.1, the developing map; orientability puts `Γ` in
  `PSL(2, ℂ)`), unique up to conjugation in `PSL(2, ℂ)` among orientation-preserving identifications
  and up to conjugation in `Isom(ℍ³) = PSL(2, ℂ) ⋊ ℤ/2` in general; `M` has finite volume iff `Γ` is
  a lattice, and is compact iff `Γ` is a cocompact lattice (GeometricallyFiniteKleinianGroups §4.4);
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

Let `Γ` be a non-elementary geometrically finite Kleinian group, for instance a lattice
(GeometricallyFiniteKleinianGroups §4.4), with peripheral structure `P`, so that `(Γ, P)` is
relatively hyperbolic (GeometricallyFiniteKleinianGroups §5.3). Prove (Hruska, Corollary 1.3, in
the case of `ℍ³`): a subgroup `H ≤ Γ` is geometrically finite iff it is relatively quasiconvex in
`(Γ, P)`. For cocompact `Γ`, `P` is empty and this is GeometricallyFiniteKleinianGroups §5.2
(geometrically finite equals quasiconvex). Route, assembled here:

- for non-elementary `H`, GeometricallyFiniteKleinianGroups §5.4 identifies geometric finiteness
  of `H` with the action of `H` on its limit set in the Bowditch boundary `∂(Γ, P) ≅ Λ(Γ)` being a
  geometrically finite convergence action; this is Hruska's definition QC-1, equivalent to relative
  quasiconvexity by RelativelyHyperbolicGroupsAndDehnFilling §6.1;
- elementary `H` are geometrically finite (GeometricallyFiniteKleinianGroups §4.3) and relatively
  quasiconvex: finite subgroups and subgroups of conjugates of members of `P` by
  RelativelyHyperbolicGroupsAndDehnFilling §6.2, and a virtually cyclic group generated up to finite
  index by a loxodromic element because it is undistorted
  (RelativelyHyperbolicGroupsAndDehnFilling §5.1) and finitely generated undistorted subgroups are
  relatively quasiconvex (RelativelyHyperbolicGroupsAndDehnFilling §6.2).

Deduce: geometrically finite subgroups of `Γ` are finitely generated (the members of `P` are
slender, RelativelyHyperbolicGroupsAndDehnFilling §6.2); the intersection of two geometrically
finite subgroups is geometrically finite (Hruska, Corollary 9.5, in
RelativelyHyperbolicGroupsAndDehnFilling §6.2); a subgroup commensurable with a geometrically
finite subgroup is geometrically finite (GeometricallyFiniteKleinianGroups §4.3), hence so is a
subgroup containing a relatively quasiconvex subgroup with finite index.

*Needs:* §2.1; GeometricallyFiniteKleinianGroups §§4.3, 4.4, 5.2, 5.3, 5.4;
RelativelyHyperbolicGroupsAndDehnFilling §§5.1, 6.1, 6.2.

**Checks.**

- The peripheral `ℤ²` of the figure-eight knot group is geometrically finite and relatively
  quasiconvex; the fibre group, free of rank two, is neither: its limit set is `Ĉ` while it has
  infinite index.
- A cyclic parabolic subgroup `⟨μ⟩` of a cusp group is relatively quasiconvex but not fully
  relatively quasiconvex.

### 2.3 Virtually cyclic peripheral subgroups

Let `(G, P)` be relatively hyperbolic with `G` finitely generated and every member of `P`
virtually cyclic. Prove: `G` is hyperbolic (RelativelyHyperbolicGroupsAndDehnFilling §5.2), and
every relatively quasiconvex `H ≤ G` is quasiconvex. Route:

- `H` is finitely generated (RelativelyHyperbolicGroupsAndDehnFilling §6.2, Hruska, Corollary 9.2:
  virtually cyclic groups are slender);
- every infinite `H ∩ gP_ig⁻¹` is an infinite subgroup of a virtually cyclic group, hence of finite
  index in `gP_ig⁻¹`, so `H` is fully relatively quasiconvex
  (RelativelyHyperbolicGroupsAndDehnFilling §6.3);
- a finitely generated fully relatively quasiconvex subgroup is undistorted
  (CubulatedHyperbolicGroupsAreVirtuallySpecial §4.1, the fully relatively quasiconvex case of
  Hruska, Theorem 10.5), and in the hyperbolic group `G` undistorted subgroups are quasiconvex
  (GromovHyperbolicGroups §8.1).

*Needs:* CubulatedHyperbolicGroupsAreVirtuallySpecial §4.1;
RelativelyHyperbolicGroupsAndDehnFilling §§5.2, 6.2, 6.3; GromovHyperbolicGroups §8.1.

**Checks.**

- For `P` empty, relatively quasiconvex means quasiconvex and the statement is Short's theorem that
  quasiconvex subgroups of hyperbolic groups are undistorted, in agreement with
  GromovHyperbolicGroups §8.1.
- *Virtually cyclic is needed for fullness.* In `ℤ²` relative to itself, `⟨(1, 0)⟩` is relatively
  quasiconvex and not full, and `ℤ²` is not hyperbolic.
- In `F(a, b)` relative to `(⟨a⟩)`, the subgroup `⟨a², b⟩` is relatively quasiconvex, full
  (`⟨a²⟩` has index two in `⟨a⟩`) and quasiconvex.

### 2.4 Relative cocompactness for hemiwallspaces

This section belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12 (relative cubulation),
whose §12.1 states HW14, Theorem 7.10 with the peripheral subcomplexes left unspecified; §7.1
needs them to be the complexes `C*(P)` below, and the theorem is stated here in that form, with
HW14's proofs.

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
finitely many orbits of such cubes, or, by HW09, Theorem 8.9 (the dichotomy of
RelativelyHyperbolicGroupsAndDehnFilling §7.2's route, HW09, Proposition 1.3), a unique peripheral
coset `bP` whose `R`-neighbourhood meets every coset of the family in an unbounded set, so that the
cube lies in `b C*(P)`; uniqueness up to `GK` is HW09, Proposition 7.8 with HW14, Lemma 7.9; and
HW14, Proposition 7.6 assembles the two.

*Needs:* RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 6.1, 6.2, 7.2; CATZeroCubeComplexes §§6.2,
8.1.

### Dependencies

GeometricTopology §§7.1, 7.3; GeometricallyFiniteKleinianGroups Layers 2, 4 and 5;
GeometrizationAndItsConsequences §§1.3, 3.5; RelativelyHyperbolicGroupsAndDehnFilling Layers 2, 5
and 6 and RelativelyHyperbolicGroupsAndDehnFilling §7.2;
CubulatedHyperbolicGroupsAreVirtuallySpecial §4.1; GromovHyperbolicGroups §8.1;
CATZeroCubeComplexes §§6.2, 8.1.

## Layer 3: closed hyperbolic 3-manifolds

### 3.1 Virtual compact specialness

Let `Γ` be a cocompact lattice, torsion allowed. Consume
(CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1, Bergeron–Wise, Theorem 5.3, with Agol, Theorem
1.1): `Γ` is hyperbolic, virtually compact special, linear over `ℤ`, large and virtually RFRS, and
every geometrically finite subgroup of `Γ` is separable. Deduce:

- `vb₁(Γ) = ∞` (§1.1);
- there is a finite-index `Γ₀ ≤ Γ`, the fundamental group of the C-special cover with simplicial
  1-skeleton (RightAngledArtinGroupsAndSpecialCubeComplexes §4.2) of a compact special cube complex
  whose group has finite index in `Γ`, in which every geometrically finite subgroup `Q ≤ Γ₀` is a
  virtual retract of `Γ₀`. Route: `Γ₀` is a cocompact lattice (Tau Ceti
  `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`), so `Q` is quasiconvex in
  `Γ₀` (GeometricallyFiniteKleinianGroups §5.2), hence acts cocompactly on a convex subcomplex
  (CATZeroCubeComplexes §9.4), giving a local isometry from a compact complex with group `Q`, and
  RightAngledArtinGroupsAndSpecialCubeComplexes §5.3 makes `Q` a virtual retract;
- products `H₁H₂` of geometrically finite subgroups are separable
  (RightAngledArtinGroupsAndSpecialCubeComplexes §7.5);
- for a closed hyperbolic 3-manifold `M`, possibly non-orientable, `π₁(M)` contains the
  torsion-free cocompact lattice `π₁(M')` of its orientable cover with index at most two (§§1.2,
  2.1), so it is hyperbolic, virtually compact special, linear over `ℤ`, large and virtually RFRS,
  with `vb₁ = ∞` (§1.1). The subgroup statements are made for `π₁(M')` only, geometric finiteness
  being defined for Kleinian groups.

*Needs:* §§1.1, 1.2, 2.1; CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.2, 5.3, 7.5; CATZeroCubeComplexes §9.4;
GeometricallyFiniteKleinianGroups §5.2; Tau Ceti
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

Prove Agol's Theorem 9.2, second part (`isLERF_of_cocompact`): every cocompact lattice `Γ`, torsion
allowed, is LERF; in particular `π₁(M)` is LERF and large for every closed hyperbolic 3-manifold
`M`. Route (Agol, proof of
Theorem 9.2, completed: Agol, Corollary 1.2 gives separability only of quasiconvex subgroups):

- reduce to torsion-free `Γ` by Selberg's lemma (ResidualFinitenessAndSubgroupSeparability §3.3,
  for finitely generated subgroups of `PSL(2, ℂ)`; lattices are finitely generated,
  GeometricallyFiniteKleinianGroups §4.4) and ResidualFinitenessAndSubgroupSeparability §2.2; a
  finite-index subgroup of a cocompact lattice is a cocompact lattice (Tau Ceti
  `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`);
- a finitely generated `H ≤ Γ` is geometrically finite or a virtual fibre subgroup
  (TamenessAndTheCoveringTheorem §8.2); in the first case `H` is separable by §3.1, in the second
  by the virtual-fibre separability lemma (ResidualFinitenessAndSubgroupSeparability §5.2, with
  `Γ₀/K ≅ ℤ` polycyclic).

*Needs:* §3.1; TamenessAndTheCoveringTheorem §8.2; ResidualFinitenessAndSubgroupSeparability §§2.2,
3.3, 5.2; GeometricallyFiniteKleinianGroups §4.4; Tau Ceti
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`.

**Checks.**

- The fibre subgroup of a fibred closed hyperbolic manifold is separable though not quasiconvex:
  the second case of the route is needed.
- `F₂ × F₂` is not LERF, so it is not a subgroup of any cocompact lattice; indeed it contains `ℤ²`.

### Dependencies

Layers 1–2; CubulatedHyperbolicGroupsAreVirtuallySpecial §14.1; VirtualFibering §§5.4, 6.1;
TamenessAndTheCoveringTheorem §8.2; ResidualFinitenessAndSubgroupSeparability §§2.2, 3.3, 5.2;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.2, 5.3, 7.5; CATZeroCubeComplexes §9.4;
GeometricallyFiniteKleinianGroups §5.2.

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
  (Morgan–Tian, proof of Claim 18.8, in SingularRicciFlows §7.2), which is a ball by the Poincaré
  conjecture, and the isotopy carries the ball back. This is the argument of
  GeometrizationAndItsConsequences §3.5, which uses only `π₂ = 0`, and it is stated here for
  aspherical `M`;
- the orientable cover of `M` is closed, orientable and aspherical (§1.2).

*Needs:* §1.2; GeometrizationAndItsConsequences §§2.2, 3.5; SingularRicciFlows §7.2;
ClassifyingSpaces §2.1; AlgebraicTopology §§4.7, 6.3; GeometricTopology §11.2; Mathlib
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
  cover that is Haken (SeifertFiberedSpaces §7.2: closed orientable irreducible Seifert fibred with
  infinite `π₁`). If it is not Seifert fibred, it is hyperbolic
  (GeometrizationAndItsConsequences §3.5) and virtually Haken by §3.3;
- a finite cover of `M'` is a finite cover of `M` (§1.2).

*Needs:* §§1.2, 2.1, 3.3, 4.1; GeometrizationAndItsConsequences §3.5; SeifertFiberedSpaces §7.2;
GeometricTopology §§1.5, 7.4, 11.2; DifferentialGeometry Layer 2; Tau Ceti
`TauCeti.IsVirtuallyHaken`, `TauCeti.IsAtoroidal`, `TauCeti.IsSeifertFibered`.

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

Layers 1–3; GeometrizationAndItsConsequences §§2.2, 3.5; SingularRicciFlows §7.2;
ClassifyingSpaces §2.1; SeifertFiberedSpaces §7.2; GeometricTopology §§1.5, 7.4, 11.2;
AlgebraicTopology §§4.7, 6.3; DifferentialGeometry Layer 2.

## Layer 5: subgroup separability of lattices

### 5.1 Orbifold Dehn fillings as group quotients

Let `Γ` be a torsion-free lattice with parabolic elements and peripheral structure
`P = (P_1, …, P_m)`, `P_i ≅ ℤ²` the cusp groups of the boundary tori of the compact core (§2.1).
Prove: there is a finite set `E ⊆ ⋃ P_i ∖ {1}` such that for every choice of `n_i ∈ P_i ∖ {1}`
whose nonzero powers avoid `E`, the filling `Γ(⟨n_1⟩, …, ⟨n_m⟩)` is isomorphic, compatibly with the
quotient map from `Γ`, to a cocompact lattice (with torsion when some `n_i` is a proper power).
Route: write `n_i = (μ_i^{p_i} λ_i^{q_i})^{k_i}` with `(p_i, q_i)` primitive;
GeometricConvergenceOfHyperbolicManifolds §4.2 (orbifold Dehn fillings, with every cusp filled, `J`
the set of all cusps) gives, outside finite sets `E_i ⊆ ℤ²` of vectors, a lattice
`Γ_c ≅ π₁(M̄)/⟪n_1, …, n_m⟫` with no cusps, hence cocompact (GeometricallyFiniteKleinianGroups
§4.4); the isomorphism is induced by the holonomy `ρ_c`, so it is compatible with the quotient map.
Deduce: for every finite `B ⊆ Γ ∖ {1}` and every choice of primitive directions there are such
fillings with all `n_i` avoiding `B` and `E`, by taking high powers.

*Needs:* §2.1; GeometricConvergenceOfHyperbolicManifolds §4.2;
GeometricallyFiniteKleinianGroups §4.4.

**Checks.**

- For the figure-eight knot group and `n = μᵏ`, `k ≥ 4`, the filling is the orbifold with
  underlying space `S³` and the figure-eight knot as cone locus of angle `2π/k`; for `k = 2, 3` it
  is spherical or Euclidean, which is why `E` is a set of vectors and not of slopes
  (GeometricConvergenceOfHyperbolicManifolds §4.2, Checks).
- The filling kernels here are cyclic, so the image `π(P_i) ≅ P_i/⟨n_i⟩ ≅ ℤ × ℤ/k` is infinite
  and virtually cyclic: it is the stabilizer of a lift of the singular core geodesic of the filled
  cusp.

### 5.2 Lattices are LERF

Prove: every lattice `Γ` is LERF (`isLERF_of_isCofiniteKleinian`). This is MMP, Proposition 5.3
(if closed hyperbolic 3-manifold groups are QCERF, then finite-volume hyperbolic 3-orbifold groups
are LERF), with its hypothesis discharged by §3.1, and it is the lattice case of Agol, Corollary
9.4, proved as in Agol's proof. Route (MMP, proof of Proposition 5.3):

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

Deduce: a geometrically finite subgroup of a lattice is separable
(`isSeparable_of_isGeometricallyFinite`), being finitely generated (§2.2).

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
  cohomological dimension three, so its quotient manifold would be closed (a non-compact one is
  homotopy equivalent to its compact core, both being aspherical with the same `π₁`, and the core
  has nonempty boundary, hence a spine of dimension two), and the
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

Prove (CF, Corollary 1.3, through their Theorems 8.1 and 8.3 applied to the surfaces of their
Theorem 7.3): `Γ` acts freely and cocompactly on a CAT(0) cube complex `X` dual to finitely many
walls of quasi-Fuchsian subgroups, each closed or with all its cusps at multiples of one slope of
one cusp; every hyperplane stabilizer is commensurable with one of these subgroups, hence
geometrically finite and finitely generated. Route:

- *the walls.* For each cusp `V_i` choose slopes `α_i ≠ β_i`.
  SurfaceSubgroupsOfHyperbolicThreeManifolds §11.8 (Cooper–Futer, Theorem 7.3) gives quasi-Fuchsian
  `H_{α,i}` and `H_{β,i}`, each meeting `P_i` in a nontrivial subgroup of the cyclic subgroup in the
  direction `α_i` (respectively `β_i`), with every parabolic element conjugate into that cyclic
  subgroup. Take their walls (SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3) together with walls
  of closed quasi-Fuchsian subgroups (SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.1–7.3);
- *properness.* The relative boundary criterion (RelativelyHyperbolicGroupsAndDehnFilling §12.3)
  is applied to the walls of the closed quasi-Fuchsian subgroups together with the `2m` walls of
  the `H_{α,i}` and `H_{β,i}`, all these subgroups being geometrically finite, hence undistorted
  as the criterion requires (the undistortion item of SurfaceSubgroupsOfHyperbolicThreeManifolds
  §11.7). Its separation hypothesis holds with closed surfaces
  (SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3), and its peripheral hypothesis by the
  properness item of SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7 applied to `H_{α,i}` and
  `H_{β,i}`, whose restricted walls on `P_i` run in the two directions `α_i` and `β_i`. It gives
  finitely many closed-surface walls with a proper action; adding the `2m` cusped walls keeps the
  action proper, since the number of walls separating `1` from `g` only grows
  (CATZeroCubeComplexes §8.2). So `Γ` acts properly on the cube complex `X` dual to this finite
  family, which contains no other cusped walls, and freely, because cube stabilizers are finite and
  `Γ` is torsion-free (CATZeroCubeComplexes §7.1);
- *relative cocompactness.* The walls above are walls of finitely generated relatively
  quasiconvex subgroups (§2.2), so §2.4 (HW14, Theorem 7.10 (1)) gives
  `X = ΓK ∪ ⋃ g C*(P_i)` for a compact `K`, with `g C*(P_i) ∩ g′ C*(P_j) ⊆ ΓK` unless
  `gP_i = g′P_j`, the hemiwallspaces `U*(P_i)` and their duals `C*(P_i)` being those of §2.4. It
  remains to show that each `P_i` acts cocompactly on `C*(P_i)`;
- *which walls give hyperplanes of `C*(P_i)`.* `N_r(P_i)` is a finite union of cosets
  `P_i s = s (s⁻¹P_i s)`, each at bounded distance from `P_i`, and restricting a wall to `P_i s` is
  restricting to `P_i` the wall built with the base point `s o`. Three cases:
  - a wall of a closed surface subgroup restricts to `P_i` with one side finite
    (SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3, last paragraph), and the base-point change
    gives the same for every coset `P_i s`;
  - a translate of a wall of `H_{α,j}` or `H_{β,j}` whose stabilizer meets `P_i` trivially restricts
    to every coset `P_i s` with one side finite (SurfaceSubgroupsOfHyperbolicThreeManifolds §11.8,
    restrictions of the walls, with GeometricallyFiniteKleinianGroups §§4.1, 4.3);
  - a translate whose stabilizer meets `P_i` in an infinite subgroup restricts to `P_i`, up to
    finite Hausdorff distance, as a half-plane wall along a line in the direction `α_i` or `β_i`
    (SurfaceSubgroupsOfHyperbolicThreeManifolds §§11.7, 11.8).

  In the first two cases the infinite side is the same on every coset. Proved here: the fixed point
  `ξ` of `P_i` is not in the limit set of the stabilizer
  (SurfaceSubgroupsOfHyperbolicThreeManifolds §11.8), and for every base point the infinite side is
  the side `O_±` of SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3 whose boundary region `Δ_±`
  contains `ξ`, since all but finitely many orbit points `p s o` lie in a horoball at `ξ` contained
  in the half-space over `Δ_±` (the half-space item of
  SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3); this region does not depend on `s`. So these
  walls contribute one halfspace each to `U*(P_i)` and no hyperplane, and `C*(P_i)` is dual to the
  `α_i`- and `β_i`-walls (the third case). Those walls of one `H` correspond to cosets `γH` with
  `P_i ∩ γHγ⁻¹` infinite, which lie in finitely many double cosets `P_i γ H`
  (RelativelyHyperbolicGroupsAndDehnFilling §6.2, finitely many `H`-conjugacy classes of infinite
  peripheral intersections), so they fall into finitely many `P_i`-orbits;
- *transversality, proved here.* (i) Every `α_i`-wall crosses every `β_i`-wall: the four
  intersections of their halfspaces contain quadrants between two non-parallel lines of `P_i`, of
  infinite diameter. (ii) Two `α_i`-walls whose strips `S₁, S₂ ⊆ ℂ` (the strips containing
  `Λ ∖ {∞}`, SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, with `P_i` fixing `∞`) are
  separated by a gap are nested in `Γ`: choose a line `ℓ` in the gap avoiding the projections of
  the countably many orbit points; the vertical plane over `ℓ` separates the two convex hulls, by
  the half-space item of SurfaceSubgroupsOfHyperbolicThreeManifolds §7.3 every orbit point over
  the side of `ℓ` away from `S₁` lies in one side of the first wall and not the other, and likewise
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
  transverse walls, and acts cocompactly on `C*(P_i)` (HW14, Lemma 7.2, in CATZeroCubeComplexes
  §9.1). Hence `X/Γ` is compact;
- hyperplane stabilizers are wall stabilizers, commensurable with the surface subgroups
  (CATZeroCubeComplexes §8.1), hence geometrically finite (GeometricallyFiniteKleinianGroups §4.3),
  relatively quasiconvex and finitely generated (§2.2).

*Needs:* §§2.1, 2.2, 2.4; SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.1, 7.2, 7.3, 11.7, 11.8;
RelativelyHyperbolicGroupsAndDehnFilling §§6.2, 12.3; CATZeroCubeComplexes §§6.2, 7.1, 8.1, 8.2,
9.1; GeometricallyFiniteKleinianGroups §§4.1, 4.3.

**Checks.**

- *Two slopes, not three.* If the restricted walls on some `P_i` ran in three directions, every
  two lines of different directions would cross, and the dual cube complex of that cusp would be
  `ℝ³` with `ℤ²` acting by translations of a plane, not cocompactly. This is why every cusped
  surface used has all its cusps at one slope of one cusp: the surfaces of
  SurfaceSubgroupsOfHyperbolicThreeManifolds §11.6 can have cusps at further slopes, through their
  longitudinal tubes, and give only a co-sparse cubulation (CF, Corollary 8.2).
- *One slope is not enough.* With walls in one direction only, `P_i` does not act properly
  (SurfaceSubgroupsOfHyperbolicThreeManifolds §11.7, Checks).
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
- For full `H`, every `H`-filling is `(H, S)`-wide for every `S`: if `N ≤ B` and `bs ∈ N` with
  `b ∈ B`, then `s ∈ B`. This recovers
  RelativelyHyperbolicGroupsAndDehnFilling §§9.2–9.3.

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
taking powers, avoiding the finite sets of §5.1, of the Dehn filling theorem
(RelativelyHyperbolicGroupsAndDehnFilling §8.1) and of GM21, Proposition 4.5 for `Q₁` and `Q₂`.
Then `(Γ(N), π(P))` is relatively hyperbolic with `ker π ∩ P_i = N_i`
(RelativelyHyperbolicGroupsAndDehnFilling §8.1), `Γ(N)` is a cocompact lattice (§5.1), `π(Q₁)` and
`π(Q₂)` are relatively quasiconvex, hence quasiconvex (§2.3, the `π(P_i)` being virtually cyclic),
and `π(h) ∉ π(Q₁)π(Q₂)`; §3.1 separates them in a finite quotient of `Γ(N)`.

*Needs:* §§2.2, 2.3, 3.1, 5.1, 7.2; RelativelyHyperbolicGroupsAndDehnFilling §8.1.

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
`Γ` is virtually compact special, linear over `ℤ`, large and virtually RFRS, with `vb₁(Γ) = ∞`.
Route: cocompact lattices are §3.1; otherwise Selberg's lemma
(ResidualFinitenessAndSubgroupSeparability §3.3) gives a torsion-free finite-index `Γ₀`, and §1.1
passes the properties up. For `Γ₀`: linearity and virtual RFRS from
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 8.3. Largeness by filling, proved here
(RightAngledArtinGroupsAndSpecialCubeComplexes §6.4 is stated for hyperbolic groups only): §5.1
gives a surjection `π : Γ₀ → Γ₀(N)` onto a cocompact lattice, which is large (§3.1); the preimage
of a finite-index subgroup of `Γ₀(N)` surjecting onto `F₂` has finite index in `Γ₀` and surjects
onto `F₂`. Then `vb₁(Γ) = ∞` by §1.1.

*Needs:* §§1.1, 3.1, 5.1, 5.2, 7.1, 7.3; RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6,
7.3, 8.3; ResidualFinitenessAndSubgroupSeparability §3.3.

**Checks.**

- The figure-eight knot group is virtually compact special; so is `PSL(2, ℤ[i])`.
- `ℤ²` is compact special but not hyperbolic; the cusp groups are compact special, consistent with
  the theorem.

### 7.5 Virtual fibering of finite-volume hyperbolic 3-manifolds

Prove (GM21, Corollary B; `isVirtuallyFibered_of_isFiniteVolumeHyperbolic`): every finite-volume
hyperbolic 3-manifold `M`, closed or cusped, orientable or not, is virtually fibred. Route: the
closed case is §3.2. Otherwise pass to the orientable cover (§1.2); its compact core `M̄`
is compact, connected, orientable and irreducible with toral boundary and infinite `π₁` (§2.1), and
`π₁(M̄)` is virtually RFRS (§7.4); VirtualFibering §5.4 makes `M̄` virtually fibred, and §1.3
passes the fibration of a finite cover of `M̄` to its interior, a finite cover of the orientable
cover of `M`. Deduce from VirtualFibering §6.1 that finite covers of `M̄` have arbitrarily
many fibred faces.

*Needs:* §§1.2, 1.3, 2.1, 3.2, 7.4; VirtualFibering §§5.4, 6.1.

**Checks.**

- The figure-eight knot complement fibres already.
- The Whitehead link complement fibres; the Seifert–Weber dodecahedral space is closed, with
  `b₁ = 0`, and virtually fibred by §3.2.

### Dependencies

Layers 1–6; SurfaceSubgroupsOfHyperbolicThreeManifolds §§7.1, 7.2, 7.3, 11.7, 11.8;
RelativelyHyperbolicGroupsAndDehnFilling §§1.3, 3.2, 6.1, 6.2, 8.1, 8.2, 9.1–9.3, 12.3;
CATZeroCubeComplexes §§6.2, 7.1, 8.1, 8.2, 9.1; GeometricallyFiniteKleinianGroups §§4.1, 4.3;
RightAngledArtinGroupsAndSpecialCubeComplexes §§4.6, 7.3, 8.3; VirtualFibering §§5.4, 6.1;
ResidualFinitenessAndSubgroupSeparability §§1.2, 3.3.

## Layer 8: Thurston's questions and the limits of the theory

### 8.1 Thurston's Questions 15–18

Prove the answers to Thurston's Questions 15–18 in the form of AFW, Corollary 5.5, for every
finite-volume hyperbolic 3-manifold `M`, closed or cusped, orientable or not:

1. (Question 15, `isLERF_fundamentalGroup_of_isFiniteVolumeHyperbolic`) `π₁(M)` is LERF: it
   contains with index at most two the torsion-free lattice `π₁(M')` of the orientable cover
   (§§1.2, 2.1), LERF by §5.2, and LERF passes to finite-index overgroups
   (ResidualFinitenessAndSubgroupSeparability §2.2); and every finitely generated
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

*Needs:* §§1.1, 1.2, 2.1, 3.1, 3.3, 5.2, 6.1, 7.4, 7.5;
ResidualFinitenessAndSubgroupSeparability §2.2; GraphManifolds §1.2; GeometricTopology §8.3.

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

State together, for every lattice `Γ` and every closed aspherical 3-manifold `N`, the conclusions of
this roadmap, as the form in which other roadmaps cite it: `Γ` is LERF, virtually compact special,
linear over `ℤ`, large, virtually RFRS, with `vb₁(Γ) = ∞`; for torsion-free `Γ`, products of two
geometrically finite subgroups are separable; for cocompact `Γ`, a finite-index `Γ₀` has every
geometrically finite subgroup a virtual retract of `Γ₀` (§3.1); finite-volume hyperbolic 3-manifolds
are virtually fibred, with finite covers having arbitrarily many fibred faces; `N` is virtually
Haken.

*Needs:* §§3.1, 3.2, 4.2, 5.2, 7.3, 7.4, 7.5, 8.1.

**Checks.**

- The statement for `N` is virtual Haken only, not `vb₁(N) ≥ 1`: §4.2's route gives a cover with
  `b₁ ≥ 1` in the Seifert fibred and hyperbolic cases, but in the incompressible torus case it
  gives a Haken cover without computing `b₁`; positive virtual Betti number there (Kojima, Luecke)
  is outside this roadmap.

### Dependencies

Layers 1–7; GeometricTopology §8.3.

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
5.1–5.2; GM21's Theorem A and Corollary B; HW14's hemiwallspaces (Definitions 3.18 and 7.4,
Construction 3.21, Remark 3.22, Lemmas 3.23–3.24) and Theorem 7.10 (1), in §2.4, a section that
belongs to RelativelyHyperbolicGroupsAndDehnFilling Layer 12, whose §12.1 states Theorem 7.10 with
the peripheral subcomplexes unspecified; the taming of locally flat surfaces in 3-manifolds; the
answers to Thurston's Questions 15–18.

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
- geometrization and hyperbolization: GeometrizationAndItsConsequences; Seifert fibred spaces:
  SeifertFiberedSpaces; special cube complexes and their separability theory:
  RightAngledArtinGroupsAndSpecialCubeComplexes.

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

- `IsCoveringMap`, `FundamentalGroup`, `HomotopyGroup`, `Abelianization`, `Subgroup.FiniteIndex`,
  `Subgroup.fg_of_index_ne_zero`, `Subgroup.index`, `FreeGroup`,
  `FreeGroup.injective_lift_of_ping_pong`, `Matrix.GeneralLinearGroup`, `Group.ResiduallyFinite`,
  `Group.rank`, `groupHomology` (finite cyclic groups).

### From Tau Ceti

- `TauCeti.VirtualHakenConjecture`, `TauCeti.VirtualFiberingConjecture`, `TauCeti.IsVirtuallyHaken`,
  `TauCeti.IsVirtuallyHaken.of_isFiniteCover`, `TauCeti.IsVirtuallyFibered`,
  `TauCeti.FibersOverCircle`, `TauCeti.MappingTorus`, `TauCeti.IsFiniteCover`,
  `TauCeti.IsFiniteCover.comp`, `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`,
  `TauCeti.IsAspherical`, `TauCeti.IsSphereBoundsBall`, `TauCeti.IsAtoroidal`,
  `TauCeti.IsSeifertFibered`, `TauCeti.IsHyperbolic`, `TauCeti.IsFiniteVolumeHyperbolic`.
- `Subgroup.IsCofiniteKleinian`,
  `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`,
  `Subgroup.IsTorsionFreeKleinian`, `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`,
  `TauCeti.UpperHalfSpace`, `TauCeti.ConnectedCoveringSpace` and its monodromy theory, with the
  pointed classification of connected covers from the completed UniversalCovers roadmap.

### From TauCetiRoadmap.GeometricTopology

- §1.5 (tubular neighbourhoods), §7.1 (complete hyperbolic manifolds as
  quotients), §7.3 (finite-volume hyperbolic 3-manifolds and cusps), §7.4 (the pinned propositions,
  fibred manifolds with fibre of infinite `π₁` are Haken), §8.3 (Haken manifolds), §11.2 (Moise,
  smoothings).

### From TauCetiRoadmap.DifferentialGeometry

- Layer 2 (orientations and the orientation double cover).

### From TauCetiRoadmap.AlgebraicTopology

- §4.7 (simplicial realizations are CW complexes), §6.3 (local homology and fundamental classes).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §2.11 (Schreier's formula).

### From TauCetiRoadmap.CubulatedHyperbolicGroupsAreVirtuallySpecial

- §4.1: Hruska, Theorem 10.5, in the case used here: a finitely generated fully relatively
  quasiconvex subgroup of a finitely generated relatively hyperbolic group is undistorted.
- §14.1: a cocompact lattice, torsion allowed, is hyperbolic, virtually compact special, linear
  over `ℤ`, large and virtually RFRS, with every geometrically finite subgroup separable
  (`cocompact_kleinian_isVirtuallyConvexInRAAG`).

### From TauCetiRoadmap.VirtualFibering

- §2.1 (fibrations of 3-manifolds); §5.4 (compact connected orientable irreducible with toral
  boundary, `π₁` infinite and virtually RFRS ⇒ virtually fibred); §5.3 Checks; §6.1 (many fibred
  faces for virtually RFRS manifolds with finite-volume hyperbolic interior).

### From TauCetiRoadmap.TamenessAndTheCoveringTheorem

- Virtual fibre subgroups (Conventions, `IsVirtualFibreSubgroup`); §8.2
  (`TauCetiRoadmap.TamenessAndTheCoveringTheorem.isGeometricallyFinite_or_isVirtualFibreSubgroup`);
  §10.4 (`exists_grushkoDecomposition_cofinite`).

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- §1.2, §1.5 (`IsLERF`, `IsLERF.subgroup`), §2.2
  (`TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability.isSeparable_iff_subgroupOf`,
  `TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability.isLERF_of_finiteIndex`), §3.3
  (`exists_torsionFree_of_fg_PSL₂ℂ`), §5.2
  (`TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability.isSeparable_of_le_fiber`), §7.2
  (`TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability.isLERF_freeGroup`), §8.2
  (`TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability.isLERF_coprod`).

### From TauCetiRoadmap.RelativelyHyperbolicGroupsAndDehnFilling

- §§1.3, 2.1, 2.3, 3.2 (fillings, relatively hyperbolic pairs, relative Cayley graph, cusped
  space); §5.1 (peripheral subgroups, undistortion of non-parabolic elements); §5.2 (Osin's
  hyperbolicity criterion); §§6.1–6.3 (`IsRelQuasiconvex`, `IsFullyRelQuasiconvex`); §§8.1–8.2
  (the Dehn filling theorem, uniform hyperbolicity); §§9.1–9.3 (quasiconvex Dehn filling); §11.2
  (MMP, Theorem 1.7); §7.2 (bounded packing, with the route through HW09, Proposition 1.3); §12.3
  (the relative boundary criterion). Its §12.1 (HW14, Theorem 7.10, as cocompactness relative to
  unspecified peripheral subcomplexes) is not consumed: the form with the hemiwallspace `U*` is
  §2.4 above.

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

- §2.1 (limit sets), §2.4 (limit sets of non-elementary groups), §§4.1–4.2 (conical and bounded
  parabolic limit points), §4.3 (geometric finiteness, `IsGeometricallyFinite`, copied into
  `Suggested.lean` with the definitions of §§2.1 and 4.1–4.2 it rests on; elementary groups,
  commensurability), §4.4 (lattices, cocompactness, cusp groups, finite generation), §5.2
  (geometrically finite equals quasiconvex in cocompact lattices), §5.3 (relative hyperbolicity of
  non-elementary geometrically finite groups, Bowditch boundary `Λ(Γ)`), §5.4 (geometric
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

- §§7.1–7.3 (ubiquity, separation and walls of closed quasi-Fuchsian subgroups); §11.7 (strips,
  restricted walls and properness of peripheral walls); §11.8 (Cooper–Futer, Theorem 7.3:
  quasi-Fuchsian subgroups meeting a cusp group in a nontrivial subgroup of the cyclic subgroup of
  a slope `α`, with every parabolic element conjugate into it,
  `exists_quasiFuchsian_immersedSlope`, and the restrictions of their walls to cusp groups).

### From TauCetiRoadmap.CATZeroCubeComplexes

- §6.2 (the dual cube complex), §7.1 (proper and
  cocompact cubical actions), §8.1 (`H`-walls, stabilizers commensurable with `H`), §8.2
  (properness by counting separating walls), §9.1 (Sageev's cocompactness and HW14, Lemma 7.2), §9.4
  (convex cores of quasiconvex subgroups).

### From TauCetiRoadmap.RightAngledArtinGroupsAndSpecialCubeComplexes

- `IsVirtuallyConvexInRAAG`, `IsLarge`, `IsRFRS`, `IsVirtuallyRFRS` (Conventions); §4.1 (covers of
  special complexes), §4.2 (C-special covers with simplicial 1-skeleton), §4.4 (compact special
  groups are convex subgroups), §4.6 (linearity), §5.3 (retractions from local isometries), §7.3
  (the double coset criterion), §7.5 (Minasyan's double cosets), §8.3 (virtually compact special ⇒
  virtually RFRS).

### From TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

- §9.4 (virtually compact special groups).

### From TauCetiRoadmap.GromovHyperbolicGroups

- §5.1 (hyperbolicity is a quasi-isometry invariant), §8.1 (quasiconvex equals undistorted).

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
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-manifold groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv 1205.0202.
- N. Bergeron and D. T. Wise, *A boundary criterion for cubulation*, Amer. J. Math. 134 (2012),
  843–859.
- R. H. Bing, *Locally tame sets are tame*, Ann. of Math. (2) 59 (1954), 145–158.
- R. G. Burns, *On finitely generated subgroups of free products*, J. Austral. Math. Soc. 12
  (1971), 358–364; N. S. Romanovskii, *On the residual finiteness of free products with respect to
  subgroups*, Izv. Akad. Nauk SSSR 33 (1969), 1324–1329.
- R. G. Burns, A. Karrass and D. Solitar, *A note on groups with separable finitely generated
  subgroups*, Bull. Austral. Math. Soc. 36 (1987), 153–160.
- D. Cooper and D. Futer, *Ubiquitous quasi-Fuchsian surfaces in cusped hyperbolic 3-manifolds*,
  Geom. Topol. 23 (2019), 241–298; arXiv 1705.02890.
- E. Chesebro, J. DeBlois and H. Wilton, *Some virtually special hyperbolic 3-manifold groups*,
  Comment. Math. Helv. 87 (2012), 727–787; arXiv 0903.5288.
- D. Groves and J. F. Manning, *Quasiconvexity and Dehn filling*, Amer. J. Math. 143 (2021),
  95–124; arXiv 1708.07968.
- D. Groves and J. F. Manning, *Specializing cubulated relatively hyperbolic groups*, J. Topol. 15
  (2022), 398–442.
- F. Haglund and D. T. Wise, *Special cube complexes*, Geom. Funct. Anal. 17 (2008), 1551–1620.
- M. Hall, Jr., *Coset representations in free groups*, Trans. Amer. Math. Soc. 67 (1949),
  421–432.
- A. Hatcher, *Algebraic Topology*, Cambridge University Press (2002).
- G. C. Hruska and D. T. Wise, *Packing subgroups in relatively hyperbolic groups*, Geom. Topol. 13
  (2009), 1945–1988 (HW09).
- G. C. Hruska and D. T. Wise, *Finiteness properties of cubulated groups*, Compos. Math. 150
  (2014), 453–506; arXiv 1209.1074 (HW14).
- G. C. Hruska, *Relative hyperbolicity and relative quasiconvexity for countable groups*,
  Algebr. Geom. Topol. 10 (2010), 1807–1856; arXiv 0801.4596.
- S. Kojima, *Finite covers of 3-manifolds containing essential surfaces of Euler
  characteristic = 0*, Proc. Amer. Math. Soc. 101 (1987), 743–747.
- Y. Liu, *Virtual cubulation of nonpositively curved graph manifolds*, J. Topol. 6 (2013),
  793–822.
- Y. Liu and V. Markovic, *Homology of curves and surfaces in closed hyperbolic 3-manifolds*, Duke
  Math. J. 164 (2015), 2723–2808.
- J. Luecke, *Finite covers of 3-manifolds containing essential tori*, Trans. Amer. Math. Soc. 310
  (1988), 381–391.
- J. F. Manning and E. Martínez-Pedroza, *Separation of relatively quasiconvex subgroups*, Pacific
  J. Math. 244 (2010), 309–334; arXiv 0811.4001.
- A. Minasyan, *Separable subsets of GFERF negatively curved groups*, J. Algebra 304 (2006),
  1090–1100.
- E. E. Moise, *Geometric Topology in Dimensions 2 and 3*, Graduate Texts in Mathematics 47,
  Springer (1977).
- J. Morgan and G. Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Mathematics Monographs 3,
  Amer. Math. Soc. (2007); arXiv math/0607607.
- G. A. Niblo and D. T. Wise, *Subgroup separability, knot groups and graph manifolds*, Proc.
  Amer. Math. Soc. 129 (2001), 685–693.
- P. Przytycki and D. T. Wise, *Graph manifolds with boundary are virtually special*, J. Topol. 7
  (2014), 419–435; *Mixed 3-manifolds are virtually special*, J. Amer. Math. Soc. 31 (2018),
  319–347.
- P. Scott, *Subgroups of surface groups are almost geometric*, J. London Math. Soc. (2) 17 (1978),
  555–565.
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. 6 (1982), 357–381 (Questions 15–18).
- D. T. Wise, *The structure of groups with a quasiconvex hierarchy*, Annals of Mathematics
  Studies 209 (2021), Theorem 14.29 (cited for attribution only).
