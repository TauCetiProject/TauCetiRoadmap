# Roadmap: geometrization and its consequences

**Summary.** Thurston's geometrization conjecture, proved by Perelman, says that every closed
orientable irreducible 3-manifold can be cut along finitely many disjoint incompressible tori into
pieces each of which is Seifert fibred or carries a complete hyperbolic metric of finite volume.
This roadmap deduces that theorem from the long-time behaviour of three-dimensional Ricci flow with
surgery, and then develops the topology and group theory that follow from it. The Ricci-flow
analysis of finite extinction, finiteness of surgeries and the hyperbolic thick part is supplied
by other roadmaps; built here are the statement that the thin part of a late slice is a graph
manifold whose boundary tori are incompressible, and the passage from that analysis to statements
about manifolds and groups.

The headline theorems are:

- **Geometrization** (Perelman): every closed connected orientable irreducible smooth 3-manifold has
  a geometric torus decomposition. This discharges Tau Ceti's pinned statement
  `TauCeti.GeometrizationConjecture`. The same holds for the interior of every compact connected
  orientable irreducible 3-manifold whose boundary is a union of tori.
- **Elliptization**: a closed orientable 3-manifold with finite fundamental group is a spherical
  space form `S³/Γ`; more generally a closed orientable 3-manifold whose prime decomposition has no
  aspherical summand is a connected sum of spherical space forms and copies of `S² × S¹`.
- **Hyperbolization**: a closed orientable irreducible atoroidal 3-manifold that is not Seifert
  fibred is hyperbolic; the interior of a compact orientable irreducible atoroidal 3-manifold with
  nonempty torus boundary that is not Seifert fibred has a complete hyperbolic metric of finite
  volume; and a compact orientable irreducible 3-manifold with incompressible boundary of genus at
  least two, atoroidal and acylindrical, carries a hyperbolic metric with totally geodesic boundary,
  unique up to isometry, and likewise in the pared form with cusps that Calegari, Freedman and
  Walker use.
- **The Seifert fibre space theorem**: a compact orientable irreducible 3-manifold with infinite
  fundamental group containing an infinite cyclic normal subgroup is Seifert fibred, with no Haken
  hypothesis; and the torus theorem: a closed orientable irreducible 3-manifold whose fundamental
  group contains `ℤ²` contains an incompressible torus or is Seifert fibred.
- **Residual finiteness** (Hempel, Thurston): the fundamental group of every compact 3-manifold is
  residually finite.
- **3-manifold groups**: the fundamental group of a closed orientable irreducible 3-manifold with
  infinite fundamental group is torsion-free; every finitely generated subgroup of the fundamental
  group of a 3-manifold is finitely presented (Scott); and closed orientable prime 3-manifolds with
  isomorphic fundamental groups are homeomorphic unless they are lens spaces. Around these stand
  Kneser's conjecture, centralizers and roots, and the solvable, abelian and finite groups that
  occur.
- **Laudenbach's theorem**: in a compact orientable 3-manifold, homotopic embedded 2-spheres have
  isotopic images, and so do homotopic systems of such spheres.

The roadmap stands on four neighbours. SingularRicciFlows supplies the long-time behaviour of
Ricci flow with surgery: finite extinction for manifolds without aspherical summands, the late
slices of an aspherical manifold, the hyperbolic thick part with incompressible cusp tori, and the
collapsing theorem for closed manifolds. Poincare3D supplies the surgery flow and the
reconstruction of the initial manifold from a finite surgery history. GeometricTopology supplies
Tau Ceti's carriers for geometric torus decompositions, Seifert fibrations and hyperbolic metrics,
the prime decomposition, Mostow–Prasad rigidity and the eight geometries, and the
GeometricTopologyPartII roadmap proves the JSJ theorems and derives the hyperbolicity of atoroidal
torus-boundary pieces from the statement of geometrization. In return the roadmap feeds the virtual
Haken and positivity endpoints: Agol's reduction of the virtual Haken theorem to hyperbolic
manifolds uses geometrization, Calegari–Freedman–Walker use the acylindrical hyperbolization and
residual finiteness, and the SeifertFiberedSpaces roadmap takes geometrization as a hypothesis that
this roadmap discharges.

Layer 1 is the topology of assembling a geometric torus decomposition from a hyperbolic part and a
graph-manifold part, together with the torus-ended manifolds in which the torus-boundary theorems
are stated and the `ℍ² × ℝ` structures on Seifert pieces with torus boundary. Layer 2 turns finite
extinction into connected sums and proves elliptization. Layer 3 proves geometrization of closed
manifolds, including the collapsing statement for the thin part of a late slice. Layer 4 treats
torus boundary and hyperbolization with cusps. Layer 5 treats acylindrical manifolds and totally
geodesic boundary. Layer 6 proves the Seifert fibre space theorem and the torus theorem. Layer 7
proves Hempel's residual finiteness. Layer 8 develops the basic properties of 3-manifold groups.
Layer 9 proves Laudenbach's theorem for spheres in general compact orientable 3-manifolds.

## Conventions

1. **Manifolds.** Manifolds are smooth, Hausdorff and second countable. Closed means compact without
   boundary. Every 3-manifold is orientable unless said otherwise; the residual finiteness theorem
   of §7.4 is the one place that treats nonorientable manifolds. Topological, PL and smooth
   3-manifolds are interchangeable by GeometricTopology §11.2 (Moise, and uniqueness of smoothings
   in dimension three); statements made on topological carriers (Tau Ceti's Seifert fibrations,
   `TauCeti.IsSphereBoundsBall`) are compared with smooth ones through it.
2. **Irreducible, prime.** A 3-manifold is irreducible when every locally flat 2-sphere bounds a
   ball, Tau Ceti's `TauCeti.IsSphereBoundsBall`; prime is `TauCeti.IsPrimeManifold`. Orientable
   prime closed manifolds are irreducible or `S² × S¹` (GeometricTopology §8.2).
3. **Incompressible and essential surfaces.** A map of a surface is incompressible when it is
   `TauCeti.IsIncompressible`: a topological embedding injective on `π₁` at every base point. A
   compact surface `F` properly embedded in a compact 3-manifold `M` is *essential* when it is
   incompressible, is not a sphere or a disc, and is not parallel into `∂M` (it does not cobound
   with a subsurface of `∂M` a region homeomorphic to `F × [0, 1]`). An *essential annulus* is an
   essential properly embedded annulus. `M` is *acylindrical* when it has no essential annulus.
4. **Atoroidal.** Atoroidal is Tau Ceti's `TauCeti.IsAtoroidal` throughout: every locally flat
   incompressible embedded torus is peripheral, which for a compact manifold says that there is
   none, and for the interior of a compact manifold with torus boundary that every incompressible
   torus is parallel into the boundary (GeometricTopologyPartII §8.2). It is the embedded notion.
   The homotopical notion of Aschenbrenner–Friedl–Wilton, §1.4 (every `π₁`-injective map of a torus
   is homotopic into the boundary), is called *homotopically atoroidal*; it differs from the
   embedded notion exactly for certain Seifert fibred spaces (Checks of §3.5).
5. **Torus-ended manifolds.** A boundaryless 3-manifold `N` is *torus-ended* (`HasTorusEnds` in
   `Suggested.lean`) when there are finitely many closed embeddings `eᵢ : (S¹ × S¹) × [0, ∞) → N`,
   `i = 1, …, k`, with pairwise disjoint images, each image a closed set, such that `N` minus the
   union of the sets `eᵢ((S¹ × S¹) × (0, ∞))` is compact. With `k = 0` this says that `N` is
   compact. The *compact core* of such a family is `N ∖ ⋃ eᵢ((S¹ × S¹) × (1, ∞))`, whose frontier
   tori `eᵢ((S¹ × S¹) × {1})` are bicollared; §1.3 proves that compact cores are compact 3-manifolds
   with torus boundary, unique up to homeomorphism, and that `N` is homeomorphic to the interior of
   each. Statements about a compact 3-manifold `M̄` whose boundary is a union of tori are made on
   its interior `N`, which is torus-ended, with the comparison of §1.3; so "Seifert fibred" and
   "hyperbolic" for `M̄` mean the same for `N`.
6. **Geometric torus decompositions.** A geometric torus decomposition is Tau Ceti's
   `TauCeti.IsGeometricTorusDecomposition`: finitely many disjoint locally flat incompressible tori
   every complementary component of which is Seifert fibred (`TauCeti.IsSeifertFibered`) or
   finite-volume hyperbolic (`TauCeti.IsFiniteVolumeHyperbolic`) with the smooth structure it
   inherits as an open subset. The definition applies verbatim to torus-ended `N`. The *hyperbolic
   pieces* and *Seifert pieces* are the complementary components of each kind (a component that is
   both is impossible: GeometricTopology §8.6 and §7.3).
7. **Graph manifolds.** A graph manifold is the GraphManifolds roadmap's (§4.1): a compact
   3-manifold covered by finitely many compact Seifert fibred pieces meeting in whole boundary tori.
   A *circle-bundle graph manifold* is one in the sense of Kleiner–Lott, *Locally collapsed
   3-manifolds*, Definition 1.2: a compact orientable 3-manifold with a finite disjoint family of
   embedded tori in its interior such that each component of the metric closure of the complement is
   the total space of a circle bundle over a compact surface. §1.1 compares the two.
8. **Spherical space forms.** A spherical space form is a closed 3-manifold `M` with
   `TauCeti.HasGeometricStructure M .spherical`: a quotient `S³/Γ` of the round sphere by a finite
   group of isometries acting freely.
9. **Ricci flow.** "Ricci flow with surgery" is SingularRicciFlows' (Convention 6): a surgery flow
   of Poincare3D Layer 7 from a normalized metric (Poincare3D §1.3) with sufficiently precise
   cutoff. Every closed orientable smooth 3-manifold carries such a flow from some metric, by
   Poincare3D §§1.3 and 7.2.
