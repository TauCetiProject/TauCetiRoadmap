# Roadmap: hyperbolization of Haken manifolds

**Summary.** Prove Thurston's hyperbolization theorem for Haken manifolds through Kleinian
deformation theory along a Haken hierarchy, as written out by Morgan, Otal, Kapovich and
McMullen, using equivariant Ricci flow for the conjugacy of finite actions in equivariant gluing.
The roadmap builds the theory this proof needs and that a graduate course on it would cover: Teichmüller spaces of finite-type surfaces and 2-orbifolds with the Teichmüller metric and
quadratic differentials; measured laminations, Thurston's compactification and the Nielsen–Thurston
classification; real trees, their length functions, the Morgan–Shalen compactification and Skora's
theorem; deformation spaces of pared manifolds, the Ahlfors–Bers–Marden–Sullivan parametrization,
combination along quasi-Fuchsian subgroups and the skinning map; Thurston's compactness theorem for
acylindrical manifolds and the bounded image theorem; the double limit theorem and Sullivan's
rigidity theorem; McMullen's contraction theorem for the skinning map; Thurston's gluing theorem
and its equivariant form; Kleinian groups with torsion realizing angled boundary patterns,
Andreev's theorem and its analogue for surfaces, and Thurston's orbifold trick; and Morgan's
induction over a hierarchy. The headlines are:

- **Closed Haken manifolds** (§11.5). A closed connected orientable Haken 3-manifold that is
  atoroidal and not Seifert fibred carries a hyperbolic metric, unique up to isometry; equivalently,
  a closed orientable Haken 3-manifold is hyperbolic exactly when its fundamental group contains no
  `ℤ²`.
- **Torus boundary** (§11.6). The interior of a compact connected orientable irreducible
  3-manifold with nonempty boundary a union of tori, atoroidal and not Seifert fibred, carries a
  complete hyperbolic metric of finite volume (Thurston, Bull. Amer. Math. Soc. 6 (1982), Theorem
  2.6).
- **Pared manifolds** (§11.4). For every pared manifold `(M, P)` with `M` Haken and `π₁M` not
  virtually abelian there is a geometrically finite Kleinian group `Γ` with `π₁(M) ≅ Γ`, whose
  parabolic subgroups are exactly the conjugates of the subgroups of the components of `P` and
  whose Kleinian manifold is `M` with `P` removed (Thurston; Morgan, *On Thurston's uniformization
  theorem for three-dimensional manifolds*).
- **Totally geodesic boundary** (§11.7). If `(M, P)` is pared acylindrical in Thurston's sense (no
  essential singular cylinder with boundary in `∂M ∖ P`) with `∂M ∖ P` nonempty and `π₁M` not
  virtually abelian, then `M ∖ P`
  carries a complete hyperbolic metric of finite volume with totally geodesic boundary `∂M ∖ P`,
  unique up to isometry.
- **Mapping tori** (§7.4). The interior of a compact orientable 3-manifold fibring over the circle
  with pseudo-Anosov monodromy carries a complete hyperbolic metric of finite volume (Thurston,
  *Hyperbolic structures on 3-manifolds II*, Theorem 0.1).
- **The skinning theorems** (§§6.3, 8.3). The skinning map of an acylindrical manifold has bounded
  image (Thurston), and it is a uniform contraction of the Teichmüller metric (McMullen, *Iteration
  on Teichmüller space*, Theorem 1.2), with Thurston's fixed-point theorem as consequence.
- **Thurston's compactness theorem** (§6.2). For `(M, P)` pared acylindrical with `π₁M` not
  virtually abelian, `AH(M, P)` is compact.
- **The double limit theorem** (§7.1). Quasi-Fuchsian groups whose two conformal structures tend to
  a binding pair of laminations have an algebraically convergent subsequence.

GeometrizationAndItsConsequences proves the closed, torus-boundary and totally geodesic statements
through Ricci flow and owns them, the closed one for all irreducible manifolds, Haken or not; every
manifold the torus-boundary and totally geodesic statements are about is Haken. This roadmap gives
the Haken-hierarchy proof, with equivariant Ricci flow supplying finite-action conjugacy. It states
its headlines in the same form as GeometrizationAndItsConsequences §§3.5, 4.2 and 5.3 and consumes no result of that roadmap; the
topological notion of torus-ended manifolds it shares with GeometrizationAndItsConsequences §1.3 is
stated below in Layer 0. Nothing on the path to Agol's virtual Haken theorem or to the
Calegari–Freedman–Walker positivity theorem rests on this roadmap; it is in Tau Ceti because
Thurston's proof is a central piece of mathematics in its own right.

