# Roadmap: tameness and the covering theorem

**Summary.** Develop the topology and geometry of the ends of hyperbolic 3-manifolds with finitely
generated fundamental group, and prove the tameness theorem of Agol and of Calegari–Gabai with its
main consequences. A complete hyperbolic 3-manifold is `N = ℍ³/Γ` for a torsion-free Kleinian group
`Γ ≤ PSL(2, ℂ)`. The build runs from ends, compact cores and end reductions, through surfaces of
curvature at most `−1`, Bonahon's description of the ends, Calegari–Gabai shrinkwrapping and
Canary's theorem, to the following endpoints.

- **Tameness** (Agol; Calegari–Gabai, Theorems 0.2–0.4 and 7.1–7.3). If `π₁(N)` is finitely
  generated, every end of `N` is geometrically tame (geometrically finite or simply degenerate) and
  `N` is homeomorphic to the interior of a compact 3-manifold (§7.5).
- **The covering theorem** (Thurston; Canary). A geometrically infinite end of a cover `N̂ → N` with
  finitely generated `π₁(N̂)` either has a neighbourhood on which the covering map is finite-to-one,
  or `N` has finite volume and `N̂` is virtually the fibre of a fibred finite cover of `N` (§8.1).
- **The subgroup dichotomy** (Canary's survey, Corollary 8.1). If `N = ℍ³/Γ` has finite volume,
  every finitely generated subgroup of `Γ` is geometrically finite or a virtual fibre subgroup
  (§8.2); for a surface subgroup of a cocompact `Γ`, quasi-Fuchsian or a virtual fibre subgroup
  (§8.3). Finitely generated subgroups of geometrically finite groups of infinite covolume are
  geometrically finite (§8.4).
- **The Ahlfors measure conjecture** (Calegari–Gabai, Theorem 0.5). The limit set of a finitely
  generated Kleinian group is either the whole sphere `Ĉ` or of Lebesgue measure zero, and in the
  first case the group acts ergodically on `Ĉ` (§9.3).
- **Kleinian embedding.** Every finitely generated, torsion-free, freely indecomposable Kleinian
  group is isomorphic to a subgroup of a torsion-free Kleinian group of finite covolume (§10.3);
  every finitely generated torsion-free Kleinian group is a finite free product of such groups
  (§10.4).

The proofs follow Calegari–Gabai for tameness, which yields geometric tameness directly and reproves
Canary's theorem that topologically tame ends are geometrically tame; Agol's proof is cited as the
independent route. The subgroup dichotomy and the Kleinian embedding are the inputs of
VirtualPropertiesOfThreeManifoldGroups to subgroup separability of hyperbolic 3-manifold groups and
to Agol's Corollary 9.4.

In Tau Ceti it builds on GeometricallyFiniteKleinianGroups (limit sets, convex cores, geometric
finiteness, Marden's theorem), GeometricConvergenceOfHyperbolicManifolds (thin parts, algebraic and
geometric limits), MinimalSurfacesInThreeManifolds (least-area surfaces with barriers),
GeometrizationAndItsConsequences (Scott's compact core, hyperbolization with cusps),
CharacteristicSubmanifoldsOfThreeManifolds (the `I`-bundle theorem, the union lemma for acylindrical
caps, Myers' excellent tangles), VirtualFibering (Stallings' fibration theorem),
SuturedManifoldsAndTautFoliations (Gabai's equality of the singular and embedded Thurston norms for
toral boundary), and on GeometricTopology and KleinianGroups.

## How to read the build

Layers 1 and 2 are 3-manifold topology: ends, cores, end-manifolds and Brin–Thickstun end
reductions, ending with Calegari–Gabai's engulfing theorems. Layer 3 develops surfaces of curvature
at most `−1` mapped into hyperbolic 3-manifolds: Gauss–Bonnet bounds, the bounded diameter lemma,
pleated and simplicial hyperbolic surfaces. Layer 4 describes the ends of the neutered space of a
hyperbolic 3-manifold and Bonahon's characterization of geometrically infinite ends. Layer 5 is
shrinkwrapping, Layer 6 Canary's theorem in Calegari–Gabai's form, Layer 7 the tameness theorem.
Layers 8–10 are the consequences: covering theorems and subgroups, the analytic consequences, and
the Kleinian embedding.

## Conventions

- **Manifolds.** 3-manifolds are smooth, connected, orientable and second countable unless stated,
  possibly noncompact and with boundary. A compact 3-manifold carries the
  `ChartedSpace (EuclideanHalfSpace 3)` structure of Mathlib with `𝓡∂ 3`, and `int M` is
  `(𝓡∂ 3).interior M`. Irreducible, incompressible, Haken, atoroidal, anannular and acylindrical are
  as in CharacteristicSubmanifoldsOfThreeManifolds (Conventions): in particular a compact
  irreducible `M` is *atoroidal* when every incompressible torus is `∂`-parallel, and *homotopically
  atoroidal* when every subgroup of `π₁(M)` isomorphic to `ℤ²` is conjugate into `π₁` of a boundary
  component.
- **Hyperbolic manifolds.** `ℍ³` is `TauCeti.UpperHalfSpace ℂ` with its Möbius action of
  `PSL(2, ℂ)`. For a torsion-free Kleinian group `Γ` (`Subgroup.IsTorsionFreeKleinian`), `N_Γ` is
  the quotient `MulAction.orbitRel.Quotient Γ ℍ³` with the quotient topology, smooth structure and
  hyperbolic metric (KleinianGroups §5.2, GeometricTopology §7.1). Every complete orientable
  hyperbolic 3-manifold is isometric to some `N_Γ`: by GeometricTopology §7.1 it is `ℍ³/Γ` for a
  discrete torsion-free `Γ ≤ Isom(ℍ³)` acting freely (the developing map), and orientability puts
  `Γ` in the orientation-preserving subgroup `PSL(2, ℂ)`. *Finite volume* means
  `Subgroup.IsCofiniteKleinian`, equivalently `TauCeti.IsFiniteVolumeHyperbolic` of `N_Γ`, the
  covolume of `Γ` being the volume of `N_Γ` (GeometricTopology §7.1, volume of a fundamental
  domain).
- **Sphere at infinity, limit set.** `Ĉ = OnePoint ℂ` with Tau Ceti's action
  `OnePoint.instMulActionPSL`. The limit set `Λ(Γ)`, the domain of discontinuity, conical and
  bounded parabolic limit points and geometric finiteness are those of
  GeometricallyFiniteKleinianGroups (Conventions, §§2.1, 4.1–4.3): `Γ` is *geometrically finite*
  when it is discrete and every limit point is conical or bounded parabolic. *Lebesgue measure on
  `Ĉ`* is `volume` on `ℂ`, pulled back along `OnePoint.some`; a set `A ⊆ Ĉ` is null when
  `OnePoint.some ⁻¹' A` is null in `ℂ`.
- **Thin part and neutered space.** Fix a Margulis constant `ε ≤ ε₃` (GeometricTopology §7.3).
  `N_{(0, ε]}` and `N_{[ε, ∞)}` are as in GeometricConvergenceOfHyperbolicManifolds §6.1. The
  *neutered space* `N₀` is `N` minus the interiors of the cusp components of `N_{(0, ε]}`
  (Calegari–Gabai, §7): the thick part together with the Margulis tubes. Its boundary, the
  *parabolic locus* `P`, is a finite union of tori and open annuli when `π₁(N)` is finitely
  generated (§4.1). When `Γ` has no parabolic elements, `N₀ = N` and `P = ∅`.
- **Ends.** An *end* of a noncompact, locally compact, connected Hausdorff space `X` is a function
  `e` assigning to each compact `K ⊆ X` a connected component `e(K)` of `X ∖ K` with noncompact
  closure, compatibly: `e(K') ⊆ e(K)` for `K ⊆ K'` (Freudenthal). A *neighbourhood* of `e` is a set
  containing some `e(K)`. A sequence of subsets *exits* `e` when it is eventually inside each
  neighbourhood of `e`. An end is *topologically tame* when it has a closed neighbourhood
  homeomorphic to `S × [0, ∞)` for a compact surface `S` (for an end of `N₀`, a relative product:
  `S` compact with boundary, `∂S × [0, ∞)` in `P`); `X` is *topologically tame* when it is
  homeomorphic to the interior of a compact manifold.
- **Compact core.** A *compact core* of a manifold `M` is a compact connected codimension-zero
  submanifold `C ⊆ M` whose inclusion is a homotopy equivalence. For an end `E` of `M`, the
  component of `M ∖ int C` containing a neighbourhood of `E` is `Z_E`, and `∂_E C = ∂Z_E ∩ ∂C`, the
  boundary component *facing* `E` (§1.3).
- **CAT(−1) surfaces.** A map `f : S → N` of a closed surface is a *CAT(−1) surface* when the path
  pseudometric that `f` induces on `S` is a CAT(−1) metric (CATZeroSpacesPartII §3.1). By
  Calegari–Gabai, Remark 1.11, the property used is the Gauss–Bonnet area bound, and it is used only
  for the three kinds of surface that the build produces: pleated surfaces, simplicial hyperbolic
  surfaces, and the `Δ`-minimal surfaces of Layer 5 (smooth off `Δ` with the tangent cones
  of §5.3). §3.1 proves the area bound for these three kinds, and "CAT(−1) surface" below always
  means one of them.
- **Separated geodesics.** A collection `Δ` of disjoint simple closed geodesics is `δ`-*separated*
  when every path of length at most `δ` with endpoints on `Δ` is homotopic rel endpoints into `Δ`
  (Calegari–Gabai, Definition 1.12).
- **Compressible curves.** For a map `f : S → N` of a surface, an essential simple closed curve on
  `S` is *compressible* when its image is null-homotopic in `N` (Canary's IHP notes, §4.7). Call a
  triangulation of `S` with one vertex *useful* for `f` when all of its edge loops have
  homotopically nontrivial image (the condition of Canary's IHP notes, §4.2).
- **Ends of hyperbolic manifolds.** An end `E` of `N₀` is *geometrically finite* when it has a
  neighbourhood disjoint from the convex core `core(Γ)` (GeometricallyFiniteKleinianGroups §3.2),
  *geometrically infinite* otherwise, and *simply degenerate* when it is topologically tame,
  parametrized by `S × [0, ∞)`, and there are CAT(−1) surfaces `f_i : S^P → U^P` exiting `E`, each
  properly homotopic in the parabolic extension `U^P` to a homeomorphism onto `S^P × {0}`
  (Calegari–Gabai, Definition 0.1 and §7); `S^P` is `int S` with cusps added. An end is
  *geometrically tame* when it is geometrically finite or simply degenerate.
- **Virtual fibre subgroup.** Let `Γ` be a group and `H ≤ Γ`. `H` is a *virtual fibre subgroup* of
  `Γ` when there are a finite-index subgroup `Γ₀ ≤ Γ` and a finitely generated normal subgroup
  `K ⊴ Γ₀` with `Γ₀/K ≅ ℤ`, `K ≤ H`, and `K` of finite index in `H`. For `Γ` the group of a
  finite-volume hyperbolic `N`, Stallings' fibration theorem (VirtualFibering §2.3, applied to the
  compact manifold left by removing the cusps of `ℍ³/Γ₀`, GeometricTopology §7.3) makes `ℍ³/Γ₀`
  fibre over the circle with fibre group `K`: this is the definition of Canary's survey, §8, in
  group form, and the form of ResidualFinitenessAndSubgroupSeparability §5.2.
- **Free indecomposability.** Tau Ceti's `TauCeti.IsFreelyIndecomposable G`: for subgroups `A, B` of
  `G`, if the map `A ∗ B → G` (Mathlib `Monoid.Coprod`) is bijective then `A` or `B` is trivial. The
  trivial group and `ℤ` are freely indecomposable. A *Grushko decomposition* is Tau Ceti's
  `TauCeti.GrushkoDecomposition G`: freely indecomposable subgroups `G₁, …, G_p`, none isomorphic to
  `ℤ`, and a free group `F_q`, with `G₁ ∗ ⋯ ∗ G_p ∗ F_q → G` bijective.

## Layer 1: ends and compact cores

### 1.1 Ends and topological tameness

Define the space of ends of a noncompact, locally compact, connected, Hausdorff, second countable
space `X`, with the topology of the Freudenthal compactification, neighbourhoods of ends and exiting
sequences (Conventions). Prove:

- `ends_eq_lim`: for an exhaustion `K₁ ⊆ K₂ ⊆ ⋯` by compact sets with `K_i ⊆ int K_{i+1}`, the ends
  are the inverse limit of the sets of components of `X ∖ K_i` with noncompact closure; for a
  manifold this set is nonempty exactly when `X` is noncompact;
- `ends_interior_equiv`: for a compact manifold `M` with boundary, the ends of `int M` correspond
  bijectively to the components of `∂M`, the end of a component `F` having the neighbourhood basis
  given by a collar `F × (0, 1)` of `F` cut at `F × (0, t)`;
- every end of a topologically tame `X` is topologically tame; conversely, if `X` is a 3-manifold
  with finitely many ends and a compact `K` such that each component of `X ∖ int K` is a
  neighbourhood of one end homeomorphic to `S × [0, ∞)`, then `X` is topologically tame.

**Checks.**
- `ℝ³` has one end and `S² × ℝ` two; `ℍ³/Γ` for `Γ` cyclic loxodromic is an open solid torus with
  one end.
- The Whitehead manifold is a contractible open 3-manifold with one end that is not topologically
  tame: its end has no product neighbourhood, since a tame contractible open 3-manifold is `ℝ³`.

*Needs:* Mathlib `OnePoint`, `ConnectedComponents`, `IsCompact`, `ModelWithCorners.interior`;
GeometricTopology §1.3.

### 1.2 Tucker's criterion

Prove Tucker's theorem (Canary's survey, Theorem 3.1, citing Tucker 1974): an irreducible 3-manifold
`M` without boundary is topologically tame if and only if `π₁(M ∖ C)` is finitely generated for
every compact submanifold `C ⊆ M` (on each component). Route: Tucker's; one direction is §1.1 (the
complement of a compact set in the interior of a compact manifold has finitely many components with
finitely generated `π₁`, after enlarging `C` to a collar complement); for the other, exhaust `M` by
compact submanifolds and use the loop theorem and Dehn's lemma (GeometricTopology §8.1) to make the
frontiers incompressible in the complement, so that finite generation stabilizes the topological
type of the frontier.

**Checks.**
- The Whitehead manifold `W = ⋃ H_n` (nested solid tori) has `π₁(W ∖ H₀)` infinitely generated
  (the argument of Canary's survey, §3, for Tucker's genus-two example, with `π₁(∂H) ≅ ℤ²`: the
  amalgam `π₁(B) ∗_{π₁(∂H)} π₁(B) ∗ ⋯`), in accordance with the theorem.
- For `M = int(Σ_g × [0, 1])` and `C = Σ_g × [1/3, 2/3]`, both components of `M ∖ C` have
  `π₁ ≅ π₁(Σ_g)`, finitely generated, as the theorem requires of a tame manifold.

*Needs:* §1.1; GeometricTopology §§8.1, 8.2.

### 1.3 Irreducible compact cores, incompressibility and facing components

Scott's compact core theorem is GeometrizationAndItsConsequences §8.2. Prove:

- *irreducible cores*: if `M` is irreducible with finitely generated `π₁`, it has a compact core `C`
  that is irreducible. Route: let `C` be a compact core. If a 2-sphere `Σ ⊂ C` does not bound a ball
  in `C`, it bounds a ball `B ⊆ M`; by van Kampen `π₁(C ∪ B)` is a free factor `A` of
  `π₁(C) = A ∗ A'`, where `A'` is `π₁` of the part of `C` inside `B` with its boundary spheres
  capped. Since `π₁(C) → π₁(M)` is an isomorphism and already `A` maps onto `π₁(M)` (through
  `π₁(C ∪ B)`), `A' = 1`, so `C ∪ B` is again a compact core. Replace `C` by `C ∪ B` and repeat; the
  process stops because the number of non-parallel essential spheres in `C` is bounded (Kneser,
  GeometricTopology §8.2), and it ends with an irreducible core;
- *incompressible boundary* (`isIncompressible_boundary_of_freelyIndecomposable`): a compact
  irreducible 3-manifold `C` with `π₁(C)` freely indecomposable, not trivial and not `ℤ`, has no
  2-sphere boundary components and incompressible boundary. Route: a sphere component makes `C` a
  ball; a compressing disc `D` that does not separate gives `π₁(C) ≅ π₁(C ∖∖ D) ∗ ℤ`; one that
  separates gives `π₁(C) ≅ π₁(C₁) ∗ π₁(C₂)` (van Kampen, Mathlib `Monoid.Coprod`), so by
  `TauCeti.IsFreelyIndecomposable.subsingleton_or_subsingleton` one side `C₁` is simply connected,
  irreducible, with nonempty boundary, hence a ball (its boundary components are spheres, since
  `H₁(C₁) = 0` and half of `H₁(∂C₁)` survives in `H₁(C₁)` by duality, and a boundary sphere pushed
  into `C₁` bounds a ball by irreducibility), and `D` was `∂`-parallel;
- *facing components* (Calegari–Gabai, first paragraph of the proof of Lemma 6.1): for a compact
  core `C` of an irreducible `M` and an end `E`, the boundary `∂Z_E` is connected, so `∂_E C` is a
  single component of `∂C`: a second component would give a closed curve meeting one component of
  `∂Z_E` once, which is not homologous to a cycle in `C`.

**Checks.**
- `ℤ` is freely indecomposable and `S¹ × D²` has compressible boundary: the exclusion of `ℤ` is
  needed.
- A genus-two handlebody has free `π₁`, freely decomposable, and compressible boundary.
- For `M = Σ_g × ℝ` the core `Σ_g × [0, 1]` faces the two ends with the two boundary components.

*Needs:* GeometrizationAndItsConsequences §8.2; GeometricTopology §§8.1, 8.2; Tau Ceti
`TauCeti.IsFreelyIndecomposable`.

### 1.4 McCullough's relative core

Prove McCullough's relative core theorem (McCullough 1986, in the form Calegari–Gabai use in §7,
where they cite it as [Mc]): let `M` be an irreducible 3-manifold with finitely generated `π₁` and
`P ⊆ ∂M` a union of finitely many compact or open components of `∂M`, each a torus or an annulus
`S¹ × ℝ` or `S¹ × [0, 1]`, each `π₁`-injective. Then `M` has a compact core `C` with `C ∩ P` a
compact core of each component of `P` (the torus itself, or `S¹ × [s, t]` in an annulus). Such a
`C` is a *relative core* of `(M, P)`. Route (a reconstruction of the relative form of Scott's
argument):
- choose a compact core `c_Q` of each component `Q` of `P` and a compact connected `X ⊆ M` with
  `X ∩ P = ⋃ c_Q` and `π₁(X) → π₁(M)` surjective (a Scott core pushed off `∂M`, joined to each `c_Q`
  by an arc and a collar of `c_Q`);
- run Scott's construction of GeometrizationAndItsConsequences §8.2 on `X`: kill an element of the
  kernel of `π₁(X) → π₁(M)` by adding a regular neighbourhood of a null-homotopy, which can be
  pushed off `∂M` rel its boundary, then compress the new frontier along discs in `M ∖ int X`
  (GeometricTopology §8.1); no move changes `X ∩ P`, since each `c_Q` is `π₁`-injective and the
  compressing discs have boundary in the frontier of `X`;
- the process terminates by the bound on the number of free factors that Scott takes from Grushko's
  theorem (FreeGroupsAndLimitGroups §4.11), as in §8.2 there.