10. **Groups.** Residual finiteness is Mathlib's `Group.ResiduallyFinite`; a group is torsion-free
    when its only element of finite order (Mathlib's `IsOfFinOrder`) is `1`. For a compact
    3-manifold with incompressible torus boundary, a *peripheral subgroup* is the image of `π₁` of a
    boundary torus, defined up to conjugacy. For `n ≥ 1` a finite-index subgroup `K` of such a group
    `G` is *`n`-characteristic* when `A ∩ K = nA` for every peripheral subgroup `A ≅ ℤ²` (Hamilton;
    Wilton–Zalesskii, Definition 3.1), where `nA` is the subgroup of `n`-th powers.

## Layer 1: assembling geometric decompositions

### 1.1 Circle-bundle graph manifolds and Seifert pieces

Prove: the total space of a circle bundle over a compact surface (orientable total space) is
Seifert fibred, without exceptional fibres, its interior is `TauCeti.IsSeifertFibered`; a
circle-bundle graph manifold (Convention 7) is a graph manifold in the sense of GraphManifolds
§4.1, the pieces being the closures of the complementary components, which meet in whole boundary
tori. The converse holds for orientable manifolds (a Seifert fibred piece is cut along vertical
tori around its exceptional fibres into a circle bundle and fibred solid tori, each of which is a
circle bundle over a disc), but only the stated direction is used. Prove that a smoothly embedded
closed surface in a smooth 3-manifold is locally flat (`TauCeti.IsLocallyFlat`), so that the
boundary tori of smooth compact codimension-zero submanifolds are admissible tori of
`TauCeti.IsGeometricTorusDecomposition`.

**Checks.**
- *Solid torus.* `S¹ × D²` is a circle bundle over the disc and a graph manifold with one piece;
  its boundary torus is compressible, which is why incompressibility is a separate hypothesis in
  §1.4.
- *Exceptional fibres are not circle bundles.* A fibred solid torus `V(p, q)` with `p ≥ 2`
  (GeometricTopology §8.4) is Seifert fibred with an exceptional core fibre, but as a manifold it
  is `S¹ × D²`, which is a circle bundle by another fibration; the comparison is about manifolds,
  not fibrations.

*Needs:* GraphManifolds §§2.1, 4.1; GeometricTopology §§1.3, 2.1, 8.4; Tau Ceti
`TauCeti.IsSeifertFibered`, `TauCeti.isSeifertFibered_prod_circle`, `TauCeti.IsLocallyFlat`.

### 1.2 Submanifolds bounded by incompressible tori

Let `M` be a compact connected orientable irreducible 3-manifold and `X ⊆ M` a compact connected
codimension-zero smooth submanifold whose frontier is a union of tori incompressible in `M`.
Prove:

- the inclusion `X → M` is injective on `π₁`, and `π₁(M)` is the fundamental group of the graph
  of groups whose vertex groups are the `π₁` of the closures of the components of `M ∖ X` and of
  `X`, with edge groups `ℤ²` (GraphsOfSpaces §6.2 for the gluing along collared boundary tori,
  FreeGroupsAndLimitGroups §4.3 for injectivity of vertex groups when the edge maps are injective);
- each frontier torus is incompressible in `X`, and `X` is irreducible: an embedded sphere in `X`
  bounds a ball `B` in `M`; `B` contains no frontier torus of `X`, since a torus inside a ball is
  compressible in `M`; so `B ⊆ X`;
- `X` is not a solid torus unless `X = M`, a solid torus having compressible boundary.

**Checks.**
- *Compressible frontier.* In `S³` the exterior of a knot and its complementary solid torus meet
  in a torus that compresses in the solid torus; the solid torus is irreducible but `π₁` of it does
  not inject into `π₁(S³) = 1`. Incompressibility in `M` is what makes the first item hold.
- *Reducible ambient.* In `(S² × S¹) # T³` the summand `T³` minus a ball is bounded by a sphere,
  not a torus; the hypothesis that the frontier consists of tori and that `M` is irreducible are
  both used for irreducibility of `X`.

*Needs:* GeometricTopology §§1.3, 8.1, 8.2, 8.3; GraphsOfSpaces §6.2; FreeGroupsAndLimitGroups
§4.3; Tau Ceti `TauCeti.IsIncompressible`, `TauCeti.IsSphereBoundsBall`.

### 1.3 Torus-ended manifolds

Define `HasTorusEnds` (Convention 5). Prove:

- the compact core `C = N ∖ ⋃ eᵢ((S¹ × S¹) × (1, ∞))` of a family of ends is a compact
  3-manifold whose boundary is the disjoint union of the tori `eᵢ((S¹ × S¹) × {1})`, which are
  bicollared (a torus `eᵢ((S¹ × S¹) × {0})` is collared only on the end side and may be wild on the
  other, so it is not used); `N` is homeomorphic to the interior of `C`, by pushing out along
  `eᵢ((S¹ × S¹) × [1, ∞))`;
- the number of ends `k` is an invariant (the number of ends of `N` in the sense of the end
  compactification), and compact cores of two families of ends are homeomorphic: for `s` large
  the torus `e′ⱼ((S¹ × S¹) × {s})` of the second family lies in an end
  `eᵢ((S¹ × S¹) × (1, ∞)) ≅ T² × ℝ` of the first and separates its two ends, so it is incompressible
  there and cobounds with `eᵢ((S¹ × S¹) × {t})`, for `t` large, a region homeomorphic to
  `T² × [0, 1]` (CharacteristicSubmanifoldsOfThreeManifolds §2.1, parallel surfaces);
- conversely the interior of a compact 3-manifold whose boundary is a union of tori is torus-ended
  (collar theorem, GeometricTopology §1.3), with the manifold itself as a compact core;
- `N` is irreducible exactly when `C` is, and an embedded torus in `N` is incompressible and
  peripheral exactly when it is incompressible in `C` and parallel into `∂C`
  (GeometricTopologyPartII §8.2, which proves this comparison for `TauCeti.IsPeripheralTorus`);
- an orientable complete hyperbolic 3-manifold of finite volume is torus-ended
  (GeometricTopology §7.3: it is the interior of a compact manifold with torus boundary, its ends
  being cusps `T² × [0, ∞)`).

**Checks.**
- *`k = 0`.* A torus-ended manifold with no ends is compact, and a compact boundaryless manifold
  is torus-ended with `k = 0`; the definition requires nothing of compact manifolds.
- *`ℝ³` is not torus-ended.* Its one end is `S² × [0, ∞)`, not a torus end; the theorems stated
  for torus-ended manifolds do not apply to it, consistently with `ℝ³` being neither Seifert fibred
  nor finite-volume hyperbolic.
- *`T² × ℝ`.* It is torus-ended with two ends and compact core `T² × [0, 1]`; the torus
  `T² × {0}` is incompressible and peripheral, so `T² × ℝ` is atoroidal, and it is Seifert fibred.
- *Separating is needed for uniqueness.* A torus bounding a solid torus inside `T² × ℝ` is
  compressible and does not separate the two ends; it is not parallel to `T² × {0}`.

*Needs:* GeometricTopology §§1.3, 7.3; GeometricTopologyPartII §8.2;
CharacteristicSubmanifoldsOfThreeManifolds §2.1; Tau Ceti `TauCeti.IsPeripheralTorus`,
`TauCeti.IsAtoroidal`; Mathlib `IsClosedEmbedding`, `NNReal`.

### 1.4 The assembly theorem

Prove: let `M` be a closed connected orientable irreducible smooth 3-manifold and `H ⊆ M` a
compact codimension-zero smooth submanifold, possibly empty or all of `M`, such that

- every boundary torus of `H` is incompressible in `M`;
- the interior of each component of `H` is diffeomorphic to a complete hyperbolic 3-manifold of
  finite volume;
- the closure `G` of `M ∖ H` is a graph manifold (each component; Convention 7), possibly empty.

Then `M` has a geometric torus decomposition (`TauCeti.IsGeometricTorusDecomposition`).
Route (the deduction sketched in Kleiner–Lott 2008, Appendix I, and Kleiner–Lott 2014, §1.3; the
details are this roadmap's). Each component `Gⱼ` of `G` has incompressible torus boundary in `M`,
so it is irreducible with incompressible boundary (§1.2). A graph manifold that is compact,
orientable and irreducible with incompressible torus boundary has a graph torus decomposition, a
finite family of disjoint incompressible tori in its interior with Seifert fibred complementary
components (GraphManifolds §6.1, whose JSJ hypotheses are discharged by GeometricTopologyPartII
§§8.1–8.2). The family of tori consisting of the boundary tori of `H` and the tori of these
decompositions of the `Gⱼ` is disjoint and locally flat (§1.1); its members are incompressible in
`M`, since a torus incompressible in `Gⱼ` is incompressible in `M` by §1.2. Its complementary
components are the interiors of the components of `H`, finite-volume hyperbolic by hypothesis
(the smooth structure of an open subset of `M` is the one transported by the diffeomorphism), and
the interiors of the Seifert pieces of the `Gⱼ`, which are Seifert fibred.

**Checks.**
- *Phony decompositions.* `S³` is the union of a solid torus and the exterior of the
  figure-eight knot, whose interior is finite-volume hyperbolic; the boundary torus is
  compressible in `S³`, so the hypothesis fails, as it must: `S³` is not hyperbolic, and a
  geometric torus decomposition of `S³` has no tori (Kleiner–Lott 2008, Appendix I, give this
  example for the role of incompressibility).
- *Extreme cases.* `H = ∅` and `G = M` a closed irreducible graph manifold, for example a torus
  bundle with Anosov monodromy, whose graph torus decomposition is the fibre; `G = ∅` and `M`
  closed hyperbolic, with the empty decomposition.
- *Product regions.* `G` may have a component `T² × [0, 1]` joining two cusp tori of `H`; it is
  Seifert fibred and the family produced has two parallel tori, which
  `TauCeti.IsGeometricTorusDecomposition` allows (it does not require minimality).

*Needs:* §§1.1, 1.2; GraphManifolds §6.1; GeometricTopologyPartII §§8.1, 8.2; GeometricTopology
§§7.3, 8.4; Tau Ceti `TauCeti.IsGeometricTorusDecomposition`, `TauCeti.IsFiniteVolumeHyperbolic`,
`TauCeti.IsSeifertFibered`, `TauCeti.exists_opens_eq_connectedComponentIn_compl_iUnion_range`.

### 1.5 Seifert pieces with torus boundary

Prove the bounded case of Aschenbrenner–Friedl–Wilton, Theorem 1.17: let `M̄` be a compact
connected orientable Seifert fibred 3-manifold whose boundary is a nonempty union of tori, other
than `S¹ × D²`, `T² × [0, 1]` and the twisted `I`-bundle over the Klein bottle. Then the interior of
`M̄` carries a complete Riemannian metric of finite volume locally isometric to `ℍ² × ℝ`. The
statement belongs in SeifertFiberedSpaces Layer 4, whose §4.1 gives transverse structures on the
base only; it is stated here for Thurston's form of the decomposition in §§3.5 and 4.1, since
GeometricTopology §8.6 treats closed Seifert fibred manifolds only.

Route.

- Let `Q` be the base orbifold of a Seifert fibration of `M̄` (SeifertFiberedSpaces §2.1), with
  cone points of orders `α₁, …, α_k` and nonempty boundary, so that `χ(|Q|) ≤ 1`. Then
  `χ°(Q) ≥ 0` holds only for the disc with at most one cone point, the disc with two cone points of
  order two, the annulus and the Möbius band, and the orientable total spaces over these are, in
  order, the solid torus, the twisted `I`-bundle over the Klein bottle, `T² × [0, 1]` and again the
  twisted `I`-bundle over the Klein bottle (SeifertFiberedSpaces §§2.1 and 3.4, GeometricTopology
  §8.4's classification). So `χ°(Q) < 0`.
- The interior of `Q` then carries a complete hyperbolic orbifold structure of finite area with a
  cusp at each boundary circle, so it is `ℍ²/Δ` for a discrete group `Δ ≅ π₁ᵒʳᵇ(Q)` of isometries of
  `ℍ²` whose nontrivial point stabilizers are the conjugates of the cyclic groups of order `αᵢ` of
  the cone points. The construction is SeifertFiberedSpaces §1.6's, from generalized pairs of pants
  glued along geodesics, with a hole of length `0`, a cusp, at each boundary circle of `Q`: the side
  of the generalized hexagon there is replaced by an ideal vertex, as a side of length `0` at a cone
  point is replaced by a vertex of angle `π/αᵢ`. This cusped variant is proved here.
- Since `∂Q ≠ ∅`, the product relation of GraphManifolds §2.7's presentation of `π₁(M̄)` eliminates
  a boundary generator, and what remains are the relations `cᵢ^{αᵢ} h^{βᵢ} = 1` between the loop
  `cᵢ` around the `i`-th cone point and the fibre `h`, and the relations saying that `h` commutes
  with the other generators or, for a cross-cap generator, is inverted by it. So there is a
  homomorphism `λ` from `π₁(M̄)` to the isometries of `ℝ` sending `h` to `s ↦ s + 1`, `cᵢ` to
  `s ↦ s − βᵢ/αᵢ`, a cross-cap generator to `s ↦ −s` and every other generator to the identity.
- `γ · (x, s) = (γ̄ x, λ(γ) s)`, where `γ̄` is the image of `γ` in `Δ` under SeifertFiberedSpaces
  §2.2's fibre sequence, is an action of `π₁(M̄)` on `ℍ² × ℝ` by isometries. It is free: an element
  whose image fixes a point of `ℍ²` lies in `⟨h⟩` or in a conjugate of some `⟨cᵢ, h⟩`, on which `λ`
  is injective with image in the translations (`cᵢ^a h^b` acts by `b − aβᵢ/αᵢ`, which vanishes only
  when `(a, b)` is a multiple of `(αᵢ, βᵢ)`). It is properly discontinuous, `Δ` being discrete and
  `⟨h⟩` acting on `ℝ` by the integer translations. The quotient is complete, of volume the area of
  `ℍ²/Δ` (a fundamental domain is `D × [0, 1)` for a fundamental domain `D` of `Δ`), and fibred over
  `ℍ²/Δ` by the images of the lines `{x} × ℝ`, with the same relations between the cone loops and
  the fibre. Removing the preimages of disjoint open cusp neighbourhoods leaves a compact Seifert
  fibred space with the base and the Seifert invariants of `M̄`, homeomorphic to `M̄` by
  GeometricTopology §8.4's classification (with nonempty boundary there is no Euler obstruction),
  and the removed parts are product ends; so the quotient is homeomorphic, hence (Convention 1)
  diffeomorphic, to the interior of `M̄`.

**Checks.**
- *Trefoil exterior.* Its base is `D²(2, 3)` with `χ° = 1 − 1/2 − 2/3 = −1/6`, `Δ` is the modular
  group `PSL₂(ℤ)` of covolume `π/3 = −2π χ°`, and with regular fibres of length `1` its interior is
  an `ℍ² × ℝ`-manifold of volume `π/3`.
- *Closed pieces are different.* The unit tangent bundle of a closed surface of genus two is Seifert
  fibred over a base with `χ° = −2`, but its geometry is `SL₂~`, not `ℍ² × ℝ` (GeometricTopology
  §8.6's Checks). With closed base no boundary generator absorbs the product relation
  `c₁ ⋯ c_k = [a₁, b₁] ⋯ [a_g, b_g]`, and `λ` would send its left side to the translation by
  `−Σ βᵢ/αᵢ`, the Euler number in GraphManifolds' convention, and its right side to the identity;
  so `λ` exists only when the Euler number vanishes, and here it is `±2`.

*Needs:* SeifertFiberedSpaces §§1.6, 2.1, 2.2, 3.4; GraphManifolds §2.7; GeometricTopology §8.4.

### Dependencies

GeometricTopology §§1.3, 2.1, 7.3, 8.1–8.4; GraphManifolds §§2.1, 2.7, 4.1, 6.1;
GeometricTopologyPartII §§8.1–8.2; GraphsOfSpaces §6.2; FreeGroupsAndLimitGroups §4.3;
CharacteristicSubmanifoldsOfThreeManifolds §2.1; SeifertFiberedSpaces §§1.6, 2.1, 2.2, 3.4.

## Layer 2: extinction and elliptization

### 2.1 Extinction gives connected sums

Prove (Morgan–Tian, *Ricci Flow and the Poincaré Conjecture*, Theorem 0.1 in the orientable
case): a closed connected orientable 3-manifold `M` whose prime decomposition has no aspherical
summand is diffeomorphic to a connected sum of spherical space forms and copies of `S² × S¹`
(`exists_isIteratedConnectedSum_of_forall_not_isAspherical` in `Suggested.lean`, the decompositions
being `TauCeti.IsIteratedConnectedSum` into `TauCeti.IsPrimeManifold` summands); equivalently (the
sphere theorem, GeometricTopology §8.1, and Kneser–Milnor, GeometricTopology §8.2) one whose
fundamental group is a free product of finite and infinite cyclic groups. Route: a Ricci flow with
surgery from a normalized metric on `M` (Convention 9) is extinct in finite time
(SingularRicciFlows §7.2 item 2); its finitely many surgery events (Poincare3D §7.2) form a finite
history ending in the empty slice, and Poincare3D §12.1 reconstructs `M` from it as an iterated
connected sum of the components discarded at the events, each of which is a spherical space form
or `S² × S¹` (Poincare3D §6.2's identification of discarded components). The equivalence of the
two hypotheses: the group of a closed aspherical summand is torsion-free, and by Kurosh's theorem a
torsion-free subgroup of a free product of finite and infinite cyclic groups is free; a closed
orientable aspherical 3-manifold group is not free, having `H₃(π₁; ℤ) ≅ H₃(M; ℤ) ≅ ℤ` while free
groups have cohomological dimension at most one. Conversely a prime summand with finite or
infinite cyclic `π₁` is not aspherical, since `H₃(ℤ; ℤ) = 0` and a finite nontrivial group has
infinite cohomological dimension.

**Checks.**
- *`S² × S¹`.* It is its own connected sum, with `π₁ = ℤ`, and the flow from a product metric is
  extinct (SingularRicciFlows §7.2's Check).
- *`T³` is excluded.* `T³` is aspherical and its flow from a flat metric is static, never extinct;
  `π₁(T³) = ℤ³` is not a free product of cyclic groups.
- *`ℝP³ # ℝP³`.* Its group `ℤ/2 ∗ ℤ/2` is infinite and a free product of finite groups; the
  theorem gives the connected sum of two spherical space forms, which it is.

*Needs:* SingularRicciFlows §7.2; Poincare3D §§1.3, 6.2, 7.2, 12.1; GeometricTopology §§8.1, 8.2;
FreeGroupsAndLimitGroups §4.11 (Kurosh); Tau Ceti `TauCeti.IsIteratedConnectedSum`,
`TauCeti.IsPrimeManifold`, `TauCeti.IsAspherical`.

### 2.2 Elliptization and the Poincaré conjecture

Prove the **elliptization theorem**: a closed connected orientable 3-manifold with finite
fundamental group is a spherical space form (`TauCeti.HasGeometricStructure M .spherical`;
`hasGeometricStructure_spherical_of_finite_fundamentalGroup` in `Suggested.lean`). Route:
by §2.1 `M` is a connected sum of spherical space forms and copies of `S² × S¹`; no copy of
`S² × S¹` occurs and at most one summand has nontrivial `π₁`, since a free product of two
nontrivial groups is infinite; a summand with trivial `π₁` is a spherical space form `S³/Γ` with
`Γ` trivial, so `S³`; and `P # S³ ≅ P`. With `π₁ = 1` this recovers the Poincaré conjecture,
which Poincare3D proves and which this roadmap consumes from there. Deduce GeometricTopology
§8.6's elliptization statement (Morgan–Tian, Corollary 0.2(b)).

**Checks.**
- *Poincaré homology sphere.* Its fundamental group, the binary icosahedral group of order `120`,
  is finite, so it is `S³/Γ`, consistently with GeometricTopology §8.6's Check.
- *Trivial group.* With `π₁ = 1` the only summand is `S³/1 = S³`, which is the Poincaré
  conjecture.
- *Lens spaces.* `L(p, q)` has `π₁ = ℤ/p` and is spherical natively
  (`TauCeti.LensSpace.hasGeometricStructure_spherical`); the theorem does not decide which lens
  space a given manifold with `π₁ = ℤ/p` is.

*Needs:* §2.1; GeometricTopology §8.6; Tau Ceti
`TauCeti.HasGeometricStructure`, `TauCeti.ModelGeometry`.

### 2.3 Finite fundamental groups

Prove that a finite group `Γ` is the fundamental group of a closed orientable 3-manifold if and
only if it acts freely and orthogonally on `S³` (§2.2 and the covering correspondence), and deduce
the
classical necessary conditions: every abelian subgroup of `Γ` is cyclic, and `Γ` has at most one
element of order two, which is then central (an orthogonal fixed-point-free involution of `S³` is
`−1`; a free orthogonal action of `ℤ/p × ℤ/p` on `S³` would make the two commuting generators
simultaneously diagonalizable over `ℂ` with no common eigenvalue `1` for any nontrivial element,
which is impossible by counting). State Hopf's classification of the finite subgroups of `SO(4)`
acting freely on `S³` in the form of Aschenbrenner–Friedl–Wilton, §1.5: the
trivial group, the groups `Q₄ₙ`, `P₄₈`, `P₁₂₀`, `D_{2ᵏ(2n+1)}`, `P'_{8·3ᵏ}`, and the direct
products of any of these with a cyclic group of coprime order; prove it by the classification of
finite subgroups of `SU(2) × SU(2)` acting freely (Hopf; Scott, *The geometries of 3-manifolds*,
§4) and identify the groups with the presentations listed there. Deduce that every spherical space
form is Seifert fibred (Scott, §4; GeometricTopology §8.6's comparison) and that a closed
orientable 3-manifold with finite fundamental group and trivial first homology other than `S³` has
fundamental group `P₁₂₀` (Aschenbrenner–Friedl–Wilton, §1.5, citing Evans–Moser: the only
nontrivial perfect group in the list is `P₁₂₀`).

**Checks.**
- *`ℤ/2 × ℤ/2` does not occur.* It has an abelian non-cyclic subgroup and three involutions.
- *`Q₈` occurs.* The quaternion group acts freely on `S³ ⊂ ℍ` by left multiplication; it has one
  involution `−1`, central, and its abelian subgroups are cyclic.
- *Cyclic groups.* Every `ℤ/n` is the direct product of the trivial group with a cyclic group,
  realized by `L(n, 1)`; it has at most one involution and only cyclic abelian subgroups.

*Needs:* §2.2; GeometricTopology §8.6; Mathlib `Matrix.specialOrthogonalGroup`, `QuaternionGroup`.

### 2.4 Classification of spherical space forms

Prove: two spherical space forms with isomorphic fundamental groups are homeomorphic, unless the
group is cyclic; a spherical space form with cyclic fundamental group `ℤ/p` is a lens space
`L(p, q)`, and lens spaces are classified by GeometricTopology §5.4.2 (`L(p, q) ≅ L(p, q′)` exactly
when `q′ ≡ ±q^{±1} mod p`). Route: classify the free orthogonal actions on `S³` of each group in
§2.3's list up to conjugacy in `O(4)` (the classical classification of spherical 3-manifolds: Orlik,
*Seifert manifolds*, LNM 291 (1972), p. 113, as cited by Aschenbrenner–Friedl–Wilton, §2.1; Scott,
*The geometries of 3-manifolds*, §4). Every free orthogonal action preserves a Hopf fibration of
`S³` (left or right multiplication by unit quaternions), so the quotient is Seifert fibred over `S²`
with at most three exceptional fibres (Orlik, Chapter 6, Theorem 2, as cited by
Aschenbrenner–Friedl–Wilton, §1.5); compare the Seifert invariants of the quotients
(GeometricTopology §8.4) and show that for a non-cyclic group they are determined by the group up to
orientation. A spherical space form is the quotient of `S³` by a conjugate of such an action (it is
the quotient of its universal cover by the deck group, and an isometry of `S³` is orthogonal), so
its homeomorphism type is determined by the conjugacy class of the action. Deduce that the Poincaré
homology sphere is the only closed orientable 3-manifold other than `S³` with finite fundamental
group and trivial first homology (§2.3 for the group `P₁₂₀`).

**Checks.**
- *Lens spaces are the exception.* `L(5, 1)` and `L(5, 2)` have group `ℤ/5` and are not
  homeomorphic (`2 ≢ ±1 mod 5`).
- *`Q₈`.* Left multiplication and right multiplication by the unit quaternions `±1, ±i, ±j, ±k`
  are two free actions of `Q₈`; they are conjugate in `O(4)` by quaternion conjugation `x ↦ x̄`,
  so they give one manifold, as the theorem requires.

*Needs:* §2.3; GeometricTopology §§5.4.2, 8.4, 8.6.

### Dependencies

SingularRicciFlows §7.2; Poincare3D §§1.3, 6.2, 7.2, 12.1; GeometricTopology §§5.4.2, 8.1, 8.2,
8.4, 8.6; FreeGroupsAndLimitGroups §4.11.

## Layer 3: geometrization of closed manifolds

### 3.1 Late slices of an aspherical manifold

Prove: let `M` be a closed connected orientable aspherical (equivalently irreducible with infinite
`π₁`, GeometricTopology §8.1) 3-manifold and consider a Ricci flow with surgery from a normalized
metric on `M`. Then there is `T` such that for every `t ≥ T` the flow has no surgery after `T`, the
time-`t` slice `M_t` is nonempty, and every component of `M_t` is diffeomorphic to `M`. Route: by
SingularRicciFlows §7.2 item 3 there are finitely many surgeries, and after the last one every
component is aspherical; by the parameter-uniform form in SingularRicciFlows §7.2 item 2 (for
irreducible `M`), from some time on every component is a copy of `M` or of `S³`, and copies of `S³`
are not aspherical. The slice is nonempty: if the flow became extinct, Poincare3D §12.1 would
present `M` as a connected sum of spherical space forms and copies of `S² × S¹` (as in §2.1),
contradicting asphericity (a connected sum of such has a free product of finite and cyclic groups as
`π₁`).

**Checks.**
- *Hyperbolic manifolds.* For a closed hyperbolic `M` with the hyperbolic metric, the flow is
  `g_t = (1 + 4t) g₀`, without surgery; every slice is `M`.
- *Spherical manifolds are excluded.* For `S³/Γ` the flow becomes extinct (SingularRicciFlows §7.3
  item 4 for the singular flow); asphericity is what makes the slices nonempty.

*Needs:* SingularRicciFlows §7.2; Poincare3D §12.1; §2.1; GeometricTopology §8.1.

### 3.2 The thin part of a late slice

Prove (Perelman; Kleiner–Lott 2008, Proposition 92.12; Kleiner–Lott 2014, Theorem 17.3): let
`M_t` be the slices of a Ricci flow with surgery on a closed orientable 3-manifold, with metrics
`g_t`. There are a finite family `(H₁, x₁), …, (H_k, x_k)` of pointed complete finite-volume
hyperbolic 3-manifolds of sectional curvature `−1/4` (possibly `k = 0`) and, for all large `t`, a
compact codimension-zero submanifold `Y_t` of `H₁ ⊔ ⋯ ⊔ H_k`, the complement of disjoint open
horoball neighbourhoods of the cusps, and a smooth embedding `f_t : Y_t → M_t`, such that:

- `f_t` is `β(t)`-close to an isometry from `Y_t` to `(M_t, t⁻¹ g_t)`, with `β(t) → 0`, and its
  image contains the `β(t)`-thick part of `M_t`;
- the image under `f_t` of each boundary torus of `Y_t` is incompressible in `M_t`, and `f_t` is
  injective on `π₁` of each component of `Y_t`;
- the closure of `M_t ∖ f_t(Y_t)` is a circle-bundle graph manifold (Convention 7).

So `H_t = f_t(Y_t)` has boundary tori incompressible in `M_t`, the interior of each component of
`H_t` is diffeomorphic to the corresponding `Hᵢ` (a cusp of a finite-volume hyperbolic manifold
is a product `T² × [0, ∞)`, so removing a horoball neighbourhood does not change the interior up
to diffeomorphism), and the closure of `M_t ∖ H_t` is a graph manifold by §1.1.

Route (Kleiner–Lott's):

- SingularRicciFlows §7.2 item 3 gives finitely many surgeries and `|Rm| < C t⁻¹` for large `t`.
- SingularRicciFlows §7.2 item 4 gives the hyperbolic thick part. Its exact form is Kleiner–Lott
  2008, Proposition 90.1: a fixed finite family `(Hᵢ, xᵢ)`, maps `f(t)` on
  `⋃ B(xᵢ, 1/α(t))` that are `α(t)`-close to isometries in `C^{[1/α(t)]}`, change slowly with
  `t`, and have images containing the `α(t)`-thick part `M⁺(α(t), t)`. The
  `π₁`-injectivity of the truncated pieces is Kleiner–Lott 2008, Proposition 91.2. This section
  states these forms and proves them by Kleiner–Lott's §§90–91 from the hyperbolic limits of
  item 4 and the curvature estimate of Kleiner–Lott 2008, Lemma 88.1.
- Truncate along horospherical tori at distance about `1/(2β(t))` from the base points
  (Kleiner–Lott 2008, (92.11); Kleiner–Lott 2014, after Theorem 17.1) to get `Y_t`.
- The thin part. Kleiner–Lott 2014, Theorem 17.3, proves that `M_t ∖ f_t(Y_t)` is a graph manifold
  along every sequence `t_α → ∞`, which gives the statement for all large `t`. Its proof checks
  the hypotheses of the collapsing theorem for manifolds with almost cuspidal boundary,
  Kleiner–Lott 2014, Theorem 16.1. Conditions (1) and (2) of that theorem come from the
  almost-isometric embedding near the truncation tori, and condition (3) comes from the thick part
  having been removed. Condition (4) comes from the derivative bounds of Kleiner–Lott 2008,
  Lemma 92.13, with the volume comparison of Kleiner–Lott 2008, Lemma 88.1. Theorem 16.1 is
  proved here by Kleiner–Lott 2014's route; its closed case is SingularRicciFlows §7.2 item 6.

This statement is analytic, and SingularRicciFlows §7.2 is where it naturally lives; it is stated
and proved here because SingularRicciFlows §7.2 item 6 states only the closed form, Kleiner–Lott
2014, Theorem 1.3.

**Checks.**
- *Nil manifolds.* A Nil manifold carries no hyperbolic metric of finite volume and is the
  second example of Kleiner–Lott 2008, Remark 92.7, for the collapsing theorems: `k = 0` and the
  whole slice is the thin part, a graph manifold.
- *`Σ × S¹`.* For `Σ` a closed hyperbolic surface the rescaled flow collapses the circle factor
  (Kleiner–Lott 2008, Remark 92.7): again `k = 0`.
- *Compressible truncation tori would break §1.4.* Kleiner–Lott 2008, Appendix I, recalls that
  `S³` is the union of a solid torus and a hyperbolic knot exterior; π₁-injectivity of the
  truncated pieces is what excludes such decompositions in a late slice.

*Needs:* §1.1; SingularRicciFlows §7.2; Poincare3D §7.2.

### 3.3 The thick–thin decomposition of a late slice

Prove: in the situation of §3.1, for all large `t` each component of the slice `M_t`, which is a
copy of `M`, contains a compact codimension-zero submanifold `H` with the three properties of
§1.4: its boundary tori are incompressible, the interior of each component is diffeomorphic to a
complete finite-volume hyperbolic manifold, and the closure of the complement is a graph manifold.
Route: take `H_t` from §3.2 and intersect it with the component; a torus incompressible in
`M_t` and contained in one component is incompressible in that component.

**Checks.**
- *Closed hyperbolic `M`.* Then `k = 1`, `H₁` is `M` with the metric of curvature `−1/4`, `Y_t` is
  all of `H₁`, and the thin part is empty.
- *Nil manifolds and `Σ × S¹`.* Here `H = ∅` and the component is its own thin part (§3.2's
  Checks).

*Needs:* §§3.1, 3.2.

### 3.4 The geometrization theorem

Prove `TauCeti.GeometrizationConjecture`: every closed connected orientable irreducible smooth
3-manifold `M` (given as in its statement, a `MetricSpace` with a smooth atlas) has a geometric
torus decomposition (`geometrizationConjecture` in `Suggested.lean`). Route: if `π₁(M)` is finite,
`M` is a spherical space form (§2.2), hence Seifert fibred (§2.3), and the empty family is a
geometric torus decomposition
(`TauCeti.isGeometricTorusDecomposition_of_isEmpty_of_isSeifertFibered`). Otherwise `M` is
aspherical (GeometricTopology §8.1); choose a smooth Riemannian metric and rescale it to be
normalized (Poincare3D §1.3), run the Ricci flow with surgery, and apply §1.4 to a component of a
late slice with the submanifold of §3.3, transporting the decomposition to `M` along a
diffeomorphism (§3.1). This discharges GeometricTopology §8.6's target, and the hypothesis that
SeifertFiberedSpaces §§5.4 and 6.2 and GeometricTopologyPartII §8.4 take.

Deduce Aschenbrenner–Friedl–Wilton's Theorem 1.14 for closed manifolds: the JSJ pieces of a closed
orientable irreducible 3-manifold (GeometricTopologyPartII §8.1) are Seifert fibred or
finite-volume hyperbolic. A JSJ piece with boundary that is atoroidal and not Seifert fibred is
finite-volume hyperbolic by GeometricTopologyPartII §8.4. When the JSJ family is empty, `M` is
Seifert fibred or atoroidal, since the empty family is then a torus decomposition
(`TauCeti.IsJSJDecomposition`; `TauCeti.isJSJDecomposition_of_isEmpty` is the converse); in the
atoroidal case the
geometric torus decomposition has no tori, since they would be incompressible, so `M` is Seifert
fibred or hyperbolic. `T³` is an example of the Seifert case: its JSJ family is empty and it is
toroidal.

**Checks.**
- *`S² × S¹` is excluded.* It is prime but not irreducible; it is Seifert fibred, so the
  conclusion holds for it anyway, but the hypothesis `TauCeti.IsSphereBoundsBall` fails.
- *Weeks manifold.* It is closed hyperbolic, non-Haken, and its decomposition is empty.
- *Glued trefoil exteriors.* The decomposition is the gluing torus, with two Seifert pieces.

*Needs:* §§1.4, 2.2, 2.3, 3.1, 3.3; Poincare3D §1.3; GeometricTopology §§8.1, 8.6;
GeometricTopologyPartII §§8.1, 8.4; Tau Ceti `TauCeti.GeometrizationConjecture`,
`TauCeti.isGeometricTorusDecomposition_of_isEmpty_of_isSeifertFibered`,
`TauCeti.isJSJDecomposition_of_isEmpty`.

### 3.5 Closed hyperbolization and Thurston's geometries

Prove the **hyperbolization theorem for closed manifolds**: a closed connected orientable
irreducible smooth 3-manifold that is atoroidal and not Seifert fibred carries a hyperbolic metric
for its given smooth structure (`TauCeti.IsHyperbolic`; `isHyperbolic_of_isAtoroidal` in
`Suggested.lean`). Route: a geometric torus decomposition (§3.4) has no tori, since they would be
incompressible; so `M` is Seifert fibred or finite-volume hyperbolic, hence hyperbolic
(`TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`). Deduce the form that
SuturedManifoldsAndTautFoliations §9.6 uses: a closed orientable atoroidal Haken manifold that is
not Seifert fibred is hyperbolic. Prove that `M` is hyperbolic exactly when it is irreducible, has
infinite fundamental group and `π₁(M)` contains no subgroup isomorphic to `ℤ²` (homotopically
atoroidal, Convention 4; `isHyperbolic_iff_isSphereBoundsBall_infinite_noZSq` in `Suggested.lean`).
A closed hyperbolic manifold has no `ℤ²` (GeometricTopology §7.2), infinite `π₁`, and is
irreducible: its universal cover is `ℍ³`, so `π₂ = 0` and every embedded sphere is null-homotopic; a
null-homotopic embedded sphere bounds a homotopy ball (Morgan–Tian, proof of Claim 18.8, as used in
SingularRicciFlows §7.2), which is a ball by the Poincaré conjecture (§2.2). Conversely an
incompressible torus or a Seifert fibration with infinite `π₁` gives a `ℤ²` (the fibre and a lift of
an infinite-order element of the base orbifold group).

Deduce Thurston's form (Aschenbrenner–Friedl–Wilton, Theorem 1.19, closed case): every closed
orientable irreducible 3-manifold that is not a Sol manifold is cut by a finite family of disjoint
incompressible tori and Klein bottles, unique up to isotopy for a minimal family, into pieces each
of which has a geometric structure of finite volume modelled on one of the eight geometries; a Sol
manifold is itself geometric. Route: Aschenbrenner–Friedl–Wilton's proof of Theorem 1.19, from
§3.4, §1.5 (Seifert pieces with torus boundary carry finite-volume `ℍ² × ℝ` structures),
GeometricTopology §8.6 (closed Seifert fibred manifolds carry one of six geometries; Sol manifolds)
and the replacement of a JSJ torus bounding a twisted `I`-bundle over the Klein bottle by its core
Klein bottle.

**Checks.**
- *Small Seifert spaces.* The Seifert fibred space over `S²` with exceptional fibres of orders
  `2, 3, 7` and nonzero Euler number is irreducible, atoroidal in the embedded sense and not
  hyperbolic: it is Seifert fibred with `ℤ² ≤ π₁`. The hypothesis "not Seifert fibred" is needed,
  and is the difference between the embedded and homotopical notions of atoroidal.
- *Finite `π₁`.* A spherical space form is atoroidal and Seifert fibred, so the theorem does not
  apply to it; without "not Seifert fibred" it would assert that `S³` is hyperbolic.
- *Anosov torus bundles.* They are toroidal (the fibre); Thurston's form leaves them whole as Sol
  manifolds while the torus decomposition cuts them along the fibre.

*Needs:* §§1.5, 2.2, 3.4; SingularRicciFlows §7.2; GeometricTopology §§7.2, 7.3, 8.4, 8.6;
GeometricTopologyPartII §8.1; Tau Ceti
`TauCeti.IsHyperbolic`, `TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`, `TauCeti.IsAtoroidal`.

### Dependencies

Layers 1–2; SingularRicciFlows §7.2; Poincare3D §§1.3, 7.2, 12.1; GeometricTopology §§7.2, 7.3,
8.1, 8.4, 8.6; GeometricTopologyPartII §§8.1, 8.4.

## Layer 4: torus boundary and hyperbolization with cusps

### 4.1 Geometrization with torus boundary

Prove: every torus-ended (Convention 5), connected, orientable, irreducible smooth 3-manifold `N`
has a geometric torus decomposition (`exists_isGeometricTorusDecomposition_of_hasTorusEnds` in
`Suggested.lean`); equivalently (§1.3) the interior of every compact connected orientable
irreducible 3-manifold `M̄` whose boundary is a union of tori. Route: if a boundary torus
of `M̄` is compressible then `M̄` is a solid torus (irreducibility and the loop theorem,
GeometricTopology §8.1), Seifert fibred. Otherwise the relative JSJ theorem (GeometricTopologyPartII
§8.2) gives a characteristic torus family with Seifert fibred or atoroidal pieces; an atoroidal
piece with nonempty boundary that is not Seifert fibred is finite-volume hyperbolic by
GeometricTopologyPartII §8.4, whose hypothesis `TauCeti.GeometrizationConjecture` is §3.4; if the
family is empty and `∂M̄ = ∅`, §3.4 applies directly. The tori of the family, moved into the
interior, form the decomposition.

Deduce Aschenbrenner–Friedl–Wilton's Theorem 1.16 (the JSJ tori of the double `DM̄` are the two
copies of the JSJ tori of `M̄` together with the boundary tori that bound hyperbolic pieces) and
Theorem 1.15 for closed manifolds and torus-ended manifolds: a finite cover of a closed orientable
irreducible 3-manifold is irreducible (the equivariant sphere theorem,
MinimalSurfacesInThreeManifolds §6.6), the preimage of the JSJ tori is the JSJ family of the cover,
and the cover is hyperbolic or Seifert fibred exactly when the base is; for torus-ended manifolds
through the double. Deduce Aschenbrenner–Friedl–Wilton's Theorem 1.19 with toroidal boundary: for
`M̄` other than `S¹ × D²`, `T² × [0, 1]` and the twisted `I`-bundle over the Klein bottle, a minimal
family of disjoint incompressible tori and Klein bottles cuts `M̄` into geometric pieces, by their
proof from the decomposition above and the identification of Seifert fibred and Sol pieces with
geometries (§1.5 for Seifert pieces with torus boundary, the bounded case of their Theorem 1.17;
GeometricTopology §8.6 for closed Seifert fibred manifolds and for Sol manifolds, their Theorem
1.18). Route for the JSJ
statements: Aschenbrenner–Friedl–Wilton's Proposition 1.9 (tori with Seifert or atoroidal pieces,
and distinct fibres across tori between Seifert pieces, are the JSJ tori), which
CharacteristicSubmanifoldsOfThreeManifolds §6.5 proves from the enclosing theorem.

**Checks.**
- *Solid torus.* Its interior is torus-ended with one end, irreducible and Seifert fibred; the
  boundary torus compresses, which is the first case of the route.
- *Twisted `I`-bundle over the Klein bottle.* Its interior is torus-ended, Seifert fibred in two
  ways, with the empty decomposition.
- *Figure-eight knot exterior.* Its interior is finite-volume hyperbolic, with the empty
  decomposition.

*Needs:* §§1.3, 1.5, 3.4; GeometricTopology §§8.1, 8.6; GeometricTopologyPartII §§8.2, 8.4;
MinimalSurfacesInThreeManifolds §6.6; CharacteristicSubmanifoldsOfThreeManifolds §6.5.

### 4.2 Hyperbolization with cusps

Prove: a torus-ended, connected, orientable, irreducible smooth 3-manifold `N` that is atoroidal and
not Seifert fibred is finite-volume hyperbolic (`TauCeti.IsFiniteVolumeHyperbolic`;
`isFiniteVolumeHyperbolic_of_isAtoroidal` in `Suggested.lean`). This is
Thurston's hyperbolization theorem for Haken manifolds with torus boundary (Thurston, *Three
dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull. Amer. Math. Soc. 6 (1982),
Theorem 2.6), together with the closed case of §3.5. Route: with no ends, §3.5; with ends, the
statement of GeometricTopologyPartII §8.4, "Hyperbolicity of atoroidal pieces", whose hypothesis
`TauCeti.GeometrizationConjecture` is §3.4, transported to `N` through §1.3. The hyperbolic metric
is unique up to isometry (GeometricTopology §7.3, Mostow–Prasad). This is the form consumed by
TamenessAndTheCoveringTheorem and by the virtual Haken theorem.

State Aschenbrenner–Friedl–Wilton's Theorem 1.13 in their homotopical sense of atoroidal, with its
exceptions made explicit: a compact orientable irreducible 3-manifold `M̄` with empty or toroidal
boundary, infinite `π₁`, in which every `π₁`-injective map of a torus is homotopic into `∂M̄`, is
hyperbolic unless it is `S¹ × D²`, `T² × [0, 1]` or the twisted `I`-bundle over the Klein bottle. As
printed (their §1.5) the theorem omits these three, which satisfy its hypotheses and are not
hyperbolic. Route: an incompressible torus is `π₁`-injective, so `M̄` is atoroidal and the theorem
above applies unless `M̄` is Seifert fibred; a Seifert fibred `M̄` with infinite `π₁` other than the
three exceptions contains a `π₁`-injective torus (the fibre and a lift of an infinite-order element
of the base orbifold group) not homotopic into the boundary.

**Checks.**
- *`T² × ℝ`.* Atoroidal (its incompressible tori are peripheral) and Seifert fibred: excluded by
  the hypothesis, as it must be, since its `π₁ = ℤ²` is not the group of a finite-volume
  hyperbolic manifold with two cusps.
- *Whitehead link exterior.* Atoroidal, not Seifert fibred, two ends; hyperbolic of volume
  `3.6638…` (GeometricTopology §7.3's Check).
- *Torus-knot exteriors.* Atoroidal and Seifert fibred: excluded. In the homotopical form, the
  trefoil exterior contains the `π₁`-injective torus spanned by the fibre and a lift of an
  infinite-order element of the base group `ℤ/2 ∗ ℤ/3`, which is not homotopic into the boundary.
- *The three exceptions.* `S¹ × D²` has no `π₁`-injective torus at all; in `T² × [0, 1]` and the
  twisted `I`-bundle over the Klein bottle every `ℤ²` is (virtually) peripheral; none is hyperbolic.

*Needs:* §§1.3, 3.4, 3.5; GeometricTopology §7.3; GeometricTopologyPartII §8.4; Tau Ceti
`TauCeti.IsFiniteVolumeHyperbolic`, `TauCeti.IsAtoroidal`.

### Dependencies

Layers 1, 3; GeometricTopology §§7.3, 8.1, 8.6; GeometricTopologyPartII §§8.2, 8.4;
MinimalSurfacesInThreeManifolds §6.6; CharacteristicSubmanifoldsOfThreeManifolds §6.5.

## Layer 5: acylindrical manifolds and totally geodesic boundary

### 5.1 Doubles of acylindrical manifolds

Let `M` be a compact connected orientable irreducible 3-manifold whose boundary is nonempty,
incompressible, and has no sphere or torus components (every component has genus at least two).
Suppose `M` is atoroidal and acylindrical (Conventions 3–4). Let `DM = M ∪_∂ M` be the double and
`τ` its reflection, an orientation-reversing involution fixing `∂M`. Prove:

- `DM` is closed, orientable and irreducible, and `∂M` is incompressible in it, so `DM` is Haken
  (the gluing lemma, CharacteristicSubmanifoldsOfThreeManifolds §3.1);
- `DM` is atoroidal: an incompressible torus `T ⊂ DM`, isotoped to meet `∂M` transversely in a
  minimal number of curves, meets each copy of `M` in incompressible annuli, each essential by
  minimality, so there are none and `T` lies in one copy of `M`, where it is compressible since
  `M` is atoroidal without torus boundary components; contradiction (Thurston; the argument is
  the one sketched in Calegari–Freedman–Walker, Remark 5.2, for "AB is atoroidal");
- `DM` is not Seifert fibred: otherwise the incompressible surface `∂M`, which may be
  disconnected, would be isotopic to a union of vertical and horizontal surfaces (GeometricTopology
  §8.4, applied to the components one at a time, the later isotopies fixing the components
  already arranged); vertical surfaces are tori or annuli, so every component is horizontal, and
  cutting a Seifert fibred space along a horizontal surface gives an `I`-bundle (GraphManifolds
  §2.8), so `M` would be an `I`-bundle over a compact surface of negative Euler characteristic.
  Such an `I`-bundle is not acylindrical: the vertical annulus over an essential two-sided simple
  closed curve of the base is essential (CharacteristicSubmanifoldsOfThreeManifolds §2.2),
  contradicting acylindricity.

**Checks.**
- *Products.* `S × [0, 1]` for `S` closed of genus two has incompressible boundary and is
  atoroidal, but contains essential annuli; its double `S × S¹` is Seifert fibred, which is why
  acylindricity is assumed.
- *Handlebodies.* A genus-two handlebody is irreducible and atoroidal, but its boundary
  compresses; its double `#₂(S² × S¹)` is reducible. Incompressible boundary is assumed.

*Needs:* GeometricTopology §§8.3, 8.4; GraphManifolds §2.8;
CharacteristicSubmanifoldsOfThreeManifolds §§2.2, 3.1.

### 5.2 Totally geodesic boundary

Prove (Thurston; the form of Calegari–Freedman–Walker, Remark 5.2, with closed `S`): with `M` as in
§5.1, `M` carries a hyperbolic metric with totally geodesic boundary (a smooth metric of constant
curvature `−1` locally modelled on a closed half-space of `ℍ³` bounded by a plane), unique up to
isometry; any two such metrics are related by an isometry homotopic to the identity. Route (the
roadmap's own assembly of standard steps; the closed hyperbolization is §3.5):

- by §5.1 and §3.5, `DM` carries a hyperbolic metric; `Γ = π₁(DM)` acts on `ℍ³`;
- by Mostow rigidity (GeometricTopology §7.2) the automorphism of `Γ` induced by `τ` (for a lift
  `τ̃` of `τ` fixing a lift of a point of `∂M`) is conjugation by an isometry `σ̃` of `ℍ³`
  normalizing `Γ`; `σ̃²` centralizes `Γ`, a lattice, so `σ̃² = 1`, and `γτ̃ ↦ γσ̃` is an isomorphism
  `ψ` from the group `Γ' = ⟨Γ, τ̃⟩` acting on the universal cover of `DM` onto a discrete group of
  isometries;
- for a lift `P` of a component `S` of `∂M` with stabilizer `Γ_P ≅ π₁(S)`, let `r` be the lift of
  `τ` fixing `P` pointwise. Its fixed set is exactly `P`: `P` separates the universal cover into two
  sides, `r` exchanges them (it does so near `P`, where `τ` exchanges the two copies of `M`), so a
  fixed point off `P` would lie on both sides. `r` centralizes `Γ_P` (for `γ ∈ Γ_P`, the deck
  transformations `γ` and `rγr⁻¹` agree on `P`, hence are equal), so `ψ(r)` is an
  orientation-reversing isometric involution of `ℍ³` centralizing `Γ_P`; such an involution is the
  reflection in a plane or the inversion in a point (its `−1`-eigenspace in `O⁺(3, 1)` is a
  spacelike line or a spacelike 3-space), and an inversion in a point is excluded because its
  centralizer fixes that point and so is finite, while `Γ_P` is infinite; so `ψ(r)` is the
  reflection in a plane `P''` preserved by `Γ_P`, and the stabilizer of `P''` in `Γ`, which commutes
  with `ψ(r)`, corresponds under `ψ` to the stabilizer of `P` and so equals `Γ_P`;
- so `P''/Γ_P` is a closed totally geodesic surface `Φ_S` embedded in `DM` (it is a component of the
  fixed set of the isometry `σ` covered by `ψ(r)`), with `π₁`-image conjugate to that of `S`; `Φ_S`
  and `S` are homotopic (realization of isomorphisms of surface groups by maps, TeichmullerGeometry
  §5.1, and asphericity of `DM`);
- distinct components `S ≠ S′` of `∂M` give distinct `Φ_S`: otherwise `S` and `S′` are homotopic,
  hence parallel (CharacteristicSubmanifoldsOfThreeManifolds §2.1); a component of `∂M` inside the
  product region is incompressible there, hence horizontal
  (CharacteristicSubmanifoldsOfThreeManifolds §2.2), so choosing `S, S′` adjacent the region between
  them is a copy of `M`, and `M ≅ S × [0, 1]`, which is not acylindrical;
- homotopic disjoint families of incompressible surfaces in the Haken manifold `DM` are isotopic
  (Waldhausen, CharacteristicSubmanifoldsOfThreeManifolds §2.1), and the isotopy can be taken smooth
  (GeometricTopology §11.2), so a diffeotopy carries `∂M` onto `⋃ Φ_S` and `M` onto the closure of a
  component of `DM ∖ ⋃ Φ_S`, which inherits a hyperbolic metric with totally geodesic boundary.

Uniqueness: two such metrics double to hyperbolic metrics on `DM`, which are isometric by an
isometry homotopic to the identity (Mostow), and that isometry commutes with `τ` up to homotopy,
hence exactly (an isometry homotopic to the identity is the identity, GeometricTopology §7.2), so it
preserves the fixed set and the copies of `M`.

**Checks.**
- *Doubles of hyperbolic manifolds.* If `M` already has a hyperbolic metric with totally
  geodesic boundary, the doubled metric on `DM` is smooth and hyperbolic, `τ` is an isometry, and
  the route returns that metric, as uniqueness requires.
- *Boundary tori.* For a knot exterior the boundary is a torus; the theorem does not apply, and
  the corresponding statement is the cusped one of §4.2 (no totally geodesic boundary).

*Needs:* §§3.5, 5.1; GeometricTopology §§7.1, 7.2, 11.2; TeichmullerGeometry §5.1;
CharacteristicSubmanifoldsOfThreeManifolds §§2.1, 2.2.

### 5.3 The pared form

Prove the finite-type form of Calegari–Freedman–Walker, Remark 5.2 (with §4.1 of that paper for the
setting). Let `(Â, P)` be a pared manifold (CharacteristicSubmanifoldsOfThreeManifolds §1.5): `Â`
compact, connected, orientable and irreducible; `P = ∂_v Â ⊂ ∂Â` a disjoint union of
incompressible annuli and tori containing every torus component of `∂Â`; every `ℤ² ≤ π₁(Â)`
conjugate into `π₁` of a component of `P`; every `π₁`-injective map of an annulus with boundary
in `P` homotopic rel boundary into `P`. Suppose it is *pared acylindrical* in Thurston's sense
(Thurston, *Hyperbolic structures on 3-manifolds I*, §7): `∂_h Â = ∂Â ∖ int P` is incompressible,
and every `π₁`-injective map of a cylinder `(S¹ × [0, 1], S¹ × {0, 1}) → (Â, ∂_h Â)` is homotopic
rel boundary into `∂Â`. The definition quantifies over maps; the wording with embedded annuli,
that `Â` has no essential annulus in the sense of Convention 3 (not parallel into `∂Â`) with
boundary in `∂_h Â`, is weaker (Checks). Suppose `∂_h Â ≠ ∅` and
`π₁(Â)` is not virtually abelian. Then every component of `∂_h Â` has negative Euler
characteristic, and `Â ∖ P` carries a complete hyperbolic metric of finite volume with totally
geodesic boundary `∂_h Â ∖ ∂P`, unique up to isometry.

Prove first the pared analogue of §5.1: the double `DÂ` of `Â` along `∂_h Â` is irreducible
(CharacteristicSubmanifoldsOfThreeManifolds §3.1); its boundary consists of two copies of each torus
of `P` and the double of each annulus of `P`, all tori; and its interior `N` is torus-ended (§1.3),
atoroidal and not Seifert fibred. Atoroidal: an incompressible torus in `DÂ` meeting `∂_h Â`
minimally meets each copy of `Â` in incompressible annuli with boundary in `∂_h Â`, each homotopic
rel boundary into `∂Â` by acylindricity, hence parallel into `∂Â` (Waldhausen's theorem relative to
a boundary pattern, CharacteristicSubmanifoldsOfThreeManifolds §2.1); a parallelism into `∂_h Â`
reduces the intersection, so the parallelism region contains a component of `P` and the torus is
parallel to its double, a boundary torus; a torus missing `∂_h Â` lies in one copy of `Â`, where its
`ℤ²` is conjugate into a component of `P`, and it is parallel to the corresponding boundary torus.
Not Seifert fibred: as in §5.1, `∂_h Â` would be horizontal and `Â` an `I`-bundle over a component
`F` of `∂_h Â`; since `π₁(Â)` is not virtually abelian, `F` has negative Euler characteristic and so
carries a closed curve that is not homotopic into `∂F`, simple or not (the figure-eight curve when
`F` is a pair of pants), and the vertical cylinder over it is a `π₁`-injective cylinder with
boundary in `∂_h Â` not homotopic rel boundary into `∂Â`, contradicting acylindricity. The
components of `∂_h Â` have negative Euler characteristic, by the pared conditions alone. A sphere
component makes `Â` a ball, and a torus component is excluded because `P` contains every torus of
`∂Â`. A disc component has its boundary on an annulus of `P`, which would then be compressible. An
annulus component `A` has its boundary circles on annuli `P₁, P₂` of `P`. If `P₁ ≠ P₂`, then `A`
pushed into `Â` is a `π₁`-injective cylinder with boundary in `P`, and it is not homotopic rel
boundary into `P`, against the pared condition. If `P₁ = P₂`, then `A ∪ P₁` is a torus component of
`∂Â` not contained in `P`. So every component of `∂_h Â` has negative Euler characteristic.

Route for the metric (the roadmap's own, after §5.2):

- `N` is finite-volume hyperbolic by §4.2, and the reflection `τ` of the double is homotopic to an
  isometry `σ` by Mostow–Prasad (GeometricTopology §7.3); the lifts and the reflection argument of
  §5.2 apply verbatim and give, for each component `S` of `∂_h Â`, a plane `P''` with stabilizer
  `Γ_S ≅ π₁(S)`;
- the peripheral elements of `Γ_S` lie in cusp groups of `N`, so they are parabolic; `Φ_S =
  P''/Γ_S` is a component of the fixed set of the isometric involution `σ` of `N`, hence properly
  embedded, and it meets each cusp of `N` in finitely many totally geodesic half-annuli asymptotic
  to the cusp; so `Φ_S` has finite area and is homeomorphic to the interior of `S`;
- truncate `N` along horospherical tori meeting the `Φ_S` in horocycles; in the resulting compact
  manifold, homotopic to `DÂ`, the truncated `Φ_S` and `S` are essential surfaces admissible for
  the boundary pattern given by the components of `P` and of `∂_h Â`, homotopic as admissible maps;
  Waldhausen's theorem relative to a boundary pattern (CharacteristicSubmanifoldsOfThreeManifolds
  §2.1) makes them isotopic, and GeometricTopology §11.2 makes the isotopy smooth;
- uniqueness as in §5.2, with Mostow–Prasad.

**Checks.**
- *Closed case.* With `P = ∅` this is §5.2.
- *Map-based acylindricity is needed.* For `P₀` a pair of pants, `(P₀ × [0, 1], ∂P₀ × [0, 1])` has
  no essential embedded annulus (Convention 3) with boundary in `∂_h Â = P₀ × {0, 1}`, every
  simple closed curve of `P₀` being peripheral, so it is acylindrical in the embedded wording; but
  the cylinder over a figure-eight curve of `P₀` is essential, so it is not pared acylindrical in
  Thurston's sense, and its double along `∂_h Â` is `P₀ × S¹`, Seifert fibred. It has no
  hyperbolic structure with totally geodesic boundary.
- *Annuli in `∂_h Â`.* For `Â = S¹ × D²` and `P` one longitudinal annulus, `∂_h Â` is an annulus
  and `Â ∖ P` has no hyperbolic metric with totally geodesic boundary; the pair is not pared, since
  the boundary torus is not contained in `P`, as the annulus case of the argument above says.
- *Products are excluded.* For `S` a once-punctured torus, `Â = S × [0, 1]` with
  `∂_v Â = ∂S × [0, 1]` has `∂_h Â = S × {0, 1}` of Euler characteristic `−1` each, but
  `γ × [0, 1]` for an essential simple closed curve `γ ⊂ S` is an incompressible annulus with
  boundary in `∂_h Â` not parallel into `∂Â`; its double along `∂_h Â` is `S × S¹`, Seifert
  fibred.

*Needs:* §§1.3, 4.2, 5.1, 5.2; GeometricTopology §§7.3, 11.2;
CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 2.1, 3.1.

### Dependencies

Layers 1, 3–4; GeometricTopology §§7.1–7.3, 8.3, 8.4, 11.2; GraphManifolds §2.8;
TeichmullerGeometry §5.1; CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 2.1, 2.2, 3.1.

## Layer 6: the Seifert fibre space theorem and the torus theorem

### 6.1 The Seifert fibre space theorem

Prove: a compact connected orientable irreducible 3-manifold `M` (boundary allowed) whose
fundamental group is infinite and contains an infinite cyclic normal subgroup is Seifert fibred.
This removes the geometrization hypothesis from SeifertFiberedSpaces §6.2, which proves the
statement for `∂M ≠ ∅` or `M` Haken and, for closed `M`, under the hypothesis
`TauCeti.GeometrizationConjecture`; that hypothesis is §3.4. State Aschenbrenner–Friedl–Wilton's
Theorem 3.5 for manifolds with empty or toroidal boundary in the same form, and the converse for
`π₁` infinite (the fibre subgroup of a Seifert fibration with infinite `π₁` is infinite cyclic and
normal, SeifertFiberedSpaces Layer 2). For closed `M` with infinite `π₁`: `M` is Seifert fibred if
and only if `π₁(M)` has an infinite cyclic normal subgroup
(`isSeifertFibered_iff_exists_normal_infiniteCyclic` in `Suggested.lean`).

**Checks.**
- *Weeks manifold.* Closed, irreducible, not Haken, hyperbolic; its `π₁` has trivial centre and no
  infinite cyclic normal subgroup (GeometricTopology §7.3), consistently.
- *Finite groups.* `S³/Q₈` has finite `π₁`, so the hypothesis "infinite" fails; it is nonetheless
  Seifert fibred (§2.3), and `π₁` has no infinite subgroup at all.

*Needs:* §3.4; SeifertFiberedSpaces §6.2 and SeifertFiberedSpaces Layer 2; Tau Ceti
`TauCeti.IsSeifertFibered`.

### 6.2 The torus theorem

Prove: a closed connected orientable irreducible 3-manifold `M` with `ℤ² ≤ π₁(M)` contains an
incompressible torus or is Seifert fibred (`not_isAtoroidal_or_isSeifertFibered` in
`Suggested.lean`: for closed `M`, `TauCeti.IsAtoroidal` fails exactly when there is a locally flat
incompressible torus, `TauCeti.isAtoroidal_iff_of_compactSpace`); and for compact `M` with
incompressible torus boundary, a `ℤ² ≤ π₁(M)` not conjugate into a peripheral subgroup gives an
essential torus or a Seifert fibration. Route: Scott's group form for closed `M` (`ℤ² ≤ π₁(M)` gives
an incompressible torus or a nontrivial cyclic normal subgroup;
CharacteristicSubmanifoldsOfThreeManifolds §5.4) and the Haken form
(CharacteristicSubmanifoldsOfThreeManifolds §5.3), with §6.1 in the cyclic-normal-subgroup case (a
nontrivial cyclic normal subgroup of `π₁(M)` is infinite cyclic, `M` being aspherical,
GeometricTopology §8.1, so that `π₁(M)` is torsion-free).

**Checks.**
- *Small Seifert spaces.* The Seifert fibred space over `S²(2, 3, 7)` has `ℤ² ≤ π₁` and no
  incompressible torus; the theorem gives the Seifert alternative.
- *Closed hyperbolic manifolds.* They have no `ℤ²`, so the theorem says nothing about them.

*Needs:* §6.1; GeometricTopology §8.1; CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 5.4;
Tau Ceti `TauCeti.IsAtoroidal`, `TauCeti.IsSeifertFibered`.

### Dependencies

Layer 3; SeifertFiberedSpaces §6.2 and SeifertFiberedSpaces Layer 2; GeometricTopology §§7.3, 8.1;
CharacteristicSubmanifoldsOfThreeManifolds §§5.3, 5.4.

## Layer 7: residual finiteness

### 7.1 Hyperbolic pieces

Let `N` be a connected orientable finite-volume hyperbolic 3-manifold and `Γ = π₁(N) ≤ PSL₂(ℂ)`
(GeometricTopology §7.1), with a lift to `SL₂(ℂ)` (GeometricTopologyPartII §1.2). Choose, for each
of the finitely many conjugacy classes of peripheral subgroups, a representative `P` and a matrix
conjugating `P` into the stabilizer of `∞`; let `A ⊂ ℂ` be the subring generated by the entries of
a finite generating set of the lift, of these matrices and of their inverses. Prove:

- `Γ` is linear over the finitely generated ring `A`, hence residually finite (Malcev,
  ResidualFinitenessAndSubgroupSeparability §3.2);
- every peripheral subgroup `P ≅ ℤ²` is separable in `Γ`: after the chosen conjugation `P` fixes
  `∞` and is the full stabilizer of `∞` in `Γ` (GeometricTopology §7.3: maximal parabolic
  subgroups); for `g ∉ P` the lower-left entry `c` of a lift of `g` is nonzero, and
  ResidualFinitenessAndSubgroupSeparability §3.1 gives an ideal `I` of `A` of finite index with
  `c ∉ I`; in the finite group `PSL₂(A/I)` the image of `P` is upper triangular and that of `g` is
  not, whatever the signs of the lifts (Hempel 1987; Long–Niblo prove separability of
  incompressible boundary subgroups in general);
- for every `m ≥ 1` and every finite family `N₁, …, N_r` of such manifolds there are `ν ≥ 1` and
  normal `νm`-characteristic subgroups `Kᵢ ⊴ π₁(Nᵢ)` (Hamilton, Lemma 5, as quoted in
  Wilton–Zalesskii, Lemma 3.3). Route: Hamilton's, through principal congruence kernels
  `ker(Γ → PSL₂(A/I))` for ideals `I` of finite index. After conjugation a peripheral subgroup is
  `{±(1 x; 0 1) : x ∈ Λ}` for an additive lattice `Λ ≅ ℤ²` in `A`, and its intersection with the
  kernel is `{x ∈ Λ : x ∈ I}` up to sign, which `PSL₂` makes irrelevant; the work is to choose `I`
  with `Λ ∩ I = νmΛ` for all peripheral lattices at once, using the module form of
  ResidualFinitenessAndSubgroupSeparability §3.1.

**Checks.**
- *Figure-eight knot group.* It lies in `PSL₂(ℤ[ω])` with `ω` a primitive cube root of unity,
  and its peripheral subgroup is generated by the images of `(1 1; 0 1)` and `(1 2√−3; 0 1)`;
  reduction modulo the prime `2` of `ℤ[ω]` gives a finite quotient `PSL₂(𝔽₄)` separating `P` from
  any element whose lower-left entry is not divisible by `2`.
- *Not every finite-index normal subgroup is characteristic.* In the figure-eight knot group the
  kernel of `π₁ → H₁ = ℤ → ℤ/k` meets the peripheral subgroup `⟨μ, λ⟩ ≅ ℤ²` (meridian and
  longitude) in `⟨μᵏ, λ⟩`, since the longitude is null-homologous; for `k ≥ 2` this is not of the
  form `n⟨μ, λ⟩`.

*Needs:* GeometricTopology §§7.1, 7.3; GeometricTopologyPartII §1.2;
ResidualFinitenessAndSubgroupSeparability §§3.1, 3.2; Mathlib `Group.ResiduallyFinite`.

### 7.2 Seifert pieces

Let `M` be a compact connected orientable Seifert fibred 3-manifold with nonempty incompressible
boundary and `G = π₁(M)`. Prove: there is `μ_M ≥ 1` such that for every `n ≥ 1` there is a normal
`μ_M n`-characteristic subgroup `K_n ⊴ G` (Hamilton, Lemma 6, as quoted in Wilton–Zalesskii,
Lemma 3.4, for the non-normal version; Wilton–Zalesskii, Lemma 3.5, for the normal core, whose
proof is the intersection of the conjugates, peripheral subgroups being permuted by conjugation).
Peripheral subgroups are separable in `G`, `G` being LERF (SeifertFiberedSpaces §7.3).

Route for the non-normal version: Hamilton's. Pass to a finite cover `F × S¹` with `F` a compact
orientable surface with boundary (SeifertFiberedSpaces §7.1); its peripheral subgroups are
`⟨cⱼ⟩ × ℤ` for the boundary curves `cⱼ` of `F`, and characteristic subgroups of `π₁(F) × ℤ` come
from finite quotients of the free group `π₁(F)` in which each `cⱼ` has prescribed order, times
`ℤ → ℤ/n`. Then descend to `G`, the constant `μ_M` absorbing the index of the cover and of the
peripheral subgroups of the cover in those of `G`.

**Checks.**
- *`T² × [0, 1]`.* `G = ℤ²`, both peripheral subgroups are `G`, and `K_n = nℤ²` is normal and
  `n`-characteristic, with `μ = 1`.
- *Normal core.* The intersection of the finitely many conjugates of a finite-index subgroup is
  normal of finite index, and conjugation permutes the peripheral subgroups, so the characteristic
  condition survives; Hempel's criterion (ResidualFinitenessAndSubgroupSeparability §9.2) takes
  its vertex families among normal subgroups.

*Needs:* SeifertFiberedSpaces §§7.1, 7.3; GraphManifolds §2.7.

### 7.3 Hempel's theorem for closed irreducible manifolds

Prove: the fundamental group of a closed connected orientable irreducible 3-manifold `M` is
residually finite, every JSJ vertex group is separable, and the profinite topology on `π₁(M)`
induces the full profinite topology on each vertex group (Hempel 1987; the vertex-group clauses of
Wilton–Zalesskii, Theorem 3.7). Route: if `π₁(M)` is finite there is nothing to prove; if `M` is
Seifert fibred, SeifertFiberedSpaces §7.3; if `M` is hyperbolic, §7.1. Otherwise the JSJ tori
(GeometricTopologyPartII §8.1) give a graph of groups (§1.2) whose vertex groups are Seifert with
nonempty incompressible boundary or finite-volume hyperbolic (§3.4), and whose edge groups are `ℤ²`.
Apply Hempel's criterion (ResidualFinitenessAndSubgroupSeparability §9.2) with `𝒩_v` the family
of all finite-index normal subgroups of `A_v`: (H1) is residual finiteness of the vertex groups
(§7.1, SeifertFiberedSpaces §7.3); (H2) is separability of peripheral subgroups (§§7.1, 7.2); for
(H3), given `(N_v)`, choose `n` with `nA_e ⊆ N_v ∩ A_e` for all darts, take the normal
`νn`-characteristic `K_v` of §§7.1–7.2 with a common `ν` (Wilton–Zalesskii, Theorem 3.2: the product
of the `μ_M` is absorbed into `m`), and put `M_v = K_v ∩ N_v`; then `M_v ∩ A_e = νnA_e` on both
sides of every edge, and the gluing isomorphisms of `ℤ²` preserve `νnℤ²`.

**Checks.**
- *Graph manifolds.* Glued trefoil exteriors: two Seifert vertex groups, one `ℤ²` edge; the route
  uses only §7.2.
- *Edge separability is needed.* ResidualFinitenessAndSubgroupSeparability §9.2's Check (a double
  of `BS(1, 2)` along a non-separable cyclic subgroup) shows that (H2) cannot be dropped; here it
  holds by §§7.1–7.2.

*Needs:* §§1.2, 3.4, 7.1, 7.2; GeometricTopologyPartII §8.1; SeifertFiberedSpaces §7.3;
ResidualFinitenessAndSubgroupSeparability §9.2.

### 7.4 Residual finiteness of all compact 3-manifold groups

Prove (Hempel 1987; Thurston): the fundamental group of every compact 3-manifold, orientable or not,
with or without boundary, is residually finite (`residuallyFinite_fundamentalGroup` in
`Suggested.lean`). Route (Aschenbrenner–Friedl–Wilton, §1.3): for a
nonorientable `M` pass to the orientation double cover (DifferentialGeometry Layer 2), residual
finiteness passing to finite-index overgroups (ResidualFinitenessAndSubgroupSeparability §2.2); for
`M` with boundary, `π₁(M)` is a retract of `π₁(DM)` (Aschenbrenner–Friedl–Wilton, Lemma 1.6), and a
subgroup of a residually finite group is residually finite; for closed orientable `M`, the prime
decomposition (GeometricTopology §8.2) writes `π₁(M)` as a free product of `ℤ`'s (for `S² × S¹`
summands) and groups of closed irreducible manifolds, residually finite by §7.3, and a free product
of residually finite groups is residually finite (Gruenberg,
ResidualFinitenessAndSubgroupSeparability §8.2). State the Haken case separately (Hempel's original
theorem, which TopologicalQuantumFieldTheories §11.4 uses): its route is the same, with §§4.1–4.2
for manifolds with torus boundary.

**Checks.**
- *Retracts.* For a handlebody `M`, `π₁(M)` is free and `DM = #_g(S² × S¹)`; the retraction is the
  identity on the free group.
- *Not LERF in general.* Residual finiteness does not extend to subgroup separability for graph
  manifolds (SeifertFiberedSpaces §7.3's Check).

*Needs:* §7.3; DifferentialGeometry Layer 2; GeometricTopology §8.2;
ResidualFinitenessAndSubgroupSeparability §§2.2, 8.2; Mathlib `Group.ResiduallyFinite`.

### Dependencies

Layers 1, 3–4; GeometricTopology §§7.1, 7.3, 8.2; GeometricTopologyPartII §§1.2, 8.1;
SeifertFiberedSpaces §§7.1, 7.3; GraphManifolds §2.7; ResidualFinitenessAndSubgroupSeparability
§§2.2, 3.1, 3.2, 8.2, 9.2; DifferentialGeometry Layer 2.

## Layer 8: basic properties of 3-manifold groups

### 8.1 Torsion, free decompositions and Kneser's conjecture

Prove:

- the prime decomposition of compact manifolds with boundary: a compact connected orientable
  3-manifold whose boundary has no sphere components is a connected sum of prime manifolds, unique
  up to order and homeomorphism, and one with sphere boundary components is such a sum with balls
  removed. Route: cap off each sphere boundary component with a ball; apply Kneser's finiteness and
  Milnor's uniqueness, which GeometricTopology §8.2 proves for closed manifolds and whose proofs
  (normal spheres for existence, innermost-disc exchange for uniqueness) do not use that the
  manifold is closed; then remove the balls again, which can be isotoped into any one summand;
- the fundamental group of a compact connected orientable irreducible 3-manifold with infinite `π₁`
  is torsion-free (it is aspherical, GeometricTopology §8.1, of finite cohomological dimension;
  `eq_one_of_isOfFinOrder` in `Suggested.lean` for closed manifolds); every finite-order element of
  the fundamental group of a closed orientable 3-manifold is conjugate into the fundamental group of
  a spherical prime summand (§2.2, and the Kurosh subgroup theorem, FreeGroupsAndLimitGroups §4.11,
  for the free product);
- Aschenbrenner–Friedl–Wilton, Lemma 1.5: for every compact 3-manifold `N` there are compact
  3-manifolds `N₁, …, N_k` with incompressible boundary and a free group `F` with
  `π₁(N) ≅ π₁(N₁) ∗ ⋯ ∗ π₁(N_k) ∗ F`, by induction on `(−χ(∂N), b₀(∂N))` with the loop theorem
  (GeometricTopology §8.1);
- **Kneser's conjecture** (Stallings for closed manifolds, Heil with boundary;
  Aschenbrenner–Friedl–Wilton, Theorem 2.1): if `N` is compact orientable with incompressible
  boundary and `π₁(N) ≅ Γ₁ ∗ Γ₂`, then `N ≅ N₁ # N₂` with `π₁(Nᵢ) ≅ Γᵢ`. Route: Stallings' binding
  ties, as in Hempel, *3-Manifolds*, Chapter 7.

**Checks.**
- *`ℝP² × S¹`.* Nonorientable, with `π₁ = ℤ/2 × ℤ` containing torsion and no spherical summand;
  orientability is needed in the second item.
- *Sphere boundary.* A punctured lens space `L(p, q) ∖ B³` is prime and its boundary is a sphere;
  capping off returns `L(p, q)`, so the first item's statement with balls removed is the right one.
- *`ℤ/2 ∗ ℤ/2`.* The group of `ℝP³ # ℝP³`, infinite with torsion; irreducibility is needed in the
  second item.

*Needs:* §2.2; GeometricTopology §§8.1, 8.2; FreeGroupsAndLimitGroups §§4.3, 4.11; Mathlib
`IsOfFinOrder`.

### 8.2 Scott's compact core theorem and coherence

Prove Scott's compact core theorem: every 3-manifold (connected, orientable or not, boundary
allowed, possibly noncompact) with finitely generated fundamental group contains a compact connected
codimension-zero submanifold whose inclusion induces an isomorphism on `π₁` (Scott, *Compact
submanifolds of 3-manifolds*, J. London Math. Soc. (2) 7 (1973)). Route: Scott's: start from a
compact submanifold whose `π₁` surjects; enlarge to kill the kernel element by element, and use
Dehn's lemma and the loop theorem (GeometricTopology §8.1) to compress, with termination from
Grushko's theorem bounding the number of free factors (FreeGroupsAndLimitGroups §4.11). Deduce
coherence: every finitely generated subgroup of the fundamental group of a 3-manifold is finitely
presented (apply the core theorem to the covering space; `isFinitelyPresented_of_fg` in
`Suggested.lean`, with Mathlib's `Group.IsFinitelyPresented`). The relative core theorem of
McCullough and the tameness theory of ends are TamenessAndTheCoveringTheorem's.

**Checks.**
- *`F₂ × F₂` is not a 3-manifold group.* It is not coherent; consistently, it is not the fundamental
  group of any 3-manifold.
- *Infinitely generated groups.* `ℚ` is the fundamental group of a noncompact 3-manifold (a
  telescope of solid tori); the theorem does not apply, `ℚ` not being finitely generated.

*Needs:* GeometricTopology §§1.3, 8.1; FreeGroupsAndLimitGroups §§4.3, 4.11; Mathlib
`Group.IsFinitelyPresented`.

### 8.3 Centralizers and roots

Prove Aschenbrenner–Friedl–Wilton's Theorem 1.11: in a hyperbolic `N` (compact, orientable, with
empty or toroidal boundary and finite-volume hyperbolic interior) every non-cyclic abelian subgroup
of `π₁(N)` is conjugate into the group of a boundary torus. Route: a torsion-free discrete abelian
subgroup of `PSL₂(ℂ)` that is not cyclic consists of parabolic elements with a common fixed point
(loxodromic elements commuting with each other share an axis, and a discrete group of isometries
preserving an axis is virtually cyclic), so it lies in a maximal parabolic subgroup, a cusp group
(GeometricTopology §7.3).

Prove Aschenbrenner–Friedl–Wilton's Theorems 3.1 and 3.2 for compact orientable irreducible
3-manifolds `N` with empty or toroidal boundary: the centralizer of a nontrivial `g ∈ π₁(N)` is
infinite cyclic, a conjugate of a JSJ torus group or a boundary torus group, or a conjugate of the
centralizer of `g` in a Seifert fibred JSJ piece; and in a non-spherical Seifert fibred `N` the
centralizer of an element of the fibre subgroup is the canonical subgroup, of an element outside the
canonical subgroup is infinite cyclic, and otherwise has an abelian subgroup of index at most two
(Jaco–Shalen, Propositions II.4.5 and II.4.7, as cited by Aschenbrenner–Friedl–Wilton). Route: for
Haken `N` with nontrivial JSJ decomposition, the Jaco–Shalen centralizer theorem
(CharacteristicSubmanifoldsOfThreeManifolds §6.5); otherwise `N` is Seifert fibred or hyperbolic
(§§3.4, 4.1), and in `PSL₂(ℂ)` the centralizer of a nontrivial element of a torsion-free discrete
group is `ℤ` or `ℤ²`, the latter peripheral (Theorem 1.11 above). Prove
Aschenbrenner–Friedl–Wilton's Theorem 3.8 (de la Harpe–Weber): the group of a boundary torus lying
in a hyperbolic JSJ piece, and of a JSJ torus both of whose sides are hyperbolic, is malnormal in
`π₁(N)`. Route: in the hyperbolic piece, `g π₁(S) g⁻¹ ∩ π₁(S) ≠ 1` gives a parabolic element fixing
two cusp points `∞` and `g∞`, which forces `g∞ = ∞` and `g ∈ π₁(S)`, the stabilizer of `∞` being
`π₁(S)`; across the JSJ graph of groups, reduced words (FreeGroupsAndLimitGroups §4.3) reduce the
general case to the piece. Prove Lemma 3.10: in a CA group (centralizers of nontrivial elements
abelian) an infinite cyclic centralizer is self-normalizing (if `y` normalizes `⟨x⟩` then
`yxy⁻¹ = x^{±1}`, so `x` commutes with `y²`, hence with `y` by commutative transitivity). Deduce
Aschenbrenner–Friedl–Wilton's Theorems 3.3 (roots), 3.6 (infinite conjugacy classes off Seifert
manifolds), 3.7 (boundary and JSJ torus groups are maximal abelian), 3.9 (direct products: `π₁(N) ≅
A × B` nontrivially forces `N = S¹ × Σ`), Corollary 3.4 (no infinitely divisible elements in
non-spherical `N`) and Corollary 3.11 (CA ⟺ CSA ⟺ all JSJ pieces hyperbolic, for non-abelian `π₁`),
whose proof uses Theorems 3.1 and 3.8 and Lemma 3.10.

**Checks.**
- *Klein bottle groups.* For the twisted `I`-bundle `K̃` over the Klein bottle, fibred over the
  Möbius band, `π₁ = ⟨a, b | aba⁻¹ = b⁻¹⟩` with fibre subgroup `⟨b⟩` and canonical subgroup
  `⟨a², b⟩ ≅ ℤ²`. The element `a²` lies in the canonical subgroup and outside the fibre subgroup;
  it is central, so its centralizer is all of `π₁(K̃)`, which is non-abelian and contains the
  abelian subgroup `⟨a², b⟩` of index two. The "index at most two" clause is sharp there.
- *Hyperbolic.* In a closed hyperbolic manifold every nontrivial centralizer is infinite cyclic.

*Needs:* §§3.4, 4.1, 6.1; GeometricTopology §7.3; GeometricTopologyPartII §8.1; SeifertFiberedSpaces
Layer 2; FreeGroupsAndLimitGroups §4.3; CharacteristicSubmanifoldsOfThreeManifolds §6.5.

### 8.4 Solvable and abelian 3-manifold groups

Prove Aschenbrenner–Friedl–Wilton's Theorem 1.20: for an orientable non-spherical 3-manifold that is
closed or has toroidal boundary, `π₁` is solvable iff it is virtually solvable iff the manifold is
`ℝP³ # ℝP³`, `S¹ × D²`, `S¹ × S²`, `T² × [0, 1]`, the twisted `I`-bundle over the Klein bottle, or
has a finite solvable cover that is a torus bundle over the circle. Route: theirs, with Lemma 1.21
(an amalgam or HNN extension that is not of the index-two or ascending type contains `F₂`;
Bass–Serre, FreeGroupsAndLimitGroups Layer 4), the elliptization theorem (§2.2) for `π₁ = ℤ/2`, the
geometric decomposition (§§3.5, 4.1) and the geometries of GeometricTopology §8.6.

Prove the orientable part of their Table 2: a compact connected orientable 3-manifold without sphere
boundary components has abelian fundamental group exactly when it is `S³`, a lens space (`ℤ/n`), `S²
× S¹` or `S¹ × D²` (`ℤ`), `T³` (`ℤ³`) or `T² × [0, 1]` (`ℤ²`). Route: by the prime decomposition
with boundary (§8.1) and Kurosh, an abelian free product has one nontrivial factor, so `M` is prime;
if `π₁` is finite, §2.2 and §2.3 (abelian groups acting freely on `S³` are cyclic) give `S³` or a
lens space; if `M = S² × S¹` the group is `ℤ`; otherwise `M` is irreducible with infinite `π₁` and
torsion-free group (§8.1). A compressing disc splits off a free factor `ℤ` or a free product
decomposition (loop theorem, GeometricTopology §8.1), and an abelian group allows this only for `S¹
× D²`; with incompressible boundary each boundary component of genus `g` contributes a surface group
injecting, abelian only for tori, and §§3.4 and 4.1 with §8.3's Theorem 1.11 and the Seifert fibred
case of GeometricTopology §8.4 leave `T³` (closed) and `T² × [0, 1]`. Aschenbrenner–Friedl–Wilton's
table also lists nonorientable manifolds; it is incomplete there (it omits `S¹ × Möbius band` and
the solid Klein bottle, among others), and the nonorientable case is not a target of this roadmap.

**Checks.**
- *Nil manifolds.* The Heisenberg nilmanifold has nilpotent, non-abelian `π₁` and is a torus
  bundle with nilpotent monodromy; it appears in the theorem's last case.
- *`ℤ²` with nonempty boundary only.* No closed 3-manifold has `π₁ = ℤ²`: Table 2 lists only
  `T² × [0, 1]` for `ℤ²`.

*Needs:* §§2.2, 2.3, 3.4, 3.5, 4.1, 8.1, 8.3; GeometricTopology §§8.2, 8.4, 8.6;
FreeGroupsAndLimitGroups §4.11 and FreeGroupsAndLimitGroups Layer 4.

### 8.5 How far the fundamental group determines the manifold

Prove Aschenbrenner–Friedl–Wilton's Theorems 2.2 and 2.3: closed orientable prime 3-manifolds with
isomorphic fundamental groups are homeomorphic unless they are lens spaces
(`nonempty_homeomorph_of_mulEquiv_fundamentalGroup` in `Suggested.lean`, the lens spaces being Tau
Ceti's `TauCeti.LensSpace`), and when they are not spherical every isomorphism is induced by a
homeomorphism; and closed oriented 3-manifolds with
isomorphic fundamental groups differ only by orientations of prime summands and by the lens space
summands. Route: theirs, from §3.4, Mostow–Prasad (GeometricTopology §7.3), Waldhausen's theorem
(GeometricTopology §8.3), Scott's theorem on Seifert fibred spaces (SeifertFiberedSpaces Layer 2,
recovery of Seifert invariants from `π₁`), the classification of spherical space forms (§2.4) and
Kneser's conjecture (§8.1). Parts (2) and (3) of their Theorem 2.4 (finiteness of manifolds with a
given group, and realization of peripheral-structure-preserving isomorphisms for manifolds with
incompressible boundary) are CharacteristicSubmanifoldsOfThreeManifolds §§7.1–7.2. Prove the Borel
conjecture in dimension three for closed orientable aspherical manifolds: a homotopy equivalence is
homotopic to a homeomorphism.