In Tau Ceti it builds on TeichmullerGeometry, ComplexCurveModuli and
MappingClassGroupsAndCanonicalRepresentations (Teichmüller spaces, uniformization of punctured
surfaces, collars), FreeGroupsAndLimitGroups (real trees), CoarseGeometryOfGroupsDictionary (limit
sets, conical points and geometrically finite convergence actions),
BallQuotientsAndComplexHyperbolicLattices (Selberg's lemma) and
GeometricTopology (hierarchies, Mostow and Mostow–Prasad rigidity, Waldhausen's theorem). The
theory of geometrically finite Kleinian groups, deformation spaces, tameness and the covering
theorem, and the torus and annulus theorems for Haken manifolds, which belong in
GeometricallyFiniteKleinianGroups, GeometricConvergenceOfHyperbolicManifolds,
TamenessAndTheCoveringTheorem, CharacteristicSubmanifoldsOfThreeManifolds and
GeometrizationAndItsConsequences, is stated below in Layer 0 in the form used here.

## How to read the build

Layer 0 states the inputs from the theory of Kleinian groups and of Haken manifolds: limit sets
and geometric finiteness, Kleinian manifolds, algebraic and geometric limits, quasiconformal
deformations, pleated surfaces, tameness and the covering theorem, torus-ended manifolds, and the
annulus, torus and characteristic submanifold theorems. Layers 1–2 are surface theory:
Teichmüller spaces and measured laminations of finite-type surfaces and 2-orbifolds, Thurston's
compactification and the classification of surface homeomorphisms. Layers 3–4 are real trees:
length functions, small actions, the Bestvina–Feighn splitting theorem, the Morgan–Shalen
compactification of representation spaces and Skora's theorem identifying small actions of surface
groups with measured laminations. Layer 5 sets up
the deformation spaces of pared manifolds and 3-orbifolds, the Ahlfors–Bers–Marden–Sullivan
theorem, the combination theorem along quasi-Fuchsian subgroups and the skinning map. Layer 6
proves Thurston's compactness theorem by real trees and deduces the bounded image theorem.
Layer 7 proves the double limit theorem by Otal's real-tree argument, Sullivan's rigidity theorem
and the hyperbolization of mapping tori. Layer 8 proves McMullen's contraction theorem. Layer 9 is
the gluing theorem, with the equivariant surface theorems and the equivariant form of gluing
(Otal). Layer 10 treats angled boundary patterns and their Kleinian groups with torsion,
Andreev's theorem, patterns of circles on surfaces, and the gluing of geometric realizations, which
is Thurston's orbifold trick turning gluing along subsurfaces into gluing along whole boundary
components of a finite manifold cover. Layer 11 runs the induction over a hierarchy and proves the
headlines.

## Conventions

1. **Manifolds.** Manifolds are smooth, Hausdorff and second countable; compact 3-manifolds may
   have boundary. Every 3-manifold is orientable unless stated otherwise. Topological, PL and smooth 3-manifolds are
   interchangeable by GeometricTopology §11.2 (Moise, and uniqueness of smoothings in dimension
   three); a hyperbolic metric found on a manifold homeomorphic to `M` is transported to a metric
   for the given smooth structure of `M` through it.
2. **Irreducible, Haken, atoroidal.** Irreducible is Tau Ceti's `TauCeti.IsSphereBoundsBall`. A
   properly embedded surface other than a sphere or a disc is *incompressible* when it is injective
   on `π₁` (Tau Ceti's `TauCeti.IsIncompressible`, GeometricTopology §8.3), and *essential* when it
   is moreover `∂`-incompressible and not parallel into `∂M`; boundary patterns and their admissible
   surfaces are those of GeometricTopology §8.3.1, item 1. A compact irreducible 3-manifold is
   *Haken* when it contains a properly embedded two-sided incompressible surface other than a sphere
   or a disc (GeometricTopology §8.3, Tau Ceti's `TauCeti.IsHakenSurfaceEmbedding` with the
   additional requirement that the surface is not a disc); for closed
   manifolds this is `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` together with an
   orientation. A compact irreducible 3-manifold with nonempty boundary that is not a ball is Haken
   (GeometricTopology §8.3: its first homology is infinite). *Atoroidal* is Tau Ceti's
   `TauCeti.IsAtoroidal` (embedded tori), as in GeometrizationAndItsConsequences, Convention 4; for
   a compact `M` with boundary it is applied to the interior, where it says that every
   incompressible torus of `M` is parallel into `∂M` (GeometricTopology §8.5.1; §0.7).
   *Acylindrical* means pared acylindrical (Convention 3) with `P` the union of the torus components
   of `∂M`.
3. **Pared manifolds.** A *pared manifold* `(M, P)` is (Thurston, *Hyperbolic structures on
   3-manifolds I*, §7, conditions (a)–(d); McMullen, *Iteration on Teichmüller space*, §3.1): `M`
   compact, orientable and irreducible, `P ⊆ ∂M` a union of incompressible annuli and tori
   containing every torus component of `∂M`, every noncyclic abelian subgroup of `π₁M` conjugate
   into the group of a torus of `P`, and every `π₁`-injective map of a cylinder
   `(S¹ × [0, 1], S¹ × {0, 1}) → (M, P)` homotopic relative to its boundary into `P`. Write
   `∂₀M = ∂M ∖ int P`. *Pared acylindrical* is Thurston's definition (*loc. cit.*, §7), fixed for
   the whole roadmap: `∂₀M` is incompressible and every `π₁`-injective map of a cylinder
   `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂₀M)` is homotopic relative to its boundary into `∂M`. It
   quantifies over maps, not embeddings: for `P₀` a pair of pants, every simple closed curve of `P₀`
   is peripheral, so `(P₀ × [0, 1], ∂P₀ × [0, 1])` has no essential embedded annulus with boundary
   in `∂₀M`, but the cylinder over a figure-eight curve of `P₀` is essential, and the pair is not
   pared acylindrical. Both definitions are those of CharacteristicSubmanifoldsOfThreeManifolds
   §1.5. The *complete pattern* of `(M, P)` has as members the components of `P` and of `∂₀M`.
4. **Kleinian groups.** A *Kleinian group* is a discrete subgroup of `PSL(2, ℂ)`, acting on
   `ℍ³ ∪ Ĉ`; limit sets `Λ`, domains of discontinuity `Ω`, conical and bounded parabolic points,
   geometric finiteness, elementary groups and quasi-Fuchsian groups are those of §0.1. An *extended
   Kleinian group* is a discrete subgroup of the group of Möbius and anti-Möbius transformations of
   `Ĉ`; it acts on `ℍ³` by isometries, not all orientation preserving, and its
   orientation-preserving subgroup of index at most two is Kleinian. The notions above for an
   extended group mean those of that subgroup. For a Kleinian group `Γ`, the *Kleinian manifold* is
   `(ℍ³ ∪ Ω(Γ))/Γ` (§0.2). *Selberg's lemma* is used in the following form: every finitely generated
   extended Kleinian group has a torsion-free normal subgroup of finite index. It is
   BallQuotientsAndComplexHyperbolicLattices §6.3 (characteristic `0`) applied to the image of the
   faithful real representation on `sl(2, ℂ)` by `X ↦ g X g⁻¹` for Möbius `g` and `X ↦ g X̄ g⁻¹` for
   `z ↦ g(z̄)`, faithful because the centre of `SL(2, ℂ)` is `±1` and an anti-Möbius map acts
   complex-antilinearly.
5. **Representation spaces.** For a finitely generated group `G`, `RepSpace G` is
   `Hom(G, PSL(2, ℂ))` with the topology of pointwise convergence (*algebraic convergence*, Thurston's
   notes, Definition 9.1.2), `D(G)` is the set of representations that are injective with discrete
   image, and `AH(G) = D(G)/PSL(2, ℂ)` with the quotient topology of conjugation, in which
   `[ρ_n] → [ρ]` exactly when some conjugates of the `ρ_n` converge to `ρ`. For `g ∈ PSL(2, ℂ)`,
   `ℓ(g) = inf_{x ∈ ℍ³} d(x, gx) ≥ 0` is its translation length, for the distance of
   KleinianGroups §0.4, and for a representation `ρ` of `G`, `ℓ_ρ : G → [0, ∞)` is `g ↦ ℓ(ρ(g))`.
6. **Surfaces.** A *finite-type surface* is a connected orientable surface `S` homeomorphic to a
   closed surface of genus `g` minus `n` points, with `χ(S) = 2 − 2g − n < 0`; equivalently, the
   interior of a compact surface `S̄` with `n` boundary circles. A disconnected surface is of finite
   type when each component is. Curves on `S` are essential (not null-homotopic and not homotopic
   into a puncture) unless said otherwise. `S̄` also denotes `S` with the opposite orientation where
   no compact surface is meant; the context fixes which.
7. **Teichmüller spaces.** `Teich(S)` is the space of marked complete finite-area hyperbolic
   structures on a finite-type `S`, equivalently marked Riemann surfaces of finite type (§1.1); for
   closed `S` it is the space of TeichmullerGeometry Layers 1–2. For disconnected `S` it is the
   product over the components. `d_T` is the Teichmüller metric (§1.2). Mapping classes act on
   `Teich(S)` on the left, by `ℓ_{φX}(φ(γ)) = ℓ_X(γ)` for every curve `γ`, and on measured
   laminations by push-forward.
8. **Laminations.** `ML(S)` is the space of compactly supported measured geodesic laminations,
   `PML(S)` its projectivization, `i(·, ·)` the intersection pairing and `ℓ_X(μ)` the hyperbolic
   length of `μ` in `X ∈ Teich(S)` (§2.1); for closed `S` these are those of
   TeichmullerGeometry §8.1.
9. **Real trees.** A *real tree* is an `ℝ`-tree, the case `Λ = ℝ` of FreeGroupsAndLimitGroups §9.2.
   A group acts on a real tree by isometries. An action is *trivial* when it has a global fixed
   point, *minimal* when no proper subtree is invariant, and *small* when the stabilizer of every
   nondegenerate arc contains no free group of rank two. The *length function* of an action on a
   real tree `T` is `ℓ_T(g) = inf_{x ∈ T} d(x, gx)`.
10. **Orbifolds.** A 2-orbifold or 3-orbifold is a space locally modelled on quotients of `ℝⁿ` or of
    a half-space by finite groups, with the orbifold Euler characteristic of Thurston's
    notes, §13.3, for 2-orbifolds (Proposition 13.3.4 for its multiplicativity under coverings). The
    3-orbifolds used are the quotients of the mirrored covers of angled patterns (§10.1), whose
    local groups are generated by reflections in at most three planes meeting at angles `π/l`, and
    the quotients of `ℍ³` by extended Kleinian groups. A 2-orbifold is *hyperbolic*, *Euclidean* or
    *spherical* according to the sign of its Euler characteristic, `< 0`, `= 0`, `> 0`, for good
    2-orbifolds of finite type (Thurston's notes, Theorem 13.3.6, closed case).
11. **Hyperbolic structures.** Hyperbolic and finite-volume hyperbolic are Tau Ceti's
    `TauCeti.IsHyperbolic` and `TauCeti.IsFiniteVolumeHyperbolic`. A *hyperbolic structure with
    totally geodesic boundary* on a compact `M` (or on `M ∖ P`) is a smooth metric of constant
    curvature `−1`, complete on `M ∖ P`, locally modelled on a closed half-space of `ℍ³` bounded by
    a plane. Torus-ended manifolds and their compact cores are those of §0.7 (`HasTorusEnds` in
    `Suggested.lean`).

## Layer 0: Kleinian groups, deformation spaces and the topology of Haken manifolds

This layer states the results on Kleinian groups, their deformation spaces, the ends of hyperbolic
3-manifolds and the topology of Haken manifolds that Layers 3–11 use, in the form used there.
Each section names the roadmap and layer of Tau Ceti where its statements belong.

### 0.1 Limit sets, elementary groups and geometric finiteness

These statements belong in GeometricallyFiniteKleinianGroups, Layers 1–4. Let `Γ` be a Kleinian
group (Convention 4). Its *limit set* `Λ(Γ)` is CoarseGeometryOfGroupsDictionary §5.1's limit set
of the action of `Γ` on `Ĉ` (`limitSet` in `Suggested.lean`), its *domain of discontinuity* is
`Ω(Γ) = Ĉ ∖ Λ(Γ)`, and its *conical limit points* are the conical points of
CoarseGeometryOfGroupsDictionary §5.2 for that action (`IsConicalLimitPoint`). Prove:

- `Λ(Γ)` is closed and `Γ`-invariant and is the set of accumulation points in `Ĉ` of the orbit of
  any point of `ℍ³` (Thurston's notes, §8.1, where this is the definition), and `Γ` acts properly
  discontinuously on `ℍ³ ∪ Ω(Γ)`. A point `ξ` is conical exactly when some geodesic ray ending at
  `ξ` passes within a bounded distance of infinitely many points of an orbit (the definition in
  Kapovich–Liu, *Geometric finiteness in negatively pinched Hadamard manifolds*, §1). Translation
  length (Convention 5) is positive exactly for loxodromic elements, and is then attained on the
  axis.
- *Elementary groups.* `Γ` is *elementary*, `|Λ(Γ)| ≤ 2`, exactly when it is virtually abelian
  (Thurston's notes, Proposition 8.1.1). A non-elementary `Γ` contains two loxodromic elements with
  disjoint fixed-point sets, and large powers of them generate a free group of rank two by
  ping-pong (Tau Ceti `FreeGroup.injective_lift_of_ping_pong_pair`), so a solvable Kleinian group
  is elementary. A torsion-free elementary Kleinian group is trivial, generated by one loxodromic
  element, or a group of parabolic elements with a common fixed point isomorphic to `ℤ` or `ℤ²`;
  so every abelian subgroup of a torsion-free Kleinian group is trivial, `ℤ` or `ℤ²`. Route: with
  one limit point `∞` the group acts on `ℂ` by Euclidean isometries `z ↦ az + b`, and torsion-free
  forces `a = 1`; with two, `{0, ∞}`, an element exchanging them is `z ↦ c/z`, of order two.
- *Geometric finiteness.* `Γ` is *geometrically finite* when it is elementary or, for some
  `ε > 0`, the `ε`-neighbourhood of its convex core `CH(Λ(Γ))/Γ` has finite volume (Thurston's
  notes, Definition 8.4.1). For torsion-free `Γ` this holds exactly when the `ε`-thick part of the
  convex core is compact, and exactly when `Γ` has a finite-sided fundamental polyhedron
  (Proposition 8.4.3). For non-elementary `Γ` it holds exactly when every limit point is conical or
  a bounded parabolic fixed point (Beardon–Maskit; Kapovich–Liu, Theorems 1.1 and 1.4), that is,
  when the action on `Λ(Γ)` is a geometrically finite convergence action in the sense of
  CoarseGeometryOfGroupsDictionary §5.4. Geometric finiteness is therefore invariant under
  conjugation by an equivariant homeomorphism of `Ĉ`, and it passes to subgroups and overgroups of
  finite index. If `Λ(Γ) = Ĉ`, the convex core is `ℍ³/Γ`, so `Γ` is geometrically finite exactly
  when it has finite covolume.
- *Ahlfors' theorem* (Thurston's notes, Theorem 8.4.2): if `Γ` is geometrically finite and
  `Λ(Γ) ≠ Ĉ`, then `Λ(Γ)` has Lebesgue measure zero.
- *Quasi-Fuchsian groups.* A finitely generated Kleinian group is *quasi-Fuchsian* when `Λ(Γ)` is
  a Jordan curve and each of the two components of `Ω(Γ)` is `Γ`-invariant (Thurston's notes,
  Definition 8.7.1, with the invariance added). For torsion-free `Γ` this holds exactly when `Γ` is
  conjugate to a finitely generated Fuchsian group of the first kind by a quasiconformal
  homeomorphism of `Ĉ` (Proposition 8.7.2, Marden); quasi-Fuchsian groups are geometrically
  finite.

**Checks.**
- *Translations.* The group of translations by `ℤ[i]` has `Λ = {∞}`, is elementary and
  isomorphic to `ℤ²`, and `∞` is a bounded parabolic fixed point, not conical: the quotient
  `(Λ ∖ {∞})/Γ` is empty, hence compact, while every geodesic ray towards `∞` leaves every
  bounded neighbourhood of the orbit `Γ·(0, 1)`, whose points all have height `1`.
- *Torsion.* The infinite dihedral group generated by `z ↦ 2z` and `z ↦ 1/z` is elementary with
  `Λ = {0, ∞}` and not abelian; it has torsion, as the route predicts.
- *Fibre groups.* The fibre group of a closed hyperbolic 3-manifold fibring over the circle has
  `Λ = Ĉ` and infinite covolume, so it is not geometrically finite.

*Needs:* CoarseGeometryOfGroupsDictionary §§5.1, 5.2, 5.4; KleinianGroups §§0.4, 1.1; Tau Ceti
`FreeGroup.injective_lift_of_ping_pong_pair`.

### 0.2 Kleinian manifolds, Ahlfors finiteness and Marden's theorem

These statements belong in GeometricallyFiniteKleinianGroups, Layers 6 and 7. For a torsion-free
Kleinian group `Γ`, the *Kleinian manifold* `(ℍ³ ∪ Ω(Γ))/Γ` (Thurston's notes, §8.3, where it is
`O_Γ`) is a 3-manifold with boundary `Ω(Γ)/Γ`, the *conformal boundary*, a Riemann surface, and
with interior `ℍ³/Γ` and fundamental group `Γ`. Prove:

- *Ahlfors' finiteness theorem* (Ahlfors, *Finitely generated Kleinian groups*, Amer. J. Math. 86
  (1964); Kent, *Skinning maps*, §1.3): if `Γ` is finitely generated, `Ω(Γ)/Γ` is a finite union
  of compact Riemann surfaces with finitely many punctures. If `Γ` is nonelementary, every
  component has negative Euler characteristic, hence is of finite type in Convention 6.
- *Marden's theorem* (Marden, *The geometry of finitely generated Kleinian groups*, Ann. of Math.
  99 (1974); Thurston's notes, Proposition 8.4.3): if `Γ` is geometrically finite, the Kleinian
  manifold minus disjoint open horoball neighbourhoods of its cusps is a compact 3-manifold onto
  which it deformation retracts. Its boundary consists of the conformal boundary minus a punctured
  disc around each puncture, a torus for each rank-two cusp, and, for each rank-one cusp, an
  annulus joining two punctures. In particular `ℍ³/Γ` is the interior of a compact 3-manifold.

**Checks.**
- *Fuchsian groups.* For a torsion-free Fuchsian group of the first kind uniformizing a closed
  surface `S`, the Kleinian manifold is `S × [0, 1]` with conformal boundary `S ⊔ S̄`.
- *Finite covolume.* `Ω = ∅`, and the Kleinian manifold is `ℍ³/Γ`, with a torus boundary
  component for each cusp after truncation.

*Needs:* §0.1.

### 0.3 Algebraic and geometric limits

These statements belong in GeometricConvergenceOfHyperbolicManifolds, Layers 1 and 2. Let `G` be
finitely generated and not virtually abelian, with the topologies of Convention 5. Prove:

- *Jørgensen–Chuckrow* (Thurston's notes, Corollary 9.1.8 and the remark after it; Jørgensen, *On
  discrete groups of Möbius transformations*, Amer. J. Math. 98 (1976); Chuckrow, *On Schottky
  groups with applications to Kleinian groups*, Ann. of Math. 88 (1968)): an algebraic limit of
  representations in `D(G)` lies in `D(G)`, so `D(G)` is closed in `RepSpace G`.
- *Geometric limits* (Thurston's notes, Definition 9.1.1, Propositions 9.1.5 and 9.1.6, Corollary
  9.1.8): if `ρ_n → ρ` in `D(G)`, a subsequence of the groups `ρ_n(G)` converges in the Chabauty
  topology to a Kleinian group `Γ_g` containing `ρ(G)`; if the `ρ_n(G)` are torsion free, so is
  `Γ_g`, and `ℍ³/ρ(G) → ℍ³/Γ_g` is a covering map. Route for torsion-freeness: as `Γ_g` is discrete,
  for large `n` the groups `ρ_n(G)` have no nontrivial element in a fixed neighbourhood of the
  identity (the powers of such elements would accumulate on a nontrivial one-parameter subgroup in
  `Γ_g`), so if `γ_n → g` with `gᵏ = 1`, then `γ_nᵏ = 1` for large `n`, so `γ_n = 1` and `g = 1`.

**Checks.**
- *The hypothesis on `G`.* For `G = ℤ`, the loxodromic generators `diag(e^{1/n}, e^{−1/n})` are
  discrete and faithful and converge to the trivial representation.
- *Algebraic and geometric limits differ.* Thurston's notes, Example 9.1.4: cyclic loxodromic
  groups converging algebraically to a parabolic cyclic group and geometrically to a rank-two
  parabolic group.

*Needs:* §0.1.

### 0.4 Quasiconformal deformations and stability

These statements belong in GeometricallyFiniteKleinianGroups, Layer 9. Let `Γ` be a Kleinian group
with `Λ(Γ) ≠ Ĉ`, let `μ` be a Beltrami coefficient on `Ĉ`, `‖μ‖_∞ < 1`, invariant under `Γ`:
`μ(γz) \overline{γ′(z)} / γ′(z) = μ(z)` almost everywhere for every `γ ∈ Γ`, and let `φ_μ` be the
normalized solution of the Beltrami equation (TeichmullerGeometry §7.4). Prove:

- each `χ_μ(γ) = φ_μ γ φ_μ⁻¹` is a Möbius transformation: by the chain rule for the Wirtinger
  derivatives `φ_μ ∘ γ` solves the Beltrami equation of `φ_μ`, so the Möbius map `A` renormalizing
  it to fix `0`, `1` and `∞` gives `A ∘ φ_μ ∘ γ = φ_μ` by the uniqueness of TeichmullerGeometry §7.4,
  and `χ_μ(γ) = A⁻¹`; and `χ_μ` is an isomorphism of `Γ` onto a Kleinian group:
  it acts properly discontinuously on the nonempty open set `φ_μ(Ω(Γ))`, so it is discrete. It
  carries elliptic, parabolic and loxodromic elements to elements of the same kind (the type is
  read from the order and the number of fixed points in `Ĉ`), satisfies
  `Λ(χ_μ Γ) = φ_μ(Λ(Γ))`, and preserves geometric finiteness (§0.1);
- for a family `t ↦ μ_t` of such coefficients depending holomorphically on `t`,
  `t ↦ χ_{μ_t}(γ)` is holomorphic for every `γ` (the parameter theorem of TeichmullerGeometry
  §7.4, in each complex parameter separately, hence jointly by Hartogs' theorem);
- *stability* (Marden 1974, the isomorphism theorem; Sullivan, *Quasiconformal homeomorphisms and
  dynamics II*, Acta Math. 155 (1985); in the form of Kent, *Skinning maps*, §1.3.1): if
  `ρ₀ ∈ D(G)` has geometrically finite image, every representation `ρ` near `ρ₀` in `RepSpace G`
  that is *type-preserving* (sends exactly the elements with parabolic `ρ₀`-image to parabolic
  elements) lies in `D(G)`, has geometrically finite image, and is induced by a quasiconformal
  homeomorphism of `Ĉ`.

**Checks.**
- *A loxodromic cyclic group.* For `Γ = ⟨z ↦ 2z⟩` and `μ(z) = k z/z̄`, `|k| < 1`, the coefficient
  is invariant, `φ_μ(z) = z |z|^{a}` with `a = 2k/(1 − k)`, and `χ_μ(z ↦ 2z) = (z ↦ 2^{1+a} z)`,
  loxodromic since `|2^{1+a}| > 1`.
- *Type preservation is needed.* Deforming the parabolic `z ↦ z + 1` of `PSL(2, ℤ)` into an
  elliptic of infinite order gives non-discrete images arbitrarily close to the inclusion.

*Needs:* §0.1; TeichmullerGeometry §7.4.

### 0.5 Pleated surfaces, ends and tameness

These statements belong in TamenessAndTheCoveringTheorem, Layers 1, 3, 4, 7 and 9. Let
`N = ℍ³/Γ` with `Γ` torsion free and finitely generated, `N₀` its *neutered space*, the complement
of the open cusp components of its thin part (GeometricTopology §7.3), and `P = ∂N₀` its
parabolic locus. Prove:

- *Pleated surfaces* (Thurston's notes, Definition 8.8.1, Theorem 8.10.8 and Corollary 8.10.9): a
  pleated surface is a path-isometric map of a finite-area hyperbolic surface, totally geodesic off
  a geodesic lamination whose leaves it maps to geodesics. If `f : S → N` is injective on `π₁` and
  sends every nontrivial peripheral element to a parabolic one and no nonperipheral element to
  a parabolic one, and `Γ` is geometrically finite of infinite covolume, then every geodesic
  lamination of `S` is realized by a pleated surface homotopic to `f`.
- *Relative cores and ends* (Calegari–Gabai, *Shrinkwrapping and the taming of hyperbolic
  3-manifolds*, J. Amer. Math. Soc. 19 (2006), §7, citing McCullough and Bonahon): `P` is a finite
  union of tori and open annuli; `N₀` has a *relative compact core* `C`, a compact core meeting
  each component of `P` in a compact core of that component (McCullough, *Compact submanifolds of
  3-manifolds with boundary*, Quart. J. Math. Oxford 37 (1986)); and the ends of `N₀` correspond to
  the components of `∂C ∖ P` (Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of
  Math. 124 (1986)). An end is *geometrically finite* when it has a neighbourhood disjoint from the
  convex core; for small `ε`, it is geometrically infinite exactly when closed geodesics exit it
  (Bonahon's criterion, as stated in Calegari–Gabai, §7).
- *Tameness* (Calegari–Gabai, Theorems 0.4 and 7.2; Agol, *Tameness of hyperbolic 3-manifolds*,
  arXiv:math/0405568): `N` is homeomorphic to the interior of a compact 3-manifold, and every end
  of `N₀` is geometrically finite or simply degenerate.
- *Strongly parabolic manifolds* (Canary, *Marden's tameness conjecture: history and
  applications*, Theorem 7.1 and Corollary 7.3; Thurston's notes, Theorem 8.12.3): `N` admits a
  nonconstant positive superharmonic function exactly when `Λ(Γ) ≠ Ĉ`.

**Checks.**
- *A punctured torus group.* For a Fuchsian group uniformizing a once-punctured torus, `P` is one
  open annulus and `N₀` has two ends, both geometrically finite.
- *Fibre groups.* The fibre group of a closed fibred hyperbolic 3-manifold gives `N ≅ S × ℝ`
  with two simply degenerate ends; `Λ = Ĉ`, and `N` admits no nonconstant positive superharmonic
  function.

*Needs:* §§0.1, 0.2; GeometricTopology §7.3.

### 0.6 The covering theorem and finitely generated subgroups

These statements belong in TamenessAndTheCoveringTheorem, Layer 8. Prove:

- *the covering theorem* (Canary, *Marden's tameness conjecture: history and applications*, §8,
  the Covering Theorem; Thurston's notes, Theorem 9.2.2; Canary, *A covering theorem for
  hyperbolic 3-manifolds and its applications*, Topology 35 (1996)): let `p : N̂ → N` be a covering
  of hyperbolic 3-manifolds by a local isometry, with `π₁N̂` finitely generated, and `Ê` a
  geometrically infinite end of `N̂₀` (§0.5). Then `p` is finite-to-one on a neighbourhood of `Ê`,
  or `N` has finite volume and a finite cover fibring over the circle whose fibre subgroup gives a
  cover of it finitely covering `N̂`;
- *finitely generated subgroups* (Thurston; Canary, *Marden's tameness conjecture*, §8, the
  paragraph after Corollary 8.1; Morgan, Proposition 7.1): a finitely generated subgroup of a
  geometrically finite Kleinian group of infinite covolume is geometrically finite.

**Checks.**
- *Schottky groups.* A Schottky group is geometrically finite of infinite covolume, and its
  finitely generated subgroups are free and geometrically finite.
- *Infinite covolume is needed.* The fibre subgroup of a fibred closed hyperbolic 3-manifold
  group is finitely generated and not geometrically finite.

*Needs:* §§0.1, 0.5.

### 0.7 Torus-ended manifolds

These statements belong in GeometrizationAndItsConsequences, Layer 1. A space `N` is *torus-ended*
(`HasTorusEnds` in `Suggested.lean`) when it has finitely many closed embeddings
`eᵢ : T² × [0, ∞) → N` with pairwise disjoint images whose open parts `eᵢ(T² × (0, ∞))` have
compact complement. For a torus-ended 3-manifold `N`, prove:

- the *compact core* `C = N ∖ ⋃ eᵢ(T² × (1, ∞))` is a compact 3-manifold with boundary the tori
  `eᵢ(T² × {1})`, which are bicollared, and `N` is homeomorphic to the interior of `C`, by pushing
  out along the `eᵢ(T² × [1, ∞))`; conversely the interior of a compact 3-manifold whose boundary is
  a union of tori is torus-ended (GeometricTopology §1.1, collars);
- `N` is irreducible exactly when `C` is: a sphere in `N` is pushed into `C` along the product
  ends, and a ball of `N` bounded by a sphere of `C` lies in `C`, since otherwise it would contain a
  whole end `eᵢ(T² × [s, ∞))`, which is not relatively compact;
- an embedded torus in `N` is incompressible and peripheral exactly when it is incompressible in
  `C` and parallel into `∂C` (GeometricTopology §8.5.1), so `N` is atoroidal in the sense of
  `TauCeti.IsAtoroidal` exactly when every incompressible torus of `C` is parallel into `∂C`; and
  if `C` is Seifert fibred, so is `N`.

**Checks.**
- *No ends.* A torus-ended manifold with `k = 0` is compact, and a compact boundaryless manifold
  is torus-ended with `k = 0`.
- *`ℝ³` is not torus-ended.* Its end is `S² × [0, ∞)`.
- *`T² × ℝ`.* It is torus-ended with two ends and compact core `T² × [0, 1]`, atoroidal in the
  sense of `TauCeti.IsAtoroidal` and Seifert fibred.

*Needs:* GeometricTopology §§1.1, 8.5.1; Tau Ceti `TauCeti.IsAtoroidal`,
`TauCeti.IsPeripheralTorus`; Mathlib `IsClosedEmbedding`, `NNReal`.

### 0.8 Annuli, tori and the characteristic submanifold

These statements belong in CharacteristicSubmanifoldsOfThreeManifolds, Layers 2, 5 and 6. Let `M`
be compact, orientable and irreducible. Prove:

- *Parallel annuli and tori* (Waldhausen, *On irreducible 3-manifolds which are sufficiently large*,
  Ann. of Math. 87 (1968), §5): if `M` is not a ball, a properly embedded `π₁`-injective annulus
  `A ⊂ M` with `∂A` in components of `∂M` of negative Euler characteristic that is homotopic
  relative to its boundary into `∂M` is parallel into `∂M`; and an incompressible torus whose
  fundamental group is conjugate into that of an incompressible boundary torus `T` is parallel to
  `T`. Route for the annulus: the homotopy puts the two curves of `∂A` in one component `F` of `∂M`,
  where they are disjoint, essential and freely homotopic, so they cobound an annulus `A′ ⊂ F`; an
  arc across `A` and an arc across `A′` differ in `π₁M` by an element of `π₁F` commuting with the
  core (the homotopy carries the first arc into `F`), which is a power of the core because the
  centralizer in `π₁F` of an essential simple closed curve is cyclic; so the torus `A ∪ A′` has
  cyclic image in `π₁M`, compresses, and bounds a solid torus around which it winds once, `π₁M`
  being torsion free (`M` is aspherical); hence `A` is parallel to `A′`.

For the remaining items let `M` moreover be Haken with incompressible boundary.

- *The annulus theorem* (Jaco–Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math.
  Soc. 220 (1979); Johannson, *Homotopy equivalences of 3-manifolds with boundaries*, Lecture Notes
  in Math. 761 (1979); Scott, *A new proof of the annulus and torus theorems*, Amer. J. Math. 102
  (1980)): if some `π₁`-injective map `(S¹ × [0, 1], S¹ × {0, 1}) → (M, ∂M)` is not homotopic
  relative to its boundary into `∂M`, then `M` contains an essential embedded annulus.
- *The torus theorem* (Jaco–Shalen; Johannson; Feustel, *On the torus theorem and its
  applications*, Trans. Amer. Math. Soc. 217 (1976)): if `∂M` is empty or a union of tori and
  `π₁M` contains a subgroup `ℤ²` not conjugate into the fundamental group of a boundary torus, then
  `M` contains an incompressible torus not parallel into `∂M`, or `M` is Seifert fibred.
- *Annuli in atoroidal manifolds* (Hatcher, *Notes on Basic 3-Manifold Topology*, Lemma 1.18,
  p. 26): if every incompressible torus of `M` is parallel into `∂M` and `M` contains an essential
  annulus meeting only torus components of `∂M`, then `M` is Seifert fibred.
- *The characteristic submanifold* (Jaco–Shalen; Johannson): for a pared manifold `(M, P)`
  (Convention 3) with `∂₀M` incompressible, there is a submanifold `Σ`, unique up to isotopy, a
  union of `I`-bundles over surfaces meeting `∂₀M` in their `∂I`-bundles and of Seifert fibred
  pieces meeting `∂M` in fibred annuli and tori, containing a regular neighbourhood of `P`, such
  that every essential annulus with boundary in `∂₀M` is isotopic into `Σ`; and `(M, P)` is pared
  acylindrical exactly when `Σ` is a regular neighbourhood of `P`.

**Checks.**
- *The Seifert alternative.* For a closed Seifert fibred `M` over a hyperbolic orbifold with Euler
  number `0`, `π₁M` contains the `ℤ²` generated by the fibre and a lift of an infinite-order
  element of the base group, while `M` may contain no incompressible torus (over `S²(3, 6, 6)`).
- *Products.* For `M = S̄ × [0, 1]`, `Σ = M` is one `I`-bundle and the vertical annuli are
  essential embedded annuli.
- *Hatcher's lemma.* The trefoil exterior is atoroidal, contains the cabling annulus, which is
  essential, and is Seifert fibred.

*Needs:* GeometricTopology §§8.1, 8.3, 8.3.1, 8.4.

### Examples

The translations by `ℤ[i]` (elementary, bounded parabolic); quasi-Fuchsian groups (geometrically
finite, `Λ` a quasicircle); fibre groups of fibred manifolds (`Λ = Ĉ`, simply degenerate ends);
`T² × ℝ` (torus-ended); the trefoil exterior (atoroidal with an essential annulus).

### Dependencies

§0.1 needs CoarseGeometryOfGroupsDictionary §§5.1, 5.2, 5.4 and KleinianGroups §§0.4, 1.1;
§§0.2 and 0.3 need §0.1; §0.4 needs §0.1 and TeichmullerGeometry §7.4; §0.5 needs §§0.1, 0.2 and GeometricTopology §7.3; §0.6 needs
§§0.1, 0.5; §0.7 needs GeometricTopology §§1.1, 8.5.1; §0.8 needs GeometricTopology §§8.1, 8.3,
8.3.1, 8.4.

## Layer 1: Teichmüller spaces of finite-type surfaces and 2-orbifolds

### 1.1 Teichmüller spaces of finite-type surfaces

For a finite-type surface `S` of genus `g` with `n` punctures, define `Teich(S)` as marked complete
hyperbolic metrics of finite area on `S` up to isotopy. By the uniformization of punctured Riemann
surfaces (ComplexCurveModuli §0.4) these are the marked Riemann surfaces of finite type, each
puncture a cusp, so `Teich(S)` is the Teichmüller space `T(g, n)` of
MappingClassGroupsAndCanonicalRepresentations §2.3: a contractible complex manifold of dimension
`3g − 3 + n` on which the pure mapping class group acts properly discontinuously, identified with
`ℝ_{>0}^{3g−3+n} × ℝ^{3g−3+n}` by the Fenchel–Nielsen coordinates of a decomposition into
`2g − 2 + n` pairs of pants whose cuffs include no puncture (TeichmullerGeometry §§7.1–7.3 for
closed surfaces). Prove what this roadmap adds: the mapping class group `Mod(S)` of isotopy classes
of orientation-preserving homeomorphisms, which may permute the punctures and contains the pure
mapping class group with finite index, acts properly discontinuously; and for a finite filling
family of curves the marked length map is proper.

**Checks.**
- *Thrice-punctured sphere.* `g = 0, n = 3`: `3g − 3 + n = 0`, and `Teich(S)` is a point, the
  unique complete finite-area hyperbolic structure on the thrice-punctured sphere.
- *Once-punctured torus.* `g = 1, n = 1`: `Teich(S)` is the upper half-plane, with `Mod(S) = SL(2, ℤ)`
  acting by Möbius transformations.
- *Nonnegative Euler characteristic is excluded.* The torus, the annulus and the once-punctured
  plane carry no complete finite-area hyperbolic metric; Convention 6 requires `χ(S) < 0`.

*Needs:* ComplexCurveModuli §0.4; MappingClassGroupsAndCanonicalRepresentations §2.3;
TeichmullerGeometry §§3.3, 7.1–7.3.

### 1.2 Quadratic differentials, extremal maps and the Teichmüller metric

For a finite-type Riemann surface `X`, let `Q(X)` be the space of holomorphic quadratic differentials
`q` with `‖q‖ = ∫_X |q| < ∞`, which are those with at most simple poles at the punctures; it has
complex dimension `3g − 3 + n`. Let `M(X)` be the space of Beltrami differentials, `L^∞` sections
`μ` of `K̄ ⊗ K⁻¹`. Prove: the tangent space `T_X Teich(S)` is `M(X)/Q(X)^⊥` for the pairing
`⟨μ, q⟩ = ∫_X μ q`; the *Teichmüller norm* `‖[μ]‖_T = sup {|⟨μ, q⟩| : ‖q‖ = 1}` is the
infinitesimal form of the Teichmüller metric `d_T(X, Y) = ½ inf log K(f)` over quasiconformal maps
in the marked class (TeichmullerGeometry §7.4 for quasiconformal maps), so `d_T` is the path metric
of this Finsler norm, and the cotangent space at `X` is `Q(X)` with the `L¹` norm (McMullen,
*Iteration on Teichmüller space*, §2.1, p. 428; Gardiner, *Teichmüller theory and quadratic
differentials*). Prove Teichmüller's existence and uniqueness
theorem for finite-type surfaces, by the route of TeichmullerGeometry §7.5 (Hamilton–Krushkal and
Reich–Strebel inequalities for integrable `q`), and deduce: `d_T` is a complete metric inducing the
topology of §1.1, `Mod(S)` acts by isometries, Teichmüller geodesics exist and are unique, and
Wolpert's inequality `ℓ_γ(Y) ≤ e^{2 d_T(X, Y)} ℓ_γ(X)` holds for every curve `γ`. Prove that the
complex manifold `Teich(S)` of MappingClassGroupsAndCanonicalRepresentations §2.3 has cotangent
space `Q(X)` at `X` (TeichmullerGeometry §§2.1–2.4 for closed surfaces), and that
orientation-reversing homeomorphisms act on it antiholomorphically, through `X ↦ X̄`.

**Checks.**
- *Once-punctured torus.* `Q(X)` is one-dimensional, spanned by `dz²` on `ℂ/Λ`, which has a pole
  of order zero at the puncture; `d_T` on the upper half-plane is the hyperbolic metric of
  curvature `−4`.
- *Integrability.* `dz²/z²` near a puncture `z = 0` has `∫ |dz|²/|z|² = ∞`; double poles are
  excluded, which is why `dim Q(X) = 3g − 3 + n` rather than `3g − 3 + 2n`.
- *Wolpert's inequality is sharp in the exponent.* `d_T` is half the logarithm of the dilatation,
  and a `K`-quasiconformal stretch of an annulus multiplies the length of its core in the
  hyperbolic metric by at most `K`; with `K = e^{2d}` this is the stated bound.

*Needs:* §1.1; MappingClassGroupsAndCanonicalRepresentations §2.3; TeichmullerGeometry §§2.1–2.4,
7.4, 7.5.

### 1.3 Moduli space and Mumford's compactness criterion

The collar lemma for complete finite-area hyperbolic surfaces is ComplexCurveModuli §6.2: a simple
closed geodesic of length `ℓ` has an embedded collar of width `arcsinh(1/sinh(ℓ/2))`, disjoint
simple closed geodesics have disjoint collars, and cusps have disjoint embedded horoball
neighbourhoods. Prove **Mumford's compactness criterion**: for `ε > 0`, the set of
`X ∈ Teich(S)` whose shortest closed geodesic has length at least `ε` is `Mod(S)`-cocompact, so its
image in the moduli space `Teich(S)/Mod(S)` is compact. Route: a pants decomposition of length at
most a Bers constant (Buser, *Geometry and spectra of compact Riemann surfaces*, Chapter 5), the collar
lemma, and §1.1's Fenchel–Nielsen coordinates with twists reduced modulo the Dehn twists.

**Checks.**
- *Pinching.* Along a path that shrinks one cuff length to `0`, the systole tends to `0` and the
  image in moduli space leaves every compact set.
- *Twisting stays in a compact set of moduli space.* Dehn twists along a curve move `X` to infinity
  in `Teich(S)` while fixing its image in moduli space.

*Needs:* §1.1; ComplexCurveModuli §6.2; TeichmullerGeometry §§3.3, 7.1.

### 1.4 Teichmüller spaces of 2-orbifolds

A *finite-type hyperbolic 2-orbifold* `O` is a 2-orbifold with finitely many cone points, corner
reflectors, mirror boundary circles and arcs and punctures, with negative Euler characteristic.
Prove that `O` is good and has a finite regular orbifold cover by a finite-type surface `S`, with
deck group `G` acting on `S` by homeomorphisms, possibly orientation reversing (for closed `O`,
Thurston's notes, Theorem 13.3.6; in general from a Fuchsian or extended Fuchsian group
uniformizing `O`, by Selberg's lemma, Convention 4). Define
`Teich(O) = Teich(S)^G`, the fixed locus of `G` (orientation-reversing elements acting
antiholomorphically, §1.1). Prove: `Teich(O)` is independent of the choice of `S` up to canonical
homeomorphism; it is a closed, contractible, real-analytic submanifold of `Teich(S)` (a complex
submanifold when `G` preserves orientation), of the dimension of TeichmullerGeometry §8.4 for
closed `S`; it is the space of marked hyperbolic structures on `O`; and the restriction of `d_T` to
`Teich(O)` is the intrinsic Teichmüller metric of `O`, because the extremal map between two
`G`-invariant points is `G`-equivariant by uniqueness (§1.2). The cotangent space of `Teich(O)` at
`X` is the space `Q(X)^G` of `G`-invariant integrable quadratic differentials, with the `L¹` norm.

**Checks.**
- *Right-angled pentagons.* The disc with five corner reflectors of angle `π/2` has Euler
  characteristic `1 − 5/4 = −1/4 < 0`; its Teichmüller space is the space of right-angled
  hyperbolic pentagons, of real dimension two.
- *The square is Euclidean.* The disc with four corner reflectors of angle `π/2` has Euler
  characteristic `0` and no hyperbolic structure; it is excluded.
- *Triangle orbifolds are rigid.* `S²(2, 3, 7)` has `Teich` a point: a hyperbolic triangle is
  determined by its angles.

*Needs:* §§1.1, 1.2; TeichmullerGeometry §8.4; BallQuotientsAndComplexHyperbolicLattices §6.3.

### Dependencies

§1.1 needs ComplexCurveModuli §0.4, MappingClassGroupsAndCanonicalRepresentations §2.3 and
TeichmullerGeometry §§3.3, 7.1–7.3; §1.2 needs §1.1,
MappingClassGroupsAndCanonicalRepresentations §2.3 and TeichmullerGeometry §§2.1–2.4, 7.4, 7.5;
§1.3 needs §1.1, ComplexCurveModuli §6.2 and TeichmullerGeometry §§3.3, 7.1; §1.4 needs §§1.1,
1.2, TeichmullerGeometry §8.4 and BallQuotientsAndComplexHyperbolicLattices §6.3.

## Layer 2: measured laminations and the classification of surface homeomorphisms

### 2.1 Measured laminations on finite-type surfaces

Extend TeichmullerGeometry §8.1 (closed surfaces) to finite-type `S`: compactly supported measured
geodesic laminations `ML(S)`, with the weak topology of transverse measures; the intersection
pairing `i : ML(S) × ML(S) → [0, ∞)`, continuous, symmetric, homogeneous in each variable and
extending the geometric intersection number of curves; density of weighted simple closed curves;
the length `ℓ : Teich(S) × ML(S) → [0, ∞)`, continuous and homogeneous of degree one in the second
variable, positive on `ML(S) ∖ 0`. Prove that `ML(S)` is homeomorphic to `ℝ^{6g−6+2n}` and
`PML(S) = (ML(S) ∖ 0)/ℝ_{>0}` to the sphere `S^{6g−7+2n}`, by train-track or Dehn–Thurston
coordinates relative to a pants decomposition (Fathi–Laudenbach–Poénaru, *Travaux de Thurston
sur les surfaces*; Penner–Harer, *Combinatorics of train tracks*), and that every measured
lamination is a finite union of minimal sublaminations.

**Checks.**
- *Four-punctured sphere.* `ML(S) ≅ ℝ²/{±1}`, a plane, and `PML(S)` is a circle, the points of
  rational slope being the simple closed curves.
- *Thrice-punctured sphere.* `ML(S) = {0}`: every simple closed curve on it is peripheral.
- *Compact support.* A geodesic spiralling into a cusp is not compactly supported and carries no
  transverse measure of the kind counted; lengths of such leaves are infinite.

*Needs:* §1.1; TeichmullerGeometry §8.1.

### 2.2 Thurston's compactification

Prove **Thurston's compactification theorem** (Thurston, *Hyperbolic structures on 3-manifolds II*,
eprint math/9801045, Theorem 2.2; Fathi–Laudenbach–Poénaru): `Teich(S) ∪ PML(S)` has a natural
topology homeomorphic to a closed ball of dimension `6g − 6 + 2n` with boundary sphere `PML(S)`, on
which `Mod(S)` acts continuously; a sequence `X_i ∈ Teich(S)` converges to `[μ] ∈ PML(S)` exactly
when there are `μ_i ∈ ML(S)`, tending to infinity and converging projectively to `μ`, with
`ℓ_{X_i}(ν)/i(μ_i, ν) → 1` for every `ν` with `i(ν, μ) ≠ 0` and with
`sup_i ℓ_{X_i}(μ_i) < ∞`. Both conditions are required of the chosen witnesses.
For `3g − 3 + n > 0`, a route is the embedding `X ↦ [ℓ_X(γ)]_γ` of `Teich(S)` in the
projective space of functions on simple closed curves and its closure, following
Fathi–Laudenbach–Poénaru. For the thrice-punctured sphere, `Teich(S)` is a point and `PML(S)`
is empty, so the compactification is that point.

**Checks.**
- *Dehn twists.* For the Dehn twist `τ_γ` and any `X`, `τ_γⁿ(X) → [γ]` as `n → ±∞`. The weighted
  copies `c_n γ` with `c_n → ∞` do not witness this: `ℓ_{τ_γⁿ X}(c_n γ) = c_n ℓ_X(γ) → ∞`. The
  witnesses are a constant multiple `μ_n = c τ_γⁿ(β)` of the twisted images of a curve `β` crossing
  `γ`, with `τ_γⁿ` acting on curves as on `X`: they tend to infinity and to `[γ]` projectively, and
  `ℓ_{τ_γⁿ X}(μ_n) = c ℓ_X(β)` is constant (Thurston, after Theorem 2.2).
- *Dimension.* For the once-punctured torus the compactification is the closed disc, the upper
  half-plane with its circle at infinity, and `PML` is `ℝ ∪ {∞}`, slopes.

*Needs:* §§1.1, 2.1.

### 2.3 Binding pairs

A pair `(μ, ν)` of measured laminations is *binding* when `i(λ, μ) + i(λ, ν) > 0` for every
`λ ∈ ML(S) ∖ 0`. Prove Thurston's characterization (*Hyperbolic structures on 3-manifolds II*,
Proposition 2.3), for `3g − 3 + n > 0`: `(μ, ν)` binds exactly when they have no common leaf and
each complementary region
of `μ ∪ ν` is a compact polygon, a polygon with one ideal vertex tending to a cusp, or a punctured
polygon around a cusp. On the thrice-punctured sphere, `ML(S) = {0}` and `(0, 0)` binds
vacuously. Prove **binding confinement** (Proposition 2.4): for a binding pair and
`C > 0`, `{X ∈ Teich(S) : ℓ_X(μ) ≤ C, ℓ_X(ν) ≤ C}` is compact. Route: Thurston's, from §2.2.

**Checks.**
- *Filling pairs of curves.* Two simple closed curves `α, β` that fill `S` (complementary regions
  discs or once-punctured discs) bind.
- *Disjoint curves never bind.* `α` and `β` disjoint leave the curve `α` with `i(α, α) + i(α, β) = 0`.

*Needs:* §§2.1, 2.2.

### 2.4 The Nielsen–Thurston classification

Prove **the classification of surface homeomorphisms** (Thurston, *Hyperbolic structures on
3-manifolds II*, Theorem 2.5; Fathi–Laudenbach–Poénaru): every homeomorphism of a finite-type `S` is
isotopic to one that is periodic, or reducible (preserving a finite family of disjoint essential
simple closed curves), or *pseudo-Anosov*: neither, preserving a unique pair of projective classes
`[μ_s], [μ_u] ∈ PML(S)`, which bind, with `φ(μ_u) = λ μ_u` and `φ(μ_s) = λ⁻¹ μ_s` for some
`λ > 1`, and `φⁿ(X) → [μ_u]`, `φ⁻ⁿ(X) → [μ_s]` as `n → ∞` for every `X ∈ Teich(S)`, for the action
of Convention 7 (Thurston's mapping classes act by `ℓ_{φX}(γ) = ℓ_X(φ(γ))`, which exchanges the two
limits in his statement). Route: Brouwer's
fixed point theorem for the action on the ball of §2.2 and the analysis of a fixed point on the
boundary (Fathi–Laudenbach–Poénaru), or Bers' extremal-problem proof via §1.2 (Bers, *An extremal
problem for quasiconformal mappings and a theorem by Thurston*, Acta Math. 141 (1978)).

**Checks.**
- *Torus monodromy.* For the once-punctured torus, the class of `(2 1; 1 1) ∈ SL(2, ℤ)` is
  pseudo-Anosov, with `λ = (3 + √5)/2` and `[μ_s], [μ_u]` the irrational slopes of its eigenlines,
  `μ_u` on that of `λ`. For a curve `β`, `A⁻ⁿβ/λⁿ` tends to `(i(β, μ_u)/i(μ_s, μ_u)) μ_s`, so
  `ℓ_{AⁿX}(β) = ℓ_X(A⁻ⁿβ)` grows like `λⁿ i(μ_u, β)` and `AⁿX → [μ_u]`; with the opposite action
  the limit would be `[μ_s]`.
- *Dehn twists are reducible.* `τ_γ` preserves `γ`; it is neither periodic nor pseudo-Anosov.
- *The pair binds.* If `[μ_s], [μ_u]` did not bind, some `λ'` with zero intersection with both would
  have `φⁿ(λ')` of bounded intersection with a filling family, so `φ` would preserve a finite set of
  curves and be reducible.

*Needs:* §§1.2, 2.2, 2.3.

### 2.5 Mapping tori

For an orientation-preserving homeomorphism `φ` of a compact orientable surface `S̄` with
`χ(S̄) < 0`, the mapping torus `M_φ` is Tau Ceti's `TauCeti.MappingTorus φ`, the quotient of
`S̄ × ℝ` by `(x, t) ~ (φ(x), t + 1)`. Prove Thurston's description of non-pseudo-Anosov mapping tori
(*Hyperbolic structures on 3-manifolds II*, Proposition 2.6): `φ` is isotopic to a periodic
homeomorphism exactly when `M_φ` is Seifert fibred (its interior carries a complete finite-volume
`ℍ² × ℝ` structure), the direction from periodic to Seifert fibred being GraphManifolds §3.4
applied to the periodic representative; `φ` is isotopic to a reducible homeomorphism exactly when `M_φ`
contains an embedded incompressible torus not isotopic into `∂M_φ`. Deduce that `M_φ` is
irreducible, Haken, with boundary a union of tori, and is atoroidal and not Seifert fibred exactly
when `φ` is pseudo-Anosov. For the Seifert direction use GeometricTopology §8.4 in place of the
transversely hyperbolic foliations cited by Thurston: a Seifert fibration of `M_φ` makes the fibre
horizontal, so `φ` is isotopic to a deck transformation of a branched covering of the base
orbifold.

**Checks.**
- *Periodic monodromy.* For `φ` of finite order `m`, `M_φ` is Seifert fibred over `S̄/⟨φ⟩` with
  regular fibre of length `m` times the base circle, and it is atoroidal when `S̄/⟨φ⟩` is a sphere
  with three cone points: atoroidal and Seifert, excluded from the hyperbolic case.
- *Reducing curve.* If `φ` permutes a reducing family and `γ, φ(γ), …, φ^{k−1}(γ)` is an orbit,
  the orbit sweeps out in `M_φ` a torus when `φᵏ` preserves the orientation of `γ` and a Klein
  bottle when it reverses it; in the second case the boundary of a regular neighbourhood of the
  Klein bottle is the torus. Either torus is incompressible and not isotopic into `∂M_φ`.

*Needs:* §2.4; GraphManifolds §3.4; GeometricTopology §§8.3, 8.4; Tau Ceti `TauCeti.MappingTorus`.

### Dependencies

Layer 1; TeichmullerGeometry §8.1; GraphManifolds §3.4; GeometricTopology §§8.3, 8.4.

## Layer 3: real trees and the Morgan–Shalen compactification

### 3.1 Real trees and length functions

On real trees (Convention 9, from FreeGroupsAndLimitGroups §9.2 with `Λ = ℝ`), prove: every isometry
`g` is elliptic (fixes a point) or hyperbolic (has an invariant axis on which it translates by
`ℓ_T(g) > 0`), since an isometry of a real tree whose square fixes a point fixes the midpoint of
that point and its image; `ℓ_T(g) = 0` exactly when `g` is elliptic; a group acting with every
element elliptic and finitely generated has a global fixed point (Serre's lemma for real trees); a
nontrivial action of a finitely generated group has a unique minimal invariant subtree, the union of
the axes. An action is *abelian* when `ℓ_T = |φ|` for a homomorphism `φ : G → ℝ`, and *irreducible*
when it is neither trivial nor abelian nor fixes an end. Prove the theorems of Culler–Morgan (*Group
actions on R-trees*, Proc. London Math. Soc. (3) 55 (1987), Theorems 3.7 and 4.5): two minimal
irreducible actions of a group with the same length function are equivariantly isometric; and for a
finitely generated `G`, the space of projective classes of length functions of nontrivial actions on
real trees is compact in the projective space `P([0, ∞)^G)`.

**Checks.**
- *Lines.* `ℤ` acting on `ℝ` by translation by `1` has `ℓ(n) = |n|`; this action is abelian, and
  `ℤ` acting on the real tree obtained by attaching a ray at every integer has the same length
  function with a larger tree: minimality is needed for uniqueness.
- *Irreducibility is needed.* `BS(1, 2) = ⟨a, t | tat⁻¹ = a²⟩` acts minimally on its Bass–Serre
  tree, fixing an end, with length function `|φ|` for `φ(t) = 1, φ(a) = 0`; that is also the length
  function of its action on `ℝ` through `φ`, and the two trees are not isometric.
- *The zero function.* A trivial action has `ℓ_T = 0`, which has no projective class; the
  compactness statement is about nontrivial actions.
- *Simplicial trees.* For a Bass–Serre tree with unit edge lengths, `ℓ_T(g)` is the combinatorial
  translation length, an integer (FreeGroupsAndLimitGroups §9.2 identifies `ℤ`-trees with simplicial
  trees).

*Needs:* FreeGroupsAndLimitGroups §§9.2, 9.3.

### 3.2 Small actions and the Bestvina–Feighn splitting theorem

An action on a real tree is *stable* when every nondegenerate arc contains a nondegenerate subarc
all of whose nondegenerate subarcs have the same stabilizer. Prove that an action whose arc
stabilizers satisfy the ascending chain condition is stable, so an action with abelian arc
stabilizers of a group all of whose abelian subgroups are finitely generated is stable (the union
of an ascending chain of arc stabilizers is abelian, hence finitely generated and equal to one of
them).
Prove the **Bestvina–Feighn splitting theorem**
(Bestvina–Feighn, *Stable actions of groups on real trees*, Invent. Math. 121 (1995), Theorem 9.5;
Rips): if a finitely presented group `G` has a nontrivial stable action on a real tree `T`, then
either `G`
splits, as an amalgamated product or HNN extension, over a subgroup that is an extension of a
subgroup fixing a nondegenerate arc by a cyclic group, or `T` is a line and `G` splits over an
extension of the kernel of the action by a finitely generated free abelian group. Prove the
relative form: finitely many finitely generated subgroups of `G` that fix points of
`T` can be taken elliptic in the splitting. Route: the Rips machine on a band complex resolving the
action (Bestvina–Feighn's moves and the decomposition into simplicial, surface, toral and thin
components); for the relative form, build the resolving band complex from a presentation of `G`
relative to the given subgroups, each attached as a vertex space mapped to a point it fixes in `T`,
so that every band move keeps the subgroups in vertex spaces and the resulting splitting has them
elliptic. Bestvina–Feighn state only the absolute form; relative splitting theorems for actions of
finitely generated groups on real trees are treated by Guirardel, *Actions of finitely generated
groups on R-trees*, Ann. Inst. Fourier 58 (2008).

**Checks.**
- *Simplicial actions.* A minimal action on a simplicial tree without inversions is stable and
  gives the splitting of Bass–Serre theory directly, with the edge stabilizer as amalgamating
  subgroup and cyclic extension trivial.
- *The line case is needed.* `ℤ³` acting freely on `ℝ` through an injective homomorphism
  `ℤ³ → ℝ` is a stable action with trivial arc stabilizers, but `ℤ³` splits over no cyclic or
  trivial subgroup; it falls under the second alternative, `T` a line and the splitting over `ℤ²`,
  an extension of the trivial kernel by a free abelian group.
- *Free actions of surface groups.* A closed surface group acting freely on the dual tree of a
  minimal filling lamination splits over `ℤ` along any simple closed curve, consistently with the
  first alternative.

*Needs:* §3.1; FreeGroupsAndLimitGroups §§9.2, 9.3, 4.6.

### 3.3 The Morgan–Shalen compactification

For a finitely generated group `G` and a sequence `ρ_n ∈ RepSpace G` of representations without
global fixed point in `ℍ³ ∪ Ĉ`, let `ε_n = 1 / inf_{x ∈ ℍ³} max_{s ∈ F} d(x, ρ_n(s) x)` for a finite
generating set `F`. Prove (Morgan–Shalen, *Valuations, trees, and degenerations of hyperbolic
structures I*, Ann. of Math. 120 (1984), with Bestvina, *Degenerations of the hyperbolic space*,
Duke Math. J. 56 (1988), and Paulin, *Topologie de Gromov équivariante, structures hyperboliques et
arbres réels*, Invent. Math. 94 (1988)): if `ε_n → 0`, a subsequence of the rescaled spaces
`(ℍ³, ε_n d)` with the actions `ρ_n` and minimizing base points converges in Paulin's equivariant
Gromov–Hausdorff topology to a nontrivial action of `G` on a real tree `T`, with `ε_n ℓ_{ρ_n} → ℓ_T`
pointwise. Construct the *Morgan–Shalen compactification* of the `PSL(2, ℂ)` character variety
`X(G)` of SurfaceGroupCharacterVarieties §7.1 by the graph construction of He–Wentworth–Zhang,
*ℤ/2 harmonic 1-forms, ℝ-trees, and the Morgan–Shalen compactification*, §2.2, using squared
traces for `PSL(2, ℂ)`. Let `X(G)⁺` be its one-point compactification and `t_g(ρ) = tr(ρ̃(g))²`, independent of the choice of lift `ρ̃(g)` to
`SL(2, ℂ)`. Take the closure of the graph
`[ρ] ↦ ([ρ], [g ↦ log(2 + |t_g(ρ)|)])` in `X(G)⁺ × P([0, ∞)^G)`.
Prove that this is compact, contains `X(G)` with its original topology, and has boundary
consisting of projective nonzero limiting tree length functions. The logarithmic coordinates
are everywhere nonzero, including at the trivial character; their rescaled limits agree with
those of translation lengths. The map `[ρ] ↦ [ℓ_ρ]` is continuous only on the locus
`ℓ_ρ ≠ 0` and is not used to embed `X(G)`. Prove that if every `ρ_n` is discrete and faithful, the
limit action is small: an element fixing a nondegenerate arc of `T` moves points of the rescaled ℍ³ far less than
the arc length, and two such elements generate, for large `n`, a group lying in a Margulis region,
hence virtually abelian (the Margulis lemma, GeometricTopology §7.3); for
torsion-free `G` arc stabilizers are abelian.

**Checks.**
- *Bounded sequences.* If `ε_n` stays bounded below, the representations are bounded up to
  conjugacy and a subsequence converges in `RepSpace G` modulo conjugation; there is no tree.
- *Schottky degeneration.* For a free group `F₂ = ⟨a, b⟩` with `ρ_n(a), ρ_n(b)` loxodromic of
  translation length `n` along two fixed axes with four distinct endpoints, independent of `n`, the
  rescaled limit is the Cayley tree of `F₂` with edge length `1`, a free simplicial action. Axes at
  bounded distance are not enough: axes crossing at the angle `e^{−n/4}` stay within distance `1`
  of each other along a segment of length about `n/2`, so the two limit axes share a segment of
  length about `1/2`.
- *Parabolic elements.* If `ρ_n(g)` is parabolic for every `n`, then `ℓ_{ρ_n}(g) = 0` and `g` is
  elliptic on `T`.
- *Zero and proportional lengths.* The trivial representation has `ℓ_ρ = 0` but logarithmic
  coordinates `log 6`. For `G = ℤ`, loxodromic generators of lengths `1` and `2` have the same
  projective length function `[n ↦ |n|]`; the graph retains their distinct characters.

*Needs:* §3.1; SurfaceGroupCharacterVarieties §7.1; GeometricTopology §7.3.

### 3.4 Divergent sequences in AH

Let `G` be finitely generated and not virtually abelian. Prove: a sequence `[ρ_n]` in `AH(G)` has a
convergent subsequence exactly when `limsup ε_n > 0` for `ε_n` of §3.3; the limit is discrete and
faithful by the Jørgensen–Chuckrow theorem (§0.3).
Otherwise a subsequence determines a nontrivial small action of `G` on a real tree, with
`ε_n ℓ_{ρ_n} → ℓ_T`, minimal on its minimal subtree, on which every element `g` with `ρ_n(g)`
parabolic for all `n` is elliptic. For torsion-free `G`, the arc stabilizers of `T` are abelian,
hence trivial, infinite cyclic, or isomorphic to `ℤ²` (the abelian subgroups of a torsion-free
Kleinian group, §0.1).

**Checks.**
- *Surface groups.* For `G = π₁S` and Fuchsian representations `ρ_n` uniformizing `X_n` with
  `X_n → [μ]` in Thurston's compactification (§2.2), the rescaled limits have length function
  proportional to `i(μ, ·)`, a small action with cyclic arc stabilizers.
- *Virtually abelian groups are excluded.* For `G = ℤ`, loxodromic `ρ_n(1)` with a common axis and
  translation length `1/n` are discrete and faithful, `ε_n = n` is bounded below, and the limit in
  `RepSpace ℤ` is the trivial representation, not faithful; the hypothesis is what makes the limit
  discrete and faithful.

*Needs:* §§0.1, 0.3, 2.2, 3.3.

### Dependencies

Layer 2; §§0.1, 0.3; FreeGroupsAndLimitGroups §§4.6, 9.2, 9.3; SurfaceGroupCharacterVarieties
§7.1; GeometricTopology §7.3.

## Layer 4: dual trees and Skora's theorem

### 4.1 The dual tree of a measured lamination

For `μ ∈ ML(S) ∖ 0`, construct the dual real tree `T_μ`: lift `μ` to the universal cover `ℍ²`,
replace each atomic leaf of weight `w` by a foliated strip of transverse width `w`, and take the
metric leaf space for the transverse measure, identifying points at zero transverse distance
and collapsing complementary regions to points. Thus each atomic leaf contributes a whole
interval of length `w`. Prove that `π₁S` acts on `T_μ` minimally and with small arc stabilizers
(cyclic, generated by elements represented by closed leaves), that peripheral elements are
elliptic, and that `ℓ_{T_μ}(γ) = i(μ, γ)` for every `γ ∈ π₁S`. Prove that `μ ↦ ℓ_{T_μ}` is a
homeomorphism of `ML(S)` onto its image in `[0, ∞)^{π₁S}`, by §2.1 (intersection numbers with
simple closed curves determine `μ`).

**Checks.**
- *A simple closed curve.* For `μ = γ`, `T_μ` is the Bass–Serre tree of the splitting of `π₁S` dual
  to `γ`, with unit edge length.
- *Peripheral elements.* A loop around a puncture is disjoint from the compactly supported `μ`, so
  `i(μ, ·) = 0` on it and it fixes a point of `T_μ`.

*Needs:* §§2.1, 3.1.

### 4.2 Skora's theorem

Prove **Skora's theorem** (Skora, *Splittings of surfaces*, J. Amer. Math. Soc. 9 (1996)): for a
finite-type surface `S`, every nontrivial minimal small action of `π₁S` on a real tree in which
every peripheral element is elliptic is equivariantly isometric to `T_μ` for a unique
`μ ∈ ML(S) ∖ 0`.
Route: Skora's proof of his Theorem 3.2. The Morgan–Otal resolution (his Theorem 2.3) gives an
action of `π₁S` on the dual tree `R` of a measured compact geodesic lamination and an equivariant
morphism `R → T` that does not fold at edge points, built from a transverse equivariant map
`ℍ² → T` carried by a train track (Hatcher); the no-folding Proposition 3.1 shows that a morphism
folding at a vertex point forces an arc stabilizer of `T` containing a free group of rank two, so
for small `T` the morphism is an isometry onto a subtree, which is all of `T` by minimality.

**Checks.**
- *Smallness is needed.* `π₁S` for closed `S` of genus two maps onto `F₂`, and the action through
  this map on the Cayley tree of `F₂` has arc stabilizers containing the kernel, a free group of
  infinite rank; it is not dual to a lamination.
- *Peripheral ellipticity is needed.* For the thrice-punctured sphere, `π₁S = F₂` acts freely on its
  Cayley tree, but `ML(S) = {0}`; the peripheral elements `a, b, ab` are hyperbolic there.

*Needs:* §§3.1, 4.1.

### 4.3 Length functions of quasi-Fuchsian groups on laminations

Let `ρ : π₁S → PSL(2, ℂ)` be quasi-Fuchsian (§0.1) with
peripheral elements parabolic. Prove: every `λ ∈ ML(S)` is realized by a pleated surface in
`ℍ³/ρ(π₁S)` (§0.5), and the translation-length function `ℓ_ρ` on
simple closed curves extends to a continuous function `ℓ_ρ : ML(S) → (0, ∞)` on `ML(S) ∖ 0`,
homogeneous of degree one, given by the length of the realization; `ℓ_ρ(λ)` is continuous in
`(ρ, λ)`. Prove **Otal's convergence lemma**: if `ρ_n` are quasi-Fuchsian as above, `ε_n → 0` and
`ε_n ℓ_{ρ_n}(γ) → i(μ, γ)` for every simple closed curve `γ`, then `ε_n ℓ_{ρ_n} → i(μ, ·)` uniformly
on compact subsets of `ML(S)`. Route: Otal, *The hyperbolization theorem for fibered 3-manifolds*
(SMF/AMS Texts and Monographs 7, 2001), via train tracks: on the weights of a fixed maximal train
track, `ℓ_ρ` is subadditive up to an error proportional to the total weight (lengths of pleated
surfaces carried by the track), which gives uniform equicontinuity of `ε_n ℓ_{ρ_n}` on compact sets.
The extension to all discrete faithful `ρ`, with value `0` on unrealized laminations, is Brock's
theorem (*Continuity of Thurston's length function*, Geom. Funct. Anal. 10 (2000)); it is not needed
here.

**Checks.**
- *Fuchsian groups.* For `ρ` Fuchsian uniformizing `X`, `ℓ_ρ = ℓ_X` on `ML(S)`.
- *Quasi-isometric comparison.* If `ρ'` and `ρ` are conjugate by an equivariant
  `(A, B)`-quasi-isometry of `ℍ³`, then `ℓ_{ρ'}(γ) ≤ A ℓ_ρ(γ)` for every curve, translation length
  being the stable length `lim d(x, gⁿx)/n`; by continuity and density of weighted curves (§2.1) the
  same bound holds on `ML(S)`.

*Needs:* §§0.1, 0.5, 2.1, 4.1.

### Dependencies

Layers 2–3; §§0.1, 0.5.

## Layer 5: deformation spaces, combination and the skinning map

### 5.1 Deformation spaces of pared manifolds

For a pared manifold `(M, P)` with `π₁M` not virtually abelian, let `AH(M, P) ⊆ AH(π₁M)` be the set
of classes `[ρ]` with `ρ(π₁ P_j)` parabolic for every component `P_j` of `P`. Prove that `AH(M, P)`
is closed in `AH(π₁M)` (a limit of parabolic elements is parabolic or the identity, and the limit is
faithful by §0.3). Let `GF(M, P) ⊆ AH(M, P)` be the set of
`[ρ]` with `ρ(π₁M)` geometrically finite, whose maximal parabolic subgroups are exactly the
conjugates of the `ρ(π₁ P_j)`, such that the Kleinian manifold minus open cusp neighbourhoods is
homeomorphic to `M` by an orientation-preserving homeomorphism inducing `ρ` and carrying the cusp
tori and annuli to `P`; here `M` carries a fixed orientation and the Kleinian manifold the one
induced from `ℍ³` (McMullen, *Iteration on Teichmüller space*, §3.1, marks by an
orientation-preserving homotopy equivalence of pairs `(M, ∂₀M) → (N, ∂N)`).
The *conformal boundary* `∂_c ρ = Ω(ρ(π₁M))/ρ(π₁M)` is then a finite-type Riemann surface marked by
`∂₀M` (§0.2, Marden's theorem and Ahlfors finiteness).
Define the analogous spaces for a 3-orbifold `O` whose orbifold fundamental group is realized by
extended Kleinian groups, with mirrors totally geodesic, the orientation condition being imposed
on orientable finite manifold covers of `O` and their orientation-preserving deck transformations.

**Checks.**
- *Closed manifolds.* For closed hyperbolic `M` with holonomy `ρ`, `GF(M, ∅)` is the single point
  `[ρ]` and `AH(M, ∅) = {[ρ], [ρ̄]}` by Mostow rigidity (GeometricTopology §7.2): the complex
  conjugate `ρ̄` is discrete and faithful but not conjugate to `ρ` in `PSL(2, ℂ)`, since `ρ(π₁M)`,
  a lattice, has an element whose squared trace is not real, and conjugation preserves squared
  traces while complex conjugation conjugates them.
- *Accidental parabolics are excluded.* A representation of a genus-two handlebody group sending a
  nonperipheral curve on the boundary to a parabolic lies in `AH(M, ∅)` but not in `GF(M, ∅)`.
- *Orientation is part of the data.* For `ρ ∈ GF(M, P)` the complex conjugate `ρ̄` is
  geometrically finite, and conjugation supplies an orientation-reversing identification of the
  Kleinian manifolds; it lies in `GF(M̄, P)`. An orientation-preserving marking may also exist:
  for a real Fuchsian representation of `S × [0, 1]`, `ρ̄ = ρ`. Without the orientation condition
  `GF(M, P)` would have two components exchanged by conjugation whenever `M` has no orientation-reversing
  self-homotopy-equivalence.

*Needs:* §§0.1, 0.2, 0.3; GeometricTopology §7.2.

### 5.2 The Ahlfors–Bers–Marden–Sullivan parametrization

Prove the **Ahlfors–Bers–Marden–Sullivan theorem** in the form stated by Kent (*Skinning maps*,
eprint math/0612566, Theorem 4): for a pared manifold `(M, P)` with `∂₀M` incompressible and
`GF(M, P)` nonempty, quasiconformal conjugation induces a biholomorphic isomorphism
`GF(M, P) ≅ Teich(∂₀M)`, a structure corresponding to its marked conformal boundary. Route: the
space of `Γ`-invariant Beltrami differentials on `Ω(Γ)` and their quasiconformal deformations (§0.4;
invariant Beltrami differentials supported on `Λ(Γ)` are trivial, `Λ(Γ)` being null when `Λ(Γ) ≠ Ĉ`,
§0.1; when `∂₀M = ∅`, `Γ` has finite covolume and `GF(M, P)` and `Teich(∂₀M)` are single points by
Mostow–Prasad rigidity, GeometricTopology §7.3), holomorphic dependence on parameters and the
stability of geometrically finite groups (§0.4) for the complex structure and openness, Marden's
theorem (§0.2) for the identification of quotients. The map to `Teich(∂₀M)` is well defined and
injective by relative Waldhausen realization (GeometricTopology §8.3.1, item 2): a homotopy
equivalence between two Kleinian manifolds compatible with the markings and restricting to a
homeomorphism of the boundaries is homotopic relative to the boundary to a homeomorphism, so the
marking of `∂_c ρ` is determined by `[ρ]`, and two structures with conformally equivalent marked
boundaries are related by a homeomorphism conformal on the boundary; lifted to `ℍ³ ∪ Ω` and made
quasiconformal on `Ĉ`, its Beltrami differential vanishes, so it is Möbius. Surjectivity is the
measurable Riemann mapping theorem (TeichmullerGeometry §7.4): for a base point `Γ` and a
quasiconformal map from its conformal boundary to a target `X` in the marked class, lift the
Beltrami differential to `Ω(Γ)`, extend it by `0` on `Λ(Γ)`, and conjugate `Γ` by the normalized
solution of the Beltrami equation. Prove the same for the orbifolds of §5.1, with `Teich` of the
boundary 2-orbifolds of §1.4.

**Checks.**
- *Quasi-Fuchsian space.* For `M = S̄ × [0, 1]` and `P = ∂S̄ × [0, 1]`, `∂₀M = S ⊔ S̄` and the theorem
  is Bers' `QF(S) ≅ Teich(S) × Teich(S̄)` (§5.3).
- *Compressible boundary.* For a handlebody, Schottky space is the quotient of the Teichmüller space
  of the boundary by the group of mapping classes extending over the handlebody and homotopic to
  the identity there, an infinite group (twists along meridian discs); the incompressibility
  hypothesis excludes it.

*Needs:* §§0.1, 0.2, 0.4, 1.1, 1.4, 5.1; GeometricTopology §§7.3, 8.3.1; TeichmullerGeometry §7.4.

### 5.3 Quasi-Fuchsian groups of finite-type surfaces and Bers' inequality

Prove Bers' simultaneous uniformization for finite-type `S` (Kent, *Skinning maps*, Theorem 5, for
closed `S`): the space `QF(S)` of quasi-Fuchsian representations with peripheral elements parabolic
is `Teich(S) × Teich(S̄)`, written `(X, Y) ↦ qf(X, Y)`. Route: §5.2 for `M = S̄ × [0, 1]` and
`P = ∂S̄ × [0, 1]`, whose `GF(M, P)` is `QF(S)` by the last statement of this section and §0.1.
Prove **Bers' inequality** (Thurston, *Hyperbolic structures on 3-manifolds II*, Proposition 1.3,
after Bers): for every curve `γ`, `1/ℓ_{qf(X, Y)}(γ) ≥ ½ (1/ℓ_X(γ) + 1/ℓ_Y(γ))`, so
`ℓ_{qf(X, Y)}(γ) < 2 ℓ_X(γ)`, with equality in the first inequality for Fuchsian groups; extend
`ℓ_{qf(X, Y)}(μ) ≤ 2 ℓ_X(μ)` to `μ ∈ ML(S)` by §4.3. Prove that a finitely generated geometrically
finite Kleinian surface group `ρ(π₁S)`, with peripheral elements parabolic and no other parabolics,
whose Kleinian manifold is `S × [0, 1]`, is quasi-Fuchsian (§0.1).

**Checks.**
- *Fuchsian case.* For `Y = X̄` (the conjugate structure), `qf(X, X̄)` is Fuchsian and both
  boundary lengths equal the hyperbolic length; the first inequality is an equality.
- *Sharpness of 2.* Bending a Fuchsian group along a short geodesic with angle near `π` makes the
  ratio `ℓ/ℓ_X` approach `2` (Thurston's remark after Proposition 1.3).

*Needs:* §§0.1, 1.1, 4.3, 5.2.

### 5.4 Combination along quasi-Fuchsian subgroups

Klein's combination theorem, with a point of `Ω(Γ₁) ∩ Ω(Γ₂)` on the separating curve, does not cover
gluing along an incompressible surface, where the curve is the limit set of a quasi-Fuchsian
subgroup. Prove the **combination theorem along quasi-Fuchsian subgroups** (Maskit, *Kleinian
Groups*, Springer (1988), Theorems VII.C.2 and VII.E.5; Morgan's account): let `Γ₁, Γ₂` be
geometrically finite Kleinian groups with `H = Γ₁ ∩ Γ₂` quasi-Fuchsian with limit set the
quasicircle `C`, bounding discs `B₁, B₂` such that `B₂` is precisely invariant under `H` in `Γ₁` and
`B₁` is precisely invariant under `H` in `Γ₂`, and the pair is *proper*: some point of `B₁` lies in
no `Γ₁`-translate of `B₂`, or some point of `B₂` lies in no `Γ₂`-translate of `B₁`; suppose that
every maximal parabolic subgroup of `Γ₁` or of `Γ₂` that meets `H` nontrivially is contained in
`H`. Then `Γ = ⟨Γ₁, Γ₂⟩` is a geometrically finite Kleinian group, `Γ₁ *_H Γ₂ → Γ` is an
isomorphism, and the Kleinian manifold of `Γ` is obtained from those of `Γ₁` and `Γ₂` by gluing the
boundary component `B₂/H` of the first to the boundary component `B₁/H` of the second, both
homeomorphic to the surface of `H`, by the homeomorphism that `H` determines. Prove the HNN form
(second combination theorem) for `Γ₁` with two quasi-Fuchsian subgroups `H, H'` with limit sets
`C, C'`, conjugate by a loxodromic `f` with `f(B) = Ĉ ∖ B̄'` for discs `B, B'` bounded by `C, C'`
and precisely invariant under `H, H'` in `Γ₁`, where `C'` is not a `Γ₁`-translate of `C`. Prove that
the pair is proper when `H` has infinite index in `Γ₁` or in `Γ₂`, and that in the HNN form `C'` is
not a `Γ₁`-translate of `C` when `H` has infinite index in `Γ₁` and `B'` is not a `Γ₁`-translate of
`B`: the limit set of such a group is not `C`, since otherwise `Ω(H)/H`, of finite area (§0.2),
would cover the quotient of its domain of discontinuity with degree the index; a limit point off
`C` lies in no translate of a precisely invariant disc, which lies in the domain of discontinuity;
and `γC' = C` would make `γB'` the component `Ĉ ∖ B̄` of `Ω(Γ₁)`, so that `Λ(Γ₁) = C`. Route:
ping-pong on the closed discs and their translates (for trivial `H`
Tau Ceti's `FreeGroup.injective_lift_of_ping_pong_pair`), with a neighbourhood in `ℍ³` of a point of
the convex hull of `C` as the set that reduced words move off itself; geometric finiteness by §0.1
(every limit point conical or bounded parabolic): limit points are translates of limit points of the
factors or nested intersections of translates of `B̄₁, B̄₂`, which are conical. Prove the extended
forms for extended Kleinian groups whose reflections preserve `C` or have mirrors orthogonal to it.

**Checks.**
- *Doubles of Fuchsian groups.* For a quasi-Fuchsian `H = Γ₁ = Γ₂` with surface `S` the hypotheses
  hold and the theorem is trivial: `Γ = H`, and `S × [0, 1]` glued to `S × [0, 1]` along an end is
  `S × [0, 1]`; for `Γ₁` uniformizing a manifold with a totally geodesic boundary component and
  `Γ₂` its reflection, the theorem returns the group of the double.
- *Properness is needed.* Let `W ⊂ PGL(2, ℝ) ⊂ PSL(2, ℂ)` be generated by the reflections in the
  sides of a compact right-angled hyperbolic pentagon, acting on `Ĉ` by Möbius maps, so that its
  elements of negative determinant exchange the upper and lower half-planes `B₁, B₂`; let `H` be a
  torsion-free normal subgroup of `W` of finite index inside `PSL(2, ℝ)`, `r₁, r₂` the reflections
  in two adjacent sides, and `Γᵢ = H ∪ rᵢH`. Every hypothesis but properness holds (the
  `Γ₁`-translates of `B₂` are `B₂` and `B₁`), and `⟨Γ₁, Γ₂⟩` contains `H` with index `4`, the
  product `r₁r₂` having order two, while `(Γ₁ *_H Γ₂)/H ≅ ℤ/2 * ℤ/2` is infinite. In the HNN
  form, `Γ₁ = H` with `B, B'` the two components of `Ω(H)` and `f ∈ H` loxodromic satisfies every
  hypothesis but the last, and the stable letter times `f⁻¹` is a nontrivial element of the HNN
  extension mapped to `1`.
- *The precisely invariant discs are the skinning data.* For `M₁, M₂` with boundary components
  `S, S̄`, the component of `Ω(H)` precisely invariant in `Γ₁` is the one covering `S` in the
  conformal boundary of `M₁`; the hypothesis says that the other component of `Ω(H)` is the one
  covering `S̄` in the conformal boundary of `M₂`.

*Needs:* §§0.1, 0.2, 5.1, 5.3; Tau Ceti `FreeGroup.injective_lift_of_ping_pong_pair`.

### 5.5 The skinning map

Let `(M, P)` be pared with `∂₀M` incompressible, and let `X ∈ Teich(∂₀M)` correspond to
`ρ ∈ GF(M, P)` (§5.2). For a component `S` of `∂₀M`, the subgroup `ρ(π₁S)` is geometrically finite
(§0.6, after passing to a torsion-free subgroup of finite index by Selberg's lemma), its
parabolics are the peripheral elements (no accidental parabolics, by the pared condition), and it is
quasi-Fuchsian (§5.3), equal to `qf(X_S, Y_S)` with `X_S` the component of `X`. The *skinning map*
is `σ_M : Teich(∂₀M) → Teich(∂₀M̄)`, `X ↦ (Y_S)_S` (Thurston; McMullen, *Iteration on Teichmüller
space*, Invent. Math. 99 (1990); Kent, *Skinning maps*). Prove: `σ_M` is well defined (§5.2) and
holomorphic, with coderivative at `X` the push-forward of integrable quadratic differentials
from `Ω` to `∂_c` along the covering maps of the components of `Ω(ρ(π₁S))`, so that
`‖dσ_M‖ ≤ 1` for the Teichmüller norms; for `M = S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]`,
`σ_M(X, Y) = (Ȳ, X̄)` is an isometry. Define the skinning map of the orbifolds of §5.1 in the same
way, on `Teich` of the boundary 2-orbifolds (§1.4).

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]` with `3g − 3 + n > 0`, the skinning map exchanges the two
  factors and preserves the Teichmüller norm exactly; no strict contraction holds, which is why
  interval bundles are excluded from McMullen's contraction theorem.
- *Totally geodesic boundary.* If `M` has a hyperbolic structure with totally geodesic boundary,
  the Fuchsian uniformization `X₀` of `∂M` has `σ_M(X₀) = X̄₀`: the covering groups are Fuchsian.

*Needs:* §§0.6, 1.2, 1.4, 5.2, 5.3; BallQuotientsAndComplexHyperbolicLattices §6.3.

### Dependencies

Layers 1, 4; §§0.1–0.4, 0.6; GeometricTopology §§7.2, 7.3, 8.3.1; TeichmullerGeometry §7.4;
BallQuotientsAndComplexHyperbolicLattices §6.3; Tau Ceti
`FreeGroup.injective_lift_of_ping_pong_pair`.

## Layer 6: Thurston's compactness theorem and the bounded image theorem

### 6.1 Small actions of pared acylindrical groups

Let `(M, P)` be pared acylindrical with `π₁M` not virtually abelian and `AH(M, P)` nonempty, so that
`π₁M` is isomorphic to a torsion-free Kleinian group. Prove: every small action of `π₁M` on a real
tree in which the subgroups `π₁ P_j` are elliptic is trivial. Route (Morgan–Shalen, *Degenerations
of hyperbolic structures III*, Ann. of Math. 127 (1988), with the splitting theorem in place of
their measured laminations): for a nontrivial such action, arc stabilizers are abelian (§3.4), the
action is stable (§3.2: abelian subgroups of `π₁M` are finitely generated), and `T` is not a line:
the kernel of an action on a line fixes every arc, so it is an abelian normal subgroup, trivial in a
non-elementary torsion-free Kleinian group, and `π₁M` would embed in `Isom(ℝ)` and be virtually
abelian. So `π₁M` splits over an abelian-by-cyclic subgroup with the `π₁ P_j` elliptic; such a
subgroup of a torsion-free Kleinian group is discrete and solvable, hence trivial, infinite cyclic
or `ℤ²` (§0.1). Prove the **relative dual surface**: let `T_s` be the Bass–Serre tree of the
splitting; there is a `π₁M`-equivariant map `M̃ → T_s`, transverse to the midpoints of edges, that
is constant on each lift of each `P_j` (map such a lift to a vertex fixed by its stabilizer,
conjugate to `π₁ P_j`, extend over a collar of `P` and then over `M̃` cell by cell, equivariantly,
`T_s` being contractible); the preimage of the edge midpoints descends to a properly embedded
two-sided surface in `M` disjoint from `P`, nonempty because the splitting is nontrivial, and
compressions and the removal of components parallel into `∂M` (the routine of Culler–Shalen,
*Varieties of group representations and splittings of 3-manifolds*, Ann. of Math. 117 (1983),
Proposition 2.3.1, with Dehn's lemma, GeometricTopology §8.1) leave an essential surface disjoint
from `P`, each component with fundamental group in an edge group: a disc, an annulus or a torus. A
disc contradicts incompressibility of `∂₀M`; an essential annulus has boundary in `∂₀M` and, being
embedded and not parallel into `∂M`, is not homotopic relative to its boundary into `∂M` (§0.8; the
components of `∂M` that meet `∂₀M` are neither spheres nor tori, the torus components lying in `P`),
contradicting acylindricity; and an essential torus contradicts the `ℤ²` condition of a pared
manifold (its group would be conjugate into a torus component of `P`, to which the torus would be
parallel, §0.8). This route assembles the cited theorems itself; Morgan–Shalen's own route goes
through measured laminations in `M`.

**Checks.**
- *Interval bundles.* `S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]` is not pared acylindrical: the cylinder
  `γ × [0, 1]` over a nonperipheral closed curve `γ` of `S̄` is `π₁`-injective with boundary in
  `∂₀M` and is not homotopic relative to its boundary into `∂M`. When `S̄` is a pair of pants `γ`
  cannot be simple (Convention 3); a figure-eight curve serves. The limits of Fuchsian
  representations of `π₁S` of §3.4's Check are nontrivial small actions with peripheral elements
  elliptic, as they must be.
- *Incompressibility is needed.* For a handlebody with `P = ∅`, `∂M` compresses, and the free group
  `π₁M` acts freely on its Cayley tree.
- *The condition on `P` is needed.* For the exterior of a knot with a Seifert surface `F`, the
  splitting dual to `F` has the boundary torus group hyperbolic in its tree; a dual surface disjoint
  from `P = ∂M` exists only for splittings in which `π₁P` is elliptic, which is what the
  construction above uses.

*Needs:* §§0.1, 0.8, 3.2, 3.4; GeometricTopology §8.1.

### 6.2 Thurston's compactness theorem

Prove **Thurston's compactness theorem** (Thurston, *Hyperbolic structures on 3-manifolds I*, Ann. of
Math. 124 (1986), Theorems 1.2 and 7.1 in the eprint math/9801019 numbering): if `(M, P)` is pared
acylindrical and `π₁M` is not virtually abelian, then `AH(M, P)` is compact. Route: a sequence
without convergent subsequence gives, by §3.4, a nontrivial small action of `π₁M` on a real tree
with the `π₁ P_j` elliptic (they are parabolic for every `n`), contradicting §6.1. Thurston's
original proof by pleated surfaces and
double incompressibility is recorded as the second route (§0.5).

**Checks.**
- *Finite volume.* When `∂₀M = ∅`, `AH(M, P)` has at most two points, exchanged by complex
  conjugation, by Mostow–Prasad rigidity (GeometricTopology §7.3; §5.1's Check); the content of
  the theorem is for `∂₀M ≠ ∅`.
- *Products.* For `S̄ × [0, 1]` with `3g − 3 + n > 0`, Fuchsian representations with one fixed
  curve's translation length tending to infinity leave every compact subset of `AH`;
  acylindricity is needed.
- *Handlebodies.* `AH` of a handlebody with `P = ∅` contains Schottky space, noncompact, while
  suitable `P` make it compact (Thurston's remark after Theorem 7.1).

*Needs:* §§0.5, 3.4, 5.1, 6.1; GeometricTopology §7.3.

### 6.3 The bounded image theorem

Prove **Thurston's bounded image theorem**, in the form of Kent, *Skinning maps*, eprint
math/0612566, Theorem 41 (Thurston; the proof there is attributed to Brock, Kent and Minsky): let
`M` be compact, oriented, irreducible, atoroidal and acylindrical, with incompressible boundary of
negative Euler characteristic, `P` the union of the torus components of `∂M` and `∂₀M` the rest;
then the skinning map `σ_M : Teich(∂₀M) → Teich(∂₀M̄)` extends continuously to `AH(M, P)`, and so
its image has compact closure, `AH(M, P)` being compact (§6.2). Route: Kent's proof of Theorem 41:
for `[ρ] ∈ AH(M)` and a boundary component `S`, the cover of `ℍ³/ρ(π₁M)` corresponding to `π₁S` is
tame (§0.5), its end facing away from `S` is geometrically finite by the covering theorem (§0.6)
and acylindricity, and the conformal structure on that end varies continuously with `ρ` (§0.5 for
ends and Bonahon's criterion; §0.3 for geometric limits and the
covering of the geometric limit by the algebraic limit). Continuity uses the **Anderson–Canary
embedding theorem**, which is a target here (Kent, Theorem 42): for `M` as above and `[ρ_n] → [ρ_a]`
in `AH(M, P)` with `ρ_n(π₁M)` converging geometrically to `Γ_g`, some compact core of
`M_a = ℍ³/ρ_a(π₁M)` embeds under the covering `M_a → ℍ³/Γ_g`. Route (Kent's): by tameness
(§0.5) and Anderson–Canary–Culler–Shalen, *Free Kleinian groups and
volumes of hyperbolic 3-manifolds*, J. Differential Geom. 43 (1996), Proposition 2.7, every
`γ ∈ Γ_g ∖ ρ_a(π₁M)` has `Λ(ρ_a) ∩ γΛ(ρ_a)` of at most one point, so either `Γ_g = ρ_a(π₁M)` and
there is nothing to prove, or `Ω(ρ_a) ≠ ∅` and Anderson–Canary, *Cores of hyperbolic 3-manifolds and
limits of Kleinian groups*, Amer. J. Math. 118 (1996), Corollary B, gives the embedding.

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]` with `3g − 3 + n > 0`, the skinning map is an isometry
  onto `Teich(S̄) × Teich(S)`, unbounded; acylindricity is needed.
- *Totally geodesic boundary.* The skinning image contains `X̄₀` for the Fuchsian point `X₀`
  of §5.5's Check, consistently with boundedness.

*Needs:* §§0.3, 0.5, 0.6, 5.5, 6.2.

### Dependencies

Layers 3, 5; §§0.1, 0.3, 0.5, 0.6, 0.8; GeometricTopology §§7.3, 8.1.

## Layer 7: the double limit theorem and the fibred case

### 7.1 The double limit theorem

Prove **the double limit theorem** (Thurston, *Hyperbolic structures on 3-manifolds II*, Theorem 4.1):
for a finite-type surface `S`, let `[μ], [μ'] ∈ PML(S)` be represented by a binding pair (§2.3), and
let `(X_n, Y_n) ∈ Teich(S) × Teich(S̄)` converge to `([μ], [μ'])` in Thurston's compactification
(§2.2). Then a subsequence of `qf(X_n, Y_n)` converges in `AH(S̄ × [0, 1], ∂S̄ × [0, 1])`. Route
(Otal, *The hyperbolization theorem for fibered 3-manifolds*, by real trees): if not, §3.4 gives a
nontrivial small action of `π₁S` on a real tree with peripheral elements elliptic and
`ε_n ℓ_{qf(X_n, Y_n)} → ℓ_T`; Skora's theorem (§4.2) gives `ℓ_T = i(λ, ·)` with `λ ≠ 0`; Otal's
lemma (§4.3) makes the convergence uniform on compact subsets of `ML(S)`. By §2.2 there are `μ_n`
tending projectively to `μ` with `μ_n = t_n ν_n`, `ν_n → μ`, `t_n → ∞`, and `ℓ_{X_n}(μ_n)` bounded;
Bers' inequality (§5.3) gives `ε_n ℓ_{qf}(ν_n) ≤ 2 ε_n ℓ_{X_n}(μ_n)/t_n → 0`, so `i(λ, μ) = 0`;
likewise `i(λ, μ') = 0`, contradicting binding. Thurston's own proof by pleated surfaces is the
second route.

**Checks.**
- *Binding is needed.* For `X_n` and `Y_n` both obtained by pinching the same curve `γ` (so both
  tend to `[γ]`, a pair that does not bind), the length of `γ` in `qf(X_n, Y_n)` tends to `0` while
  that of a curve crossing `γ` tends to infinity (Bers' inequality and the collar lemma, §1.3), so
  no subsequence converges.
- *Pseudo-Anosov pairs.* For `φ` pseudo-Anosov, `(φⁿ X, φ⁻ⁿ Y)` converges to `([μ_u], [μ_s])`,
  which bind (§2.4).

*Needs:* §§1.3, 2.2, 2.3, 3.4, 4.2, 4.3, 5.3.

### 7.2 Conical limit points have full measure

Prove: if `Γ ≤ PSL(2, ℂ)` is discrete and finitely generated with `Λ(Γ) = Ĉ`, then the set of points
of `Ĉ` that are not conical limit points is Lebesgue null (`Suggested.lean`:
`volume_setOf_not_isConicalLimitPoint`). Route, Sullivan's (*On the ergodic theory at infinity of an
arbitrary discrete group of hyperbolic motions*, in *Riemann surfaces and related topics*, Ann. of
Math. Stud. 97 (1981)), after passing to a torsion-free subgroup of finite index, which has the same
conical limit points. By §0.5 (strongly parabolic manifolds), `N = ℍ³/Γ` admits no nonconstant
positive superharmonic function, so it has no Green's function. The Green's function of `N` would be
`Σ_γ g(x, γy)` for the Green's function `g` of `ℍ³`, which is comparable to `e^{−2d}` at distance
`d ≥ 1`; so the Poincaré series `Σ_γ e^{−2 d(x, γx)}` diverges. Divergence at the exponent `2` gives
the conical limit set positive measure: by the shadow lemma for Lebesgue measure (the set of `ξ ∈ Ĉ`
whose geodesic ray from `x` meets the ball `B(γx, r)` has measure comparable to `e^{−2 d(x, γx)}`,
the constants depending on `r`) and the Kochen–Stone form of the second Borel–Cantelli lemma (the
shadows of orbit points are quasi-independent), a set of positive measure of `ξ` lies in infinitely
many shadows, and such `ξ` are conical by definition, the geodesic ray to `ξ` passing within `r` of
infinitely many orbit points. Full measure is the Hopf argument: the conical set `Λ_c` is
`Γ`-invariant, and if its complement had positive measure, the visual harmonic function `h`, whose
value at `x` is the visual measure from `x` of `Λ_c` (Thurston's notes, proof of Theorem 8.4.2),
would be `Γ`-invariant, positive and nonconstant (it tends to `1` at density points of `Λ_c` and to
`0` at density points of its complement), contradicting §0.5. The argument uses only geodesic rays:
a general path in `ℍ³` that returns infinitely often to a compact set of `N` can converge to a
parabolic fixed point along a horosphere, which is not conical.

**Checks.**
- *Lattices.* For `Γ` of finite covolume with cusps, the non-conical limit points are the parabolic
  fixed points, countably many and null.
- *Finite generation is needed.* For a closed hyperbolic manifold with first Betti number at least
  three, the kernel of a surjection of `π₁` onto `ℤ³` is a normal subgroup with `Λ = Ĉ`, infinitely
  generated; the `ℤ³` cover carries a Green's function (it is transient), and by Sullivan's theorem
  its conical limit set is null. The fibre group of a fibred manifold is finitely
  generated with `Λ = Ĉ`, and the theorem applies to it.

*Needs:* §§0.1, 0.5; BallQuotientsAndComplexHyperbolicLattices §6.3.

### 7.3 Sullivan's rigidity theorem

Prove **Sullivan's rigidity theorem**: if `Γ` is a finitely generated Kleinian group with
`Λ(Γ) = Ĉ`, then `Γ` admits no measurable `Γ`-invariant line field on a set of positive measure, and
every quasiconformal homeomorphism `h` of `Ĉ` with `hΓh⁻¹` Kleinian is Möbius (de Faria–van Strien,
*Dennis Sullivan's Work on Dynamics*, §2.1, Theorem 9 and Corollary 11). Route: at a conical limit
point `ξ` that is a Lebesgue density point of the support of an invariant line field and a point of
approximate continuity, the elements `γ_n` of the conical approach rescale neighbourhoods of `ξ` to
large discs on which the line field becomes
nearly parallel, contradicting invariance under a non-elementary group; §7.2 makes almost every
point conical. The Beltrami differential `μ_h` is `Γ`-invariant
(by the chain rule for the Wirtinger derivatives, `hγh⁻¹` being Möbius for `γ ∈ Γ`), so it
vanishes almost everywhere and `h` is conformal
(TeichmullerGeometry §7.4, uniqueness of the normalized solution for `μ = 0`).

**Checks.**
- *Λ ≠ Ĉ.* For a quasi-Fuchsian group, invariant Beltrami differentials supported on `Ω` give the
  whole of `Teich(S) × Teich(S̄)`; the hypothesis `Λ = Ĉ` is what forces rigidity.
- *Lattices.* For finite covolume this is Mostow–Prasad rigidity at the level of quasiconformal
  conjugacies (GeometricTopology §7.3).

*Needs:* §7.2; TeichmullerGeometry §7.4.

### 7.4 Hyperbolization of mapping tori

Prove **Thurston's hyperbolization theorem for mapping tori** (*Hyperbolic structures on 3-manifolds
II*, Theorem 0.1): if `S̄` is compact orientable with `χ(S̄) < 0` and `φ` an orientation-preserving
homeomorphism, then the interior of `M_φ` has a complete `ℍ² × ℝ` structure of finite volume, or
contains an incompressible torus not isotopic into `∂M_φ`, or has a complete hyperbolic structure
of finite volume, the last case excluding the other two; it holds exactly when `φ` is
pseudo-Anosov. Route (Thurston's §5): for `φ` pseudo-Anosov and `X ∈ Teich(S)`, the groups
`ρ_n = qf(φ⁻ⁿX, φⁿX̄)` converge after passing to a subsequence (§7.1, §2.4); so do the groups
`ρ_n ∘ φ_*`, which are `qf(φ⁻ⁿ⁻¹X, φⁿ⁻¹X̄)` up to the identification of markings; these are
conjugate to the `ρ_n` by `K`-quasiconformal maps with `K = e^{2 d_T(X, φX)}`, independent of `n`,
so a limit `ρ_∞` is conjugate to `ρ_∞ ∘ φ_*` by a quasiconformal map `h_∞`. The limit group has
`Λ = Ĉ` (Thurston, proof of Theorem 0.1). Prove first the **invariant subgroup lemma**: if `φ` is
pseudo-Anosov, `H ≤ π₁S` is finitely generated and non-elementary, and some power `φᵏ` preserves the
conjugacy class of `H`, then `H` has finite index. Proof: fix `X ∈ Teich(S)`; if `H` had infinite
index, the convex core of `ℍ²/H` would have nonempty boundary, a finite union of closed geodesics
whose images in `X` are closed geodesics, so nonperipheral, and whose finitely many free homotopy
classes in `S` are determined by the conjugacy class of `H`; `φᵏ` would permute them and a power of
`φ` would fix the class of a nonperipheral closed curve `g`, impossible since `ℓ_{φⁿX}(g) → ∞`
by §2.4 (`i(μ_u, g) > 0`, `μ_u` filling). Now if `Ω(ρ_∞) ≠ ∅`, Ahlfors finiteness
(§0.2) makes `Ω/ρ_∞` a finite union of finite-type hyperbolic
surfaces, permuted by `h_∞`; the stabilizer of a component `Ω₀` of `Ω` is finitely generated and
non-elementary and its conjugacy class is preserved by a power of `φ`, so it has finite index
(Otal, *The hyperbolization theorem for fibered 3-manifolds*, Proposition 6.2.2; the invariant
subgroup lemma is his Lemma 6.2.5, due to Fathi). The contradiction in this finite-index case is
the rest of Otal's proof of his Theorem 6.2.1 (`Λ = Ĉ`): pass to the finite cover `S'` of `S` with
`π₁S'` the stabilizer and to the pseudo-Anosov lift `ψ` of a power of `φ`; `Ω₀/ρ_∞(π₁S')` has the
proper homotopy type of `S'` (Lemma 6.2.4, by the loop theorem); for every closed geodesic `γ` of
`S'` the lengths of `ρ_∞(ψⁿγ)` are bounded by the double limit theorem (Proposition 6.2.6); only
finitely many `ψⁿγ` are parabolic (Lemma 6.2.7) and only finitely many of their geodesics lie
within a given distance of the boundary surface of the convex core (Corollary 6.2.9); Thurston's
intersection number lemma (Proposition 6.2.10) bounds `i(ψⁱγ, ψʲγ)` by a multiple of the product
of the lengths for geodesics far out in the end, which contradicts the convergence of `ψ^{±n}γ`,
rescaled, to the two transverse invariant laminations of `ψ` (§2.4). The maximal parabolic
subgroups of `ρ_∞` lie in finitely many conjugacy classes (one for each cusp of the relative
compact core, §0.5) permuted by `φ`, so they are peripheral (§2.4).
By §7.3,
`h_∞` is Möbius, so `ρ_∞` extends to a discrete faithful representation of
`π₁M_φ = π₁S ⋊_φ ℤ` (the normalizer of a non-elementary Kleinian group is discrete). The quotient
`N = ℍ³/ρ_∞(π₁M_φ)` is aspherical with fundamental group `π₁M_φ`; for closed `S̄`, `H₃(N; ℤ/2) ≠ 0`,
so `N` is closed and homotopy equivalent to `M_φ`, hence homeomorphic to it by Waldhausen's
theorem (GeometricTopology §8.3). For `∂S̄ ≠ ∅` the peripheral subgroups `ℤ²` of `π₁M_φ` are
parabolic (their fibre direction is), and `N` has finite volume: in McCullough's relative compact
core `C` of `N` (§0.5), the components of `∂C` off the cusp locus are
incompressible surfaces of nonpositive Euler characteristic with total Euler characteristic
`2χ(C) = 2χ(M_φ) = 0`, so none has negative Euler characteristic; none is a torus, which would carry
a `ℤ²` of `π₁M_φ` that is not parabolic, while every `ℤ²` of `π₁M_φ` is peripheral and so parabolic;
and none is an annulus, whose two boundary circles would lie on one rank-one cusp annulus and close
up to a compressible torus. So `∂C` lies in the cusp locus and `N` has no ends other than its cusps
(§0.5); the relative core is then homeomorphic to `M_φ` by
GeometricTopology §8.3.1, item 3. This finite-volume step replaces Thurston's appeal to Stallings'
fibration theorem and is the roadmap's own. The trichotomy is §2.5.

**Checks.**
- *Figure-eight knot.* The figure-eight knot exterior fibres with fibre the once-punctured torus
  and monodromy `(2 1; 1 1)`, pseudo-Anosov; its interior is hyperbolic of volume `2.0298…`.
- *Periodic monodromy.* For `φ` of finite order the groups `ρ_n` are constant up to marking, and
  the argument produces no fixed point with `Λ = Ĉ`; `M_φ` is Seifert fibred.
- *Torus fibres are excluded.* For the torus, `χ = 0`, and Anosov monodromy gives a Sol manifold,
  not hyperbolic.

*Needs:* §§0.2, 0.5, 2.4, 2.5, 7.1, 7.3; GeometricTopology §§8.3, 8.3.1.

### 7.5 Finite covers and semi-bundles

Prove: let `M` be compact, orientable, irreducible and Haken, with empty or toroidal boundary, and
with a finite cover `M̂` whose interior carries a complete hyperbolic metric of finite volume. Then
the interior of `M` does. Route: pass to a finite regular cover dominating `M̂`
(again hyperbolic, by lifting the metric); by Mostow–Prasad rigidity (GeometricTopology §7.3) each
deck transformation is homotopic to an isometry, the induced homomorphism `π₁M → Isom(ℍ³)` extends
the holonomy of the cover, its kernel is finite (it centralizes a lattice) and torsion-free, hence
trivial, and its image is discrete and torsion-free, so `M` is homotopy equivalent to the
hyperbolic `ℍ³/π₁M`, and homeomorphic to it by GeometricTopology §§8.3, 8.3.1. Deduce the
**semi-bundle case** (Otal, *The hyperbolization theorem for fibered 3-manifolds*, §6.4, second
case): if `M` has empty or toroidal boundary, is atoroidal and not Seifert fibred, and is the union
of two twisted interval bundles along a common horizontal surface, then its double cover `M̂`
fibring over the circle has a complete hyperbolic structure of finite volume by §7.4, so `M` does.
The monodromy of `M̂` is pseudo-Anosov (Otal, Assertion 6.4.1): by the torus theorem
(§0.8) every `ℤ²` of `π₁M` is conjugate into a boundary
torus; a `ℤ²` of `π₁M̂` not conjugate into `∂M̂` would project to a torus in `M` homotopic into
`∂M`, and the homotopy lifts; a periodic monodromy would make `M̂` Seifert fibred, its fibre and a
lift of an infinite-order element of the base orbifold group generating such a `ℤ²`, and a
reducible one would give an incompressible torus not parallel into `∂M̂` (§2.5).

**Checks.**
- *Torsion-freeness.* An irreducible `M` with infinite `π₁` is aspherical, so `π₁M` is torsion-free,
  which is what makes the kernel of `π₁M → Isom(ℍ³)` trivial.
- *The Haken hypothesis.* It is used only for Waldhausen's theorem; without it the homotopy
  equivalence `M ≃ ℍ³/π₁M` is not known to be homotopic to a homeomorphism by the methods of this
  roadmap.
- *Semi-bundles.* The union of two twisted interval bundles over the Klein bottle is a torus
  semi-bundle with Euclidean, Nil or Sol geometry (Nil for the Seifert fibred ones over
  `S²(2, 2, 2, 2)` with nonzero Euler number); the hypothesis `χ(S̄) < 0` of §2.5 for the double
  cover's fibre excludes it.

*Needs:* §§0.8, 2.5, 7.4; GeometricTopology §§7.3, 8.3, 8.3.1.

### Dependencies

Layers 2–5; §§0.1, 0.2, 0.5, 0.8; TeichmullerGeometry §7.4;
GeometricTopology §§7.3, 8.3, 8.3.1; BallQuotientsAndComplexHyperbolicLattices §6.3.

## Layer 8: McMullen's contraction theorem

### 8.1 The Poincaré series operator

For a holomorphic covering `π : Y → X` of hyperbolic Riemann surfaces, `X` of finite type, the
*Poincaré series operator* (push-forward) `Θ_{Y/X} : Q(Y) → Q(X)`,
`Θ(q)(x) = Σ_{π(y) = x} q(y)` in local coordinates, on integrable holomorphic quadratic
differentials, has `‖Θ_{Y/X}‖ ≤ 1`, by the triangle inequality and the change of variables along the
covering, as for the classical Poincaré series of Bers and Kra, the sum running over the cosets
`H\Γ` when `Y = D/H` and `X = D/Γ`. Prove **McMullen's theorem** (McMullen, *Amenability, Poincaré
series and quasiconformal maps*, Invent. Math. 97 (1989), the Kra Theta conjecture, stated as
Theorem 2.3 of McMullen, *Riemann surfaces and the geometrization of 3-manifolds*, Bull. Amer. Math.
Soc. 27 (1992)): when `Q(X) ≠ 0`, `‖Θ_{Y/X}‖ < 1` exactly when the covering is nonamenable, that
is, when the deck action on a fundamental-domain tessellation of `Y` (for a normal covering; the Schreier graph in
general) has positive Cheeger constant. If `Q(X) = 0`, the operator is zero and has norm `0`,
regardless of amenability. Prove also, from *Iteration on Teichmüller
space*, §2: for coverings determined by a fixed proper incompressible subsurface,
`‖Θ_{Y/X}‖ ≤ c([X]) < 1` with `c` continuous on moduli space (Theorem 2.1); if `‖Θ(φ_n)‖ → 1` for
unit-norm `φ_n`, most of the mass of `|φ_n|` lies in the amenable part, the lift of the liftable
part together with the preimage of the thin part (Theorem 2.2); most of the mass of a unit-norm
differential lies outside the cuspidal thin part, uniformly in the type `(g, n)` (Corollary 2.6);
and inefficiency of pairing on disjoint embedded balls carrying a definite mass bounds the global
pairing below `1` (Corollary 2.9). Route: McMullen's, comparing `Θ` with the Markov operator of the
random walk on the covering and Kesten's criterion; Theorem 2.1 from compactness of the thick part
of moduli space (§1.3) and the continuity of the tessellation in `X`.

**Checks.**
- *Rigid base.* For the identity covering of the thrice-punctured sphere, `Q(X) = 0`,
  `Θ = 0` and `‖Θ‖ = 0`, although the covering is amenable.
- *Finite coverings.* A finite covering is amenable and, when `Q(X) ≠ 0`, `‖Θ‖ = 1`: `Θ` of the pull-back of
  a nonzero `q ∈ Q(X)` is `deg(π) · q`, and the norm of the pull-back is `deg(π) ‖q‖`.
- *Universal covering.* The universal covering of a closed surface of genus `g ≥ 2` is nonamenable
  (`π₁X` contains a free group of rank two), and `‖Θ_{ℍ²/X}‖ < 1`.
- *Cyclic coverings.* A `ℤ`-covering of a closed surface is amenable, and `‖Θ‖ = 1`.

*Needs:* §§1.2, 1.3.

### 8.2 The coderivative of the skinning map

Prove (McMullen, *Iteration on Teichmüller space*, §5.2): for `(M, P)` pared with `∂₀M`
incompressible and `X ∈ Teich(∂₀M)`, realized by `N ∈ GF(M, P)`, the coderivative
`dσ_M* : Q(σ_M(X)) → Q(X)` is `Σ_U Θ_{U/X_U}` restricted to `U`, the sum over the components `U` of
the part of the skinning surface `σ_M(X)` seen from `N`, each covering a component `X_U` of `∂_c N`;
so `‖dσ_M‖ ≤ sup_U ‖Θ_{U/X_U}‖ ≤ 1` by §8.1. Each `U → X_U` is a universal covering or a covering
determined by a proper subsurface of a component of `∂₀M`, unless `M` is an interval bundle over a
surface (Proposition 5.2), so by §8.1 (Theorem 2.1 there) `‖dσ_M‖ ≤ c([∂_c N]) < 1` with `c`
continuous on moduli space (Theorem 5.3). For `M` acylindrical the components `U` are discs and
punctured discs, and if `‖dσ_M*(φ)‖` is close to `1` most of the mass of `|φ|` lies over the thin
part of `∂_c N` (Proposition 5.5, from Corollary 2.3).

**Checks.**
- *Interval bundles.* For `S̄ × [0, 1]`, the relevant coverings are identities of the boundary
  components and `dσ*` is an isometry, matching §5.5.
- *The coverings alone do not give uniformity.* Theorem 5.3's constant `c([∂_c N])` tends to `1`
  as `∂_c N` acquires short geodesics; uniform contraction needs a second mechanism, the
  inefficiency of the pairing over the geodesic thin part (McMullen, §6).

*Needs:* §§5.2, 5.5, 8.1.

### 8.3 McMullen's theorem and Thurston's fixed-point theorem

Let `(M, P)` be a possibly disconnected pared manifold with `∂₀M` incompressible, `GF(M, P) ≠ ∅`,
and *gluing data* `τ : ∂₀M → ∂₀M` an orientation-reversing fixed-point-free involution such that
`M/τ` is connected (McMullen, *Iteration on Teichmüller space*, §§3.3 and 7). Write `τσ` for the
map `X ↦ τ*(σ_M(X))` of `Teich(∂₀M)` to itself; a fixed point is a solution of the *gluing
problem*. McMullen works with pared manifolds throughout, and treats orbifolds by passing to a
finite regular manifold cover, on which the solution of the gluing problem, if it exists, is
unique and descends (§3.1, Remark). Prove **McMullen's contraction theorem** (Theorem 1.2), for
`M` not an interval bundle over a surface:

1. if `(M, P)` is acylindrical, `‖dσ_M‖ ≤ c < 1` on `Teich(∂₀M)`, with `c` depending only on the
   topology (Corollary 6.2), so every gluing problem for `M` has a solution (Corollary 6.3);
2. in general `‖d(τσ)^k_X‖ < c([X]) < 1` for some `k` depending only on the topology, with `c`
   continuous on moduli space (Theorem 5.3 and the remark after it: contraction from one component
   propagates to the others under iteration);
3. either `τσ` has a fixed point, or the conformal boundaries of `(τσ)ⁿ(X)` develop short geodesics
   bounding cylinders that `τ` joins into an essential torus in `M/τ`; so the gluing problem has a
   solution if and only if `M/τ` is atoroidal, every `π₁`-injective torus being homotopic into
   `P/τ` (Theorem 7.1).

Route for (1): the inefficiency of the pairing over the geodesic thin part (Theorem 6.1: around a
point lying over the geodesic thin part there is an embedded ball on which the efficiency of the
pairing of `φ ∈ Q(σ(∂N))` with `dσ(μ)` is at most `C(∂₀M) < 1`), combined with §8.2 (the mass of an
efficiently paired `φ` lies over the thin part), Corollary 2.6 (not over the cusps) and Corollary
2.9 (§8.1). Route for (3): McMullen's §7, from (2) and Mumford compactness (§1.3): an orbit that
does not converge leaves every compact set of moduli space, and the short curves give cylinders
joined by `τ` (Proposition 7.2), applying the compactness theorem (§6.2) to the acylindrical pieces
of the characteristic submanifold (§0.8). The fixed point
is unique: along the Teichmüller geodesic between two fixed points, (2) shortens the distance after
`k` iterates, `c` being bounded below `1` on the compact image of the geodesic in moduli space. For
the orbifolds of §5.1, apply the theorem to a finite regular manifold cover with the lifted gluing
data; the unique fixed point is invariant under the deck group, so it lies in the fixed locus
of §1.4, which is the Teichmüller space of the boundary 2-orbifolds.

**Checks.**
- *Interval bundles are excluded.* For `M = S̄ × [0, 1]` and `τ` gluing the two ends by `φ`, `τσ`
  is the isometry induced by `φ` on `Teich(S)`, up to conjugation: it has a fixed point exactly
  when `φ` is isotopic to a periodic map, when `M/τ` is Seifert fibred, and none for pseudo-Anosov
  `φ`, although then `M/τ` is hyperbolic (§7.4). The double limit theorem replaces the fixed point
  there.
- *Atoroidality is needed.* If `τ` glues the two boundary circles of an essential annulus of `M`
  into a torus, the orbit of `τσ` pinches the core curve and has no fixed point, consistently with
  `M/τ` toroidal.
- *Acylindrical case.* With `(M, P)` acylindrical, (1) and the completeness of `d_T` give the fixed
  point by the contraction mapping principle for every `τ`. That `M/τ` is then atoroidal in
  McMullen's sense is consistent with (3): an essential torus would meet `∂₀M` in essential
  cylinders of `M`, which acylindricity excludes.

*Needs:* §§0.8, 1.3, 1.4, 5.5, 6.2, 8.1, 8.2.

### Dependencies

Layers 1, 5, 6; §0.8.

## Layer 9: the gluing theorem

### 9.1 Gluing along whole boundary components

Prove **Thurston's gluing theorem**: with `(M, P)` and `τ` as in §8.3, suppose that `M/τ` is
atoroidal in McMullen's sense and that not every component of `M` is an interval bundle over a
surface whose `∂I`-subbundle lies in `∂₀M`. Then `M/τ`, with parabolic locus the image of `P`,
carries a complete hyperbolic structure of finite volume whose cusps are the image of `P`. This is
Morgan's Gluing Theorem (*On Thurston's uniformization theorem for three-dimensional
manifolds*, §7), which he reduces to the fixed-point problem in Theorem 9.4 and solves in Theorem
10.1 and §13, in the case where `τ` exchanges two copies `Z₀, Z₁` of a superincompressible surface
and `(M/τ, P/τ)` is pared. Route: at the fixed point `X` of `τσ` (§8.3), for each component `S` of
`∂₀M` the conformal structure of `N_X` on `τ(S)` is the skinning structure seen across `S`, so the
component of `Ω(ρ(π₁S))` precisely invariant in one factor is the complement of the one precisely
invariant in the other; the first combination theorem along `ρ(π₁S)` (§5.4) glues components of `M`
along `S` and `τ(S)` when these lie in different components of the partially glued manifold, and the
second (HNN) form glues otherwise. Every maximal parabolic subgroup meeting `ρ(π₁S)` lies in it,
because `P` meets `S` only along `∂S` (§5.4's hypothesis). The properness conditions of §5.4 hold
because `ρ(π₁S)` has infinite index in the group of the piece containing `S`, whose component of
`M` is not an interval bundle once the interval bundles are eliminated as below (Hempel,
*3-Manifolds*, Theorem 10.5), and the two discs of the HNN form cover different boundary
components. The Kleinian manifold of the result is
`M/τ` minus the image of `P` (§5.4), with empty conformal boundary, so the group has finite covolume
(§0.1). An interval bundle component glued to a different
component is eliminated by composing the gluing maps across it, and a twisted one is first replaced
by its product double cover (Morgan, §13); McMullen's theorem applies as soon as one component is
not of this kind (§8.3, item 2, the remark after McMullen's Theorem 5.3). When every component of
`M` is an interval bundle whose `∂I`-subbundle is `∂₀M`, `M/τ` is a mapping torus or a semi-bundle
and the conclusion is §§7.4–7.5 instead.

**Checks.**
- *Doubling.* For `M` acylindrical with incompressible boundary of genus at least two, `P = ∅`,
  and `τ` the identity from `∂M` to the boundary of a second copy, the fixed point is the Fuchsian
  structure of the totally geodesic boundary (§5.5's Check) and the glued manifold is the double,
  closed hyperbolic.
- *Toroidal gluings are excluded.* A gluing producing a `ℤ²` not conjugate into `P`, such as gluing
  the two ends of an essential annulus into a torus, violates the hypothesis on `M/τ`.
- *One product piece.* For `M = M₁ ⊔ (S̄ × [0, 1])` with `τ` gluing `S̄ × {0}` to a component of
  `∂₀M₁` and `S̄ × {1}` to another, the product is eliminated and the gluing problem is that of
  `M₁` with the composite gluing map; this is the case "not every component" covers.

*Needs:* §§0.1, 5.4, 7.4, 7.5, 8.3.

### 9.2 Equivariant surfaces and finite group actions

Let a finite group `H` act smoothly on a compact orientable irreducible 3-manifold `N`, preserving a
compact subsurface `F ⊆ ∂N`. Prove the **equivariant Dehn's lemma, loop theorem, sphere, annulus and
torus theorems**: if `F` is compressible in `N` there is a compressing disc `D` with every translate
`hD` equal to `D` or disjoint from it; if `N` contains an essential sphere, an essential annulus
with boundary in `F`, or an essential torus, there is one of the same kind with the same property
(Meeks and Yau, *The equivariant Dehn's lemma and loop theorem*, Comment. Math. Helv. 56 (1981), and *The classical
Plateau problem and the topology of three-dimensional manifolds*, Topology 21 (1982); Dunwoody, *An
equivariant sphere theorem*, Bull. London Math. Soc. 17 (1985), for spheres; Meeks and Scott,
*Finite group actions on 3-manifolds*, Invent. Math. 86 (1986), and Jaco and Rubinstein, *PL minimal
surfaces in 3-manifolds*, J. Differential Geom. 27 (1988), and *PL equivariant surgery and invariant
decompositions of 3-manifolds*, Adv. Math. 73 (1989), 149–191, for tori). These are the forms used
by Otal (*Thurston's hyperbolization of Haken manifolds*, Proposition 7.5 and the proof of the Gluing theorem in §8) and by Morgan (Propositions 14.3 and
16.2). The equivariant Dehn's lemma and loop theorem for the whole boundary and the equivariant
sphere theorem for closed manifolds belong in MinimalSurfacesInThreeManifolds Layer 6 (its §§6.4
and 6.6); they are stated here in the forms relative to `F`, and for compact `N`, that Layers 9–11
use, with the annulus and torus forms.

Prove the **conjugacy of finite group actions**: if `N` is a compact connected smooth
3-manifold whose interior has a complete finite-volume hyperbolic metric `g`, every smooth action
`ρ` of a finite group `H` preserves some complete finite-volume hyperbolic metric `g_H` on its
interior. There is a diffeomorphism `F : int N → int N`, homotopic to the identity, such that
`F ρ(h) F⁻¹ = i_h` for every `h ∈ H`, where `i_h` is the unique `g`-isometry homotopic to `ρ(h)`.
No orientation or stabilizer restriction is needed (Dinkelbach–Leeb, arXiv:0801.0803v3,
Theorem H and Theorem 5.5; compare Bonahon, *Geometric structures on 3-manifolds*, §6.2,
Theorem 6.3). The conjugating map is one map for the whole action: Mostow–Prasad rigidity
(GeometricTopology §7.3) is applied to the identity between `g_H` and `g`, after the invariant
metric has been constructed.

For this construction prove the following inputs to finite-action conjugacy.

- For every finite group acting isometrically on a normalized closed orientable 3-manifold,
  construct a Ricci flow with sufficiently precise cutoff for all positive times, preserving the
  action on every time slice and on the comparison regions at surgery. Establish invariant neck
  foliations and equivariant neck charts, standard actions on invariant caps, and equivariant
  connected-sum reconstruction; standard means smoothly conjugate to an isometric action on the
  corresponding round, cylindrical or rotationally symmetric cap model. On an irreducible
  aspherical initial manifold the unique surviving component diffeomorphic to it carries the original action up to smooth
  conjugacy (Dinkelbach–Leeb, Lemmas 3.7–3.8, Proposition 4.6, §§5.1–5.3 and Corollary 5.4(ii)).
  The nonequivariant local models, surgery and existence are Poincare3D §§4.1–4.2, 5.1–5.2,
  6.1–6.2 and 7.1–7.2; the equivariant neck, cap and reconstruction statements are targets here.
  For the compact positive-curvature models use RicciFlow §§7.1, 7.3. For the noncompact ones,
  prove that every finite isometric action on a complete connected noncompact manifold of
  strictly positive sectional curvature is smoothly conjugate to its orthogonal action on the tangent space at a
  fixed soul (Dinkelbach–Leeb, Proposition 4.3). Prove also that the restriction of a finite
  isometric action on the round 3-sphere to an invariant smooth closed ball is smoothly conjugate
  to an orthogonal action on the standard ball (their Proposition 2.11).
- Let `ρ_n` be smooth actions of a fixed finite group on open subsets exhausting a Riemannian
  manifold `X`, converging smoothly on compact sets to an isometric action `ρ`. For every compact
  `ρ`-invariant `K ⊆ X`, prove that, for all sufficiently large `n`, there are `ρ_n`-invariant
  neighbourhoods `U_n` of `K` and smooth embeddings `c_n : U_n → X`, tending to the identity
  near `K`, with `c_n ρ_n(h) = ρ(h) c_n` for every `h`. Use the centre of mass of the finitely
  many comparison maps in convex normal balls (Dinkelbach–Leeb, proof of Lemma 4.1, and its
  application in the proof of Theorem 5.5).
- For a finite group acting smoothly on `Σ × [0, 1]`, with `Σ` a closed connected surface, prove
  that a diffeomorphism conjugates the action to a product action, allowing exchange of the two
  boundary components (Meeks–Scott, Theorem 8.1, as used in Dinkelbach–Leeb, proof of Theorem 5.5).

Route for conjugacy: average an initial metric over `H` and run the equivariant surgery flow.
For the irreducible aspherical initial manifold, late components are copies of it or of the
3-sphere and every component after the last surgery is aspherical (SingularRicciFlows §7.2,
items 2–3); so the split-off 3-spheres become extinct, the actions on them are standard, and the
surviving component carries the original action up to conjugacy (Dinkelbach–Leeb, Corollary 5.4).
For closed hyperbolic `N`, the long-time convergence of SingularRicciFlows §7.2, items 4–5,
and the local conjugacy statement above identify the surviving action with an isometric one
(Dinkelbach–Leeb, proof of Theorem H). For nonempty boundary, double `N` along its cusp tori,
run the flow with the `H × ℤ/2` action including the doubling involution; the double is not a
graph manifold, so late slices have nonempty thick part (a closed orientable three-manifold that is
sufficiently locally collapsed is a graph manifold, SingularRicciFlows §7.2, item 6). Use the
incompressible hyperbolic thick pieces and uniqueness of the JSJ decomposition to identify a
hyperbolic core in each half. The same local conjugacy produces an equivariant embedding of a
truncated hyperbolic core into `int N`; the product-action theorem identifies the complementary
torus collars and extends the conjugacy over the ends (Dinkelbach–Leeb, proof of Theorem 5.5).
For nonorientable `N`, apply this to its orientation double cover and the finite group of all lifts
of `H`, then descend the invariant metric. This route uses equivariant Ricci flow; the equivariant
surface theorems alone do not supply it.

**Checks.**
- *Fundamental domains.* For the group `(ℤ/2)^k` of a right-angled pattern, an invariant essential
  torus has as fundamental domain a torus, an annulus with boundary in one mirror or a disc crossing
  four edges (Otal, proof of Proposition 7.5); these are the Euclidean suborbifolds.
- *Equivariance is needed.* Let `H = ℤ/2` act freely on `S × S¹` by `(x, t) ↦ (g x, t + 1/2)`, with
  `g` an involution of the closed surface `S` and `c` an essential simple closed curve with `g c`
  meeting `c` essentially. The vertical torus `c × S¹` is essential and meets its translate
  `g c × S¹`, so not every essential torus is equivariant; the theorem supplies one that is, here
  `c' × S¹` for a curve `c'` with `g c'` equal to `c'` or disjoint from it.
- *One conjugator for the reflection.* On a hyperbolic double let `r` be its isometric
  reflection and let `f` be a diffeomorphism isotopic to the identity. For `ρ(r) = f⁻¹ r f`,
  the metric `f* g` is invariant and the same map `F = f` gives `F ρ(r) F⁻¹ = r` and
  `ρ(r)² = id`; this tests the direction of conjugation and pullback.
- *Seifert fibred manifolds are excluded from the conjugacy.* On `N = S × S¹`, `S` closed of genus
  at least two, let `ℤ/5` act freely in two ways, `k` rotating the circle factor by `k/5`, and by
  `2k/5`. Every element is isotopic to the identity in both actions, but no diffeomorphism
  conjugates them: it would descend to a self-diffeomorphism `F` of the common quotient
  `N/(ℤ/5) ≅ S × S¹` acting by multiplication by `2` on the deck group `ℤ/5`, the quotient of
  `π₁S × ℤ` by `π₁N = π₁S × 5ℤ`, while `F` acts by `±1` on the centre `ℤ` of `π₁S × ℤ`, which maps
  onto that quotient.

*Needs:* GeometricTopology §§7.3, 8.3.1, 8.5.1; Poincare3D §§4.1–4.2, 5.1–5.2, 6.1–6.2,
7.1–7.2; RicciFlow §§7.1, 7.3; SingularRicciFlows §7.2.

### 9.3 Equivariant gluing

Prove: let `(M, P)` and `τ` be as in §9.1, and let a finite group `H` act on `M` by diffeomorphisms,
possibly orientation reversing, preserving `P` and `∂₀M` and commuting with `τ`, with every point
stabilizer generated by reflections; suppose `M` carries a geometrically finite structure on which
`H` acts by isometries. Then `M/τ` carries a complete hyperbolic structure of finite volume with
cusps the image of `P` on which `H` acts by isometries, by an action conjugate to the given one by a
diffeomorphism isotopic to the identity. Route (Otal, *Thurston's hyperbolization of Haken
manifolds*, §8, Fact 8.1 and the proof of the Gluing theorem, written there for `P = ∅` and `H` the
mirror group of a right-angled pattern; the extension to cusps and to other stabilizers generated by
reflections is the roadmap's): define an action of `H` on `Teich(∂₀M)` by `h' = h*` for `h`
preserving orientation and `h' = conj ∘ h*` otherwise; `τσ` commutes with it, since `σ` commutes
with `h*` and the skinning map of `M` with the reversed orientation is the complex conjugate of `σ`
(Otal, Fact 8.1). When not every component of `M` is an interval bundle, the fixed point of §8.3 is
unique and so lies in `Teich(∂₀M)^H`. At that fixed point `H` acts by isometries of the conformal
boundary, which extend to isometries of the Kleinian manifold by injectivity in §5.2, and the
natural extension of the quasiconformal map from the given structure conjugates the two actions of
`H`. The combination of §9.1 builds an `H`-invariant submanifold `N` of the glued pieces on whose
boundary `τ` is realized by an isometry `ℑ` commuting with `H`, and the glued manifold is `N/ℑ`. To
identify `N/ℑ` with `M/τ` equivariantly: if `∂N` is incompressible in `N/ℑ`, the region between `∂N`
and the conformal boundary is an `H`-equivariant product. To see this, first truncate `N` by an
`H`-invariant family of disjoint horoball neighbourhoods of its rank-1 cusps, so that the product
region becomes a compact pair `(S', ∂S') × J`, with `S'` a compact 2-orbifold and `J` an interval,
in which `∂N/H` is a proper incompressible surface separating the ends with the Euler characteristic
of a level; then Stallings' theorem, in its relative form for proper surfaces, makes it a level, so
the isotopy respects the reflector strata. Further, `τ` and `ℑ` are `H`-equivariantly isotopic (the
equivariant Nielsen theorem, deduced as Otal does from the classical one, through §1.4). The
resulting `H`-equivariant homeomorphism `Φ` from `M/τ` to the glued manifold is upgraded to an
equivariant diffeomorphism by the uniqueness of the differentiable structure on the quotient
orbifold (Otal's step, written for `M_S/H`). Otherwise the equivariant Dehn's lemma (§9.2) gives an
`H`-invariant family of compressing discs for `∂N`, and equivariant surgery reaches the first case
after finitely many steps. The conclusion also holds when every component of `M` is an interval
bundle: §§7.4–7.5 give the finite-volume structure, and §9.2 gives an invariant finite-volume
hyperbolic metric for the given action on `M/τ`. Thus the given action itself is isometric for
this metric. If the glued manifold is disconnected, apply §9.2 to each component stabilizer and
transport the invariant metrics around each orbit of components.

**Checks.**
- *Reflection in the double.* For `M = M₁ ⊔ M̄₁` acylindrical, `τ` the identity of `∂M₁`, and
  `H = ℤ/2` exchanging the copies, the `H`-invariant fixed point has `σ(X) = X̄`, the boundary
  groups are Fuchsian, and the involution of the double is the isometric reflection in the totally
  geodesic surface `∂M₁`.
- *Uniqueness is needed.* For identity monodromy on a closed genus-`g` surface, `g ≥ 2`, the
  fixed locus has real dimension `6g − 6`, so the uniqueness argument does not apply.

*Needs:* §§1.4, 5.2, 7.4, 7.5, 8.3, 9.1, 9.2; GeometricTopology §7.3.

### Dependencies

Layers 1, 5, 7, 8; §0.1; GeometricTopology §§7.3, 8.3.1, 8.5.1. Section 9.2 also uses
Poincare3D §§4.1–4.2, 5.1–5.2, 6.1–6.2, 7.1–7.2, RicciFlow §§7.1, 7.3 and
SingularRicciFlows §7.2.

## Layer 10: angled patterns and Kleinian groups with torsion

### 10.1 Angled patterns and their groups

Let `M` be a compact orientable 3-manifold and `T ⊆ ∂M` a compact subsurface. An *angled pattern*
`𝒫` on `(M, T)` (Morgan's *boundary pattern*, §14; the name avoids a clash with the boundary
patterns of Convention 2) consists of a cell decomposition `D` of `∂M ∖ T` dual to a triangulation
of the closed surface obtained by collapsing each boundary circle of `∂M ∖ T` to a point, the
collapsed points being vertices; a subsurface `∂₀𝒫`, a union of faces, the *free part*; and angles
`θ : edges(D) → {π/2, π/3, π/4, …} ∪ {0}`, such that at every vertex the three angles have sum
greater than `π` or are `(0, π/2, π/2)` up to cyclic order, and no edge of `∂₀𝒫` has angle `0`.
The other faces are *mirrors*. For a pared manifold `(M, P)` (in Morgan's sense, Definition 4.8:
Convention 3 without the requirement that every torus component of `∂M` lie in `P`) with an
angled pattern on `(M, P)`, the *parabolic locus* is `P` together with a regular neighbourhood of
the edges of angle `0`. Let `R_𝒫` be the Coxeter group with a generator `r_f` for each mirror `f`
and relations `r_f² = 1` and `(r_f r_{f'})^l = 1` when `f, f'` share an edge of angle `π/l`; let
`R̃_𝒫` be the Coxeter group of the pattern lifted to the universal cover, on which `π₁M` acts; and
`Γ(M, 𝒫) = R̃_𝒫 ⋊ π₁M`, which surjects to `R_𝒫` (Morgan, §14). A *geometric realization* of
`(M, 𝒫)` is a convex hyperbolic structure of finite volume (Morgan, §5: curvature `−1`, locally
convex boundary, every geodesic extending until it meets the boundary) on `M ∖ (P ∪ θ⁻¹(0))` whose
boundary outside `∂₀𝒫` consists of totally geodesic faces realizing the mirrors and meeting at the
angles `θ`.

Prove (Morgan, §14): a geometric realization gives a faithful discrete representation of `Γ(M, 𝒫)`
as a geometrically finite extended Kleinian group preserving a convex `X ⊆ ℍ³` with quotient the
realization; its finite-order elements are the conjugates of elements of the finite groups generated
by the mirrors through one vertex, one edge or one face; and a realization for `𝒫` is one for every
`𝒫₁` that agrees with `𝒫` except that `∂₀𝒫 ⊆ ∂₀𝒫₁`, the freed faces needing only to be locally
convex. Prove **Morgan's Lemma 14.1**: if every finite-order element of `Γ(M, 𝒫)` is conjugate into
the group generated by the mirrors through one vertex or one edge, then `Γ(M, 𝒫)` has a torsion-free
normal subgroup of finite index. Route: represent `R_𝒫` on the real vector space with basis the
mirrors and the bilinear form `f · f = 1`, `f · f' = cos θ(e)` for mirrors sharing the edge `e`
(they share at most one, the decomposition being dual to a triangulation) and `0` otherwise, `r_f`
acting as the reflection orthogonal to `f`; the form is positive definite on the span of the mirrors
through a vertex or an edge, so the composite `Γ(M, 𝒫) → R_𝒫 → GL` is injective on those finite
groups; Selberg's lemma (BallQuotientsAndComplexHyperbolicLattices §6.3) gives a torsion-free normal
subgroup of finite index of the image, and its preimage is torsion free. Morgan states the
hypothesis for reflections and for powers of products of reflections in two adjacent mirrors; the
group at a vertex with angles `(π/2, π/2, π/7)` also contains products of three reflections of order
`14`, which is why the hypothesis is stated here through vertex and edge groups. The form with
`+cos` is used only on vertex and edge groups, where it is positive definite; it does not detect
finiteness of other special subgroups, for which the Tits form is needed.

Prove **Tits' theorem on finite subgroups**, in the form used here: in a Coxeter group `W` with
generating set `S`, possibly infinite, every finite subgroup is conjugate into a finite special
subgroup `W_J`, `J ⊆ S` finite, and `W_J` is finite exactly when the *Tits form* on the span of `J`,
`B(s, s) = 1` and `B(s, s') = −cos(π/m_{ss'})` (`−1` when `m_{ss'} = ∞`), is positive definite.
Route (the roadmap's): a finite subgroup is generated by finitely many words, so it lies in `W_J`
for a finite `J`, and `W_J` is a Coxeter group with the induced presentation; for finite `S`, `W`
acts on the Tits cone in the dual of the Tits representation, the average of an orbit of the finite
subgroup of a point of the open fundamental chamber is a fixed point in the interior of the Tits
cone, and the stabilizer of such a point is a conjugate of a finite special subgroup. (An
alternative route takes a fixed point of the finite group on the CAT(0) Davis complex, by the
Bruhat–Tits fixed point theorem of CATZeroSpaces §4.2, whose cell stabilizers are the conjugates of
the finite special subgroups; it needs Moussong's theorem that the Davis complex is CAT(0).)
Consequently, when `π₁M` is torsion free, the hypothesis of Lemma 14.1 holds as soon as every set of
mirrors of the lifted pattern that pairwise share edges of nonzero angle and generate a finite
Coxeter group consists of the mirrors through one vertex or one edge, or is a single mirror; for
three mirrors with angles `π/l, π/m, π/n` the Tits form is positive definite exactly when
`π/l + π/m + π/n > π`.

For a torsion-free normal subgroup `Γ₀` of finite index, the *mirrored cover* `M̃` is the compact
manifold with fundamental group `Γ₀`, with an action of `Q = Γ(M, 𝒫)/Γ₀` whose quotient is `M` with
the pattern; it generalizes Otal's mirrored and partially mirrored manifolds (*Thurston's
hyperbolization of Haken manifolds*, §7.2) and Davis' reflection cover. Prove that a geometric
realization of `(M, 𝒫)` is the same as a convex hyperbolic structure of finite volume on `M̃`
minus its parabolic locus on which `Q` acts by isometries (Otal, Facts 7.8 and 7.9, right-angled
case: fixed sets of orientation-reversing isometries are totally geodesic and commuting ones meet
orthogonally; with angles `π/l` the fixed planes of `r_f, r_{f'}` meet at angle `π/l`). Prove also
(Morgan, §6, Lemma 6.1 and Corollaries 6.2 and 6.10): a convex hyperbolic structure of finite volume
on a pared `(M, P)` with `π₁M` not virtually abelian is the same as a point of `GF(M, P)` (§5.1),
the structure embedding as a convex submanifold of the Kleinian manifold carrying its fundamental
group. Conversely, cusp truncation of the Kleinian manifold of §0.2 gives the topological pair
`(M, P)`; the convex core itself can be two-dimensional for a Fuchsian group.

**Checks.**
- *Right-angled polyhedra.* For `M` a ball, `P = ∅`, `∂₀𝒫 = ∅` and all angles `π/2`, `D` is the
  boundary of a simple polyhedron and a geometric realization is a right-angled hyperbolic
  polyhedron: the dodecahedron (dual to the icosahedron) has one, the cube (dual to the octahedron)
  has none, the disc separating two opposite faces being a Euclidean square orbifold.
- *Why small triangles.* Three angles `π/7` at a vertex sum to `3π/7 < π`, which the definition
  forbids; replacing the vertex by a small triangle with edges of angle `π/2` gives vertices with
  angles `(π/7, π/2, π/2)`, of sum greater than `π`.
- *The vertex group.* At a vertex with angles `(π/2, π/2, π/7)` the mirrors generate `ℤ/2 × D₇`, of
  order `28`, the stabilizer of a finite vertex of a hyperbolic polyhedron with those dihedral
  angles.
- *The sign of the form.* The three mirrors surrounding a small triangle share, in pairs, the three
  edges of angle `π/7` at its corners; with `+cos(π/7)` off the diagonal their Gram matrix has
  eigenvalues `1 + 2 cos(π/7)` and `1 − cos(π/7)`, all positive, yet they generate the infinite
  `(7, 7, 7)` triangle group. The Tits form `−cos(π/7)` has eigenvalue `1 − 2 cos(π/7) < 0`.

*Needs:* §§0.1, 5.1; BallQuotientsAndComplexHyperbolicLattices §6.3; CATZeroSpaces §4.2.

### 10.2 Andreev's theorem

Prove **Andreev's theorem** in Morgan's form (Theorem 15.1 and Corollary 15.2; Andreev, *On convex
polyhedra in Lobachevskii spaces* and *On convex polyhedra of finite volume in Lobachevskii space*,
Math. USSR Sb. 10 and 12 (1970); the corrected proof of the compact case by Roeder, Hubbard and
Dunbar, *Andreev's theorem on hyperbolic polyhedra*, Ann. Inst. Fourier 57 (2007)). Let `τ` be a
triangulation of `S²`, not the boundary of a tetrahedron, and `θ : E(τ) → [0, π/2]`, such that (a)
three edges forming a closed loop with angle sum at least `π` bound a 2-simplex of `τ`, (b) four
edges of angle `π/2` forming a closed loop bound the union of two adjacent 2-simplices, and (c) at
a vertex `v` of degree four, with neighbours `w₁, w₂, w₃, w₄` in cyclic order, neither the six edges
`vw₁, vw₃, w₁w₂, w₂w₃, w₃w₄, w₄w₁` nor the six edges `vw₂, vw₄, w₁w₂, w₂w₃, w₃w₄, w₄w₁` all have
angle `π/2`. Condition (a) with its equality case and condition (c) are Andreev's conditions on
prismatic 3-circuits and on four-sided faces (Roeder–Hubbard–Dunbar, Theorem 1.4, conditions 3
and 5, the angles being at most `π/2`); given (a) and (b), (c) can fail only when `τ` is the
triangular bipyramid, the polyhedron being a triangular prism (their Proposition 1.5; here the loop
`w₁w₂w₃w₄` has four edges of angle `π/2` and bounds the four 2-simplices at `v`, so by (b) the
other side is two adjacent 2-simplices). Then
`τ` is realized as a geodesic triangulation of `S²` with a circle centred at each vertex, the
circles at the ends of an edge `e` meeting at angle `θ(e)`, unique up to Möbius transformations
(Theorem 15.1). If moreover the three angles of every 2-simplex have sum greater than `π` or are
`(0, π/2, π/2)`, the ball `B³` with the angled pattern dual to `(τ, θ)` has a geometric realization,
unique up to isometry (Corollary 15.2). Route for the corollary (Morgan): realize the circles on the
sphere at infinity and take the complement in `ℍ³` of the open half-spaces bounded by their planes.
Route for the theorem: Morgan places its proof in Thurston, *The geometry and topology of
three-manifolds*, Chapter 13, but the notes do not prove it. They state Andreev's theorem in
orbifold form (Theorem 13.6.1, p. 13.44: a Haken orbifold with underlying space `D³` and all of
`∂D³` mirrored is hyperbolic if and only if it has no incompressible Euclidean suborbifold, with a
part (b) for deleted vertices with Euclidean links and complete finite volume), derive circle
packings from it (Corollaries 13.6.2 and 13.6.3, pp. 13.44–13.47), and announce that 13.6.1 is
proved in the notes' §13.7 ("§??" at p. 13.44, and p. 13.49); that section proves only the case
`χ(S) ≤ 0` of its Theorem 13.7.1, concluding with 13.6.4 and 13.6.5 but not 13.6.1 (p. 13.60). The
route here is therefore Roeder, Hubbard and Dunbar for the compact case and Andreev's second paper
for ideal vertices; adapting Thurston's radii method to `S²`, where the radii are determined only up
to Möbius transformations, is not carried out in the notes.

**Checks.**
- *Prismatic circuits.* For all angles `π/2`, (a) and (b) are the absence of prismatic 3- and
  4-circuits; the cube and the pentagonal prism fail (b), consistently with the nonexistence of
  right-angled hyperbolic cubes and pentagonal prisms, and the dodecahedron passes.
- *The tetrahedron.* A right-angled tetrahedron would have faces with three right angles, of area
  `π − 3π/2 < 0`; the hypothesis excludes it.
- *Ideal vertices.* An edge of angle `0` is a pair of tangent circles, an ideal vertex of the
  polyhedron, a rank-two cusp of the reflection group; the vertex condition `(0, π/2, π/2)` is the
  link of such a vertex.
- *The equality case and four-sided faces.* Let `τ` be the triangular bipyramid with poles `p, q`
  and equator `x, y, z`. With `2π/5` on the six edges at the poles and `π/2, π/4, π/4` on
  `xy, yz, zx`, the 2-simplices have angle sums `13π/10` and `21π/20`, and (b) and (c) hold, but the
  equator has angle sum exactly `π`, against (a): the planes of `x, y, z` meet at one point at
  infinity, an ideal vertex the pattern does not have, so there is no realization. With `π/2` on the
  six edges at the poles and `π/2, π/4, π/5` on the equator, (a), (b) and the vertex condition hold
  (equator sum `19π/20`; 2-simplex sums `3π/2`, `5π/4`, `6π/5`), but (c) fails at `x` and there is
  no realization: a plane orthogonal to both end planes contains their common perpendicular, or is
  orthogonal to their common line, or is a vertical plane perpendicular to both when they meet at
  `∞`, and no three such planes meet pairwise in three distinct lines, as `x, y, z` must.

*Needs:* §10.1.

### 10.3 Patterns of circles on surfaces

Prove Morgan's **Theorem 15.3**, the analogue of Andreev's theorem for surfaces of negative Euler
characteristic. Let `S` be a closed surface `Ŝ` minus finitely many points, `χ(S) < 0`, `τ` a
triangulation of `Ŝ` with every point of `Ŝ ∖ S` a vertex, and `θ : edges(τ) → [0, π/2]` such that
three edges forming a loop null-homotopic in `Ŝ` with angle sum at least `π` bound a 2-simplex,
and four edges of angle `π/2` forming a loop null-homotopic in `Ŝ` bound two adjacent 2-simplices
(loops through the vertices at the punctures are loops in `Ŝ`, not in `S`). Then there is a complete
hyperbolic structure on `S` and a geodesic triangulation `τ'` of `S`, with vertices at infinity at
the punctures, the image of `τ` under a homeomorphism properly homotopic to the identity, carrying
on the universal cover an equivariant family of circles centred at the vertices, those at the ends
of an edge `e` meeting at angle `θ(e)` (circles centred at infinity being horocycles); the solution
is unique up to isometry homotopic to the identity. Deduce **Corollary 15.4**: if moreover the
angles of every 2-simplex have sum greater than `π` or are `(0, π/2, π/2)`, then `S × [0, 1]` has a
convex hyperbolic structure of finite volume, totally geodesic on `S × {0}` and realizing the dual
angled pattern on `S × {1}`, unique up to isometry. Route for the corollary (Morgan): take the
Fuchsian group of the structure, realize the circles equivariantly on the upper hemisphere at
infinity, and cut out the region bounded below by the equatorial plane and above by the planes of
the circles. For `S = Ŝ` closed this is Thurston's **Theorem 13.7.1** (*The geometry and topology of
three-manifolds*, §13.7, pp. 13.51–13.52), stated there for `χ(S) ≤ 0` and a cell division into
triangles and quadrangles, whose hypothesis (ii) likewise covers three edges with angle sum equal
to `π`; Corollary 15.4 for closed `S` is Thurston's Theorem 13.6.5 (p. 13.48), which
allows vertices of `M² × 0` with Euclidean links deleted, that is, edges of angle `0`. Route for the
closed case (Thurston, pp. 13.52–13.60): split each quadrangle by an edge of angle `0`; for radii
`R ∈ ℝ₊^V` build a hyperbolic cone metric on `S` from the triangles of centres given by **Lemma
13.7.2** (three circles with given radii meeting at given angles in `[0, π/2]` exist, unique up to
isometry, the distance `l_k` between the centres of the two circles meeting at angle `θ_k` lying in
`(max(R_i, R_j), R_i + R_j]`); let `F(R)(v)` be the curvature `2π − (cone angle)` at `v`; restrict
to the simplex `Δ` of radii of total area `2π|χ(S)|`, which meets every ray once by **Lemma 13.7.3**
(shrinking one radius at fixed angles moves its centre into the triangle of centres, so
`∂α₁/∂R₁ < 0` and `∂α₂/∂R₁, ∂α₃/∂R₁ > 0`); `F` is injective on `Δ` by Gauss–Bonnet on a
neighbourhood of the subcomplex spanned by the vertices whose radius decreases; and as the radii of
a set `V₀` tend to `0`, Gauss–Bonnet gives
`lim Σ_{v ∈ V₀} κ(v) = −Σ_{e ∈ L(τ_{V₀})} (π − θ(e)) + 2πχ(S_{V₀})`, negative by hypotheses (ii) and
(iii) when the link has length `3` or `4`, so `F(Δ)` is the interior of the polyhedron cut out by
these inequalities and contains `0`. The uniqueness is the injectivity of `F`.

The notes treat closed surfaces only: vertices at punctures, needed for surfaces with punctures at a
parabolic locus, do not occur in the notes' §13.7, and Corollary 13.7.4 (p. 13.61) extends 13.6.4
and 13.6.5 to compact orbifolds, not to punctured surfaces. The roadmap's step for them, assuming no
edge of `τ` joins two points of `Ŝ ∖ S`: give each puncture vertex the radius `∞`, its circle a
horocycle, so that a triangle with one such vertex is a hyperbolic triangle with one ideal vertex,
determined by the two finite radii and the angles; the analogue of Lemma 13.7.2 is that the signed
distances `d₂, d₃` of the two finite centres from the horocycle satisfy `|d₂ − d₃| < l₁`, `l₁` the
finite side, and must be proved, as must the analogue of Lemma 13.7.3. The horocycle of a puncture
vertex sits at the same place on each edge from it, being determined by the angle and the radius at
the other end, so the horocyclic arcs close up and the cusp is complete. The unknowns are the radii
at the finite vertices, and the injectivity and boundary arguments above run over finite vertices
only, the links `L(τ_{V₀})` now possibly passing through puncture vertices, which is why the
hypotheses concern loops null-homotopic in `Ŝ`.

**Checks.**
- *Pants.* For `S` a thrice-punctured sphere the theorem applies to any fine triangulation; the
  pants face that cannot be mirrored as a whole (a right-angled reflection orbifold over
  `P₀ × [0, 1]` with both ends mirror has Davis cover `P₀ × S¹`) is realized here as a union of many
  small mirrors.
- *The torus is excluded.* For `χ(S) = 0` the circle patterns are Euclidean and `S × [0, 1]` has no
  convex hyperbolic structure with a totally geodesic end.

*Needs:* §§1.1, 10.1, 10.2.

### 10.4 Gluing geometric realizations

Let `(M, P)` be a pared manifold with angled pattern `𝒫` and `∂₀𝒫 = Z₀ ⊔ Z₁`, and `φ : Z₀ → Z₁` an
isomorphism of the surfaces with the induced patterns on their boundaries (the vertices on `∂Zᵢ`
lying on two mirrors, labelled with the angle of the edge between them), such that the glued cell
decomposition of `∂M' ∖ P'`, for `M' = M/φ`, is dual to a triangulation; call the result `(M', P')`
with pattern `𝒫'`, `∂₀𝒫' = ∅` (Morgan, §14, gluing data). Each `Zᵢ` with its pattern has a group
`Γ(Zᵢ)`, generated by reflections in the boundary edges of its universal cover and by `π₁Zᵢ`,
mapping to `Γ(M, 𝒫)`; it has *no accidental parabolics* when every subgroup whose image is
peripheral in `Γ(M, 𝒫)` is peripheral in `Γ(Zᵢ)`. Prove Morgan's **Theorem 14.2**: if `(M, 𝒫)` has a
geometric realization, then so does `(M', 𝒫')` provided (1) each `Γ(Zᵢ) → Γ(M, 𝒫)` is injective
without accidental parabolics, (2) every noncyclic abelian subgroup of `Γ(M', 𝒫')` is peripheral,
and (3) if `p₀` is a nontrivial peripheral subgroup and `a p₀ a⁻¹` is peripheral, then `⟨a, p₀⟩` is
peripheral. Route (Morgan): by (1) and the Kurosh subgroup theorem the finite-order elements of the
amalgam or HNN extension `Γ(M', 𝒫')` are those of `Γ(M, 𝒫)`; the form of the Kurosh theorem used is
that a finite subgroup fixes a vertex of the Bass–Serre tree (FreeGroupsAndLimitGroups §4.7 for the
tree, §4.9 for the fixed vertex: a finite-order element is elliptic, and a finitely generated group
of elliptic elements fixes a vertex), so is conjugate into `Γ(M, 𝒫)`. Lemma 14.1 (§10.1) then gives
a torsion-free normal subgroup `Γ₀'` of finite index; the mirrored cover `M̃'` is the mirrored cover
`M̃` of `M` glued along the preimages of `Z₀, Z₁`, which are whole boundary components of `M̃` minus
its parabolic locus; `M̃` is geometrically finite from the realization, the glued pair is pared by
(2) and (3) (they pass to the finite-index subgroup `π₁M̃'`) and irreducible, and the preimage of
`Z₀` is superincompressible by (1); so §9.1 glues `M̃` to a finite-volume structure on `M̃'`,
and §9.3, with `H = Q` acting isometrically on the realization of `M̃` and commuting with the
gluing, makes the action of `Q` isometric and conjugate to the given one, so the quotient realizes
`𝒫'`. Morgan gives no argument for this last identification; §9.3 supplies it. This is
**Thurston's orbifold trick** (McMullen, *Iteration on Teichmüller space*, the paragraph before
Theorem 1.1; Kent, *Skinning maps*, introduction): the gluing along the subsurfaces `Z₀, Z₁` of `∂M`
becomes a gluing along entire boundary components of `M̃`.

Prove Morgan's **Proposition 14.3**: (1) holds for `Zᵢ` if (a) `π₁Zᵢ → π₁M` is injective without
accidental parabolics, (b) every mirror outside `Zᵢ` meets each component of the preimage of `Zᵢ` in
the universal cover in a connected set, and (c) two adjacent mirrors outside `Zᵢ` meeting the same
component of that preimage share a vertex on it. Route (Morgan, using a geometric realization, the
only case needed): in the cover `Ñ` of the realization given by a torsion-free `Γ₀`, a compressing
disc or an annulus to the parabolic locus may be chosen invariant under `Q` (§9.2); its image in the
realization is a disc with boundary in `Zᵢ`, or a disc meeting `Zᵢ` in an arc and the rest of the
boundary in an arc crossing at most one edge, or, for an annulus to the parabolic locus, an annulus
or a disc whose quotient boundary runs alternately along `Zᵢ`, mirrors and the parabolic locus
(the roadmap's list of the cases of Morgan's Figure 14.10); (a)–(c) make each of these trivial.

**Checks.**
- *No pattern.* With `𝒫` having no mirrors and `∂M = P ∪ Z₀ ∪ Z₁`, `Q` is trivial and Theorem 14.2
  is §9.1 for the gluing of `Z₀` to `Z₁`.
- *Subsurfaces become components.* For `M` a ball with a fine pattern and `Z₀, Z₁` two discs of its
  boundary, `M̃` is a manifold whose boundary minus the parabolic locus is exactly the union of
  the translates of `Z₀` and `Z₁`; §9.1 does not apply to the ball itself, where the discs are
  proper subsurfaces of `∂M`.
- *Accidental parabolics.* If `Z₀` contained a curve homotopic in `M` into `P` but not into `∂Z₀`,
  the glued manifold would contain an essential cylinder, a failure of (2) or (3); hypothesis (1)
  excludes it.

*Needs:* §§9.1, 9.2, 9.3, 10.1; FreeGroupsAndLimitGroups §§4.7, 4.9.

### Dependencies

Layers 1, 5, 9; §0.1; BallQuotientsAndComplexHyperbolicLattices §6.3; CATZeroSpaces §4.2;
FreeGroupsAndLimitGroups §§4.7, 4.9.

## Layer 11: induction over a hierarchy

### 11.1 Hierarchies of pared manifolds

A surface `(X, ∂X) ⊆ (M, ∂M)` is *superincompressible* (Morgan, Definition 4.3) if it is a disc with
`∂X` essential in `∂M`, or connected, not simply connected and without compressing discs, boundary
compressing discs or compressing annuli (Definition 4.1: annuli joining an essential curve of `X`,
not isotopic in `X` to `∂X`, to `∂M`). Prove Morgan's **Lemma 4.2** (for `∂M` incompressible and `M`
not a ball, a homologically nontrivial connected surface of maximal Euler characteristic and then
minimal genus is superincompressible, by cut and paste), **Theorem 4.4** (every compact irreducible
`M` with `∂M ≠ ∅`, not a ball, has a superincompressible surface: Lemma 4.2, or a compressing disc
of `∂M` by Dehn's lemma) and **Proposition 4.5** (a surface without compressing discs and annuli is
`π₁`-injective, and a loop of it freely homotopic into `∂M` is freely homotopic into `∂X`), and
**Proposition 4.7**: the pieces of a sequence of cuts along superincompressible surfaces starting
from an atoroidal manifold are irreducible and atoroidal. Morgan's Theorem 4.6 (Waldhausen, *On
irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968), not reproduced by
Morgan) says that every such sequence of cuts of a compact irreducible Haken manifold terminates in
a union of balls; only the existence of one terminating sequence is used below, and that weaker
statement is the target here, in the pared form stated at the end of this section.

During the induction a *pared manifold* is one in Morgan's sense (Definition 4.8): Convention 3
without the requirement that every torus component of `∂M` lie in `P`; a pared manifold of
Convention 3 is one in Morgan's sense. A superincompressible `Z` in a pared `(M', P')` is put in the
position of **Condition 4.9**: (a) `∂Z` transverse to `∂P'`, (b) `#(∂Z ∩ ∂P')` minimal in the
isotopy class, and (c) every component of `∂Z` isotopic into `P'` lying in `P'`. Prove that cutting
`(M', P')` along such a `Z` gives a pared `(M, P)`, `P` the annuli and tori of the image of `P'`
(Morgan, after Condition 4.9, without details; route, the roadmap's: tori and cylinders
of `M` are homotoped in `M'` into `P'`, and the homotopies, made transverse to `Z`, are cleared of
intersection curves by the incompressibility of `Z` and the absence of compressing annuli; the
tracks of the boundary curves in `P'` cross `∂Z ∩ P'`, and clearing them uses (b), so that no arc of
`∂Z ∩ P'` is inessential, and (c), without which a curve of `∂Z` parallel into `P'` leaves an
annulus component of `∂₀M` between it and `P'`). Prove Morgan's **Lemma 4.10**: a connected pared
`(M, P)` is a ball with `P = ∅`, a solid torus with `P` empty or one annulus, `T² × [0, 1]` with
`P = T² × {1}`, or every component of `∂₀M` has negative Euler characteristic. A *hierarchy* of a
pared Haken `(M, P)` is a sequence `(M, P) = (M₀, P₀), (M₁, P₁), …, (M_n, P_n)`, each obtained from
the previous one by cutting along a superincompressible surface in the position of Condition 4.9,
ending with a union of balls with empty parabolic locus. Prove that every pared Haken `(M, P)` with
`∂M ≠ ∅` has a hierarchy, each cut chosen by Theorem 4.4. Route (the roadmap's, on the model of
Haken's argument in Hempel, *3-Manifolds*, Chapter 13): (A) while `∂M` is compressible, cut along a
compressing disc in the position of Condition 4.9; this lowers the sum over the components of `∂M`
of the squared genus, a non-separating `∂D` lowering the genus of its component by one and a
separating essential one splitting it as `g₁ + g₂` with `g₁, g₂ ≥ 1`; (B) when `∂M` is
incompressible, cut along a surface of Lemma 4.2 taken normal of least weight with respect to a
fixed triangulation of `M₀` and the cell structures it induces on the pieces. Termination of (B)
uses the normal-surface complexity of GeometricTopology §8.3.1, item 1, and needs two steps of the
roadmap's own beyond that item: the complexity decreases under every cut along a least-weight
essential normal surface, not only along the cuts of that item's own hierarchies, and it does not
increase under the disc cuts of (A), so that the two combine lexicographically. A
superincompressible surface that is not a disc is essential when `∂M` is incompressible, so (B) cuts
along essential surfaces.

**Checks.**
- *Knot exteriors.* For a hyperbolic knot exterior with its torus parabolic, a minimal-genus Seifert
  surface is superincompressible; cutting turns the torus into an annulus of `P` joining the two
  copies of the surface.
- *The `T² × I` piece.* `(T² × [0, 1]) ♮ (S¹ × D²)` with `P = T² × {0}` is pared and Haken; cutting
  along the compressing disc of the boundary sum leaves `T² × [0, 1]` with `P = T² × {0}` and a
  solid torus, the third and second cases of Lemma 4.10, which is why the induction uses Morgan's
  definition.
- *Handlebodies.* For a genus-two handlebody the superincompressible surfaces are essential discs.
  If the first disc is non-separating, two cuts reach a ball; if it is separating, it leaves two
  solid tori and three cuts are needed. Both orders lower the sum of squared genera, `4` to `1` to
  `0` and `4` to `2` to `1` to `0`.

*Needs:* GeometricTopology §8.3.1.

### 11.2 Fine angled patterns

Let `(M', P')` be a pared manifold. Build Morgan's pattern `𝒫'` (§16): take a simplicial
triangulation `τ₀` of the closed surface obtained from `∂₀M'` by collapsing its boundary circles,
with the collapsed points as vertices and **no edge joining two collapsed points** (for instance a
barycentric subdivision of any triangulation having them as vertices, in which two original vertices
are never adjacent); take the dual decomposition, replace each of its vertices by a small triangle,
and label the original edges `π/7` and the edges of the small triangles `π/2`; `∂₀𝒫' = ∅`. The faces
dual to the collapsed points are annuli, each with one boundary circle on `∂P'`; write `c_a` for the
core of the annular face dual to the collapsed point `a`. Prove **Lemma 16.1** in the following
corrected form: (a) a loop in `∂M' ∖ P'`, null-homotopic in `M'`, crossing exactly three edges has
angle sum less than `π` or bounds a disc containing one vertex; (b) the vertex condition of §10.1
holds; (c) a loop null-homotopic in `M'` crossing exactly four edges of angle `π/2` bounds a disc
containing exactly one edge of the decomposition, the four crossed edges being the other edges at
its two endpoints. Route (the roadmap's): a loop crossing three edges with angle sum greater than
`π` crosses two edges of a small triangle `T` and the edge of angle `π/7` at a corner of `T`, so it
runs through `T` and the two faces `F_a, F_b` at that corner; since `a, b` are not both collapsed
points, at most one of these faces is an annulus, and the loop is homotopic in `∂M' ∖ P'` to `c_a^k`
times the corner loop; the corner loop bounds a disc and `c_a` has infinite order in `π₁M'` (`P'`
being incompressible), so a loop null-homotopic in `M'` has `k = 0`; (c) is the same argument for
the loop through two small triangles and the faces at the ends of one edge of angle `π/7`. Morgan
states (a) and (c) for every loop, without the restriction on `τ₀` (Morgan, Figure 16.2, where the
check is left to the reader); as stated there they are false (Check below). Prove
**Proposition 16.2**: for a pared `(M', P')` with a pattern satisfying (a)–(c), every noncyclic
abelian subgroup of `Γ(M', 𝒫')` is peripheral, and `⟨a, p₀⟩` is peripheral whenever `p₀` and
`a p₀ a⁻¹` are. Route (Morgan): Lemma 14.1 (§10.1, its hypothesis by (a) and Tits' theorem, the
loops through pairwise adjacent mirrors of the lifted pattern being null-homotopic in `M'`) gives a
torsion-free normal `Γ₀` of finite index; the conclusions say that the mirrored cover `(M̃', P̃')`
is pared; an essential torus or annulus of it may be taken `Q`-invariant (§9.2). Its quotient pieces
are a torus, an annulus with boundary in one mirror or in `P'`, a disc crossing three or four edges,
a Möbius band with boundary in a mirror or in `P'`, or a disc whose boundary has arcs in `P'` (a
rectangle with sides alternately in `P'` and in mirrors, or a triangle with one side in `P'`). The
torus, the annuli and the discs crossing three or four edges are excluded by (a)–(c) and the pared
conditions on `(M', P')`; the Möbius bands and the discs with arcs in `P'` are excluded not by
(a)–(c) but by the annular faces along `∂P'` and the pared conditions (the roadmap's case analysis).

Let `Z` be a superincompressible surface of `(M', P')` in the position of Condition 4.9, isotoped to
cross the minimal number of edges of `𝒫'`, and `(M, P)` the cut pared manifold. Extend `𝒫'` to a
pattern `𝒫` on `(M, P)` (Morgan, §16, Figures 16.3 and 16.4): over the discs into which the cut
annuli of `P'` fall, and over the two copies `Z₀, Z₁` of `Z` by an `φ`-equivariant cell structure
dual to a triangulation, again with no edge joining two collapsed points, interior vertices replaced
by small triangles, at least six faces on each component of `Zᵢ`, edges on `∂Zᵢ` labelled `π/2`, the
other original edges `π/7` and those of the small triangles `π/2`. Let `𝒫₀` be `𝒫` with
`∂₀𝒫₀ = Z₀ ⊔ Z₁`. Prove **Lemma 16.3**: `𝒫` satisfies Lemma 16.1 (a)–(c) in the corrected form
above, and `Z₀, Z₁` satisfy Proposition 14.3 (a)–(c) in `(M, 𝒫₀)`, (b) and (c) by the minimality of
the crossings. Deduce **Corollary 16.4**: if `(M, 𝒫)` has a geometric realization, so does
`(M', 𝒫')`. Route: freeing `Z₀, Z₁` gives one of `(M, 𝒫₀)` (§10.1), and Theorem 14.2 (§10.4)
applies, its hypothesis (1) by Proposition 14.3 and Lemma 16.3, (2) and (3) by Proposition 16.2.

**Checks.**
- *Angle sums.* With labels `π/7` and `π/2`, three edges have sum greater than `π` only if at least
  two are `π/2`. The loop around a corner of a small triangle crosses two edges of angle `π/2` and
  one of angle `π/7`, of sum `8π/7 > π`, and bounds a disc with one vertex; the loop around a
  whole small triangle crosses three edges of angle `π/7`, of sum `3π/7 < π`.
- *Morgan's Lemma 16.1 needs the correction.* Let `M'` be the genus-two handlebody `V₁ ♮ V₂`, `D`
  the separating disc, and `P'` a longitudinal annulus `A` in `∂V₁`; `(M', P')` is pared and Haken.
  The `V₁` side of `∂₀M'` is a pair of pants with boundary `a, b, ∂D`, `a, b` the circles of `∂A`.
  If `τ₀` has an edge joining the collapsed points `a` and `b`, the loop that winds once around `a`
  in its annular face, crosses the dual edge into the face of `b`, winds around `b` and returns
  through the small triangle crosses exactly three edges with angle sum `8π/7` and is isotopic to
  `∂D`. Then `D` is a reflector disc with corners `(2, 2, 7)`, a spherical 2-orbifold bounding no
  ball quotient (both sides are solid tori), so `(M', 𝒫')` has no geometric realization. Morgan's
  wording of (a) allows this `τ₀`; even without that edge, a loop winding around a puncture inside
  one annular face crosses three edges with sum `8π/7` and bounds no disc in `∂M' ∖ P'`, which is
  why (a) and (c) are stated for loops null-homotopic in `M'`.
- *The pentagonal prism.* A face with five corners never needs to be mirrored as a whole: the cut
  faces `Z₀, Z₁` are subdivided by `𝒫` into many small faces, and the obstruction of a square
  through top, bottom and two sides does not arise.

*Needs:* §§9.2, 10.1, 10.4, 11.1.

### 11.3 Realizing the cut manifold

Prove: in the situation of §11.2, if the pared `(M, P)` has a convex hyperbolic structure of finite
volume, then `(M, 𝒫)` has a geometric realization (Morgan, §16). Route, one component at a time:

- a ball: Lemma 16.1 and Andreev's theorem (§10.2), whose condition (c) holds because the pattern
  has more than five faces, so that its dual triangulation is not the triangular bipyramid: a ball
  met by `Z` carries a whole component of `Z₀` or `Z₁` (at least six faces, §11.2), and a ball not
  met by `Z` carries the fine pattern of a simplicial triangulation of `S²` (at least four faces and
  four small triangles);
- a solid torus: cut along a meridian disc in the position of Condition 4.9 crossing the minimal
  number of edges, extend the pattern, realize the ball and apply Corollary 16.4;
- `T² × [0, 1]` with `P` one boundary torus: cut along an essential annulus joining the two boundary
  tori, leaving a solid torus;
- otherwise every component of `∂₀M` has negative Euler characteristic (Lemma 4.10); cut along a
  maximal family of disjoint compressing discs of `∂₀M` and essential annuli from `∂₀M` to `P`, each
  in the position of Condition 4.9, extend the patterns, and reassemble by Corollary 16.4. The new
  pieces are of the kinds above or satisfy **16.5**: every component of `∂₀M` has negative Euler
  characteristic, is incompressible and has no accidental parabolics. Such a piece has a convex
  hyperbolic structure of finite volume, the restriction of the structure of `(M, P)` to a finitely
  generated subgroup being geometrically finite (Morgan, Proposition 7.1;
  §0.6), with parabolic locus `P`.

Prove Morgan's **Theorem 16.6**: a pared `(M, P)` satisfying 16.5, with a convex hyperbolic
structure of finite volume and a pattern `𝒫` satisfying Lemma 16.1 (a)–(c), has a geometric
realization. Route (Morgan): Corollary 15.4 (§10.3) gives a convex structure on `∂₀M × [0, 1]`
realizing `𝒫` on `∂₀M × {1}` and totally geodesic on `∂₀M × {0}`; the components of `∂₀M` are
quasi-Fuchsian in the structure of `(M, P)` (§5.5, Morgan's Proposition 7.2 and Corollary 7.3);
gluing `∂₀M × {0}` to `∂₀M` is a gluing problem satisfying the hypotheses of Theorem 14.2 (§10.4),
and its solution is a geometric realization of `(M, 𝒫)`.

**Checks.**
- *Products.* For `(S̄ × [0, 1], ∂S̄ × [0, 1])` with patterns on both ends, Theorem 16.6 glues two
  copies of Corollary 15.4's products to the quasi-Fuchsian manifold; the mirrored cover is then an
  interval bundle glued to interval bundles, and the fibred clause of §9.3 applies.
- *Compressible boundary.* A handlebody with its boundary patterned is cut along meridian discs to
  a patterned ball, realized by Andreev's theorem and reglued by Corollary 16.4, without any
  convex structure from the induction being used.

*Needs:* §§0.6, 5.5, 10.2, 10.3, 10.4, 11.1, 11.2.

### 11.4 Thurston's theorem for pared manifolds

Prove **Thurston's hyperbolization theorem for pared manifolds** in Morgan's form (Theorems A' and
B', §§5–6): every Haken pared manifold `(M, P)` has a convex hyperbolic structure of finite volume;
equivalently, there is a geometrically finite complete hyperbolic manifold `N = ℍ³/Γ` whose
Kleinian manifold `(ℍ³ ∪ Ω(Γ))/Γ`, after cusp truncation as in §0.2, gives a compact pair
`(N₀, P_N)` homeomorphic to `(M, P)`, with `P_N` the truncation annuli and tori. Deduce: for
`(M, P)` pared (Convention 3) with `M` Haken and `π₁M` not virtually abelian, `GF(M, P) ≠ ∅` (§10.1), and `GF(M, P) ≅ Teich(∂₀M)` when `∂₀M` is
incompressible (§5.2). Route (Morgan, §16): fix a hierarchy `(M₀, P₀), …, (M_n, P_n)` (§11.1); the
balls `(M_n, ∅)` have convex structures; for the step from `i + 1` to `i`, give `(M_i, P_i)` the
fine pattern `𝒫'` of §11.2 and cut along the surface `Z_i` of the hierarchy, isotoped to cross the
minimal number of edges; `(M_{i+1}, P_{i+1})` has a convex structure by induction, §11.3 realizes
the extended pattern `𝒫`, and Corollary 16.4 realizes `(M_i, 𝒫')`. A realization of `𝒫'`, all of
whose angles are positive and whose faces are totally geodesic, is in particular a convex hyperbolic
structure of finite volume on `(M_i, P_i)`.

**Checks.**
- *Interval bundles.* `(S̄ × [0, 1], ∂S̄ × [0, 1])` is pared, and `GF = QF(S)` (§5.3); for `S̄` a
  pair of pants this is a point, reached through a hierarchy of vertical discs.
- *Seifert fibred spaces are not pared.* For `S̄ × S¹` with `S̄` a pair of pants and `P = ∂`, the
  vertical annulus over an essential arc joining two boundary components has boundary in `P` and is
  not homotopic into `P`; the theorem does not apply, and `S̄ × S¹` has no finite-volume hyperbolic
  structure.
- *Trefoil exterior.* With `P = ∂M`, the cabling annulus violates the annulus condition; the
  trefoil exterior is not hyperbolic.

*Needs:* §§5.2, 5.3, 10.1, 11.1, 11.2, 11.3.

### 11.5 Closed Haken manifolds

Prove **Thurston's hyperbolization theorem for closed Haken manifolds** (`Suggested.lean`:
`isHyperbolic_of_isClosedHaken`): a closed connected orientable Haken 3-manifold that is atoroidal
and not Seifert fibred carries a hyperbolic metric for its given smooth structure, unique up to
isometry; and a closed connected orientable Haken 3-manifold is hyperbolic exactly when `π₁M`
contains no `ℤ²` (`isHyperbolic_iff_noZSq_of_isClosedHaken`). Route: `π₁M` contains no `ℤ²` by the
torus theorem for Haken manifolds (§0.8), so `(M, ∅)`
is pared (the annulus condition being vacuous), and §11.4 (Morgan's Theorem A') gives a convex
hyperbolic structure, a closed hyperbolic manifold homeomorphic to `M`; GeometricTopology §11.2
turns the homeomorphism into a diffeomorphism, and Mostow rigidity (GeometricTopology §7.2) gives
uniqueness. Concretely the first step of the hierarchy cuts `M` along a closed incompressible
surface `S`, the pattern on `M` is empty, and Theorem 14.2 is §9.1 with trivial `Q`: `M ∖∖ S` is
glued by McMullen's theorem when it is not an interval bundle; if it is a product, `M` fibres with
pseudo-Anosov monodromy (§2.5) and §7.4 applies; if it is a union of twisted interval bundles, §7.5.
Conversely a closed hyperbolic manifold has no `ℤ²` (GeometricTopology §7.2). This is the form that
SuturedManifoldsAndTautFoliations §9.6 uses, which GeometrizationAndItsConsequences §3.5 derives
through Ricci flow.

**Checks.**
- *Small Seifert spaces.* The Seifert fibred space over `S²(3, 6, 6)` with invariants
  `b = −1`, `(3, 2), (6, 1), (6, 1)` has Euler number
  `e = −(−1 + 2/3 + 1/6 + 1/6) = 0` and base orbifold Euler characteristic
  `−1 + 1/3 + 1/6 + 1/6 = −1/3`. Its degree-six horizontal surface has
  `χ = 6(−1/3) = −2`; it is a genus-two surface bundle with periodic monodromy:
  closed, Haken, atoroidal in the embedded sense and not hyperbolic. It is excluded by "not Seifert
  fibred", and in the `ℤ²` form by the `ℤ²` generated by
  the fibre and a lift of an infinite-order element of the base orbifold group.
- *Non-Haken manifolds.* The Weeks manifold is closed hyperbolic and not Haken; the theorem does not
  reach it, and GeometrizationAndItsConsequences §3.5 does.
- *Toroidal manifolds.* A torus bundle with Anosov monodromy is Haken and toroidal; it is a Sol
  manifold, not hyperbolic.

*Needs:* §§0.8, 2.5, 7.4, 7.5, 9.1, 11.4;
GeometricTopology §§7.2, 11.2.

### 11.6 Torus boundary

Prove **Thurston's hyperbolization theorem with torus boundary** (`Suggested.lean`:
`isFiniteVolumeHyperbolic_of_hasTorusEnds`): a noncompact torus-ended connected orientable
irreducible 3-manifold `N` that is atoroidal and not Seifert fibred carries a complete hyperbolic
metric of finite volume, unique up to isometry; equivalently, so does the interior of a compact
connected orientable irreducible `M` with nonempty boundary a union of tori, atoroidal and not
Seifert fibred (Morgan's Theorem B). Route: a compact core `M` of `N` (§0.7) is irreducible, every
incompressible torus of `M` is parallel into `∂M`, and `M` is not Seifert fibred, with nonempty torus
boundary; so it is not a solid torus, its boundary is incompressible, and it is Haken (Convention 2).
Then `(M, ∂M)` is pared (§0.8): every `ℤ²` of `π₁M` is conjugate into a boundary torus by the torus
theorem; and a `π₁`-injective map of a cylinder with boundary in `∂M` that is not homotopic relative
to its boundary into `∂M` would give, by the annulus theorem, an essential annulus, which would make
`M` Seifert fibred by Hatcher's lemma. The first statement
of §11.4 (Morgan's Theorem B′, which has no hypothesis on `π₁M`) gives a convex hyperbolic structure
of finite volume on `(M, ∂M)`; since `∂₀M = ∅` it has no convex boundary, so it is a complete
finite-volume hyperbolic structure on `int M ≅ N` whose cusps are the boundary tori;
GeometricTopology §11.2 for smoothness, and uniqueness by Mostow–Prasad (GeometricTopology §7.3).

**Checks.**
- *Figure-eight and Whitehead link exteriors.* Atoroidal and not Seifert fibred: hyperbolic, of
  volumes `2.0298…` and `3.6638…`.
- *`T² × ℝ`.* Torus-ended, atoroidal, Seifert fibred: excluded, as it must be.
- *Compact `N`.* With no ends the statement is the closed case, which needs the Haken hypothesis
  in this roadmap; `¬ CompactSpace N` is assumed.

*Needs:* §§0.7, 0.8, 11.4; GeometricTopology §§7.3, 11.2.

### 11.7 Totally geodesic boundary

Prove: if `(M, P)` is pared acylindrical (Thurston's definition, Convention 3) with `∂₀M ≠ ∅` and
`π₁M` not virtually abelian, then `M ∖ P` carries a complete hyperbolic metric of finite volume
with totally geodesic boundary `∂₀M ∖ ∂P`, unique up to isometry (Thurston; the statement of
GeometrizationAndItsConsequences §5.3, and for `P = ∅` of §5.2, which prove it from geometrization).
Route (McMullen, *Iteration on Teichmüller space*, §3, which identifies the fixed points of `p ∘ σ`
with the structures on `M` all of whose boundary groups are Fuchsian, and Corollary 4.3 for
`P = ∅`):
`∂₀M` is incompressible, so `GF(M, P) ≅ Teich(∂₀M)` (§11.4); let `p : Teich(∂₀M̄) → Teich(∂₀M)` be
complex conjugation, an isometry of the Teichmüller metrics. Convention 3's acylindricity is
McMullen's (§4, Definition: every cylinder resting on essential curves of `∂₀M` is homotopic into
`∂M`), so `‖dσ_M‖ ≤ c < 1` (§8.3, item 1) and `p ∘ σ_M` is a contraction of the complete space
`Teich(∂₀M)` with a unique fixed point `X`. At `X` every boundary subgroup is `qf(X_S, X̄_S)`, a
Fuchsian group (§5.3), so every component of `Ω` is a round disc; the complement in `ℍ³` of the
open half-spaces bounded by the planes of these discs is the convex hull of the limit set, whose
quotient is the convex core, with totally geodesic boundary, and the convex core minus its cusps is
`(M, P)` (§10.1, Morgan's Corollary 6.10). Uniqueness: a metric with totally geodesic boundary
extends across its boundary by Fuchsian ends to a point of `GF(M, P)` whose skinning value is the
conjugate of its conformal boundary, a fixed point of `p ∘ σ_M`, so it corresponds to `X`.

**Checks.**
- *Pants times an interval is excluded.* `(P₀ × [0, 1], ∂P₀ × [0, 1])` for a pair of pants `P₀` has
  no essential embedded annulus with boundary in `∂₀M`, but the figure-eight cylinder makes it not
  pared acylindrical (Convention 3). Here `Teich(∂₀M)` is a point, so `p ∘ σ` has a fixed point
  and image diameter `0`, but its Fuchsian convex core is two-dimensional. Its double along
  `∂₀M` is `P₀ × S¹`, Seifert fibred, and `M ∖ P` has no structure with totally geodesic boundary. With the embedded-annulus
  wording of acylindricity the statement would be false for it.
- *Products are excluded.* `S̄ × [0, 1]` with `P = ∂S̄ × [0, 1]` is not acylindrical, and the
  theorem gives nothing, consistently with its double `S × S¹` minus tori being Seifert fibred.
- *Closed case.* For `P = ∅` and `∂M` of genus at least two, the structure doubles to the closed
  hyperbolic double of §9.1's Check.

*Needs:* §§5.3, 5.5, 8.3, 10.1, 11.4.

### Dependencies

Layers 2, 5, 7, 8, 9, 10; §§0.6, 0.7, 0.8; GeometricTopology §§7.2, 7.3, 8.3.1, 11.2.

## Downstream consumers

No roadmap on the path to Agol's virtual Haken theorem or to the Calegari–Freedman–Walker
positivity theorem consumes this one: those take hyperbolization from
GeometrizationAndItsConsequences. The material of Layers 1–4 (Teichmüller spaces of finite-type
surfaces and orbifolds, measured laminations, the Nielsen–Thurston classification, real trees, the
Morgan–Shalen compactification and Skora's theorem) is general and is the natural supplier for
roadmaps on mapping class groups, surface bundles and degenerations of hyperbolic structures;
SurfaceBundlesAndMappingClassGroupsOfSpheres records that the Nielsen–Thurston classification and
pseudo-Anosov theory are not owned there. GeometricTopology's scope list naming the constructive
hyperbolization of closed Haken manifolds as a separate development is answered by §11.5.

## Scope and ownership

This roadmap owns:

- for finite-type surfaces, the proper action of the full mapping class group and the properness
  of marked length maps, integrable quadratic differentials as cotangent vectors, the Teichmüller
  metric and Mumford compactness, and Teichmüller spaces of hyperbolic 2-orbifolds (Layer 1),
  extending TeichmullerGeometry's closed surfaces of genus at least two;
- measured laminations on finite-type surfaces, Thurston's compactification, binding pairs, the
  Nielsen–Thurston classification and the classification of mapping tori (Layer 2);
- real trees beyond FreeGroupsAndLimitGroups §§9.2–9.3: length functions and Culler–Morgan
  compactness, small and stable actions, the Bestvina–Feighn splitting theorem, the Morgan–Shalen
  compactification and divergent sequences in `AH`, dual trees and Skora's theorem (Layers 3–4);
- the deformation spaces `AH(M, P)` and `GF(M, P)` of pared manifolds and reflection orbifolds, the
  Ahlfors–Bers–Marden–Sullivan theorem, Bers' theorem and inequality for finite-type surfaces,
  combination along quasi-Fuchsian subgroups and the skinning map (Layer 5);
- Thurston's compactness theorem for pared acylindrical manifolds, the relative dual surface, the
  Anderson–Canary embedding theorem and the bounded image theorem in the acylindrical case
  (Layer 6);
- the double limit theorem, the full measure of conical limit sets for finitely generated groups
  with `Λ = Ĉ`, Sullivan's rigidity theorem and the hyperbolization of mapping tori and
  semi-bundles (Layer 7);
- McMullen's theorem on Poincaré series, McMullen's contraction theorem and Thurston's fixed-point
  theorem (Layer 8);
- the gluing theorem, the equivariant annulus and torus theorems, the equivariant Dehn's lemma
  and sphere theorem relative to a subsurface of the boundary, the conjugacy to isometric actions of
  finite group actions on compact 3-manifolds with finite-volume hyperbolic interior, with the
  equivariant surgery and local conjugacy inputs to that theorem, and equivariant gluing (Layer 9);
- angled boundary patterns and their Kleinian groups with torsion, Andreev's theorem with angles in
  `[0, π/2]`, patterns of circles on surfaces, and the gluing of geometric realizations, which is
  Thurston's orbifold trick (Layer 10);
- superincompressible surfaces and hierarchies of pared manifolds as Morgan uses them, Morgan's
  fine patterns, the hyperbolization theorem for pared manifolds (§11.4), and the proofs by
  Kleinian deformation theory, using §9.2 for finite-action conjugacy, of the closed Haken,
  torus-boundary and totally geodesic forms (§§11.5–11.7) (Layer 11).

It does not own:

- the hyperbolization theorem for irreducible atoroidal 3-manifolds that are not Seifert fibred,
  Haken or not, and its torus-boundary and totally geodesic forms, which belong to
  GeometrizationAndItsConsequences (§§3.5, 4.2, 5.2, 5.3) through Ricci flow, the torus-boundary
  form also to GeometricTopologyPartII §8.4 from geometrization. Every manifold of the
  torus-boundary and totally geodesic forms is Haken, so §§11.6 and 11.7 state those theorems
  themselves and §11.5 states the closed one for Haken manifolds; what this roadmap owns of them is
  the Haken-route proof, and it consumes none of those sections;
- the theory stated in Layer 0, which states it in the form used here: geometrically finite groups,
  Kleinian manifolds, quasiconformal deformations and quasi-Fuchsian groups
  (GeometricallyFiniteKleinianGroups), `AH(G)` and algebraic and geometric limits
  (GeometricConvergenceOfHyperbolicManifolds), pleated surfaces, tameness and the covering theorem
  (TamenessAndTheCoveringTheorem), torus-ended manifolds (GeometrizationAndItsConsequences), the
  annulus, torus and characteristic submanifold theorems and pared manifolds
  (CharacteristicSubmanifoldsOfThreeManifolds); hierarchies (GeometricTopology);
- the uniformization of punctured surfaces and the collar lemma (ComplexCurveModuli), the complex
  manifold `T(g, n)` with its contractibility, Fenchel–Nielsen coordinates and the proper action of
  the pure mapping class group (MappingClassGroupsAndCanonicalRepresentations), the mapping torus
  (Tau Ceti `TauCeti.MappingTorus`) and the Seifert fibration of a periodic mapping torus
  (GraphManifolds), limit sets and conical points of convergence actions
  (CoarseGeometryOfGroupsDictionary) and
  Selberg's lemma (BallQuotientsAndComplexHyperbolicLattices);
- the equivariant Dehn's lemma and loop theorem for the whole boundary and the equivariant sphere
  theorem for closed manifolds, which belong to MinimalSurfacesInThreeManifolds (Layer 6), and
  which §9.2 states in the forms it uses;
- the bounded image theorem for manifolds that are not acylindrical (Lecuire–Ohshika) and the finer
  theory of skinning maps, which rest on the ending lamination theorem; the ending lamination
  theorem itself and the structure of boundaries of deformation spaces;
- Rips' classification of free actions of finitely presented groups on real trees, beyond the
  splitting theorem of §3.2.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.volume` on `ℂ` (Lebesgue measure), for §7.2.
- `Matrix.ProjectiveSpecialLinearGroup` (`PSL(2, ℂ)`), `OnePoint ℂ` (`Ĉ`), `Group.FG`,
  `FundamentalGroup`, `IsClosedEmbedding`, `NNReal`, for the statements of `Suggested.lean`.

### From Tau Ceti

- `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` and `TauCeti.IsHakenSurfaceEmbedding`
  (`TauCeti/Geometry/Manifold/Haken.lean`): the Haken hypothesis (Convention 2, §11.5).
- `TauCeti.IsSphereBoundsBall`: irreducibility.
- `TauCeti.IsAtoroidal` and `TauCeti.IsSeifertFibered`: the hypotheses of §§11.5–11.6.
- `TauCeti.IsHyperbolic` and `TauCeti.IsFiniteVolumeHyperbolic`: the conclusions of §§11.5–11.6.
- `OnePoint.instMulActionPSL` and `OnePoint.instContinuousSMulPSL`: the action of `PSL(2, ℂ)` on `Ĉ`
  (§§0.1, 7.2).
- `TauCeti.IsIncompressible` and `TauCeti.IsPeripheralTorus`: incompressible surfaces and
  peripheral tori (Convention 2, §0.7).
- `TauCeti.MappingTorus`: the mapping torus (§2.5).
- `FreeGroup.injective_lift_of_ping_pong_pair`: the ping-pong lemma (§§0.1, 5.4).

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §5.1 (limit sets of group actions; `limitSet` in `Suggested.lean` is its limit set for the action
  of a subgroup of `PSL(2, ℂ)` on `Ĉ`), §5.2 (conical points; `IsConicalLimitPoint`) and §5.4
  (geometrically finite convergence actions), for §0.1.

### From TauCetiRoadmap.KleinianGroups

- §0.4 (the distance of `ℍ³`) and §1.1 (discrete and torsion-free subgroups), for Convention 5 and
  §0.1.

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

- §6.3 (Selberg's lemma), through Convention 4, for §§1.4, 5.5, 7.2, 10.1.

### From TauCetiRoadmap.SurfaceGroupCharacterVarieties

- §7.1 (the character variety of a finitely generated group), for §3.3.

### From TauCetiRoadmap.ComplexCurveModuli

- §0.4 (uniformization of punctured surfaces), for §1.1.
- §6.2 (hyperbolic collars), for §1.3.

### From TauCetiRoadmap.MappingClassGroupsAndCanonicalRepresentations

- §2.3 (the Teichmüller space `T(g, n)`, its complex structure and the proper action of the pure
  mapping class group), for §§1.1, 1.2.

### From TauCetiRoadmap.GraphManifolds

- §3.4 (mapping tori of periodic homeomorphisms are Seifert fibred), for §2.5.

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

- §4.6 (actions on trees), §9.2 (`Λ`-trees) and §9.3 (length functions and actions on `Λ`-trees),
  for Layer 3.
- §4.7 (the Bass–Serre tree of a graph of groups) and §4.9 (fixed points of finitely generated
  groups of elliptic elements), for §10.4.

### From TauCetiRoadmap.CATZeroSpaces

- §4.2 (the Bruhat–Tits fixed point theorem), for the alternative route to Tits' theorem in §10.1.

### From TauCetiRoadmap.TeichmullerGeometry

- §3.3 (proper discontinuity) and §§7.1–7.3 (Fenchel–Nielsen coordinates), for §§1.1, 1.3.
- §§2.1–2.4 (the complex structure of Teichmüller space), for §1.2.
- §7.4 (quasiconformal maps and the measurable Riemann mapping theorem) and §7.5 (Teichmüller's
  theorem and metric), for §§0.4, 1.2, 5.2, 7.3.
- §8.1 (measured laminations), for §2.1.
- §8.4 (fixed loci of finite groups), for §1.4.

### From TauCetiRoadmap.GeometricTopology

- §1.1 (collars), for §0.7.
- §7.2 (Mostow rigidity) and §7.3 (Mostow–Prasad rigidity, the Margulis lemma and the thick–thin
  decomposition), for Layers 0, 3, 5–7, 9 and 11.
- §8.1 (Dehn's lemma and the loop theorem), for §§0.8, 6.1.
- §8.3 (Haken manifolds, hierarchies, Waldhausen's theorem) and §8.3.1 (hierarchies with boundary
  patterns, relative Waldhausen theorem), for Convention 2 and Layers 0, 2, 5, 7, 9 and 11.
- §8.4 (Seifert fibred spaces), for §§0.8, 2.5.
- §8.5.1 (the relative JSJ theorem and peripheral tori), for Convention 2 and §§0.7, 9.2.
- §11.2 (PL and smooth structures), for Convention 1 and §§11.5, 11.6.

### From TauCetiRoadmap.Poincare3D

- §§4.1–4.2 (ancient solutions and compactness), §§5.1–5.2 (canonical neighbourhoods and
  singular-time geometry), §§6.1–6.2 (standard caps and metric surgery), and §§7.1–7.2 (control
  schedules and global surgery flows), for the equivariant refinements in §9.2.

### From TauCetiRoadmap.RicciFlow

- §§7.1, 7.3: convergence of positive-Ricci three-dimensional flows to round metrics and
  preservation of initial isometries, for the compact local models in §9.2.

### From TauCetiRoadmap.SingularRicciFlows

- §7.2, items 2–6: extinction of the split-off spheres and asphericity after the last surgery,
  the incompressible hyperbolic thick pieces of long-time surgery flows, convergence on hyperbolic
  components, and collapsed manifolds being graph manifolds, for §9.2. The equivariant surgery
  and the simultaneous conjugacies of finite actions are proved in §9.2 above.

## References

- I. Agol, *Tameness of hyperbolic 3-manifolds*, eprint math/0405568.
- L. V. Ahlfors, *Finitely generated Kleinian groups*, Amer. J. Math. 86 (1964).
- E. M. Andreev, *On convex polyhedra in Lobachevskii spaces*, Math. USSR Sb. 10 (1970); *On convex
  polyhedra of finite volume in Lobachevskii space*, Math. USSR Sb. 12 (1970).
- J. W. Anderson and R. D. Canary, *Cores of hyperbolic 3-manifolds and limits of Kleinian groups*,
  Amer. J. Math. 118 (1996).
- J. W. Anderson, R. D. Canary, M. Culler and P. B. Shalen, *Free Kleinian groups and volumes of
  hyperbolic 3-manifolds*, J. Differential Geom. 43 (1996).
- A. F. Beardon and B. Maskit, *Limit points of Kleinian groups and finite sided fundamental
  polyhedra*, Acta Math. 132 (1974).
- L. Bers, *On boundaries of Teichmüller spaces and on Kleinian groups I*, Ann. of Math. 91 (1970).
- L. Bers, *An extremal problem for quasiconformal mappings and a theorem by Thurston*, Acta Math.
  141 (1978).
- M. Bestvina, *Degenerations of the hyperbolic space*, Duke Math. J. 56 (1988).
- M. Bestvina and M. Feighn, *Stable actions of groups on real trees*, Invent. Math. 121 (1995).
- F. Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of Math. 124 (1986).
- J. F. Brock, *Continuity of Thurston's length function*, Geom. Funct. Anal. 10 (2000).
- F. Bonahon, *Geometric structures on 3-manifolds*, Handbook of Geometric Topology (2002),
  §6.2, Theorem 6.3; author manuscript.
- P. Buser, *Geometry and spectra of compact Riemann surfaces*, Birkhäuser (1992).
- D. Calegari and D. Gabai, *Shrinkwrapping and the taming of hyperbolic 3-manifolds*, J. Amer.
  Math. Soc. 19 (2006); eprint math/0407161.
- R. D. Canary, *A covering theorem for hyperbolic 3-manifolds and its applications*, Topology 35
  (1996).
- R. D. Canary, *Marden's tameness conjecture: history and applications*, in *Geometry, Analysis
  and Topology of Discrete Groups*, Adv. Lect. Math. 6 (2008); eprint arXiv:1008.0118, whose
  numbering is used here.
- V. Chuckrow, *On Schottky groups with applications to Kleinian groups*, Ann. of Math. 88 (1968).
- M. Culler and J. W. Morgan, *Group actions on R-trees*, Proc. London Math. Soc. (3) 55 (1987).
- M. Culler and P. B. Shalen, *Varieties of group representations and splittings of
  3-manifolds*, Ann. of Math. 117 (1983).
- M. W. Davis, *Groups generated by reflections and aspherical manifolds not covered by Euclidean
  space*, Ann. of Math. 117 (1983).
- J. Dinkelbach and B. Leeb, *Equivariant Ricci flow with surgery and applications to finite
  group actions on geometric 3-manifolds*, arXiv:0801.0803v3, Theorem H, Theorem 5.5, §§3–5.
- M. J. Dunwoody, *An equivariant sphere theorem*, Bull. London Math. Soc. 17 (1985).
- E. de Faria and S. van Strien, *Dennis Sullivan's Work on Dynamics*, arXiv:2306.06290v1
  (2023), §2.1, Theorem 9 and Corollary 11, whose numbering is used here.
- A. Fathi, F. Laudenbach and V. Poénaru, *Travaux de Thurston sur les surfaces*, Astérisque 66–67
  (1979).
- C. D. Feustel, *On the torus theorem and its applications*, Trans. Amer. Math. Soc. 217 (1976).
- F. P. Gardiner, *Teichmüller theory and quadratic differentials*, Wiley (1987).
- V. Guirardel, *Actions of finitely generated groups on R-trees*, Ann. Inst. Fourier 58 (2008).
- A. Hatcher, *Notes on Basic 3-Manifold Topology*, notes on the author's page (2007), whose page
  numbers are used here.
- S. He, R. Wentworth and B. Zhang, *ℤ/2 harmonic 1-forms, ℝ-trees, and the Morgan–Shalen
  compactification*, arXiv:2409.04956v2 (2024), §2.2, whose numbering is used here.
- J. Hempel, *3-Manifolds*, Ann. of Math. Stud. 86 (1976), Theorem 10.5 and Chapter 13.
- W. Jaco and P. B. Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math. Soc. 220
  (1979).
- W. Jaco and J. H. Rubinstein, *PL minimal surfaces in 3-manifolds*, J. Differential Geom. 27
  (1988).
- W. Jaco and J. H. Rubinstein, *PL equivariant surgery and invariant decompositions of
  3-manifolds*, Adv. Math. 73 (1989), 149–191.
- K. Johannson, *Homotopy equivalences of 3-manifolds with boundaries*, Lecture Notes in Math. 761
  (1979).
- T. Jørgensen, *On discrete groups of Möbius transformations*, Amer. J. Math. 98 (1976).
- M. Kapovich, *Hyperbolic manifolds and discrete groups*, Progress in Math. 183, Birkhäuser (2001),
  the chapters on Thurston's hyperbolization theorem.
- M. Kapovich and B. Liu, *Geometric finiteness in negatively pinched Hadamard manifolds*, eprint
  arXiv:1801.08239.
- R. P. Kent IV, *Skinning maps*, Duke Math. J. 151 (2010); eprint math/0612566, whose numbering
  (Theorems 4 and 41) is used here.
- C. Lecuire and K. Ohshika, *Thurston's bounded image theorem*, arXiv 2209.05023.
- A. Marden, *The geometry of finitely generated Kleinian groups*, Ann. of Math. 99 (1974).
- B. Maskit, *Kleinian groups*, Grundlehren 287, Springer (1988).
- D. McCullough, *Compact submanifolds of 3-manifolds with boundary*, Quart. J. Math. Oxford (2)
  37 (1986).
- C. T. McMullen, *Amenability, Poincaré series and quasiconformal maps*, Invent. Math. 97 (1989).
- C. T. McMullen, *Iteration on Teichmüller space*, Invent. Math. 99 (1990).
- C. T. McMullen, *Riemann surfaces and the geometrization of 3-manifolds*, Bull. Amer. Math. Soc.
  27 (1992).
- W. H. Meeks and P. Scott, *Finite group actions on 3-manifolds*, Invent. Math. 86 (1986).
- W. H. Meeks and S.-T. Yau, *The equivariant Dehn's lemma and loop theorem*, Comment. Math. Helv.
  56 (1981); *The classical Plateau problem and the topology of three-dimensional manifolds*,
  Topology 21 (1982).
- J. W. Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*, in *The Smith
  Conjecture*, Academic Press (1984), §§4–7, 9–10 and 13–16, whose numbering is used here.
- J. W. Morgan and P. B. Shalen, *Valuations, trees, and degenerations of hyperbolic structures I*,
  Ann. of Math. 120 (1984); *Degenerations of hyperbolic structures II, III*, Ann. of Math. 127
  (1988).
- J.-P. Otal, *Le théorème d'hyperbolisation pour les variétés fibrées de dimension 3*, Astérisque
  235 (1996); English translation, *The hyperbolization theorem for fibered 3-manifolds*, SMF/AMS
  Texts and Monographs 7 (2001).
- J.-P. Otal, *Thurston's hyperbolization of Haken manifolds*, Surveys in Differential Geometry III
  (1998), §§7–8, whose numbering is used here.
- F. Paulin, *Topologie de Gromov équivariante, structures hyperboliques et arbres réels*, Invent.
  Math. 94 (1988).
- R. Penner and J. Harer, *Combinatorics of train tracks*, Ann. of Math. Stud. 125 (1992).
- R. Roeder, J. Hubbard and W. Dunbar, *Andreev's theorem on hyperbolic polyhedra*, Ann. Inst.
  Fourier 57 (2007); eprint math/0601146, whose numbering (Theorem 1.4, Proposition 1.5) is used
  here.
- P. Scott, *A new proof of the annulus and torus theorems*, Amer. J. Math. 102 (1980).
- R. Skora, *Splittings of surfaces*, J. Amer. Math. Soc. 9 (1996).
- D. Sullivan, *On the ergodic theory at infinity of an arbitrary discrete group of hyperbolic
  motions*, in *Riemann surfaces and related topics*, Ann. of Math. Stud. 97 (1981).
- D. Sullivan, *Quasiconformal homeomorphisms and dynamics II: structural stability implies
  hyperbolicity for Kleinian groups*, Acta Math. 155 (1985).
- W. P. Thurston, *The geometry and topology of three-manifolds*, lecture notes (1980), Chapters 8
  and 9, and Chapter 13, §§13.6–13.7, whose page numbers (13.44–13.61) are used here.
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. 6 (1982).
- W. P. Thurston, *Hyperbolic structures on 3-manifolds I: deformation of acylindrical manifolds*,
  Ann. of Math. 124 (1986); eprint math/9801019, whose numbering is used here.
- W. P. Thurston, *Hyperbolic structures on 3-manifolds II: surface groups and 3-manifolds which
  fiber over the circle*, eprint math/9801045.
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968).