Prove also, for a relative core of `(N₀, P)` (Calegari–Gabai, Definition 7.9 and the paragraph after
it): `C` can be taken of the form `H₀ ∪ 1-handles` with `H₀ ∩ P = C ∩ P`, `H₀` compact with
incompressible frontier, and no `P`-essential annulus in the frontier of `H₀` disjoint from
`int H₀`; it can be taken irreducible (by the route of §1.3, the balls added there being disjoint
from `P`).

**Checks.**
- For a parabolic cyclic `Γ`, `N₀` is an open solid torus minus a cusp, with `P` one open annulus; a
  relative core is a solid torus meeting `P` in an annulus `S¹ × [s, t]` that carries `π₁`.
- For a rank-two cusp group `Γ ≅ ℤ²`, `N₀ ≅ T² × [0, ∞)` with `P` the torus `T² × {0}`, and
  `C = T² × [0, 1]`.

*Needs:* §1.3; GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1;
FreeGroupsAndLimitGroups §4.11.

### 1.5 End-manifolds

Following Calegari–Gabai §5, call a finitely generated group a *free/surface group* if it is a free
product of closed orientable surface groups and a free group, and call a one-ended irreducible
orientable 3-manifold `M` with compact (possibly empty) boundary an *end-manifold* if it has a
compact core of the form `∂M × [0, 1] ∪ 1-handles` when `∂M ≠ ∅`, or a handlebody when `∂M = ∅`
(Definition 5.3). Prove:

- Lemma 5.1 and Remark 5.2: every end `E` of an open irreducible 3-manifold `M'` with finitely
  generated `π₁` has a neighbourhood isometric to an end of an end-manifold-type submanifold `M`,
  obtained by splitting `M'` along the incompressible-boundary part of a thickened Scott core; `M`
  embeds isometrically in the cover of `M'` corresponding to `π₁(M)` by a homotopy equivalence;
- Lemma 5.4: a subgroup of a free/surface group has `π₁`-rank equal to `H₁`-rank, with `ℤ` and `ℤ/2`
  coefficients; Lemma 5.5: an `H₁`-injective subgroup of a free/surface group is finitely generated;
- Lemma 5.6: a one-ended orientable irreducible `M` with compact boundary is an end-manifold if and
  only if `π₁(M)` is a free/surface group, `H₂(M, ∂M) = 0` and `∂M` is `π₁`-injective; every closed
  embedded `π₁`-injective surface in an end-manifold is `∂`-parallel. Calegari–Gabai's proof cites
  Stallings [St] for one step: a compact Haken `X` cut off by a closed incompressible surface `R`,
  with `π₁(X)` a closed orientable surface group carried by a boundary component, is a product
  region. That step is CharacteristicSubmanifoldsOfThreeManifolds §2.3 (the `I`-bundle theorem and
  its product-region corollary; VirtualFibering §2.2 for the index-one case). The proof also uses
  the relative core of §1.4;
- Corollary 5.7: a one-ended `π₁`-injective submanifold `W` of an end-manifold with finitely
  generated `π₁` and `∂W` a union of components of `∂M` is an end-manifold;
- Lemma 5.26: an end-manifold has an exhaustion by compact handlebodies, when `∂M = ∅`, or by
  compact submanifolds `N(∂M) ∪ 1-handles`. For `∂M ≠ ∅` the route is Calegari–Gabai's: from a
  compact `X`, pass by compressions and external 2-handle additions (GeometricTopology §8.1) to `Y`
  with boundary incompressible on both sides, that is, `π₁`-injective in `M`, enlarge `X` to `X₁`
  containing the 2-handles so that `Y` comes from `X₁` by compressions alone, arrange that
  `M ∖ int Y` has no compact component, and apply Lemma 5.6 to `∂Y`. For `∂M = ∅` Calegari–Gabai
  cite Freedman–Freedman; here the same argument is used instead: `π₁(M)` is free, and a free group
  contains no closed surface group of positive genus, so every component of `∂Y`, whose `π₁` injects
  into `π₁(M)`, is a 2-sphere; each bounds a ball in the irreducible `M`, on the side of `Y` since
  `M ∖ int Y` has no compact component, so `Y` is a union of balls, and `X₁`, obtained from `Y` by
  attaching 1-handles in reverse of the compressions, is a handlebody.

**Checks.**
- `Σ_g × [0, ∞)` is an end-manifold with core `Σ_g × [0, 1]`; `π₁ = π₁(Σ_g)`, `H₂(M, ∂M) = 0`.
- An open handlebody is an end-manifold with `∂M = ∅` and free `π₁`.
- `Σ_g × ℝ` is two-ended, so it is not an end-manifold, although its `π₁` is a surface group.

*Needs:* §§1.1, 1.3, 1.4; GeometricTopology §8.1; CharacteristicSubmanifoldsOfThreeManifolds §2.3;
VirtualFibering §2.2; FreeGroupsAndLimitGroups §4.11.

### Dependencies

Layer 1 uses GeometricTopology §§1.3, 8.1–8.2, GeometrizationAndItsConsequences §8.2,
CharacteristicSubmanifoldsOfThreeManifolds §2.3, VirtualFibering §2.2,
FreeGroupsAndLimitGroups §4.11 and Tau Ceti `TauCeti.IsFreelyIndecomposable`.

## Layer 2: end reductions and engulfing

### 2.1 End reductions

Define the end reduction `W_J` of a compact connected `J` in an open irreducible 3-manifold `M`
(Calegari–Gabai, Definition 5.8, after Brin–Thickstun): from an exhaustion `V₁ ⊆ V₂ ⊆ ⋯` by compact
connected submanifolds with `J ⊆ V₁`, pass from `V_i` to `W_i` by a maximal sequence of the moves
(1) compress along a disc disjoint from `J`, (2) attach a 2-handle in `M ∖ int U_k` along a curve
essential in `∂U_k`, (3) delete a component disjoint from `J`, arranging `W_i ⊆ int W_{i+1}`, and
set `W_J = ⋃ W_i` (a *standard exhaustion*). Prove:

- each passage `V_i ⇝ W_i` is finite (Remark 5.9) and `W_J` is independent of the choices up to
  isotopy (Brin–Thickstun);
- Lemma 5.11: the inclusion `W_J → M` is injective on `π₁` and on `H₁` with `ℤ` and `ℤ/2`
  coefficients;
- Corollary 5.12: an end reduction in an end-manifold has finitely generated `π₁` (Lemmas 5.11 and
  5.5);
- Definition 5.13: trivial and eventually trivial end reductions.

**Checks.**
- In `ℝ³` the end reduction of a ball is the interior of a ball (trivial).
- For nested balls `J ⊆ J'` in the Whitehead manifold, the end reduction `W'` of `J'` cannot in
  general be isotoped to contain a given end reduction `W` of `J`, although `W` can be isotoped rel
  `J` into `W'` (Calegari–Gabai, Remark 5.24, with Lemma 5.23).

*Needs:* §§1.1, 1.5; GeometricTopology §8.1.

### 2.2 End nonseparable unions of curves

For `J` a finite union of pairwise disjoint closed curves, none in a 3-cell, in an open irreducible
`M`, define *end nonseparable* (some compact connected *house* `H ⊇ J` has `∂H` incompressible in
`M ∖ J`) and `W_J = W_H` (Definition 5.14). Prove Lemmas 5.15–5.20 of Calegari–Gabai: `W_J` is well
defined up to isotopy; the decomposition into maximal end nonseparable components and their pairwise
disjoint end reductions (Lemmas 5.16–5.18, Corollary 5.19); and Lemma 5.20: for a sequence of
homotopically nontrivial pairwise disjoint closed curves in an end-manifold `M`, after passing to a
subsequence and grouping finitely many curves as `γ₁`, (1) every finite subset of the curves that
contains `γ₁` is end nonseparable, in particular every initial union `Γ_i = γ₁ ∪ ⋯ ∪ γ_i`, and (2)
each component of `γ₁` and each `γ_i`, `i ≥ 2`, represent one class in `H₁(M; ℤ/2)`, which the
proof of Theorem 5.21 (§2.3) uses for 2-incompressibility.

**Checks.**
- In `Σ_g × ℝ`, an essential curve in `Σ_g × {0}` and one in `Σ_g × {1}` together are end
  nonseparable, with house `Σ_g × [−1, 2]`.
- A single essential curve in `Σ_g × ℝ` is end nonseparable with house a product neighbourhood.

*Needs:* §2.1.

### 2.3 Engulfing theorems

Prove Calegari–Gabai's Theorem 5.25 (finite end reduction: for an end nonseparable finite union `Γ`
of homotopically essential disjoint closed curves in an end-manifold, `W_Γ` has finitely generated
`π₁` and a standard exhaustion stabilizes on `π₁`), Lemma 5.23, and Theorem 5.21 (*infinite end
engulfing*): for a locally finite sequence `γ₁, γ₂, …` of pairwise disjoint homotopically nontrivial
closed curves in an end-manifold `M`, after passing to a subsequence there are compact
`D ⊆ W₁ ⊆ W₂ ⊆ ⋯` with `∂W_i ∖ ∂M` connected, `Γ_i ⊆ W_i` homotopic into `D` in `W_i`, `∂W_i`
2-incompressible rel `Γ_i` (Calegari–Gabai, Definition 1.9: every essential compressing disc meets
`Γ_i` at least twice), `W = ⋃ W_i` injective on `π₁` and `H₁`, and `D` a core of `W` of the form
`∂W × [0, 1] ∪ 1-handles`.

**Checks.**
- For `M = Σ_g × [0, ∞)` and curves `γ_i ⊆ Σ_g × {i}` homotopic to a fixed essential curve, the
  `W_i` can be taken to be `Σ_g × [0, i + 1/2]`.

*Needs:* §§1.5, 2.1–2.2.

### Dependencies

Layer 2 uses Layer 1 and GeometricTopology §8.1. Definition 1.9 of Calegari–Gabai
(2-incompressibility rel a set of curves) is purely topological and is stated here.

## Layer 3: surfaces of curvature at most −1

### 3.1 CAT(−1) surfaces and area bounds

Prove (Calegari–Gabai, Lemmas 1.2–1.4, Definition 1.7, Remark 1.11):

- a smooth surface with mean curvature zero in a Riemannian 3-manifold of sectional curvature at
  most `κ` has intrinsic curvature at most `κ` (Gauss equation), so with its induced metric it is
  locally CAT(κ) (CATZeroSpacesPartII §6.5) and, for `κ ≤ 0` and closed, its universal cover is
  CAT(κ) (CATZeroSpacesPartII §6.3);