**Checks.**
- *Lens spaces.* `L(7, 1)` and `L(7, 2)` have isomorphic `π₁` and are not homeomorphic
  (`2 ≢ ±1 mod 7`); the exception is needed.
- *Granny and square knots.* Their exteriors have isomorphic groups and are not homeomorphic;
  boundary is excluded from the theorem (Aschenbrenner–Friedl–Wilton, §2.2).

*Needs:* §§2.4, 3.4, 8.1; GeometricTopology §§7.3, 8.3; SeifertFiberedSpaces Layer 2; Tau Ceti
`TauCeti.LensSpace`, `TauCeti.IsPrimeManifold`.

### Dependencies

Layers 2–4, 6; GeometricTopology §§1.3, 7.3, 8.1–8.4, 8.6; GeometricTopologyPartII §8.1;
SeifertFiberedSpaces Layer 2; FreeGroupsAndLimitGroups §§4.3, 4.11 and FreeGroupsAndLimitGroups
Layer 4; CharacteristicSubmanifoldsOfThreeManifolds §§6.5, 7.1–7.2.

## Layer 9: Laudenbach's theorem in general compact 3-manifolds

### 9.1 Fat pieces and normal form

Let `M` be a compact connected orientable 3-manifold. Write `M` as `M_{n,s}`
(SphereSystemsInThreeManifolds §1.3) with *fat pieces* attached: the punctured irreducible prime
summands `P₁', …, P_r'` of `M` (the prime decomposition with boundary, §8.1), each glued along its
boundary sphere to a boundary sphere of `M_{n,s+r}` (Hatcher–Wahl, *Stabilization for mapping class
groups of 3-manifolds*, proof of Proposition 2.2 and §9, for this presentation). Prove that every
embedded sphere in `M` is isotopic into the complement of the interiors of the fat pieces
(innermost-disc surgery, using that each `Pᵢ` is irreducible) and extend Hatcher's normal form
(SphereSystemsInThreeManifolds §4.2) relative to a maximal sphere system of `M_{n,s+r}` to `M`, with
uniqueness up to isotopy through normal forms.

**Checks.**
- *Irreducible `M`.* With `n = s = 0` and one fat piece every sphere bounds a ball (or is parallel
  to the puncture), and normal form is trivial.
- *`M_{n,s}`.* With no fat pieces this is SphereSystemsInThreeManifolds §4.2.

*Needs:* §8.1; SphereSystemsInThreeManifolds §§1.3, 4.2.

### 9.2 Homotopy implies isotopy

Prove Laudenbach's theorem (Laudenbach, *Topologie de la dimension trois: homotopie et isotopie*,
Astérisque 12 (1974), Théorème III.1.3, and Lemme V.4.2 for systems): in a compact orientable
3-manifold `M`,

- two embedded spheres in the interior that are homotopic as maps have isotopic images: there is a
  diffeotopy `Φ` with `Φ₁(f(S²)) = g(S²)` (`exists_diffeotopy_image_eq_of_homotopic` in
  `Suggested.lean`, with Mathlib's `Manifold.IsSmoothEmbedding` and Tau Ceti's
  `TauCeti.Diffeotopy`);
- if `𝒮 = (Sᵢ)` and `𝒮′ = (S′ᵢ)` are sphere systems indexed by the same finite set, no member
  bounding a ball and no two members parallel, and `Sᵢ` is homotopic to `S′ᵢ` for every `i`, then
  one diffeotopy carries each `Sᵢ` onto `S′ᵢ`.