- *Gauss–Bonnet bound*, for the three kinds of surface of the Conventions: `area(S) ≤ 2π |χ(S)|`.
  For a simplicial hyperbolic surface, sum the angle defects of the geodesic triangles:
  `area = −2πχ(S) − Σ_v (a(v) − 2π)` with every total angle `a(v) ≥ 2π` (Canary's IHP notes, §4.2).
  For a pleated surface the induced metric is hyperbolic, area `2π|χ|`. For a closed smooth surface
  of intrinsic curvature at most `−1`, Gauss–Bonnet. The same bound, with the same proofs, for the
  finite-area versions with cusps (`S` replaced by `S^P`, the interior of a compact surface with
  cusps at its boundary circles). For the `Δ`-minimal surfaces of Layer 5 the bound is proved with
  their construction, by Gauss–Bonnet with corners (Calegari–Gabai, Lemma 1.4 and Remark 1.11); the
  bounded diameter lemma (§3.2) takes it as a hypothesis;
- *short curves*: let `S` be a closed surface of genus `g ≥ 2`, or `S^P` for a compact `S` with
  `χ(S) < 0` that is not a pair of pants, with one of these metrics. Then `S` carries an essential
  simple closed curve, non-peripheral in the case of `S^P`, of length at most `L(χ)`. In the closed
  case `L(χ)` is any `L` with `cosh(L/2) − 1 > |χ|`. Route: the "blowing up a balloon" argument of
  Canary's IHP notes, §4.7: as long as the ball of radius `L/2` about a point `p` is an embedded
  disc, CAT(−1) comparison gives it area at least `2π(cosh(L/2) − 1)`, the area of a hyperbolic disc
  of radius `L/2`, which exceeds `2π|χ| ≥ area(S)`; so the injectivity radius at `p` is less than
  `L/2`, and a shortest homotopically nontrivial loop at `p` has length less than `L`, is simple,
  and is essential. In the cusped case, let `V_j` be the cusp neighbourhood of the `j`-th cusp
  bounded by its peripheral horocycle of length 1 (the cusps of the surfaces built here are
  hyperbolic cusps, and these neighbourhoods are embedded and disjoint), and
  `D_L = log(2 sinh(L/2))`, with `L` as in the closed case for `χ(S)`. A peripheral loop of length
  at most `L` at `p` forces `d(p, V_j) ≤ D_L` for its cusp: the parabolic deck transformation
  displaces a point at distance `t` outside the horoball over `V_j` by at least `2 arcsinh(e^t/2)`
  (equality in `ℍ²`, and CAT(−1) comparison for asymptotic rays). So if some `p` lies at distance
  more than `D_L` from every `V_j`, the balloon at `p` gives a non-peripheral curve of length less
  than `L`. Otherwise grow the `r`-neighbourhoods of the `V_j`: they cannot remain disjoint embedded
  annuli up to `r = D_L`, since they would then cover `S^P`, which is not a punctured disc; at the
  first contact a geodesic arc of length at most `2D_L` joins `∂V_i` to `∂V_j` (possibly `i = j`),
  not homotopic rel endpoints into `∂V_i`, and a boundary curve of a regular neighbourhood of
  `V_i ∪ arc ∪ V_j` has length at most `2 + 4D_L` and is essential and non-peripheral, `S` being
  neither an annulus nor a pair of pants. So `L(χ) = 2 + 4 log(2 sinh(L/2))` serves in the cusped
  case. A pair of pants has no essential non-peripheral curve, so it is excluded.

**Checks.**
- A closed hyperbolic surface of genus `g` has area exactly `4π(g − 1) = 2π|χ|`.
- A pleated surface is CAT(−1) in its induced path metric, with area `2π|χ|`.
- The thrice-punctured sphere has no non-peripheral essential curve: the exclusion of the pair of
  pants is needed.

*Needs:* CATZeroSpacesPartII §§3.1, 6.3, 6.5; MinimalSurfacesInThreeManifolds §8.5;
DifferentialGeometry §12.3.

### 3.2 The bounded diameter lemma

Prove Calegari–Gabai's Lemma 1.15: let `M` be a complete hyperbolic 3-manifold, `Δ` a disjoint
collection of `δ`-separated embedded geodesics (Conventions), `ε` a Margulis constant. If
`S ⊆ M ∖ Δ` is a 2-incompressible surface that is CAT(−1) in its induced path metric and satisfies
the area bound `area(S) ≤ 2π|χ(S)|` (as the `Δ`-minimal surfaces of Layer 5 do), there are
`C(χ(S), ε, δ)` and `n(χ(S), ε, δ)` such that every component of `S ∩ M_{[ε, ∞)}` has diameter at
most `C`, and `S` meets at most `n` components of `M_{(0, ε]}`. Prove also the classical form for
maps, without `π₁`-injectivity (Agol 2004, Lemma 8.1, stated there for simplicial ruled surfaces and
attributed to Thurston, Bonahon, Canary and Canary–Minsky; Bonahon 1986, Proposition 1.5 and Lemma
1.10, for `π₁`-injective maps realizing a simple closed curve, with Lemma 1.11 for the cusps of `S`;
Canary 1993, Proposition 2.1): given `A` and a Margulis constant `ε` there are `D` and `μ` such that
if `f : S → M` is a pleated or simplicial hyperbolic surface with `−χ(S) ≤ A` and every compressible
curve of `S` has image of length greater than `μ`, then `f(S) ∩ M_{[ε, ∞)}` has diameter at most `D`
in the path metric of `M` in which the thin part has length zero. Route: as for Lemma 1.15: a point
of the `ε'`-thick part of `S` (for `ε'` fixed by `μ` and `ε`) has an embedded disc of radius `ε'` in
`S`, whose area bounds the number of such discs (§3.1); a point of the `μ`-thin part of `S` (with
`μ ≤ ε`) lies on an essential loop of length at most `μ`, whose image is not compressible, hence
nontrivial, so the point maps into `M_{(0, ε]}`.

**Checks.**
- For `M` closed every point is thick for small `ε`, and the lemma bounds `diam f(S)`.
- For a closed totally geodesic surface `S` in a closed `M` and `Δ = ∅`, the lemma bounds `diam S`
  in terms of `χ(S)` and the injectivity radius alone, although `M` has arbitrarily long closed
  geodesics.

*Needs:* §3.1; GeometricConvergenceOfHyperbolicManifolds §6.1; GeometricTopology §7.3.

### 3.3 Pleated and simplicial hyperbolic surfaces

Define *pleated surfaces* (Thurston's notes, chapter 8): a map `f : S → N` of a complete finite-area
hyperbolic surface, totally geodesic off a geodesic lamination (a closed subset of `S` that is a
disjoint union of simple complete geodesics), mapping leaves to geodesics and with induced path
metric the hyperbolic metric of `S`; and *simplicial hyperbolic surfaces* (Canary's IHP notes, §4.2,
as in Calegari–Gabai §6): a map with a triangulation of `S` such that each face is mapped onto a
totally geodesic triangle and the total angle at every vertex is at least `2π`. Geodesic
laminations, their finite-leaved maximal members (finitely many leaves, complementary regions ideal
triangles) and the space of them are defined here, on a fixed hyperbolic surface; measured
laminations are not used. Prove:

- both are CAT(−1) in their induced path metrics (§3.1);
- *simplicial hyperbolic surfaces without `π₁`-injectivity* (Canary's IHP notes, §4.2): let
  `g : S → N` be a map of a closed orientable surface of genus at least two, `α` a simple closed
  curve on `S` with `g(α)` homotopic to a closed geodesic `g(α)*`, and `T` a triangulation of `S`
  with one vertex `v` on `α`, containing `α` as an edge loop, useful for `g` (Conventions). Then `g`
  is homotopic to a simplicial hyperbolic surface `f` with triangulation `T`, `f(α) = g(α)*`,
  *realizing `α` with one vertex*. Route: homotope `g` to take `v` to a point of `g(α)*`, replace
  each edge loop by the geodesic loop at `f(v)` in its homotopy class, which is not constant since
  the edge loop is homotopically nontrivial, and fill each face by the geodesic triangle; at `v` the
  unit tangent vectors of `f(S)` form a closed path in the unit tangent sphere through the two
  antipodal directions of `g(α)*`, so the total angle is at least `2π`. Every essential simple
  closed curve is an edge loop of some one-vertex triangulation (add disjoint non-homotopic edges at
  a vertex on it); when `g` is `π₁`-injective every such triangulation is useful;
- *pleated surfaces*: every `π₁`-injective map of a closed surface into `N` whose image contains no
  parabolic element is homotopic to a pleated surface realizing any maximal finite-leaved geodesic
  lamination whose closed leaves are mapped to loxodromics (Thurston's notes, chapter 8; spin the
  edges of a one-vertex triangulation around the closed leaves and pass to the limit).

**Checks.**
- A closed totally geodesic surface is pleated along the empty lamination.
- A loop with a parabolic image cannot be a leaf realized by a geodesic: the hypothesis on closed
  leaves is needed.
- For the inclusion of the boundary of a genus-two handlebody `H` into the hyperbolic `int H` of a
  Schottky group, a meridian is compressible, so a triangulation having a meridian as an edge loop
  is not useful (its geodesic loop would be constant); a triangulation whose edge loops are all
  nontrivial in `π₁(H)` is useful.

*Needs:* §3.1; GeometricallyFiniteKleinianGroups §1.4.

### 3.4 Interpolation

Prove:

- *coning bound*: if `f : S → N` is a map and `γ` a compressible curve with `f(γ)` of length `ℓ`,
  then `f(γ)` is null-homotopic within the `ℓ/4`-neighbourhood of `f(γ)`: lift `f(γ)` to a closed
  loop in `ℍ³` and cone it geodesically to a point `p` of itself; a point of a segment `[p, q]` is
  within `d(p, q)/2 ≤ ℓ/4` of `p` or of `q`, and projection to `N` does not increase distances.
  Consequently, if `U ⊆ N` is a submanifold, `f(γ) ⊆ U` and `f(γ)` is nontrivial in `π₁(U)`, then
  `ℓ ≥ 4 d(f(γ), N ∖ U)`, and every point of `f(γ)` lies within `3ℓ/4` of `N ∖ U`;
- *Hatcher's theorem* (Hatcher, *On triangulations of surfaces*, 1991, as cited in Canary's IHP
  notes, §4.7): any two one-vertex triangulations of a closed surface `S` are joined by a finite
  sequence of elementary moves, each removing one edge and inserting the other diagonal of the
  quadrilateral it bounds. Route: Hatcher's contractibility argument for the arc complex, or the
  connectivity of the flip graph through a common refinement;
- *interpolation without `π₁`-injectivity* (Canary 1993 and Canary–Minsky, as used in
  Calegari–Gabai §6; the statement of Canary's IHP notes, §4.7; the construction is Canary, *A
  covering theorem for hyperbolic 3-manifolds and its applications*, 1996, §5, Lemmas 5.1–5.5, and
  the proof of the Filling Theorem in §6, with Canary's *workable* pairs): let `U ⊆ N` be a closed
  submanifold, `g, g' : S → U` simplicial hyperbolic surfaces realizing curves `α, α'` with one
  vertex for useful triangulations, homotopic within `U`, and suppose that every compressible curve
  of `g` is nontrivial in `π₁(U)` (a property of the homotopy class of `g` in `U`). Then either (1)
  there is a continuous family `h_t : S → U`, `t ∈ [0, 1]`, of simplicial hyperbolic surfaces with
  at most two vertices with `h_0 = g` and `h_1 = g'`, or (2) there are continuous families
  `h_t, j_t : S → U` of such surfaces with `h_0 = g`, `j_0 = g'`, and `h_1(S)`, `j_1(S)` both
  meeting the frontier of `U`. Every surface in the families is homotopic within `U` to `g`. If
  `U = N` and `g` is `π₁`-injective, (1) holds. Route: follow a sequence of elementary moves from
  the triangulation of `g` to that of `g'` (Hatcher). Each move between useful triangulations is
  realized by a family with at most two vertices, dragging a vertex along a geodesic arc (Canary
  1996, Lemmas 5.2 and 5.3; every vertex stays *NLSC*, not contained with its edges in an open
  half-space, which gives total angle at least `2π`, Lemma 4.2). Run these families forwards from
  `g` and stop at the first contact with the frontier of `U`. If a triangulation on the way is not
  useful, its new edge `e` is compressible, and the two-vertex family approaching it degenerates,
  the length of the image of `e` tending to `0` (Canary 1996, Lemma 5.5; Lemma 5.4 for an accidental
  parabolic); up to the stopping time `e` is nontrivial in `π₁(U)`, so by the coning bound the image
  of `e` comes within a quarter of its length of the frontier, and the family meets the frontier
  before it degenerates. If the forward run reaches `g'`, (1) holds. Otherwise run the families
  backwards from `g'` along the same sequence of moves, as `j_t`, again stopping at the first
  contact with the frontier; if this run reaches `g`, (1) holds after reversing it, and otherwise
  (2) holds;
- *bounded diameter modulo the collar*: let `D`, `μ` be the constants of §3.2 for `A = −χ(S)` and
  `ε`, and for `U ⊆ N` and `r > 0` let `U_r = {x ∈ U : d(x, N ∖ U) ≤ r}`. If `f : S → U` is a
  simplicial hyperbolic surface every compressible curve of which is nontrivial in `π₁(U)`, then
  `f(S)` has diameter at most `D` in the path metric of `N` in which `N_{(0, ε]}` and `U_μ` have
  length zero. Route: the proof of §3.2, where a point of the `μ`-thin part of `S` lies on an
  essential loop of length at most `μ` whose image is nontrivial, so in `N_{(0, ε]}`, or
  compressible, so in `U_μ` by the coning bound. If `f(S)` misses `U_{μ/4}`, every compressible
  curve has image longer than `μ` and §3.2 applies directly. The points of `N` within a fixed
  distance, in this path metric, of a compact set form a compact set when `N` has no cusps: distinct
  Margulis tubes are a uniform distance apart and only finitely many meet a compact set.

**Checks.**
- In a product `Σ_g × ℝ` with a quasi-Fuchsian metric the family between two level pleated surfaces
  sweeps the region between them, and (1) holds.
- For a meridian `γ` of a handlebody `H` with Schottky interior and a collar `U ≅ ∂H × [0, ∞)` of
  the end, the coning bound says that for every map `f : ∂H → U` homotopic in `U` to the inclusion
  of `∂H × {0}`, `f(γ)` has length at least `4 d(f(γ), int H ∖ U)`, although `γ` is compressible.

*Needs:* §§3.2–3.3.

### Dependencies

Layer 3 uses CATZeroSpacesPartII §§3.1, 6.3, 6.5, MinimalSurfacesInThreeManifolds §8.5,
DifferentialGeometry §12.3, GeometricallyFiniteKleinianGroups §1.4,
GeometricConvergenceOfHyperbolicManifolds §6.1 and GeometricTopology §7.3.

## Layer 4: ends of hyperbolic 3-manifolds

### 4.1 The neutered space and Bonahon's ends

For `N = N_Γ` with `Γ` finitely generated, prove:

- the parabolic locus `P = ∂N₀` is a finite union of tori and open annuli `S¹ × ℝ`, one torus for
  each conjugacy class of maximal rank-two parabolic subgroups and one annulus for each class of
  maximal rank-one parabolic subgroups, each `S¹ × {t}` bounding a two-dimensional cusp
  (Calegari–Gabai, §7; GeometricallyFiniteKleinianGroups §3.3). The finiteness of the number of
  cusps is Sullivan's theorem, also proved by Feighn and McCullough. Route, a reconstruction that
  does not use §1.4 (which assumes finitely many components):
  - take an irreducible compact core `C` of `N` (GeometrizationAndItsConsequences §8.2, §1.3);
  - every maximal parabolic subgroup is conjugate into `π₁` of a component of `∂C`: a cusp
    neighbourhood lies in one component `Z` of `N ∖ int C`; a closed curve in it is homotopic in `N`
    into `C`, and on a homotopy annulus transverse to `∂_Z C = Z ∩ C` the preimage of `∂_Z C`
    contains an essential circle, so the curve is homotopic in `Z` into `∂_Z C`;
  - rank-two cusps: a rank-two cusp in `Z` gives a `π₁`-injective map of a torus into the surface
    `∂_Z C`, which is therefore a torus, and two rank-two cusps carried by one torus would be
    conjugate; so there are at most as many as torus components of `∂C`;
  - rank-one cusps: there are at most `3|χ(N)|` of them, `χ(N) = χ(C)` being determined by `Γ`, when
    `Γ` is not cyclic. Route: for any `k` of them, remove their open cusp neighbourhoods from `N`;
    the result `N_k` is irreducible, homotopy equivalent to `N`, with `k` open annuli in its
    boundary, each `π₁`-injective. McCullough's relative core (§1.4, which allows finitely many
    components) gives an irreducible compact core `C_k` meeting each annulus in a compact core
    `A_1, …, A_k`. No component of `∂C_k` is a sphere, `π₁(N)` being nontrivial. No `A_j` lies on a
    torus `T ⊆ ∂C_k`: if `T` were compressible, the irreducible `C_k` would be a solid torus and `Γ`
    cyclic; if `T` were incompressible, its `ℤ²` would be parabolic and contain the maximal rank-one
    parabolic subgroup of `A_j`, which is impossible. So the cores of the `A_j` are disjoint
    essential simple closed curves on the components of genus at least two of `∂C_k`, pairwise
    non-isotopic, since isotopic cores would make the two maximal parabolic subgroups conjugate.
    Hence `k` is at most the sum of `3g − 3` over these components, which is at most
    `(3/2)|χ(∂C_k)|`, and `|χ(∂C_k)| = 2|χ(C_k)| = 2|χ(N)|`;
- every subgroup of `Γ` isomorphic to `ℤ²` is parabolic, contained in a rank-two maximal parabolic
  subgroup (GeometricallyFiniteKleinianGroups §2.3);
- *Bonahon's correspondence* (Calegari–Gabai, §7, citing Bonahon; Bonahon 1986, Propositions
  1.2–1.3, stated there when `π₁` is freely indecomposable relative to the cusps, the correspondence
  by an exercise in mod-2 homology): for a relative core `C` of `(N₀, P)` (§1.4), the ends of `N₀`
  correspond bijectively to the components of `∂C ∖ P`.

**Checks.**
- For `Γ` a Fuchsian group of the first kind uniformizing a punctured torus, `N₀` has two ends and
  `P` is one annulus.
- The figure-eight knot complement has `N₀` compact, one boundary torus, and no ends.

*Needs:* §§1.1, 1.3–1.4; GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1;
GeometricallyFiniteKleinianGroups §§2.3, 3.3; GeometricConvergenceOfHyperbolicManifolds §6.1.

### 4.2 Geometrically finite, simply degenerate and geometrically tame ends

With the definitions of the Conventions, prove:

- a geometrically finite end of `N₀` is topologically tame, with a neighbourhood flaring
  exponentially, and has a neighbourhood disjoint from every closed geodesic (closed geodesics lie
  in `core(Γ)`, GeometricallyFiniteKleinianGroups §3.2);
- `Γ` is geometrically finite exactly when every end of `N₀` is geometrically finite (from the
  equivalences of GeometricallyFiniteKleinianGroups §4.3: the thick part of the convex core is
  compact);
- *Marden's theorem* in this vocabulary: a geometrically finite `N` is topologically tame
  (GeometricallyFiniteKleinianGroups §6.2);
- *short exiting geodesics* (`exists_exiting_geodesics_of_bounded_length`): a simply degenerate end
  `E` of `N₀` has a sequence of closed geodesics `κ_i*` of length at most `L = L(χ(S))` (§3.1) whose
  intersections with `N₀` exit `E`. Calegari–Gabai §6 sketch this for parabolic free `N` (the
  paragraph replacing the `T_i` by simplicial hyperbolic surfaces); the route below fills in three
  steps. Let `f_i : S^P → U^P` be the exiting CAT(−1) surfaces, `U ≅ S × [0, ∞)`, and `κ_i` an
  essential non-peripheral simple closed curve on `S^P` with `f_i(κ_i)` of length at most `L` (§3.1,
  short curves). Here `S` is not a pair of pants. Otherwise two boundary circles of `S` map to
  parabolics `γ₁, γ₂` with parabolic product, each `γ_i` and `γ₁γ₂` generating the maximal rank-one
  parabolic subgroup of its annulus of `P`. If `⟨γ₁, γ₂⟩` is elementary, the three lie in one
  maximal parabolic subgroup, which is rank-one by maximality, generated by some `c`, so
  `γ₁, γ₂ ∈ {c, c⁻¹}` and `γ₁γ₂ ∈ {c^{±2}, 1}` is not a generator. If it is non-elementary, it is
  conjugate to the Fuchsian group `Γ(2)` (rigidity of the thrice-punctured sphere), free on
  `γ₁, γ₂`, so `π₁(S)` injects and `U` lifts homeomorphically to the quotient by `Γ(2)`, whose ends
  are geometrically finite and flare, which no sequence of surfaces of area at most `2π` exits.
  - (a) *`f_i(κ_i)` is nontrivial in `N`* for large `i`. `κ_i` is nontrivial in `π₁(U^P) ≅ π₁(S^P)`.
    If `f_i(κ_i)` meets `N₀`, it meets it far out in `E` (the `f_i` exit), so it lies within `L/2` of
    a point of `N₀` far out in `E`, `d(f_i(κ_i), N ∖ U^P) → ∞`, and the coning bound (§3.4) excludes
    a null-homotopy once this distance exceeds `L/4`. The distance of the whole surface `f_i(S^P)`
    from `N ∖ U^P` does not tend to `∞` when there are rank-one cusps, which is why the curve is
    used. If `f_i(κ_i)` lies in a cusp region, it lies in the half over `∂S × [0, ∞)` of a rank-one
    cusp region, whose inclusion into `N` is injective on `π₁`, and a null-homotopy there would lie
    in `U^P`.
  - (b) *`f_i(κ_i)` is loxodromic* for large `i`. If it were parabolic, lift it to a path from `x`
    to `γx` of length at most `L` with `γ` parabolic; the horoball where `γ` displaces points by at
    most `L` lies within distance `D(L, ε) = log(sinh(L/2) / sinh(ε/2))` of the `ε`-cusp of `γ`,
    computed in the upper half-space model (GeometricallyFiniteKleinianGroups §1.4). So `f_i(κ_i)`
    lies within `L + D` of a component `Q` of `P`, and is homotopic within the
    `(L + D)`-neighbourhood of `f_i(S^P)` union the cusp of `Q` to a curve in that cusp. Far out in
    `E` this neighbourhood lies in `U^P`, and the points of `P` met there lie in the halves
    `∂S × [t, ∞)` of the annuli of `P` in `U`: the tori of `P` are compact, and far out in `E` the
    locus `P` consists of halves of annuli lying in `E`, which are among the `∂S × [0, ∞)` (both
    halves of one annulus may lie in `E`, and then both are). So `κ_i` is homotopic in `U^P ≃ S^P`
    into a cusp of `S^P`, that is, peripheral, contrary to its choice.
  - (c) *the `κ_i*` exit*. Let `γ_i` be the deck transformation of `f_i(κ_i)` and
    `Y_i = {y ∈ ℍ³ : d(y, γ_i y) ≤ L}`, convex (the displacement function is convex) and containing
    the axis of `γ_i` and a lift of `f_i(κ_i)`. Its image `p(Y_i)` in `N` is connected and contains
    `f_i(κ_i)` and `κ_i*`. For a compact `K ⊆ N`, only finitely many conjugacy classes of `Γ` move a
    point of a compact lift of `K` by at most `L` (proper discontinuity, Tau Ceti's Möbius action),
    so only finitely many `p(Y_i)` meet `K`; a class occurring for infinitely many `i` would keep
    `f_i(κ_i)` in the compact `p(Y_i)`. So for large `i`, `p(Y_i)` misses `K`. In `N₀`: a horoball
    `H` of the cusps not stabilized by `γ_i` meets `Y_i` only within depth `L` of `∂H`, since
    `γ_i H` is disjoint from `H`; pushing these collars out to `∂H` along the vertical geodesics
    retracts `p(Y_i)` into `N₀` moving points by at most `L`. So the `N₀`-parts of `κ_i*` lie, for
    large `i`, in the component of `N₀ ∖ K` that contains the far part of `E`.
- consequently a simply degenerate end is geometrically infinite: a neighbourhood `V` of `E`
  disjoint from `core(Γ)` would contain the points of the `κ_i*` in `N₀` (a closed geodesic is not
  contained in a cusp), while closed geodesics lie in the convex core
  (GeometricallyFiniteKleinianGroups §3.2).
- *useful exiting surfaces* (Canary 1996, Proposition 4.1, quoting the main theorem of Canary, *Ends
  of hyperbolic 3-manifolds*, 1993): a simply degenerate end `E` of a topologically tame `N`, with
  neighbourhood `U ≅ S × [0, ∞)`, has a sequence of simplicial hyperbolic surfaces exiting `E`,
  properly homotopic in `U^P` to `S × {0}`, each realizing a curve with one vertex for a useful
  triangulation (§3.3). Canary calls these surfaces *useful*: one vertex, and one edge, the
  *distinguished edge*, mapped to a closed geodesic; his construction `F(h, T)` of 1996, §5, needs
  every edge loop at the vertex to have nontrivial image, which is usefulness in the sense of the
  Conventions. Route, Canary 1993, §6 (proof of the main theorem), by branching to
  incompressibility:
  - *the branched cover* (Canary 1993, Proposition 5.1): there are a complete Riemannian 3-manifold
    `N̂` of pinched negative curvature with hyperbolic cusps, whose compact core has incompressible
    boundary, and an isometry `j` from a neighbourhood of an end `Ê` of `N̂` onto a neighbourhood of
    `E`, used on the parabolic extensions in Canary's §6. Route, Canary's: pass to the cover of `N`
    associated to the compression body `C` of `E`, in which `E` lifts, topologically tame by Canary
    1993, Proposition 3.2 (which uses Thurston's hyperbolization, cited there from Morgan). Take a
    disk-busting curve `β` on the compressible boundary of `C` homotopic to a closed geodesic
    (Canary 1993, Corollary 3.5, a countable family of disk-busting curves no two freely homotopic,
    of which only finitely many are parabolic), and `β'` obtained by appending to `β` a
    null-homologous but not null-homotopic loop; `γ = {β, β'}` is null-homologous and every simple
    collection homotopic to it meets every compressing disc. A 2-fold cyclic branched cover branched
    over such a collection has incompressible boundary (Canary 1993, Lemma 5.2, from the equivariant
    Dehn lemma of Meeks–Yau, quoted there as Theorem 5.3: an invariant compressing disc projects to
    a compressing disc meeting `γ` at most once, hence, `γ` being null-homologous, not at all), and
    a null-homologous collection bounds an embedded surface (Canary 1993, Lemma 3.1), which defines
    the cover. Branch over the geodesics `γ*`, made simple by a change of metric near them (Canary
    1993, Lemma 5.5: a metric of pinched negative curvature, hyperbolic off a compact neighbourhood
    of `γ*`, in which the geodesic representative is simple, with a hyperbolic tubular
    neighbourhood), and smooth the cone metric along the branch locus (Gromov–Thurston, quoted as
    Canary 1993, Lemma 5.4);
  - *exiting surfaces in `N̂`* (Canary 1993, the last paragraph of the proof of Theorem 4.1): given
    simple closed curves on the level surface whose geodesics exit `Ê`, extend each to a one-vertex
    triangulation and realize it by a simplicial ruled surface, as in §3.3 with ruled triangles in
    place of geodesic triangles; every triangulation is useful, the level surface being
    incompressible in `N̂`. The bounded diameter lemma (§3.2, whose proof uses only curvature at
    most `−1` and the Margulis lemma) makes these surfaces exit `Ê`. Canary takes the curves from
    Bonahon's argument in pinched curvature (Canary 1993, Theorem 4.1, with Proposition 4.2, Lemma
    4.3 and Proposition 4.4); here the simple curves `κ_i` of (a)–(c) take their place, with the
    geodesics `j⁻¹(κ_i*)`, defined for large `i` since the `κ_i*` exit `E`;
  - *transport* (Canary 1993, §6): compose with `j`. A simplicial ruled surface in a hyperbolic
    region is a simplicial hyperbolic surface, and its edge loops are nonconstant geodesic loops, so
    homotopically nontrivial in `N`: the triangulation is useful for the transported map.
- *Canary's Filling Theorem* (Canary, *Covering theorems for hyperbolic 3-manifolds*, 1994, stated
  there for topologically tame `N` without cusps and attributed to Canary 1996; Canary's IHP
  notes, §4.7): if `E` is simply degenerate with neighbourhood `U ≅ S × [0, ∞)`, every point of some
  smaller neighbourhood `U'` lies on a simplicial hyperbolic surface `f_x : S → U` homotopic within
  `U` to `S × {0}`; for every `A > 0` there is `U^A` on which every compressible curve and every
  accidental parabolic (a closed curve of `S`, not homotopic into a cusp of `S`, whose image is
  homotopic into a cusp of `N`) of such an `f_x` has image of length at least `A`; this holds for
  all homotopically nontrivial closed curves, not only simple ones. Route (Canary 1996, §6, proof of
  the Filling Theorem; Canary's IHP notes, §4.7). Every compressible curve of a map homotopic in `U`
  to `S × {0}` is nontrivial in `π₁(U) = π₁(S)`, so §3.4 applies in `U`; write `U_r` for the
  `r`-collar of the frontier `S × {0}` as in §3.4.
  - *Exiting realizations*: let `g_n` be the useful simplicial hyperbolic surfaces exiting `E` of
    the previous bullet.
  - *Sweep-out*: fix `m` large and let `n > m`. Apply §3.4 to `g_m` and `g_n`, stopping each family
    at its first contact with `U_{μ/2}` instead of the frontier (a degenerating family meets
    `U_{μ/2}` first, by the same coning argument). A stopped surface meets `U_{μ/2}`, so by bounded
    diameter modulo the collar it lies in the compact set `K₁` of points within `D` of `U_μ` (Canary
    1996, Lemma 6.1, with the strengthened bounded diameter lemma, Lemma 4.5), and `K₁ ⊆ S × [0, T]`
    for some `T` independent of `m, n`. If one run reaches the other end, it is a homotopy `H` from
    `g_m` to `g_n` in `U`. Otherwise join the two stopped surfaces by a homotopy inside
    `S × [0, T]`, which exists because they are homotopic in `U` and `U` retracts onto `S × [0, T]`
    along the product structure, and let `H` be the concatenation, from `g_m` to `g_n`. For
    `x = (y, t)` with `t > T` and `x` beyond `g_m(S)` and before `g_n(S)` in the product structure,
    the degree of `H : (S × [0, 1], S × {0, 1}) → (U, U ∖ {x})` at `x` is `±1`: two homotopies
    between the same maps differ at `x` by the degree of a map `S × S¹ → U`, which is zero as `U` is
    noncompact, and the homotopy through the product structure, passing through `S × {t}` once, has
    degree `±1`. So `x` lies on a surface of the families. As `n → ∞` these `x` fill a neighbourhood
    `U'` of `E`. Canary phrases this step with points *enclosed* by the surfaces in place of the
    degree.
  - *Long compressible curves* (Canary 1993, Lemma 7.1, quoted as Canary 1996, Lemma 3.3): `U^A` can
    be chosen so that, for every simplicial hyperbolic surface `f : S → (U^A)^P` homotopic in `U^P`
    to `S × {0}`, every compressible curve and every accidental parabolic of `f` has image of length
    at least `A`, not contained in a component of the thin part. Route, Canary's, with `N̂` and `j`
    from the useful exiting surfaces: let `B` be the compact neighbourhood of the branch locus off
    which the branched cover is a local isometry. A compressible curve `γ` is nontrivial in `N̂`,
    and its geodesic there meets `B` (otherwise it would project to a closed geodesic homotopic to
    `γ`, which is trivial in `N`); nor can it be homotoped into a cusp region. So there are a
    compact `B̂ ⊆ N̂` met by the geodesic of every compressible curve, and the length `λ > 0` of the
    shortest closed geodesic meeting `B̂`. If `f(γ)` lies at distance at least `2R` from `B̂`, its
    length is at least `min{2R, e^R λ/2}`: if all of `f(γ)` is farther than `R` from the geodesic,
    nearest-point projection onto the geodesic shrinks lengths by a factor at least `e^R/2`;
    otherwise the geodesic, which meets `B̂`, has a point farther than `R` from `B̂`, so has length
    more than `2R`, and `f(γ)` is longer. An accidental parabolic not homotopic into a cusp of `N̂`
    is handled in the same way. For one homotopic into a cusp of `N̂`, pass to the cover `N_S` of
    `N` associated to `f_*(π₁(S))`, to which `U` lifts homeomorphically with its parabolic
    extension; the curve is homotopic there into a cusp not meeting the lifted extension (`f_*` is
    an isomorphism onto `π₁(N_S)` and the curve is not peripheral in `S`), so at distance at least
    `2R` from such cusps its length is at least `e^R ε`. Taking `U^A` far out makes these distances
    large.

**Checks.**
- For a quasi-Fuchsian group both ends are geometrically finite.
- For the fibre group `Γ_S` of a closed fibred hyperbolic `M`, `N = ℍ³/Γ_S ≅ S × ℝ` has two simply
  degenerate ends and `core(Γ_S) = N`.

*Needs:* §§3.1–3.4, 4.1; GeometricallyFiniteKleinianGroups §§1.4, 3.1–3.2, 4.3, 6.2;
GeometricConvergenceOfHyperbolicManifolds §6.1; Tau Ceti `TauCeti.UpperHalfSpace` Möbius action
(proper discontinuity).

### 4.3 Bonahon's criterion

Prove Bonahon's characterization (Bonahon 1986; Calegari–Gabai, §7): for `ε` small enough, an end
`E` of `N₀^ε` is geometrically infinite exactly when some sequence of closed geodesics contained in
`N₀^ε` exits `E`. The direction "exiting geodesics ⇒ geometrically infinite" is the argument of
§4.2 (closed geodesics lie in the convex core). For the converse the route is Bonahon's (Bonahon
1986, Proposition 2.3, with cusps, and its proof in §2.2 there), with `ε₀` a Margulis constant and
`ε < ε₀` chosen so that every point of `∂N₀^ε` lies at distance more than `c₁(8, ε₀) + ε₀` from
`N₀^{ε₀}`:
- *closed geodesics are dense in the convex core up to a constant* (Bonahon 1986, §1.2, citing his
  thesis; Brock–Bromberg, *On the density of geometrically finite Kleinian groups*,
  arXiv:math/0212189v1, Theorem 3.7, after Bowditch, and the proof of Lemma 3.8): `CH(Λ)` lies in
  the `σ`-neighbourhood of `join(Λ)`, the union of the geodesics with both endpoints in `Λ`, for a
  universal `σ` (in `ℍ³`
  directly: by Carathéodory in the Klein model a point of `CH(Λ)` lies in an ideal tetrahedron with
  vertices in `Λ`, and an ideal tetrahedron lies within a uniform distance of its edges); and the
  lifts of closed geodesics are dense in `join(Λ)`, pairs of fixed points of loxodromics being dense
  in `Λ × Λ` (GeometricallyFiniteKleinianGroups §2.4). So, `E` meeting `core(Γ)` in every
  neighbourhood, closed geodesics pass within `σ + 1` of points arbitrarily far out in `E`. A closed
  geodesic is not contained in a horoball, and leaves it within a length bounded by the depth of any
  of its points, so closed geodesics meet every neighbourhood of the end of `N₀^{ε₀}` corresponding
  to `E` (the ends correspond by radial projection in the cusps): this is Bonahon's definition of a
  geometrically infinite end;
- *curves with few corners* (Bonahon 1986, Lemma 2.1): for every `n` and `μ > 0`, with
  `c₁(n, μ) = 8πn/μ + 3μ/4`, the `c₁(n, μ)`-neighbourhood of any closed curve `γ` made of `n`
  geodesic arcs in a hyperbolic 3-manifold contains a curve homotopic to `γ` that is either the
  closed geodesic `γ*` or of length less than `μ`. Route, Bonahon's, modelled on the bounded
  diameter lemma: for loxodromic `γ`, triangulate a homotopy annulus from `γ` to `γ*` as a drum (an
  edge from each corner of `γ` to two consecutive points of `γ*`) and straighten it to `2n` geodesic
  triangles, of total area less than `2πn`. Its angles along `γ*` are at least `π`, so by
  Gauss–Bonnet (§3.1) geodesic arcs in the annulus with endpoints on `γ*` lie in `γ*`. For `x ∈ γ*`
  take a shortest arc `k` in the annulus from `x` to `γ`, and its final subarc `k'` from the point
  nearest to `γ` through which passes a curve of length less than `μ` homotopic to `γ` in the
  annulus. Geodesic arcs of length `μ/4` orthogonal to `k'` on one side are embedded and disjoint,
  so their union has area at least `(l(k') − μ/4) μ/4`, and `l(k') ≤ 8πn/μ + μ/4`. For parabolic `γ`
  the same argument runs on a half-open annulus from `γ` into the cusp;
- *two parabolics* (Bonahon 1986, Lemma 2.2): if `A`, `B` are parabolic isometries of `ℍ³` with
  distinct fixed points, one of `AB`, `AB⁻¹` is not parabolic, by a trace computation in `PSL₂(ℂ)`;
- *a loxodromic curve with at most eight arcs near `E`* (Bonahon 1986, proof of Proposition 2.3):
  let `U₀` be a connected neighbourhood of `E` in `N₀^{ε₀}` with compact frontier `δU₀`, and suppose
  that no closed geodesic lies in `U₀`. The closed geodesics meeting `U₀` far out give geodesic arcs
  `a_i ⊆ U₀` with endpoints on `δU₀` or on `∂N₀^{ε₀}`, meeting every neighbourhood of `E`. Through
  an endpoint on `∂N₀^{ε₀}` passes a geodesic loop of length `ε₀` in the cusp, and a lift of an arc
  joining two cusp boundaries joins two distinct horoballs, horoballs being convex. Passing to a
  subsequence, one of three cases holds. If some `a_i` has both endpoints on `∂N₀^{ε₀}`, with cusp
  loops `a'` and `a''` there, then `a_i a'' a_i⁻¹ a'`, or the same with `a''` reversed, is
  loxodromic by Lemma 2.2. If each `a_i` has one endpoint on `δU₀`, in a small ball `B` (by
  compactness), and one on `∂N₀^{ε₀}`, the lifts of the `a_i` from a lift of `B` cannot all end on
  one horoball `H` (the geodesic arcs from the lift of `B` to `∂H` avoiding the interior of `H` form
  a compact set, and the `a_i` go arbitrarily far), and for two of them ending on distinct
  horoballs, the loop through the two arcs, their cusp loops and a short arc in `B` has eight arcs
  and is loxodromic after reversing one cusp loop. If all endpoints lie on `δU₀`, in small balls
  `B'` and `B''`, choose the `a_i` so that each has a point at distance at least `100ε₀` from all
  earlier ones; the loops `γ_ij` formed by `a_i`, `a_j⁻¹` and short arcs in `B'`, `B''` are then
  nontrivial. If one is loxodromic it serves (always so without cusps). Otherwise the classes
  `[γ_1i]`, based in `B'`, are pairwise distinct and not all in one parabolic subgroup (their lifts
  would tend to its fixed point and enter its horoballs, which the `a_i` avoid), and for two of them
  in distinct parabolic subgroups, `γ_1i γ_1j` or `γ_1i γ_1j⁻¹` is loxodromic by Lemma 2.2. In each
  case the loop `γ` has at most eight geodesic arcs, lies in the `ε₀`-neighbourhood of `U₀`, and its
  `c₁(8, ε₀)`-neighbourhood lies in `N₀^ε`;
- *conclusion* (Bonahon 1986, end of the proof of Proposition 2.3): given a connected neighbourhood
  `V` of `E` in `N₀^ε` with compact frontier `δV`, only finitely many Margulis tubes of
  `N_{(0, ε₀]}` meet `δV` (proper discontinuity); choose `U₀` at distance more than `c₁(8, ε₀) + ε₀`
  from `N₀^ε ∖ V` and from these tubes. By Lemma 2.1, `γ*` lies in the `c₁(8, ε₀)`-neighbourhood of
  `γ`, hence in `V`, or is the core of a Margulis tube passing within `c₁(8, ε₀)` of `γ`, which
  neither meets `δV` nor lies in `N₀^ε ∖ V`, so again `γ* ⊆ V`. So every neighbourhood of `E` in
  `N₀^ε` contains a closed geodesic, and a sequence of them exits `E`.

**Checks.**
- In a quasi-Fuchsian manifold every closed geodesic lies in the compact convex core, so no sequence
  exits an end, consistently with both ends being geometrically finite.
- For the fibre group of a closed fibred `M`, the lifts of a closed geodesic of `M` homotopic into
  the fibre are closed geodesics, and their translates under the deck group exit both ends, as the
  criterion requires of geometrically infinite ends.

*Needs:* §§3.1, 4.1–4.2; GeometricallyFiniteKleinianGroups §§1.4, 2.4, 3.2; GeometricTopology §7.3.

### 4.4 Asymptotic tube radius and separated geodesics

Define the asymptotic length and asymptotic tube radius of a geometrically infinite end
(Calegari–Gabai, Definition 3.1). Prove:

- *Meyerhoff's tube radius function* (Meyerhoff 1987, as Calegari–Gabai use it in the proof of
  Proposition 3.2): there is a monotonically decreasing `r : (0, 0.1] → [0.3, ∞)` with `r(t) → ∞` as
  `t → 0` such that every closed geodesic of length at most `t` in a complete hyperbolic 3-manifold
  has an embedded tubular neighbourhood of radius `r(t)`. The function is `r(t)` with
  `sinh² r(t) = (√(1 − 2k)/k − 1)/2`, `k = cosh √(4πt/√3) − 1`, valid for `t < 0.107` (where
  `k < √2 − 1`); `r(0.1) ≈ 0.34`. Route (Meyerhoff 1987, the theorem at the end of §4, for geodesics
  of length less than `(√3/4π)(log(√2 + 1))² ≈ 0.107`, with `r` decreasing by its Corollary 1 and
  tending to `∞` by its Corollary 2; the qualitative statement is also
  GeometricConvergenceOfHyperbolicManifolds §6.1). Meyerhoff's proof has three steps. (i) The
  theorem of his §3: if `γ` has complex length `λ = ℓ + iθ` with `k = |cosh λ − 1| = cosh ℓ − cos θ`
  less than `√2 − 1`, Jørgensen's inequality (GeometricallyFiniteKleinianGroups §1.5) for `γ` and
  its conjugate `δγδ⁻¹` by a deck transformation `δ` carrying the axis to a nearest other lift, at
  complex distance `D` with real part `2r`, reads `2k + k²|sinh² D| ≥ 1`, using
  `|tr[γ, δγδ⁻¹] − 2| = k²|sinh² D|` (two loxodromics with the same complex length whose axes are
  at complex distance `D`) and `|tr²γ − 4| = 2k`; hence `cosh 2r ≥ |sinh D| ≥ √(1 − 2k)/k`, which
  is the formula. (ii) Its corollary: the same holds with a power `γⁿ`, which has the same axis
  and its conjugates, in place of `γ`; this is needed because `k` is not small when `θ` is near
  `π`, however small `ℓ` is. (iii) Zagier's lemma (§4): for `0 < ℓ < π√3` there is `n ≥ 1` with
  `cosh nℓ − cos nθ ≤ cosh √(4πℓ/√3) − 1`, from the fundamental domain of the modular group, on
  which imaginary parts are at least `√3/2`; equivalently, the lattice `λℤ + 2πiℤ` of covolume `2πℓ`
  has a nonzero element `nλ + 2πim` of modulus at most `√(4πℓ/√3)`, with `n ≠ 0`;