These are statements about images, as Laudenbach proves them. The parametrized form of
SphereSystemsInThreeManifolds §4.3 (a diffeotopy with `Φ₁ ∘ f = g`) fails once a prime summand
has finite fundamental group (Checks).

Route: Laudenbach's (Chapter III), in the presentation of §9.1.

- Null-homotopic spheres: a null-homotopic embedded sphere bounds a homotopy ball (Morgan–Tian,
  proof of Claim 18.8, as used in SingularRicciFlows §7.2), hence a ball by §2.2, and any two
  balls in the interior are ambient isotopic (the disc theorem, GeometricTopology §3.3).
- Essential spheres: move both into normal form with respect to a maximal sphere system of
  `M_{n,s+r}` (§9.1). Lift to the universal cover `M̃`, cut by the lifts of the maximal system into
  lifts of punctured `3`-spheres and of the punctured fat pieces, arranged along a tree. A sphere in
  normal form is determined up to isotopy through normal forms by the partition of these pieces
  into its two sides, which is the uniqueness of normal form (SphereSystemsInThreeManifolds §4.2,
  extended in §9.1). Two spheres homotopic in `M` have lifts that are homotopic up to a deck
  transformation, hence homologous in `M̃` up to sign; in the simply connected `M̃` the class of an
  embedded sphere is the boundary class of one side, so homologous lifts induce the same
  unordered partition, and the images are isotopic.
- Systems: by induction on the number of members, isotoping the first into place and working in
  the complement, as in SphereSystemsInThreeManifolds §4.3.

**Checks.**
- *`ℝP³ # ℝP³` and reflections.* Let `f` be the separating sphere and `g = f ∘ ρ` with `ρ` a
  reflection of `S²`. The universal cover is `S² × ℝ` and the deck involution acts by `−1` on
  `π₂ = ℤ`, so `g` is freely homotopic to `f`. The images agree, as the theorem asserts. No
  diffeotopy has `Φ₁ ∘ f = g`: `Φ₁` is homotopic to the identity, so it induces an inner
  automorphism of `ℤ/2 ∗ ℤ/2` and cannot exchange the two `ℝP³` sides; it therefore preserves the
  orientation of the sphere, while `ρ` reverses it. The parametrized form fails here.
- *Orientation.* SphereSystemsInThreeManifolds §4.3's Checks (the core sphere of `S² × S¹` with
  reversed orientation) apply unchanged.
- *Irreducible `M`.* Every embedded sphere is null-homotopic and bounds a ball, and any two such
  spheres are isotopic as images by the first item; the second item is vacuous, since no member of
  a system may bound a ball.

*Needs:* §§2.2, 9.1; SingularRicciFlows §7.2; SphereSystemsInThreeManifolds §§4.2, 4.3;
GeometricTopology §3.3; Tau Ceti `TauCeti.Diffeotopy`; Mathlib `Manifold.IsSmoothEmbedding`.