- *Proposition 3.2*, for parabolic free `N`: the asymptotic tube radius exceeds a quarter of the
  asymptotic length; it is `∞` when the asymptotic length is `0` (from `r(t) → ∞`); and it is at
  least `η = 0.025` uniformly (from the first statement and `r`). Route for the first statement,
  Calegari–Gabai's, after Gabai's *On the geometric and topological rigidity of hyperbolic
  3-manifolds* (cited by them as [G2], §5): if the asymptotic length `L` lies in `[0.1, ∞)` and
  `γ_i` exit with lengths tending to `L` and tube radius at most `length(γ_i)/4`, an orthogonal arc
  from `γ_i` to itself of length at most `length(γ_i)/2` and a segment of `γ_i` of length at most
  `length(γ_i)/2` form a loop whose geodesic `β_i` has, by the hyperbolic law of cosines, length
  less than `length(γ_i) − 0.02` once `length(γ_i) ≥ 0.099`; the `β_i` exit the same end, against
  the minimality of `L`. If `L = ∞`, Calegari–Gabai's second argument (a shortest segment `α_i` of
  `γ_i` with a non-homotopic geodesic path of length at most `10R` between its endpoints, and the
  Gauss–Bonnet bound of Calegari–Gabai, Lemma 1.4, on a least-area annulus) gives exiting geodesics
  of tube radius greater than any `R`;
- the consequence used in Layer 6 (the first step of Calegari–Gabai's proof of Theorem 4.1): a
  geometrically infinite end of a parabolic free `N` has an exiting sequence of pairwise disjoint
  simple closed geodesics whose union is `η`-separated (Conventions): a geodesic with an embedded
  tube of radius `η` is simple, and, the geodesics being far apart as they exit, a path of length
  at most `η` with endpoints on the union stays in one tube, where it is homotopic rel endpoints
  into the core.

Calegari–Gabai's Proposition 3.3 (tube radius greater than `log(3)/2`) is not used (their Remark
3.4).

**Checks.**
- For the fibre cover `S × ℝ` of a closed fibred `M`, a closed geodesic of `M` homotopic into the
  fibre lifts to closed geodesics whose translates under the deck group `ℤ` exit both ends with
  constant length, so the asymptotic length is finite.
- `r` is decreasing: shorter geodesics have larger tubes, as for the cores of the Margulis tubes of
  GeometricConvergenceOfHyperbolicManifolds §6.1.

*Needs:* §4.3; GeometricConvergenceOfHyperbolicManifolds §6.1;
GeometricallyFiniteKleinianGroups §1.5.

### Dependencies

Layer 4 uses Layers 1 and 3, GeometrizationAndItsConsequences §8.2, GeometricTopology §§7.3, 8.1,
GeometricallyFiniteKleinianGroups §§1.4–1.5, 2.3–2.4, 3.1–3.3, 4.3, 6.2,
GeometricConvergenceOfHyperbolicManifolds §6.1 and the proper discontinuity of Tau Ceti's Möbius
action on `TauCeti.UpperHalfSpace ℂ`.

## Layer 5: shrinkwrapping

### 5.1 Δ-minimal surfaces and 2-incompressibility

Define, following Calegari–Gabai §1 (Definitions 1.8, 1.9, 1.12): for a complete Riemannian
3-manifold of sectional curvature at most `κ` and an embedded collection `Δ` of simple closed
geodesics, a `Δ`-*minimal* immersion is smooth with mean curvature zero off `Δ` and CAT(κ) in its
induced path metric; a surface disjoint from `Δ` is *2-incompressible rel `Δ`* when every essential
compressing disc meets `Δ` at least twice; `δ`-separation is that of the Conventions (Definition
1.12). Prove that a minimal surface in the usual sense is `Δ`-minimal (§3.1), and the comparison
with the metric notion: if `Δ` is `δ`-separated, its components are at distance greater than `δ` and
each has an embedded tubular neighbourhood of radius `δ/2`; conversely, if the components are at
distance greater than `δ` and have embedded tubular neighbourhoods of radius `δ`, then `Δ` is
`δ`-separated (a path of length at most `δ` with endpoints on `Δ` has both endpoints on one
component and lies in its tube, which retracts onto it).

**Checks.**
- An incompressible surface is 2-incompressible rel every `Δ`.
- The boundary torus of a tubular neighbourhood of one component of `Δ` is not 2-incompressible rel
  `Δ`: a meridian disc meets `Δ` once.

*Needs:* §3.1; §2.3 for the 2-incompressibility vocabulary.

### 5.2 The g_t metrics and least-area surfaces