### Dependencies

Layers 2, 8; SingularRicciFlows §7.2; SphereSystemsInThreeManifolds §§1.3, 4.2, 4.3;
GeometricTopology §§3.3, 8.2.

## Downstream consumers

- **VirtualPropertiesOfThreeManifoldGroups**: the reduction of Agol's Theorem 9.1 (closed
  aspherical 3-manifolds are virtually Haken) to hyperbolic manifolds uses §3.4 and §§3.5, 4.2; its
  finite-volume headline uses §4.2.
- **PositivityOfUniversalPairings**: doubles of acylindrical manifolds and
  Calegari–Freedman–Walker's Remark 5.2 in closed and cusped form (§§5.1–5.3), geometrization of JSJ
  pieces (§§3.4, 4.1), and residual finiteness (§7.4).
- **TopologicalQuantumFieldTheories**: residual finiteness of compact
  3-manifold groups, §7.4 (its §11.1), and the Haken case (its §11.4).
- **TamenessAndTheCoveringTheorem**: torus-ended manifolds (§1.3), closed hyperbolization (§3.5),
  §4.2 for the hyperbolic structure on the Kleinian embedding manifold, §§5.1–5.2 for the
  acylindrical manifolds `N_g` with totally geodesic boundary, and §8.2 for Scott's core theorem.
- **VirtualFibering**: geometrization with torus boundary (§4.1), for the irreducible manifolds
  with toral boundary to which its fibering criteria apply.

§3.4 also proves the statement `TauCeti.GeometrizationConjecture`, which SeifertFiberedSpaces §§5.4
and 6.2 and GeometricTopologyPartII §8.4 take as a hypothesis and SuturedManifoldsAndTautFoliations
§9.6 uses through GeometricTopology §8.6, and so proves the geometrization target of
GeometricTopology §8.6. None of these roadmaps takes a section of this one; SeifertFiberedSpaces,
GeometricTopologyPartII and GeometricTopology supply it.

## Scope and ownership