Prove Calegari–Gabai's Lemmas 1.18 and 1.20–1.22 with Definition 1.17: there are metrics `g_t` on
`M`, `t ∈ [0, 1)`, agreeing with the hyperbolic metric off a tubular neighbourhood of `Δ`, of
sectional curvature at most `−1`, such that `∂N_{f(t)}(Δ)` is totally geodesic for `g_t`; for each
`t` there is an embedded surface `S_t` isotopic to `S` in `M ∖ N_{f(t)}(Δ)` that is globally
`g_t`-least area among such surfaces (Lemma 1.20). Route for Lemma 1.20, Calegari–Gabai's: the
totally geodesic boundary `∂N_{f(t)}(Δ)` is a barrier, and `M' = M ∖ N_{f(t)}(Δ)` is complete with
totally geodesic boundary.
- `S` cannot be homotoped off every compact set, and bounds no twisted `I`-bundle in `M'`: if `S` is
  nonseparating it meets a loop `β` with algebraic intersection one; if it separates two components
  of `Δ`, an arc `α` joining them meets `S` algebraically once; both persist under homotopy.
- Meeks–Simon–Yau in isotopy classes (MinimalSurfacesInThreeManifolds §§7.4, 8.3) is stated for
  compact mean-convex ambients (MinimalSurfacesInThreeManifolds, Conventions), and `M'` is in
  general noncompact. So, whatever the injectivity radius of `M'`, perturb `g_t` outside an enormous
  compact region `E` to a metric `g'_t` with a flaring end there (MinimalSurfacesInThreeManifolds
  §1.4) and a `g'_t`-minimal barrier surface near `∂E` separating `M' ∖ E` from `S`. The compact
  region bounded by the barrier and `∂N_{f(t)}(Δ)` is a mean-convex ambient, in which §§7.4, 8.3
  there give the globally `g'_t`-least-area surface `S'_t` isotopic to `S`. It meets `α` or `β`,
  and its hyperbolic area in `E` is at most that of `S`, so by the bounded diameter lemma (§3.2) its
  diameter in `E`, modulo the Margulis tubes, is bounded independently of `E`; for `E` large `S'_t`
  lies in the interior of `E`, where `g'_t = g_t`, so `S_t = S'_t`.

**Checks.**
- If `S` is already incompressible in `M`, `S_t` is the least-area surface of
  MinimalSurfacesInThreeManifolds §7.4 for `g_t`, and the obstacle plays no role when `S` is far
  from `Δ`.

*Needs:* §§3.2, 5.1; MinimalSurfacesInThreeManifolds §§1.2–1.4, 7.4, 8.3.

### 5.3 Limits, tangent cones and thin-obstacle regularity

Prove Calegari–Gabai's Lemmas 1.24, 1.25, 1.27, 1.31 and 1.34: as `t → 1`, a subsequence of the
`S_t` converges to a limit surface `T` (MinimalSurfacesInThreeManifolds §7.5, the input stated there
for Lemma 1.24), smooth with mean curvature zero off `Δ`, whose tangent cones along `Δ` are unions
of half-planes, and which is CAT(−1) (Lemma 1.34) and satisfies the area bound `area(T) ≤ 2π|χ(T)|`,
by Gauss–Bonnet with corners (Calegari–Gabai, Lemma 1.4) on the complement of small discs about
`T ∩ Δ`, with intrinsic curvature at most `−1` off `Δ` and the half-plane tangent cones at `Δ`
(Calegari–Gabai, Remark 1.11).

The regularity input is the thin obstacle theorem that Calegari–Gabai state as Theorem 1.28 and
attribute to Richardson ([Ri], Theorem 1.3, a 1978 thesis): for a solution `u` of the thin obstacle
problem for a functional elliptic in the sense of Frehse, with smooth `∂Ω`, obstacle and boundary
data, `∂u` is continuous along the obstacle in the tangent direction, one-sided continuous in the
normal direction on either side and continuous in the normal direction at non-interior points of the
coincidence set, with modulus of continuity `O(t^{1/2})`. Calegari–Gabai's Remark 1.30: only the
continuity of `∂u` (`u ∈ C¹` on each side) is used, which Frehse proves in dimension two with a
logarithmic modulus (*Two dimensional variational problems with thin obstacles*, Math. Z. 143
(1975)) and Kinderlehrer with a Hölder modulus in any dimension (J. Math. Pures Appl. 60 (1981)).
Prove that form, in the coordinates of Calegari–Gabai's Lemma 1.31 (each local sheet of `T` a graph
over a plane containing the geodesic, the obstacle being the geodesic). Route:
- a Lipschitz bound for `u` by comparison with planes (the barrier principle,
  MinimalSurfacesInThreeManifolds §1.2);
- tangential regularity: difference quotients of `u` along the obstacle are admissible competitors
  and satisfy a uniformly elliptic equation in divergence form, so De Giorgi–Nash–Moser gives Hölder
  continuity of the tangential derivative;
- normal derivative: off the coincidence set `u` solves the minimal surface equation, whose
  linearization at `u` has Hölder coefficients by the previous step; the one-sided continuity of
  `∂_ν u` up to the obstacle is then Guillen's theorem for linear thin obstacle problems with
  `C^{1, γ}` coefficients (Guillen, *Optimal regularity for the Signorini problem*, arXiv:0901.0421,
  Theorem 1, giving `C^{1, 1/2}` on each side), after a bootstrap of the coefficients to `C^{1, γ}`.

**Checks.**
- `Im(z^{3/2})` on `ℂ` slit along the positive real axis solves a thin obstacle problem and is only
  `C^{1, 1/2}` at `0` (Calegari–Gabai, Remark 1.29): the exponent is sharp.

*Needs:* §5.2; MinimalSurfacesInThreeManifolds §§1.2, 7.5; CATZeroSpacesPartII §3.1.

### 5.4 Existence of shrinkwrapped surfaces

Prove Calegari–Gabai's Theorem 1.10: let `M` be a complete orientable parabolic free hyperbolic
3-manifold, `Δ` a finite collection of pairwise disjoint simple closed geodesics, and `S ⊆ M ∖ Δ` a
closed embedded surface, 2-incompressible rel `Δ`, either nonseparating or separating some component
of `Δ` from another. Then `S` is homotopic to a `Δ`-minimal surface `T` by a homotopy through
embeddings disjoint from `Δ` except at time `1`, and `T` has least area among all surfaces obtained
by such homotopies.

**Checks.**
- The boundary torus of a thin tubular neighbourhood of one geodesic of `Δ` separates it from the
  others but is not 2-incompressible rel `Δ` (§5.1, Checks): shrinking it would collapse it onto the
  geodesic, and the theorem excludes it.

*Needs:* §§5.2–5.3.

### 5.5 The main construction lemma

Prove Calegari–Gabai's Lemma 2.1 and Lemma 2.3 (main construction lemma): for an end `E` of a
parabolic free `N` with finitely generated `π₁`, a submanifold `W` whose frontier separates `W` from
`E`, a finite collection `Δ₁` of simple closed geodesics with `Δ = int W ∩ Δ₁` nonempty and proper,
`∂W` 2-incompressible rel `Δ`, and a surface in a covering of `W` separating lifted geodesics from
the boundary, `∂W` is homotopic to a `Δ₁`-minimal surface with the conclusions of Lemma 2.3. Treat
the nonsimple case by Canary's perturbation (Calegari–Gabai §2.3).

**Checks.**
- The hypotheses on `∂W` are those that Theorem 5.21 (§2.3) provides for the engulfing manifolds
  `W_i` rel `Γ_i`, the setting in which the lemma is applied to the tameness theorem.

*Needs:* §§2.3, 4.4, 5.4.

### Dependencies

Layer 5 uses Layers 2–4, MinimalSurfacesInThreeManifolds §§1.2–1.4, 7.4–7.5, 8.3 and
CATZeroSpacesPartII §3.1.

## Layer 6: Canary's theorem

### 6.1 Topologically tame ends are geometrically tame

Prove Canary's theorem in Calegari–Gabai's form (Theorem 4.1): if `E` is a topologically tame end of
a complete orientable hyperbolic `N = ℍ³/Γ` with `Γ` parabolic free, then `E` is geometrically
finite or there are CAT(−1) surfaces exiting `E`, homotopic within a product neighbourhood
`S × [0, ∞)` to the level surfaces `S × {t}`. Route (Calegari–Gabai §4): take an exiting sequence of
`η`-separated simple closed geodesics (§4.4), shrinkwrap the level surfaces rel the first `i`
geodesics (§5.4), and use the bounded diameter lemma (§3.2) to see that the shrinkwrapped surfaces
exit `E`.

**Checks.**
- For the fibre cover `S × ℝ` of a closed fibred `M`, the conclusion holds with pleated level
  surfaces, which are CAT(−1).

*Needs:* §§3.2, 4.2, 4.4, 5.4.

### Dependencies

Layer 6 uses Layers 3–5.

## Layer 7: tameness

### 7.1 Norm minimality of the facing boundary

Prove Calegari–Gabai's Lemma 6.1: for an end `E` of an orientable irreducible 3-manifold `M` with
finitely generated `π₁`, a compact core `C`, and `Z = Z_E`, the class `[∂_E C]` generates `H₂(Z)`
and is Thurston norm minimizing; and Lemma 7.13 and Corollary 7.14 for relative end-manifolds and
`H₂(Z, ∂_p Z)`, with every norm-minimizing representative meeting each component of `∂_p Z` once.
Both use the equality of the singular and embedded Thurston norms (Gabai 1983, cited by
Calegari–Gabai as [G1]) on `H₂(Z)` and on `H₂(Z, ∂_p Z)`, where `Z` is noncompact and `∂_p Z` is a
union of half-open annuli `S¹ × [0, ∞)`. That relative norm is owned here:

- *the norms*: for a 3-manifold `Z` and a closed subset `R ⊆ ∂Z` that is a union of torus boundary
  components, annuli and half-open annuli, define on `H₂(Z, R)` the embedded norm `x_R(z)`, the
  least `χ₋` of compact properly embedded surfaces `(F, ∂F) ⊆ (Z, R)` representing `z`, and the
  singular norm `x_{R, sg}(z)`, the infimum of `χ₋(F)/n` over maps `(F, ∂F) → (Z, R)` of compact
  oriented surfaces representing `n z`. For compact `Z` and compact `R`, `x_R` is
  SuturedManifoldsAndTautFoliations §1.3's norm on `H₂(M, K)`, and `x_{R, sg}` its singular
  counterpart; `R = ∅` gives the absolute norms on `H₂(Z)`;
- `singular_norm_eq_thurston_norm`: `x_R = x_{R, sg}` in the two cases used. (i) `X` compact,
  orientable and irreducible and `R ⊆ ∂X` a union of torus components and of annuli whose cores are
  nontrivial in `π₁(X)` (a closed component of genus at least two in `R` would appear twice in `∂DX`
  below, which would then not be toral; only tori and annuli are used). Route (a reconstruction of
  the reduction to the toral case): `x_{R, sg} ≤ x_R` trivially. Let `DX` be the double of `X` along
  `∂X ∖ int R`; its boundary is the double of `R`, a union of tori, so
  SuturedManifoldsAndTautFoliations §7.1 gives `x = x_sg` on `H₂(DX, ∂DX)` (reducible `DX`
  included). For `z ∈ H₂(X, R)` and the inclusion `i : (X, R) → (DX, ∂DX)`,
  `x_sg(i_* z) ≤ x_{R, sg}(z)` by pushing forward, and a norm-minimizing embedded `F ⊆ DX` for
  `i_* z`, transverse to `∂X ∖ int R`, folds under the retraction `DX → X` onto the union of the two
  embedded pieces `F ∩ X` and the reflection of the other piece. These meet along the fold curves
  `F ∩ (∂X ∖ int R)`, where the folded surface has a crease, approached by both pieces from the side
  of `X`; smoothing the crease pushes these curves into `int X` without new intersections. The two
  pieces also cross transversally along double curves in `int X`. The oriented double-curve sum of
  SuturedManifoldsAndTautFoliations §1.2 resolves all of these crossings without changing the class
  or `χ`, and after removing inessential double curves (sphere components bound balls in the
  irreducible `X`, and disc components have boundary inessential in `R`, the cores of `R` being
  nontrivial), gives an embedded representative of `z` with `χ₋ ≤ χ₋(F)`. So `x_R(z) ≤ x(i_* z)`,
  `x(i_* z) = x_sg(i_* z)` and `x_sg(i_* z) ≤ x_{R, sg}(z)`. (ii) `Z` noncompact with `R = ∂_p Z` as
  in Lemma 7.13, or `R = ∅` as in Lemma 6.1, and `Z` irreducible (a sphere in `Z` bounds a ball in
  the irreducible `M`, and the ball misses `C` unless `π₁(M) = 1`, since `C` carries `π₁(M)`): a
  singular surface representing `n z` lies in a compact `X ⊆ Z`, which can be taken irreducible by
  adding the compact components of `Z ∖ int X` (a sphere in the enlarged `X` bounds a ball in `Z`,
  which then contains no point outside `X`), with `X ∩ ∂_p Z` a union of annuli; apply (i) to `X`
  and `R ∩ X`, and push the embedded surface obtained into `Z`. This gives `x_R(n z) ≤ χ₋(F)` for a
  singular `F` representing `n z`, and the homogeneity `x_R(n z) = n x_R(z)` on the noncompact `Z`
  gives `x_R(z) ≤ χ₋(F)/n`. Homogeneity: `≤` by parallel copies; for `≥`, Poincaré–Lefschetz duality
  with compact supports, `H₂(Z, R) ≅ H¹_c(Z, ∂Z ∖ R)`, makes an embedded `F` representing `n z` the
  preimage of a regular value of a map `u : Z → S¹`, constant off a compact set and on `∂Z ∖ R`,
  whose class is divisible by `n`; `u` lifts through the `n`-fold cover `S¹ → S¹` (as in Thurston's
  proof for compact manifolds), and `F` is the disjoint union of the `n` preimages of the `n`-th
  roots of the regular value under the lift, each compact, with boundary in `R`, and representing
  `z`, since `Z` has one end;
- consequently Lemma 6.1 and Lemma 7.13 hold with the singular norm: every singular surface of
  representing `n[∂_E C]` without sphere or disc components has `|χ| ≥ n |χ(∂_E C)|`.

**Checks.**
- For `M = Σ_g × ℝ` and `C = Σ_g × [0, 1]`, `[∂_E C] = [Σ_g × {1}]` generates `H₂(Z) = ℤ` with norm
  `2g − 2`.
- For `M` the interior of a genus-`g` handlebody and `C` a smaller handlebody, `Z ≅ ∂C × [0, ∞)` and
  `[∂_E C]` has norm `2g − 2` in `Z`, although `∂_E C` is compressible in `M`.
- For `X = F × [0, 1]` with `F` a compact surface with one boundary circle and `χ(F) < 0`, and
  `R = ∂F × [0, 1]`, the double `DX` along `F × {0, 1}` is `F × S¹`, with boundary the torus
  `∂F × S¹`; `F × {1/2}` represents the generator of `H₂(X, R) ≅ ℤ` with `χ₋ = −χ(F)`, and in
  `F × S¹` the fibre has the same norm, as the route requires.

*Needs:* §§1.3–1.5; SuturedManifoldsAndTautFoliations §§1.2–1.3, 7.1.

### 7.2 Exiting homologically separating CAT(−1) surfaces

Prove Calegari–Gabai's Theorem 0.9: let `E` be an end of a complete orientable hyperbolic `N` with
finitely generated `π₁`, `C` a compact core, `g` the genus of `∂_E C`. If closed geodesics exit `E`,
there are CAT(−1) surfaces `S_i` of genus `g` exiting `E`, each homologically separating `∂_E C`
from `E`. Route (Calegari–Gabai §6): reduce to an end of an end-manifold (§1.5, Lemma 5.1, Remark
5.2); engulf an exiting sequence of `η`-separated geodesics (§§2.3, 4.4); shrinkwrap the engulfing
boundaries (§5.5); the norm bound of §7.1 forces genus exactly `g` (Remark 6.2).

**Checks.**
- For a geometrically finite end no closed geodesics exit, and the theorem asserts nothing.

*Needs:* §§2.3, 4.4, 5.5, 7.1.

### 7.3 The tameness criteria

State the Tameness Criteria of Calegari–Gabai §6 for mapped surfaces `T_i` in `N` with core `C` and
end `E`: (1) genus `T_i` = genus `∂_E C`; (2) `T_i ⊆ Z_E`, exiting `E`; (3) `[T_i] = [∂_E C]` in
`H₂(Z_E)`; (4) each `T_i` is CAT(−1). Prove Calegari–Gabai's topological argument (§6, after Theorem
6.3) that (1)–(4) imply that `E` is topologically tame:
- reduce to an end-manifold `M` with core `C = ∂M × [0, 1] ∪ 1-handles` (§1.5) and `Z` the closure
  of `M ∖ C`;
- in the incompressible case, replace `T_i` by simplicial hyperbolic surfaces realizing a short
  curve `κ_i` with one vertex (§§3.1, 3.3): the geodesics `κ_i*` exit `E` by the argument of §4.2
  (c), and the realizing surfaces lie within a bounded distance of `κ_i*` modulo the thin part
  (§3.2), so they still exit;
- *the dichotomy*: either `∂_E C` is incompressible in `N`, and then `M ≃ ∂_E C × [0, ∞)`, or every
  `T_i` is compressible in `N`. Route, Calegari–Gabai's: `T_i` is homotopic into `C` (`C` carries
  `π₁`, `N` is irreducible); if it is incompressible it can be homotoped off the cocores of the
  1-handles and into a component of `∂M`, by a map of degree one by (3), hence homotopic to a
  homeomorphism, and (1) forces `C = ∂M × [0, 1]`;
- *the compressible case* (Souto, *A note on the tameness of hyperbolic 3-manifolds*, Topology 44
  (2005), Theorem 1; Calegari–Gabai cite its preprint for their Theorem 6.3 and, as its Proposition
  3, for the compact set below): by §7.1 (`x = x_sg`) there are disjoint embedded genus-`g` surfaces
  `A_i` near `T_i` with `[A_i] = [∂_E C]`; they are norm-minimizing by Lemma 6.1, so incompressible
  in `Z`, and they exit `E`. Souto's Theorem 1 (embedded surfaces incompressible in `N ∖ C`, of
  bounded Euler characteristic and converging to an end, make it tame) gives tameness. Prove it by
  Souto's §4:
  - Souto's Proposition 6 (§2.1, from Bonahon's relative compression body and the work of Masur and
    Otal on curves on the boundary of compression bodies; Souto attributes it to Canary's thesis and
    Canary 1993; compare Canary 1993, Corollary 3.5, in §4.2): a collection `η` of disjoint simple
    closed curves on `∂C` meeting every essential compressible simple closed curve at least three
    times and the boundary of every essential annulus, null-homologous, and freely homotopic to
    primitive geodesics `η*`;
  - Lemma 14 (Canary 1993, Lemma 5.5, as in §4.2): a metric of pinched negative curvature equal to
    the hyperbolic one off a small neighbourhood of `η*`, in which `η` is homotopic to disjoint
    simple geodesics; these bound an embedded surface, which defines a 3-fold cyclic branched cover
    `N³ → N`, carrying a metric of pinched negative curvature (Gromov–Thurston; Canary 1993, Lemma
    5.4), so `N³` is irreducible;
  - Lemma 15: the lifts `A_i³` of the `A_i`, which miss a compact set containing `C`, the surface
    and the homotopy, are incompressible in `N³` (equivariant Dehn lemma of Meeks–Yau, and the
    Riemann–Hurwitz formula: a compressing disc would meet the branch locus at least three times),
    and curves of `A_i³` homotopic into cusps project to curves homotopic into cusps within `N ∖ C`;
  - Proposition 16: the `A_i³` represent finitely many homotopy classes in `N³`. Route: Lemma 18
    (cut `A_i³` along curves homotopic into cusps; each piece is homotopic to a simplicial ruled
    surface meeting a fixed compact set, by Souto's Proposition 13, interpolation of simplicial
    hyperbolic surfaces from Canary 1996, §5, and Canary–Minsky, Proposition 4.5, and his Corollary
    9, which uses Thurston's hyperbolization theorem for the relative core, as Souto cites it from
    Otal), and Proposition 8 (finitely many proper homotopy classes of type-preserving
    `π₁`-injective simplicial ruled surfaces of bounded `|χ|` meeting a compact set, by bounded
    diameter, Lemmas 10–12, and proper discontinuity), the annuli between pieces being matched
    because tori through curves homotopic into cusps are compressible (Lemma 17);
  - so on a subsequence `A_i³` and `A_j³` are homotopic, disjoint, incompressible and embedded in
    the irreducible `N³`, and bound a product: Waldhausen's theorem that homotopic disjoint
    incompressible closed surfaces are isotopic and then parallel
    (CharacteristicSubmanifoldsOfThreeManifolds §2.1, for compact manifolds) applies in a compact
    submanifold of `N³` containing both surfaces and a homotopy between them, made irreducible by
    adding the compact components of its complement as in §7.1. The branched cover is injective on
    the product, so `A_i` and `A_j` bound a product in `N`;