This roadmap owns: the topological assembly of a geometric torus decomposition from a hyperbolic
part with incompressible cusp tori and a graph-manifold part, torus-ended manifolds and their
compact cores, and the finite-volume `ℍ² × ℝ` structures on Seifert pieces with torus boundary
(Layer 1; §1.5 belongs in SeifertFiberedSpaces Layer 4 and is stated here); the passage from finite
extinction to connected sums, elliptization, and the finite fundamental groups of closed 3-manifolds
(Layer 2); the deduction of geometrization of closed orientable irreducible 3-manifolds from the
long-time behaviour of Ricci flow with surgery, including the statement that the thin part of a late
slice is a graph manifold with incompressible boundary tori and its route through the collapsing
theorem for manifolds with almost cuspidal boundary (§3.2; this analytic statement would naturally
live in SingularRicciFlows §7.2, which states only the closed collapsing theorem), closed
hyperbolization and Thurston's geometric form (Layer 3); geometrization with torus boundary and
hyperbolization with cusps as consequences of the closed case (Layer 4); hyperbolization of
acylindrical manifolds with totally geodesic boundary, closed and pared (Layer 5); the Seifert fibre
space theorem without Haken hypothesis and the general torus theorem (Layer 6); Hempel's residual
finiteness, with the `n`-characteristic subgroups of hyperbolic and Seifert pieces (Layer 7); the
group theory of Layer 8: torsion and free decompositions, Kneser's conjecture, Scott's compact core
theorem and coherence, centralizers and roots, the solvable and abelian 3-manifold groups, and the
extent to which the fundamental group determines a closed 3-manifold; Laudenbach's
homotopy-implies-isotopy theorem for spheres in general compact orientable 3-manifolds (Layer 9).

It does not own:

- Ricci flow with surgery, finite extinction, finiteness of surgeries, the hyperbolic limits of the
  thick part, the collapsing theorem for closed manifolds and every analytic statement about the
  flow other than §3.2 (SingularRicciFlows §§7.1–7.3, Poincare3D, RicciFlow);
- the statement of geometrization, Tau Ceti's carriers, the prime decomposition, Seifert fibred
  spaces as in GeometricTopology §8.4, Mostow–Prasad rigidity and the eight geometries
  (GeometricTopology Layers 7–8);
- the JSJ theorems, Waldhausen's isotopy theorem for homeomorphisms, and the derivation of
  torus-boundary hyperbolicity from the statement of geometrization (GeometricTopologyPartII
  §§8.1–8.4);
- graph manifolds and their graph torus decompositions (GraphManifolds); Seifert fibred spaces
  beyond GeometricTopology, the Seifert fibre space theorem in the Haken case and LERF of Seifert
  groups (SeifertFiberedSpaces);
- the annulus and torus theorems in their Haken and group forms, the gluing lemma, Waldhausen's
  theorem that homotopic incompressible surfaces are isotopic, pared manifolds, the enclosing
  theorem, the Jaco–Shalen centralizer theorem for Haken manifolds, Johannson's characteristic
  submanifold and his theorems on homotopy equivalences (Aschenbrenner–Friedl–Wilton, Theorem 2.4
  (2)–(3)) (CharacteristicSubmanifoldsOfThreeManifolds);
- Malcev's theorem, Hempel's criterion in group form, free products and finite-index overgroups of
  residually finite groups (ResidualFinitenessAndSubgroupSeparability);
- Laudenbach's theorem in `M_{n,s}` and Hatcher's normal form there (SphereSystemsInThreeManifolds);
- the equivariant sphere theorem (MinimalSurfacesInThreeManifolds);
- Thurston's own proof of hyperbolization by Kleinian deformation theory
  (HyperbolizationOfHakenManifolds);
- tameness, Canary's covering theorem and the relative core theorem (TamenessAndTheCoveringTheorem);
- Agol's theorems and the virtual properties of 3-manifold groups
  (VirtualPropertiesOfThreeManifoldGroups);
- geometrization of nonorientable 3-manifolds and of orbifolds, the nonorientable rows of
  Aschenbrenner–Friedl–Wilton's Table 2 (Epstein's theorem), their Theorem 2.4 (1) (Dehn flips) and
  Theorem 2.5, the mapping class group and outer automorphism statements of their §2.4, and
  Gabai–Meyerhoff–Thurston's homotopy hyperbolic theorem, which are not treated in this family.

## Exact supplier contracts

### From Mathlib

`FundamentalGroup`, `SimplyConnectedSpace`, `Group.ResiduallyFinite`, `Group.IsFinitelyPresented`,
`IsOfFinOrder`, `Subgroup.Normal`, `IsClosedEmbedding`, `NNReal`, `Circle`, `EuclideanSpace`,
`EuclideanHalfSpace`, `IsManifold`, `ChartedSpace`, `Manifold.IsSmoothEmbedding`,
`Matrix.specialOrthogonalGroup`, `QuaternionGroup`.

### From Tau Ceti

`TauCeti.GeometrizationConjecture`, `TauCeti.IsGeometricTorusDecomposition`,
`TauCeti.isGeometricTorusDecomposition_of_isEmpty_of_isSeifertFibered`,
`TauCeti.exists_opens_eq_connectedComponentIn_compl_iUnion_range`, `TauCeti.IsSeifertFibered`,
`TauCeti.isSeifertFibered_prod_circle`, `TauCeti.IsFiniteVolumeHyperbolic`,
`TauCeti.isFiniteVolumeHyperbolic_iff_isHyperbolic`, `TauCeti.IsHyperbolic`,
`TauCeti.HasGeometricStructure`, `TauCeti.ModelGeometry`, `TauCeti.IsSphereBoundsBall`,
`TauCeti.IsIncompressible`, `TauCeti.IsAtoroidal`, `TauCeti.IsPeripheralTorus`,
`TauCeti.IsLocallyFlat`, `TauCeti.Orientable`, `TauCeti.IsPrimeManifold`,
`TauCeti.LensSpace.hasGeometricStructure_spherical`, `TauCeti.IsJSJDecomposition`,
`TauCeti.isJSJDecomposition_of_isEmpty`, `TauCeti.isAtoroidal_iff_of_compactSpace`,
`TauCeti.IsIteratedConnectedSum`, `TauCeti.IsAspherical`, `TauCeti.LensSpace`,
`TauCeti.Diffeotopy`.

### From TauCetiRoadmap.SingularRicciFlows

§7.2: item 2 (finite extinction without aspherical summands, and its parameter-uniform form for
irreducible manifolds), item 3 (finitely many surgeries, `|Rm| < C t⁻¹` for large `t`, late
components aspherical), item 4 (for large `t`, `(4t)⁻¹ g_t` is close on the thick part to
finite-volume hyperbolic manifolds whose cusp tori are incompressible), item 6 (Kleiner–Lott 2014,
Theorem 1.3: the collapsing theorem for closed manifolds, the closed case of the theorem §3.2
proves). The homotopy ball statement of §7.2 item 2's uniform first essential surgery (Morgan–Tian,
proof of Claim 18.8).

### From TauCetiRoadmap.Poincare3D

§1.3 (normalized metrics), §6.2 (discarded components are spherical space forms or `S² × S¹`), §7.2
(global surgery flows, finitely many events on bounded intervals), §12.1 (reconstruction from a
finite history).

### From TauCetiRoadmap.GeometricTopology

§1.3 (collars, gluing), §2.1 (locally flat surfaces), §3.3 (disc theorem), §5.4.2 (classification
of lens spaces),
§7.1 (hyperbolic space), §7.2 (Mostow rigidity), §7.3 (finite-volume hyperbolic manifolds,
Mostow–Prasad, cusps), §8.1 (loop and sphere theorems, asphericity), §8.2 (prime decomposition),
§8.3 (Haken manifolds, Waldhausen's theorem), §8.4 (Seifert fibred spaces, vertical and horizontal
surfaces), §8.6 (the statement of geometrization, the eight geometries), §11.2 (smoothing in
dimension three).

### From TauCetiRoadmap.GeometricTopologyPartII

§1.2 (lifting the holonomy to `SL(2, ℂ)`), §8.1 (the JSJ theorem), §8.2 (the relative JSJ theorem
and the comparison of `TauCeti.IsPeripheralTorus` with boundary parallelism), §8.4 ("Hyperbolicity
of atoroidal pieces", derived there from the statement `TauCeti.GeometrizationConjecture`).

### From TauCetiRoadmap.GraphManifolds

§2.1 (boundary structure, interior comparison), §2.7 (`π₁` of Seifert pieces and its
presentation), §2.8 (cutting along
horizontal surfaces gives `I`-bundles), §4.1 (graph-manifold
decompositions), §6.1 (graph manifolds have graph torus decompositions).

### From TauCetiRoadmap.SeifertFiberedSpaces

Layer 2 (fibre subgroup, recovery of invariants from `π₁`), §1.6 (hyperbolic structures on cone
orbifolds from generalized pairs of pants), §2.1 (the base orbifold), §2.2 (the fibre exact
sequence), §3.4 (the twisted `I`-bundle over the Klein bottle and its two fibrations), §6.2 (the
Seifert fibre space theorem, Haken case and conditional closed case), §7.1 (virtual circle bundles
and products), §7.3 (LERF of Seifert groups).

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

§2.2 (finite-index overgroups), §3.1 (finitely generated rings), §3.2 (Malcev), §8.2 (free products,
Gruenberg), §9.2 (Hempel's criterion).

### From TauCetiRoadmap.SphereSystemsInThreeManifolds

§1.3 (the manifolds `M_{n,s}`), §4.2 (Hatcher normal form), §4.3 (Laudenbach's theorem in
`M_{n,s}`).

### From TauCetiRoadmap.MinimalSurfacesInThreeManifolds

§6.6 (the equivariant sphere theorem).

### From TauCetiRoadmap.GraphsOfSpaces

§6.2 (gluing along collared boundary pieces, van Kampen).

### From TauCetiRoadmap.FreeGroupsAndLimitGroups

§4.3 (normal form, injectivity of vertex groups), §4.11 (Kurosh, Grushko), Layer 4 (Bass–Serre
theory).

### From TauCetiRoadmap.TeichmullerGeometry

§5.1 (asphericity of surfaces and realization of isomorphisms by maps).

### From TauCetiRoadmap.DifferentialGeometry

Layer 2 (the orientation double cover).

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

§1.5 (pared manifolds, pared acylindrical), §2.1 (parallel surfaces; Waldhausen's theorem that
homotopic incompressible surfaces are isotopic, for disjoint families and relative to a boundary
pattern), §2.2 (essential surfaces in `I`-bundles), §3.1 (the gluing lemma), §5.3 (the torus
theorem for Haken manifolds), §5.4 (Scott's torus theorem), §6.5 (the enclosing theorem in
Aschenbrenner–Friedl–Wilton's Theorem 1.8 form, their Proposition 1.9, the Jaco–Shalen centralizer
theorem), §§7.1–7.2 (Johannson's homotopy equivalence and finiteness theorems).

## References

- G. Perelman, *Ricci flow with surgery on three-manifolds*, arXiv:math/0303109 (2003); *Finite
  extinction time for the solutions to the Ricci flow on certain three-manifolds*,
  arXiv:math/0307245 (2003).
- B. Kleiner and J. Lott, *Notes on Perelman's papers*, Geom. Topol. 12 (2008), 2587–2855;
  arXiv:math/0605667 (cited as Kleiner–Lott 2008: Proposition 90.1, §91, (92.11), Proposition 92.12,
  Lemma 92.13, Remark 92.7, Appendix I).
- B. Kleiner and J. Lott, *Locally collapsed 3-manifolds*, Astérisque 365 (2014), 7–99;
  arXiv:1005.5106 (cited as Kleiner–Lott 2014: Definition 1.2, §1.3, Theorems 1.3, 16.1, 17.1,
  17.3).
- J. Morgan and G. Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Math. Monogr. 3 (2007)
  (Theorem 0.1, Corollary 0.2, Claim 18.8).
- M. Aschenbrenner, S. Friedl and H. Wilton, *3-Manifold Groups*, EMS Series of Lectures in
  Mathematics (2015); arXiv:1205.0202 (cited as Aschenbrenner–Friedl–Wilton: §§1.3–1.7, 2.1–2.4,
  3.1–3.2; Lemmas 1.5, 1.6, 1.21; Theorems 1.7–1.20, 2.1–2.5, 3.1–3.9; Corollaries 3.4, 3.11; Table
  2).
- D. Calegari, M. Freedman and K. Walker, *Positivity of the universal pairing in 3 dimensions*, J.
  Amer. Math. Soc. 23 (2010), 107–188; arXiv:0802.3208 (§4.1, Remark 5.2, Theorem 5.5).
- I. Agol, P. Storm and W. Thurston, *Lower bounds on volumes of hyperbolic Haken 3-manifolds*, J.
  Amer. Math. Soc. 20 (2007), 1053–1077; arXiv:math/0506338 (§2).
- W. P. Thurston, *Three dimensional manifolds, Kleinian groups and hyperbolic geometry*, Bull.
  Amer. Math. Soc. 6 (1982), 357–381 (Theorem 2.6).
- J. Hempel, *Residual finiteness for 3-manifolds*, in *Combinatorial Group Theory and Topology*,
  Ann. of Math. Stud. 111 (1987), 379–396.
- J. Hempel, *3-Manifolds*, Ann. of Math. Stud. 86 (1976) (Chapter 7).
- H. Wilton and P. Zalesskii, *Profinite properties of graph manifolds*, Geom. Dedicata 147 (2010),
  29–45; arXiv:0807.3727 (Definition 3.1, Lemmas 3.3–3.5, Theorems 3.2, 3.7).
- E. Hamilton, *Abelian subgroup separability of Haken 3-manifolds and closed hyperbolic
  n-orbifolds*, Proc. London Math. Soc. 83 (2001), 626–646 (Lemmas 5 and 6, as quoted by
  Wilton–Zalesskii).
- D. D. Long and G. A. Niblo, *Subgroup separability and 3-manifold groups*, Math. Z. 207 (1991),
  209–215.
- P. Scott, *Compact submanifolds of 3-manifolds*, J. London Math. Soc. (2) 7 (1973), 246–250.
- P. Scott, *The geometries of 3-manifolds*, Bull. London Math. Soc. 15 (1983), 401–487 (§4).
- W. Jaco and P. Shalen, *Seifert fibered spaces in 3-manifolds*, Mem. Amer. Math. Soc. 220 (1979)
  (Propositions II.4.5, II.4.7, as cited by Aschenbrenner–Friedl–Wilton).
- F. Laudenbach, *Topologie de la dimension trois: homotopie et isotopie*, Astérisque 12 (1974)
  (Théorème III.1.3, Lemme V.4.2).
- A. Hatcher and N. Wahl, *Stabilization for mapping class groups of 3-manifolds*, Duke Math. J. 155
  (2010), 205–269; arXiv:0709.2173 (proof of Proposition 2.2, §9).