- *a compact set met by homotopic surfaces* (incompressible case): there is a compact `K₁ ⊆ Z` such
  that each `T_i` is homotopic within `Z` to a simplicial hyperbolic surface `T_i'` with
  `T_i'(S) ⊆ K₁`. Route: `T_i` is homotopic within `Z` to a homeomorphism `φ_i` onto `∂Z` (the
  argument of the dichotomy, within `Z ≃ ∂Z`), and the realization of `φ_i^{-1}(α)`, for a fixed
  curve `α` on `∂Z`, contains the fixed closed geodesic `α*`. Let `K ⊆ Z` be a compact set
  containing `α* ∩ Z` and a collar of `∂Z`. Run the families of §3.4 from the realization of `κ_i`
  (previous bullet), which lies in `Z ∖ K` for large `i`, towards this realization, and stop at the
  first contact with `K`, which occurs because `K` separates `Z ∖ K` from `N ∖ Z`; up to that time
  the family lies in `Z`. All triangulations are useful, the maps being `π₁`-injective, so §3.2 for
  maps applies and the stopped surface lies in the compact set `K₁` of points within `D` of `K` in
  the path metric in which the thin part has length zero (§3.4);
- *product regions* (incompressible case): by §7.1 (`x = x_sg`), there are disjoint embedded
  genus-`g` surfaces `A_i` near `T_i` with `[A_i] = [∂_E C]`, separating `E` from `K₁`; they are
  norm-minimizing by Lemma 6.1, so `π₁`-injective in `Z`. For each `p`, a homotopy
  `F : T × [0, 1] → Z` from a surface in `K₁` to a `T_j` beyond `A_{p+1}` is made transverse to
  `A_p ∪ A_{p+1}` with `π₁`-injective preimages, isotopic to levels `T × {b}` (Waldhausen, *On
  irreducible 3-manifolds which are sufficiently large*, p. 60 and §3, as Calegari–Gabai cite them);
  a degree-one restriction `T × [b, b'] → A_{[p, p+1]}` that is a homeomorphism on the boundary is
  homotopic rel boundary to a homeomorphism (Waldhausen, GeometricTopology §8.3.1), so the region
  `A_{[p, p+1]}` between `A_p` and `A_{p+1}` is a product.

Calegari–Gabai's Theorem 6.3 (criteria (1)–(3) alone imply tameness) follows from Souto's proof;
only his Theorem 1 is used, in the compressible case.

**Checks.**
- In `Σ_g × ℝ` with level surfaces `T_i = Σ_g × {i}`, all four criteria hold and the conclusion is
  the product structure.
- For the interior of a genus-two handlebody with a Schottky metric, `∂_E C` is compressible and
  every `T_i` satisfying (1)–(3) is compressible, the compressible case of the dichotomy.

*Needs:* §§1.5, 3.1–3.4, 4.2, 7.1; GeometricTopology §§7.3, 8.1, 8.3.1;
CharacteristicSubmanifoldsOfThreeManifolds §2.1.

### 7.4 The parabolic case

Prove Calegari–Gabai's Theorem 7.7 with Lemmas 7.10–7.12: for an end `E` of the neutered space `N₀`
with relative core `C`, if closed geodesics exit `E`, there are proper CAT(−1) surfaces in the
parabolic extension `U^P`, homeomorphic to `int S` for `S` the facing frontier of `C`, eventually
missing every compact set and homologically separating `C` from `E`, with no accidental parabolic
homotopic into a cusp off `C`. Deduce Theorems 7.1 and 7.3: every end of `N₀` with exiting closed
geodesics is simply degenerate, and every end of `N₀`, hence of `N`, is topologically tame.

**Checks.**
- For the fibre group of a once-punctured torus bundle, `N₀` has two simply degenerate ends, and `P`
  is one annulus `S¹ × ℝ` whose two halves lie in the two ends.

*Needs:* §§1.4, 4.1, 5.5, 7.1–7.3.

### 7.5 Tameness and geometric tameness

Prove, for a complete hyperbolic 3-manifold `N` with finitely generated `π₁` (Calegari–Gabai,
Theorems 0.2–0.4 and 7.2):

- (Theorems 0.2 and 7.1) an end of `N₀` with an exiting sequence of closed geodesics is simply
  degenerate;
- (Theorem 0.3, 7.2) every end of `N₀` is geometrically tame (§4.3 and the first item);
- (`tameness`, Theorem 0.4) `N` is topologically tame: for every finitely generated torsion-free
  Kleinian group `Γ`, `N_Γ` is homeomorphic to the interior of a compact 3-manifold.

Agol's proof (Agol 2004) is the independent route. Deduce the canonical compactification: if
`N ≅ int M`, `M` compact, then `M` is irreducible and its boundary components correspond to the ends
of `N` (§1.1); `M` is a compact core of `N` after removing a collar.

**Checks.**
- Finite generation is needed: an infinitely generated Fuchsian group `Γ` gives `N ≅ (ℍ²/Γ) × ℝ`,
  whose fundamental group is infinitely generated, so `N` is not the interior of a compact manifold.
- For the trivial group, `N = ℍ³ ≅ int B³`.

*Needs:* §§1.1, 4.2–4.3, 7.2–7.4.

### Dependencies

Layer 7 uses Layers 1–6, SuturedManifoldsAndTautFoliations §§1.2–1.3, 7.1,
CharacteristicSubmanifoldsOfThreeManifolds §2.1 and GeometricTopology §§7.3, 8.1, 8.3.1.

## Layer 8: covering theorems and subgroups

### 8.1 The covering theorem

Prove the covering theorem (Thurston and Canary; Canary's survey, §8; Canary 1996): let
`p : N̂ → N` be a covering map of hyperbolic 3-manifolds that is a local isometry, with `π₁(N̂)`
finitely generated, and let `Ê` be a geometrically infinite end of `N̂₀`. One of the following
holds:

- (a) `p` is finite-to-one on some neighbourhood `Û` of `Ê`;
- (b) `N` has finite volume, some finite cover `N'` of `N` fibres over the circle, and the cover
  `N_S` of `N'` given by the fibre group is a finite cover of `N̂`, of degree one or two; when the
  degree is two, `N̂` is the interior of a twisted `I`-bundle.

Route: Canary 1996, §7 (the Covering Theorem there is stated for topologically tame `N̂`, which §7.5
provides, and includes cusps), extending Thurston's argument for freely indecomposable `π₁(N̂)`
(Thurston's notes, chapter 9). By §7.5, `Ê` is simply degenerate, with a neighbourhood
`Û ≅ S × [0, ∞)`.
- *Filling*: by Canary's Filling Theorem (§4.2) there is a smaller neighbourhood `U` of `Ê` every
  point of which lies on a simplicial hyperbolic surface `S → Û^P` with at most two vertices,
  homotopic within `Û^P` to `S × {0}`.
- *Accumulation*: suppose `p` is infinite-to-one on every neighbourhood of `Ê`. Then some `x ∈ N`
  has infinitely many preimages `x_i ∈ U`, exiting `Ê`; moving `x` and lifting the path, `x` may be
  taken with injectivity radius at least `ε₃`. Let `f̂_i` be filling surfaces through the `x_i`,
  with induced metrics `τ_i`, and `f_i = p ∘ f̂_i`.
- *Bounded generators* (Canary 1996, Lemma 7.1): the part of `(S, τ_i)` outside the noncompact
  components of its thin part maps into the compact set of points joined to `x` by paths whose
  length outside the compact components of the thin part of `N` is at most the constant of the
  strengthened bounded diameter lemma (Canary 1996, Lemma 4.5; §3.4), so it has injectivity radius
  at least a uniform `δ > 0`, and `π₁(S, y_i)`, `y_i ∈ f_i^{-1}(x)`, has a *minimal generating
  system* (loops at `y_i`, disjoint except there, cutting `S` into one polygon and punctured
  monogons) of `τ_i`-length at most a uniform `C`. There are finitely many topological types of
  minimal generating systems, so on a subsequence there are isomorphisms
  `F_ij : π₁(S, y_i) → π₁(S, y_j)` matching them.
- *Compressible curves or accidental parabolics* (Canary 1996, Lemma 7.2 and the paragraph after
  it): the images under `(f_i)_*` of the generators are loops at `x` of length at most `C`, so they
  range over finitely many tuples of elements of `π₁(N, x)` (proper discontinuity). If `S` has
  compressible curves or accidental parabolics, each of these tuples has a trivial or
  accidental-parabolic word of length at most a uniform `R`, so `(S, τ_i)` has a compressible curve
  or accidental parabolic of length at most `CR` for every `i`; this contradicts the `U^A` clause
  of §4.2, as the `x_i` exit.
- *Incompressible case*: on a subsequence the tuples coincide, so
  `G = (f_i)_*(π₁(S, y_i)) ⊆ π₁(N, x)` is fixed. An arc of `Û` from `x_i` to `x_j` projects to a
  loop at `x` whose class `h_ij` is not in `G` (its lift is not closed), and conjugation by `h_ij`
  is an automorphism `H_ij` of `G`, not inner (`G` contains loxodromics with distinct axes), with
  `H_ik = H_jk ∘ H_ij`. Choosing `j < k` with `H_ij` and `H_ik` acting equally on `H₁(S; ℤ/2)`,
  `H_jk` acts trivially there, so no power of it is inner, by the lemma of Canary–Epstein–Green
  quoted as Canary 1996, Lemma 7.3. Realize `H_jk` by a homeomorphism `φ` of `S` (Dehn–Nielsen–Baer;
  it preserves the peripheral structure). The homomorphism `π₁(M_φ) ≅ π₁(S) ⋊ ℤ → Γ' = ⟨G, h_jk⟩` is
  an isomorphism, since an element `y αⁿ` of the kernel would make a power of `H_jk` inner, so it
  comes from a homotopy equivalence `M_φ → N' = ℍ³/Γ'`. For closed `S`, `N'` is closed
  (`H₃(N'; ℤ/2) ≅ ℤ/2`) and Haken, its `H₁` being infinite, so the map is homotopic to a
  homeomorphism (Waldhausen's theorem for closed Haken manifolds, GeometricTopology §8.3), and `N'`
  is a finite cover of `N`
  (`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`). Finally `G ⊆ π₁(N̂) ∩ Γ'`,
  and an element of `(π₁(N̂) ∩ Γ') ∖ G` has the form `y h_jkⁿ` with `n ≠ 0`, which would give
  `π₁(N̂) ∩ Γ'` finite index in `Γ'` and `N̂` finite volume; so `G = π₁(N̂) ∩ Γ'` has finite index
  in `π₁(N̂)`, at most two since `π₁(N̂)` is then a surface group (Hempel, *3-manifolds*, Theorem
  10.5, as Canary cites it), and when the index is two `N̂` is the interior of a twisted `I`-bundle:
  (b).
- *Cusps*: with cusps, `Ê` is an end of `N̂₀`, the surfaces are the `S^P → Û^P` of the Conventions,
  and the closed fibred `M_φ` is replaced by the compact manifold `M̄` obtained by removing fibred
  neighbourhoods of its ends, with torus boundary taken into the cusps of `N` (Canary 1996, §7). The
  lift `M̄ → N'` is a homotopy equivalence taking the boundary tori to rank-two cusps; a relative
  core of `N'₀` (§1.4) is then irreducible with incompressible boundary and Euler characteristic
  zero, so its boundary consists of tori, each carrying a `ℤ²` that is parabolic (§4.1). Each lies
  in `P`: a torus of `∂C'` containing an annulus of `P` would put that annulus's maximal rank-one
  parabolic subgroup inside the parabolic `ℤ²`, against maximality; and a frontier torus whose `ℤ²`
  is parabolic would be parallel to a torus of `P`, forcing `C' ≅ T² × I`, against
  `π₁(M̄) ≅ π₁(S) ⋊ ℤ` with `χ(S) < 0`. So `N'₀` has no ends (§4.1): `N'` has finite volume.
  Waldhausen's theorem relative to the boundary (GeometricTopology §8.3.1) gives the homeomorphism.
  Canary gives a homological argument for this step.

Prove also the criterion used to exclude (a) (`not_finiteToOne_of_finite_closedGeodesics`): if for
every `L` only finitely many closed geodesics of `N` have length at most `L`, then (a) fails for
every simply degenerate end `Ê` of `N̂₀`. Route: by §4.2, closed geodesics `γ_n` of length at most
`L` whose `N̂₀`-parts exit `Ê`; `p` maps each onto a closed geodesic of length at most `L`, so
infinitely many `γ_n` lie over one closed geodesic `δ` of `N`. Choose a point of `δ` in `N₀` (a
closed geodesic is not contained in a cusp); its preimages lie in `N̂₀`, since `p` maps the cusps of
`N̂` into those of `N` (a parabolic of displacement at most `ε` maps to one). So it has a preimage
on each of infinitely many distinct `γ_n` in every neighbourhood of `Ê`, and these preimages are
distinct because the `γ_n` exit `Ê`. The hypothesis holds:
- when `N` has finite volume: the thick part is compact (GeometricTopology §7.3), a closed geodesic
  of length at most `L` meets it or is the core of a Margulis tube, there are finitely many Margulis
  tubes (their boundary tori lie in the compact thick part and are a uniform distance apart), and
  finitely many closed geodesics of bounded length meet a compact set, by proper discontinuity;
- when `N = ℍ³/Γ` with `Γ` geometrically finite: closed geodesics lie in `core(Γ)`
  (GeometricallyFiniteKleinianGroups §3.2), whose thick part is compact
  (GeometricallyFiniteKleinianGroups §4.3), and only finitely many Margulis tubes have their cores
  in `core(Γ)`: `core(Γ)` is connected and not contained in one tube (`Γ` is not cyclic, or the
  statement is trivial), so it meets the boundary of each such tube, which lies in the compact thick
  part of `core(Γ)`, and the boundary tori of distinct tubes are a uniform distance apart (Margulis
  lemma, GeometricTopology §7.3), so a compact set meets only finitely many of them.

**Checks.**
- For `N` closed fibred with fibre `S`, `N̂ = N_S ≅ S × ℝ` has two geometrically infinite ends and
  `p` is infinite-to-one on every neighbourhood of either: alternative (b), with `N' = N`.
- If `N` has infinite volume, (b) is impossible, so every geometrically infinite end of a finitely
  generated cover satisfies (a).

*Needs:* §§1.4, 3.1–3.4, 4.1–4.2, 7.5; GeometricallyFiniteKleinianGroups §§3.2, 4.3;
GeometricTopology §§7.3, 8.1, 8.3, 8.3.1; Tau Ceti
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`.

### 8.2 The subgroup dichotomy

Prove (`isGeometricallyFinite_or_isVirtualFibreSubgroup`; Canary's survey, Corollary 8.1): let `Γ`
be a torsion-free Kleinian group of finite covolume and `H ≤ Γ` finitely generated. Then `H` is
geometrically finite or a virtual fibre subgroup of `Γ` (Conventions). Route: if `H` is not
geometrically finite, some end of `(ℍ³/H)₀` is geometrically infinite (§4.2); apply §8.1 to the
cover `ℍ³/H → ℍ³/Γ`. Alternative (a) is excluded by the criterion of §8.1, `ℍ³/Γ` having finite
volume. So (b) holds: `K = π₁(N_S)` is the fibre subgroup of `Γ₀ = π₁(N')`, finitely generated and
normal in `Γ₀` with quotient `ℤ`, and of index `1` or `2` in `H`. Prove also that the alternatives
are exclusive: a virtual fibre subgroup `H` contains with finite index the normal subgroup `K` of
`Γ₀`, which is infinite (a finite `K` would make `Γ₀` virtually `ℤ`, while `Γ₀` has finite covolume,
so `Λ(Γ₀) = Ĉ`), so `Λ(H) = Λ(K) = Λ(Γ₀) = Ĉ` (GeometricallyFiniteKleinianGroups §2.4); were `H`
geometrically finite, it would have finite covolume (GeometricallyFiniteKleinianGroups §4.4), hence
finite index in `Γ` (Tau Ceti `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`),
and then `K` would have finite index in `Γ₀`, contradicting `Γ₀/K ≅ ℤ`.

**Checks.**
- `H = Γ` is geometrically finite (GeometricallyFiniteKleinianGroups §4.4) and is not a virtual
  fibre subgroup: `K` of finite index in `Γ` would make `Γ₀/K` finite.
- The trivial subgroup and cyclic subgroups are geometrically finite (elementary).
- For a fibred `ℍ³/Γ` with fibre `S`, `H = π₁(S)` is a virtual fibre subgroup with `Γ₀ = Γ`, and is
  not geometrically finite.

*Needs:* §§4.2, 8.1; GeometricallyFiniteKleinianGroups §§2.4, 4.4; Tau Ceti
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`.

### 8.3 Surface subgroups

Prove the surface form (`isQuasiFuchsian_xor_isVirtualFibreSubgroup`; Thurston, Bonahon): let `Γ`
be a torsion-free cocompact Kleinian group, that is, of finite covolume and without parabolic
elements, and `H ≤ Γ` isomorphic to the fundamental group of a closed orientable surface of genus
`g ≥ 2` (Tau Ceti's `TauCeti.SurfaceGroup.Orientable g 0`). Then `H` is quasi-Fuchsian
(GeometricallyFiniteKleinianGroups §10.1) or a virtual fibre subgroup, and not both. Route: §8.2,
and GeometricallyFiniteKleinianGroups §10.3 (for such `H`, geometrically finite is equivalent to
quasi-Fuchsian).

**Checks.**
- A closed totally geodesic surface gives a Fuchsian, hence quasi-Fuchsian, subgroup.
- The fibre of a fibred `ℍ³/Γ` gives a virtual fibre subgroup, whose limit set is `Ĉ`, so it is not
  quasi-Fuchsian.

*Needs:* §8.2; GeometricallyFiniteKleinianGroups §§10.1, 10.3; Tau Ceti
`TauCeti.SurfaceGroup.Orientable`.

### 8.4 Subgroups of geometrically finite groups of infinite covolume

Prove (`isGeometricallyFinite_of_le`; Thurston, with Canary's survey, §8): if `Γ` is a geometrically
finite torsion-free Kleinian group of infinite covolume and `H ≤ Γ` is finitely generated, then `H`
is geometrically finite. Route: if an end of `(ℍ³/H)₀` were geometrically infinite, then in §8.1
alternative (b) is excluded (infinite volume) and alternative (a) by the criterion of §8.1, `Γ`
being geometrically finite.

**Checks.**
- A Schottky group is geometrically finite of infinite covolume, and its finitely generated
  subgroups are free and geometrically finite.
- Infinite covolume is needed: the fibre subgroup of a fibred cocompact group is finitely generated
  and not geometrically finite.

*Needs:* §8.1.

### Dependencies

Layer 8 uses Layers 1, 3, 4 and 7, GeometricallyFiniteKleinianGroups §§2.4, 3.2, 4.3–4.4, 10.1,
10.3, GeometricTopology §§7.3, 8.1, 8.3, 8.3.1 and Tau Ceti
`Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex` and
`TauCeti.SurfaceGroup.Orientable`.

## Layer 9: analytic consequences

### 9.1 Visual harmonic functions

For a measurable `A ⊆ Ĉ`, define `h_A(x)` on `ℍ³` as the visual measure from `x` of `A`: the Poisson
integral of the indicator of `A` (SpecialFunctionsRankOneSymmetricSpaces §2.4 for `n = 3`,
transported from the ball model to `ℍ³` by a Möbius map). Prove:

- `h_A` is harmonic with values in `[0, 1]`, extending SpecialFunctionsRankOneSymmetricSpaces §2.4
  from continuous to bounded measurable boundary data by monotone approximation;
- `h_{γA}(γx) = h_A(x)` for `γ ∈ PSL(2, ℂ)`, so `h_A` descends to `N_Γ` when `A` is `Γ`-invariant;
- *Fatou's theorem in the form used*: if `ξ ∈ ℂ` is a Lebesgue density point of
  `OnePoint.some ⁻¹' A`, then `h_A(x) → 1` as `x → ξ` along the vertical geodesic;
- if `A ⊆ Λ(Γ) ≠ Ĉ` and `x` lies outside the convex hull `CH(Λ(Γ))`, then `h_A(x) ≤ 1/2`: a
  supporting plane separates `x` from `Λ(Γ)`, which lies in a hemisphere of visual measure at most
  `1/2` from `x`.

**Checks.**
- For `A` a round disc in `ℂ`, `h_A` is the visual angle function, equal to `1/2` on the hemisphere
  over `∂A`.
- For `A = Ĉ`, `h_A ≡ 1`; for `A` null, `h_A ≡ 0`.

*Needs:* SpecialFunctionsRankOneSymmetricSpaces §2.4; GeometricallyFiniteKleinianGroups §3.1;
Mathlib `MeasureTheory.Measure.addHaar`, `Besicovitch.ae_tendsto_measure_inter_div`.

### 9.2 The minimum principle

Prove the minimum principle (Canary's survey, Theorem 7.1, Thurston and Canary): let `N = ℍ³/Γ` be a
hyperbolic 3-manifold with finitely generated `π₁` and `|Λ(Γ)| ≥ 2`, and `h : N → (0, ∞)` smooth and
superharmonic (`Δh ≤ 0` for the Laplace–Beltrami operator of DifferentialGeometry §12.3). Then:
- if `core(N) ≠ N`, `inf_{core(N)} h = inf_{∂ core(N)} h`;
- if `core(N) = N`, `h` is constant.

Route (Canary's survey, after Theorem 7.1; Canary's IHP notes, §4.5, Theorem 4.1 and Lemma 4.2): the
flow of `−grad h` does not decrease volume (`div(−grad h) = −Δh ≥ 0`), and positivity of `h` slows
it (Cauchy–Schwarz: a set `T` of times carries flow length at most `(ℓ(T) h(x))^{1/2}`). The narrows
are the filling surfaces of each simply degenerate end (§4.2, Canary's Filling Theorem): given `A`,
the `1`-neighbourhood of a simplicial hyperbolic surface all of whose compressible curves have image
of length at least `A` has volume at most `C(A) |χ(S)|` (IHP Lemma 4.2; route: the bounded diameter
lemma for maps, §3.2, covers the thick part of the surface by boundedly many balls, and the thin
part maps into Margulis tubes and cusps, whose `1`-neighbourhoods of a short curve have bounded
volume), and far out in the end the filling surfaces satisfy this with `A ≥ μ`. A positive measure
set of flow lines starting in a small ball in `core(N)` and never leaving `core(N)` would cross
infinitely many disjoint narrows and fill volume growing quadratically in their number, a
contradiction. When `core(N) = N` the same argument shows that a nonconstant `h` has no such flow.

**Checks.**
- Sign: the survey and the IHP notes print the hypothesis as `div(grad h) ≥ 0`; the flow argument
  uses that the flow of `−grad h` does not decrease volume, `div(−grad h) ≥ 0`, so the condition is
  `Δh ≤ 0`, and the application to the harmonic `1 − h` in the Ahlfors argument is unaffected.
- On a closed hyperbolic manifold `core(N) = N`, and a positive superharmonic function is constant,
  as on any closed manifold. The two cases are stated separately because for `core(N) = N` the
  boundary is empty and the equality of infima fails for the constant `1`.

*Needs:* §§3.1–3.2, 4.2, 7.5; DifferentialGeometry §12.3; GeometricallyFiniteKleinianGroups §3.2.

### 9.3 The Ahlfors measure conjecture

Prove (`ahlfors_measure`, `ergodic_of_limitSet_eq_univ`; Calegari–Gabai, Theorems 0.5 and 7.4;
Canary's survey, Corollary 7.2): if `Γ ≤ PSL(2, ℂ)` is discrete and finitely generated, then
`Λ(Γ) = Ĉ` or `Λ(Γ)` is Lebesgue null; if `Λ(Γ) = Ĉ`, every measurable `Γ`-invariant `A ⊆ Ĉ` is null
or conull. Route: by Selberg's lemma (ResidualFinitenessAndSubgroupSeparability §3.3) pass to a
torsion-free subgroup of finite index, which has the same limit set
(GeometricallyFiniteKleinianGroups §2.1) and for which every `Γ`-invariant set is invariant.
Elementary groups have finite limit sets (GeometricallyFiniteKleinianGroups §2.3). Otherwise, if
`Λ(Γ) ≠ Ĉ` has positive measure, `h = h_{Λ(Γ)}` descends to `N` with values in `(0, 1)`, and
`h ≤ 1/2` off the convex core (§9.1); the minimum principle (§9.2) for `1 − h` gives `h ≤ 1/2`
everywhere, contradicting `h → 1` at a density point. For ergodicity, `Λ(Γ) = Ĉ` gives
`core(N) = N`; for invariant `A` of positive measure, `h_A` is positive harmonic on `N`, hence
constant (§9.2), and by the density-point statement of §9.1 it is `1`, so the complement of `A` is
null.

**Checks.**
- Geometrically finite groups were Ahlfors' case (GeometricallyFiniteKleinianGroups §7.4); the
  theorem extends it to all finitely generated groups.
- A Fuchsian group has `Λ ⊆ ℝ ∪ {∞}`, null.
- A cocompact group has `Λ = Ĉ` and acts ergodically.

*Needs:* §§9.1–9.2; ResidualFinitenessAndSubgroupSeparability §3.3;
GeometricallyFiniteKleinianGroups §§2.1, 2.3, 7.4.

### 9.4 Strongly parabolic manifolds

Prove Canary's survey, Corollary 7.3: a hyperbolic 3-manifold `N = ℍ³/Γ` with finitely generated
`π₁` admits no nonconstant positive superharmonic function if and only if `Λ(Γ) = Ĉ`. Route: if
`Λ(Γ) = Ĉ`, then `core(N) = N` and §9.2 applies. If not, the domain of discontinuity `Ω(Γ)` is a
nonempty open set on which `Γ` acts properly discontinuously
(GeometricallyFiniteKleinianGroups §2.1). Pick `z ∈ Ω(Γ)` and `w ∈ Ω(Γ) ∖ Γz` (the orbit is
countable); proper discontinuity on `Ω(Γ)` gives closed discs `D ∋ z` and `D' ∋ w` in `Ω(Γ)` with
`ΓD ∩ D' = ∅`. Let `A = ΓD`, measurable and of positive measure, with complement containing `D'` of
positive measure. Then `h_A` is `Γ`-invariant, harmonic, with values in `(0, 1)`, and not constant:
by §9.1 it tends to `1` at density points of `A` and to `0` at density points of `Ω(Γ) ∖ A`.

**Checks.**
- A quasi-Fuchsian manifold admits nonconstant positive harmonic functions; `ℍ³` itself (`Γ`
  trivial, `Λ = ∅`) admits `h_A` for any disc `A`.

*Needs:* §§9.1–9.2; GeometricallyFiniteKleinianGroups §2.1.

### Dependencies

Layer 9 uses Layers 3, 4 and 7, SpecialFunctionsRankOneSymmetricSpaces §2.4,
DifferentialGeometry §12.3, ResidualFinitenessAndSubgroupSeparability §3.3 and
GeometricallyFiniteKleinianGroups §§2.1, 3.1–3.2, 7.4.

## Layer 10: the Kleinian embedding

### 10.1 Acylindrical caps

Prove (`exists_cap`): for every `g ≥ 2` there is a compact orientable irreducible 3-manifold `N_g`
with connected incompressible boundary of genus `g` that is atoroidal and anannular, hence
acylindrical. Route: let `J ⊆ B³` be `g` disjoint unknotted properly embedded arcs; by Myers'
theorem (CharacteristicSubmanifoldsOfThreeManifolds §8.2, the case of a 1-manifold in `B³` meeting
the sphere boundary in `2g ≥ 2` points) `J` is homotopic rel `∂J` to an excellent `g`-arc tangle,
whose exterior `N_g` is excellent (CharacteristicSubmanifoldsOfThreeManifolds §8.1). Its boundary is
`∂B³` minus `2g` discs together with `g` annuli, a connected closed surface of genus `g`. Deduce
(GeometrizationAndItsConsequences §§5.1–5.2) that `N_g` carries a hyperbolic metric with totally
geodesic boundary, unique up to isometry; the embedding theorem uses only the topological
properties.

**Checks.**
- For `g = 1` the exterior of one arc has torus boundary; the excellent exterior is atoroidal with
  incompressible torus boundary, but the union lemma below needs genus at least two.
- The exterior of `g` unknotted, unlinked arcs is a handlebody with compressible boundary: Myers'
  replacement is needed.
- The twisted `I`-bundle over a nonorientable surface has connected incompressible genus-`g`
  boundary and is atoroidal but not acylindrical (CharacteristicSubmanifoldsOfThreeManifolds §3.3,
  Checks): acylindricity is needed for the gluing.

*Needs:* CharacteristicSubmanifoldsOfThreeManifolds §§8.1–8.2;
GeometrizationAndItsConsequences §§5.1–5.2.

### 10.2 The relative core of a freely indecomposable Kleinian group

Let `Γ` be a finitely generated, torsion-free, freely indecomposable, non-elementary Kleinian group
and `C` an irreducible relative core of `(N₀, P)` for `N = N_Γ` (§1.4). Prove:

- `C` is compact, orientable and irreducible with `π₁(C) ≅ Γ`;
- `∂C` is incompressible and has no 2-sphere components (§1.3; `Γ` is not trivial or `ℤ`);
- `C` is homotopically atoroidal: every `ℤ² ≤ Γ` lies in a rank-two maximal parabolic subgroup
  (§4.1), conjugate into `π₁` of a torus component of `P ∩ C`, which is a boundary component of `C`;
  hence `C` is atoroidal (CharacteristicSubmanifoldsOfThreeManifolds §2.3);
- if every component of `∂C` is a torus, `int C` is not Seifert fibred: in a Seifert fibred `C` with
  infinite `π₁` and nonempty incompressible boundary, a regular fibre generates an infinite cyclic
  normal subgroup, whose limit set has at most two points, while it must equal `Λ(Γ)`
  (GeometricallyFiniteKleinianGroups §2.4), contradicting non-elementarity.

**Checks.**
- For a quasi-Fuchsian `Γ ≅ π₁(Σ_g)`, `C = Σ_g × [0, 1]` with two genus-`g` boundary components.
- For the figure-eight knot group, `N₀` is compact and `C = N₀` has one torus boundary component.
- For `Γ` free of rank two (freely decomposable) the relative core of a Schottky quotient is a
  genus-two handlebody, with compressible boundary: free indecomposability is needed.

*Needs:* §§1.3–1.4, 4.1; CharacteristicSubmanifoldsOfThreeManifolds §2.3;
GeometricallyFiniteKleinianGroups §2.4; GeometricTopology §8.4.

### 10.3 The embedding theorem

Prove (`exists_injective_hom_cofinite`; the embedding that Agol's proof of Corollary 9.4 in *The
virtual Haken conjecture* takes from Morgan 1984): every finitely generated, torsion-free, freely
indecomposable Kleinian group `Γ` is isomorphic to a subgroup of a torsion-free Kleinian group `Δ`
of finite covolume. Route:

- *elementary `Γ`*: `Γ` is finite, virtually `ℤ` or virtually `ℤ²`
  (GeometricallyFiniteKleinianGroups §2.3), and torsion-free, so trivial, `ℤ` (a torsion-free
  virtually cyclic group is `ℤ`) or `ℤ²` (a torsion-free virtually `ℤ²` Kleinian group is parabolic,
  acting on `ℂ` by orientation-preserving Euclidean isometries without fixed points, hence by
  translations); take `Δ = Γ(2 + i) ≤ PSL(2, ℤ[i])`, torsion-free of finite covolume
  (KleinianGroups §§3.3, 4.4), which contains the rank-two parabolic group of translations by
  `(2 + i)ℤ[i]` and hence `ℤ` and `ℤ²`;
- *non-elementary `Γ`, `∂C = ∅`*: `C = N₀ = N` is closed and `Δ = Γ`;
- *every component of `∂C` a torus*: `int C` is torus-ended, irreducible, atoroidal and not Seifert
  fibred (§10.2), so finite-volume hyperbolic (GeometrizationAndItsConsequences §4.2), and
  `Γ ≅ π₁(C)` is the group of a finite-volume hyperbolic manifold;
- *some component of genus at least two*: glue `N_{g_i}` (§10.1) to each component `F_i` of genus
  `g_i ≥ 2` by an orientation-reversing homeomorphism. By the union lemma
  (CharacteristicSubmanifoldsOfThreeManifolds §3.3) `W = C ∪ ⋃ N_{g_i}` is compact, orientable,
  irreducible, atoroidal and not Seifert fibred, with boundary the torus components of `∂C`, and
  `π₁(C) → π₁(W)` is injective. Then `int W` is finite-volume hyperbolic
  (GeometrizationAndItsConsequences §§3.5, 4.2) and `Δ = π₁(W)` contains a copy of `Γ`;
- *from a hyperbolic manifold to `Δ`*: GeometrizationAndItsConsequences §4.2 is stated for
  `TauCeti.IsAtoroidal` of a smooth torus-ended manifold. `W` is glued topologically; smooth it by
  gluing along collars with diffeomorphisms isotopic to the gluing homeomorphisms, and pass from the
  atoroidality of CharacteristicSubmanifoldsOfThreeManifolds (Conventions) to `TauCeti.IsAtoroidal`
  through GeometricTopologyPartII §8.2, as CharacteristicSubmanifoldsOfThreeManifolds' Conventions
  do. A complete hyperbolic structure on `int W` (or on `int C`) gives, by the developing map
  (GeometricTopology §7.1), a discrete torsion-free `Δ ≤ Isom(ℍ³)` acting freely with `int W ≅ ℍ³/Δ`
  and `π₁(W) ≅ Δ`; orientability puts `Δ` in `PSL(2, ℂ)`, and its covolume is the volume of `int W`,
  which is finite, so `Δ` is `Subgroup.IsCofiniteKleinian`.

The isomorphism is abstract: `Γ` and its image in `Δ` are in general not conjugate in `PSL(2, ℂ)`.

**Checks.**
- A quasi-Fuchsian surface group embeds in the closed hyperbolic manifold
  `N_g ∪ (Σ_g × [0, 1]) ∪ N_g`, atoroidal although `Σ_g × [0, 1]` has essential annuli
  (CharacteristicSubmanifoldsOfThreeManifolds §3.3, Checks).
- Gluing the doubled core instead of caps fails: for `C = Σ_g × [0, 1]` the double is `Σ_g × S¹`,
  Seifert fibred.
- Free indecomposability is needed for this argument (compressible boundary), not for the
  conclusion, which holds for every free factor of a Grushko decomposition.

*Needs:* §§10.1–10.2; GeometrizationAndItsConsequences §§3.5, 4.2;
CharacteristicSubmanifoldsOfThreeManifolds §3.3; GeometricallyFiniteKleinianGroups §2.3;
KleinianGroups §§3.3, 4.4; GeometricTopology §7.1; GeometricTopologyPartII §8.2.

### 10.4 Free products

Prove (`exists_grushkoDecomposition_cofinite`): for every finitely generated torsion-free Kleinian
group `Γ` and every Grushko decomposition `D` of `Γ` (Tau Ceti `TauCeti.GrushkoDecomposition`,
Conventions), each factor `D.factor i` and the free factor `FreeGroup (Fin D.q)` are isomorphic to
subgroups of torsion-free Kleinian groups of finite covolume. Such a decomposition exists by
Grushko's theorem, which FreeGroupsAndLimitGroups §4.11 states for every finitely generated group
on `TauCeti.GrushkoDecomposition`. Route: each `D.factor i` is a subgroup of `Γ`, finitely
generated (a free factor of a finitely generated group), freely indecomposable by the definition of
`TauCeti.GrushkoDecomposition`, and a torsion-free Kleinian group; apply §10.3. The
free factor embeds in `Γ(2 + i)`: the limit set of the lattice `Γ(2 + i)` is `Ĉ` and pairs of
loxodromic fixed points are dense in `Ĉ × Ĉ` (GeometricallyFiniteKleinianGroups §2.4), so there are
`q` loxodromics with pairwise disjoint fixed-point pairs, and high powers of them generate a free
group of rank `q` by Mathlib's `FreeGroup.injective_lift_of_ping_pong`. With the Burns–Romanovskii
theorem (ResidualFinitenessAndSubgroupSeparability §8.2) and "LERF passes to subgroups"
(ResidualFinitenessAndSubgroupSeparability §1.5), this is the form in which
VirtualPropertiesOfThreeManifoldGroups transfers subgroup separability to every finitely generated
Kleinian group.

**Checks.**
- A free group of rank `n` has the Grushko decomposition with `p = 0` and `q = n`, the free factor
  embedding in `Γ(2 + i)`.
- The trivial group has the decomposition with `p = q = 0`.

*Needs:* §10.3; FreeGroupsAndLimitGroups §4.11; GeometricallyFiniteKleinianGroups §2.4; Tau Ceti
`TauCeti.GrushkoDecomposition`.

### Dependencies

Layer 10 uses Layers 1 and 4, CharacteristicSubmanifoldsOfThreeManifolds §§2.3, 3.3, 8.1–8.2,
GeometrizationAndItsConsequences §§3.5, 4.2, 5.1–5.2, GeometricallyFiniteKleinianGroups §§2.3–2.4,
KleinianGroups §§3.3, 4.4, FreeGroupsAndLimitGroups §4.11, GeometricTopology §§7.1, 8.4,
GeometricTopologyPartII §8.2 and Tau Ceti `TauCeti.GrushkoDecomposition`.

## Downstream consumers

- VirtualPropertiesOfThreeManifoldGroups: the subgroup dichotomy (§8.2) with
  ResidualFinitenessAndSubgroupSeparability §5.2 and the separability of geometrically finite
  subgroups gives subgroup separability of finite-volume hyperbolic 3-manifold groups (Agol, Theorem
  9.2 in the virtual Haken paper); the Kleinian embedding (§§10.3–10.4) with Selberg's lemma, the
  Burns–Romanovskii theorem (ResidualFinitenessAndSubgroupSeparability §8.2) and "LERF passes to
  subgroups" (ResidualFinitenessAndSubgroupSeparability §1.5) gives Agol's Corollary 9.4.
- SurfaceSubgroupsOfHyperbolicThreeManifolds: pleated surfaces realizing a given lamination (§3.3)
  for the Kahn–Markovic surfaces, and geometric finiteness of subgroups of geometrically finite
  groups of infinite covolume (§8.4) for the surfaces lifted to covers with boundary.
- GeometrizationAndItsConsequences §8.2 points here for McCullough's relative core (§1.4) and the
  tameness theory of ends.

## Scope and ownership

This roadmap owns: ends of 3-manifolds and topological tameness, Tucker's criterion, McCullough's
relative core, irreducible cores and incompressibility for freely indecomposable groups,
end-manifolds and Brin–Thickstun end reductions with Calegari–Gabai's engulfing theorems (Layers
1–2); CAT(−1) surfaces in hyperbolic 3-manifolds, the bounded diameter lemma, pleated and simplicial
hyperbolic surfaces without `π₁`-injectivity, Hatcher's theorem and Canary–Minsky interpolation
(Layer 3); the neutered space, finiteness of cusps, Bonahon's ends and Bonahon's criterion, simply
degenerate and geometrically tame ends, Canary's Filling Theorem, Meyerhoff's tube radius function
and the asymptotic tube radius (Layer 4); shrinkwrapping and the thin obstacle regularity in the
form used (Layer 5); Canary's theorem (Layer 6); the tameness theorem, including the singular and
embedded norms on `H₂(Z, R)` relative to half-open annuli and their equality (Layer 7); the covering
theorem, the subgroup dichotomy, surface subgroups of closed hyperbolic manifolds and subgroups of
infinite-covolume geometrically finite groups (Layer 8); visual harmonic functions, the minimum
principle, the Ahlfors measure conjecture and strongly parabolic manifolds (Layer 9); acylindrical
caps and the Kleinian embedding (Layer 10).

Left to other roadmaps:

- GeometrizationAndItsConsequences owns Scott's compact core theorem and coherence (§8.2 there) and
  hyperbolization (§§3.5, 4.2, 5.1–5.2 there), consumed here.
- MinimalSurfacesInThreeManifolds owns existence and embeddedness of least-area surfaces, barriers,
  the flaring extension and limits under metric convergence; this roadmap owns their use in
  shrinkwrapping.
- CharacteristicSubmanifoldsOfThreeManifolds owns the `I`-bundle theorem, the union lemma for
  acylindrical caps and Myers' theorem; this roadmap owns the caps and the assembly of the
  embedding.
- VirtualFibering owns the product theorem and Stallings' fibration theorem.
- SuturedManifoldsAndTautFoliations owns the norm on `H₂(M, K)` for compact `K ⊆ ∂M`, double-curve
  sums and Gabai's equality of the singular and embedded norms for empty or toral boundary; this
  roadmap owns the singular norm relative to subsurfaces and half-open annuli and its equality with
  the embedded norm (§7.1).
- GeometricallyFiniteKleinianGroups owns limit sets, convex cores, geometric finiteness and its
  equivalences, Marden's theorem, Ahlfors' finiteness theorem and the measure statement for
  geometrically finite groups.
- GeometricConvergenceOfHyperbolicManifolds owns thin parts, algebraic and geometric limits.
- ResidualFinitenessAndSubgroupSeparability owns the separability of virtual fibre subgroups and
  Burns–Romanovskii; VirtualPropertiesOfThreeManifoldGroups assembles LERF and Corollary 9.4.

Not treated here: the ending lamination theorem and the classification theorem (Calegari–Gabai,
Theorem 0.6), the density theorem (Theorem 0.7), Simon's conjecture, the bottom of the spectrum `λ₀`
and Hausdorff dimension of limit sets, ergodicity of the geodesic flow (Canary's survey, Corollary
7.4), and pinched negative curvature.

## Exact supplier contracts

### From Mathlib

- `ModelWithCorners.interior`, `EuclideanHalfSpace`, `𝓡∂`: interiors of compact manifolds with
  boundary (§§1.1, 7.5).
- `OnePoint`, `ConnectedComponents`: ends and the sphere `Ĉ` (§1.1, Conventions).
- `MulAction.orbitRel.Quotient` with the quotient topology: `N_Γ` (Conventions, §7.5).
- `Monoid.Coprod`, `Monoid.CoprodI`, `Subgroup.FG`, `Subgroup.relIndex`, `Subgroup.subgroupOf`,
  `MonoidHom.ker`, `Multiplicative ℤ`: free products, virtual fibre subgroups (§§1.3, 8.2, 10.3,
  10.4).
- `MeasureTheory.volume` on `ℂ`, `Besicovitch.ae_tendsto_measure_inter_div` (Lebesgue
  density): §§9.1, 9.3.
- `FreeGroup`, `FreeGroup.injective_lift_of_ping_pong`: free subgroups of `Γ(2 + i)` (§10.4).

### From Tau Ceti

- `Subgroup.IsTorsionFreeKleinian`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Basic.lean`),
  `Subgroup.IsCofiniteKleinian`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Covolume.lean`): the hypotheses
  of §§7.5, 8.2–8.4, 10.3–10.4. Imported by `Suggested.lean`.
- `TauCeti.UpperHalfSpace ℂ` with the Möbius action and its proper discontinuity
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/UpperHalfSpace/Mobius/ProperAction.lean`).
- `OnePoint.instMulActionPSL` (`TauCeti/Topology/Compactification/OnePoint/ProjectiveLine.lean`) and
  `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`
  (`TauCeti/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup/FinTwo.lean`).
- `TauCeti.IsFiniteVolumeHyperbolic`
  (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/FiniteVolume.lean`): the conclusion of
  GeometrizationAndItsConsequences §4.2 consumed in §10.3.
- `TauCeti.IsIncompressible`, `TauCeti.IsSphereBoundsBall`, `TauCeti.IsAtoroidal`: the vocabulary
  of §§1.3, 10.2–10.3, through CharacteristicSubmanifoldsOfThreeManifolds' conventions.
- `TauCeti.IsFreelyIndecomposable`, `TauCeti.IsFreelyIndecomposable.subsingleton_or_subsingleton`
  and `TauCeti.GrushkoDecomposition` (`TauCeti/GroupTheory/Coprod/FreelyIndecomposable/Basic.lean`):
  free indecomposability and Grushko decompositions (Conventions, §§1.3, 10.3–10.4). Imported by
  `Suggested.lean`.
- `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex`: a subgroup of finite
  covolume of a group of finite covolume has finite index (§§8.1–8.2).
- `TauCeti.SurfaceGroup.Orientable` (`TauCeti/GroupTheory/SurfaceGroup/Basic.lean`): the closed
  orientable surface group of genus `g` is `TauCeti.SurfaceGroup.Orientable g 0` (§8.3). Imported
  by `Suggested.lean`.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §5.1 (the limit set of an action, the accumulation points of orbits): the definition that
  GeometricallyFiniteKleinianGroups §2.1 restates for the action of a subgroup of `PSL(2, ℂ)` on
  `Ĉ`, and that `Suggested.lean` writes out in its copy of `limitSet`.

### From TauCetiRoadmap.GeometricallyFiniteKleinianGroups

- §1.4 (closed geodesics and loxodromics, the upper half-space computations), §1.5 (Jørgensen's
  inequality), §2.1 (limit set, domain of discontinuity), §2.3 (elementary groups are finite,
  virtually `ℤ` or virtually `ℤ²`, the torsion-free deduction being made in §10.3 here; `ℤ²` is
  parabolic), §2.4 (`Λ(K) = Λ(Γ)` for infinite normal `K`; density of loxodromic fixed
  pairs), §§3.1–3.3 (convex hull, convex core, closed geodesics in the core, thick part,
  cusps), §4.3 (equivalences of geometric finiteness, compact thick part of the core), §4.4 (finite
  covolume implies geometrically finite; geometrically finite with `Λ = Ĉ` implies finite
  covolume), §6.2 (Marden), §7.4 (measure of limit sets of geometrically finite groups), §10.1
  (quasi-Fuchsian groups), §10.3 (for surface subgroups of cocompact groups, geometrically finite
  is equivalent to quasi-Fuchsian). `Suggested.lean` copies `limitSet`, `IsConicalLimitPoint`,
  `IsBoundedParabolicPoint`, `IsGeometricallyFinite` and `IsQuasiFuchsian` from its
  `Suggested.lean`, the last with the domain of discontinuity written as the complement of the
  limit set.

### From TauCetiRoadmap.GeometricConvergenceOfHyperbolicManifolds

- §6.1 (thin part of a complete hyperbolic 3-manifold, Margulis tubes and cusps, tube radius growing
  as length shrinks), used in Layers 3–4.

### From TauCetiRoadmap.MinimalSurfacesInThreeManifolds

- §1.2 (barrier principle), §1.3 (mean-convex foliations), §1.4 (flaring extension), §7.4
  (incompressible surfaces in isotopy classes), §8.3 (Hass–Scott in mean-convex ambients, the form
  stated for Calegari–Gabai, Lemma 1.20), used in §5.2; §§1.2, 7.5 (barriers; limits under metric
  convergence, the input of Calegari–Gabai, Lemma 1.24), used in §5.3; §8.5 (area bounds), used
  in §3.1.

### From TauCetiRoadmap.CharacteristicSubmanifoldsOfThreeManifolds

- Conventions (atoroidal, anannular, acylindrical, homotopically atoroidal); §2.1 (homotopic
  disjoint incompressible closed surfaces in a compact irreducible manifold are isotopic and
  parallel), used in §7.3; §2.3 (the `I`-bundle theorem, product regions, homotopically atoroidal
  implies atoroidal), used in §§1.5, 10.2; §3.3
  (the union lemma for acylindrical caps), used in §10.3; §§8.1–8.2 (excellent manifolds and Myers'
  theorem), used in §10.1.

### From TauCetiRoadmap.VirtualFibering

- §2.2 (the product theorem, Hempel's Theorem 10.2), used in §1.5; §2.3 (Stallings' fibration
  theorem), used in the Conventions and §8.2.

### From TauCetiRoadmap.GeometrizationAndItsConsequences

- §8.2 (Scott's compact core), used in §§1.3–1.4; §3.5 (closed hyperbolization) and §4.2
  (torus-ended, irreducible, atoroidal, not Seifert fibred implies finite-volume hyperbolic), used
  in §10.3; §§5.1–5.2 (doubles of acylindrical manifolds, totally geodesic boundary), used in §10.1.

### From TauCetiRoadmap.ResidualFinitenessAndSubgroupSeparability

- §3.3 (Selberg's lemma), used in §9.3; §§1.5, 5.2 and 8.2 are cited in §10.4 and the downstream
  description.

### From TauCetiRoadmap.CATZeroSpacesPartII

- §3.1 (CAT(κ) spaces), §6.3 (Cartan–Hadamard), §6.5 (Riemannian manifolds of curvature at most
  `κ`), used in §§3.1, 5.3.

### From TauCetiRoadmap.SuturedManifoldsAndTautFoliations

- §1.2 (relative double-curve sums), §1.3 (the norm on `H₂(M, K)`), §7.1 (singular and Gromov norms,
  `x = x_sg` for empty or toral boundary), used in §7.1.

### From TauCetiRoadmap.GeometricTopology, KleinianGroups and other roadmaps on main

- GeometricTopology §1.3 (manifolds with boundary), §7.1 (hyperbolic manifolds as quotients by the
  developing map, volume of a fundamental domain), §7.3 (Margulis lemma, thick–thin), §8.1 (Dehn's
  lemma, loop theorem), §8.2 (prime decomposition, Kneser finiteness), §8.3 (Haken manifolds, among
  them every compact orientable irreducible one with infinite `H₁`, and Waldhausen's theorem for
  closed Haken manifolds), §8.3.1 (Waldhausen's theorem relative to the boundary), §8.4 (Seifert
  fibred spaces).
- GeometricTopologyPartII §8.2 (the translation between atoroidality notions), used in §10.3.
- KleinianGroups §5.2 (quotient manifolds), §3.3 (torsion-free congruence subgroups), §4.4 (the
  covolume of `Γ(2 + i)`).
- FreeGroupsAndLimitGroups §4.11 (Grushko; the existence of a `TauCeti.GrushkoDecomposition` of
  every finitely generated group, §4.11(3)).
- SpecialFunctionsRankOneSymmetricSpaces §2.4 (Poisson integrals).
- DifferentialGeometry §12.3 (the Laplace–Beltrami operator).

## References

- D. Calegari and D. Gabai, *Shrinkwrapping and the taming of hyperbolic 3-manifolds*, J. Amer.
  Math. Soc. 19 (2006), 385–446; arXiv:math/0407161 (version 1.00, October 2005). Statement numbers
  of that version.
- I. Agol, *Tameness of hyperbolic 3-manifolds*, arXiv:math/0405568 (Lemma 8.1).
- R. D. Canary, *Marden's tameness conjecture: history and applications*, arXiv:1008.0118 (Theorem
  3.1, Theorems and Corollaries 7.1–7.4, the Covering Theorem and Corollary 8.1).
- R. D. Canary, *IHP lectures on hyperbolic 3-manifolds*, lecture notes, IHP, May 2025 (§4.2
  simplicial hyperbolic surfaces; §4.5 Theorem 4.1 and Lemma 4.2; §4.7 the Covering Theorem and its
  proof sketch).
- R. D. Canary, *Covering theorems for hyperbolic 3-manifolds*, in *Low-dimensional topology*
  (Knoxville, 1992), International Press, 1994, 21–30 (the Filling Theorem and the Covering Theorem,
  stated there for topologically tame manifolds without cusps).
- R. D. Canary, *Ends of hyperbolic 3-manifolds*, J. Amer. Math. Soc. 6 (1993), 1–35 (cited as [Ca]
  by Calegari–Gabai; the main theorem and its proof in §6, Propositions 2.1, 3.2, 5.1, 6.1, Theorem
  4.1 with Propositions 4.2, 4.4 and Lemma 4.3, Lemmas 3.1, 5.2, 5.4, 5.5, 7.1, Corollary 3.5).
- R. D. Canary, *A covering theorem for hyperbolic 3-manifolds and its applications*, Topology 35
  (1996), 751–778 (Lemmas 3.3, 4.2, 4.5, 5.1–5.5, 6.1, 7.1–7.3, Proposition 4.1, the Filling Theorem
  in §6 and the Covering Theorem in §7).
- R. D. Canary, D. B. A. Epstein and P. Green, *Notes on notes of Thurston*, in *Analytical and
  geometric aspects of hyperbolic space*, LMS Lecture Note Ser. 111, Cambridge Univ. Press, 1987
  (cited by Canary 1996 for Lemma 7.3).
- J. Hempel, *3-manifolds*, Ann. of Math. Studies 86, Princeton Univ. Press, 1976 (Theorem 10.5, as
  cited by Canary 1996).
- M. Gromov and W. P. Thurston, *Pinching constants for hyperbolic manifolds*, Invent. Math. 89
  (1987), 1–12.
- W. H. Meeks and S.-T. Yau, *The equivariant Dehn's lemma and loop theorem*, Comment. Math. Helv.
  56 (1981), 225–239.
- W. H. Meeks and P. Scott, *Finite group actions on 3-manifolds*, Invent. Math. 86 (1986), 287–346.
- R. D. Canary and Y. N. Minsky, *On limits of tame hyperbolic 3-manifolds and deformation theory of
  Kleinian groups*, J. Differential Geom. 43 (1996), 1–41 (cited as [CaM] by Calegari–Gabai).
- F. Bonahon, *Bouts des variétés hyperboliques de dimension 3*, Ann. of Math. 124 (1986), 71–158
  (Propositions 1.2, 1.3, 1.5, 2.3, Lemmas 1.10, 1.11, 2.1, 2.2).
- J. F. Brock and K. W. Bromberg, *On the density of geometrically finite Kleinian groups*, Acta
  Math. 192 (2004), 33–93; arXiv:math/0212189 (Theorem 3.7 and the proof of Lemma 3.8, numbering
  of arXiv v1).
- W. P. Thurston, *The geometry and topology of three-manifolds*, Princeton lecture notes, chapters
  8–9.
- A. Hatcher, *On triangulations of surfaces*, Topology Appl. 40 (1991), 189–194.
- G. R. Meyerhoff, *A lower bound for the volume of hyperbolic 3-manifolds*, Canad. J. Math. 39
  (1987), 1038–1056 (cited as [Me] by Calegari–Gabai; the theorems of §§3–4, the corollary of §3,
  Zagier's lemma and Corollaries 1–2 of §4).
- D. Gabai, *On the geometric and topological rigidity of hyperbolic 3-manifolds*, J. Amer. Math.
  Soc. 10 (1997), 37–74 (cited as [G2] by Calegari–Gabai).
- D. Richardson, *Variational problems with thin obstacles*, thesis, University of British Columbia,
  1978 (cited as [Ri] by Calegari–Gabai).
- J. Frehse, *Two dimensional variational problems with thin obstacles*, Math. Z. 143 (1975),
  279–288.
- D. Kinderlehrer, *The smoothness of the solution of the boundary obstacle problem*, J. Math. Pures
  Appl. 60 (1981), 193–212.
- N. Guillen, *Optimal regularity for the Signorini problem*, arXiv:0901.0421 (Theorem 1).
- G. P. Scott, *Compact submanifolds of 3-manifolds*, J. London Math. Soc. (2) 7 (1973), 246–250.
- D. McCullough, *Compact submanifolds of 3-manifolds with boundary*, Quart. J. Math. Oxford 37
  (1986), 299–307 (cited as [Mc] by Calegari–Gabai).
- D. Sullivan, *On the finiteness of cusps*, Acta Math. 147 (1981), 289–299.
- M. Feighn and D. McCullough, *Finiteness conditions for 3-manifolds with boundary*, Amer. J. Math.
  109 (1987), 1155–1169.
- T. W. Tucker, *Non-compact 3-manifolds and the missing-boundary problem*, Topology 13 (1974),
  267–273.
- M. Brin and T. L. Thickstun, *3-manifolds which are end 1-movable*, Mem. Amer. Math. Soc. 411
  (1989) (cited as [BT1, BT2] by Calegari–Gabai).
- D. Gabai, *Foliations and the topology of 3-manifolds*, J. Differential Geom. 18 (1983), 445–503
  (cited as [G1] by Calegari–Gabai).
- J. Souto, *A note on the tameness of hyperbolic 3-manifolds*, Topology 44 (2005), 459–474 (cited
  as [So] by Calegari–Gabai; Theorem 1, Propositions 6, 8, 13, 16, Corollary 9, Lemmas 10–18).
- F. Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. (2) 87
  (1968), 56–88.
- R. Myers, *Excellent 1-manifolds in compact 3-manifolds*, Topology Appl. 49 (1993), 115–127.
- T. Soma, *Existence of least area planes in hyperbolic 3-space with co-compact metrics*, Topology
  45 (2006) (cited by Calegari–Gabai, Remark 1.36).
- I. Agol, *The virtual Haken conjecture*, with an appendix by I. Agol, D. Groves and J. Manning,
  Doc. Math. 18 (2013), 1045–1087; arXiv:1204.2810 (Theorem 9.2, Corollary 9.4 and its proof,
  numbering of arXiv v1).
- J. W. Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*, in *The
  Smith conjecture* (New York, 1979), Academic Press, 1984, 37–125 (cited by Agol 2013 in the
  proof of Corollary 9.4, for the embedding of §10.3).
